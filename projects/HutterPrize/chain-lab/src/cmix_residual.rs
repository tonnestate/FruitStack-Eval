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
pub fn encode(data:&[u8],config:Config,cap:usize)->Result<Vec<u8>>{
    if cap<HEADER{return Err("residual CMIX header exceeds cap".into());}
    let mask=vocabulary(data);
    let mut header=(data.len() as u64).to_be_bytes().to_vec();
    header.extend_from_slice(&mask);
    let mut encoder=Encoder::new(Sink{bytes:header,cap,overflow:false},Augmented::new(expand(&mask),config));
    for &byte in data{for i in (0..8).rev(){encoder.encode(i32::from((byte>>i)&1));}}
    encoder.flush();
    let (sink,_)=encoder.into_inner();
    if sink.overflow{return Err("residual CMIX stage exceeds cap".into());}
    Ok(sink.bytes)
}
pub fn decode(data:&[u8],expected:usize,config:Config)->Result<Vec<u8>>{
    if data.len()<HEADER+1||u64::from_be_bytes(data[..8].try_into().unwrap())!=expected as u64{
        return Err("invalid residual CMIX length".into());
    }
    let mut decoder=Decoder::new(SliceSource{data:&data[HEADER..],pos:0},
        Augmented::new(expand(&data[8..HEADER]),config));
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
    #[test]fn augmented_tiny_roundtrip(){
        let data=b"abcabcabc 1234567890";
        let a=encode(data,Config::tiny(),1<<20).unwrap();
        assert_eq!(decode(&a,data.len(),Config::tiny()).unwrap(),data);
    }
}
