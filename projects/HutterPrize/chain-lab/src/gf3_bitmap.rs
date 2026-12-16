//! Independent ternary extension of the combined bitmap compiler.
//! Standard GF(3) linear algebra; no private repository dependency.
use crate::{gf2_bitmap as gf2,qice,symbol_bitmap as bm,Result};
const MAGIC:&[u8;4]=b"QIC3";
const TILE:usize=512;

#[derive(Clone,Copy,Debug,Default,PartialEq,Eq)]
pub struct TritWord{one:u64,two:u64}
impl TritWord{
    fn at(self,i:usize)->u8{if self.one&(1u64<<i)!=0{1}else if self.two&(1u64<<i)!=0{2}else{0}}
    fn set(&mut self,i:usize,v:u8){
        let m=1u64<<i;self.one&=!m;self.two&=!m;
        match v{0=>{},1=>self.one|=m,2=>self.two|=m,_=>unreachable!()}
    }
    fn neg(self)->Self{Self{one:self.two,two:self.one}}
    fn plus(self,b:Self)->Self{
        // Addition table over F3 evaluated on all 64 coordinates in parallel.
        Self{one:((self.one^b.one)&!(self.two|b.two))|(self.two&b.two),
             two:((self.two^b.two)&!(self.one|b.one))|(self.one&b.one)}
    }
    fn scale(self,v:u8)->Self{match v{0=>Self::default(),1=>self,2=>self.neg(),_=>unreachable!()}}
    fn pivot(self)->Option<usize>{let m=self.one|self.two;if m==0{None}else{Some(63-m.leading_zeros() as usize)}}
}
#[derive(Debug)]
struct Factor{basis:Vec<TritWord>,coords:[TritWord;64]}
fn factor(rows:&[TritWord;64])->Factor{
    let mut basis=Vec::<TritWord>::new();let mut pivots=[None::<usize>;64];
    let mut coords=[TritWord::default();64];
    for (i,&row) in rows.iter().enumerate(){
        let mut v=row;
        while let Some(p)=v.pivot(){
            let c=v.at(p);
            if let Some(j)=pivots[p]{
                v=v.plus(basis[j].scale(c).neg());
                coords[i].set(j,c);
            }else{
                let j=basis.len();pivots[p]=Some(j);
                // c^-1 = c in F3 for c in {1,2}.
                basis.push(v.scale(c));coords[i].set(j,c);break;
            }
        }
    }
    Factor{basis,coords}
}
fn verify(rows:&[TritWord;64],f:&Factor)->bool{
    rows.iter().zip(f.coords).all(|(&row,c)|{
        let mut sum=TritWord::default();
        for (j,&b) in f.basis.iter().enumerate(){sum=sum.plus(b.scale(c.at(j)));}
        sum==row
    })
}
fn take<'a>(src:&mut &'a[u8],n:usize)->Result<&'a[u8]>{
    if n>src.len(){return Err("truncated ternary record".into());}
    let(a,b)=src.split_at(n);*src=b;Ok(a)
}
fn bitmap(src:&mut &[u8])->Result<u64>{
    let p=bm::unplane(src,64)?;
    Ok(u64::from_le_bytes(p.try_into().map_err(|_|"invalid ternary bitmap width")?))
}
fn choose(best:&mut Vec<u8>,candidate:Vec<u8>){if candidate.len()<best.len(){*best=candidate;}}
fn encode_word(w:TritWord)->Vec<u8>{
    if w.one|w.two==0{return vec![0];}
    if w.one==u64::MAX{return vec![1];}
    if w.two==u64::MAX{return vec![2];}
    // Five trits per byte (3^5=243); 64 trits need 13 bytes.
    let mut best=vec![3];
    for start in (0..64).step_by(5){
        let(mut v,mut power)=(0u16,1u16);
        for i in start..(start+5).min(64){v+=u16::from(w.at(i))*power;power*=3;}
        best.push(v as u8);
    }
    if w.two==0{let mut c=vec![4];c.extend(bm::plane(&w.one.to_le_bytes(),64));choose(&mut best,c);}
    if w.one==0{let mut c=vec![5];c.extend(bm::plane(&w.two.to_le_bytes(),64));choose(&mut best,c);}
    let mut c=vec![6];c.extend(bm::plane(&w.one.to_le_bytes(),64));c.extend(bm::plane(&w.two.to_le_bytes(),64));choose(&mut best,c);
    best
}
fn decode_word(src:&mut &[u8])->Result<TritWord>{
    let w=match take(src,1)?[0]{
        0=>TritWord::default(),
        1=>TritWord{one:u64::MAX,two:0},
        2=>TritWord{one:0,two:u64::MAX},
        3=>{
            let mut w=TritWord::default();
            for(start,&b)in (0..64).step_by(5).zip(take(src,13)?){
                let mut v=b;
                for i in start..(start+5).min(64){w.set(i,v%3);v/=3;}
                if v!=0{return Err("invalid packed trits".into());}
            }
            w
        },
        4=>TritWord{one:bitmap(src)?,two:0},
        5=>TritWord{one:0,two:bitmap(src)?},
        6=>TritWord{one:bitmap(src)?,two:bitmap(src)?},
        _=>return Err("unknown ternary word mode".into())
    };
    if w.one&w.two!=0{return Err("overlapping ternary planes".into());}
    Ok(w)
}
fn binary_rows(tile:&[u8],tensor:bool)->[TritWord;64]{
    let rows=gf2::to_rows(tile);
    let rows=if tensor{qice::reshuffle(&rows)}else{rows};
    rows.map(|one|TritWord{one,two:0})
}
fn ternary_rows(tile:&[u8])->[TritWord;64]{
    // Each byte is six base-three digits. Eight groups of 64 positions
    // produce 48 active trit rows; the remaining 16 rows are zero.
    let mut rows=[TritWord::default();64];
    for(i,&b)in tile.iter().enumerate(){
        let mut n=b;
        for k in 0..6{rows[(i/64)*6+k].set(i%64,n%3);n/=3;}
    }
    rows
}
fn from_ternary(rows:&[TritWord;64],out:&mut Vec<u8>)->Result<()>{
    if rows[48..].iter().any(|r|r.one|r.two!=0){return Err("nonzero ternary padding rows".into());}
    for i in 0..TILE{
        let mut v=0u16;
        for k in (0..6).rev(){v=3*v+u16::from(rows[(i/64)*6+k].at(i%64));}
        out.push(u8::try_from(v).map_err(|_|"ternary byte outside alphabet")?);
    }
    Ok(())
}
fn candidate(rows:&[TritWord;64],mode:u8,limit:usize)->Result<Option<Vec<u8>>>{
    let affine=mode%2==0;
    let anchor=if affine{rows[0]}else{TritWord::default()};
    let diff=rows.map(|r|r.plus(anchor.neg()));
    let f=factor(&diff);
    if !verify(&diff,&f){return Err("ternary factor verification failed".into());}
    let rank=f.basis.len();
    if 2+2*rank+usize::from(affine)>=limit{return Ok(None);}
    let mut out=vec![mode,rank as u8];
    if affine{out.extend(encode_word(anchor));}
    for b in &f.basis{
        out.extend(encode_word(*b));if out.len()>=limit{return Ok(None);}
    }
    for j in 0..rank{
        let mut lane=TritWord::default();
        for(i,&c)in f.coords.iter().enumerate(){lane.set(i,c.at(j));}
        out.extend(encode_word(lane));if out.len()>=limit{return Ok(None);}
    }
    Ok(Some(out))
}
fn decode_tile(src:&mut &[u8],out:&mut Vec<u8>)->Result<()>{
    let mode=*src.first().ok_or("missing ternary tile")?;
    if mode<=8{return qice::decode_tile(src,out);}
    if !(9..=14).contains(&mode){return Err("invalid ternary tile mode".into());}
    take(src,1)?;
    let rank=take(src,1)?[0] as usize;
    if rank>64{return Err("invalid ternary rank".into());}
    let anchor=if mode%2==0{decode_word(src)?}else{TritWord::default()};
    let mut basis=Vec::with_capacity(rank);
    for _ in 0..rank{basis.push(decode_word(src)?);}
    let mut rows=[anchor;64];
    for b in basis{
        let mut c=decode_word(src)?;
        while let Some(i)=c.pivot(){rows[i]=rows[i].plus(b.scale(c.at(i)));c.set(i,0);}
    }
    if mode==11||mode==12{return from_ternary(&rows,out);}
    if rows.iter().any(|r|r.two!=0){return Err("nonbinary reconstructed bitmap".into());}
    let binary=rows.map(|r|r.one);
    gf2::from_rows(&if mode>=13{qice::reshuffle(&binary)}else{binary},out);Ok(())
}
#[derive(Debug)]
pub struct Report{pub input_bytes:usize,pub output_bytes:usize,pub tile_modes:[usize;15],pub tail_bytes:usize}
fn append(out:&mut Vec<u8>,bytes:&[u8],cap:usize)->Result<()>{
    if bytes.len()>cap.saturating_sub(out.len()){return Err("GF3 output limit".into());}
    out.try_reserve(bytes.len()).map_err(|e|e.to_string())?;
    out.extend_from_slice(bytes);Ok(())
}
pub fn encode(data:&[u8],cap:usize)->Result<Vec<u8>>{encode_report(data,cap).map(|x|x.0)}
pub fn encode_report(data:&[u8],cap:usize)->Result<(Vec<u8>,Report)>{
    let mut out=Vec::new();append(&mut out,MAGIC,cap)?;append(&mut out,&(data.len() as u64).to_le_bytes(),cap)?;
    let mut report=Report{input_bytes:data.len(),output_bytes:0,tile_modes:[0;15],tail_bytes:data.len()%TILE};
    let mut tiles=data.chunks_exact(TILE);
    for tile in &mut tiles{
        let old=qice::encode(tile,TILE+13)?;
        let mut best=old[12..].to_vec();
        // An irreducible one-byte incumbent cannot be improved.
        if best.len()>2{
            for(rows,mode)in [(binary_rows(tile,false),9u8),(ternary_rows(tile),11),(binary_rows(tile,true),13)]{
                for m in [mode,mode+1]{
                    if let Some(c)=candidate(&rows,m,best.len())?{choose(&mut best,c);}
                }
            }
        }
        let mut src=best.as_slice();let mut decoded=Vec::with_capacity(TILE);
        decode_tile(&mut src,&mut decoded)?;
        if !src.is_empty()||decoded.as_slice()!=tile{return Err("GF3 selected record inverse failure".into());}
        report.tile_modes[best[0] as usize]+=1;
        append(&mut out,&best,cap)?;
    }
    append(&mut out,tiles.remainder(),cap)?;report.output_bytes=out.len();Ok((out,report))
}
pub fn decode(mut src:&[u8],expected:usize)->Result<Vec<u8>>{
    if take(&mut src,4)?!=MAGIC||u64::from_le_bytes(take(&mut src,8)?.try_into().unwrap())!=expected as u64{
        return Err("invalid ternary header".into());
    }
    let full=expected/TILE;let tail=expected%TILE;
    if src.len()<full.checked_add(tail).ok_or("ternary size overflow")?{return Err("missing ternary tiles".into());}
    let mut out=Vec::new();out.try_reserve_exact(expected).map_err(|e|e.to_string())?;
    for _ in 0..full{decode_tile(&mut src,&mut out)?;}
    out.extend_from_slice(take(&mut src,tail)?);
    if !src.is_empty()||out.len()!=expected{return Err("ternary length mismatch".into());}
    Ok(out)
}

#[cfg(test)]
mod tests{
    use super::*;
    #[test]fn field_laws(){
        for a in 0..3{for b in 0..3{
            let(mut x,mut y)=(TritWord::default(),TritWord::default());x.set(63,a);y.set(63,b);
            assert_eq!(x.plus(y).at(63),(a+b)%3);
            assert_eq!(x.scale(b).at(63),(a*b)%3);
            assert_eq!(x.plus(y).at(0),0);
        }}
    }
    #[test]fn distinct_field_ranks(){
        // J-I of order four has determinant -3. Rank 4 in F2, rank 3 in F3.
        let mut rows=[0u64;64];
        for(i,r)in rows[..4].iter_mut().enumerate(){*r=15^(1<<i);}
        let trits=rows.map(|one|TritWord{one,two:0});
        let f=factor(&trits);assert_eq!(f.basis.len(),3);assert!(verify(&trits,&f));
        assert_eq!(gf2::factor(&rows).basis.len(),4);
    }
    #[test]fn all_byte_values_and_word_modes(){
        let data=(0..=255u8).cycle().take(TILE).collect::<Vec<_>>();
        let rows=ternary_rows(&data);let mut out=Vec::new();
        from_ternary(&rows,&mut out).unwrap();assert_eq!(out,data);
        for w in rows{
            let a=encode_word(w);let mut src=a.as_slice();
            assert_eq!(decode_word(&mut src).unwrap(),w);assert!(src.is_empty());
        }
    }
    #[test]fn explicit_six_modes(){
        let tile=(0..TILE).map(|i|(i%7) as u8).collect::<Vec<_>>();
        for(rows,mode)in [(binary_rows(&tile,false),9u8),(ternary_rows(&tile),11),(binary_rows(&tile,true),13)]{
            for m in [mode,mode+1]{
                let a=candidate(&rows,m,4096).unwrap().unwrap();
                let mut src=a.as_slice();let mut out=Vec::new();
                decode_tile(&mut src,&mut out).unwrap();
                assert!(src.is_empty());assert_eq!(out,tile);
            }
        }
    }
    #[test]fn qice_incumbent(){
        let mut data=(0..=255u8).cycle().take(2*TILE+13).collect::<Vec<_>>();
        data.extend(vec![42;TILE]);
        let a=encode(&data,data.len()+100).unwrap();
        assert!(a.len()<=qice::encode(&data,data.len()+100).unwrap().len());
        assert_eq!(decode(&a,data.len()).unwrap(),data);
        assert!(decode(&a[..a.len()-1],data.len()).is_err());
    }
    #[test]fn rejects_invalid_trits(){
        let mut record=vec![3];record.extend([243;13]);
        assert!(decode_word(&mut record.as_slice()).is_err());
        let mut record=vec![3];record.extend([0;12]);record.push(81);
        assert!(decode_word(&mut record.as_slice()).is_err());
    }
}
