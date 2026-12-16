//! Global phrase dictionary with prefix DAG and independent tag/data lanes.
use crate::{symbol_bitmap as bm,Result};
use std::collections::HashMap;
const MAGIC:&[u8;4]=b"GPD1";
const MAX_PHRASE:usize=64;
const DISCOVERY_LIMIT:usize=65_536;
const MAP_LIMIT:usize=256;
const BLOCK:usize=65_536;
fn token_end(data:&[u8],i:usize)->usize{
    if i>=data.len(){return i;}
    let word=|b:u8|b.is_ascii_alphanumeric()||b==b'_'||b>=128;
    if !word(data[i]){return i+1;}
    let mut j=i+1;
    while j<data.len()&&j-i<MAX_PHRASE&&word(data[j]){j+=1;}
    j
}
fn discover(data:&[u8])->Vec<&[u8]>{
    // Bounded exact-key discovery. New keys are ignored once full,
    // but existing keys continue to be counted over the entire input.
    let mut counts:HashMap<&[u8],u64>=HashMap::new();
    let mut i=0;
    while i<data.len(){
        let first=token_end(data,i);
        let mut end=first;
        for _ in 0..3{
            let n=end-i;
            if n>MAX_PHRASE{break;}
            if n>=4{
                let s=&data[i..end];
                if let Some(c)=counts.get_mut(s){*c+=1;}
                else if counts.len()<DISCOVERY_LIMIT{counts.insert(s,1);}
            }
            if end==data.len(){break;}
            end=token_end(data,end);
        }
        i=first;
    }
    let mut candidates:Vec<_>=counts.into_iter().filter_map(|(s,f)|{
        // Optimistic discovery score, not a proof of net gain: overlaps,
        // tags and downstream coding can change the result.
        let gain=u128::from(f)*(s.len() as u128-1);
        (f>=2&&gain>s.len() as u128+1).then(||(s,gain-s.len() as u128-1))
    }).collect();
    candidates.sort_unstable_by(|a,b|b.1.cmp(&a.1).then(a.0.cmp(b.0)));
    candidates.truncate(MAP_LIMIT);
    let mut map:Vec<_>=candidates.into_iter().map(|(s,_)|s).collect();
    // Shorter entries precede longer entries, so parent references are acyclic.
    map.sort_unstable_by(|a,b|a.len().cmp(&b.len()).then(a.cmp(b)));
    map
}
fn serialize_map(map:&[&[u8]])->Vec<u8>{
    let mut out=Vec::new();
    for(i,&s)in map.iter().enumerate(){
        let mut parent=None;
        for(j,&p)in map[..i].iter().enumerate(){
            if p.len()>2&&p.len()<s.len()&&s.starts_with(p)
                &&parent.is_none_or(|(_,n)|p.len()>n){parent=Some((j,p.len()));}
        }
        if let Some((j,n))=parent{
            out.extend([0,j as u8,(s.len()-n) as u8]);out.extend_from_slice(&s[n..]);
        }else{out.push(s.len() as u8);out.extend_from_slice(s);}
    }
    out
}
fn take<'a>(src:&mut &'a[u8],n:usize)->Result<&'a[u8]>{
    if n>src.len(){return Err("truncated phrase graph".into());}
    let(a,b)=src.split_at(n);*src=b;Ok(a)
}
fn get_len(src:&mut &[u8])->Result<usize>{
    usize::try_from(u64::from_le_bytes(take(src,8)?.try_into().unwrap())).map_err(|e|e.to_string())
}
fn put_len(out:&mut Vec<u8>,n:usize){out.extend_from_slice(&(n as u64).to_le_bytes());}
fn read_map(src:&mut &[u8],count:usize)->Result<Vec<Vec<u8>>>{
    let mut map:Vec<Vec<u8>>=Vec::with_capacity(count);
    for _ in 0..count{
        let mode=take(src,1)?[0] as usize;
        let s=if mode==0{
            let parent=take(src,1)?[0] as usize;
            let len=take(src,1)?[0] as usize;
            let p=map.get(parent).ok_or("forward phrase graph reference")?;
            if len==0||p.len()+len>MAX_PHRASE{return Err("invalid phrase suffix".into());}
            let mut s=p.clone();s.extend_from_slice(take(src,len)?);s
        }else{
            if mode>MAX_PHRASE{return Err("invalid phrase length".into());}
            take(src,mode)?.to_vec()
        };
        if s.len()<4{return Err("short phrase entry".into());}
        map.push(s);
    }
    Ok(map)
}
#[derive(Debug)]
pub struct Report{
    pub input_bytes:usize,pub output_bytes:usize,pub entries:usize,
    pub map_bytes:usize,pub tokens:usize,pub reference_tokens:usize,
    pub tag_bytes:usize,pub mode:u8,
}
pub fn encode(data:&[u8],cap:usize)->Result<Vec<u8>>{encode_report(data,cap).map(|x|x.0)}
pub fn encode_report(data:&[u8],cap:usize)->Result<(Vec<u8>,Report)>{
    let map=discover(data);
    let defs=serialize_map(&map);
    // Exact 4-byte prefix index; full equality is checked on every match.
    let mut index:HashMap<[u8;4],Vec<usize>>=HashMap::new();
    for(i,s)in map.iter().enumerate(){index.entry(s[..4].try_into().unwrap()).or_default().push(i);}
    for ids in index.values_mut(){ids.sort_unstable_by(|&a,&b|map[b].len().cmp(&map[a].len()).then(a.cmp(&b)));}
    let mut payload=Vec::new();let mut tags=Vec::new();let mut references=0usize;
    let mut i=0;
    while i<data.len(){
        let found=if data.len()-i>=4{
            let key:[u8;4]=data[i..i+4].try_into().unwrap();
            index.get(&key).and_then(|ids|ids.iter().copied().find(|&j|data[i..].starts_with(map[j])))
        }else{None};
        let pos=payload.len();
        if pos%8==0{tags.push(0u8);}
        if let Some(j)=found{
            tags[pos/8]|=1<<(pos%8);payload.push(j as u8);references+=1;i+=map[j].len();
        }else{payload.push(data[i]);i+=1;}
    }
    let mut adaptive=Vec::new();
    for(start,chunk)in tags.chunks(BLOCK/8).enumerate(){
        let n=(payload.len()-start*BLOCK).min(BLOCK);
        adaptive.extend(bm::plane(chunk,n));
        if adaptive.len()>=tags.len(){break;}
    }
    let(mode,mask)=if adaptive.len()<tags.len(){(2u8,adaptive)}else{(1,tags)};
    let total=31usize.checked_add(defs.len()).and_then(|n|n.checked_add(mask.len())).and_then(|n|n.checked_add(payload.len())).ok_or("phrase graph size overflow")?;
    let raw_total=13usize.checked_add(data.len()).ok_or("raw size overflow")?;
    let raw=total>=raw_total;
    let size=if raw{raw_total}else{total};
    if size>cap{return Err("phrase graph output limit".into());}
    let mut out=Vec::new();out.try_reserve_exact(size).map_err(|e|e.to_string())?;
    out.extend_from_slice(MAGIC);out.push(if raw{0}else{mode});put_len(&mut out,data.len());
    if raw{out.extend_from_slice(data);}else{
        out.extend_from_slice(&(map.len() as u16).to_le_bytes());
        put_len(&mut out,payload.len());put_len(&mut out,mask.len());
        out.extend_from_slice(&defs);out.extend_from_slice(&mask);out.extend_from_slice(&payload);
    }
    let report=Report{input_bytes:data.len(),output_bytes:out.len(),entries:if raw{0}else{map.len()},
        map_bytes:if raw{0}else{defs.len()},tokens:if raw{data.len()}else{payload.len()},
        reference_tokens:if raw{0}else{references},tag_bytes:if raw{0}else{mask.len()},mode:if raw{0}else{mode}};
    Ok((out,report))
}
pub fn decode(mut src:&[u8],expected:usize)->Result<Vec<u8>>{
    if take(&mut src,4)?!=MAGIC{return Err("invalid phrase graph magic".into());}
    let mode=take(&mut src,1)?[0];
    if get_len(&mut src)?!=expected{return Err("phrase graph length mismatch".into());}
    if mode==0{return if src.len()==expected{Ok(src.to_vec())}else{Err("raw phrase length mismatch".into())};}
    if !matches!(mode,1|2){return Err("invalid phrase graph mode".into());}
    let count=u16::from_le_bytes(take(&mut src,2)?.try_into().unwrap()) as usize;
    if count==0||count>MAP_LIMIT{return Err("invalid phrase map count".into());}
    let n=get_len(&mut src)?;let mask_len=get_len(&mut src)?;
    if n>expected||n<expected.div_ceil(MAX_PHRASE){return Err("invalid phrase token count".into());}
    let map=read_map(&mut src,count)?;
    let mut mask=take(&mut src,mask_len)?;
    let payload=take(&mut src,n)?;
    if !src.is_empty(){return Err("trailing phrase graph bytes".into());}
    if mode==1&&mask_len!=n.div_ceil(8){return Err("invalid dense tag size".into());}
    let mut out=Vec::new();out.try_reserve_exact(expected).map_err(|e|e.to_string())?;
    for chunk in payload.chunks(BLOCK){
        let packed=if mode==1{
            let p=take(&mut mask,chunk.len().div_ceil(8))?;
            if chunk.len()%8!=0&&p.last().is_some_and(|&b|b>>(chunk.len()%8)!=0){return Err("invalid tag padding".into());}
            p.to_vec()
        }else{bm::unplane(&mut mask,chunk.len())?};
        for(i,&b)in chunk.iter().enumerate(){
            if packed[i/8]&(1<<(i%8))!=0{
                let s=map.get(b as usize).ok_or("invalid phrase ID")?;
                if s.len()>expected-out.len(){return Err("phrase expansion exceeds output".into());}
                out.extend_from_slice(s);
            }else{
                if out.len()==expected{return Err("literal exceeds output".into());}
                out.push(b);
            }
        }
    }
    if !mask.is_empty()||out.len()!=expected{return Err("phrase graph output mismatch".into());}
    Ok(out)
}
#[cfg(test)]
mod tests{
    use super::*;
    #[test]fn prefix_dag(){
        let m=[&b"alpha"[..],&b"alphabet"[..],&b"alphabet soup"[..]];
        let a=serialize_map(&m);let mut src=a.as_slice();
        assert_eq!(read_map(&mut src,3).unwrap(),m.iter().map(|s|s.to_vec()).collect::<Vec<_>>());
        assert!(src.is_empty());assert!(a.len()<m.iter().map(|s|s.len()+1).sum::<usize>());
    }
    #[test]fn globally_repeated_phrases(){
        let data=b"alpha beta alpha beta alpha gamma ".repeat(20_000);
        let (a,r)=encode_report(&data,data.len()+100).unwrap();
        assert!(r.reference_tokens>0);assert!(a.len()<data.len());
        assert_eq!(decode(&a,data.len()).unwrap(),data);
    }
    #[test]fn mixed_and_empty(){
        for data in [vec![],vec![42],(0..=255u8).cycle().take(5000).collect(), "Grüße 世界 alpha beta ".repeat(100).into_bytes()]{
            let a=encode(&data,data.len()+13).unwrap();
            assert_eq!(decode(&a,data.len()).unwrap(),data);
            assert!(decode(&a[..a.len()-1],data.len()).is_err());
        }
    }
    #[test]fn singleton_discovery_does_not_underflow(){
        assert!(discover(b"unique different otherwise").is_empty());
    }
    #[test]fn rejects_forward_edge(){
        assert!(read_map(&mut &[0,0,1,b'x'][..],1).is_err());
    }
}
