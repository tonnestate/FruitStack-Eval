use rustedduck::gf2::{mobius::AffineSpace,phase::{count_phases,QuadraticPhase}};
use super::Clause;

// RustedDuck's phase kernel uses u128 masks; larger fibers explicitly decline.
pub fn count(cs:&[Clause],n:usize,inputs:&[usize],anchor:&[i8],dirs:&[Vec<u8>],selected:&[Vec<usize>],budget:usize)->Result<(u128,usize,usize),String>{
 if anchor.len()!=n || selected.is_empty() || inputs.iter().any(|&i|i>=n) || dirs.iter().any(|d|d.len()!=n) || selected.iter().flatten().any(|&d|d>=dirs.len()) {return Err("invalid input".into())}
 let ys:Vec<_>=(0..n).filter(|i|!inputs.contains(i)).collect();if ys.len()>128{return Err("phase kernel supports at most 128 fiber variables".into())}
 let mut pos=vec![None;n];for (j,&i) in ys.iter().enumerate(){pos[i]=Some(j)}let mut phases=Vec::new();
 for subset in selected {let mut x=anchor.to_vec();for &d in subset {for &i in inputs{x[i]^=dirs[d][i] as i8}}
  for &c in cs {if c.iter().any(|&i|i>=n){return Err("invalid clause".into())}let mut forms=[(0u128,false);3];for j in 0..3{forms[j]=if let Some(i)=pos[c[j]]{(1u128<<i,false)}else if x[c[j]]==0||x[c[j]]==1{(0,x[c[j]]==1)}else{return Err("invalid input value".into())};}
   let mut parity=QuadraticPhase::new(ys.len()).map_err(|e|format!("{e:?}"))?;parity.toggle_constant();for &(mask,offset) in &forms{parity.add_linear(mask,offset).map_err(|e|format!("{e:?}"))?}phases.push(parity);
   for (a,b) in [(0,1),(0,2),(1,2)]{let mut p=QuadraticPhase::new(ys.len()).map_err(|e|format!("{e:?}"))?;p.add_product(forms[a].0,forms[a].1,forms[b].0,forms[b].1).map_err(|e|format!("{e:?}"))?;phases.push(p);}
  }
 }
 let result=count_phases(&AffineSpace::full(ys.len()).map_err(|e|format!("{e:?}"))?,&phases,budget).map_err(|e|format!("{e:?}"))?;Ok((result.value,result.phase_rank,result.gauss_sums))
}
#[cfg(test)] mod tests {use super::*;
 #[test]fn phase_count_matches_block_contraction(){let cs=[[0,2,3],[1,3,4]];let anchor=[0;5];let dirs=vec![vec![1,0,0,0,0],vec![0,1,0,0,0]];for selected in [vec![vec![]],vec![vec![],vec![0]],vec![vec![],vec![0],vec![1]]]{let a=count(&cs,5,&[0,1],&anchor,&dirs,&selected,65536).unwrap();let b=super::super::fiber_count::count(&cs,5,&[0,1],&anchor,&dirs,&selected,65536).unwrap();assert_eq!(a.0,b.0);}}
 #[test]fn width_limit_is_explicit(){assert!(count(&[[0,1,2]],130,&[],&vec![0;130],&[],&[vec![]],10).is_err());}
}
