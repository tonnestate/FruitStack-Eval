use std::fs;
use std::time::Instant;

#[derive(Clone, Default)]
struct Formula { n: usize, clauses: Vec<[usize; 3]> }
impl Formula {
    fn var(&mut self) -> usize { let v=self.n; self.n+=1; v }
    fn clause(&mut self, a:usize,b:usize,c:usize) { assert!(a!=b && a!=c && b!=c); self.clauses.push([a,b,c]); }
    // a+b=out: n=1-a-b and n+out=1.
    fn sum2(&mut self,a:usize,b:usize,out:usize,f:usize) { let n=self.var(); self.clause(a,b,n); self.clause(n,out,f); }
    fn sum4(&mut self,a:[usize;4],out:usize,f:usize) { let p=self.var(); let q=self.var(); self.sum2(a[0],a[1],p,f); self.sum2(a[2],a[3],q,f); self.sum2(p,q,out,f); }
    // Three clauses imply a=b=c=0 and t=1.
    fn constant(&mut self)->usize { let t=self.var(); let a=self.var(); let b=self.var(); let c=self.var(); self.clause(t,a,b); self.clause(t,a,c); self.clause(t,b,c); a }
    fn onehot_f(&mut self,f:usize)->[usize;4] { let x=[self.var(),self.var(),self.var(),self.var()]; let p=self.var(); let q=self.var(); self.clause(x[0],x[1],p); self.clause(x[2],x[3],q); self.clause(p,q,f); x }
    fn vertex(&mut self,x:[[usize;4];3], charge:usize,f:usize) {
        let mut y=[[0;4];4]; for row in &mut y { for v in row { *v=self.var(); } }
        for i in 0..4 { self.sum4(y[i],x[0][i],f); }
        for j in 0..4 { self.sum4([y[0][j],y[1][j],y[2][j],y[3][j]],x[1][j],f); }
        for k in 0..4 { let mut a=[0;4]; for i in 0..4 { a[i]=y[i][(charge+8-i-k)%4]; } self.sum4(a,x[2][k],f); }
    }
}
// Fresh integer exact-one DPLL, used both to enumerate all models and solve instances.
fn search(f:&Formula, mut a:Vec<i8>, all:bool, count:&mut u64, first:&mut Option<Vec<i8>>) {
    loop { let mut changed=false; for c in &f.clauses { let mut ones=0; let mut unknown=0; let mut last=0; for &v in c { if a[v]==1 {ones+=1} else if a[v]<0 {unknown+=1;last=v} } if ones>1 || (ones==0 && unknown==0) {return} if ones==1 { for &v in c { if a[v]<0 {a[v]=0;changed=true} } } else if unknown==1 {a[last]=1;changed=true} } if !changed {break} }
    if let Some(v)=a.iter().position(|&x|x<0) { for x in [1,0] { let mut b=a.clone(); b[v]=x; search(f,b,all,count,first); if !all && first.is_some() {return} } } else { *count+=1; if first.is_none() {*first=Some(a)} }
}
fn solve(f:&Formula, all:bool)->(u64,Option<Vec<i8>>) { let mut n=0; let mut first=None; search(f,vec![-1;f.n],all,&mut n,&mut first); (n,first) }
fn cook_r(f:&Formula,a:&[i8])->bool { a.len()==f.n && a.iter().all(|&x|x==0 || x==1) && f.clauses.iter().all(|c| c.iter().all(|&v|v<f.n) && c[0]!=c[1] && c[0]!=c[2] && c[1]!=c[2] && c.iter().map(|&v|a[v] as usize).sum::<usize>()==1) }
fn fixed(f:&Formula, vals:&[(usize,i8)]) -> u64 { let mut a=vec![-1;f.n]; for &(v,x) in vals {a[v]=x} let mut n=0; search(f,a,true,&mut n,&mut None); n }
fn tests() {
    let mut f=Formula::default(); let z=f.constant(); assert_eq!(solve(&f,true).0,1); assert_eq!(fixed(&f,&[(z,1)]),0); println!("FALSE: vars={} clauses={} models=1 forced-zero=yes",f.n,f.clauses.len());
    let u=f.var(); let v=f.var(); f.clause(u,v,z); assert_eq!(solve(&f,true).0,2); for a in 0..2 {for b in 0..2 {assert_eq!(fixed(&f,&[(u,a),(v,b)]),u64::from(a+b==1));}} println!("negation: +2 vars +1 clause; 4 input assignments exhaustively checked");
    let mut f=Formula::default(); let z=f.constant(); let x=f.onehot_f(z); assert_eq!(solve(&f,true).0,4); for mask in 0u32..16 {let a:Vec<_>=x.iter().enumerate().map(|(i,&v)|(v,((mask>>i)&1) as i8)).collect(); assert_eq!(fixed(&f,&a),u64::from(mask.count_ones()==1));} println!("edge one-hot: 6 vars 3 clauses; 16 assignments exhaustively checked");
    for c in 0..4 { let mut f=Formula::default(); let z=f.constant(); let x=[f.onehot_f(z),f.onehot_f(z),f.onehot_f(z)]; f.vertex(x,c,z); let n=solve(&f,true).0; assert_eq!(n,16); for a in 0..4 {for b in 0..4 {for d in 0..4 {let mut vals=Vec::new(); for (block,value) in x.iter().zip([a,b,d]) {for (i,&v) in block.iter().enumerate() {vals.push((v,i8::from(i==value)));}} assert_eq!(fixed(&f,&vals),u64::from((a+b+d)%4==c));}}} println!("vertex charge={c}: projection=16/64, all {n} full Boolean models enumerated; non-one-hot excluded"); }
    println!("vertex core: 76 auxiliary vars 72 clauses; three shared edge one-hot blocks excluded; global FALSE: 4 vars 3 clauses");
}
fn build(n:usize, edges:&[(usize,usize)],charges:&[usize])->Formula { assert_eq!(charges.len(),n); let mut f=Formula::default(); let z=f.constant(); let blocks:Vec<_>=edges.iter().map(|_|f.onehot_f(z)).collect(); for v in 0..n {let ids:Vec<_>=edges.iter().enumerate().filter(|(_,e)|e.0==v || e.1==v).map(|(i,_)|i).collect(); assert_eq!(ids.len(),3); f.vertex([blocks[ids[0]],blocks[ids[1]],blocks[ids[2]]],charges[v],z); } f }
fn write_cnf(f:&Formula,path:&str) { let mut s=String::new(); for c in &f.clauses {s.push_str(&format!("{} {} {}\n",c[0]+1,c[1]+1,c[2]+1));} fs::write(path,s).unwrap(); }
fn run(name:&str,n:usize,edges:&[(usize,usize)],charge:Vec<usize>, exact:bool,path:Option<&str>) {let start=Instant::now(); let f=build(n,edges,&charge); if let Some(p)=path {write_cnf(&f,p)} if exact {let (count,cert)=solve(&f,false); if let Some(a)=&cert {assert!(cook_r(&f,a));} println!("{name}: vertices={n} edges={} vars={} clauses={} charge_sum_mod4={} DPLL={} cook_r={} elapsed_ms={}",edges.len(),f.n,f.clauses.len(),charge.iter().sum::<usize>()%4,if count>0 {"SAT"}else{"UNSAT"},if count>0 {"PASS"}else{"n/a"},start.elapsed().as_millis());} else {println!("{name}: vertices={n} edges={} vars={} clauses={} charge_sum_mod4={} built",edges.len(),f.n,f.clauses.len(),charge.iter().sum::<usize>()%4);} }
fn random_graph(n:usize,seed:&mut u64)->Vec<(usize,usize)> { for _ in 0..100_000 { let mut stubs:Vec<_>=(0..n).flat_map(|v|[v,v,v]).collect(); for i in (1..stubs.len()).rev() {*seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); stubs.swap(i,(*seed as usize)%(i+1));} let mut edges=Vec::new(); let mut good=true; for pair in stubs.chunks_exact(2) {let e=(pair[0].min(pair[1]),pair[0].max(pair[1])); if e.0==e.1 || edges.contains(&e) {good=false;break} edges.push(e);} if good {edges.sort_unstable();return edges} } panic!("graph generation exhausted") }
fn unsigned_main() { tests(); let k4=vec![(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]; run("K4 sat",4,&k4,vec![0;4],true,Some("z4-k4-sat.cnf")); run("K4 unsat",4,&k4,vec![1,0,0,0],true,Some("z4-k4-unsat.cnf")); let mut p=Vec::new(); for i in 0..5 {p.push((i,(i+1)%5));p.push((i,5+i));p.push((5+i,5+(i+2)%5));} run("Petersen sat",10,&p,vec![0;10],true,Some("z4-petersen-sat.cnf")); run("Petersen unsat",10,&p,{let mut c=vec![0;10];c[0]=1;c},true,Some("z4-petersen-unsat.cnf")); run("K4 nonzero-sum counterexample",4,&k4,vec![1,1,0,0],true,None); let mut seed=0x5eed_u64; for k in 2..=10 {let e=random_graph(2*k,&mut seed); let n=2*k; run(&format!("random n={n} sat"),n,&e,vec![0;n],false,Some(&format!("z4-random-{n}-sat.cnf"))); let mut c=vec![0;n]; c[0]=1; run(&format!("random n={n} unsat"),n,&e,c,false,Some(&format!("z4-random-{n}-unsat.cnf")));} println!("CAVEAT: unsigned vertex equations do not have the claimed sum-charge criterion: one edge=1, others=0 gives charge sum 2 and is SAT"); }

// Negating a Z4 value only permutes its shared one-hot block.
fn oriented_vertex(f: &mut Formula, mut x: [[usize; 4]; 3], signs: [bool; 3], charge: usize, zero: usize) {
    for i in 0..3 {
        if !signs[i] { x[i] = [x[i][0], x[i][3], x[i][2], x[i][1]]; }
    }
    f.vertex(x, charge, zero);
}

fn oriented_tests() {
    for pattern in 0..8 {
        let signs = [(pattern & 1) != 0, (pattern & 2) != 0, (pattern & 4) != 0];
        for charge in 0..4 {
            let mut f = Formula::default();
            let z = f.constant();
            let x = [f.onehot_f(z), f.onehot_f(z), f.onehot_f(z)];
            oriented_vertex(&mut f, x, signs, charge, z);
            let models = solve(&f, true).0;
            assert_eq!(models, 16);
            for a in 0..4 { for b in 0..4 { for c in 0..4 {
                let values = [a,b,c];
                let mut fixed_values = Vec::new();
                for (block, value) in x.iter().zip(values) {
                    for (i, &v) in block.iter().enumerate() { fixed_values.push((v, i8::from(i == value))); }
                }
                let sum: i32 = (0..3).map(|i| if signs[i] { values[i] as i32 } else { -(values[i] as i32) }).sum();
                assert_eq!(fixed(&f, &fixed_values), u64::from(sum.rem_euclid(4) == charge as i32));
            } } }
            println!("oriented vertex signs={}{}{} charge={charge}: projection=16/64; full models={models}",
                if signs[0] {'+'} else {'-'}, if signs[1] {'+'} else {'-'}, if signs[2] {'+'} else {'-'});
        }
    }
}

fn oriented_build(n: usize, edges: &[(usize,usize)], charges: &[usize]) -> Formula {
    assert_eq!(charges.len(), n);
    let mut f = Formula::default();
    let z = f.constant();
    let blocks: Vec<_> = edges.iter().map(|_| f.onehot_f(z)).collect();
    for v in 0..n {
        let ids: Vec<_> = edges.iter().enumerate().filter(|(_,e)| e.0 == v || e.1 == v).map(|(i,_)|i).collect();
        assert_eq!(ids.len(), 3);
        let signs = [edges[ids[0]].0 == v, edges[ids[1]].0 == v, edges[ids[2]].0 == v];
        oriented_vertex(&mut f, [blocks[ids[0]],blocks[ids[1]],blocks[ids[2]]], signs, charges[v], z);
    }
    f
}

fn oriented_graph(name: &str, n: usize, edges: &[(usize,usize)], exact: bool) {
    for sum in [0,2,1] {
        let start = Instant::now();
        let mut charges = vec![0; n];
        charges[0] = sum;
        let f = oriented_build(n, edges, &charges);
        let filename = format!("z4o-{name}-sum{sum}.cnf");
        write_cnf(&f, &filename);
        if exact {
            let (count, cert) = solve(&f, false);
            assert_eq!(count > 0, sum == 0);
            if let Some(a) = &cert { assert!(cook_r(&f, a)); }
            println!("{name} sum{sum}: vars={} clauses={} DPLL={} cook_r={} elapsed_ms={}",
                f.n, f.clauses.len(), if count > 0 {"SAT"} else {"UNSAT"}, if count > 0 {"PASS"} else {"n/a"}, start.elapsed().as_millis());
        } else {
            println!("{name} sum{sum}: vars={} clauses={} written", f.n, f.clauses.len());
        }
    }
}

fn main() {
    if std::env::args().nth(1).as_deref() == Some("--unsigned") { unsigned_main(); return; }
    oriented_tests();
    let k4 = vec![(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)];
    // Indices on disk are one-based: constant uses 1..4 and each edge block occupies six variables.
    println!("K4 vertex 0, file indices, outgoing edges (0,1),(0,2),(0,3): x_e,0..3 = [5,6,7,8] [11,12,13,14] [17,18,19,20]");
    oriented_graph("k4", 4, &k4, true);
    let mut p = Vec::new();
    for i in 0..5 { p.push((i.min((i+1)%5), i.max((i+1)%5))); p.push((i,5+i)); let j=5+(i+2)%5; p.push(((5+i).min(j),(5+i).max(j))); }
    oriented_graph("petersen", 10, &p, true);
    let mut seed = 0x5eed_u64;
    for k in 2..=10 { let n=2*k; let edges=random_graph(n,&mut seed); oriented_graph(&format!("random-{n}"),n,&edges,false); }
    println!("orientation: every edge goes from its lower numbered endpoint to its higher numbered endpoint; charges=[sum,0,...]");
}
