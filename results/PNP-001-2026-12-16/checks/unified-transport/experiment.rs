#[allow(dead_code)]
mod pnp {
    include!("../certtransport/src/main.rs");
    pub fn plus(a: &[u32], b: &[u32]) -> Vec<u32> { add(&a.to_vec(), &b.to_vec()) }
    pub fn times(a: &[u32], b: &[u32]) -> Vec<u32> { mul(&a.to_vec(), &b.to_vec()) }
}
use pnp::{plus, times};
fn eval(p: &[u32], x: u32) -> bool { p.iter().filter(|&&m| x & m == m).count() % 2 == 1 }
fn permute(a: &mut [usize; 4], at: usize, total: &mut usize) {
    if at < 4 { for i in at..4 { a.swap(at,i); permute(a,at+1,total); a.swap(at,i); } return; }
    let [x,y,z,w] = a.map(|i| 1u32 << i);
    let q = [vec![x|y], vec![z,x|z], vec![z,y|z], vec![x|w], vec![w,x|w]];
    // Resolution: y*q1 + z*q0 = y*z, then q2 + y*z = z.
    let r = plus(&times(&[y],&q[1]), &times(&[z],&q[0]));
    assert_eq!(r, vec![y|z]);
    let z_cert = plus(&r,&q[2]);
    assert_eq!(z_cert, vec![z]);
    let w_cert = plus(&q[3],&q[4]);
    assert_eq!(w_cert, vec![w]);
    let f = plus(&z_cert,&w_cert);
    // Expand and independently check the transported multipliers.
    let mult = [vec![z], vec![y], vec![0], vec![0], vec![0]];
    let lifted = (0..5).fold(vec![], |acc,j| plus(&acc,&times(&mult[j], &q[j])));
    assert_eq!(lifted, f);
    let broken = plus(&lifted,&q[0]);
    assert_ne!(broken, f);
    let solutions: Vec<_> = (0..16).filter(|&v| q.iter().all(|p| !eval(p,v))).collect();
    assert_eq!(solutions.len(),3);
    assert!(solutions.iter().all(|&v| !eval(&f,v) && v & (z|w) == 0));
    assert!(solutions.contains(&0) && solutions.contains(&x) && solutions.contains(&y));
    *total += 1;
}
fn main() { let mut n=0; permute(&mut [0,1,2,3],0,&mut n); println!("permutations={n} assignments_per_instance=16 solutions_per_instance=3 affine_codimension=2 lifted_multiplier_monomials=5 negative_control=passed"); }
