use std::collections::{BTreeSet,HashMap};
type Poly = BTreeSet<Vec<usize>>;
fn toggle(p: &mut Poly, m: Vec<usize>) { if !p.insert(m.clone()) { p.remove(&m); } }
fn add(a: &Poly,b: &Poly)->Poly { let mut r=a.clone(); for m in b {toggle(&mut r,m.clone());} r }
fn mul(a:&Poly,b:&Poly,cap:usize)->Result<Poly,()> {
    let mut r=Poly::new();
    for x in a { for y in b { let mut z=x.clone(); z.extend(y); z.sort_unstable(); z.dedup(); toggle(&mut r,z); if r.len()>cap{return Err(());} } }
    Ok(r)
}
#[derive(Clone,Debug)]
enum Node { Zero, One, Var(usize), Xor(usize,usize), And(usize,usize) }
struct Circuit { nodes:Vec<Node> }
impl Circuit {
    fn new()->Self { Self{nodes:vec![Node::Zero,Node::One]} }
    fn push(&mut self,n:Node)->usize {let i=self.nodes.len();self.nodes.push(n);i}
    fn var(&mut self,i:usize)->usize {self.push(Node::Var(i))}
    fn xor(&mut self,a:usize,b:usize)->usize { if a==0{return b} if b==0{return a} if a==b{return 0} self.push(Node::Xor(a,b)) }
    fn and(&mut self,a:usize,b:usize)->usize {if a==0||b==0{return 0} if a==1{return b} if b==1||a==b{return a} self.push(Node::And(a,b))}
    fn restrict(&mut self,root:usize,assign:&[(usize,bool)])->usize {
        fn go(c:&mut Circuit,r:usize,a:&[(usize,bool)],memo:&mut HashMap<usize,usize>)->usize {
            if let Some(&v)=memo.get(&r){return v}
            let z=match c.nodes[r].clone() {
                Node::Zero=>0,Node::One=>1,Node::Var(i)=>a.iter().find(|&&(j,_)|i==j).map_or(r,|&(_,v)|v as usize),
                Node::Xor(x,y)=>{let x=go(c,x,a,memo);let y=go(c,y,a,memo);c.xor(x,y)},
                Node::And(x,y)=>{let x=go(c,x,a,memo);let y=go(c,y,a,memo);c.and(x,y)},
            }; memo.insert(r,z);z
        }
        go(self,root,assign,&mut HashMap::new())
    }
    fn derivative(&mut self,r:usize,i:usize)->usize {let a=self.restrict(r,&[(i,false)]);let b=self.restrict(r,&[(i,true)]);self.xor(a,b)}
    fn integrate(&mut self,g:&[usize],initial:bool)->usize {
        let mut f=initial as usize;
        for (i,&gi) in g.iter().enumerate(){let zeros:Vec<_>=(i..g.len()).map(|j|(j,false)).collect();let p=self.restrict(gi,&zeros);let v=self.var(i);let term=self.and(v,p);f=self.xor(f,term);}
        f
    }
    // Exact ANF expansion is resource-bounded: Err means unknown, never certified.
    fn anf(&self,r:usize,cap:usize)->Result<Poly,()> {
        fn go(c:&Circuit,r:usize,cap:usize,m:&mut HashMap<usize,Poly>)->Result<Poly,()> {
            if let Some(x)=m.get(&r){return Ok(x.clone())}
            let v=match c.nodes[r] {Node::Zero=>Poly::new(),Node::One=>[vec![]].into_iter().collect(),Node::Var(i)=>[vec![i]].into_iter().collect(),
                Node::Xor(a,b)=>add(&go(c,a,cap,m)?,&go(c,b,cap,m)?),Node::And(a,b)=>mul(&go(c,a,cap,m)?,&go(c,b,cap,m)?,cap)? }; if v.len()>cap{return Err(())} m.insert(r,v.clone());Ok(v)
        } go(self,r,cap,&mut HashMap::new())
    }
    fn certify(&mut self,g:&[usize],f:usize,cap:usize)->Result<bool,()> {
        for (i,&gi) in g.iter().enumerate(){ let df=self.derivative(f,i);let e=self.xor(df,gi);if !self.anf(e,cap)?.is_empty(){return Ok(false)} }
        Ok(true)
    }
}
#[cfg(test)] mod tests {
use super::*;
#[test] fn factorized_integration_beyond_word_size(){let mut c=Circuit::new();let mut f=1;for i in 0..130 {let v=c.var(i);f=c.and(f,v)}let g:Vec<_>=(0..130).map(|i|c.derivative(f,i)).collect();let recovered=c.integrate(&g,false);assert_eq!(c.certify(&g,recovered,500),Ok(true));assert_eq!(c.anf(recovered,500).unwrap(),c.anf(f,500).unwrap());}
#[test] fn rejects_nonintegrable_and_reports_unknown(){let mut c=Circuit::new();let x=c.var(0);let one=1;let g=vec![x,one];let f=c.integrate(&g,false);assert_eq!(c.certify(&g,f,10),Ok(false)); let mut z=1;for i in 0..5 {let v=c.var(i);let a=c.xor(v,1);z=c.and(z,a)}assert!(c.anf(z,2).is_err());}
#[test] fn characteristic_two_and_idempotence(){let mut c=Circuit::new();let x=c.var(70);let y=c.var(131);let a=c.xor(x,y);let p=c.and(a,a);assert_eq!(c.anf(p,4).unwrap(),[vec![70],vec![131]].into_iter().collect());}
}
fn main(){println!("Run with rustc --test circuit.rs -O -o /tmp/pnp_circuit_test && /tmp/pnp_circuit_test");}
