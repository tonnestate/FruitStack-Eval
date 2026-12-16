//! Global symbol maps, half-byte instructions and bitmap operand lanes.
use crate::Result;
const MAGIC:&[u8;4]=b"NBL1";
const BLOCK:usize=65536;

fn take<'a>(src:&mut &'a[u8],n:usize)->Result<&'a[u8]>{
    if n>src.len(){return Err("truncated representation".into());}
    let (a,b)=src.split_at(n);*src=b;Ok(a)
}
fn put_len(out:&mut Vec<u8>,n:usize){out.extend_from_slice(&(n as u64).to_le_bytes());}
fn get_len(src:&mut &[u8])->Result<usize>{
    usize::try_from(u64::from_le_bytes(take(src,8)?.try_into().unwrap())).map_err(|e|e.to_string())
}
fn put_var(mut n:usize,out:&mut Vec<u8>){
    while n>=128{out.push((n as u8&127)|128);n>>=7;}out.push(n as u8);
}
fn get_var(src:&mut &[u8])->Result<usize>{
    let mut n=0usize;
    for s in [0,7,14]{
        let b=take(src,1)?[0];n|=usize::from(b&127)<<s;
        if b&128==0{return if n<=BLOCK{Ok(n)}else{Err("bitmap number exceeds block".into())};}
    }
    Err("invalid bitmap integer".into())
}
fn bit(p:&[u8],i:usize)->bool{p[i/8]&(1<<(i%8))!=0}
fn set(p:&mut [u8],i:usize){p[i/8]|=1<<(i%8);}
pub(crate) fn plane(p:&[u8],n:usize)->Vec<u8>{
    let ones:usize=p.iter().map(|b|b.count_ones() as usize).sum();
    if ones==0{return vec![0];}
    if ones==n{return vec![1];}
    let mut best=vec![2];best.extend_from_slice(p);
    let minority=ones<=n-ones;
    let mut sparse=vec![if minority{3}else{4}];
    put_var(ones.min(n-ones),&mut sparse);
    let mut last=0;
    for i in 0..n{
        if bit(p,i)==minority{
            put_var(i+1-last,&mut sparse);last=i+1;
            if sparse.len()>=best.len(){break;}
        }
    }
    if sparse.len()<best.len(){best=sparse;}
    let mut value=bit(p,0);
    let mut runs=vec![if value{6}else{5}];let mut start=0;
    for i in 1..n{
        if bit(p,i)!=value{
            put_var(i-start,&mut runs);start=i;value=!value;
            if runs.len()>=best.len(){return best;}
        }
    }
    put_var(n-start,&mut runs);
    if runs.len()<best.len(){best=runs;}
    best
}
pub(crate) fn unplane(src:&mut &[u8],n:usize)->Result<Vec<u8>>{
    let mut p=vec![0;n.div_ceil(8)];
    match take(src,1)?[0]{
        0=>{},
        1=>for i in 0..n{set(&mut p,i);},
        2=>{
            let len=p.len();p.copy_from_slice(take(src,len)?);
            if n%8!=0&&p.last().is_some_and(|&b|b>>(n%8)!=0){return Err("bitmap padding".into());}
        },
        mode@(3|4)=>{
            let count=get_var(src)?;
            if count==0||count>n{return Err("invalid bitmap count".into());}
            if mode==4{for i in 0..n{set(&mut p,i);}}
            let mut pos=0usize;
            for _ in 0..count{
                let d=get_var(src)?;
                if d==0||d>n-pos{return Err("invalid bitmap gap".into());}
                pos+=d;
                if mode==3{set(&mut p,pos-1);}else{p[(pos-1)/8]&=!(1<<((pos-1)%8));}
            }
        },
        mode@(5|6)=>{
            let mut pos=0usize;let mut value=mode==6;
            while pos<n{
                let k=get_var(src)?;
                if k==0||k>n-pos{return Err("invalid bitmap run".into());}
                if value{for i in pos..pos+k{set(&mut p,i);}}
                pos+=k;value=!value;
            }
        },
        _=>return Err("unknown bitmap mode".into())
    }
    Ok(p)
}
fn map(data:&[u8])->Vec<u8>{
    let mut counts=[0u64;256];
    for &b in data{counts[b as usize]+=1;}
    let mut symbols:Vec<u8>=(0..=255u8).filter(|&b|counts[b as usize]>0).collect();
    symbols.sort_unstable_by(|&a,&b|counts[b as usize].cmp(&counts[a as usize]).then(a.cmp(&b)));
    symbols
}
fn push_nibble(out:&mut Vec<u8>,count:&mut usize,v:u8){
    if *count%2==0{out.push(v&15);}else{let i=out.len()-1;out[i]|=(v&15)<<4;}
    *count+=1;
}
fn nibble(src:&[u8],i:usize)->Result<u8>{
    let b=*src.get(i/2).ok_or("truncated nibble lane")?;
    Ok(if i%2==0{b&15}else{b>>4})
}
#[derive(Debug)]
pub struct Stats{pub bytes:usize,pub alphabet:usize,pub top15:usize,pub top16:usize,pub predicted_escape_bits:u128,pub predicted_bitmap_raw_bits:u128}
pub fn stats(data:&[u8])->Stats{
    let m=map(data);
    let mut rank=[255u8;256];for (i,&b) in m.iter().enumerate(){rank[b as usize]=i as u8;}
    let top15=data.iter().filter(|&&b|rank[b as usize]<15).count();
    let top16=data.iter().filter(|&&b|rank[b as usize]<16).count();
    let n=data.len() as u128;
    Stats{bytes:data.len(),alphabet:m.len(),top15,top16,predicted_escape_bits:4*n+8*(n-top15 as u128),
        predicted_bitmap_raw_bits:n+4*top16 as u128+8*(n-top16 as u128)}
}
/// Mode 0: 15 common IDs + escape followed by two nibbles.
/// Mode 1: 16 common IDs + bitmap of exception positions + raw exception lane.
/// Mode 2: global ranked IDs separated into adaptive bitmap bitplanes.
pub fn encode(data:&[u8],mode:u8,cap:usize)->Result<Vec<u8>>{
    if mode>2{return Err("unknown representation mode".into());}
    let mut m=map(data);if mode!=2{m.truncate(if mode==0{15}else{16});}
    let mut rank=[u16::MAX;256];
    for (i,&b) in m.iter().enumerate(){rank[b as usize]=i as u16;}
    let mut a=Vec::new();let mut b=Vec::new();let mut c=Vec::new();let mut count=0usize;
    match mode{
        0=>for &x in data{
            let id=rank[x as usize];
            if id<15{push_nibble(&mut a,&mut count,id as u8);}
            else{push_nibble(&mut a,&mut count,15);push_nibble(&mut a,&mut count,x&15);push_nibble(&mut a,&mut count,x>>4);}
        },
        1=>for chunk in data.chunks(BLOCK){
            let mut mask=vec![0;chunk.len().div_ceil(8)];
            for (i,&x) in chunk.iter().enumerate(){
                let id=rank[x as usize];
                if id<16{push_nibble(&mut b,&mut count,id as u8);}
                else{set(&mut mask,i);c.push(x);}
            }
            a.extend(plane(&mask,chunk.len()));
        },
        2=>{
            let width=if m.len()<=1{0}else{usize::BITS as usize-(m.len()-1).leading_zeros() as usize};
            // Entire plane lane is contiguous; blocks bound position coding cost.
            for k in 0..width{
                for chunk in data.chunks(BLOCK){
                    let mut mask=vec![0;chunk.len().div_ceil(8)];
                    for (i,&x) in chunk.iter().enumerate(){if rank[x as usize]&(1<<k)!=0{set(&mut mask,i);}}
                    a.extend(plane(&mask,chunk.len()));
                }
            }
        },
        _=>unreachable!()
    }
    let total=39usize.checked_add(m.len()).and_then(|n|n.checked_add(a.len())).and_then(|n|n.checked_add(b.len())).and_then(|n|n.checked_add(c.len())).ok_or("representation size overflow")?;
    if total>cap{return Err("representation output exceeds cap".into());}
    let mut out=Vec::new();out.try_reserve_exact(total).map_err(|e|e.to_string())?;
    out.extend_from_slice(MAGIC);out.push(mode);put_len(&mut out,data.len());
    out.extend_from_slice(&(m.len() as u16).to_le_bytes());out.extend_from_slice(&m);
    for lane in [&a,&b,&c]{put_len(&mut out,lane.len());}
    for lane in [a,b,c]{out.extend(lane);}
    Ok(out)
}
pub fn decode(mut src:&[u8],expected:usize,mode:u8)->Result<Vec<u8>>{
    if take(&mut src,4)?!=MAGIC||take(&mut src,1)?[0]!=mode||mode>2{return Err("invalid representation header".into());}
    if get_len(&mut src)?!=expected{return Err("representation length mismatch".into());}
    let n=u16::from_le_bytes(take(&mut src,2)?.try_into().unwrap()) as usize;
    if n>match mode{0=>15,1=>16,_=>256}||(n==0)!=(expected==0){return Err("invalid symbol map".into());}
    let m=take(&mut src,n)?;let mut seen=[false;256];
    for &x in m{if seen[x as usize]{return Err("duplicate map entry".into());}seen[x as usize]=true;}
    let al=get_len(&mut src)?;let bl=get_len(&mut src)?;let cl=get_len(&mut src)?;
    let mut a=take(&mut src,al)?;let b=take(&mut src,bl)?;let mut c=take(&mut src,cl)?;
    if !src.is_empty()||(mode!=1&&(bl!=0||cl!=0)){return Err("invalid extra lanes".into());}
    let mut out=Vec::new();out.try_reserve_exact(expected).map_err(|e|e.to_string())?;
    let mut pos=0usize;
    match mode{
        0=>{
            for _ in 0..expected{
                let id=nibble(a,pos)?;pos+=1;
                if id==15{let lo=nibble(a,pos)?;let hi=nibble(a,pos+1)?;pos+=2;out.push(lo|(hi<<4));}
                else{out.push(*m.get(id as usize).ok_or("invalid nibble ID")?);}
            }
            if pos.div_ceil(2)!=a.len()||(pos%2!=0&&a.last().is_some_and(|&x|x>>4!=0)){return Err("trailing nibble data".into());}
        },
        1=>{
            while out.len()<expected{
                let size=(expected-out.len()).min(BLOCK);
                let mask=unplane(&mut a,size)?;
                for i in 0..size{
                    if bit(&mask,i){out.push(take(&mut c,1)?[0]);}
                    else{let id=nibble(b,pos)?;pos+=1;out.push(*m.get(id as usize).ok_or("invalid nibble ID")?);}
                }
            }
            if !a.is_empty()||!c.is_empty()||pos.div_ceil(2)!=b.len()||(pos%2!=0&&b.last().is_some_and(|&x|x>>4!=0)){return Err("trailing bitmap operands".into());}
        },
        2=>{
            out.resize(expected,0);
            let width=if n<=1{0}else{usize::BITS as usize-(n-1).leading_zeros() as usize};
            for k in 0..width{
                for chunk in out.chunks_mut(BLOCK){
                    let mask=unplane(&mut a,chunk.len())?;
                    for (i,x) in chunk.iter_mut().enumerate(){if bit(&mask,i){*x|=1<<k;}}
                }
            }
            if !a.is_empty(){return Err("trailing bitplanes".into());}
            for x in &mut out{*x=*m.get(*x as usize).ok_or("invalid rank ID")?;}
        },
        _=>unreachable!()
    }
    Ok(out)
}
#[cfg(test)]
mod tests{
    use super::*;
    #[test]fn all_modes(){
        for data in [vec![],vec![42;BLOCK+1],b"the quick brown fox jumps over the lazy dog".repeat(3000),(0..=255u8).cycle().take(BLOCK+11).collect()]{
            for mode in 0..3{
                let a=encode(&data,mode,data.len()*2+1024).unwrap();
                assert_eq!(decode(&a,data.len(),mode).unwrap(),data);
            }
        }
    }
    #[test]fn one_symbol_bitplane(){
        let data=vec![b'e';1_000_000];
        let a=encode(&data,2,100).unwrap();assert_eq!(a.len(),40);
        assert_eq!(decode(&a,data.len(),2).unwrap(),data);
    }
    #[test]fn sparse_and_runs(){
        let mut p=vec![0;128];for i in [3,67,999]{set(&mut p,i);}
        let a=plane(&p,1024);assert_eq!(a[0],3);
        assert_eq!(unplane(&mut a.as_slice(),1024).unwrap(),p);
        let mut p=vec![0;128];p[64..].fill(255);
        let a=plane(&p,1024);assert_eq!(a[0],5);
        assert_eq!(unplane(&mut a.as_slice(),1024).unwrap(),p);
    }
    #[test]fn corrupt(){
        for mode in 0..3{let mut a=encode(b"hello world",mode,1024).unwrap();a.pop();assert!(decode(&a,11,mode).is_err());}
    }
}
