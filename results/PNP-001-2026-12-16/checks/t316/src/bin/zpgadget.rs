use std::fs;
use std::time::{Duration, Instant};

const P: usize = 5;
#[derive(Default)]
struct Formula { n: usize, clauses: Vec<[usize; 3]> }
impl Formula {
    fn var(&mut self) -> usize { let v = self.n; self.n += 1; v }
    fn clause(&mut self, a: usize, b: usize, c: usize) {
        assert!(a != b && a != c && b != c);
        self.clauses.push([a,b,c]);
    }
    fn constant(&mut self) -> usize {
        let t=self.var(); let a=self.var(); let b=self.var(); let c=self.var();
        self.clause(t,a,b); self.clause(t,a,c); self.clause(t,b,c); a
    }
    fn sum2(&mut self, a:usize, b:usize, out:usize, zero:usize) {
        let neg=self.var(); self.clause(a,b,neg); self.clause(neg,out,zero);
    }
    fn sum5(&mut self, x:[usize;P], out:usize, zero:usize) {
        let a=self.var(); let b=self.var(); let c=self.var();
        self.sum2(x[0],x[1],a,zero); self.sum2(x[2],x[3],b,zero);
        self.sum2(a,b,c,zero); self.sum2(c,x[4],out,zero);
    }
    fn onehot(&mut self, zero:usize) -> [usize;P] {
        let x=std::array::from_fn(|_| self.var());
        let a=self.var(); let b=self.var();
        self.sum2(x[0],x[1],a,zero); self.sum2(x[2],x[3],b,zero);
        self.clause(a,b,x[4]); x
    }
    fn vertex(&mut self, mut x:[[usize;P];3], signs:[bool;3], charge:usize, zero:usize) {
        for i in 0..3 { if !signs[i] { x[i]=std::array::from_fn(|j| x[i][(P-j)%P]); } }
        let y: [[usize;P];P]=std::array::from_fn(|_| std::array::from_fn(|_| self.var()));
        for i in 0..P { self.sum5(y[i],x[0][i],zero); }
        for j in 0..P { self.sum5(std::array::from_fn(|i| y[i][j]),x[1][j],zero); }
        for k in 0..P { self.sum5(std::array::from_fn(|i| y[i][(charge+2*P-i-k)%P]),x[2][k],zero); }
    }
}
#[derive(PartialEq, Debug)]
enum ResultDpll { Sat(Vec<i8>), Unsat, Timeout }
// Independent integer exact-one propagation and branching; timeout is never treated as UNSAT.
fn search(f:&Formula, mut a:Vec<i8>, deadline:Instant, nodes:&mut u64) -> ResultDpll {
    *nodes+=1;
    if *nodes % 256 == 0 && Instant::now() >= deadline { return ResultDpll::Timeout; }
    loop {
        let mut changed=false;
        for c in &f.clauses {
            let mut ones=0; let mut unknown=0; let mut last=0;
            for &v in c { if a[v]==1 {ones+=1} else if a[v]<0 {unknown+=1; last=v} }
            if ones>1 || (ones==0 && unknown==0) {return ResultDpll::Unsat;}
            if ones==1 { for &v in c {if a[v]<0 {a[v]=0; changed=true;}} }
            else if unknown==1 {a[last]=1; changed=true;}
        }
        if !changed {break;}
    }
    if let Some(v)=a.iter().position(|&x| x<0) {
        for value in [1,0] {
            let mut b=a.clone(); b[v]=value;
            match search(f,b,deadline,nodes) { ResultDpll::Unsat => {}, other => return other }
        }
        ResultDpll::Unsat
    } else {ResultDpll::Sat(a)}
}
fn solve(f:&Formula, a:Vec<i8>, deadline:Instant) -> (ResultDpll,u64) {
    let mut nodes=0; let r=search(f,a,deadline,&mut nodes); (r,nodes)
}
fn cook_r(f:&Formula,a:&[i8])->bool {
    a.len()==f.n && a.iter().all(|&x| x==0 || x==1) && f.clauses.iter().all(|c|
        c[0]!=c[1] && c[0]!=c[2] && c[1]!=c[2] && c.iter().all(|&v| v<f.n) && c.iter().map(|&v| a[v] as usize).sum::<usize>()==1)
}
fn projection_tests() {
    let start=Instant::now(); let deadline=start+Duration::from_secs(60);
    let mut edge=Formula::default(); let zero=edge.constant(); let block=edge.onehot(zero);
    for mask in 0u32..32 {
        let mut a=vec![-1;edge.n];
        for (i,&v) in block.iter().enumerate() { a[v]=((mask >> i) & 1) as i8; }
        let (result,_)=solve(&edge,a,deadline);
        assert_eq!(matches!(result,ResultDpll::Sat(_)),mask.count_ones()==1);
        assert_ne!(result,ResultDpll::Timeout);
    }
    println!("edge one-hot: 32 Boolean assignments PASS");
    for pattern in 0..8 { for charge in 0..P {
        let signs=std::array::from_fn(|i| pattern & (1<<i)!=0);
        let mut f=Formula::default(); let z=f.constant();
        let x=[f.onehot(z),f.onehot(z),f.onehot(z)]; f.vertex(x,signs,charge,z);
        let mut count=0;
        for a in 0..P { for b in 0..P { for c in 0..P {
            let values=[a,b,c]; let mut assignment=vec![-1;f.n];
            for (block,value) in x.iter().zip(values) {for (i,&v) in block.iter().enumerate() {assignment[v]=i8::from(i==value);}}
            let expected=(0..3).map(|i| if signs[i] {values[i] as i32} else {-(values[i] as i32)}).sum::<i32>().rem_euclid(P as i32)==charge as i32;
            match solve(&f,assignment,deadline).0 {
                ResultDpll::Sat(cert) => {assert!(expected && cook_r(&f,&cert)); count+=1;},
                ResultDpll::Unsat => assert!(!expected),
                ResultDpll::Timeout => panic!("projection check exceeded 60 seconds"),
            }
        } } }
        assert_eq!(count,25);
        println!("projection signs={pattern:03b} charge={charge}: {count}/125 PASS");
    } }
    assert!(start.elapsed()<Duration::from_secs(60));
    println!("projection total: 40 patterns, 5000 triples, elapsed_ms={}",start.elapsed().as_millis());
}
fn build(n:usize,edges:&[(usize,usize)],charges:&[usize])->Formula {
    assert_eq!(charges.len(),n); let mut f=Formula::default(); let z=f.constant();
    let blocks:Vec<_>=edges.iter().map(|_| f.onehot(z)).collect();
    for v in 0..n {
        let ids:Vec<_>=edges.iter().enumerate().filter(|(_,e)| e.0==v || e.1==v).map(|(i,_)|i).collect();
        assert_eq!(ids.len(),3);
        let signs=std::array::from_fn(|i| edges[ids[i]].0==v);
        f.vertex(std::array::from_fn(|i| blocks[ids[i]]),signs,charges[v],z);
    } f
}
fn random_graph(n:usize,seed:&mut u64)->Vec<(usize,usize)> {
    for _ in 0..100_000 {
        let mut stubs:Vec<_>=(0..n).flat_map(|v| [v,v,v]).collect();
        for i in (1..stubs.len()).rev() { *seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); stubs.swap(i,(*seed as usize)%(i+1)); }
        let mut edges=Vec::new(); let mut good=true;
        for pair in stubs.chunks_exact(2) { let e=(pair[0].min(pair[1]),pair[0].max(pair[1])); if e.0==e.1 || edges.contains(&e) {good=false;break;} edges.push(e); }
        if good {edges.sort_unstable(); return edges;}
    } panic!("graph generation exhausted")
}
fn graph(name:&str,n:usize,edges:&[(usize,usize)],check:bool,deadline:Instant) {
    for sum in 0..=2 {
        let mut charges=vec![0;n]; charges[0]=sum;
        let f=build(n,edges,&charges);
        let mut s=String::new(); for c in &f.clauses {s.push_str(&format!("{} {} {}\n",c[0]+1,c[1]+1,c[2]+1));}
        fs::write(format!("zp5-{name}-sum{sum}.cnf"),s).unwrap();
        if check {
            let start=Instant::now(); let (r,nodes)=solve(&f,vec![-1;f.n],deadline);
            let (status,cook)=match r {
                ResultDpll::Sat(a)=>{assert_eq!(sum,0); assert!(cook_r(&f,&a)); ("SAT","PASS")},
                ResultDpll::Unsat=>{assert_ne!(sum,0); ("UNSAT","n/a")},
                ResultDpll::Timeout=>("TIMEOUT","n/a"),
            };
            println!("{name} sum{sum}: vertices={n} edges={} vars={} clauses={} DPLL={status} cook_r={cook} nodes={nodes} elapsed_ms={}",edges.len(),f.n,f.clauses.len(),start.elapsed().as_millis());
        } else {println!("{name} sum{sum}: vertices={n} edges={} vars={} clauses={} written",edges.len(),f.n,f.clauses.len());}
    }
}
fn main() {
    projection_tests();
    println!("sizes: global FALSE 4 vars 3 clauses; edge one-hot 9 vars 5 clauses; vertex core 130 vars 120 clauses");
    let k4=vec![(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)];
    graph("k4",4,&k4,true,Instant::now()+Duration::from_secs(120));
    let mut p=Vec::new(); for i in 0..5 {let j=(i+1)%5; p.push((i.min(j),i.max(j))); p.push((i,5+i)); let j=5+(i+2)%5; p.push(((5+i).min(j),(5+i).max(j)));}
    graph("petersen",10,&p,true,Instant::now()+Duration::from_secs(55));
    let mut seed=0x5eed_u64; for n in (6..=20).step_by(2) {let e=random_graph(n,&mut seed); graph(&format!("random-{n}"),n,&e,false,Instant::now());}
    println!("orientation: lower endpoint to higher endpoint; charges=[sum,0,...]; format: positive 1-in-3 triples, one-based, no header");
}
