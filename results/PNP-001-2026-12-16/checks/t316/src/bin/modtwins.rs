// modtwins.rs — PNP-001 T363 §13.6 probes (i)+(ii) (Claude, 2026-12-05): Z_q-twins and BNOZ-style conditioned module rules.
//   modtwins <cnf: 0-based "a b c" per line> [modes, default "2,3,23"]
// Base (per prime q): solve A x = 1 mod q (one row per clause); express every variable as an affine form in the free
// variables; report twins (equal forms), anti-twins (x + y ≡ 1 form), constants, and Boolean contradictions
// (a constant outside {0,1}).  Sound: every 0/1 solution solves the mod-q system.
// SAC with oracle O_mode (mode "2", "3" or "23" = both primes in one fixpoint): state = set of fixed literals;
// O_mode(state) = fixpoint of exact-one unit propagation + per prime: (substitute fixed values into the forms ->
// small system over the free variables; inconsistent => conflict; every variable whose form is determined => fixed,
// value outside {0,1} => conflict).  SAC_1: a literal whose probe conflicts is negated globally; repeat to fixpoint.
// Reports whether SAC_1^{O_mode} refutes the instance (both values of some variable refuted / global conflict).
use std::collections::HashMap;
type T = [usize; 3];
struct Base { q: u64, ok: bool, free: Vec<usize>, form: Vec<Vec<u64>> } // form[v] = coeffs over free vars + const (last)
fn inv(a: u64, q: u64) -> u64 { (1..q).find(|&x| a * x % q == 1).unwrap() }
fn base(h: &[T], n: usize, q: u64) -> Base {
    let mut a: Vec<Vec<u64>> = h.iter().map(|t| { let mut r = vec![0u64; n + 1]; for &i in t { r[i] = (r[i] + 1) % q; } r[n] = 1; r }).collect();
    let (m, mut r, mut pc) = (a.len(), 0, vec![usize::MAX; n]);
    for c in 0..n { let Some(p) = (r..m).find(|&i| a[i][c] != 0) else { continue }; a.swap(r, p); let iv = inv(a[r][c], q);
        for x in a[r].iter_mut() { *x = *x * iv % q; } let row = a[r].clone();
        for i in 0..m { if i != r && a[i][c] != 0 { let f = a[i][c]; for j in 0..=n { a[i][j] = (a[i][j] + (q - f) * row[j]) % q; } } }
        pc[c] = r; r += 1; }
    let ok = (r..m).all(|i| a[i][n] == 0);
    let free: Vec<usize> = (0..n).filter(|&c| pc[c] == usize::MAX).collect(); let fi: HashMap<usize, usize> = free.iter().enumerate().map(|(i, &f)| (f, i)).collect();
    let k = free.len();
    let form = (0..n).map(|v| { let mut f = vec![0u64; k + 1];
        if pc[v] == usize::MAX { f[fi[&v]] = 1; } else { let row = &a[pc[v]]; for (j, &fv) in free.iter().enumerate() { f[j] = (q - row[fv]) % q; } f[k] = row[n]; } f }).collect();
    Base { q, ok, free, form }
}
// returns None on conflict, else the closed literal set
fn oracle(h: &[T], occ: &[Vec<usize>], bs: &[&Base], n: usize, fixed0: &[(usize, u8)]) -> Option<Vec<i8>> {
    let mut v = vec![-1i8; n]; let mut q: Vec<usize> = vec![];
    for &(x, b) in fixed0 { if v[x] >= 0 && v[x] != b as i8 { return None; } v[x] = b as i8; q.extend(occ[x].iter().copied()); }
    loop {
        while let Some(ci) = q.pop() { let t = h[ci]; let ones = t.iter().filter(|&&i| v[i] == 1).count(); let fr: Vec<usize> = t.iter().copied().filter(|&i| v[i] < 0).collect();
            if ones > 1 || (ones == 0 && fr.is_empty()) { return None; }
            let val = if ones == 1 { 0 } else if fr.len() == 1 { 1 } else { continue }; for i in fr { v[i] = val; q.extend(occ[i].iter().copied()); } }
        let mut newfix = false;
        for b in bs { let (qq, k) = (b.q, b.free.len());
            // rows: form_x(free) = v[x] - const
            let mut rows: Vec<Vec<u64>> = (0..n).filter(|&x| v[x] >= 0).map(|x| { let mut r = b.form[x].clone(); r[k] = (v[x] as u64 + qq - r[k]) % qq; r }).collect();
            let (m, mut r, mut piv) = (rows.len(), 0, vec![]);
            for c in 0..k { let Some(p) = (r..m).find(|&i| rows[i][c] != 0) else { continue }; rows.swap(r, p); let iv = inv(rows[r][c], qq);
                for x in rows[r].iter_mut() { *x = *x * iv % qq; } let row = rows[r].clone();
                for i in 0..m { if i != r && rows[i][c] != 0 { let f = rows[i][c]; for j in 0..=k { rows[i][j] = (rows[i][j] + (qq - f) * row[j]) % qq; } } }
                piv.push(c); r += 1; }
            if (r..m).any(|i| rows[i][k] != 0) { return None; }
            for x in 0..n { if v[x] >= 0 { continue; } let mut f = b.form[x].clone();
                for (ri, &c) in piv.iter().enumerate() { if f[c] != 0 { let g = f[c]; for j in 0..k { f[j] = (f[j] + (qq - g) * rows[ri][j]) % qq; } f[k] = (f[k] + g * rows[ri][k]) % qq; /* x = (f-g·row)·free + f_k + g·row_k ; sign fix 2026-12-05: run1 Z3 results VOID */ } }
                if f[..k].iter().all(|&z| z == 0) { let val = f[k]; if val > 1 { return None; } v[x] = val as i8; q.extend(occ[x].iter().copied()); newfix = true; } }
            if newfix { break; } }
        if !newfix && q.is_empty() { return Some(v); }
    }
}
fn main() {
    let a: Vec<String> = std::env::args().collect();
    if a[1] == "selftest" { // brute-force soundness check of the oracle on random small instances (no shared assumptions)
        let (mut st, mut checks, mut conflicts, mut fixes) = (0x2545F4914F6CDD1Du64, 0usize, 0usize, 0usize);
        let mut rnd = |k: usize| { st ^= st << 13; st ^= st >> 7; st ^= st << 17; (st as usize) % k };
        for inst in 0..400 { let n = 8 + rnd(7); let m = n / 2 + rnd(n);
            let h: Vec<T> = (0..m).map(|_| loop { let t = [rnd(n), rnd(n), rnd(n)]; if t[0] != t[1] && t[1] != t[2] && t[0] != t[2] { break t; } }).collect();
            let mut occ = vec![vec![]; n]; for (ci, t) in h.iter().enumerate() { for &i in t { occ[i].push(ci); } }
            let sols: Vec<usize> = (0..1usize << n).filter(|&s| h.iter().all(|t| t.iter().filter(|&&i| s >> i & 1 == 1).count() == 1)).collect();
            let (b2, b3) = (base(&h, n, 2), base(&h, n, 3));
            for bs in [vec![&b2], vec![&b3], vec![&b2, &b3]] { if bs.iter().any(|b| !b.ok) { assert!(sols.is_empty(), "inst {inst}: level-0 refutation of SAT instance"); continue; }
                for x in 0..n { for b in 0..2u8 { checks += 1; let ss: Vec<usize> = sols.iter().copied().filter(|&s| (s >> x & 1) as u8 == b).collect();
                    match oracle(&h, &occ, &bs, n, &[(x, b)]) { None => { conflicts += 1; assert!(ss.is_empty(), "inst {inst}: unsound conflict x{x}={b}"); }
                        Some(v) => for y in 0..n { if v[y] >= 0 { fixes += 1; assert!(ss.iter().all(|&s| (s >> y & 1) as i8 == v[y]), "inst {inst}: unsound fix y{y}={} under x{x}={b}", v[y]); } } } } } } }
        println!("SELFTEST PASSED: 400 random instances, {checks} probes, {conflicts} conflicts and {fixes} fixed literals all confirmed by brute force"); return; }
    let h: Vec<T> = std::fs::read_to_string(&a[1]).unwrap().lines().filter(|l| !l.trim().is_empty())
        .map(|l| { let x: Vec<usize> = l.split_whitespace().map(|s| s.parse().unwrap()).collect(); [x[0], x[1], x[2]] }).collect();
    let modes: Vec<String> = a.get(2).map_or("2,3,23".into(), |s| s.clone()).split(',').map(|s| s.to_string()).collect();
    let n = h.iter().flatten().max().unwrap() + 1; let mut occ = vec![vec![]; n]; for (ci, t) in h.iter().enumerate() { for &i in t { occ[i].push(ci); } }
    let used: Vec<usize> = (0..n).filter(|&x| !occ[x].is_empty()).collect();
    let b2 = base(&h, n, 2); let b3 = base(&h, n, 3);
    for b in [&b2, &b3] { let mut cls: HashMap<&Vec<u64>, usize> = HashMap::new(); for &x in &used { *cls.entry(&b.form[x]).or_insert(0) += 1; }
        let merges: usize = cls.values().map(|c| c - 1).sum(); let k = b.free.len();
        let consts: Vec<u64> = used.iter().filter(|&&x| b.form[x][..k].iter().all(|&z| z == 0)).map(|&x| b.form[x][k]).collect();
        let mut anti = 0; let fs: std::collections::HashSet<&Vec<u64>> = used.iter().map(|&x| &b.form[x]).collect();
        for &x in &used { let mut c: Vec<u64> = b.form[x].iter().map(|&z| (b.q - z) % b.q).collect(); c[k] = (c[k] + 1) % b.q; if fs.contains(&c) { anti += 1; } }
        print!("q={} consistent={} rank={} twin_merges={} anti_twin_vars={} constants={} bad_constants={} | ", b.q, b.ok, n - k, merges, anti, consts.len(), consts.iter().filter(|&&c| c > 1).count()); }
    println!();
    if std::env::var("DBG").is_ok() { for &x in &used { for b in 0..2u8 { let r3 = oracle(&h, &occ, &[&b3], n, &[(x, b)]).is_some();
        if !r3 { let r23 = oracle(&h, &occ, &[&b2, &b3], n, &[(x, b)]).is_some(); let r32 = oracle(&h, &occ, &[&b3, &b2], n, &[(x, b)]).is_some();
            let c2 = oracle(&h, &occ, &[&b2], n, &[(x, b)]).map(|v| v.iter().filter(|&&z| z >= 0).count());
            let c0 = oracle(&h, &occ, &[], n, &[(x, b)]).map(|v| v.iter().filter(|&&z| z >= 0).count());
            println!("x={x} b={b}: Z3 conflict; 23 ok={r23} 32 ok={r32}; closure UP {c0:?} UP+Z2 {c2:?}"); return; } } } }
    for md in &modes { let bs: Vec<&Base> = match md.as_str() { "0" => vec![], "2" => vec![&b2], "3" => vec![&b3], "32" => vec![&b3, &b2], _ => vec![&b2, &b3] };
        if bs.iter().any(|b| !b.ok) { println!("mode {md}: REFUTED at level 0 (mod-q system inconsistent)"); continue; }
        let t0 = std::time::Instant::now(); let mut g: Vec<(usize, u8)> = vec![]; let mut rounds = 0; let mut refuted_lits = 0; let mut verdict = "SAC1 fixpoint, not refuted";
        let first = oracle(&h, &occ, &bs, n, &g); let lvl0 = first.as_ref().map_or(0, |v| used.iter().filter(|&&x| v[x] >= 0).count());
        if first.is_none() { verdict = "REFUTED at level 0"; }
        'sac: while first.is_some() { rounds += 1; let mut changed = false;
            let cur = match oracle(&h, &occ, &bs, n, &g) { Some(v) => v, None => { verdict = "REFUTED by SAC1"; break 'sac; } };
            for &x in &used { if cur[x] >= 0 { continue; }
                let mut ok = [true; 2];
                for b in 0..2u8 { let mut gg = g.clone(); gg.push((x, b)); ok[b as usize] = oracle(&h, &occ, &bs, n, &gg).is_some(); }
                match ok { [false, false] => { verdict = "REFUTED by SAC1"; refuted_lits += 2; break 'sac; }
                           [true, false] => { g.push((x, 0)); refuted_lits += 1; changed = true; break; }
                           [false, true] => { g.push((x, 1)); refuted_lits += 1; changed = true; break; }
                           _ => {} } }
            if !changed { break; } }
        println!("mode {md}: {verdict}; level-0 closure {lvl0} vars; SAC rounds {rounds}; refuted literals {refuted_lits}; {:.2}s", t0.elapsed().as_secs_f64()); }
}
