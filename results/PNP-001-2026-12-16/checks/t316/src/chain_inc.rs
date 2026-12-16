// Z_q, q = p^k (chain ring: every x = unit * p^v). Z_M = prod of such by CRT, so a contradiction over Z_M
// exists iff one exists over some prime-power component. Everything reduced mod q: no coefficient growth.
#[derive(Clone, Copy)] struct Ch { p: i64, q: i64 }
impl Ch {
    fn val(&self, x: i64) -> u32 { let mut x = x.rem_euclid(self.q); if x == 0 { return 99; } let mut v = 0; while x % self.p == 0 { x /= self.p; v += 1; } v }
    fn pw(&self, v: u32) -> i64 { self.p.pow(v) }
    fn inv(&self, u: i64) -> i64 { let (mut a, mut b, mut x0, mut x1) = (u.rem_euclid(self.q), self.q, 1i64, 0i64);
        while b != 0 { let t = a / b; (a, b) = (b, a - t * b); (x0, x1) = (x1, x0 - t * x1); } assert_eq!(a, 1); x0.rem_euclid(self.q) }
    // normalised so that the entry becomes p^v: multiplier = inverse of the unit part
    fn unit_inv(&self, x: i64) -> i64 { let v = self.val(x); self.inv(x.rem_euclid(self.q) / self.pw(v)) }
}
// kernel {c : A c = 0 over Z_q} via Smith form U A V = diag(p^e); ker = V * ker(D). O(r w^2) for r rows, w cols.
fn kernel_chain(a0: &[Vec<i64>], w: usize, c: Ch) -> Vec<Vec<i64>> {
    let q = c.q; let mut a: Vec<Vec<i64>> = a0.iter().map(|r| r.iter().map(|x| x.rem_euclid(q)).collect()).collect();
    let mut v: Vec<Vec<i64>> = (0..w).map(|i| (0..w).map(|j| (i == j) as i64).collect()).collect(); // v[row][col]
    let mut es = vec![];
    for t in 0..w.min(a.len()) {
        let mut best: Option<(u32, usize, usize)> = None;
        'f: for i in t..a.len() { for j in t..w { let e = c.val(a[i][j]); if e < 99 && best.map_or(true, |b| e < b.0) { best = Some((e, i, j)); if e == 0 { break 'f; } } } }
        let Some((e, i, j)) = best else { break };
        a.swap(t, i); for r in a.iter_mut() { r.swap(t, j); } for r in v.iter_mut() { r.swap(t, j); }
        let u = c.unit_inv(a[t][t]); for x in a[t].iter_mut() { *x = (*x * u).rem_euclid(q); }
        let pe = c.pw(e); let piv = a[t].clone();
        for i2 in 0..a.len() { if i2 != t && a[i2][t] != 0 { let f = a[i2][t] / pe; for k in 0..w { a[i2][k] = (a[i2][k] - f * piv[k]).rem_euclid(q); } } }
        for j2 in t + 1..w { if a[t][j2] != 0 { let f = a[t][j2] / pe; a[t][j2] = 0; for r in v.iter_mut() { r[j2] = (r[j2] - f * r[t]).rem_euclid(q); } } }
        es.push(e);
    }
    let mut out = vec![];
    for t in 0..w { let s = if t < es.len() { if es[t] == 0 { continue } q / c.pw(es[t]) } else { 1 };
        let col: Vec<i64> = (0..w).map(|r| (v[r][t] * s).rem_euclid(q)).collect(); if col.iter().any(|&x| x != 0) { out.push(col); } }
    out
}
// Howell-style echelon over Z_q: pivots normalised to p^e; annihilator p^(k-e)*row always re-inserted.
// Howell-style echelon over Z_q: pivots normalised to p^e; annihilator p^(k-e)*row always re-inserted.
// Every row carries its provenance (sparse multipliers over the inserted forms) => refutation certificate.
type Prov = std::collections::HashMap<u32, i64>;
static NOPROV: std::sync::OnceLock<bool> = std::sync::OnceLock::new(); // NOPROV=1: skip provenance (verdict only, no certificate)
fn pcomb(a: &Prov, x: i64, b: &Prov, y: i64, q: i64) -> Prov { let mut r = Prov::new();
    if *NOPROV.get_or_init(|| std::env::var("NOPROV").is_ok()) { return r; }
    for (&k, &v) in a { *r.entry(k).or_insert(0) += x * v; } for (&k, &v) in b { *r.entry(k).or_insert(0) += y * v; }
    r.retain(|_, v| { *v = v.rem_euclid(q); *v != 0 }); r }
struct ChainBasis { c: Ch, n: usize, rows: std::collections::BTreeMap<usize, (Vec<i64>, Prov)>, nf: u32 }
impl ChainBasis {
    // returns Some((t, lambda)) when the inserted forms imply 0 = t != 0 over Z_q
    fn insert(&mut self, v0: Vec<i64>) -> Option<(i64, Prov)> {
        let (c, n, q) = (self.c, self.n, self.c.q); let e0 = Prov::new();
        let id = self.nf; self.nf += 1;
        let mut work = vec![(v0, Prov::from([(id, 1)]))];
        while let Some((mut v, mut pv)) = work.pop() {
            for x in v.iter_mut() { *x = x.rem_euclid(q); }
            loop {
                let Some(pc) = (0..n).find(|&k| v[k] != 0) else { if v[n] != 0 { return Some((v[n], pv)); } break };
                let u = c.unit_inv(v[pc]); for x in v.iter_mut() { *x = (*x * u).rem_euclid(q); } pv = pcomb(&pv, u, &e0, 0, q);
                let ev = c.val(v[pc]);
                match self.rows.get(&pc) {
                    None => { if ev > 0 { let s = q / c.pw(ev); work.push((v.iter().map(|&x| (x * s).rem_euclid(q)).collect(), pcomb(&pv, s, &e0, 0, q))); }
                              self.rows.insert(pc, (v, pv)); break; }
                    Some((row, pr)) => { let er = c.val(row[pc]);
                        if ev >= er { let f = c.pw(ev - er); for k in 0..=n { v[k] = (v[k] - f * row[k]).rem_euclid(q); } pv = pcomb(&pv, 1, pr, -f, q); }
                        else { let (old, po) = self.rows.insert(pc, (v.clone(), pv.clone())).unwrap();
                               let s = q / c.pw(ev); work.push((v.iter().map(|&x| (x * s).rem_euclid(q)).collect(), pcomb(&pv, s, &e0, 0, q)));
                               let f = c.pw(er - ev); v = (0..=n).map(|k| (old[k] - f * v[k]).rem_euclid(q)).collect(); pv = pcomb(&po, 1, &pv, -f, q); } }
                }
            }
        }
        None
    }
    // back substitution (free columns = 0); None if a pivot equation is not divisible (basis not Howell-closed)
    #[allow(dead_code)]
    fn solve(&self) -> Option<Vec<i64>> { let (n, q) = (self.n, self.c.q); let mut y = vec![0i64; n];
        for (&pc, (row, _)) in self.rows.iter().rev() { let mut r = row[n]; for k in pc + 1..n { r = (r - row[k] * y[k]).rem_euclid(q); }
            let pe = row[pc]; if r % pe != 0 { return None; } y[pc] = (r / pe).rem_euclid(q); }
        Some(y) }
}

