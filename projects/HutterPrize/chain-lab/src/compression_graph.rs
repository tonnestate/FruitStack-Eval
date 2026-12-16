//! Bounded exact-state compression graph. Nodes are payloads, edges codecs.
//! Paths carry reconstruction metadata. No hash-only or semantic deduplication.
use crate::{fingerprint,encode_stage,decode_stage,decode_chain,frame,known,Stage,Result,MAX_STAGES};
use std::{collections::{HashMap,hash_map::DefaultHasher},hash::{Hash,Hasher},time::Instant};

#[derive(Debug,Clone)]
pub struct Limits{
    pub depth:usize,
    pub attempts:usize,
    pub stage_bytes:usize,
    /// Sum of retained unique payload lengths, not total process RSS.
    pub retained_bytes:usize,
}
#[derive(Debug,Clone)]
pub struct Node{
    pub id:usize,pub bytes:usize,
    pub fingerprint:fingerprint::Fingerprint,
}
#[derive(Debug,Clone)]
pub struct Edge{
    pub from:usize,pub to:Option<usize>,pub depth:usize,
    pub codec:String,pub bytes:usize,pub frame_bytes:usize,
    pub elapsed_ms:u128,
}
#[derive(Debug)]
pub struct Graph{
    pub nodes:Vec<Node>,pub edges:Vec<Edge>,
    pub errors:Vec<(usize,usize,String,String)>,
    pub attempts:usize,pub deduplicated:usize,pub dominated:usize,
    pub memory_skips:usize,pub retained_bytes:usize,
    pub budget_exhausted:bool,
    pub best_path:Vec<String>,pub best_archive:Vec<u8>,
}
struct Pool{
    data:Vec<Vec<u8>>,nodes:Vec<Node>,buckets:HashMap<u64,Vec<usize>>,
    bytes:usize,cap:usize,
}
impl Pool{
    fn new(cap:usize)->Self{Self{data:Vec::new(),nodes:Vec::new(),buckets:HashMap::new(),bytes:0,cap}}
    fn key(data:&[u8])->u64{let mut h=DefaultHasher::new();data.hash(&mut h);h.finish()}
    fn intern(&mut self,data:Vec<u8>)->(Option<usize>,bool){
        let key=Self::key(&data);self.intern_key(data,key)
    }
    fn intern_key(&mut self,data:Vec<u8>,key:u64)->(Option<usize>,bool){
        if let Some(ids)=self.buckets.get(&key){
            for &id in ids{
                if self.data[id]==data{return(Some(id),true);}
            }
        }
        if data.len()>self.cap.saturating_sub(self.bytes){return(None,false);}
        let id=self.data.len();
        self.bytes+=data.len();
        self.nodes.push(Node{id,bytes:data.len(),fingerprint:fingerprint::analyze(&data)});
        self.data.push(data);self.buckets.entry(key).or_default().push(id);
        (Some(id),false)
    }
}
#[derive(Clone)]
struct State{node:usize,path:Vec<Stage>,header:usize}
fn cost(name:&str)->usize{17+name.len()}
/// Breadth-first exploration. At identical payload and depth, the cheaper
/// prefix header dominates because future encoders depend only on payload,
/// not on the previous path. No dominance across different bytes.
pub fn optimize(input:&[u8],names:&[&str],limits:Limits)->Result<Graph>{
    if limits.depth>MAX_STAGES||input.len()>limits.stage_bytes||input.len()>limits.retained_bytes{
        return Err("invalid graph limits".into());
    }
    if names.iter().any(|n|!known(n)||n.len()>255){return Err("unknown graph codec".into());}
    let mut names=names.to_vec();names.sort_unstable();names.dedup();
    let mut pool=Pool::new(limits.retained_bytes);
    let root=pool.intern(input.to_vec()).0.ok_or("root allocation limit")?;
    let mut frontier=vec![State{node:root,path:Vec::new(),header:5}];
    let mut result=Graph{nodes:Vec::new(),edges:Vec::new(),errors:Vec::new(),attempts:0,deduplicated:0,dominated:0,
        memory_skips:0,retained_bytes:0,budget_exhausted:false,best_path:Vec::new(),best_archive:frame(input,&[])};
    'layers:for depth in 1..=limits.depth{
        // Stable ordering, lower current frame size first within a layer.
        frontier.sort_by_key(|s|(s.header.saturating_add(pool.data[s.node].len()),s.node));
        let mut next=Vec::<State>::new();
        let mut positions=HashMap::<usize,usize>::new();
        for state in &frontier{
            let ranking=fingerprint::rank(&pool.nodes[state.node].fingerprint,&names);
            for priority in ranking{
                if result.attempts>=limits.attempts{result.budget_exhausted=true;break 'layers;}
                result.attempts+=1;
                let name=priority.name;
                let start=Instant::now();
                let input=&pool.data[state.node];
                let encoded=match encode_stage(&name,input,limits.stage_bytes){
                    Ok(v)=>v,Err(e)=>{result.errors.push((state.node,depth,name,e));continue;}
                };
                let elapsed=start.elapsed();
                match decode_stage(&name,&encoded,input.len()){
                    Ok(back) if back.as_slice()==input.as_slice()=>{},
                    Ok(_)=>{result.errors.push((state.node,depth,name,"inverse mismatch".into()));continue;}
                    Err(e)=>{result.errors.push((state.node,depth,name,e));continue;}
                }
                let mut path=state.path.clone();
                path.push(Stage{name:name.clone(),input_len:input.len(),output_len:encoded.len(),elapsed});
                let header=state.header.checked_add(cost(&name)).ok_or("graph frame size overflow")?;
                let frame_bytes=header.checked_add(encoded.len()).ok_or("graph frame size overflow")?;
                if frame_bytes<result.best_archive.len(){
                    result.best_archive=frame(&encoded,&path);
                    result.best_path=path.iter().map(|s|s.name.clone()).collect();
                }
                let bytes=encoded.len();
                let(to,duplicate)=pool.intern(encoded);
                result.deduplicated+=usize::from(duplicate);
                result.edges.push(Edge{from:state.node,to,depth,codec:name,bytes,frame_bytes,elapsed_ms:elapsed.as_millis()});
                if let Some(id)=to{
                    if depth<limits.depth{
                        let candidate=State{node:id,path,header};
                        if let Some(&j)=positions.get(&id){
                            result.dominated+=1;
                            if header<next[j].header{next[j]=candidate;}
                        }else{positions.insert(id,next.len());next.push(candidate);}
                    }
                }else if depth<limits.depth{result.memory_skips+=1;}
            }
        }
        if next.is_empty(){break;}
        frontier=next;
    }
    if decode_chain(&result.best_archive,limits.stage_bytes)?.as_slice()!=input{
        return Err("best graph path inverse mismatch".into());
    }
    result.retained_bytes=pool.bytes;result.nodes=pool.nodes;
    Ok(result)
}
#[cfg(test)]
mod tests{
    use super::*;
    #[test]fn collisions_require_exact_equality(){
        let mut p=Pool::new(8);
        assert_eq!(p.intern_key(vec![1,2],0),(Some(0),false));
        assert_eq!(p.intern_key(vec![2,1],0),(Some(1),false));
        assert_eq!(p.intern_key(vec![1,2],0),(Some(0),true));
        assert_eq!(p.bytes,4);
        assert_eq!(p.intern_key(vec![7;5],0),(None,false));
    }
    #[test]fn same_as_exhaustive_within_limits(){
        let data=b"alpha beta alpha beta ".repeat(100);
        let names=["nibble-bitmap","rank-bitplanes","global-phrase-map"];
        let limits=Limits{depth:2,attempts:12,stage_bytes:1<<20,retained_bytes:1<<22};
        let g=optimize(&data,&names,limits).unwrap();
        let s=crate::search(&data,&names,2,12,1<<20).unwrap();
        let best=s.candidates.iter().map(|c|c.archive_bytes).min().unwrap().min(data.len()+5);
        assert_eq!(g.best_archive.len(),best);
        assert!(g.errors.is_empty());assert!(!g.budget_exhausted);assert_eq!(g.memory_skips,0);
    }
    #[test]fn budget_and_raw(){
        let data=b"abc";
        let g=optimize(data,&["global-phrase-map"],Limits{depth:3,attempts:0,stage_bytes:100,retained_bytes:100}).unwrap();
        assert_eq!(g.attempts,0);assert!(g.budget_exhausted);
        assert_eq!(g.best_archive.len(),data.len()+5);
        assert!(g.best_path.is_empty());
    }
}
