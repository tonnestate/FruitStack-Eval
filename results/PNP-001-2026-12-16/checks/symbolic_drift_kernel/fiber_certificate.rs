use super::{q, Clause};
use serde_json::{json, Value};

pub fn construct(cs: &[Clause], n: usize, inputs: &[usize], anchor: &[i8], dirs: &[Vec<u8>], selected: &[Vec<usize>]) -> Option<Value> {
 let ys: Vec<_> = (0..n).filter(|i| !inputs.contains(i)).collect();
 let witnesses: Vec<Vec<i8>> = selected.iter().map(|p| { let mut w=anchor.to_vec(); for &d in p { for (x,&v) in w.iter_mut().zip(&dirs[d]) { *x ^= v as i8; }} w }).collect();
 let origins = witnesses.len().checked_sub(1)?.checked_mul(cs.len())?.checked_mul(4)?;
 let mut basis: Vec<Option<(Vec<u8>, Vec<u64>)>> = vec![None; ys.len()+1];
 for (fi,w) in witnesses.iter().enumerate().skip(1) { for (ci,&c) in cs.iter().enumerate() { for j in 0..4 {
  let mut a=vec![0i8;n]; let mut b=a.clone(); for &i in inputs {a[i]=anchor[i];b[i]=w[i];}
  let constant=q(&a,c,j)^q(&b,c,j); let mut row=vec![0;ys.len()+1];row[ys.len()]=constant;
  for (k,&i) in ys.iter().enumerate(){if c.contains(&i){a[i]=1;b[i]=1;row[k]=q(&a,c,j)^q(&b,c,j)^constant;a[i]=0;b[i]=0;}}
  let origin=((fi-1)*cs.len()+ci)*4+j; let mut provenance=vec![0u64;origins.div_ceil(64)];provenance[origin/64]|=1u64<<(origin%64);
  for col in 0..=ys.len() { if row[col]==0 {continue} if let Some((r,p))=&basis[col] { for (x,y) in row.iter_mut().zip(r){*x^=*y} for (x,y) in provenance.iter_mut().zip(p){*x^=*y} } else {
   if col==ys.len() {let mut terms=Vec::new();for i in 0..origins {if provenance[i/64]>>(i%64)&1!=0 {terms.push(vec![i/(cs.len()*4)+1,(i/4)%cs.len(),i%4]);}}return Some(json!({"version":1,"variables":n,"inputs":inputs,"witnesses":witnesses,"terms":terms}));}
   basis[col]=Some((row,provenance));break;
  }}
 }}}
 None
}
