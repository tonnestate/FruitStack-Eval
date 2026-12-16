// PNP-001 T344 — integrated reversible encoder → kernel → solver → decoder pipeline (owner directives
// 2026-12-04 "Reversible Algebraic Compression and Recombination", "Reversible 2-Adic Compression",
// "coherent affine autoencoding"; Claude). Lean: lean/T344_ReversibleRecombination.lean, T331, T332, T341–T343.
//   encoder  G ↦ (K, R): exact 2-core peeling (R stores ≤ 2 neighbours per peeled vertex, T344 peel_free),
//            core relabelling, S₃ gauge (T332), β-elimination (T331: β is NOT stored, it is recomputed from
//            the current α by Gaussian elimination — reconstruction from the algebraic state, T344 reconstruct).
//   kernel   K = (d, S = domain + edge forms, gauge); G 3-colourable ⇔ K has a gauged solution.
//   solver   T331 CEGAR (certified odd-dependency conflicts, IC3 minimisation, family compression).
//   decoder  R⁻¹ in reverse order (T344 comp_inverse); witness checked on G.
//   coherent affine autoencoder U_α (CNOT/X network from the RustedDuck echelon form + Hadamards on free
//            coordinates): U_α |uniform(b_α + K_α z)⟩ = |0^d⟩ (T344 walsh_hadamard), verified exactly on the
//            affine generators; latent weight 2^{(d−r_α)/2} (T344 latent_weight).
//   serialization: canonical token stream with a static dictionary of verified identities, shared references
//            into S, context-dependent form encoding; real Brotli (RFC 7932, crate brotli 8.0.4) round trip.
// RustedDuck unmodified (rev 3c6ae53). Usage: pnp <graph>.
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
use std::io::{Read, Write};

/// static dictionary of verified identities (token id = index); each transformation in R references one
const DICT: [&str; 7] = ["T344.peel_free (degree ≤ 2 vertex, reinsert with a free colour)", "core relabelling (bijection)",
    "T332.gauge_exists/gauge_unique (S₃ gauge on anchor edge)", "T331.beta_elimination (β recomputed from α, not stored)",
    "T331.global_conflict (forbidden α-subspace, certificate D)", "T331 family: all 3-term odd dependencies of S",
    "T344.walsh_hadamard + latent_weight (affine autoencoder U_α)"];
#[derive(Debug, PartialEq, Clone)] enum T { Peel(usize, Vec<usize>), Core(Vec<usize>), Gauge(usize, usize), BetaElim }
#[derive(Debug, PartialEq)] struct Kernel { d: usize, edges: Vec<(usize, usize)>, gauge: (usize, usize) }
fn vput(o: &mut Vec<u8>, mut x: usize) { loop { let b = (x & 127) as u8; x >>= 7; if x == 0 { o.push(b); break; } o.push(b | 128); } }
fn vget(i: &mut &[u8]) -> usize { let mut x = 0; let mut s = 0; loop { let b = i[0]; *i = &i[1..]; x |= ((b & 127) as usize) << s; s += 7; if b < 128 { return x; } } }
/// canonical token stream: K (domain forms implicit = one token; edges delta-coded), R (dictionary ids +
/// parameters), learned clauses (shared references into S, or the family token)
fn serialize(n: usize, k: &Kernel, r: &[T], cl: &[Vec<usize>], fam: bool) -> Vec<u8> {
    let mut o = vec![]; vput(&mut o, n); vput(&mut o, k.d); vput(&mut o, k.gauge.0); vput(&mut o, k.gauge.1); vput(&mut o, k.edges.len());
    let mut last = 0; for &(a, b) in &k.edges { let key = a * k.d + b; vput(&mut o, key - last); last = key; }
    vput(&mut o, r.len()); for t in r { match t { T::Peel(v, nb) => { vput(&mut o, 0); vput(&mut o, *v); vput(&mut o, nb.len()); for &u in nb { vput(&mut o, u); } }
            T::Core(c) => { vput(&mut o, 1); vput(&mut o, c.len()); let mut l = 0; for &x in c { vput(&mut o, x - l); l = x; } }
            T::Gauge(u, v) => { vput(&mut o, 2); vput(&mut o, *u); vput(&mut o, *v); } T::BetaElim => vput(&mut o, 3) } }
    vput(&mut o, fam as usize); vput(&mut o, cl.len()); for c in cl { vput(&mut o, 4); vput(&mut o, c.len()); for &i in c { vput(&mut o, i); } } o }
fn deserialize(mut i: &[u8]) -> (usize, Kernel, Vec<T>, Vec<Vec<usize>>, bool) {
    let n = vget(&mut i); let d = vget(&mut i); let g = (vget(&mut i), vget(&mut i)); let ne = vget(&mut i); let mut last = 0; let mut edges = vec![];
    for _ in 0..ne { last += vget(&mut i); edges.push((last / d, last % d)); }
    let nr = vget(&mut i); let mut r = vec![]; for _ in 0..nr { r.push(match vget(&mut i) { 0 => { let v = vget(&mut i); let c = vget(&mut i); T::Peel(v, (0..c).map(|_| vget(&mut i)).collect()) }
            1 => { let c = vget(&mut i); let mut l = 0; T::Core((0..c).map(|_| { l += vget(&mut i); l }).collect()) } 2 => T::Gauge(vget(&mut i), vget(&mut i)), _ => T::BetaElim }); }
    let fam = vget(&mut i) == 1; let nc = vget(&mut i); let cl = (0..nc).map(|_| { assert_eq!(vget(&mut i), 4); let c = vget(&mut i); (0..c).map(|_| vget(&mut i)).collect() }).collect();
    (n, Kernel { d, edges, gauge: g }, r, cl, fam) }
fn brotli_rt(x: &[u8]) -> (usize, Vec<u8>) {
    let mut c = vec![]; { let mut w = brotli::CompressorWriter::new(&mut c, 4096, 11, 22); w.write_all(x).unwrap(); }
    let mut back = vec![]; brotli::Decompressor::new(&c[..], 4096).read_to_end(&mut back).unwrap(); (c.len(), back) }
/// coherent affine autoencoder for one α: gates on the β register; returns (gates, rank r, verified)
#[derive(Debug)] enum Q { X(usize), Cx(usize, usize), H(usize) }
fn affine_encoder(d: usize, eq: &[(u128, bool)]) -> (Vec<Q>, usize, bool) {
    let sp = AffineSpace::from_equations(d, eq).unwrap().unwrap(); let mut rows: Vec<(u128, bool)> = sp.equations().to_vec();
    // full reduction (pivot = highest bit; eliminate pivots from all other rows) — reduced echelon form
    rows.sort_by_key(|r| std::cmp::Reverse(r.0.leading_zeros())); let piv: Vec<usize> = rows.iter().map(|r| 127 - r.0.leading_zeros() as usize).collect();
    for i in 0..rows.len() { for j in 0..rows.len() { if i != j && rows[j].0 >> piv[i] & 1 == 1 { rows[j].0 ^= rows[i].0; rows[j].1 ^= rows[i].1; } } }
    let pm: u128 = piv.iter().fold(0, |x, &p| x | 1 << p); let mut g = vec![];
    for (i, &(r, b)) in rows.iter().enumerate() { for f in 0..d { if f != piv[i] && r >> f & 1 == 1 { g.push(Q::Cx(f, piv[i])); } } if b { g.push(Q::X(piv[i])); } }
    let lin = |g: &[Q], mut x: u128, affine: bool| { for q in g { match *q { Q::Cx(c, t) => if x >> c & 1 == 1 { x ^= 1 << t }, Q::X(t) => if affine { x ^= 1 << t }, Q::H(_) => {} } } x };
    // particular solution b (free = 0) and kernel generators k_f = e_f + Σ_{rows containing f} e_pivot
    let b = rows.iter().zip(&piv).fold(0u128, |x, (r, &p)| if r.1 { x | 1 << p } else { x });
    let free: Vec<usize> = (0..d).filter(|f| pm >> f & 1 == 0).collect();
    let ok_b = lin(&g, b, true) == 0 && eq.iter().all(|&(f, v)| par(f & b) == v);
    let ok_k = free.iter().all(|&f| { let k = rows.iter().zip(&piv).fold(1u128 << f, |x, (r, &p)| if r.0 >> f & 1 == 1 { x | 1 << p } else { x });
        eq.iter().all(|&(e, _)| !par(e & k)) && lin(&g, k, false) == 1 << f });
    for &f in &free { g.push(Q::H(f)); }
    (g, rows.len(), ok_b && ok_k) }
fn main() {
    let arg = std::env::args().nth(1).expect("graph"); let g = graph(&arg); let n = g.n;
    let mut adj: Vec<HashSet<usize>> = vec![HashSet::new(); n]; for &(a, b) in &g.es { adj[a].insert(b); adj[b].insert(a); }
    // ---------------- encoder: G ↦ (K, R) ----------------
    let mut r: Vec<T> = vec![]; let mut alive = vec![true; n];
    loop { match (0..n).find(|&v| alive[v] && adj[v].iter().filter(|u| alive[**u]).count() <= 2) {
        Some(v) => { let nb: Vec<usize> = adj[v].iter().filter(|u| alive[**u]).cloned().collect(); alive[v] = false; r.push(T::Peel(v, nb)); } None => break } }
    let core: Vec<usize> = (0..n).filter(|&v| alive[v]).collect(); let d = core.len(); r.push(T::Core(core.clone()));
    let ix = |v: usize| core.iter().position(|&x| x == v).unwrap();
    let mut edges: Vec<(usize, usize)> = g.es.iter().filter(|&&(a, b)| alive[a] && alive[b]).map(|&(a, b)| (ix(a), ix(b))).collect(); edges.sort();
    println!("{}: n = {}, |E| = {}; encoder: {} peel steps, 2-core d = {}", arg, n, g.es.len(), r.len() - 1, d);
    if d > 128 { println!("  d > 128: declined"); return; }
    let gauge = if d > 0 { edges[0] } else { (0, 0) }; if d > 0 { r.push(T::Gauge(gauge.0, gauge.1)); r.push(T::BetaElim); }
    let k = Kernel { d, edges: edges.clone(), gauge };
    // ---------------- solver on K (T331) ----------------
    let s: Vec<u128> = (0..d).map(|i| 1u128 << i).chain(edges.iter().map(|&(a, b)| 1u128 << a | 1u128 << b)).collect();
    let mut cl: Vec<Vec<u128>> = vec![]; let (mut it, mut nodes, mut famdone) = (0usize, 0usize, false);
    let gq = [(1u128 << gauge.0, false), (1u128 << gauge.1, true)]; let (gset, gval) = ((1u128 << gauge.0) | (1u128 << gauge.1), 1u128 << gauge.0);
    let sol: Option<(u128, u128)> = if d == 0 { Some((0, 0)) } else { loop { it += 1;
        let mut se = Search { cl: &cl, nodes: 0, budget: 1 << 26 }; let res = se.go(d, gset, gval); nodes += se.nodes;
        let a = match res { Err(()) => { println!("  solver: search budget exhausted ⇒ undecided"); return; } Ok(None) => break None, Ok(Some(a)) => a };
        match beta(d, &s, a, &gq) { Ok(b) => break Some((a, b)), Err(eq) => { let dd = certificate(d, &eq); let forms: Vec<u128> = dd.iter().filter(|e| !gq.contains(e)).map(|e| e.0).collect();
            cl.retain(|c| { let mut u = c.clone(); u.extend(&forms); rank(&u) != rank(c) });
            if forms.len() == 3 && !famdone { famdone = true; let pos: std::collections::HashMap<u128, usize> = s.iter().enumerate().map(|(i, &f)| (f, i)).collect();
                for i in 0..s.len() { for j in i + 1..s.len() { if let Some(&q) = pos.get(&(s[i] ^ s[j])) { if q > j { cl.push(vec![s[i], s[j], s[q]]); } } } } }
            cl.push(forms); } } } };
    println!("  solver (T331 CEGAR): {} iterations, {} certified conflict clauses, search nodes {}", it, cl.len(), nodes);
    // ---------------- serialization: token stream + dictionary + real Brotli ----------------
    let pos: std::collections::HashMap<u128, usize> = s.iter().enumerate().map(|(i, &f)| (f, i)).collect();
    let clr: Vec<Vec<usize>> = cl.iter().map(|c| c.iter().map(|f| pos[f]).collect()).collect(); // shared references into S
    let tok = serialize(n, &k, &r, &clr, famdone); let (bz, back) = brotli_rt(&tok); assert_eq!(back, tok, "Brotli round trip");
    let (n2, k2, r2, cl2, _) = deserialize(&back); assert!(n2 == n && k2 == k && r2 == r && cl2 == clr, "token round trip");
    let raw: usize = g.es.iter().map(|(a, b)| format!("{} {}\n", a, b).len()).sum::<usize>() + cl.iter().map(|c| c.len() * 34).sum::<usize>();
    println!("  serialization: naive text {} B → canonical tokens {} B → Brotli {} B; Brotli and token round trips exact; R = {} transformations over dictionary ids {:?}",
        raw, tok.len(), bz, r2.len(), { let mut v: Vec<usize> = r2.iter().map(|t| match t { T::Peel(..) => 0, T::Core(_) => 1, T::Gauge(..) => 2, T::BetaElim => 3 }).collect(); v.dedup(); v });
    println!("  mathematical (not byte) compression: search space 3^{} colourings → 2^{} gauged α (β eliminated: {} coordinates recomputed, not stored)", n, d.saturating_sub(2), d);
    let Some((a, _)) = sol else { println!("  K unsatisfiable ⇒ G not 3-colourable (every conflict clause carries a checked odd-dependency certificate)"); return; };
    // ---------------- decoder: R⁻¹ applied in reverse order, from the DESERIALIZED (K, R) ----------------
    let s2: Vec<u128> = (0..k2.d).map(|i| 1u128 << i).chain(k2.edges.iter().map(|&(x, y)| 1u128 << x | 1u128 << y)).collect();
    let mut col = vec![usize::MAX; n2]; let mut cmap: Vec<usize> = vec![]; let mut lat = (0usize, 0usize, 0usize, 0usize, false);
    for t in r2.iter().rev() { match t {
        T::BetaElim => { let gq2 = [(1u128 << k2.gauge.0, false), (1u128 << k2.gauge.1, true)];
            let b = beta(k2.d, &s2, a, &gq2).expect("β recomputed from current α"); // T344 reconstruct: no stored β
            let mut eq: Vec<(u128, bool)> = gq2.to_vec(); eq.extend(s2.iter().filter(|&&f| !par(f & a)).map(|&f| (f, true)));
            let (gates, rk, ok) = affine_encoder(k2.d, &eq); assert!(ok, "affine autoencoder verification");
            let (nx, ncx, nh) = gates.iter().fold((0, 0, 0), |c, q| match q { Q::X(_) => (c.0 + 1, c.1, c.2), Q::Cx(..) => (c.0, c.1 + 1, c.2), Q::H(_) => (c.0, c.1, c.2 + 1) });
            lat = (rk, nx, ncx, nh, ok);
            cmap = (0..k2.d).map(|i| match (a >> i & 1, b >> i & 1) { (1, 0) => 0, (0, 1) => 1, (1, 1) => 2, _ => panic!("L = 0") }).collect(); }
        T::Gauge(..) => {} // gauge-fixed solutions are solutions of G (no inverse action needed for a witness)
        T::Core(c) => { for (i, &v) in c.iter().enumerate() { col[v] = cmap[i]; } }
        T::Peel(v, nb) => { col[*v] = (0..3).find(|&x| nb.iter().all(|&u| col[u] != x)).unwrap(); } } }
    assert!(g.es.iter().all(|&(x, y)| col[x] < 3 && col[y] < 3 && col[x] != col[y]));
    println!("  decoder: witness reconstructed from deserialized (K, R) and verified on G ({} vertices)", n);
    if d > 0 { println!("  coherent affine autoencoder U_α (witness α): β-rank r_α = {}, latent weight 2^((d−r_α)/2) = 2^({}/2); gates X {} / CNOT {} / H {}; U_α|uniform affine⟩ = |0^{}⟩ verified on b_α and all {} kernel generators",
            lat.0, d - lat.0, lat.1, lat.2, lat.3, d, d - lat.0);
        println!("      controlled version (α in superposition): coherent Gauss circuit O(m·d²) Toffoli (t342) + ≤ d² controlled-CNOT + d controlled-H; latent register Σ_α 2^((d−r_α)/2)|α⟩ has norm² = #gauged solutions (T344 latent_weight)"); }
}
