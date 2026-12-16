use std::collections::{BTreeSet, VecDeque};

// Synthetic positive 1-in-3 constraints and graph-colouring encodings share
// the original Cook relation: every row sums to 1 mod 3 and the full witness
// uses at most two values. No plant information reaches either decoder.
type Triple = [usize; 3];

#[derive(Clone, Copy)]
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;
        self.0
    }
    fn below(&mut self, n: usize) -> usize { (self.next() as usize) % n }
    fn shuffle<T>(&mut self, xs: &mut [T]) {
        for i in (1..xs.len()).rev() { xs.swap(i, self.below(i + 1)); }
    }
}

fn md(x: i32) -> i32 { ((x % 3) + 3) % 3 }
fn mix(seed: u64, x: u64) -> u64 { seed ^ x.wrapping_mul(0x9e37_79b9_7f4a_7c15) }

fn plant(n: usize, rng: &mut Rng) -> Vec<bool> {
    let mut ids: Vec<_> = (0..n).collect();
    rng.shuffle(&mut ids);
    let mut one = vec![false; n];
    for &v in ids.iter().take(n / 3) { one[v] = true; }
    one
}

fn random_code(n: usize, m: usize, seed: u64) -> Vec<Triple> {
    let mut rng = Rng(seed | 1);
    let one = plant(n, &mut rng);
    let mut clauses = BTreeSet::new();
    let limit = n * n * n;
    for _ in 0..limit {
        if clauses.len() == m { break; }
        let mut t = [rng.below(n), rng.below(n), rng.below(n)];
        if t[0] == t[1] || t[0] == t[2] || t[1] == t[2] { continue; }
        t.sort_unstable();
        if t.iter().filter(|&&v| one[v]).count() == 1 { clauses.insert(t); }
    }
    assert_eq!(clauses.len(), m, "seeded planted triple sampler exhausted: n={n}, m={m}, seed={seed:#x}");
    clauses.into_iter().collect()
}
// K-PRIME 2026-12-05: on planted positive 1-in-3 instances (L=0 subclass of Codex's decoder),
// k' = #variables NOT fixed by affine consequences of the F3 system H x = 1 (x_j fixed iff
// unit vector e_j lies in rowspace(H)). When k'=0 the affine solution IS the certificate;
// it is then checked against Cook's R (Boolean, integer exact-one), never against F3.
fn rref(mut a: Vec<Vec<i32>>, cols: usize) -> Vec<Vec<i32>> {
    let mut r = 0;
    for c in 0..cols {
        let Some(p) = (r..a.len()).find(|&i| a[i][c] != 0) else { continue };
        a.swap(r, p);
        let inv = if a[r][c] == 1 { 1 } else { 2 };
        for x in a[r].iter_mut() { *x = md(*x * inv); }
        for i in 0..a.len() { if i != r && a[i][c] != 0 {
            let f = a[i][c]; let row = a[r].clone();
            for (x, y) in a[i].iter_mut().zip(row) { *x = md(*x - f * y); }
        }}
        r += 1;
    }
    a.truncate(r); a
}
fn cook_r(n: usize, rows: &[Triple], y: &[i32]) -> bool {
    y.len() == n && y.iter().all(|&b| b == 0 || b == 1)
        && rows.iter().all(|r| r.iter().map(|&i| y[i] as i64).sum::<i64>() == 1)
}
fn main() {
    const BASE: u64 = 0x6b70_7269_6d65_2026;
    println!("n  m/n  mean_rank  mean_k'  k'=0_count  certified_by_R  (200 planted instances each)");
    for n in [24usize, 48, 96] { for q in [1usize, 2, 3, 4, 5, 6, 8, 12] {
        let m = q * n / 4;
        let (mut rk, mut kp, mut zero, mut cert, mut ker1, mut shift, mut kc, mut kcd) = (0, 0, 0, 0, 0, 0, 0, 0);
        for s in 0..200u64 {
            let h = random_code(n, m, mix(BASE ^ ((n as u64) << 32) ^ ((q as u64) << 16), s));
            let aug: Vec<Vec<i32>> = h.iter().map(|t| { let mut v = vec![0; n + 1]; for &i in t { v[i] = 1; } v[n] = 1; v }).collect();
            let r = rref(aug, n);
            let fixed: Vec<Option<i32>> = (0..n).map(|j| r.iter().find(|row| row[j] != 0 && (0..n).all(|k| k == j || row[k] == 0)).map(|row| row[n])).collect();
            let k = fixed.iter().filter(|f| f.is_none()).count();
            rk += r.len(); kp += k;
            if r.len() + 1 == n && r.iter().all(|row| row[..n].iter().any(|&x| x != 0)) {
                // ker = <1>: particular solution (free col := 0) + t*1, pick the Boolean shift; Cook R decides.
                let free = (0..n).find(|&j| !r.iter().any(|row| row[j] != 0 && (0..j).all(|k| row[k] == 0))).unwrap();
                let mut x = vec![0i32; n];
                for row in &r { let piv = (0..n).find(|&j| row[j] != 0).unwrap(); x[piv] = md(row[n] - row[free] * 0); }
                for t in 0..3 { let y: Vec<i32> = x.iter().map(|&v| md(v + t)).collect(); if cook_r(n, &h, &y) { shift += 1; break; } }
                ker1 += 1;
            }
            // Component generalisation: ker contains 1_C per hypergraph component C (isolated vars = own C).
            let mut comp: Vec<usize> = (0..n).collect();
            fn f(c: &mut Vec<usize>, x: usize) -> usize { if c[x] != x { let r = f(c, c[x]); c[x] = r; } c[x] }
            for t in &h { let a = f(&mut comp, t[0]); for &v in &t[1..] { let b = f(&mut comp, v); comp[b] = a; } }
            let roots: Vec<usize> = (0..n).map(|v| f(&mut comp, v)).collect();
            let ncomp = { let mut u = roots.clone(); u.sort(); u.dedup(); u.len() };
            if r.len() + ncomp == n {
                let pivots: Vec<usize> = r.iter().map(|row| (0..n).find(|&j| row[j] != 0).unwrap()).collect();
                let mut x = vec![0i32; n];
                for (row, &pv) in r.iter().zip(&pivots) { x[pv] = row[n]; }
                // per component choose the shift t_C making it Boolean exact-one on its own clauses
                let mut y = x.clone(); let mut ok = true;
                let mut uniq = roots.clone(); uniq.sort(); uniq.dedup();
                for &c in &uniq {
                    let members: Vec<usize> = (0..n).filter(|&v| roots[v] == c).collect();
                    let rows: Vec<&Triple> = h.iter().filter(|t| roots[t[0]] == c).collect();
                    let good = (0..3).find(|&t| members.iter().all(|&v| md(x[v] + t) <= 1)
                        && rows.iter().all(|r| r.iter().map(|&i| md(x[i] + t)).sum::<i32>() == 1));
                    match good { Some(t) => for &v in &members { y[v] = md(x[v] + t); }, None => { ok = false; } }
                }
                kc += 1; if ok && cook_r(n, &h, &y) { kcd += 1; }
            }
            if k == 0 { zero += 1; let y: Vec<i32> = fixed.iter().map(|f| f.unwrap()).collect(); cert += usize::from(cook_r(n, &h, &y)); }
        }
        println!("{n:>3} {:.2} {:>9.1} {:>8.1} {:>10} {:>14}  ker=<1>:{ker1:>3} decoded_by_R:{shift:>3}  ker=<1_C>:{kc:>3} decoded_by_R:{kcd:>3}", m as f64 / n as f64, rk as f64 / 200.0, kp as f64 / 200.0, zero, cert);
    }}
}
