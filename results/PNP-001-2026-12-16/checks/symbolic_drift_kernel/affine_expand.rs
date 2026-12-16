use super::{add, solve, solve_xor, test_witness, Clause, SignedClause};

fn polar(c: Clause, w: &[u8], v: &[u8]) -> bool {
    let [a,b,d] = c;
    (w[a]&v[b])^(w[b]&v[a]) != 0 ||
    (w[a]&v[d])^(w[d]&v[a]) != 0 ||
    (w[b]&v[d])^(w[d]&v[b]) != 0
}

fn kernel(cs: &[Clause], dirs: &[Vec<u8>], n: usize) -> Vec<Vec<u8>> {
    let mut rows = Vec::new();
    for w in dirs { for &[a,b,d] in cs {
        for (i,j) in [(a,b),(a,d),(b,d)] {
            let mut r=vec![0;n]; r[i]=w[j]; r[j]=w[i]; add(&mut rows,r);
        }
    }}
    nullspace(&rows,n)
}
fn nullspace(rows:&[Vec<u8>],n:usize)->Vec<Vec<u8>> {
    let mut piv=vec![false;n];
    for row in rows { piv[row.iter().position(|&x|x!=0).unwrap()]=true; }
    (0..n).filter(|&i|!piv[i]).map(|free| {
        let mut v=vec![0;n]; v[free]=1;
        for row in rows {v[row.iter().position(|&x|x!=0).unwrap()]=row[free];}
        v
    }).collect()
}

fn valid(cs: &[Clause], anchor: &[i8], dirs: &[Vec<u8>], v: &[u8]) -> bool {
    let shifted: Vec<_> = anchor.iter().zip(v).map(|(&a,&b)|a^(b as i8)).collect();
    test_witness(cs,&shifted) && dirs.iter().all(|w|cs.iter().all(|&c|!polar(c,w,v)))
}

fn expand(cs: &[Clause], anchor: &[i8], inputs: &[usize], budget:&mut usize) -> (Vec<Vec<u8>>,usize) {
    let n=anchor.len(); let mut dirs=Vec::new(); let mut projected=Vec::new(); let mut checks=0;
    while dirs.len()<inputs.len() {
        let basis=kernel(cs,&dirs,n); let mut next=None;
        // shortcut: test basis vectors and pairs only; use a quadratic solver for complete search.
        'outer: for i in 0..basis.len() {for j in i..=basis.len() {
            let mut v=basis[i].clone(); if j<basis.len() {if j<=i {continue} for (a,b) in v.iter_mut().zip(&basis[j]) {*a^=*b}}
            let mut p:Vec<u8>=inputs.iter().map(|&x|v[x]).collect();let mut trial=projected.clone();
            if !add(&mut trial,std::mem::take(&mut p)) {continue} checks+=1;
            if valid(cs,anchor,&dirs,&v) {next=Some((v,trial));break 'outer}
        }}
        if next.is_none() {
            let mut compatible:Vec<SignedClause>=cs.iter().map(|&c|(c,[0;3])).collect();
            for d in &dirs {for &c in cs {compatible.push((c,c.map(|i|d[i] as i8)));}}
            for orth in nullspace(&projected,inputs.len()) {let ids:Vec<usize>=inputs.iter().enumerate().filter_map(|(i,&x)|if orth[i]!=0{Some(x)}else{None}).collect();let target=ids.iter().fold(1,|a,&i|a^anchor[i]);
                if let Some(w)=solve_xor(&compatible,&[(ids,target)],vec![-1;n],budget) {let v:Vec<u8>=w.iter().zip(anchor).map(|(&x,&y)|(x^y) as u8).collect();
                    let mut trial=projected.clone();let p=inputs.iter().map(|&x|v[x]).collect();checks+=1;
                    if add(&mut trial,p)&&valid(cs,anchor,&dirs,&v) {next=Some((v,trial));break}
                }
            }
        }
        match next {Some((v,p))=>{dirs.push(v);projected=p},None=>break}
    }
    (dirs,checks)
}

pub(super) fn run(cs: &[Clause],n:usize,inputs:&[usize])->Result<(Vec<i8>,Vec<Vec<u8>>,usize,usize),String> {
    if inputs.iter().any(|&i|i>=n) || {let mut x=inputs.to_vec();x.sort_unstable();x.dedup();x.len()!=inputs.len()} {return Err("invalid input variables".into())}
    let signed:Vec<SignedClause>=cs.iter().map(|&c|(c,[0;3])).collect();let mut budget=100_000;
    let anchor=solve(&signed,vec![-1;n],&mut budget).ok_or("anchor search failed or budget exhausted")?;
    if !test_witness(cs,&anchor) {return Err("invalid anchor".into())}
    let (dirs,checks)=expand(cs,&anchor,inputs,&mut budget);
    let mut prior=Vec::new();for v in &dirs {if !valid(cs,&anchor,&prior,v){return Err("independent direction verification failed".into())}prior.push(v.clone())}
    Ok((anchor,dirs,checks,100_000-budget))
}

#[cfg(test)] mod tests {
    use super::*;
    #[test] fn exact_small_cube() {
        let cs=[[0,1,2],[3,4,5]];let anchor=vec![1,0,0,1,0,0];let (dirs,_)=expand(&cs,&anchor,&[0,3],&mut 10000);assert_eq!(dirs.len(),2);
        for mask in 0..(1<<dirs.len()) {let mut x=anchor.clone();for (i,d) in dirs.iter().enumerate(){if mask&(1<<i)!=0 {for (a,b) in x.iter_mut().zip(d){*a^=*b as i8}}}assert!(test_witness(&cs,&x));}
    }
    #[test] fn no_conflicting_extension() {
        let cs=[[0,1,2]];let anchor=vec![1,0,0];let (dirs,_)=expand(&cs,&anchor,&[0,1,2],&mut 10000);assert_eq!(dirs.len(),1);
    }
}
