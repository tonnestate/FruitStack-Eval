// PNP-001 T346/T347 — coherent phase compression + adaptive algebraic spectral filtering (owner directives
// 2026-12-04; Claude). Lean: lean/T346_CoherentPhaseCompression.lean. RustedDuck rev 3c6ae53 UNMODIFIED:
// gf2::phase::{QuadraticPhase, gauss_sum, count_phases} (T272 symplectic Gauss sums, phase-span elimination,
// exact 2-adic signed power accumulator), gf2::mobius::AffineSpace (rank kernel, affine windows).
// Variables x = (α, β) ∈ F₂^{2d}; per form s the phase q_s = (s·α + 1)(s·β + 1) = [L(s) = 0].
// (1) rank identity Σ_{α,β} χ(αᵀMβ + diag M·(α+β)) = (−1)^r 2^{2d−r} checked via gauss_sum for M = M(z);
// (2) signed rank families c_r = Σ_z (−1)^{|z|}[rank M(z) = r] and N₀ = 2^{2d−|S|} Σ_r c_r (−1/2)^r (small |S| only);
// (3) N₀ = count_phases(window, {q_s}): phase span of rank h replaces the 2^{|S|} z-sum (affine quotient);
// (4) gauge window (S₃): N₀ = 6·N(gauged window); witness by window splitting N(A) = Σ_c N(A_c), keeping a
//     child with nonzero residue mod 2^{v₂(N(A))+1} (adaptive modulus), verified on G.
// Usage: t346 <graph>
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
use rustedduck::gf2::phase::{QuadraticPhase, gauss_sum, count_phases, GaussSum};

const MAX_SUMS: usize = 1 << 24;
fn val(g: GaussSum) -> i128 { match g { GaussSum::Zero => 0, GaussSum::Power { negative, exponent } => if negative { -(1i128 << exponent) } else { 1i128 << exponent } } }
fn v2(x: u128) -> u32 { if x == 0 { 128 } else { x.trailing_zeros() } }

fn main() {
    let arg = std::env::args().nth(1).expect("graph"); let g = graph(&arg); let d = g.n; assert!(2 * d <= 128, "width");
    // forms S: domain forms e_v and edge forms e_u + e_v
    let forms: Vec<u128> = (0..d).map(|v| 1u128 << v).chain(g.es.iter().map(|&(a, b)| (1u128 << a) | (1u128 << b))).collect();
    let ns = forms.len();
    let qs: Vec<QuadraticPhase> = forms.iter().map(|&s| { let mut q = QuadraticPhase::new(2 * d).unwrap(); q.add_product(s, true, s << d, true).unwrap(); q }).collect();
    println!("{}: d = n = {}, |E| = {}, |S| = {}, width 2d = {}", arg, d, g.es.len(), ns, 2 * d);
    let full = AffineSpace::full(2 * d).unwrap();
    // ---- (1) rank identity on M(z) for z in a deterministic set ----
    let zs: Vec<u64> = if ns <= 16 { (0..1u64 << ns).collect() } else { let mut x = 0x9E3779B97F4A7C15u64; (0..4096).map(|_| { x ^= x << 13; x ^= x >> 7; x ^= x << 17; x & ((1u64 << ns) - 1) }).collect() };
    let mut fam = vec![0i64; d + 1]; let mut checked = 0;
    for &z in &zs {
        let mut ph = QuadraticPhase::new(2 * d).unwrap(); let mut rows = vec![0u128; d];
        for (k, &s) in forms.iter().enumerate() { if z >> k & 1 == 1 {
            ph.add_product(s, false, s << d, false).unwrap(); ph.add_linear(s | (s << d), false).unwrap(); // (s·α)(s·β) + s·α + s·β
            for i in 0..d { if s >> i & 1 == 1 { rows[i] ^= s; } } } }                                       // M(z) += s sᵀ
        let r = AffineSpace::from_equations(d, &rows.iter().map(|&w| (w, false)).collect::<Vec<_>>()).unwrap().unwrap().rank();
        let gs = val(gauss_sum(&ph, &full).unwrap());
        let want = if r % 2 == 1 { -(1i128 << (2 * d - r)) } else { 1i128 << (2 * d - r) };
        assert_eq!(gs, want, "rank identity fails at z = {:b}", z); checked += 1;
        if ns <= 16 { fam[r] += if z.count_ones() % 2 == 1 { -1 } else { 1 }; } }
    println!("  (1) rank identity Σ χ(αᵀMβ + diag M·(α+β)) = (−1)^r 2^(2d−r): verified by RustedDuck gauss_sum on {} matrices M(z){}", checked, if ns <= 16 { " (all z)" } else { " (4096 deterministic z)" });
    // ---- (2) signed rank families (only when the z-sum is small) ----
    if ns <= 16 {
        // N₀ = 2^{2d−|S|} Σ_r c_r (−1)^r 2^{−r} — evaluated exactly as Σ_r c_r (−1)^r 2^{2d−r} / 2^{|S|}
        let tot: i128 = (0..=d).map(|r| fam[r] as i128 * if r % 2 == 1 { -(1i128 << (2 * d - r)) } else { 1i128 << (2 * d - r) }).sum();
        assert_eq!(tot.rem_euclid(1i128 << ns), 0, "2-adic cancellation");
        println!("  (2) signed rank families c_r (r = 0..{}): {:?}  ⇒ N₀ = {} (exact division by 2^|S| after 2-adic cancellation)", d, fam, tot >> ns);
    } else { println!("  (2) rank-family table skipped: 2^|S| = 2^{} z would be enumerated", ns); }
    // ---- (3) whole family through count_phases (phase-span quotient) ----
    let n0 = match count_phases(&full, &qs, MAX_SUMS) { Ok(pc) => { println!("  (3) count_phases: phase rank h = {} of |S| = {} (quotient 2^{} → 2^{} Gauss sums) ⇒ N₀ = {} (#3-colourings)", pc.phase_rank, ns, ns, pc.phase_rank, pc.value); pc.value }
        Err(e) => { println!("  (3) count_phases declined: {:?} (phase rank h > log₂ {} — the quotient does not shrink the family)", e, MAX_SUMS); return } };
    // brute-force cross-check for tiny d
    if d <= 8 { let mut c = 0u128; for col in 0..3usize.pow(d as u32) { let cv: Vec<usize> = (0..d).map(|i| col / 3usize.pow(i as u32) % 3).collect(); if g.es.iter().all(|&(a, b)| cv[a] != cv[b]) { c += 1; } } assert_eq!(c, n0); println!("      brute-force colouring count agrees ({})", c); }
    if n0 == 0 { println!("  ⇒ NOT 3-colourable (N₀ = 0 exactly)"); return; }
    // ---- (4) gauge window + adaptive modular witness reconstruction ----
    let (u, v) = g.es[0];
    let mut eqs: Vec<(u128, bool)> = vec![(1u128 << u, true), (1u128 << (d + u), false), (1u128 << v, false), (1u128 << (d + v), true)]; // L e_u = (1,0), L e_v = (0,1)
    let w0 = AffineSpace::from_equations(2 * d, &eqs).unwrap().unwrap();
    let ng = count_phases(&w0, &qs, MAX_SUMS).unwrap().value; assert_eq!(6 * ng, n0, "S₃ gauge window");
    println!("  (4) gauge window (dim {}): N = {} = N₀/6; witness by window splitting with adaptive modulus 2^(v₂(N(A))+1):", w0.dimension(), ng);
    let mut cur = ng; let mut trail = vec![]; let mut calls = 1;
    for x in 0..d { if x == u || x == v { continue; }
        let p = v2(cur) + 1; let q = if p >= 128 { u128::MAX } else { 1u128 << p };
        let mut chosen = None;
        for (a, b) in [(true, false), (false, true), (true, true)] { // L e_x ∈ F₂² \ {0}
            let mut e2 = eqs.clone(); e2.push((1u128 << x, a)); e2.push((1u128 << (d + x), b));
            let Some(w) = AffineSpace::from_equations(2 * d, &e2).unwrap() else { continue };
            let nc = count_phases(&w, &qs, MAX_SUMS).unwrap().value; calls += 1;
            if nc % q != 0 { chosen = Some((e2, nc)); break; } }   // residue ≠ 0 exists by T346.residue_preserved
        let (e2, nc) = chosen.expect("nonzero residue child"); trail.push(v2(cur)); eqs = e2; cur = nc; }
    assert_eq!(cur, 1, "leaf window is one colouring");
    let lab = |x: usize| { let a = eqs.iter().any(|&(f, r)| f == 1u128 << x && r); let b = eqs.iter().any(|&(f, r)| f == 1u128 << (d + x) && r); (a as u8) | (b as u8) << 1 };
    let col: Vec<u8> = (0..d).map(lab).collect(); assert!(col.iter().all(|&c| c != 0) && g.es.iter().all(|&(a, b)| col[a] != col[b]));
    println!("      v₂ trail of N(A): {:?}; {} count_phases calls; leaf N = 1; witness verified on G (proper 3-colouring)", trail, calls);
}
