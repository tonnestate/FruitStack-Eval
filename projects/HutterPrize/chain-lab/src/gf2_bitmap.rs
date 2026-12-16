//! Exact GF(2) factorization and cost-based bitmap lowering.
//! Independent implementation of standard binary Gaussian elimination.
use crate::{Result,symbol_bitmap};
const MAGIC:&[u8;4]=b"GBF1";
const TILE:usize=512;
const ROWS:usize=64;
const RAW:u8=0;
const LINEAR:u8=1;
const AFFINE:u8=2;
const BITMAP:u8=3;

#[derive(Debug,Clone)]
pub struct Factor {
    pub basis:Vec<u64>,
    pub coordinates:[u64;ROWS],
}
/// Online row-space elimination. Each inserted pivot is a reduced row,
/// and its coordinate is the next independent basis bit.
pub fn factor(rows:&[u64;ROWS])->Factor {
    let mut basis=Vec::new();
    let mut pivots=[None::<usize>;64];
    let mut coordinates=[0u64;ROWS];
    for (i,&row) in rows.iter().enumerate(){
        let mut v=row;
        let mut c=0u64;
        while v!=0{
            let p=63-v.leading_zeros() as usize;
            if let Some(j)=pivots[p]{
                v^=basis[j];c^=1u64<<j;
            }else{
                let j=basis.len();
                // A missing pivot implies rank < 64.
                pivots[p]=Some(j);basis.push(v);c^=1u64<<j;
                break;
            }
        }
        coordinates[i]=c;
    }
    Factor{basis,coordinates}
}
fn expand_row(basis:&[u64],mut code:u64)->u64{
    let mut row=0u64;
    while code!=0{
        let j=code.trailing_zeros() as usize;
        row^=basis[j];code&=code-1;
    }
    row
}
pub fn verify(rows:&[u64;ROWS],f:&Factor)->bool{
    let rank=f.basis.len();
    if rank>64{return false;}
    rows.iter().zip(f.coordinates).all(|(&row,c)|{
        (rank==64||c>>rank==0)&&expand_row(&f.basis,c)==row
    })
}
/// Eight groups of 64 byte positions; each contributes eight bitplanes.
/// Row g*8+k contains bit k at the 64 positions of group g.
pub(crate) fn to_rows(data:&[u8])->[u64;ROWS]{
    debug_assert_eq!(data.len(),TILE);
    let mut rows=[0u64;ROWS];
    for (i,&v) in data.iter().enumerate(){
        let group=i/64;
        let mut bits=v;
        while bits!=0{
            let k=bits.trailing_zeros() as usize;
            rows[group*8+k]|=1u64<<(i%64);
            bits&=bits-1;
        }
    }
    rows
}
pub(crate) fn from_rows(rows:&[u64;ROWS],out:&mut Vec<u8>){
    let mut tile=[0u8;TILE];
    for (i,&row) in rows.iter().enumerate(){
        let mut bits=row;
        while bits!=0{
            let j=bits.trailing_zeros() as usize;
            tile[(i/8)*64+j]|=1u8<<(i%8);
            bits&=bits-1;
        }
    }
    out.extend_from_slice(&tile);
}
fn pack_coordinates(f:&Factor,out:&mut Vec<u8>){
    // Store coefficient matrix by columns. Each column has exactly 64 bits.
    for j in 0..f.basis.len(){
        let mut lane=0u64;
        for (i,&c) in f.coordinates.iter().enumerate(){
            lane|=((c>>j)&1)<<i;
        }
        out.extend_from_slice(&lane.to_le_bytes());
    }
}
fn factor_record(f:&Factor,anchor:Option<u64>)->Vec<u8>{
    let mut out=vec![if anchor.is_some(){AFFINE}else{LINEAR},f.basis.len() as u8];
    if let Some(a)=anchor{out.extend_from_slice(&a.to_le_bytes());}
    for &v in &f.basis{out.extend_from_slice(&v.to_le_bytes());}
    pack_coordinates(f,&mut out);
    out
}
fn choose(best:&mut Vec<u8>,candidate:Vec<u8>){
    if candidate.len()<best.len(){*best=candidate;}
}
#[derive(Debug,Clone)]
pub struct Report{
    pub input_bytes:usize,
    pub output_bytes:usize,
    pub raw_tiles:usize,
    pub linear_tiles:usize,
    pub affine_tiles:usize,
    pub bitmap_tiles:usize,
    pub tail_bytes:usize,
    pub linear_rank_histogram:[u64;65],
    pub affine_rank_histogram:[u64;65],
}
impl Report{
    fn new(n:usize)->Self{
        Self{input_bytes:n,output_bytes:0,raw_tiles:0,linear_tiles:0,affine_tiles:0,
            bitmap_tiles:0,tail_bytes:n%TILE,linear_rank_histogram:[0;65],affine_rank_histogram:[0;65]}
    }
}
fn append(out:&mut Vec<u8>,data:&[u8],cap:usize)->Result<()>{
    if data.len()>cap.saturating_sub(out.len()){return Err("GF2 output cap exceeded".into());}
    out.try_reserve(data.len()).map_err(|e|e.to_string())?;
    out.extend_from_slice(data);Ok(())
}
pub fn encode(data:&[u8],cap:usize)->Result<Vec<u8>>{
    encode_report(data,cap).map(|(bytes,_)|bytes)
}
pub fn encode_report(data:&[u8],cap:usize)->Result<(Vec<u8>,Report)>{
    let mut out=Vec::new();
    append(&mut out,MAGIC,cap)?;
    append(&mut out,&(data.len() as u64).to_le_bytes(),cap)?;
    let mut report=Report::new(data.len());
    let mut tiles=data.chunks_exact(TILE);
    for tile in &mut tiles{
        let rows=to_rows(tile);
        let linear=factor(&rows);
        if !verify(&rows,&linear){return Err("GF2 linear certificate failure".into());}
        report.linear_rank_histogram[linear.basis.len()]+=1;
        let anchor=rows[0];
        let diffs=rows.map(|v|v^anchor);
        let affine=factor(&diffs);
        if !verify(&diffs,&affine){return Err("GF2 affine certificate failure".into());}
        report.affine_rank_histogram[affine.basis.len()]+=1;
        let mut best=Vec::with_capacity(TILE+1);
        best.push(RAW);best.extend_from_slice(tile);
        // For 64x64 matrices, dense factors cost 16*r bytes, plus header.
        // Skip serialization if its exactly known cost cannot improve.
        if 2+16*linear.basis.len()<best.len(){
            choose(&mut best,factor_record(&linear,None));
        }
        if 10+16*affine.basis.len()<best.len(){
            choose(&mut best,factor_record(&affine,Some(anchor)));
        }
        // Reuse the existing adaptive bitmap codec for each row.
        let mut bitmaps=vec![BITMAP];
        for row in rows{
            bitmaps.extend(symbol_bitmap::plane(&row.to_le_bytes(),64));
            if bitmaps.len()>=best.len(){break;}
        }
        choose(&mut best,bitmaps);
        match best[0]{
            RAW=>report.raw_tiles+=1,LINEAR=>report.linear_tiles+=1,
            AFFINE=>report.affine_tiles+=1,BITMAP=>report.bitmap_tiles+=1,
            _=>unreachable!()
        }
        append(&mut out,&best,cap)?;
    }
    // A partial tile is stored directly; the total length determines its size.
    append(&mut out,tiles.remainder(),cap)?;
    report.output_bytes=out.len();
    Ok((out,report))
}
fn take<'a>(src:&mut &'a[u8],n:usize)->Result<&'a[u8]>{
    if n>src.len(){return Err("truncated GF2 representation".into());}
    let (a,b)=src.split_at(n);*src=b;Ok(a)
}
fn read_word(src:&mut &[u8])->Result<u64>{
    Ok(u64::from_le_bytes(take(src,8)?.try_into().unwrap()))
}
fn decode_factor(src:&mut &[u8],affine:bool)->Result<[u64;ROWS]>{
    let r=take(src,1)?[0] as usize;
    if r>64{return Err("invalid GF2 rank".into());}
    let anchor=if affine{read_word(src)?}else{0};
    let mut basis=Vec::with_capacity(r);
    for _ in 0..r{basis.push(read_word(src)?);}
    let mut rows=[anchor;ROWS];
    for v in basis{
        let mut lane=read_word(src)?;
        while lane!=0{
            let i=lane.trailing_zeros() as usize;
            rows[i]^=v;lane&=lane-1;
        }
    }
    Ok(rows)
}
pub(crate) fn decode_tile(src:&mut &[u8],out:&mut Vec<u8>)->Result<()>{
    match take(src,1)?[0]{
        RAW=>out.extend_from_slice(take(src,TILE)?),
        LINEAR=>from_rows(&decode_factor(src,false)?,out),
        AFFINE=>from_rows(&decode_factor(src,true)?,out),
        BITMAP=>{
            let mut rows=[0u64;ROWS];
            for row in &mut rows{
                let bytes=symbol_bitmap::unplane(src,64)?;
                *row=u64::from_le_bytes(bytes.try_into().map_err(|_|"invalid bitmap width")?);
            }
            from_rows(&rows,out);
        }
        _=>return Err("unknown GF2 tile mode".into())
    }
    Ok(())
}
pub fn decode(mut src:&[u8],expected:usize)->Result<Vec<u8>>{
    if take(&mut src,4)?!=MAGIC||read_word(&mut src)?!=expected as u64{
        return Err("invalid GF2 header".into());
    }
    let full=expected/TILE;
    let tail=expected%TILE;
    if src.len()<full.checked_add(tail).ok_or("GF2 length overflow")?{
        return Err("missing GF2 tiles".into());
    }
    let mut out=Vec::new();out.try_reserve_exact(expected).map_err(|e|e.to_string())?;
    for _ in 0..full{decode_tile(&mut src,&mut out)?;}
    out.extend_from_slice(take(&mut src,tail)?);
    if !src.is_empty()||out.len()!=expected{return Err("GF2 length or trailing data mismatch".into());}
    Ok(out)
}

#[cfg(test)]
mod tests{
    use super::*;
    #[test]fn known_ranks(){
        let zero=[0;64];
        assert_eq!(factor(&zero).basis.len(),0);
        let identity=std::array::from_fn(|i|1u64<<i);
        let f=factor(&identity);
        assert_eq!(f.basis.len(),64);assert!(verify(&identity,&f));
        let rows=std::array::from_fn(|i|{
            (if i&1!=0{0x0123456789abcdef}else{0})^
            (if i&2!=0{0xfedcba9876543210}else{0})
        });
        let f=factor(&rows);
        assert_eq!(f.basis.len(),2);assert!(verify(&rows,&f));
        assert_eq!(factor_record(&f,None).len(),34);
        let mut data=Vec::new();from_rows(&rows,&mut data);
        let (enc,report)=encode_report(&data,4096).unwrap();
        assert_eq!(report.linear_tiles,1);
        assert_eq!(enc.len(),46);
        assert_eq!(decode(&enc,data.len()).unwrap(),data);
    }
    #[test]fn affine_and_linear_record_decode(){
        let rows=std::array::from_fn(|i|0x0123456789abcdef^(if i&1!=0{0xf0f0f0f0f0f0f0f0}else{0}));
        let f=factor(&rows);
        let rec=factor_record(&f,None);
        let mut src=&rec[1..];assert_eq!(decode_factor(&mut src,false).unwrap(),rows);assert!(src.is_empty());
        let anchor=rows[0];let f=factor(&rows.map(|v|v^anchor));
        let rec=factor_record(&f,Some(anchor));
        let mut src=&rec[1..];assert_eq!(decode_factor(&mut src,true).unwrap(),rows);assert!(src.is_empty());
    }
    #[test]fn mixed_and_tail(){
        let mut seed=0x123456789abcdef0u64;
        let mut data=vec![0;TILE*3+13];
        for b in &mut data[TILE..TILE*2]{
            seed^=seed<<13;seed^=seed>>7;seed^=seed<<17;*b=seed as u8;
        }
        data[TILE*2..TILE*3].fill(42);
        let (enc,r)=encode_report(&data,data.len()+100).unwrap();
        assert_eq!(r.raw_tiles+r.linear_tiles+r.affine_tiles+r.bitmap_tiles,3);
        assert_eq!(r.tail_bytes,13);
        assert_eq!(decode(&enc,data.len()).unwrap(),data);
    }
    #[test]fn arbitrary_lengths_and_truncation(){
        for n in [0,1,511,512,513,4097]{
            let data=(0..n).map(|i|(i%251) as u8).collect::<Vec<_>>();
            let enc=encode(&data,n+100).unwrap();
            assert_eq!(decode(&enc,n).unwrap(),data);
            assert!(decode(&enc[..enc.len()-1],n).is_err());
        }
        assert!(encode(b"",11).is_err());
    }
    #[test]fn rejects_bad_rank(){
        let mut x=MAGIC.to_vec();x.extend_from_slice(&(TILE as u64).to_le_bytes());x.extend([LINEAR,65]);
        assert!(decode(&x,TILE).is_err());
    }
}
