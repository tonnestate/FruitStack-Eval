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
        if int_stage(n, h, &mut v)? { changed = true; }
        if !changed { return Ok(v); }
    }
}

// INTEGER STAGE (2026-12-05): echelon form over Z (gcd row operations, i128, overflow => stop, sound)
// of the substituted system H y = 1, then bound propagation on the Boolean cube for EVERY row:
// row sum a_i y_i = b with L = sum min(0,a_i), U = sum max(0,a_i): infeasible if b<L or b>U;
// a_i>0 and U-a_i<b => y_i=1; a_i>0 and L+a_i>b => y_i=0; symmetric for a_i<0. Sound: every Cook
// certificate satisfies each integer combination of the clause equations.
fn int_stage(n: usize, h: &[Triple], v: &mut Vec<Option<i32>>) -> Result<bool, ()> {
    let mut rows: Vec<Vec<i128>> = h.iter().map(|t| { let mut r = vec![0i128; n + 1]; let mut b = 1i128;
        for &i in t { match v[i] { Some(x) => b -= x as i128, None => r[i] = 1 } } r[n] = b; r }).collect();
    let mut rank = 0;
    'cols: for c in 0..n {
        loop {
            let nz: Vec<usize> = (rank..rows.len()).filter(|&i| rows[i][c] != 0).collect();
            if nz.is_empty() { continue 'cols; }
            let p = *nz.iter().min_by_key(|&&i| rows[i][c].abs()).unwrap();
            rows.swap(rank, p);
            let mut done = true;
            for i in 0..rows.len() { if i != rank && rows[i][c] != 0 {
                let q = rows[i][c].div_euclid(rows[rank][c]);
                for k in 0..=n { let Some(x) = rows[i][k].checked_sub(q.checked_mul(rows[rank][k]).ok_or(())?) else { return Ok(false) }; rows[i][k] = x;
                    if x.abs() > 1i128 << 100 { return Ok(false); } }
                if i > rank && rows[i][c] != 0 { done = false; }
            }}
            if done { rank += 1; break; }
        }
    }
    let mut changed = false;
    for r in &rows {
        let sup: Vec<usize> = (0..n).filter(|&j| r[j] != 0 && v[j].is_none()).collect();
        let b = r[n] - (0..n).filter(|&j| r[j] != 0 && v[j].is_some()).map(|j| r[j] * v[j].unwrap() as i128).sum::<i128>();
        let lo: i128 = sup.iter().map(|&j| r[j].min(0)).sum(); let hi: i128 = sup.iter().map(|&j| r[j].max(0)).sum();
        if b < lo || b > hi { return Err(()); }
        for &j in &sup { if v[j].is_some() { continue; } let a = r[j];
            let forced = if a > 0 { if hi - a < b { Some(1) } else if lo + a > b { Some(0) } else { None } }
                         else { if lo - a > b { Some(1) } else if hi + a < b { Some(0) } else { None } };
            if let Some(x) = forced { v[j] = Some(x); changed = true; } }
    }
    Ok(changed)
}
fn main() {
    // focused comparison: exactly the xchar stall band, probing decoder WITH the integer stage
    const BASE: u64 = 0x7863_6861_7232_0126;
    println!("n  m/n  probe+Z decoded&R  stalled   (xchar F2/F3-only stalls for reference: n96 0.5:11 0.625:65 0.75:57)");
    for n in [48usize, 96] { for q in [4usize, 5, 6] {
        let m = q * n / 8; let (mut ok_n, mut st) = (0, 0);
        for s in 0..200u64 {
            let h = random_code(n, m, mix(BASE ^ ((n as u64) << 32) ^ ((q as u64) << 16), s));
            let mut v = propagate(n, &h, vec![None; n]).expect("soundness");
            let mut good = true;
            while let Some(j) = (0..n).find(|&j| v[j].is_none()) {
                let mut next = None;
                for b in [0, 1] { let mut w = v.clone(); w[j] = Some(b); if let Ok(r) = propagate(n, &h, w) { next = Some(r); break; } }
                match next { Some(r) => v = r, None => { good = false; break; } }
            }
            let y: Vec<i32> = v.iter().map(|x| x.unwrap_or(-1)).collect();
            if good && cook_r(n, &h, &y) { ok_n += 1 } else { st += 1 }
        }
        println!("{n:>3} {:.3} {ok_n:>17} {st:>8}", m as f64 / n as f64);
    }}
}
