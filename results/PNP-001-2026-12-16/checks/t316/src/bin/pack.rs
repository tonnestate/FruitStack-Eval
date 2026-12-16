// T363 §21.9 counterexample search: maximal vs maximum independent defect packings, 3^nu branching,
// monotonicity / contraction / core law under hyperplane restriction. Vectors over F2 as u32 bitmasks.
fn rank(v: &[u32]) -> usize {
    let mut r: Vec<u32> = v.to_vec(); let mut rk = 0;
    for bit in 0..32 { if let Some(p) = (rk..r.len()).find(|&i| r[i] >> bit & 1 == 1) {
        r.swap(rk, p); let pv = r[rk]; for i in 0..r.len() { if i != rk && r[i] >> bit & 1 == 1 { r[i] ^= pv; } } rk += 1; } }
    rk
}
fn indep(pl: &[(u32, u32)], s: u32) -> bool {
    let v: Vec<u32> = (0..pl.len()).filter(|&j| s >> j & 1 == 1).flat_map(|j| [pl[j].0, pl[j].1]).collect();
    rank(&v) == v.len()
}
fn greedy(pl: &[(u32, u32)]) -> u32 { let mut s = 0; for j in 0..pl.len() { if indep(pl, s | 1 << j) { s |= 1 << j; } } s }
fn nustar(pl: &[(u32, u32)]) -> (u32, Vec<u32>) {
    let m = pl.len(); let mut best = 0; let mut fams = vec![];
    for s in 0..1u32 << m { if indep(pl, s) { let c = s.count_ones(); if c > best { best = c; fams.clear(); } if c == best { fams.push(s); } } }
    (best, fams)
}
fn in_span(pl: &[(u32, u32)], s: u32, x: u32) -> bool {
    let v: Vec<u32> = (0..pl.len()).filter(|&j| s >> j & 1 == 1).flat_map(|j| [pl[j].0, pl[j].1]).collect();
    let mut w = v.clone(); w.push(x); rank(&w) == rank(&v)
}
fn quot(x: u32, lam: u32) -> u32 { let p = lam.trailing_zeros(); if x >> p & 1 == 1 { x ^ lam } else { x } }
fn par(x: u32) -> u32 { x.count_ones() & 1 }
// affine form = (linear mask, constant)
fn count_brute(n: usize, l: &[(u32, u32)], k: &[(u32, u32)]) -> u64 {
    (0..1u32 << n).filter(|&t| (0..l.len()).all(|j| (par(l[j].0 & t) ^ l[j].1) & (par(k[j].0 & t) ^ k[j].1) == 0)).count() as u64
}
// count solutions of an affine system rows (mask, rhs) over F2^n
fn count_lin(n: usize, rows: &[(u32, u32)]) -> u64 {
    let mut r: Vec<(u32, u32)> = rows.to_vec(); let mut rk = 0;
    for bit in 0..n { if let Some(p) = (rk..r.len()).find(|&i| r[i].0 >> bit & 1 == 1) {
        r.swap(rk, p); let pv = r[rk]; for i in 0..r.len() { if i != rk && r[i].0 >> bit & 1 == 1 { r[i].0 ^= pv.0; r[i].1 ^= pv.1; } } rk += 1; } }
    if r[rk..].iter().any(|x| x.1 == 1) { 0 } else { 1u64 << (n - rk) }
}
// 3^nu0 algorithm: branch on (l_j,k_j) in {00,01,10} for j in greedy J0; linearize the rest
fn count_branch(n: usize, l: &[(u32, u32)], k: &[(u32, u32)]) -> (u64, u32) {
    let m = l.len(); let pl: Vec<(u32, u32)> = (0..m).map(|j| (l[j].0, k[j].0)).collect();
    let j0: Vec<usize> = { let s = greedy(&pl); (0..m).filter(|&j| s >> j & 1 == 1).collect() };
    let nu = j0.len() as u32; let mut total = 0u64;
    for code in 0..3u32.pow(nu) {
        let mut c = code; let mut rows = vec![]; let mut val = vec![];
        for &j in &j0 { let a = c % 3; c /= 3; let (lv, kv) = [(0, 0), (0, 1), (1, 0)][a as usize];
            rows.push((l[j].0, lv ^ l[j].1)); rows.push((k[j].0, kv ^ k[j].1)); val.push((l[j].0, lv ^ l[j].1)); val.push((k[j].0, kv ^ k[j].1)); }
        // val: (linear mask, value of the linear part) for basis of W0
        let mut ok = true;
        for j in 0..m { if j0.contains(&j) { continue; }
            let (lm, km) = (l[j].0, k[j].0);
            // degenerate plane (dependent linear parts) is handled as a combination too
            let mut found = None;
            for (a, b) in [(1u32, 0u32), (0, 1), (1, 1)] {
                let x = if a == 1 { lm } else { 0 } ^ if b == 1 { km } else { 0 };
                // express x in W0 basis: brute force over subsets of the 2nu basis vectors
                for sub in 0..1u32 << (2 * nu) { let (mut acc, mut v) = (0u32, 0u32);
                    for i in 0..2 * nu as usize { if sub >> i & 1 == 1 { acc ^= val[i].0; v ^= val[i].1; } }
                    if acc == x { found = Some((a, b, v)); break; } }
                if found.is_some() { break; }
            }
            let Some((a, b, v)) = found else { ok = false; break };
            // a*l + b*k = c with c = v (linear part value) + constants
            let cc = v ^ (a & l[j].1) ^ (b & k[j].1);
            match (a, b) {
                (1, 0) => if cc == 1 { rows.push((k[j].0, k[j].1)); },          // l = 1 -> k = 0
                (0, 1) => if cc == 1 { rows.push((l[j].0, l[j].1)); },
                _ => if cc == 0 { rows.push((l[j].0, l[j].1)); },               // k = l -> l*l = l = 0
            }
        }
        if !ok { return (u64::MAX, nu); }
        total += count_lin(n, &rows);
    }
    (total, nu)
}
fn main() {
    if std::env::args().nth(1).as_deref() == Some("exh") {
        for &(n, m) in &[(4usize, 3usize), (4, 4), (5, 3)] { let (c, v, ex) = exh(n, m); println!("EXH n={n} m={m} checks={c} greedy_increase={v} {ex}"); }
        return;
    }
    let mut rng: u64 = 0x2545F4914F6CDD1D;
    let mut next = move || { rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; rng };
    let (mut a, mut b, mut c, mut d, mut e, mut tight, mut drops, mut core0) = (0, 0, 0, 0, 0, 0, 0, 0);
    let mut ev = String::new();
    let trials = 200_000;
    for _ in 0..trials {
        let n = 4 + (next() % 5) as usize; let m = 2 + (next() % 7) as usize; let mask = (1u32 << n) - 1;
        let l: Vec<(u32, u32)> = (0..m).map(|_| ((next() as u32) & mask, (next() & 1) as u32)).collect();
        let k: Vec<(u32, u32)> = (0..m).map(|_| ((next() as u32) & mask, (next() & 1) as u32)).collect();
        let pl: Vec<(u32, u32)> = (0..m).map(|j| (l[j].0, k[j].0)).collect();
        let nu0 = greedy(&pl).count_ones(); let (ns, fams) = nustar(&pl);
        if !(nu0 <= ns && ns <= 2 * nu0) { a += 1; }
        if ns == 2 * nu0 && nu0 > 0 { tight += 1; }
        if n <= 8 { let (cb, _) = count_branch(n, &l, &k); if cb != count_brute(n, &l, &k) { b += 1; } }
        let lam = loop { let x = (next() as u32) & mask; if x != 0 { break x } };
        let pq: Vec<(u32, u32)> = pl.iter().map(|&(x, y)| (quot(x, lam), quot(y, lam))).collect();
        let (ns2, _) = nustar(&pq);
        if !(ns2 + 1 >= ns && ns2 <= ns) { c += 1; }
        let incore = fams.iter().all(|&s| in_span(&pl, s, lam));
        if (ns2 < ns) != incore { d += 1; }
        if ns2 < ns { drops += 1; }
        let core_trivial = (1..=mask).all(|x| !fams.iter().all(|&s| in_span(&pl, s, x)));
        if core_trivial && ns > 0 { core0 += 1; }
        let g2 = greedy(&pq).count_ones();
        if g2 > nu0 { e += 1; if ev.is_empty() { ev = format!("n={n} planes={:?} lam={lam:#b} nu0={nu0} -> {g2}", pl); } }
    }
    println!("trials={trials} A_violations={a} B_violations={b} C_violations={c} D_violations={d} E_greedy_increase={e}");
    println!("tight(nu*=2nu0)={tight} nu*_drops={drops} core_trivial_with_nu*>0={core0}");
    if !ev.is_empty() { println!("E example: {ev}"); }
}
// exhaustive E-search: all ordered sequences of m 2-dim subspaces of F2^n, all lambda
#[allow(dead_code)]
pub fn exh(n: usize, m: usize) -> (u64, u64, String) {
    let mut planes = vec![];
    for x in 1..1u32 << n { for y in x + 1..1u32 << n { let z = x ^ y; if z > y { planes.push((x, y)); } } }
    let np = planes.len(); let (mut cnt, mut viol) = (0u64, 0u64); let mut ex = String::new();
    let mut idx = vec![0usize; m];
    loop {
        let pl: Vec<(u32, u32)> = idx.iter().map(|&i| planes[i]).collect();
        let g = greedy(&pl).count_ones();
        for lam in 1..1u32 << n { cnt += 1;
            let pq: Vec<(u32, u32)> = pl.iter().map(|&(x, y)| (quot(x, lam), quot(y, lam))).collect();
            if greedy(&pq).count_ones() > g { viol += 1; if ex.is_empty() { ex = format!("{:?} lam={lam:#b}", pl); } } }
        let mut p = 0; loop { if p == m { return (cnt, viol, ex); } idx[p] += 1; if idx[p] < np { break; } idx[p] = 0; p += 1; }
    }
}
