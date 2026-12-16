//! Integer-only quantum-inspired bitmap compiler.
//! Standard Walsh characters, XOR residuals and Kronecker rearrangement.
//! No quantum simulation or private source code.
use crate::{gf2_bitmap as gf,symbol_bitmap as bm,Result};
const MAGIC:&[u8;4]=b"QIC1";
const TILE:usize=512;
const ROWS:usize=64;
const PHASE_ROWS:u8=4;
const LINEAR:u8=5;
const AFFINE:u8=6;
const TENSOR:u8=7;
const TENSOR_AFFINE:u8=8;
const CHARACTER:u8=7;
const CHARACTER_RESIDUAL:u8=8;
const PREVIOUS_RESIDUAL:u8=9;
const PREVIOUS:u8=10;
const SPECTRUM:u8=11;

const fn character_table()->[u64;64]{
    let mut table=[0u64;64];
    let mut k=0;
    while k<64{
        let mut x=0;
        while x<64{
            if ((k&x) as u64).count_ones()%2!=0{table[k]|=1u64<<x;}
            x+=1;
        }
        k+=1;
    }
    table
}
const CHARACTERS:[u64;64]=character_table();
fn character(code:u8)->Result<u64>{
    if code>=128{return Err("invalid phase index".into());}
    let v=CHARACTERS[(code&63) as usize];
    Ok(if code&64!=0{!v}else{v})
}
/// Unnormalized, self-inverse up to multiplication by 64.
pub fn walsh(values:&mut [i32;64]){
    let mut stride=1;
    while stride<64{
        for block in (0..64).step_by(2*stride){
            for j in block..block+stride{
                let a=values[j];let b=values[j+stride];
                values[j]=a+b;values[j+stride]=a-b;
            }
        }
        stride*=2;
    }
}
fn spectrum(row:u64)->[i32;64]{
    let mut v=std::array::from_fn(|i|if row&(1u64<<i)==0{1}else{-1});
    walsh(&mut v);v
}
fn choose(best:&mut Vec<u8>,candidate:Vec<u8>){
    if candidate.len()<best.len(){*best=candidate;}
}
fn take<'a>(src:&mut &'a[u8],n:usize)->Result<&'a[u8]>{
    if n>src.len(){return Err("truncated QICE record".into());}
    let (a,b)=src.split_at(n);*src=b;Ok(a)
}
fn word(src:&mut &[u8])->Result<u64>{
    Ok(u64::from_le_bytes(take(src,8)?.try_into().unwrap()))
}
fn bitmap(src:&mut &[u8])->Result<u64>{
    let p=bm::unplane(src,64)?;
    Ok(u64::from_le_bytes(p.try_into().map_err(|_|"invalid bitmap width")?))
}
fn encode_row(row:u64,previous:Option<u64>)->Vec<u8>{
    let mut best=bm::plane(&row.to_le_bytes(),64);
    if best.len()==1{return best;}
    if let Some(p)=previous{
        if p==row{return vec![PREVIOUS];}
        let mut c=vec![PREVIOUS_RESIDUAL];c.extend(bm::plane(&(p^row).to_le_bytes(),64));
        choose(&mut best,c);
    }
    if best.len()<=2{return best;}
    // For a signed Boolean vector, dot product with a Walsh character
    // equals 64 minus twice the Hamming distance. POPCNT finds the
    // strongest spectral component without floating-point arithmetic.
    let mut best_distance=65u32;
    let mut code=0u8;
    for (i,&p) in CHARACTERS.iter().enumerate(){
        let d=(p^row).count_ones();
        let (distance,sign)=if d<=32{(d,0)}else{(64-d,64)};
        if distance<best_distance{best_distance=distance;code=i as u8|sign;}
        if distance==0{break;}
    }
    if best_distance==0{
        choose(&mut best,vec![CHARACTER,code]);return best;
    }
    // A close phase may still need a separately encoded defect bitmap.
    let prediction=character(code).expect("encoder generated valid phase");
    let mut c=vec![CHARACTER_RESIDUAL,code];
    c.extend(bm::plane(&(prediction^row).to_le_bytes(),64));choose(&mut best,c);
    // Exact sparse Walsh spectrum: count, then (index, signed coefficient).
    // Only try it if its minimum possible cost could beat the incumbent.
    if best.len()>4{
        let coefficients=spectrum(row);
        let nonzero=coefficients.iter().filter(|&&c|c!=0).count();
        if 2+2*nonzero<best.len(){
            let mut c=vec![SPECTRUM,nonzero as u8];
            for (i,&v) in coefficients.iter().enumerate(){
                if v!=0{c.push(i as u8);c.push(v as i8 as u8);}
            }
            choose(&mut best,c);
        }
    }
    best
}
fn decode_row(src:&mut &[u8],previous:Option<u64>)->Result<u64>{
    let mode=*src.first().ok_or("missing QICE row")?;
    if mode<=6{return bitmap(src);}
    take(src,1)?;
    match mode{
        CHARACTER=>character(take(src,1)?[0]),
        CHARACTER_RESIDUAL=>{
            let p=character(take(src,1)?[0])?;
            Ok(p^bitmap(src)?)
        },
        PREVIOUS=>previous.ok_or("missing previous QICE row".into()),
        PREVIOUS_RESIDUAL=>{
            let p=previous.ok_or("missing previous QICE row")?;
            Ok(p^bitmap(src)?)
        },
        SPECTRUM=>{
            let count=take(src,1)?[0] as usize;
            if count==0||count>64{return Err("invalid spectrum count".into());}
            let mut values=[0i32;64];let mut used=0u64;
            for _ in 0..count{
                let pair=take(src,2)?;
                let k=pair[0] as usize;let v=i32::from(pair[1] as i8);
                if k>=64||v==0||v.abs()>64{return Err("invalid spectral coefficient".into());}
                if used&(1u64<<k)!=0{return Err("duplicate spectral index".into());}
                used|=1u64<<k;values[k]=v;
            }
            walsh(&mut values);
            let mut row=0u64;
            for (i,&v) in values.iter().enumerate(){
                match v{64=>{},-64=>row|=1u64<<i,_=>return Err("spectrum is not a Boolean vector".into())}
            }
            Ok(row)
        },
        _=>Err("unknown QICE row mode".into())
    }
}
fn encode_words(words:&[u64],out:&mut Vec<u8>){
    let mut prev=None;
    for &w in words{out.extend(encode_row(w,prev));prev=Some(w);}
}
fn decode_words(src:&mut &[u8],count:usize)->Result<Vec<u64>>{
    let mut out=Vec::with_capacity(count);
    let mut prev=None;
    for _ in 0..count{let w=decode_row(src,prev)?;out.push(w);prev=Some(w);}
    Ok(out)
}
/// Reshuffle B[(a,b),(c,d)] into R[(a,c),(b,d)], all indices 0..8.
/// The permutation is an involution. If B=A ⊗ C then R=vec(A) vec(C)^T.
pub fn reshuffle(rows:&[u64;ROWS])->[u64;ROWS]{
    let mut out=[0u64;ROWS];
    for (i,&row) in rows.iter().enumerate(){
        let mut bits=row;
        while bits!=0{
            let j=bits.trailing_zeros() as usize;
            out[(i/8)*8+j/8]|=1u64<<((i%8)*8+j%8);
            bits&=bits-1;
        }
    }
    out
}
fn factor_candidate(rows:&[u64;ROWS],mode:u8,limit:usize)->Result<Option<Vec<u8>>>{
    let affine=mode==AFFINE||mode==TENSOR_AFFINE;
    let anchor=if affine{rows[0]}else{0};
    let diffs=rows.map(|r|r^anchor);
    let f=gf::factor(&diffs);
    if !gf::verify(&diffs,&f){return Err("QICE factor certificate failure".into());}
    let rank=f.basis.len();
    // Two streams of at least one byte per basis dimension, plus optional anchor.
    if 2+2*rank+usize::from(affine)>=limit{return Ok(None);}
    let mut out=vec![mode,rank as u8];
    if affine{out.extend(encode_row(anchor,None));}
    let mut coefficients=Vec::with_capacity(rank);
    for j in 0..rank{
        let mut v=0u64;
        for (i,&c) in f.coordinates.iter().enumerate(){v|=((c>>j)&1)<<i;}
        coefficients.push(v);
    }
    // Bases and coefficient columns both use adaptive bitmap/phase encodings.
    // Compare the entire record, including rank, anchor and mode.
    encode_words(&f.basis,&mut out);
    if out.len()>=limit{return Ok(None);}
    encode_words(&coefficients,&mut out);
    Ok((out.len()<limit).then_some(out))
}
fn decode_factor(src:&mut &[u8],mode:u8)->Result<[u64;ROWS]>{
    let rank=take(src,1)?[0] as usize;
    if rank>64{return Err("invalid QICE rank".into());}
    let affine=mode==AFFINE||mode==TENSOR_AFFINE;
    let anchor=if affine{decode_row(src,None)?}else{0};
    let basis=decode_words(src,rank)?;
    let coefficients=decode_words(src,rank)?;
    let mut rows=[anchor;ROWS];
    for (v,mut c) in basis.into_iter().zip(coefficients){
        while c!=0{rows[c.trailing_zeros() as usize]^=v;c&=c-1;}
    }
    Ok(if mode==TENSOR||mode==TENSOR_AFFINE{reshuffle(&rows)}else{rows})
}

#[derive(Debug,Clone)]
pub struct Report{
    pub input_bytes:usize,pub output_bytes:usize,
    /// 0..3: existing GF2 modes; 4: phase rows; 5/6: packed linear/affine;
    /// 7/8: reshuffled tensor linear/affine.
    pub tile_modes:[usize;9],
    pub tail_bytes:usize,
}
fn append(out:&mut Vec<u8>,bytes:&[u8],cap:usize)->Result<()>{
    if bytes.len()>cap.saturating_sub(out.len()){return Err("QICE output cap exceeded".into());}
    out.try_reserve(bytes.len()).map_err(|e|e.to_string())?;
    out.extend_from_slice(bytes);Ok(())
}
pub fn encode(data:&[u8],cap:usize)->Result<Vec<u8>>{encode_report(data,cap).map(|(a,_)|a)}
pub fn encode_report(data:&[u8],cap:usize)->Result<(Vec<u8>,Report)>{
    let mut out=Vec::new();
    append(&mut out,MAGIC,cap)?;append(&mut out,&(data.len() as u64).to_le_bytes(),cap)?;
    let mut report=Report{input_bytes:data.len(),output_bytes:0,tile_modes:[0;9],tail_bytes:data.len()%TILE};
    let mut tiles=data.chunks_exact(TILE);
    for tile in &mut tiles{
        // Reuse the complete old choice set; identical records are accepted.
        let old=gf::encode(tile,TILE+13)?;
        let mut best=old[12..].to_vec();
        let rows=gf::to_rows(tile);
        let mut phase=vec![PHASE_ROWS];encode_words(&rows,&mut phase);choose(&mut best,phase);
        for mode in [LINEAR,AFFINE]{
            if let Some(c)=factor_candidate(&rows,mode,best.len())?{choose(&mut best,c);}
        }
        let tensor=reshuffle(&rows);
        for mode in [TENSOR,TENSOR_AFFINE]{
            if let Some(c)=factor_candidate(&tensor,mode,best.len())?{choose(&mut best,c);}
        }
        // Verify the exact selected record, including serialization.
        let mut src=best.as_slice();let mut check=Vec::with_capacity(TILE);
        decode_tile(&mut src,&mut check)?;
        if !src.is_empty()||check.as_slice()!=tile{return Err("QICE selected record failed inverse".into());}
        report.tile_modes[best[0] as usize]+=1;
        append(&mut out,&best,cap)?;
    }
    append(&mut out,tiles.remainder(),cap)?;
    report.output_bytes=out.len();Ok((out,report))
}
pub(crate) fn decode_tile(src:&mut &[u8],out:&mut Vec<u8>)->Result<()>{
    let mode=*src.first().ok_or("missing QICE tile")?;
    if mode<=3{return gf::decode_tile(src,out);}
    take(src,1)?;
    let rows=match mode{
        PHASE_ROWS=>decode_words(src,ROWS)?.try_into().map_err(|_|"invalid QICE row count")?,
        LINEAR|AFFINE|TENSOR|TENSOR_AFFINE=>decode_factor(src,mode)?,
        _=>return Err("unknown QICE tile mode".into())
    };
    gf::from_rows(&rows,out);Ok(())
}
pub fn decode(mut src:&[u8],expected:usize)->Result<Vec<u8>>{
    if take(&mut src,4)?!=MAGIC||word(&mut src)?!=expected as u64{return Err("invalid QICE header".into());}
    let full=expected/TILE;let tail=expected%TILE;
    if src.len()<full.checked_add(tail).ok_or("QICE length overflow")?{return Err("missing QICE tiles".into());}
    let mut out=Vec::new();out.try_reserve_exact(expected).map_err(|e|e.to_string())?;
    for _ in 0..full{decode_tile(&mut src,&mut out)?;}
    out.extend_from_slice(take(&mut src,tail)?);
    if !src.is_empty()||out.len()!=expected{return Err("QICE length mismatch".into());}
    Ok(out)
}
#[cfg(test)]
mod tests{
    use super::*;
    #[test]fn all_signed_characters(){
        for code in 0..128u8{
            let row=character(code).unwrap();let s=spectrum(row);
            assert_eq!(s.iter().filter(|&&v|v!=0).count(),1);
            assert_eq!(s[(code&63) as usize],if code&64==0{64}else{-64});
            let a=encode_row(row,None);let mut src=a.as_slice();
            assert_eq!(decode_row(&mut src,None).unwrap(),row);assert!(src.is_empty());
        }
    }
    #[test]fn phase_residual_and_sparse_spectrum(){
        let row=CHARACTERS[37]^1;
        let a=encode_row(row,None);let mut src=a.as_slice();
        assert_eq!(decode_row(&mut src,None).unwrap(),row);assert!(src.is_empty());
        // Construct a Boolean vector with a known four-term spectrum.
        let row=0u64;let mut src=&[SPECTRUM,1,0,64][..];
        assert_eq!(decode_row(&mut src,None).unwrap(),row);
        assert!(decode_row(&mut &[SPECTRUM,1,0,63][..],None).is_err());
    }
    #[test]fn kronecker_rank_one(){
        let a=0xfedcba9876543210u64;let b=0x9a2c0f13e6587b41u64;
        let r=std::array::from_fn(|i|if a&(1u64<<i)!=0{b}else{0});
        let rows=reshuffle(&r);assert_eq!(reshuffle(&rows),r);
        assert_eq!(gf::factor(&r).basis.len(),1);
        assert!(gf::factor(&rows).basis.len()>1);
        let mut data=Vec::new();gf::from_rows(&rows,&mut data);
        let (enc,report)=encode_report(&data,4096).unwrap();
        assert_eq!(report.tile_modes[TENSOR as usize],1);
        assert!(enc.len()<=32);
        assert_eq!(decode(&enc,data.len()).unwrap(),data);
    }
    #[test]fn mixed_and_tail_never_larger_than_gf2(){
        let mut seed=0x123456789abcdef0u64;
        let mut data=vec![0;TILE*3+13];
        for b in &mut data[TILE..TILE*2]{seed^=seed<<13;seed^=seed>>7;seed^=seed<<17;*b=seed as u8;}
        data[TILE*2..TILE*3].fill(42);
        let a=encode(&data,data.len()+100).unwrap();
        assert!(a.len()<=gf::encode(&data,data.len()+100).unwrap().len());
        assert_eq!(decode(&a,data.len()).unwrap(),data);
        assert!(decode(&a[..a.len()-1],data.len()).is_err());
    }
    #[test]fn malformed(){
        assert_eq!(decode(&encode(b"",12).unwrap(),0).unwrap(),b"");
        assert!(decode_row(&mut &[CHARACTER,128][..],None).is_err());
        assert!(decode_row(&mut &[PREVIOUS][..],None).is_err());
        assert!(decode_factor(&mut &[65][..],LINEAR).is_err());
    }
}
