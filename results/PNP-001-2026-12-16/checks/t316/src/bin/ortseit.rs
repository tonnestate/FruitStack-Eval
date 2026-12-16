// PNP-001 — generic finite-CSP -> positive 1-in-3 encoder + Lichter–Pago OR_T(Tseitin_Z2, Tseitin_Z3) generator.
// ortseit <N> <seed> <ch2> <ch3> <mode: or|npc|z2|z3> > out.cnf      (3-regular random graphs on N vertices, N even)
// Encoding (exact): one-hot x_{v,a}; complements w_{v,a}=1-x_{v,a} via (x,w,f_v); per-variable FALSE gadget
// (a,b,f),(a,b,g),(f,g,h) forces f=g=0. Constraint (scope, tuples): selectors s_t, and for each position i, value a:
// EO({s_t : t_i = a} ∪ {w_{v_i,a}})  <=>  sum_{t_i=a} s_t = x_{v_i,a}.  EO of N>3 literals chained via p = l0+l1.
// The map var->(csp var, value) is written to stderr as "MAP v a idx".
use std::collections::BTreeSet;
struct Enc { nv: usize, cl: Vec<[usize; 3]>, x: Vec<Vec<usize>>, w: Vec<Vec<usize>>, fg: Vec<(usize, usize)> }
impl Enc {
    fn fresh(&mut self) -> usize { self.nv += 1; self.nv - 1 }
    fn var(&mut self, d: usize) -> usize {
        let (f, g, a, b, h) = (self.fresh(), self.fresh(), self.fresh(), self.fresh(), self.fresh());
        self.cl.extend([[a, b, f], [a, b, g], [f, g, h]]);
        let x: Vec<usize> = (0..d).map(|_| self.fresh()).collect(); let w: Vec<usize> = (0..d).map(|_| self.fresh()).collect();
        let v = self.x.len(); self.x.push(x.clone()); self.w.push(w.clone()); self.fg.push((f, g));
        self.eo(&x, (f, g)); for i in 0..d { self.cl.push([x[i], w[i], f]); } v
    }
    fn eo(&mut self, l: &[usize], (f, g): (usize, usize)) {
        match l.len() { 0 => panic!("empty EO"), 1 => self.cl.push([l[0], f, g]), 2 => self.cl.push([l[0], l[1], f]), 3 => self.cl.push([l[0], l[1], l[2]]),
            _ => { let (q, p) = (self.fresh(), self.fresh()); self.cl.push([l[0], l[1], q]); self.cl.push([q, p, f]);
                   let mut r = vec![p]; r.extend_from_slice(&l[2..]); self.eo(&r, (f, g)); } }
    }
    fn con(&mut self, scope: &[usize], tuples: &[Vec<usize>]) {
        let s: Vec<usize> = tuples.iter().map(|_| self.fresh()).collect();
        for (i, &v) in scope.iter().enumerate() { for a in 0..self.x[v].len() {
            let mut l: Vec<usize> = tuples.iter().zip(&s).filter(|(t, _)| t[i] == a).map(|(_, &si)| si).collect();
            l.push(self.w[v][a]); let fg = self.fg[v]; self.eo(&l, fg); } }
    }
}
fn regular3(n: usize, seed: u64) -> Vec<(usize, usize)> {
    let mut st = seed | 1; let mut rnd = |k: usize| { st ^= st << 13; st ^= st >> 7; st ^= st << 17; (st as usize) % k };
    loop { let mut pts: Vec<usize> = (0..3 * n).map(|i| i / 3).collect();
        for i in (1..pts.len()).rev() { let j = rnd(i + 1); pts.swap(i, j); }
        let es: Vec<(usize, usize)> = pts.chunks(2).map(|c| (c[0].min(c[1]), c[0].max(c[1]))).collect();
        let set: BTreeSet<_> = es.iter().copied().collect();
        if es.iter().all(|e| e.0 != e.1) && set.len() == es.len() { return es; } }
}
// Tseitin over Z_p with extra 'off' value p: vertex constraint sum_e sign*a_e = ch(v) mod p, plus (off,off,off)
fn tseitin(enc: &mut Enc, n: usize, seed: u64, p: usize, total: usize, off: bool) -> Vec<usize> { tseitin_w(enc, n, seed, p, total, off, false) }
// wild = Lichter–Pago OR_NPC (W_i = A_i): additionally every tuple over A_i ∪ {c_i} that contains c_i (c_i = value p)
fn tseitin_w(enc: &mut Enc, n: usize, seed: u64, p: usize, total: usize, off: bool, wild: bool) -> Vec<usize> {
    let es = regular3(n, seed); let d = if off { p + 1 } else { p };
    let ev: Vec<usize> = es.iter().map(|_| enc.var(d)).collect();
    for u in 0..n { let inc: Vec<(usize, i64)> = es.iter().enumerate().filter(|(_, e)| e.0 == u || e.1 == u).map(|(i, e)| (i, if e.0 == u { 1 } else { -1 })).collect();
        let ch = if u == 0 { total } else { 0 } as i64; let mut tup = vec![];
        for a in 0..p * p * p { let t = [a % p, a / p % p, a / (p * p)];
            if (0..3).map(|k| inc[k].1 * t[k] as i64).sum::<i64>().rem_euclid(p as i64) == ch { tup.push(t.to_vec()); } }
        if off && !wild { tup.push(vec![p, p, p]); }
        if wild { for a in 0..(p + 1).pow(3) { let t = [a % (p + 1), a / (p + 1) % (p + 1), a / ((p + 1) * (p + 1))]; if t.contains(&p) { tup.push(t.to_vec()); } } }
        let sc: Vec<usize> = inc.iter().map(|x| ev[x.0]).collect(); enc.con(&sc, &tup); }
    ev
}
// S3 = permutations of {0,1,2}; index -> perm; compose(a,b) = a∘b
fn s3() -> Vec<[usize; 3]> { vec![[0,1,2],[1,0,2],[0,2,1],[2,1,0],[1,2,0],[2,0,1]] }
fn s3mul(a: usize, b: usize) -> usize { let p = s3(); let c = [p[a][p[b][0]], p[a][p[b][1]], p[a][p[b][2]]]; p.iter().position(|q| *q == c).unwrap() }
fn s3inv(a: usize) -> usize { (0..6).find(|&b| s3mul(a, b) == 0).unwrap() }
// vertex u: product over incident edges (in edge-index order) of x_e (u low end) or x_e^{-1} (u high end) = ch(u)
fn s3tseitin(enc: &mut Enc, n: usize, seed: u64, ch0: usize) -> (Vec<(usize, usize)>, Vec<usize>) {
    let es = regular3(n, seed); let ev: Vec<usize> = es.iter().map(|_| enc.var(6)).collect();
    for u in 0..n { let inc: Vec<(usize, bool)> = es.iter().enumerate().filter(|(_, e)| e.0 == u || e.1 == u).map(|(i, e)| (i, e.0 == u)).collect();
        let ch = if u == 0 { ch0 } else { 0 }; let mut tup = vec![];
        for a in 0..216 { let t = [a % 6, a / 6 % 6, a / 36]; let mut g = 0;
            for k in 0..3 { let x = if inc[k].1 { t[k] } else { s3inv(t[k]) }; g = s3mul(g, x); } if g == ch { tup.push(t.to_vec()); } }
        let sc: Vec<usize> = inc.iter().map(|x| ev[x.0]).collect(); enc.con(&sc, &tup); }
    (es, ev)
}
fn s3count(n: usize, seed: u64, ch0: usize) -> u64 {
    let es = regular3(n, seed); let m = es.len(); let mut cnt = 0u64; let mut x = vec![0usize; m];
    loop { if (0..n).all(|u| { let mut g = 0; for (i, e) in es.iter().enumerate() { if e.0 == u { g = s3mul(g, x[i]); } else if e.1 == u { g = s3mul(g, s3inv(x[i])); } } g == if u == 0 { ch0 } else { 0 } }) { cnt += 1; }
        let mut i = 0; while i < m { x[i] += 1; if x[i] < 6 { break; } x[i] = 0; i += 1; } if i == m { return cnt; } }
}
fn main() {
    if std::env::args().nth(1).as_deref() == Some("s3count") { let a: Vec<String> = std::env::args().collect();
        println!("S3-Tseitin n={} seed={} ch0={} -> solutions {}", a[2], a[3], a[4], s3count(a[2].parse().unwrap(), a[3].parse().unwrap(), a[4].parse().unwrap())); return; }
    if std::env::args().nth(1).as_deref() == Some("s3") { let a: Vec<String> = std::env::args().collect();
        let mut e = Enc { nv: 0, cl: vec![], x: vec![], w: vec![], fg: vec![] }; s3tseitin(&mut e, a[2].parse().unwrap(), a[3].parse().unwrap(), a[4].parse().unwrap());
        for c in &e.cl { println!("{} {} {}", c[0], c[1], c[2]); } eprintln!("vars={} clauses={}", e.nv, e.cl.len()); return; }
    let a: Vec<String> = std::env::args().collect();
    let (n, seed, c2, c3, mode): (usize, u64, usize, usize, &str) = (a[1].parse().unwrap(), a[2].parse().unwrap(), a[3].parse().unwrap(), a[4].parse().unwrap(), &a[5]);
    let mut e = Enc { nv: 0, cl: vec![], x: vec![], w: vec![], fg: vec![] };
    match mode {
        "z2" => { tseitin(&mut e, n, seed, 2, c2, false); }
        "z3" => { tseitin(&mut e, n, seed + 1, 3, c3, false); }
        "npc" => { // OR_NPC[Z2^[3], Z3^[3]] (Lichter–Pago Sec. 3.2, Thm 5.9): S^B = B1 x B2 complete, S^A forbids only (c1, c2)
               let b1 = tseitin_w(&mut e, n, seed, 2, c2, true, true); let b2 = tseitin_w(&mut e, n, seed + 1, 3, c3, true, true);
               let mut t = vec![]; for x in 0..3 { for y in 0..4 { if !(x == 2 && y == 3) { t.push(vec![x, y]); } } }
               for &u in &b1 { for &v in &b2 { e.con(&[u, v], &t); } }
               eprintln!("PROBE c1-indicator of b1[0]: var {} ; c2-indicator of b2[0]: var {}", e.x[b1[0]][2], e.x[b2[0]][3]);
               eprintln!("C1 {}", b1.iter().map(|&u| e.x[u][2].to_string()).collect::<Vec<_>>().join(",")); eprintln!("C2 {}", b2.iter().map(|&u| e.x[u][3].to_string()).collect::<Vec<_>>().join(",")); eprintln!("FG {}", e.fg.iter().map(|&(f, g)| format!("{f}=0,{g}=0")).collect::<Vec<_>>().join(",")); }
        _ => { let b1 = tseitin(&mut e, n, seed, 2, c2, true); let b2 = tseitin(&mut e, n, seed + 1, 3, c3, true);
               // S(b1[0], b2[0]) = A1 x {c2}  ∪  {c1} x A2     (single S-edge; both sides connected internally)
               let mut t = vec![]; for x in 0..2 { t.push(vec![x, 3]); } for y in 0..3 { t.push(vec![2, y]); } e.con(&[b1[0], b2[0]], &t);
               eprintln!("PROBE c1-indicator of b1[0]: var {}", e.x[b1[0]][2]); }
    }
    for c in &e.cl { println!("{} {} {}", c[0], c[1], c[2]); }
    eprintln!("vars={} clauses={}", e.nv, e.cl.len());
}
