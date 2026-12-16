//! Independent experimental extension using the public CMIX predictor API.
//! The residual models are generic, not imported from a private repository.
use cmix_rs::coder::{ByteSink, Decoder, Encoder, Predictor, SliceSource};
use cmix_rs::orchestrator::{CmixPredictor, Config};
use crate::Result;

const SCALE:u64=65_536;
const WEIGHT:u64=1<<24;
const RESET_BITS:usize=4096;
const HEADER:usize=40;

#[derive(Clone, Copy)]
struct Counter {zero:u32,one:u32}
impl Counter {
    fn new()->Self{Self{zero:0,one:0}}
    fn probability(self)->u64 {
        // KT (half-count) binary estimate, quantized to the coder precision.
        ((2*u64::from(self.one)+1)*SCALE/(2*(u64::from(self.zero)+u64::from(self.one)+1))).clamp(1,SCALE-1)
    }
    fn observe(&mut self,bit:u8){
        if self.zero+self.one>=32768 {
            self.zero=self.zero.div_ceil(2);self.one=self.one.div_ceil(2);
        }
        if bit==0 {self.zero+=1;} else {self.one+=1;}
    }
}

/// A full binary prefix tree over XOR residual bytes. Shared across predicted
/// byte values: the expert models residuals rather than absolute symbols.
struct Residual {
    counts:[Counter;256],
    node:usize,
}
impl Residual {
    fn new()->Self{Self{counts:[Counter::new();256],node:1}}
    fn predict(&self,expected_bit:u8)->u64 {
        let q=self.counts[self.node].probability();
        if expected_bit==0{q}else{SCALE-q}
    }
    fn observe(&mut self,expected_bit:u8,actual:u8){
        let e=expected_bit^actual;
        self.counts[self.node].observe(e);
        self.node=2*self.node+usize::from(e);
        if self.node>=256 {self.node=1;}
    }
}

struct Augmented {
    base:CmixPredictor,
    copy:Residual,
    affine:Residual,
    weights:[u64;3],
    cached:[u64;3],
    previous:u8,
    older:u8,
    current:u8,
    bit_index:u8,
    seen:usize,
    reset:usize,
}
fn initial_weights()->[u64;3]{
    // Fixed initial prior: 1/2 CMIX, 1/4 each residual expert.
    [WEIGHT/2,WEIGHT/4,WEIGHT/4]
}
fn quantize(p:f32)->u64{1+(65_534.0*p.clamp(0.0,1.0)) as u64}
fn coder_probability(q:u64)->f32{
    // Midpoint of the upstream coder's quantization interval.
    (((q-1) as f32+0.5)/65_534.0).min(1.0)
}
fn mix(weights:[u64;3],p:[u64;3])->u64{
    let numerator:u64=weights.iter().zip(p).map(|(&w,q)|w*q).sum();
    let denominator:u64=weights.iter().sum();
    ((numerator+denominator/2)/denominator).clamp(1,SCALE-1)
}
fn posterior(weights:[u64;3],p:[u64;3],bit:u8)->[u64;3]{
    let likelihood=p.map(|q|if bit==1{q}else{SCALE-q});
    let v=std::array::from_fn::<u64,3,_>(|i|weights[i]*likelihood[i]);
    let sum:u64=v.iter().sum();
    // Normalize with an integer floor of one. Bounded: WEIGHT*SCALE*WEIGHT <= 2^64.
    let mut next=v.map(|x|((u128::from(x)*u128::from(WEIGHT))/u128::from(sum)) as u64);
    for w in &mut next {*w=(*w).max(1);}
    next
}
impl Augmented {
    fn new(vocab:Vec<bool>,config:Config)->Self {
        Self{base:CmixPredictor::new(vocab,config),copy:Residual::new(),affine:Residual::new(),
             weights:initial_weights(),cached:[SCALE/2;3],previous:0,older:0,current:0,
             bit_index:0,seen:0,reset:0}
    }
    fn expected(&self)->(u8,u8) {
        let affine=if self.seen<2{self.previous}else{
            self.previous.wrapping_add(self.previous.wrapping_sub(self.older))
        };
        let shift=7-self.bit_index;
        ((self.previous>>shift)&1,(affine>>shift)&1)
    }
}
impl Predictor for Augmented {
    fn predict(&mut self)->f32{
        if self.reset==RESET_BITS {self.weights=initial_weights();self.reset=0;}
        let (c,a)=self.expected();
        self.cached=[quantize(self.base.predict()),self.copy.predict(c),self.affine.predict(a)];
        coder_probability(mix(self.weights,self.cached))
    }
    fn perceive(&mut self,bit:i32){
        let b=bit as u8;
        let (c,a)=self.expected();
        self.weights=posterior(self.weights,self.cached,b);
        self.copy.observe(c,b);self.affine.observe(a,b);
        self.base.perceive(bit);
        self.current=(self.current<<1)|b;
        self.bit_index+=1;self.reset+=1;
        if self.bit_index==8 {
            self.older=self.previous;self.previous=self.current;
            self.current=0;self.bit_index=0;self.seen=self.seen.saturating_add(1);
        }
    }
}


const TABLE_SIZE:usize=1<<16;
#[derive(Clone,Copy)]
struct Entry{key:u64,count:Counter}
struct ContextTable{slots:Box<[Option<Entry>]>}
impl ContextTable{
    fn new()->Self{Self{slots:vec![None;TABLE_SIZE].into_boxed_slice()}}
    fn index(key:u64)->usize{
        // Hash for placement only. The full key is checked on every access.
        let mut x=key;
        x=(x^(x>>30)).wrapping_mul(0xbf58476d1ce4e5b9);
        x=(x^(x>>27)).wrapping_mul(0x94d049bb133111eb);
        ((x^(x>>31)) as usize)&(TABLE_SIZE-1)
    }
    fn probability(&self,key:u64)->Option<u64>{
        self.slots[Self::index(key)].filter(|e|e.key==key).map(|e|e.count.probability())
    }
    fn observe(&mut self,key:u64,bit:u8){
        let slot=&mut self.slots[Self::index(key)];
        if !slot.is_some_and(|e|e.key==key){*slot=Some(Entry{key,count:Counter::new()});}
        if let Some(e)=slot {e.count.observe(bit);}
    }
}
// Same relative suffix and prefix imply the same key, exactly, irrespective
// of the absolute XOR offset. No assertion about real-world distributions.
fn context_key(history:&[u8;8],order:usize,prefix:u8)->u64{
    let mut key=u64::from(prefix);
    for j in 1..order{key|=u64::from(history[j]^history[0])<<(8*j);}
    key
}
fn byte_class(b:u8)->usize{
    match b{b'a'..=b'z'=>0,b'A'..=b'Z'=>1,b'0'..=b'9'=>2,
        b' '|b'\t'|b'\r'|b'\n'=>3,b'<'|b'>'|b'/'|b'='|b'['|b']'|b'{'|b'}'=>4,
        0..=31|127=>5,128..=255=>6,_=>7}
}
#[derive(Clone,Copy)]
struct Gate{weights:[u64;3],steps:usize}
struct ContextAugmented{
    base:Augmented,
    short:ContextTable,long:ContextTable,
    history:[u8;8],prefix:u8,filled:usize,
    gates:[Gate;64],cached:[u64;3],group:usize,
}
impl ContextAugmented{
    fn new(vocab:Vec<bool>,config:Config)->Self{
        Self{base:Augmented::new(vocab,config),short:ContextTable::new(),long:ContextTable::new(),
             history:[0;8],prefix:1,filled:0,
             gates:[Gate{weights:initial_weights(),steps:0};64],cached:[SCALE/2;3],group:0}
    }
    fn expected_bit(&self)->u8{(self.history[0]>>(7-self.base.bit_index))&1}
    fn probability(&self,table:&ContextTable,order:usize,fallback:u64)->u64{
        if self.filled<order{return fallback;}
        let Some(q)=table.probability(context_key(&self.history,order,self.prefix)) else{return fallback};
        if self.expected_bit()==0{q}else{SCALE-q}
    }
}
impl Predictor for ContextAugmented{
    fn predict(&mut self)->f32{
        let p=quantize(self.base.predict());
        let s=self.probability(&self.short,3,p);
        let l=self.probability(&self.long,8,s);
        self.cached=[p,s,l];
        self.group=8*byte_class(self.history[0])+usize::from(self.base.bit_index);
        let g=&mut self.gates[self.group];
        if g.steps==RESET_BITS{g.weights=initial_weights();g.steps=0;}
        coder_probability(mix(g.weights,self.cached))
    }
    fn perceive(&mut self,bit:i32){
        let b=bit as u8;let residual=b^self.expected_bit();
        let g=&mut self.gates[self.group];
        g.weights=posterior(g.weights,self.cached,b);g.steps+=1;
        if self.filled>=3{self.short.observe(context_key(&self.history,3,self.prefix),residual);}
        if self.filled>=8{self.long.observe(context_key(&self.history,8,self.prefix),residual);}
        let finished=self.base.bit_index==7;
        let byte=(self.base.current<<1)|b;
        self.base.perceive(bit);
        if finished{
            self.history.rotate_right(1);self.history[0]=byte;
            self.filled=(self.filled+1).min(8);self.prefix=1;
        }else{self.prefix=(self.prefix<<1)|residual;}
    }
}

enum Model{Residual(Augmented),Context(ContextAugmented)}
impl Predictor for Model{
    fn predict(&mut self)->f32{match self{Self::Residual(m)=>m.predict(),Self::Context(m)=>m.predict()}}
    fn perceive(&mut self,bit:i32){match self{Self::Residual(m)=>m.perceive(bit),Self::Context(m)=>m.perceive(bit)}}
}
fn model(vocab:Vec<bool>,config:Config,context:bool)->Model{
    if context{Model::Context(ContextAugmented::new(vocab,config))}
    else{Model::Residual(Augmented::new(vocab,config))}
}

struct Sink{bytes:Vec<u8>,cap:usize,overflow:bool}
impl ByteSink for Sink{
    fn put(&mut self,b:u8){
        if self.bytes.len()<self.cap {self.bytes.push(b);}else{self.overflow=true;}
    }
}
fn vocabulary(data:&[u8])->[u8;32]{
    let mut mask=[0u8;32];
    for &b in data{mask[usize::from(b)/8]|=1<<(b%8);}
    mask
}
fn expand(mask:&[u8])->Vec<bool>{
    (0..256).map(|i|mask[i/8]&(1<<(i%8))!=0).collect()
}
pub fn encode(data:&[u8],config:Config,cap:usize)->Result<Vec<u8>>{encode_mode(data,config,cap,false)}
pub fn encode_context(data:&[u8],config:Config,cap:usize)->Result<Vec<u8>>{encode_mode(data,config,cap,true)}
fn encode_mode(data:&[u8],config:Config,cap:usize,context:bool)->Result<Vec<u8>>{
    if cap<HEADER{return Err("residual CMIX header exceeds cap".into());}
    let mask=vocabulary(data);
    let mut header=(data.len() as u64).to_be_bytes().to_vec();
    header.extend_from_slice(&mask);
    let mut encoder=Encoder::new(Sink{bytes:header,cap,overflow:false},model(expand(&mask),config,context));
    for &byte in data{for i in (0..8).rev(){encoder.encode(i32::from((byte>>i)&1));}}
    encoder.flush();
    let (sink,_)=encoder.into_inner();
    if sink.overflow{return Err("residual CMIX stage exceeds cap".into());}
    Ok(sink.bytes)
}
pub fn decode(data:&[u8],expected:usize,config:Config)->Result<Vec<u8>>{decode_mode(data,expected,config,false)}
pub fn decode_context(data:&[u8],expected:usize,config:Config)->Result<Vec<u8>>{decode_mode(data,expected,config,true)}
fn decode_mode(data:&[u8],expected:usize,config:Config,context:bool)->Result<Vec<u8>>{
    if data.len()<HEADER+1||u64::from_be_bytes(data[..8].try_into().unwrap())!=expected as u64{
        return Err("invalid residual CMIX length".into());
    }
    let mut decoder=Decoder::new(SliceSource{data:&data[HEADER..],pos:0},
        model(expand(&data[8..HEADER]),config,context));
    let mut out=Vec::new();
    out.try_reserve_exact(expected).map_err(|e|e.to_string())?;
    for _ in 0..expected{
        let mut b=0u8;
        for _ in 0..8{b=(b<<1)|decoder.decode() as u8;}
        out.push(b);
    }
    Ok(out)
}

#[cfg(test)]
mod tests{
    use super::*;
    #[test]fn residual_shared_under_xor(){
        let mut r=Residual::new();
        for _ in 0..32{
            for i in (0..8).rev(){let b=(0xa5u8>>i)&1;r.observe(b,b);}
        }
        assert!(r.predict(0)<SCALE/32);
        assert!(r.predict(1)>SCALE-SCALE/32);
        assert_eq!(r.node,1);
    }
    #[test]fn weights_and_coder_quantization(){
        for q in 1..SCALE{assert_eq!(quantize(coder_probability(q)),q);}
        let mut w=initial_weights();
        let p=[SCALE/2,1,SCALE-1];
        for _ in 0..100 {w=posterior(w,p,1);}
        assert!(w[2]>w[0]);assert!(w.iter().all(|&x|x>0));
        assert!(mix(w,p)>SCALE*9/10);
    }
    #[test]fn exact_normalized_key(){
        let a=[0x12,0x33,0x56,0x88,0x19,0xc0,0x01,0x02];
        let b=a.map(|x|x^0xa5);
        for n in [3,8]{for p in [1,17,255]{assert_eq!(context_key(&a,n,p),context_key(&b,n,p));}}
        let mut c=b;c[7]^=1;assert_ne!(context_key(&a,8,1),context_key(&c,8,1));
        assert_ne!(context_key(&a,8,1),context_key(&a,8,2));
    }
    #[test]fn collision_never_implies_equivalence(){
        let mut t=ContextTable::new();let a=1;let index=ContextTable::index(a);
        let b=(2..u64::MAX).find(|&x|ContextTable::index(x)==index).unwrap();
        t.observe(a,1);assert!(t.probability(a).is_some());assert_eq!(t.probability(b),None);
        t.observe(b,0);assert_eq!(t.probability(a),None);assert!(t.probability(b).is_some());
    }
    #[test]fn context_roundtrip(){
        let data=b"abcdefghi abcdefghi abcdefghi 0123456789";
        let a=encode_context(data,Config::tiny(),1<<20).unwrap();
        assert_eq!(decode_context(&a,data.len(),Config::tiny()).unwrap(),data);
    }
    #[test]fn augmented_tiny_roundtrip(){
        let data=b"abcabcabc 1234567890";
        let a=encode(data,Config::tiny(),1<<20).unwrap();
        assert_eq!(decode(&a,data.len(),Config::tiny()).unwrap(),data);
    }
}
