// LHULL 2026-12-05 (director): blind algebraic structure recovery via LOCAL AFFINE HULLS.
// For clause regions R (BFS-grown, <= K clauses), enumerate ALL Boolean models of R exactly (cap),
// compute over F_m every form c·y ≡ b valid on all models (nullspace of [X | -1]); every such form is
// valid for every global Cook certificate (models of the instance restrict to models of R) => sound.
// Then Gauss over F_m on all forms: an inconsistent row 0 ≡ c≠0 is a refutation certificate
// (recovered conservation invariant). No knowledge of blocks/gadgets/groups; primes m tested blindly.
use std::collections::{BTreeSet, HashMap};
use std::io::Read;
type T = [usize; 3];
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
fn inv(a: u32, m: u32) -> u32 { (1..m).find(|&k| a * k % m == 1).unwrap() }
// nullspace over F_m of A (rows) with `cols` columns
fn nullspace(mut a: Vec<Vec<u32>>, cols: usize, m: u32) -> Vec<Vec<u32>> {
    let mut piv = Vec::new(); let mut r = 0;
    for c in 0..cols { let Some(p) = (r..a.len()).find(|&i| a[i][c] != 0) else { continue }; a.swap(r, p);
        let iv = inv(a[r][c], m); for x in a[r].iter_mut() { *x = *x * iv % m; }
        for i in 0..a.len() { if i != r && a[i][c] != 0 { let f = a[i][c]; let row = a[r].clone(); for (x, y) in a[i].iter_mut().zip(row) { *x = (*x + m * m - f * y) % m; } } }
        piv.push(c); r += 1; if r == a.len() { break; } }
    let free: Vec<usize> = (0..cols).filter(|c| !piv.contains(c)).collect();
    free.iter().map(|&f| { let mut v = vec![0u32; cols]; v[f] = 1; for (ri, &pc) in piv.iter().enumerate() { v[pc] = (m - a[ri][f] % m) % m; } v }).collect()
}
struct Basis { m: u32, n: usize, rows: Vec<(usize, Vec<u32>)> } // pivot col, row (n+1 entries), reduced
impl Basis {
    fn insert(&mut self, mut v: Vec<u32>) -> Option<u32> { // returns Some(rhs) if v reduces to 0 = rhs != 0
        let m = self.m;
        for (pc, row) in &self.rows { let f = v[*pc]; if f != 0 { for k in 0..=self.n { v[k] = (v[k] + m * m - f * row[k]) % m; } } }
        match (0..self.n).find(|&k| v[k] != 0) {
            None => if v[self.n] != 0 { Some(v[self.n]) } else { None },
            Some(pc) => { let iv = inv(v[pc], m); for x in v.iter_mut() { *x = *x * iv % m; }
                for (_, row) in self.rows.iter_mut() { let f = row[pc]; if f != 0 { for k in 0..=self.n { row[k] = (row[k] + m * m - f * v[k]) % m; } } }
                self.rows.push((pc, v)); None }
        }
    }
}

// ---- RING VERSION: local hull over Z_M (M composite, e.g. 2520), blind modulus discovery ----
include!("../chain_inc.rs");
fn chain_selftest() {
    for q in [8i64, 9, 5, 7, 16] { let p = (2..=q).find(|d| q % d == 0).unwrap(); let c = Ch { p, q };
        // kernel of {x : x in one-hot models of one clause} must contain y0+y1+y2 = 1
        let x = vec![vec![1i64, 0, 0, -1], vec![0, 1, 0, -1], vec![0, 0, 1, -1]];
        let k = kernel_chain(&x, 4, c); for f in &k { for r in &x { assert_eq!(r.iter().zip(f).map(|(a, b)| a * b).sum::<i64>().rem_euclid(q), 0); } }
        let mut b = ChainBasis { c, n: 3, rows: Default::default(), nf: 0 }; for f in &k { assert!(b.insert(f.clone()).is_none()); }
        assert!(b.insert(vec![1, 1, 1, 1]).is_none(), "q={q}: clause form not in span");
        assert!(b.insert(vec![1, 1, 1, 2]).is_some(), "q={q}: missed contradiction");
    }
    // Z4-type: 2*y0 = 2 and 2*y0 = 0 over Z_8 -> 0 = 2 (order 4)
    let c = Ch { p: 2, q: 8 }; let mut b = ChainBasis { c, n: 1, rows: Default::default(), nf: 0 };
    assert!(b.insert(vec![2, 2]).is_none()); assert_eq!(b.insert(vec![2, 0]).map(|x| x.0), Some(6));
    // annihilator closure: 4*y0 = 4 implies 0 = 0 only; 2*y0=2 then 4*y0 = 0 must contradict (4 = 0)
    let mut b2 = ChainBasis { c, n: 1, rows: Default::default(), nf: 0 }; assert!(b2.insert(vec![2, 2]).is_none()); assert!(b2.insert(vec![4, 0]).is_some());
    println!("chain self-test passed");
}
fn main() {
    if std::env::args().nth(1).as_deref() == Some("--selftest") { chain_selftest(); return; }
    let a: Vec<String> = std::env::args().collect();
    let k: usize = a.get(2).map_or(130, |x| x.parse().unwrap()); let stride: usize = a.get(3).map_or(7, |x| x.parse().unwrap());
    let mut s = String::new(); std::fs::File::open(&a[1]).unwrap().read_to_string(&mut s).unwrap();
    let h: Vec<T> = s.lines().filter(|l| !l.trim().is_empty()).map(|l| { let v: Vec<usize> = l.split_whitespace().map(|x| x.parse().unwrap()).collect(); [v[0], v[1], v[2]] }).collect();
    let n = h.iter().flatten().max().unwrap() + 1;
    let mut occ = vec![vec![]; n]; for (ci, t) in h.iter().enumerate() { for &i in t { occ[i].push(ci); } }
    // FIX="v=b,v=b": restrict to the branch x_v = b (probing). Sound for refuting that branch only.
    let fix: Vec<(usize, u8)> = std::env::var("FIX").map(|f| f.split(',').map(|t| { let (v, b) = t.split_once('=').unwrap(); (v.parse().unwrap(), b.parse().unwrap()) }).collect()).unwrap_or_default();
    // FIXPROP=1: close the fixed literals under global exact-one unit propagation (sound on the branch),
    // so every region's model set is filtered — not only regions containing the probed variable.
    let fix = if std::env::var("FIXPROP").is_ok() && !fix.is_empty() {
        let mut v = vec![-1i8; n]; let mut q: Vec<usize> = vec![];
        for &(fv, fb) in &fix { v[fv] = fb as i8; q.extend(occ[fv].iter().copied()); }
        while let Some(ci) = q.pop() { let t = h[ci];
            let ones = t.iter().filter(|&&i| v[i] == 1).count(); let fr: Vec<usize> = t.iter().copied().filter(|&i| v[i] < 0).collect();
            if ones > 1 || (ones == 0 && fr.is_empty()) { println!("{}: REFUTED (unit propagation of fixed literals)", a[1]); return; }
            let val = if ones == 1 { 0 } else if fr.len() == 1 { 1 } else { continue };
            for i in fr { v[i] = val; q.extend(occ[i].iter().copied()); } }
        let f: Vec<(usize, u8)> = (0..n).filter(|&i| v[i] >= 0).map(|i| (i, v[i] as u8)).collect();
        eprintln!("FIXPROP: {} literals after propagation", f.len());
        if let Ok(p) = std::env::var("FIXDUMP") { std::fs::write(p, f.iter().map(|(v, b)| format!("{v}={b}")).collect::<Vec<_>>().join(",")).unwrap(); if std::env::var("DUMPONLY").is_ok() { return; } }
        f
    } else { fix };
    let primes = [2u32, 3, 5, 7];
    let mut ring: Option<Vec<ChainBasis>> = a.get(4).map(|x| x.split(',').map(|t| { let q: i64 = t.parse().unwrap(); let p = (2..=q).find(|d| q % d == 0).unwrap(); assert!({ let mut z = q; while z % p == 0 { z /= p; } z == 1 }, "moduli must be prime powers"); ChainBasis { c: Ch { p, q }, n, rows: Default::default(), nf: 0 } }).collect());
    let mut bases: Vec<Basis> = primes.iter().map(|&m| Basis { m, n, rows: vec![] }).collect();
    let (mut regions, mut skipped, mut forms) = (0, 0, 0usize);
    let mut reg: Vec<Vec<(Vec<(usize, i64)>, i64)>> = ring.as_ref().map_or(vec![], |r| vec![vec![]; r.len()]); let mut regcl: Vec<Vec<usize>> = vec![vec![]]; let mut freg: Vec<Vec<usize>> = reg.iter().map(|_| vec![]).collect();
    // fixed literals are hypothesis rows (provenance region 0 = empty = "H"); they MUST be recorded so certificate indices stay aligned
    if let Some(rbs) = ring.as_mut() { for (bi, rb) in rbs.iter_mut().enumerate() { for &(fv, fb) in &fix { let mut g = vec![0i64; n + 1]; g[fv] = 1; g[n] = fb as i64; reg[bi].push((vec![(fv, 1)], fb as i64)); freg[bi].push(0); if let Some((t, _)) = rb.insert(g) { println!("{}: REFUTED (fixed literals inconsistent) 0 ≡ {t}", a[1]); return; } } } }
    // Memory: forms are kept SPARSE (support + constant) for certificates; duplicate regions skipped; under FIXPROP
    // clauses satisfied by the propagated literals are dropped (they add no constraint beyond the fixed literals).
    let fixmap: HashMap<usize, u8> = fix.iter().copied().collect();
    let live: Vec<bool> = h.iter().map(|t| !t.iter().any(|v| fixmap.get(v) == Some(&1))).collect();
    let mut seen_regions: std::collections::HashSet<Vec<usize>> = std::collections::HashSet::new();
    for start in (0..h.len()).step_by(stride) { if !live[start] { continue; }
        // BFS region of <= k clauses
        let mut seen = BTreeSet::new(); let mut q = std::collections::VecDeque::from([start]); seen.insert(start);
        while let Some(c) = q.pop_front() { if seen.len() >= k { break; }
            for &x in &h[c] { for &d in &occ[x] { if live[d] && seen.len() < k && seen.insert(d) { q.push_back(d); } } } }
        if !seen_regions.insert(seen.iter().copied().collect()) { continue; }
        let cl: Vec<T> = seen.iter().map(|&c| h[c]).collect();
        let vars: Vec<usize> = cl.iter().flatten().copied().collect::<BTreeSet<_>>().into_iter().collect();
        let Some(mut ms) = models(&cl, &vars, 4000) else { skipped += 1; continue };
        for (i, v) in vars.iter().enumerate() { if let Some(&fb) = fixmap.get(v) { ms.retain(|x| x[i] == fb); } }
        regions += 1;
        if ms.is_empty() { println!("REFUTED: region at clause {start} has no models"); return; }
        if let Some(rbs) = ring.as_mut() {
            let x: Vec<Vec<i64>> = ms.iter().map(|x| { let mut r: Vec<i64> = x.iter().map(|&t| t as i64).collect(); r.push(-1); r }).collect();
            regcl.push(seen.iter().copied().collect());
            for (bi, rb) in rbs.iter_mut().enumerate() { let c = rb.c;
                for f in kernel_chain(&x, vars.len() + 1, c) {
                    let mut g = vec![0i64; n + 1]; for (i, &v) in vars.iter().enumerate() { g[v] = f[i]; } g[n] = f[vars.len()];
                    forms += 1;
                    reg[bi].push(((0..n).filter(|&i| g[i] != 0).map(|i| (i, g[i])).collect(), g[n])); freg[bi].push(regcl.len() - 1);
                    if let Some((t, lam)) = rb.insert(g) { println!("{}: REFUTED over Z_{}: 0 ≡ {t} (order {}) regions={regions} skipped={skipped} forms={forms} cert_forms={}", a[1], c.q, c.q / c.pw(c.val(t)), lam.len());
                        if let Ok(path) = std::env::var("CERT") { use std::io::Write; let mut o = std::fs::File::create(&path).unwrap();
                            writeln!(o, "q {} n {} t {}", c.q, n, t).unwrap();
                            let mut ks: Vec<_> = lam.keys().copied().collect(); ks.sort();
                            for k in ks { let (gs, gc) = &reg[bi][k as usize]; let sup: Vec<String> = gs.iter().map(|(i, c)| format!("{}:{}", i, c)).collect();
                                let cls: Vec<String> = regcl[freg[bi][k as usize]].iter().map(|&ci| format!("{},{},{}", h[ci][0], h[ci][1], h[ci][2])).collect();
                                writeln!(o, "F {} | {} | {} | {}", lam[&k], gc, sup.join(" "), if cls.is_empty() { "H".to_string() } else { cls.join(" ") }).unwrap(); } }
                        return; }
                } }
            continue;
        }
        for b in bases.iter_mut() {
            let m = b.m;
            let mat: Vec<Vec<u32>> = ms.iter().map(|x| { let mut r: Vec<u32> = x.iter().map(|&t| t as u32).collect(); r.push(m - 1); r }).collect();
            for f in nullspace(mat, vars.len() + 1, m) {
                let mut g = vec![0u32; n + 1]; for (i, &v) in vars.iter().enumerate() { g[v] = f[i]; } g[n] = f[vars.len()];
                forms += 1;
                if let Some(c) = b.insert(g) { println!("{}: REFUTED over F_{m}: recovered invariant gives 0 ≡ {c} (regions={regions}, skipped={skipped}, forms={forms})", a[1]); return; }
            }
        }
    }
    if let Some(rbs) = &ring { println!("{}: no contradiction; regions={regions} skipped={skipped} forms={forms}; ranks: {}", a[1], rbs.iter().map(|b| format!("Z{}:{}", b.c.q, b.rows.len())).collect::<Vec<_>>().join(" ")); return; }
    println!("{}: no contradiction; regions={regions} skipped={skipped} forms={forms}; ranks: {}", a[1],
        bases.iter().map(|b| format!("F{}:{}", b.m, b.rows.len())).collect::<Vec<_>>().join(" "));
}
