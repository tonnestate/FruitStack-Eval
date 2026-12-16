// PNP-001 T343 — certified adaptive moment compression (owner directive 2026-12-04; Claude). Extends T342.
// Lean: lean/T343_AdaptiveMomentCompression.lean (Bonferroni minorants/majorants of [E = 0], certified bounds,
// exactness at order m, obstruction for every order < m). No histogram: binomial moments
// B_r = Σ_{|A|=r} #{L gauged : L|_A = 0} are computed level by level, each term by exact rank (RustedDuck
// AffineSpace on the α- and β-systems with the T332 S₃ gauge). Inconsistent A are learned conflicts (T331
// style) and prune all supersets (monotone). A new level is computed only if the current bounds do not decide:
// K odd: Σ_{r≤K} (−1)^r B_r ≥ 1 ⇒ colourable; K even: Σ_{r≤K} (−1)^r B_r < 1 ⇒ not colourable (N₀ integer).
// RustedDuck unmodified (rev 3c6ae53). Usage: t343 <graph> [budget_log2 (default 22)].
#![allow(dead_code)]
struct Gr { n: usize, es: Vec<(usize, usize)> }
fn norm(n: usize, es: Vec<(usize, usize)>) -> Gr { let mut v: Vec<_> = es.into_iter().map(|(a, b)| (a.min(b), a.max(b))).filter(|(a, b)| a != b).collect(); v.sort(); v.dedup(); Gr { n, es: v } }
fn graph(s: &str) -> Gr { let p: Vec<&str> = s.split(':').collect(); let a = |i: usize| -> usize { p[i].parse().unwrap() };
    match p[0] {
        "cycle" => norm(a(1), (0..a(1)).map(|i| (i, (i + 1) % a(1))).collect()),
        "k4" => norm(4, vec![(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]),
        "wheel" => { let k = a(1); norm(k + 1, (0..k).flat_map(|i| [(i, (i + 1) % k), (i, k)]).collect()) }
        "gp" => { let (n, k) = (a(1), a(2)); norm(2 * n, (0..n).flat_map(|i| [(i, (i + 1) % n), (i, n + i), (n + i, n + (i + k) % n)]).collect()) }
        "grotzsch" => { let mut es: Vec<_> = (0..5).map(|i| (i, (i + 1) % 5)).collect(); for i in 0..5 { es.push((i + 5, (i + 1) % 5)); es.push((i + 5, (i + 4) % 5)); es.push((i + 5, 10)); } norm(11, es) }
        "circ" => { let n = a(1); let js: Vec<usize> = p[2].split(',').map(|x| x.parse().unwrap()).collect(); norm(n, (0..n).flat_map(|i| js.iter().map(move |&j| (i, (i + j) % n))).collect()) }
        "planted" => { let (n, d10, mut s): (usize, usize, u64) = (p[1].parse().unwrap(), p[2].parse().unwrap(), p[3].parse().unwrap()); let target = n * d10 / 20; let mut es = vec![];
            let mut set = std::collections::HashSet::new(); while es.len() < target { s = s.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let a = (s >> 33) as usize % n;
                s = s.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let b = (s >> 33) as usize % n; if a % 3 != b % 3 && set.insert((a.min(b), a.max(b))) { es.push((a, b)); } } norm(n, es) }
        _ => panic!("graph") } }
use rustedduck::gf2::mobius::AffineSpace;
use std::collections::HashSet;

/// #{L = (α, β) : gauge, L(a) = 0 ∀ a ∈ A} = 2^{dim α-space + dim β-space}, or 0 if a system is inconsistent
fn count(d: usize, a: &[u128], gu: u128, gv: u128) -> Option<u32> {
    let mut ea: Vec<(u128, bool)> = a.iter().map(|&f| (f, false)).collect(); let mut eb = ea.clone();
    ea.push((gu, true)); ea.push((gv, false)); eb.push((gu, false)); eb.push((gv, true));
    let sa = AffineSpace::from_equations(d, &ea).unwrap()?; let sb = AffineSpace::from_equations(d, &eb).unwrap()?;
    Some((sa.dimension() + sb.dimension()) as u32) }
fn main() {
    let arg = std::env::args().nth(1).expect("graph"); let budget: usize = 1 << std::env::args().nth(2).map_or(22, |x| x.parse().unwrap());
    let g = graph(&arg); let n = g.n;
    let mut adj: Vec<HashSet<usize>> = vec![HashSet::new(); n]; for &(a, b) in &g.es { adj[a].insert(b); adj[b].insert(a); }
    let mut alive = vec![true; n]; loop { match (0..n).find(|&v| alive[v] && adj[v].iter().filter(|u| alive[**u]).count() <= 2) { Some(v) => alive[v] = false, None => break } }
    let core: Vec<usize> = (0..n).filter(|&v| alive[v]).collect(); let d = core.len(); let ix = |v: usize| core.iter().position(|&x| x == v).unwrap();
    let es: Vec<(usize, usize)> = g.es.iter().filter(|&&(a, b)| alive[a] && alive[b]).map(|&(a, b)| (ix(a), ix(b))).collect();
    if d == 0 { println!("{}: 2-core empty ⇒ 3-colourable (peeling)", arg); return; }
    if d > 50 { println!("{}: 2-core d = {} > 50: declined (exact i128 moments)", arg, d); return; }
    let s: Vec<u128> = (0..d).map(|i| 1u128 << i).chain(es.iter().map(|&(a, b)| 1u128 << a | 1u128 << b)).collect(); let m = s.len();
    let (u, v) = es[0]; let (gu, gv) = (1u128 << u, 1u128 << v);
    println!("{}: 2-core d = {}, m = {} constraint projectors, gauge on edge {}–{}; B_0 = 4^(d−2) gauged maps", arg, d, m, u, v);
    // level-by-level frontier of consistent subsets (as index lists); conflicts prune supersets
    let mut level: Vec<Vec<usize>> = vec![vec![]]; let mut tsum: i128 = 1i128 << (2 * (d - 2)); let mut b = vec![tsum]; let (mut conflicts, mut work) = (0usize, 1usize);
    println!("  K = 0: B_0 = {}, Σ = {}", tsum, tsum);
    for k in 1..=m {
        let mut next: Vec<Vec<usize>> = vec![]; let mut bk: i128 = 0;
        for a in &level { let start = a.last().map_or(0, |&x| x + 1); for j in start..m { work += 1; if work > budget { break; }
                let mut na = a.clone(); na.push(j); let forms: Vec<u128> = na.iter().map(|&i| s[i]).collect();
                match count(d, &forms, gu, gv) { None => conflicts += 1, Some(e) => { bk = bk.checked_add(1i128 << e).expect("i128"); next.push(na); } } } }
        if work > budget { println!("  K = {}: work budget 2^{} exhausted ({} consistent subsets at level {}, {} learned conflicts) ⇒ undecided by moments ≤ {}", k, budget.trailing_zeros(), level.len(), k - 1, conflicts, k - 1); break; }
        b.push(bk); tsum = if k % 2 == 1 { tsum - bk } else { tsum + bk };
        let mag = |x: i128| if x == 0 { "0".to_string() } else { format!("{}2^{:.1}", if x < 0 { "−" } else { "" }, (x.unsigned_abs() as f64).log2()) };
        println!("  K = {}: B_{} = {} ({} consistent {}-subsets, learned conflicts so far {}), Bonferroni Σ_{{r≤{}}} = {}", k, k, mag(bk), next.len(), k, conflicts, k, mag(tsum));
        if k % 2 == 1 && tsum >= 1 { println!("  ⇒ lower bound (T343 lower_bound, K odd) ≥ 1: COLOURABLE, certified"); return; }
        if k % 2 == 0 && tsum < 1 { println!("  ⇒ upper bound (T343 upper_bound, K even) < 1 ⇒ N₀ = 0: NOT colourable, certified"); return; }
        if next.is_empty() { println!("  all {}-subsets inconsistent ⇒ B_r = 0 for r ≥ {}; Σ is exact (T343 q_exact): N₀(gauged) = {} ⇒ {}", k, k, tsum, if tsum > 0 { "COLOURABLE" } else { "NOT colourable" }); return; }
        level = next; }
}
