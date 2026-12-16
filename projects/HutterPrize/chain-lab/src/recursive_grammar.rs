//! Bounded recursive pair grammar with independently coded lanes.
//! A public, generic experiment; not a port of private research code.
use crate::Result;
use std::collections::HashMap;

const MAGIC:&[u8;4]=b"RGL1";
const BLOCK:usize=65_536;
const MAX_RULES:usize=256;
const RAW:u16=u16::MAX;
const WORK_FACTOR:usize=32;

#[derive(Debug)]
struct Block {rules:Vec<(u16,u16)>,tokens:Vec<u16>}
fn build(data:&[u8])->Block {
    let mut tokens:Vec<u16>=data.iter().map(|&x|u16::from(x)).collect();
    let mut rules=Vec::new();
    let mut remaining=data.len().saturating_mul(WORK_FACTOR);
    while rules.len()<MAX_RULES && tokens.len()>1 && remaining>=tokens.len() {
        remaining-=tokens.len();
        // Count disjoint occurrences, including the overlapping AA case.
        let mut counts:HashMap<(u16,u16),(usize,usize)>=HashMap::new();
        for (i,p) in tokens.windows(2).enumerate(){
            let pair=(p[0],p[1]);
            let entry=counts.entry(pair).or_insert((0,0));
            if entry.0==0 || i>=entry.1+2 {
                entry.0+=1;entry.1=i;
            }
        }
        let best=counts.into_iter().filter(|(_,v)|v.0>=5)
            .max_by(|(a,x),(b,y)|x.0.cmp(&y.0).then_with(||b.cmp(a)));
        let Some((pair,(count,_)))=best else{break};
        let id=256+rules.len() as u16;
        let mut next=Vec::with_capacity(tokens.len()-count);
        let mut i=0;
        while i<tokens.len(){
            if i+1<tokens.len() && (tokens[i],tokens[i+1])==pair{
                next.push(id);i+=2;
            }else{next.push(tokens[i]);i+=1;}
        }
        // Each replacement removes exactly one top-level token.
        debug_assert_eq!(next.len()+count,tokens.len());
        rules.push(pair);tokens=next;
    }
    Block{rules,tokens}
}
fn take<'a>(src:&mut &'a [u8],n:usize)->Result<&'a[u8]>{
    if n>src.len(){return Err("truncated grammar stream".into());}
    let (a,b)=src.split_at(n);*src=b;Ok(a)
}
fn u16_read(src:&mut &[u8])->Result<u16>{Ok(u16::from_le_bytes(take(src,2)?.try_into().unwrap()))}
fn u32_read(src:&mut &[u8])->Result<u32>{Ok(u32::from_le_bytes(take(src,4)?.try_into().unwrap()))}
fn append(out:&mut Vec<u8>,src:&[u8],cap:usize)->Result<()>{
    if src.len()>cap.saturating_sub(out.len()){return Err("grammar output limit exceeded".into());}
    out.extend_from_slice(src);Ok(())
}
pub fn encode(data:&[u8],cap:usize)->Result<Vec<u8>>{
    if cap<12{return Err("grammar header exceeds cap".into());}
    let mut meta=MAGIC.to_vec();meta.extend_from_slice(&(data.len() as u64).to_le_bytes());
    let mut definitions=Vec::new();let mut tags=Vec::new();let mut values=Vec::new();
    for chunk in data.chunks(BLOCK){
        let b=build(chunk);
        let grammar_cost=b.rules.len()*4+b.tokens.len().div_ceil(8)+b.tokens.len();
        // Raw/grammar decision is local serialized-size minimization. A larger
        // representation might benefit another codec; this variant doesn't try it.
        if grammar_cost>=chunk.len(){
            append(&mut meta,&RAW.to_le_bytes(),cap)?;
            append(&mut meta,&(chunk.len() as u32).to_le_bytes(),cap)?;
            append(&mut values,chunk,cap)?;
        }else{
            append(&mut meta,&(b.rules.len() as u16).to_le_bytes(),cap)?;
            append(&mut meta,&(b.tokens.len() as u32).to_le_bytes(),cap)?;
            for (a,b) in b.rules{
                append(&mut definitions,&a.to_le_bytes(),cap)?;
                append(&mut definitions,&b.to_le_bytes(),cap)?;
            }
            let mut mask=vec![0u8;b.tokens.len().div_ceil(8)];
            for (i,&id) in b.tokens.iter().enumerate(){
                if id>=256 {mask[i/8]|=1<<(i%8);}
                append(&mut values,&[id as u8],cap)?;
            }
            append(&mut tags,&mask,cap)?;
        }
        let total=meta.len().checked_add(definitions.len()).and_then(|v|v.checked_add(tags.len())).and_then(|v|v.checked_add(values.len())).ok_or("grammar size overflow")?;
        if total>cap{return Err("grammar output limit exceeded".into());}
    }
    append(&mut meta,&definitions,cap)?;append(&mut meta,&tags,cap)?;append(&mut meta,&values,cap)?;
    Ok(meta)
}
#[derive(Clone,Copy)]
struct Meta{rules:u16,tokens:usize,plain:usize}
pub fn decode(mut data:&[u8],expected:usize)->Result<Vec<u8>>{
    if take(&mut data,4)?!=MAGIC{return Err("invalid grammar magic".into());}
    let len=u64::from_le_bytes(take(&mut data,8)?.try_into().unwrap());
    if len!=expected as u64{return Err("grammar length mismatch".into());}
    let blocks=expected.div_ceil(BLOCK);
    if blocks>data.len()/6{return Err("truncated grammar metadata".into());}
    let mut metadata=Vec::new();metadata.try_reserve_exact(blocks).map_err(|e|e.to_string())?;
    let(mut defs_len,mut tags_len,mut values_len)=(0usize,0usize,0usize);
    for i in 0..blocks{
        let rules=u16_read(&mut data)?;
        let tokens=u32_read(&mut data)? as usize;
        let plain=(expected-i*BLOCK).min(BLOCK);
        if tokens==0||tokens>plain|| (rules==RAW&&tokens!=plain) || (rules!=RAW&&usize::from(rules)>MAX_RULES){
            return Err("invalid grammar metadata".into());
        }
        if rules!=RAW{
            defs_len=defs_len.checked_add(usize::from(rules)*4).ok_or("grammar size overflow")?;
            tags_len=tags_len.checked_add(tokens.div_ceil(8)).ok_or("grammar size overflow")?;
        }
        values_len=values_len.checked_add(tokens).ok_or("grammar size overflow")?;
        metadata.push(Meta{rules,tokens,plain});
    }
    let mut definitions=take(&mut data,defs_len)?;
    let mut tags=take(&mut data,tags_len)?;
    let mut values=take(&mut data,values_len)?;
    if !data.is_empty(){return Err("trailing grammar bytes".into());}
    let mut out=Vec::new();out.try_reserve_exact(expected).map_err(|e|e.to_string())?;
    let mut stack=Vec::with_capacity(MAX_RULES+1);
    for m in metadata{
        let payload=take(&mut values,m.tokens)?;
        if m.rules==RAW{out.extend_from_slice(payload);continue;}
        let mask=take(&mut tags,m.tokens.div_ceil(8))?;
        let mut rules=Vec::<(u16,u16)>::with_capacity(usize::from(m.rules));
        let mut lengths=Vec::<usize>::with_capacity(usize::from(m.rules));
        for i in 0..m.rules{
            let a=u16_read(&mut definitions)?;let b=u16_read(&mut definitions)?;
            let limit=256+i;
            if a>=limit||b>=limit{return Err("cyclic or forward grammar reference".into());}
            let length=|id:u16|if id<256{1}else{lengths[usize::from(id-256)]};
            let n=length(a).checked_add(length(b)).ok_or("grammar expansion overflow")?;
            if n>m.plain{return Err("grammar rule exceeds block".into());}
            rules.push((a,b));lengths.push(n);
        }
        let start=out.len();
        for (i,&b) in payload.iter().enumerate(){
            let id=u16::from(b)+if mask[i/8]&(1<<(i%8))!=0{256}else{0};
            let n=if id<256{1}else{*lengths.get(usize::from(id-256)).ok_or("invalid grammar token")?};
            if n>m.plain-(out.len()-start){return Err("grammar block expansion exceeds length".into());}
            stack.push(id);
            while let Some(sym)=stack.pop(){
                if sym<256{out.push(sym as u8);}
                else{
                    let &(a,b)=rules.get(usize::from(sym-256)).ok_or("invalid grammar reference")?;
                    stack.push(b);stack.push(a);
                }
            }
        }
        if out.len()-start!=m.plain{return Err("grammar block length mismatch".into());}
    }
    if out.len()!=expected{return Err("grammar length mismatch".into());}
    Ok(out)
}

#[cfg(test)]
mod tests{
    use super::*;
    #[test]fn recursive_pairs(){
        let data=b"abcabcabcabc".repeat(4096);
        let b=build(&data);
        assert!(b.rules.iter().any(|&(a,b)|a>=256||b>=256));
        let encoded=encode(&data,data.len()+100).unwrap();
        assert!(encoded.len()<data.len()/10);
        assert_eq!(decode(&encoded,data.len()).unwrap(),data);
    }
    #[test]fn multiple_blocks_and_all_bytes(){
        let mut data=(0..=255u8).cycle().take(BLOCK+11).collect::<Vec<_>>();
        data.extend((0..=255u8).rev().cycle().take(BLOCK));
        let encoded=encode(&data,data.len()+100).unwrap();
        assert_eq!(decode(&encoded,data.len()).unwrap(),data);
    }
    #[test]fn overlapping_pairs(){
        let data=vec![42;65535];
        let encoded=encode(&data,data.len()+100).unwrap();
        assert_eq!(decode(&encoded,data.len()).unwrap(),data);
    }
    #[test]fn empty_and_corrupt(){
        assert_eq!(decode(&encode(b"",12).unwrap(),0).unwrap(),b"");
        assert!(decode(b"RGL1",0).is_err());
        let mut x=encode(&[3;1000],2000).unwrap();x.pop();
        assert!(decode(&x,1000).is_err());
    }
}
