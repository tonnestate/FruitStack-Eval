use std::{env,fs};
mod certificate_verify;
fn main(){let a:Vec<_>=env::args().collect();if a.len()!=3 {eprintln!("usage: verify_fiber triples.cnf certificate.json");std::process::exit(2)}
 let data=fs::read_to_string(&a[1]).expect("read clauses");let cs:Vec<[usize;3]>=data.lines().filter(|l|!l.trim().is_empty()&&!l.starts_with('#')).map(|l|{let v:Vec<usize>=l.split_whitespace().map(|x|x.parse().expect("integer")).collect();assert!(v.len()==3 && v[0]!=v[1] && v[1]!=v[2] && v[0]!=v[2]);[v[0],v[1],v[2]]}).collect();let n=cs.iter().flatten().copied().max().expect("clauses")+1;
 let cert=serde_json::from_str(&fs::read_to_string(&a[2]).expect("read certificate")).expect("JSON");match certificate_verify::verify(&cs,n,&cert){Ok(())=>println!("verified: listed feasible fibers have empty intersection"),Err(e)=>{eprintln!("rejected: {e}");std::process::exit(1)}}}
