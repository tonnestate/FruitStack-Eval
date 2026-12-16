use std::{env,fs,time::Instant};
mod affine_expand;
mod fiber_count;
mod phase_count;
mod fiber_certificate;
mod certificate_verify;
type Clause=[usize;3];
type SignedClause=(Clause,[i8;3]);
fn solve(cs:&[SignedClause], v:Vec<i8>, budget:&mut usize)->Option<Vec<i8>> { solve_xor(cs,&[],v,budget) }
fn solve_xor(cs:&[SignedClause], parity:&[(Vec<usize>,i8)], mut v:Vec<i8>, budget:&mut usize)->Option<Vec<i8>> {
 if *budget==0{return None} *budget-=1;
 loop { let mut changed=false; for (c,mask) in cs {let ones=(0..3).filter(|&j|v[c[j]]>=0&&(v[c[j]]^mask[j])==1).count();let free:Vec<_>=(0..3).filter(|&j|v[c[j]]<0).collect();if ones>1||(ones==0&&free.is_empty()){return None} if ones==1||free.len()==1 {for &j in &free{v[c[j]]=mask[j]^if ones==1{0}else{1};changed=true;}}} for (ids,target) in parity {let mut sum=0;let mut free=None;let mut count=0;for &i in ids {if v[i]<0 {free=Some(i);count+=1}else{sum^=v[i]}}if count==0&&sum!=*target{return None}if count==1{v[free.unwrap()]=sum^target;changed=true}} if !changed{break} }
 if let Some(i)=(0..v.len()).find(|&i|v[i]<0&&(cs.iter().any(|(c,_)|c.contains(&i))||parity.iter().any(|(ids,_)|ids.contains(&i)))){for b in [0,1]{let mut w=v.clone();w[i]=b;if let Some(s)=solve_xor(cs,parity,w,budget){return Some(s)}}None} else {for x in &mut v{if *x<0{*x=0}}Some(v)}
}
fn q(v:&[i8],c:Clause,j:usize)->u8 {let [a,b,d]=c.map(|i|v[i] as u8);match j{0=>1^a^b^d,1=>a&b,2=>a&d,_=>b&d}}
fn add(b:&mut Vec<Vec<u8>>,mut r:Vec<u8>)->bool {for x in b.iter(){let p=x.iter().position(|&a|a!=0).unwrap();if r[p]!=0{for (a,z) in r.iter_mut().zip(x){*a^=*z}}}if r.iter().all(|&a|a==0){return false}let p=r.iter().position(|&a|a!=0).unwrap();for x in b.iter_mut(){if x[p]!=0{for (a,z) in x.iter_mut().zip(&r){*a^=*z}}}b.push(r);b.sort_by_key(|x|x.iter().position(|&a|a!=0).unwrap());true}
fn test_witness(cs:&[Clause],v:&[i8])->bool {cs.iter().all(|c|c.iter().map(|&i|v[i] as usize).sum::<usize>()==1)}
fn subsets(k:usize,degree:usize)->Vec<Vec<usize>> {
 fn visit(k:usize,left:usize,start:usize,p:&mut Vec<usize>,out:&mut Vec<Vec<usize>>) {
  out.push(p.clone()); if left==0{return} for i in start..k {p.push(i);visit(k,left-1,i+1,p,out);p.pop();}
 }
 let mut out=Vec::new();visit(k,degree,0,&mut Vec::new(),&mut out);out
}
fn region_kernel(cs:&[Clause],n:usize,inputs:&[usize],anchor:&[i8],dirs:&[Vec<u8>])->(Vec<Vec<usize>>,usize,bool) {
 let ys:Vec<_>=(0..n).filter(|i|!inputs.contains(i)).collect();let mut basis=Vec::new();let mut selected=vec![vec![]];
 for p in subsets(dirs.len(),2).into_iter().skip(1) {let mut a=vec![0i8;n];for &i in inputs{a[i]=anchor[i]}let mut b=a.clone();for &d in &p{for &i in inputs{b[i]^=dirs[d][i] as i8}}let mut changed=false;
  for &c in cs {for j in 0..4 {let constant=q(&a,c,j)^q(&b,c,j);let mut row=vec![0;ys.len()+1];row[ys.len()]=constant;for (t,&i) in ys.iter().enumerate(){if c.contains(&i){a[i]=1;b[i]=1;row[t]=q(&a,c,j)^q(&b,c,j)^constant;a[i]=0;b[i]=0}}changed|=add(&mut basis,row);}}
  if changed{selected.push(p)}
 } let contradiction=basis.iter().any(|r| r[ys.len()] == 1 && r[..ys.len()].iter().all(|&v| v == 0)); (selected,basis.len(),contradiction)
}
fn quadratic_section(cs:&[Clause],signed:&[SignedClause],n:usize,inputs:&[usize],budget:&mut usize)->Result<usize,String> {
 let samples=subsets(inputs.len(),2); let mut coeff:Vec<(Vec<usize>,Vec<i8>)>=Vec::new();
 // Compute multilinear coefficients in increasing subset size.
 let mut ordered=samples;ordered.sort_by_key(Vec::len);
 for p in ordered {
  let mut pin=vec![-1;n];for &i in inputs {pin[i]=0}for &i in &p {pin[inputs[i]]=1}
  let mut w=solve(signed,pin,budget).ok_or("quadratic section: witness absent or search limit")?;
  for (s,c) in &coeff {if s.iter().all(|i|p.contains(i)){for (a,b) in w.iter_mut().zip(c){*a^=*b}}}
  coeff.push((p,w));
 }
 let checks=subsets(inputs.len(),4);
 for p in &checks {let mut w=vec![0;n];for (s,c) in &coeff {if s.iter().all(|i|p.contains(i)){for (a,b) in w.iter_mut().zip(c){*a^=*b}}}
  if !test_witness(cs,&w) || inputs.iter().enumerate().any(|(i,&v)|w[v] != i8::from(p.contains(&i))) {return Err("quadratic section failed exact certificate".into())}
 }
 Ok(checks.len())
}
fn run(cs:&[Clause],n:usize,inputs:&[usize],limit:usize)->Result<(usize,usize,usize,usize,usize),String> {
 let mut budget=limit;let mut initial=vec![-1;n];for &i in inputs{if i>=n||initial[i]>=0{return Err("invalid input variables".into())}initial[i]=0;}
 let signed:Vec<SignedClause>=cs.iter().map(|&c|(c,[0;3])).collect();
 let affine=(||->Option<()> {let base=solve(&signed,initial.clone(),&mut budget)?;
 let mut directions:Vec<Vec<i8>>=Vec::new();for &i in inputs{let mut p=initial.clone();p[i]=1;let mut compatible=signed.clone();for d in &directions{for &c in cs{compatible.push((c,c.map(|j|d[j])));}}let w=solve(&compatible,p,&mut budget)?;directions.push(w.iter().zip(&base).map(|(&a,&b)|a^b).collect::<Vec<_>>());}
 let pts=subsets(inputs.len(),2);for p in &pts{let mut w=base.clone();for &i in p{for (z,d) in w.iter_mut().zip(&directions[i]){*z^=*d}}if !test_witness(cs,&w){return None}}Some(())})();
 let witness_checks=if affine.is_none(){quadratic_section(cs,&signed,n,inputs,&mut budget)?}else{subsets(inputs.len(),2).len()};
 let mut points=vec![vec![]];for i in 0..inputs.len(){points.push(vec![i]);for j in 0..i {points.push(vec![j,i]);}}
 let ys:Vec<_>=(0..n).filter(|i|!inputs.contains(i)).collect();let mut b=Vec::new();let mut selected=1;
 for p in points.iter().skip(1){let mut x0=vec![0i8;n];let mut xp=x0.clone();for &i in p{xp[inputs[i]]=1}let mut advanced=false;
  for &c in cs{for j in 0..4{let constant=q(&x0,c,j)^q(&xp,c,j);let mut row=vec![0;ys.len()+1];row[ys.len()]=constant;for (a,&idx) in ys.iter().enumerate(){if c.contains(&idx){x0[idx]=1;xp[idx]=1;row[a]=q(&x0,c,j)^q(&xp,c,j)^constant;x0[idx]=0;xp[idx]=0;}}advanced|=add(&mut b,row);}}
  if advanced{selected+=1}
 }
 Ok((selected,b.len(),points.len(),limit-budget,witness_checks))
}
fn main(){let a:Vec<_>=env::args().collect();if a.len()<3 {eprintln!("usage: pnp_kernel triples.cnf input_indices_comma_separated [--expand]");std::process::exit(2)}let data=fs::read_to_string(&a[1]).expect("read");let cs:Vec<Clause>=data.lines().filter(|l|!l.trim().is_empty()&&!l.starts_with('#')).map(|l|{let v:Vec<usize>=l.split_whitespace().map(|x|x.parse().expect("integer")).collect();assert!(v.len()==3 && v[0]!=v[1] && v[1]!=v[2] && v[0]!=v[2]);[v[0],v[1],v[2]]}).collect();let n=cs.iter().flatten().copied().max().expect("clauses")+1;let inputs:Vec<usize>=a[2].split(',').map(|x|x.parse().expect("input")).collect();let now=Instant::now();if matches!(a.get(3).map(String::as_str), Some("--expand" | "--expand-count" | "--expand-adaptive" | "--expand-cert" | "--expand-phase")){match affine_expand::run(&cs,n,&inputs){Ok((anchor,dirs,checks,nodes))=>{let (selected,rank,contradiction)=region_kernel(&cs,n,&inputs,&anchor,&dirs);if a.get(3).map(String::as_str)==Some("--expand-phase") {match phase_count::count(&cs,n,&inputs,&anchor,&dirs,&selected,65536){Ok((value,rank,sums))=>println!("intersection_count={} phase_rank={} gauss_sums={}",value,rank,sums),Err(e)=>println!("phase_count_unavailable={}",e)}} else if a.get(3).map(String::as_str)==Some("--expand-cert") { let path=a.get(4).expect("certificate output path required");let cert=fiber_certificate::construct(&cs,n,&inputs,&anchor,&dirs,&selected).expect("no contradiction certificate");certificate_verify::verify(&cs,n,&cert).expect("certificate failed verification");fs::write(path,serde_json::to_string_pretty(&cert).unwrap()).expect("write certificate");println!("certificate={} verified=true",path); } else if matches!(a.get(3).map(String::as_str), Some("--expand-count" | "--expand-adaptive"))&&contradiction{println!("intersection_count=0 reason=transition_contradiction")}else if a.get(3).map(String::as_str)==Some("--expand-adaptive"){match fiber_count::count_adaptive(&cs,n,&inputs,&anchor,&dirs,&selected,65536,4){Ok(result)=>println!("intersection_count={} filter={:?} attempted_filters={} successful_states={}",result.value,result.filter,result.attempted_filters,result.successful_states),Err(e)=>println!("intersection_count_unavailable={}",e)}}else if a.get(3).map(String::as_str)==Some("--expand-count"){match fiber_count::count(&cs,n,&inputs,&anchor,&dirs,&selected,65536){Ok((value,crank,states))=>println!("intersection_count={} contraction_rank={} contraction_states={}",value,crank,states),Err(e)=>println!("intersection_count_unavailable={}",e)}}println!("clauses={} variables={} input_rank={} selected_fibers={} transition_rank={} coverage=region_only candidate_checks={} search_nodes={} elapsed_ms={}",cs.len(),n,dirs.len(),selected.len(),rank,checks,nodes,now.elapsed().as_millis())},Err(e)=>{eprintln!("not certified: {e}");std::process::exit(1)}}return}match run(&cs,n,&inputs,100_000){Ok((s,r,p,nodes,w))=>println!("clauses={} variables={} inputs={} selected={} rank={} transition_points={} witness_checks={} search_nodes={} elapsed_ms={}",cs.len(),n,inputs.len(),s,r,p,w,nodes,now.elapsed().as_millis()),Err(e)=>{eprintln!("not certified: {e}; elapsed_ms={}",now.elapsed().as_millis());std::process::exit(1)}}}
#[cfg(test)]mod tests{use super::*;#[test]fn cube_certifies(){let c=[[0,1,2],[3,4,5]];let r=run(&c,6,&[0,3],1000).unwrap();assert!(r.0<=4);assert_eq!(r.2,4)}#[test]fn incomplete_cube_rejected(){let c=[[0,1,2]];assert!(run(&c,3,&[0,1],1000).is_err());}#[test]fn more_than_64_variables(){let mut c=Vec::new();for i in 0..30{c.push([3*i,3*i+1,3*i+2]);}assert!(run(&c,90,&[0,3],10000).is_ok());}}
#[cfg(test)]mod quadratic_tests {use super::*;
 #[test]fn checks_degree_four_without_enumerating_cube(){let cs:Vec<Clause>=(0..6).map(|i|[3*i,3*i+1,3*i+2]).collect();let signed:Vec<_>=cs.iter().map(|&c|(c,[0;3])).collect();let inputs:Vec<_>=(0..6).map(|i|3*i).collect();assert_eq!(quadratic_section(&cs,&signed,18,&inputs,&mut 10000).unwrap(),57);assert!(57<64);}
 #[test]fn rejects_infeasible_region(){let cs=[[0,1,2]];let signed=[(cs[0],[0;3])];assert!(quadratic_section(&cs,&signed,3,&[0,1],&mut 100).is_err());}
}
#[cfg(test)] mod signed_tests {
 use super::*;
 #[test] fn signed_clause_against_all_assignments() {
  for mask_bits in 0..8 { for pinned in 0..8 {
   let mask=std::array::from_fn(|i| ((mask_bits>>i)&1) as i8);
   let value:Vec<i8>=(0..3).map(|i| ((pinned>>i)&1) as i8).collect();
   let expected=(0..3).filter(|&i| value[i]^mask[i]==1).count()==1;
   assert_eq!(solve(&[([0,1,2],mask)],value,&mut 10).is_some(),expected);
  }}
 }
 #[test] fn parity_search_matches_exhaustive_reference() {
  let cs=[([0,1,2],[0,0,0]),([1,3,4],[1,0,0])];
  for mask in 0..32 {for target in 0..2 {let ids:Vec<_>=(0..5).filter(|i|mask&(1<<i)!=0).collect();
   let expected=(0..32).any(|x|{let v:Vec<i8>=(0..5).map(|i|((x>>i)&1) as i8).collect();cs.iter().all(|(c,m)|(0..3).filter(|&j|v[c[j]]^m[j]==1).count()==1)&&ids.iter().fold(0,|a,&i|a^v[i])==target});
   assert_eq!(solve_xor(&cs,&[(ids,target)],vec![-1;5],&mut 10000).is_some(),expected);
  }}
 }
 #[test] fn parity_search_can_escape_existing_projected_span() {
  let cs=[([0,2,3],[0,0,0]),([1,4,5],[0,0,0])];
  let witness=solve_xor(&cs,&[(vec![0,1],1)],vec![-1;6],&mut 1000).unwrap();
  assert_eq!(witness[0]^witness[1],1);
 }
}
#[cfg(test)] mod kernel_tests {
 use super::*;
 #[test] fn constant_transition_certifies_empty_intersection() {
  let cs=[[0,1,2]];
  let (selected,_,contradiction)=region_kernel(&cs,3,&[0],&[0,1,0],&[vec![1,1,0]]);
  assert!(contradiction);
  assert_eq!(fiber_count::count(&cs,3,&[0],&[0,1,0],&[vec![1,1,0]],&selected,100).unwrap().0,0);
 }
 #[test] fn selected_fibers_match_all_intersections() {
  let clauses=[[0,3,4],[1,4,5],[2,5,6]];
  let inputs=[0,1,2]; let ys=[3,4,5,6];
  let mut basis=Vec::new(); let mut selected=vec![0usize];
  let candidates=[1usize,2,4,3,5,6];
  for bits in candidates { let mut changed=false;
   for &c in &clauses {for j in 0..4 {
    let mut a=vec![0i8;7]; let mut b=a.clone();
    for (i,&v) in inputs.iter().enumerate(){b[v]=((bits>>i)&1) as i8;}
    let constant=q(&a,c,j)^q(&b,c,j); let mut row=vec![0;5]; row[4]=constant;
    for (i,&v) in ys.iter().enumerate(){a[v]=1;b[v]=1;row[i]=q(&a,c,j)^q(&b,c,j)^constant;a[v]=0;b[v]=0;}
    changed |= add(&mut basis,row);
   }}
   if changed {selected.push(bits);}
  }
  for y in 0..16 {let accepts=|bits:usize| {let mut v=vec![0i8;7];
   for (i,&p) in inputs.iter().enumerate(){v[p]=((bits>>i)&1) as i8;}
   for (i,&p) in ys.iter().enumerate(){v[p]=((y>>i)&1) as i8;}
   test_witness(&clauses,&v)
  };
  assert_eq!(selected.iter().all(|&x|accepts(x)),(0..8).all(accepts));
  }
 }
 #[test] fn expanded_region_kernel_matches_all_fibers() {
  let cs=[[0,3,4],[1,4,5],[2,5,6]];let inputs=[0,1,2];let (anchor,dirs,_,_)=affine_expand::run(&cs,7,&inputs).unwrap();
  let (selected,_,_)=region_kernel(&cs,7,&inputs,&anchor,&dirs);
  for y in 0..16 {let accepts=|p:&[usize]| {let mut v=vec![0i8;7];for &i in &inputs{v[i]=anchor[i];for &d in p{v[i]^=dirs[d][i] as i8}}for (j,i) in [3,4,5,6].iter().enumerate(){v[*i]=((y>>j)&1) as i8}test_witness(&cs,&v)};
   let all:Vec<Vec<usize>>=(0..(1usize<<dirs.len())).map(|mask|(0..dirs.len()).filter(|i|mask&(1<<i)!=0).collect()).collect();
   assert_eq!(selected.iter().all(|p|accepts(p)),all.iter().all(|p|accepts(p)));
  }
 }
}
#[cfg(test)] mod certificate_tests {
 use super::*;
 #[test] fn valid_certificate_and_tampering() {
  let cs=[[0,1,2]];let anchor=[0,1,0];let dirs=[vec![1,1,0]];let selected=vec![vec![],vec![0]];
  let cert=fiber_certificate::construct(&cs,3,&[0],&anchor,&dirs,&selected).unwrap();
  assert!(certificate_verify::verify(&cs,3,&cert).is_ok());
  let mut bad=cert.clone();bad["terms"][0][2]=serde_json::json!(3);assert!(certificate_verify::verify(&cs,3,&bad).is_err());
  let mut bad=cert.clone();bad["witnesses"][1][1]=serde_json::json!(1);assert!(certificate_verify::verify(&cs,3,&bad).is_err());
 }
}
