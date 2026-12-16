// PNP-001 T331–T340 — demand-driven dual elimination (owner directive 2026-12-04; Claude).
// L = (α, β): F₂^d → F₂², L(s) ≠ 0 for s ∈ S (domain e_v, edges e_u + e_v on the 2-core). Lean:
// lean/T331_DualElimination.lean (β-elimination, odd-dependency conflict, global conflict) and
// lean/T332_S3GaugePottsThreshold.lean (S₃ gauge: anchor edge uv gets L u = (1,0), L v = (0,1)).
// CEGAR: α from a propagating search over learned forbidden subspaces; β by exact Gaussian consistency
// (RustedDuck AffineSpace); on failure an odd-dependency certificate D (RustedDuck dynamic::left_kernel),
// IC3-style minimised to a circuit (|D| ≤ d+1), becomes the clause ⋁_{s∈D∩S} α(s) = 1 for the whole family
// α ∈ ann(span D). Subsumption = union compression of forbidden subspaces. RustedDuck unmodified (rev 3c6ae53).
// Usage: t331 <graph> [nofamily].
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
use rustedduck::gf2::dynamic::{BitVector, left_kernel};
use std::collections::HashSet;

fn par(x: u128) -> bool { x.count_ones() & 1 == 1 }
/// β-oracle (T331 §1): β = 1 on S ∩ ker α, gauge β(e_u) = 0, β(e_v) = 1. Ok(β) or Err(rows of the system).
fn beta(d: usize, s: &[u128], a: u128, gauge: &[(u128, bool)]) -> Result<u128, Vec<(u128, bool)>> {
    let mut eq: Vec<(u128, bool)> = gauge.to_vec(); eq.extend(s.iter().filter(|&&f| !par(f & a)).map(|&f| (f, true)));
    match AffineSpace::from_equations(d, &eq).unwrap() {
        None => Err(eq),
        Some(sp) => { let mut rows = sp.equations().to_vec(); rows.sort_by_key(|r| 127 - r.0.leading_zeros()); let mut x = 0u128;
            for (r, b) in rows { let p = 127 - r.leading_zeros(); if b ^ par(r & x & !(1 << p)) { x |= 1 << p; } }
            assert!(eq.iter().all(|&(f, b)| par(f & x) == b), "β back-substitution"); Ok(x) } } }
fn consistent(d: usize, eq: &[(u128, bool)]) -> bool { AffineSpace::from_equations(d, eq).unwrap().is_some() }
/// odd-dependency certificate (T331 §2) via RustedDuck left_kernel on augmented rows (f, b) and the target (0, 1),
/// then IC3-style generalisation: drop rows while the system stays inconsistent (minimal ⇒ a circuit, |D| ≤ d+1).
fn certificate(d: usize, eq: &[(u128, bool)]) -> Vec<(u128, bool)> {
    let aug = |f: u128, b: bool| { let mut ix: Vec<usize> = (0..d).filter(|i| f >> i & 1 == 1).collect(); if b { ix.push(d); } BitVector::from_indices(d + 1, &ix).unwrap() };
    let mut rows: Vec<BitVector> = eq.iter().map(|&(f, b)| aug(f, b)).collect(); rows.push(aug(0, true));
    let k = left_kernel(d + 1, &rows).unwrap().into_iter().find(|w| w.get(eq.len()) == Some(true)).expect("inconsistent ⇒ (0,1) ∈ span");
    let mut dd: Vec<(u128, bool)> = (0..eq.len()).filter(|&i| k.get(i) == Some(true)).map(|i| eq[i]).collect();
    let mut i = 0; while i < dd.len() { let mut t = dd.clone(); t.remove(i); if !consistent(d, &t) { dd = t; } else { i += 1; } }
    // certificate check (T331 odd_conflict): Σ f = 0 and Σ b = 1
    assert!(dd.iter().fold(0, |x, &(f, _)| x ^ f) == 0 && dd.iter().filter(|e| e.1).count() % 2 == 1);
    dd }
/// clause: some form evaluates to 1 under α. Propagating search with fixed gauge bits; returns α or None (all
/// learned forbidden subspaces cover the gauge-fixed α-space ⇒ refutation).
struct Search<'a> { cl: &'a [Vec<u128>], nodes: usize, budget: usize }
impl Search<'_> {
    fn prop(&self, mut set: u128, mut val: u128) -> Option<(u128, u128)> { loop { let mut ch = false;
        for c in self.cl { let mut open = None; let mut nopen = 0; let mut sat = false;
            for &f in c { let un = f & !set; if un == 0 { if par(f & val) { sat = true; break; } } else { nopen += 1; open = Some(f); } }
            if sat { continue; } if nopen == 0 { return None; }
            if nopen == 1 { let f = open.unwrap(); let un = f & !set; if un.count_ones() == 1 { set |= un; if !par(f & val) { val |= un; } ch = true; } } }
        if !ch { return Some((set, val)); } } }
    fn go(&mut self, d: usize, set: u128, val: u128) -> Result<Option<u128>, ()> {
        self.nodes += 1; if self.nodes > self.budget { return Err(()); }
        let Some((set, val)) = self.prop(set, val) else { return Ok(None) };
        let full = if d == 128 { u128::MAX } else { (1u128 << d) - 1 }; if set & full == full { return Ok(Some(val)); }
        // branch on the unassigned variable occurring most often in open clauses
        let mut cnt = vec![0usize; d]; for c in self.cl { for &f in c { for i in 0..d { if f >> i & 1 == 1 && set >> i & 1 == 0 { cnt[i] += 1; } } } }
        let x = (0..d).filter(|i| set >> i & 1 == 0).max_by_key(|&i| cnt[i]).unwrap();
        for b in [1u128, 0] { if let Some(r) = self.go(d, set | 1 << x, val | b << x)? { return Ok(Some(r)); } } Ok(None) } }
fn rank(v: &[u128]) -> usize { let mut b: Vec<u128> = vec![]; for &x in v { let r = b.iter().fold(x, |r, &p| r.min(r ^ p)); if r != 0 { b.push(r); } } b.len() }
fn main() {
    let arg = std::env::args().nth(1).expect("graph"); let g = graph(&arg); let n = g.n;
    let mut adj: Vec<HashSet<usize>> = vec![HashSet::new(); n]; for &(a, b) in &g.es { adj[a].insert(b); adj[b].insert(a); }
    // exact 2-core reduction (a vertex of degree ≤ 2 always extends); peel order kept for witness recovery
    let mut alive = vec![true; n]; let mut peel = vec![]; loop { let v = (0..n).find(|&v| alive[v] && adj[v].iter().filter(|u| alive[**u]).count() <= 2);
        match v { Some(v) => { alive[v] = false; peel.push(v); } None => break } }
    let core: Vec<usize> = (0..n).filter(|&v| alive[v]).collect(); let d = core.len(); let ix = |v: usize| core.iter().position(|&x| x == v).unwrap();
    println!("{}: n = {}, |E| = {}, 2-core d = {}", arg, n, g.es.len(), d);
    let mut col = vec![usize::MAX; n];
    if d > 0 {
        if d > 128 { println!("  d > 128: declined"); return; }
        let mut s: Vec<u128> = (0..d).map(|i| 1u128 << i).collect(); let es: Vec<(usize, usize)> = g.es.iter().filter(|&&(a, b)| alive[a] && alive[b]).map(|&(a, b)| (ix(a), ix(b))).collect();
        s.extend(es.iter().map(|&(a, b)| 1u128 << a | 1u128 << b));
        // S₃ gauge (T332 gauge_exists/gauge_unique): anchor edge (u, v): α_u = 1, α_v = 0, β_u = 0, β_v = 1
        let (u, v) = es[0]; let gauge = [(1u128 << u, false), (1u128 << v, true)]; let (gset, gval) = ((1u128 << u) | (1u128 << v), 1u128 << u);
        let mut cl: Vec<Vec<u128>> = vec![]; let (mut it, mut nodes, mut gauss, mut sub, mut maxd) = (0usize, 0usize, 0usize, 0usize, 0usize);
        let mut hist: Vec<usize> = vec![0; d + 2]; let fam = std::env::args().nth(2).as_deref() != Some("nofamily"); let mut famdone = false;
        let res = loop { it += 1;
            let mut se = Search { cl: &cl, nodes: 0, budget: 1 << 26 };
            let r = se.go(d, gset, gval); nodes += se.nodes;
            let a = match r { Err(()) => break Err("search budget".to_string()), Ok(None) => break Ok(None), Ok(Some(a)) => a };
            gauss += 1;
            match beta(d, &s, a, &gauge) {
                Ok(b) => break Ok(Some((a, b))),
                Err(eq) => { let dd = certificate(d, &eq); gauss += dd.len() + 1; maxd = maxd.max(dd.len()); hist[dd.len().min(d + 1)] += 1;
                    let forms: Vec<u128> = dd.iter().filter(|&&e| !gauge.contains(&e)).map(|e| e.0).collect();
                    // global conflict (T331 §3); union compression: drop clauses whose forbidden subspace is contained in this one
                    let rk = rank(&forms); let before = cl.len();
                    let _ = rk; cl.retain(|c| { let mut u = c.clone(); u.extend(&forms); rank(&u) != rank(c) }); // span(N) ⊆ span(c) ⇒ ann(span c) ⊆ ann(span N): c subsumed
                    sub += before - cl.len();
                    if forms.len() == 3 && fam && !famdone { famdone = true; // family compression: all 3-term odd dependencies of S at once (T331 global_conflict)
                        let pos: std::collections::HashMap<u128, usize> = s.iter().enumerate().map(|(i, &f)| (f, i)).collect(); let mut add = 0;
                        for i in 0..s.len() { for j in i + 1..s.len() { if let Some(&k) = pos.get(&(s[i] ^ s[j])) { if k > j { cl.push(vec![s[i], s[j], s[k]]); add += 1; } } } }
                        println!("  family compression at iteration {}: {} three-term odd dependencies added as one family", it, add); }
                    cl.push(forms); } } };
        let nz: Vec<usize> = hist.iter().enumerate().filter(|x| *x.1 > 0).map(|(k, c)| k * 1000 + c).collect();
        println!("  CEGAR: {} iterations, {} learned conflict families (max |D| = {} ≤ d+1 = {}, subsumed {}), search nodes {}, Gaussian systems {}",
            it, cl.len(), maxd, d + 1, sub, nodes, gauss);
        println!("  certificate sizes (|D|:count): {}", nz.iter().map(|x| format!("{}:{}", x / 1000, x % 1000)).collect::<Vec<_>>().join(" "));
        match res {
            Err(e) => { println!("  undecided ({})", e); return; }
            Ok(None) => { println!("  learned forbidden subspaces cover the gauge-fixed α-space ⇒ graph not 3-colourable (every clause carries a checked odd-dependency certificate)"); return; }
            Ok(Some((a, b))) => { for (i, &v) in core.iter().enumerate() { col[v] = match (a >> i & 1, b >> i & 1) { (1, 0) => 0, (0, 1) => 1, (1, 1) => 2, _ => panic!("L = 0") }; } } }
    }
    for &v in peel.iter().rev() { col[v] = (0..3).find(|&c| adj[v].iter().all(|&u| col[u] != c)).expect("peeled vertex has ≤ 2 coloured neighbours"); }
    assert!(g.es.iter().all(|&(a, b)| col[a] != col[b] && col[a] < 3));
    println!("  witness: proper 3-colouring of all {} vertices verified (β by back-substitution, peeled vertices reinserted)", n);
}
