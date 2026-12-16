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
use std::collections::{HashSet, VecDeque};
use rustedduck::gf2::dynamic::{BitVector, DynamicBasis};

/// PNP-001 T356: Fourier / cycle-space form of the qutrit projector product and the DQI decoding radius.
/// Analysis instrument, not a solver. Lean: T356_FourierTensionTunnel.
fn count(nb: &[Vec<usize>], order: &[usize], c: &mut Vec<u8>, i: usize) -> u128 { if i == order.len() { return 1 } let v = order[i]; let mut t = 0;
    for k in 0..3u8 { if nb[v].iter().all(|&x| c[x] != k) { c[v] = k; t += count(nb, order, c, i + 1); } } c[v] = 3; t }
fn main() {
    let arg = std::env::args().nth(1).unwrap();
    let g = if let Some(r) = arg.strip_prefix("rand:") { let p: Vec<u64> = r.split(':').map(|x| x.parse().unwrap()).collect(); let (n, mut sd) = (p[0] as usize, p[2]); let mut es = vec![]; let mut set = HashSet::new();
        while es.len() < n * p[1] as usize / 20 { sd = sd.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let a = (sd >> 33) as usize % n; sd = sd.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let b = (sd >> 33) as usize % n;
            if a != b && set.insert((a.min(b), a.max(b))) { es.push((a, b)); } } norm(n, es) } else { graph(&arg) };
    let n0 = g.n; let mut nb: Vec<Vec<usize>> = vec![vec![]; n0]; for &(a, b) in &g.es { nb[a].push(b); nb[b].push(a); }
    let mut live = vec![true; n0]; let mut peeled = 0; loop { let Some(v) = (0..n0).find(|&v| live[v] && nb[v].iter().filter(|&&x| live[x]).count() <= 2) else { break }; live[v] = false; peeled += 1; }
    for v in 0..n0 { if live[v] { nb[v].retain(|&x| live[x]); } else { nb[v].clear(); } }
    let al: Vec<usize> = (0..n0).filter(|&v| live[v]).collect(); let n = al.len(); let es: Vec<(usize, usize)> = g.es.iter().copied().filter(|&(a, b)| live[a] && live[b]).collect(); let m = es.len();
    println!("{arg}: n = {n0}, |E| = {}; {peeled} peeled (exact), kernel n = {n}, m = {m}", g.es.len()); if n == 0 { println!("  kernel empty: colourable by peeling alone; nothing to decode"); return }
    // spanning forest, girth, cyclomatic number (cross-checked with the F2 rank of the incidence matrix in RustedDuck)
    let (mut par, mut dep, mut comp) = (vec![usize::MAX; n0], vec![0usize; n0], 0usize); let mut seen = vec![false; n0]; let mut order = vec![];
    for &s in &al { if seen[s] { continue } comp += 1; seen[s] = true; let mut q = VecDeque::from([s]); while let Some(x) = q.pop_front() { order.push(x); for &y in &nb[x] { if !seen[y] { seen[y] = true; par[y] = x; dep[y] = dep[x] + 1; q.push_back(y); } } } }
    let mut girth = usize::MAX; for &s in &al { let mut d = vec![usize::MAX; n0]; let mut p = vec![usize::MAX; n0]; d[s] = 0; let mut q = VecDeque::from([s]);
        while let Some(x) = q.pop_front() { for &y in &nb[x] { if d[y] == usize::MAX { d[y] = d[x] + 1; p[y] = x; q.push_back(y); } else if p[x] != y { girth = girth.min(d[x] + d[y] + 1); } } } }
    let beta = m + comp - n; let mut inc = DynamicBasis::new(n0); for &(a, b) in &es { inc.insert(BitVector::from_indices(n0, &[a, b]).unwrap()).unwrap(); }
    assert_eq!(inc.rank(), n - comp, "incidence rank"); println!("  cycle code C⊥ = ker Bᵀ over F₃ (checks = vertices, symbols = edges): length m = {m}, dimension β₁ = {beta}, minimum distance = girth = {girth}; incidence rank {} (RustedDuck)", inc.rank());
    // DQI (Jordan et al., arXiv:2408.08292v5, Thm 4.1): r/p = 2/3, decoding radius ℓ with 2ℓ+1 < d⊥
    let l = (girth - 2) / 2; let x = l as f64 / m as f64; let s = ((x / 3.0).sqrt() + (2.0 * (1.0 - x) / 3.0).sqrt()).powi(2); let need = (m + 2) / 3;
    println!("  DQI: decoding radius ℓ = {l} (2ℓ+1 < girth); semicircle value ⟨s⟩/m = {:.4} (asymptotic law; random assignment 0.6667) ⇒ about {:.1} of {m} edges stay violated; ⟨s⟩/m = 1 needs ℓ ≥ m/3 = {need}, i.e. distance > {}, available {girth}",
        s, m as f64 * (1.0 - s), 2 * need);
    println!("  sign families (stabilizer branches of Π Pₑ): {:.1} colour bits → {} family bits (one sign per forest edge) with {beta} nowhere-zero cycle checks; each family is an affine F₃ space decoded by one elimination", n as f64 * 3f64.log2(), n - comp);
    // cycle-space interference: N = 3^{n-m} Σ_{f ∈ Z₁(G;F₃)} (−1)^{|f|} 2^{m−|f|}
    if beta > 13 || m > 60 || n > 26 { println!("  cycle-space interference sum not evaluated (β₁ = {beta} > 13 or instance too large): 3^β₁ terms"); return }
    let idx = |a: usize, b: usize| es.iter().position(|&(x, y)| (x, y) == (a.min(b), a.max(b))).unwrap();
    let mut basis: Vec<Vec<u8>> = vec![]; for (i, &(a, b)) in es.iter().enumerate() { if par[a] == b || par[b] == a { continue } let mut f = vec![0u8; m]; f[i] = 1; // a → b on the co-tree edge, back along the tree
        let (mut u, mut v) = (b, a); while u != v { if dep[u] >= dep[v] { let p = par[u]; let e = idx(u, p); f[e] = (f[e] + if u < p { 1 } else { 2 }) % 3; u = p; } else { let p = par[v]; let e = idx(v, p); f[e] = (f[e] + if p < v { 1 } else { 2 }) % 3; v = p; } } basis.push(f); }
    assert_eq!(basis.len(), beta); for f in &basis { let mut bd = vec![0i32; n0]; for (i, &(a, b)) in es.iter().enumerate() { let k = f[i] as i32; bd[a] += k; bd[b] -= k; } assert!(bd.iter().all(|x| x.rem_euclid(3) == 0), "cycle boundary"); }
    let (mut pos, mut neg, mut terms) = (0i128, 0i128, 0u64); let mut cur = vec![0u8; m]; let mut dig = vec![0u8; beta];
    loop { terms += 1; let w = cur.iter().filter(|&&x| x != 0).count(); if w % 2 == 0 { pos += 1i128 << (m - w); } else { neg += 1i128 << (m - w); }
        let mut i = 0; loop { if i == beta { break } for e in 0..m { cur[e] = (cur[e] + basis[i][e]) % 3; } dig[i] += 1; if dig[i] < 3 { break } dig[i] = 0; i += 1; } if i == beta { break } }
    let sum = pos - neg; let p3 = |k: usize| 3i128.pow(k as u32); assert!(sum >= 0 && (sum * p3(n)) % p3(m) == 0, "divisibility"); let nf = sum * p3(n) / p3(m);
    let mut c = vec![3u8; n0]; let direct = count(&nb, &order, &mut c, 0) as i128;
    println!("  cycle-space interference: {terms} flows; positive mass 2^{:.1}, negative mass 2^{:.1}, difference {sum} ⇒ N = 3^(n−m)·Σ = {nf}; direct count of proper colourings {direct}; identity {}",
        (pos as f64).log2(), (neg as f64).log2(), if nf == direct { "holds" } else { "FAILS" });
    println!("  cancellation: {:.1} of {:.1} leading bits cancel before the decision bit N > 0 appears", if sum > 0 { (pos as f64).log2() - (sum as f64).log2() } else { (pos as f64).log2() }, (pos as f64).log2());
}
