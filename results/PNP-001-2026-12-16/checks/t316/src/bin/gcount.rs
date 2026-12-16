use std::collections::BTreeSet; type T = [usize; 3];
use std::collections::HashMap;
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
fn models(cl: &[T], vars: &[usize], cap: usize) -> Option<Vec<Vec<u8>>> {
    let idx: HashMap<usize, usize> = vars.iter().enumerate().map(|(i, &v)| (v, i)).collect();
    let loc: Vec<[usize; 3]> = cl.iter().map(|t| [idx[&t[0]], idx[&t[1]], idx[&t[2]]]).collect();
    let n = vars.len();
    let mut occ = vec![vec![]; n]; for (ci, t) in loc.iter().enumerate() { for &i in t { occ[i].push(ci); } }
    let mut out = Vec::new();
    fn prop(loc: &[[usize; 3]], occ: &[Vec<usize>], v: &mut Vec<i8>, start: Vec<usize>) -> bool {
        let mut q = start;
        while let Some(ci) = q.pop() { let t = loc[ci];
            let ones = t.iter().filter(|&&i| v[i] == 1).count(); let fr: Vec<usize> = t.iter().copied().filter(|&i| v[i] < 0).collect();
            if ones > 1 || (ones == 0 && fr.is_empty()) { return false; }
            let set: Vec<(usize, i8)> = if ones == 1 { fr.iter().map(|&i| (i, 0)).collect() } else if fr.len() == 1 { vec![(fr[0], 1)] } else { vec![] };
            for (i, b) in set { v[i] = b; q.extend(occ[i].iter().copied()); } }
        true
    }
    fn rec(loc: &[[usize; 3]], occ: &[Vec<usize>], v: Vec<i8>, out: &mut Vec<Vec<u8>>, cap: usize) -> bool {
        if out.len() > cap { return false; }
        let Some(j) = (0..v.len()).find(|&j| v[j] < 0) else { out.push(v.iter().map(|&x| x as u8).collect()); return true };
        for b in [0i8, 1] { let mut w = v.clone(); w[j] = b; if prop(loc, occ, &mut w, occ[j].clone()) { if !rec(loc, occ, w, out, cap) { return false; } } }
        true
    }
    let mut v = vec![-1i8; n];
    if !prop(&loc, &occ, &mut v, (0..loc.len()).collect()) { return Some(vec![]); }
    if rec(&loc, &occ, v, &mut out, cap) { Some(out) } else { None }
}
// gcount: number of full models of one Z5 vertex gadget (+constant gadget) per edge-value triple => G1 (aux functional?)
fn main() {
    let mut hist = std::collections::BTreeMap::new();
    for pattern in 0..8u32 { for charge in 0..P {
        let signs = std::array::from_fn(|i| pattern & (1 << i) != 0);
        let mut f = Formula::default(); let z = f.constant(); let x = [f.onehot(z), f.onehot(z), f.onehot(z)]; f.vertex(x, signs, charge, z);
        let vars: Vec<usize> = (0..f.n).collect();
        let ms = models(&f.clauses, &vars, 1_000_000).expect("cap");
        let mut per: std::collections::BTreeMap<[usize; 3], usize> = Default::default();
        for m in &ms { let t: [usize; 3] = std::array::from_fn(|i| (0..P).find(|&j| m[x[i][j]] == 1).unwrap()); *per.entry(t).or_insert(0) += 1; }
        assert_eq!(per.len(), 25);
        for (_, c) in per { *hist.entry(c).or_insert(0) += 1; }
    } }
    println!("Z5 vertex gadget: models per allowed edge triple -> number of (pattern,charge,triple) cases: {:?}", hist);
}
