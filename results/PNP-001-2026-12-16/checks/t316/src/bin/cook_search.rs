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
// SAC 2026-12-05: accept a literal only if, after propagation, every free variable keeps at least
// one value that propagates without contradiction (singleton arc consistency, sound pruning).
// Values ruled out for a free variable are FIXED to the other value (sound: refuted literal).
fn sac(n: usize, h: &[Triple], mut v: Vec<Option<i32>>) -> Result<Vec<Option<i32>>, ()> {
    loop {
        v = propagate(n, h, v)?;
        let mut changed = false;
        for i in 0..n { if v[i].is_none() {
            let ok: Vec<bool> = [0, 1].iter().map(|&b| { let mut w = v.clone(); w[i] = Some(b); propagate(n, h, w).is_ok() }).collect();
            match (ok[0], ok[1]) { (false, false) => return Err(()), (true, false) => { v[i] = Some(0); changed = true; }
                                   (false, true) => { v[i] = Some(1); changed = true; } _ => {} }
        }}
        if !changed { return Ok(v); }
    }
}
// COOK-SEARCH 2026-12-05: worst-case audit of the SAC decoder against Cook's requirement.
// Unplanted random instances (satisfiable AND unsatisfiable). Ground truth = brute force over
// all 2^n Boolean y with cook_r (integer exact-one over EVERY clause). Decoder must output a
// certificate iff one exists, and must REFUTE (sac Err) every unsatisfiable instance.
fn brute(n: usize, h: &[Triple]) -> bool {
    (0..1u32 << n).any(|m| { let y: Vec<i32> = (0..n).map(|i| ((m >> i) & 1) as i32).collect(); cook_r(n, h, &y) })
}
enum Out { Cert(Vec<i32>), Refuted, Stalled }
fn decode(n: usize, h: &[Triple]) -> Out {
    let Ok(mut v) = sac(n, h, vec![None; n]) else { return Out::Refuted };
    while let Some(j) = (0..n).find(|&j| v[j].is_none()) {
        let mut next = None;
        for b in [0, 1] { let mut w = v.clone(); w[j] = Some(b); if let Ok(r) = sac(n, h, w) { next = Some(r); break; } }
        match next { Some(r) => v = r, None => return Out::Stalled }
    }
    Out::Cert(v.iter().map(|x| x.unwrap()).collect())
}
fn arbitrary(n: usize, m: usize, seed: u64) -> Vec<Triple> {
    let mut rng = Rng(seed | 1); let mut set = BTreeSet::new();
    while set.len() < m { let mut t = [rng.below(n), rng.below(n), rng.below(n)];
        if t[0] == t[1] || t[0] == t[2] || t[1] == t[2] { continue; } t.sort_unstable(); set.insert(t); }
    set.into_iter().collect()
}
// exact reference: plain DPLL on integer exact-one only (independent of F2/F3/SAC machinery)
fn exact(n: usize, h: &[Triple], v: &mut Vec<i8>) -> bool {
    loop { let mut ch = false;
        for t in h { let ones = t.iter().filter(|&&i| v[i] == 1).count(); let fr: Vec<usize> = t.iter().copied().filter(|&i| v[i] < 0).collect();
            if ones > 1 || (ones == 0 && fr.is_empty()) { return false; }
            if ones == 1 { for &i in &fr { v[i] = 0; ch = true; } } else if fr.len() == 1 { v[fr[0]] = 1; ch = true; } }
        if !ch { break; } }
    let Some(j) = (0..n).find(|&j| v[j] < 0) else { return true };
    for b in [1i8, 0] { let mut w = v.clone(); w[j] = b; if exact(n, h, &mut w) { *v = w; return true; } }
    false
}
fn main() {
    for n in [60usize, 80] { for num in [6usize, 7, 8] {
        let m = num * n / 10;
        let (mut sat_n, mut ok, mut bad, mut ss, mut us) = (0, 0, 0, 0, 0);
        for s in 0..40u64 {
            let h = arbitrary(n, m, mix(0xC00C_1000 ^ ((n as u64) << 24) ^ ((m as u64) << 8), s));
            let truth = exact(n, &h, &mut vec![-1; n]); sat_n += usize::from(truth);
            match (decode(n, &h), truth) {
                (Out::Cert(y), true) if cook_r(n, &h, &y) => ok += 1,
                (Out::Cert(_), _) => bad += 1,
                (Out::Refuted, false) => ok += 1,
                (Out::Refuted, true) => panic!("SOUNDNESS BUG n={n} {h:?}"),
                (Out::Stalled, true) => { ss += 1; if ss == 1 { println!("  SAT-stall example n={n} m={m}: {h:?}"); } }
                (Out::Stalled, false) => { us += 1; if us == 1 { println!("  UNSAT-stall example n={n} m={m}: {h:?}"); } }
            }
        }
        println!("n={n} m/n={:.1}: sat={sat_n}/40 correct={ok} invalid={bad} stall_sat={ss} stall_unsat={us}", m as f64 / n as f64);
    }}
}
