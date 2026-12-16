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
// XCHAR 2026-12-05: cross-characteristic Boolean propagation (T151 coupling).
// Valid certificates satisfy H y = 1 over Z, hence over F2 and F3. Repeat to fixpoint:
//  (i) integer exact-one unit propagation on original clauses;
//  (ii) RREF of the substituted system over F_p (p=2,3); each RREF row with support <= W is
//       resolved by enumerating its Boolean assignments; values forced in all survivors are fixed.
// Sound: only consequences valid for every Cook certificate are used. Acceptance only by cook_r.
const W: usize = 4;
fn rref_p(mut a: Vec<Vec<i32>>, cols: usize, p: i32) -> Vec<Vec<i32>> {
    let mut r = 0;
    for c in 0..cols {
        let Some(pv) = (r..a.len()).find(|&i| a[i][c] != 0) else { continue };
        a.swap(r, pv);
        let inv = (1..p).find(|&k| (a[r][c] * k) % p == 1).unwrap();
        for x in a[r].iter_mut() { *x = (*x * inv).rem_euclid(p); }
        for i in 0..a.len() { if i != r && a[i][c] != 0 {
            let f = a[i][c]; let row = a[r].clone();
            for (x, y) in a[i].iter_mut().zip(row) { *x = (*x - f * y).rem_euclid(p); }
        }}
        r += 1;
    }
    a.truncate(r); a
}
fn cook_r(n: usize, rows: &[Triple], y: &[i32]) -> bool {
    y.len() == n && y.iter().all(|&b| b == 0 || b == 1)
        && rows.iter().all(|r| r.iter().map(|&i| y[i] as i64).sum::<i64>() == 1)
}
// returns Err if a contradiction is derived (instance unsatisfiable), else fixed values
fn propagate(n: usize, h: &[Triple], init: Vec<Option<i32>>) -> Result<Vec<Option<i32>>, ()> {
    let mut v = init;
    loop {
        let mut changed = false;
        for t in h {
            let ones = t.iter().filter(|&&i| v[i] == Some(1)).count();
            let free: Vec<usize> = t.iter().copied().filter(|&i| v[i].is_none()).collect();
            if ones > 1 || (ones == 0 && free.is_empty()) { return Err(()); }
            if ones == 1 { for &i in &free { v[i] = Some(0); changed = true; } }
            else if free.len() == 1 { v[free[0]] = Some(1); changed = true; }
        }
        for p in [2i32, 3] {
            let rows: Vec<Vec<i32>> = h.iter().map(|t| {
                let mut row = vec![0; n + 1]; let mut rhs = 1;
                for &i in t { match v[i] { Some(b) => rhs -= b, None => row[i] = 1 } }
                row[n] = rhs.rem_euclid(p); row }).collect();
            for row in rref_p(rows, n, p) {
                let sup: Vec<usize> = (0..n).filter(|&j| row[j] != 0).collect();
                if sup.is_empty() { if row[n] != 0 { return Err(()); } continue; }
                if sup.len() > W { continue; }
                let sols: Vec<u32> = (0..1u32 << sup.len()).filter(|&m| {
                    sup.iter().enumerate().map(|(k, &j)| row[j] * ((m >> k) & 1) as i32).sum::<i32>().rem_euclid(p) == row[n] }).collect();
                if sols.is_empty() { return Err(()); }
                for (k, &j) in sup.iter().enumerate() {
                    let b0 = (sols[0] >> k) & 1;
                    if sols.iter().all(|&m| (m >> k) & 1 == b0) && v[j].is_none() { v[j] = Some(b0 as i32); changed = true; }
                }
            }
        }
        if !changed { return Ok(v); }
    }
}
// STALL ANALYSIS 2026-12-05: exact backtracking solver (same sound propagation) decides whether
// the probe's partial assignment is still extendable; locate the FIRST probe step whose choice
// makes the residual unsatisfiable, and compare that choice with forced alternatives.
fn sat(n: usize, h: &[Triple], v: Vec<Option<i32>>, budget: &mut u64) -> Option<bool> {
    if *budget == 0 { return None; } *budget -= 1;
    let v = match propagate(n, h, v) { Ok(v) => v, Err(()) => return Some(false) };
    let Some(j) = (0..n).find(|&j| v[j].is_none()) else { return Some(true) };
    for b in [0, 1] { let mut w = v.clone(); w[j] = Some(b); match sat(n, h, w, budget) { Some(true) => return Some(true), None => return None, _ => {} } }
    Some(false)
}
fn main() {
    const BASE: u64 = 0x7863_6861_7232_0126;
    let n = 48usize;
    for q in [4usize, 5, 6] {
        let m = q * n / 8;
        let (mut stalls, mut first_wrong_val0, mut steps_hist, mut gap_hist) = (0, 0, Vec::new(), Vec::new());
        for s in 0..200u64 {
            let h = random_code(n, m, mix(BASE ^ ((n as u64) << 32) ^ ((q as u64) << 16), s));
            let mut v = propagate(n, &h, vec![None; n]).unwrap();
            let mut step = 0; let mut wrong: Option<(usize, usize)> = None; let mut stalled = false;
            while let Some(j) = (0..n).find(|&j| v[j].is_none()) {
                let mut next = None; let mut chosen = 0;
                for b in [0, 1] { let mut w = v.clone(); w[j] = Some(b); if let Ok(r) = propagate(n, &h, w) { next = Some(r); chosen = b; break; } }
                let Some(r) = next else { stalled = true; break };
                if wrong.is_none() { let mut bud = 2_000_000; if sat(n, &h, r.clone(), &mut bud) == Some(false) { wrong = Some((step, chosen as usize)); } }
                v = r; step += 1;
            }
            if stalled { stalls += 1;
                if let Some((ws, val)) = wrong { steps_hist.push(ws); gap_hist.push(step - ws); if val == 0 { first_wrong_val0 += 1; } }
            }
        }
        println!("m/n={:.3} stalls={stalls} first_wrong_found={} wrong_choice_was_0={first_wrong_val0} wrong_step={:?} steps_until_stall={:?}",
            m as f64 / n as f64, steps_hist.len(), steps_hist, gap_hist);
    }
}
