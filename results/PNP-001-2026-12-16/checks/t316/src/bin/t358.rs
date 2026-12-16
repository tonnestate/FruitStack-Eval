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
use std::collections::{HashMap, HashSet};
/// PNP-001 T358: integrated execution path on the RGB blow-up kernel. The solution family is a UNION of affine F₃
/// cosets (the "dictionary"); every stage operates on the compressed cosets. Costs are counted per stage; R = number
/// of cosets exposes where the exponential sits. Lean: T358_ExecutionPath. RustedDuck not needed (own F₃ Gauss, verified).
/// A coset over d colour variables = affine system in RREF: rows (coeffs[d], rhs), each with a distinct pivot.
#[derive(Clone)] struct Coset { d: usize, rows: Vec<(Vec<u8>, u8)> }
impl Coset {
    fn top() -> Coset { Coset { d: 0, rows: vec![] } }
    fn pivots(&self) -> Vec<usize> { self.rows.iter().map(|(r, _)| (0..self.d).find(|&j| r[j] != 0).unwrap()).collect() }
    /// add a·x = b; return false if inconsistent. Keeps reduced row echelon form over F₃. *op counts elementary F₃ ops.
    fn add(&mut self, mut a: Vec<u8>, mut b: u8, op: &mut u64) -> bool {
        let piv = self.pivots();
        for (i, (r, rb)) in self.rows.iter().enumerate() { let p = piv[i]; if a[p] != 0 { let f = (a[p] * inv3(r[p])) % 3; for j in 0..self.d { a[j] = (a[j] + 3 - f * r[j] % 3) % 3; *op += 1; } b = (b + 3 - f * rb % 3) % 3; } }
        match (0..self.d).find(|&j| a[j] != 0) { None => b == 0, Some(p) => { let f = inv3(a[p]); for j in 0..self.d { a[j] = a[j] * f % 3; } b = b * f % 3;
            for (r, rb) in self.rows.iter_mut() { if r[p] != 0 { let g = r[p]; for j in 0..self.d { r[j] = (r[j] + 3 - g * a[j] % 3) % 3; *op += 1; } *rb = (*rb + 3 - g * b % 3) % 3; } }
            self.rows.push((a, b)); true } }
    }
    fn dim(&self) -> usize { self.d - self.rows.len() }
    fn key(&mut self) -> Vec<u8> { self.rows.sort_by(|x, y| x.0.cmp(&y.0)); self.rows.iter().flat_map(|(r, b)| r.iter().copied().chain([*b])).collect() }
    /// a point: free variables 0, pivots from rhs
    fn point(&self) -> Vec<u8> { let mut x = vec![0u8; self.d]; let piv = self.pivots(); for (i, (_, b)) in self.rows.iter().enumerate() { x[piv[i]] = *b; } x }
}
fn inv3(a: u8) -> u8 { match a { 1 => 1, 2 => 2, _ => 0 } }
fn main() {
    let arg = std::env::args().nth(1).unwrap(); let cap: usize = std::env::args().nth(2).and_then(|s| s.parse().ok()).unwrap_or(200000);
    let g = graph(&arg); let n0 = g.n; let mut nb = vec![vec![]; n0]; for &(a, b) in &g.es { nb[a].push(b); nb[b].push(a); }
    // STAGE compile: recognise structure once, peel degree<=2 exactly (inverse kept), map live vertices to colour variables
    let mut tc = 0u64; let mut live = vec![true; n0]; let mut peel: Vec<(usize, Vec<usize>)> = vec![];
    loop { tc += n0 as u64; let Some(v) = (0..n0).find(|&v| live[v] && nb[v].iter().filter(|&&x| live[x]).count() <= 2) else { break }; peel.push((v, nb[v].iter().copied().filter(|&x| live[x]).collect())); live[v] = false; }
    let al: Vec<usize> = (0..n0).filter(|&v| live[v]).collect(); let d = al.len(); let vi: HashMap<usize, usize> = al.iter().enumerate().map(|(i, &v)| (v, i)).collect();
    let kes: Vec<(usize, usize)> = g.es.iter().filter(|&&(a, b)| live[a] && live[b]).map(|&(a, b)| (vi[&a], vi[&b])).collect(); let m = kes.len();
    // STAGE project: 4K-style potential family = 3^d colourings, represented (not materialised) as the single top coset
    let tp = 1u64; let mut dict: Vec<Coset> = vec![{ let mut c = Coset::top(); c.d = d; c }];
    // STAGE filter + morph + join: process each edge on the compressed cosets. c_u != c_v (F₃) splits one coset into two.
    let (mut tf, mut tj, mut rmax, mut overflow) = (0u64, 0u64, 1usize, false);
    for &(u, v) in &kes { let mut next: Vec<Coset> = vec![]; let mut seen: HashSet<Vec<u8>> = HashSet::new();
        for c in &dict { for s in [1u8, 2u8] { // c_u - c_v = s, s in {1,2} = the two sign families (RGB filter)
            let mut e = c.clone(); let mut a = vec![0u8; d]; a[u] = 1; a[v] = 2; // +1·c_u + 2·c_v == -c_v
            if e.add(a, s, &mut tf) { let k = e.key(); if seen.insert(k) { next.push(e); } tj += 1; } } }
        dict = next; rmax = rmax.max(dict.len()); if dict.len() > cap { overflow = true; break } }
    // STAGE decode: pick a nonempty coset, read a point, invert morph (defect q=0) and peeling, verify on G
    let (mut td, mut witness) = (0u64, None);
    if !overflow { if let Some(c) = dict.first() { td += (d * d) as u64; let cx = c.point();
        let mut col = vec![3u8; n0]; for (i, &vv) in al.iter().enumerate() { col[vv] = cx[i]; }
        for (v, ns) in peel.iter().rev() { col[*v] = (0..3u8).find(|k| ns.iter().all(|&x| col[x] != *k)).unwrap(); td += 3; }
        assert!(g.es.iter().all(|&(a, b)| col[a] < 3 && col[b] < 3 && col[a] != col[b]), "decode"); witness = Some(col); } }
    // honest accounting
    let total = tc + tp + tf + tj + td;
    println!("{arg}: n = {n0}, |E| = {}; compile: {} peeled, kernel d = {d} colour vars, m = {m} edges", g.es.len(), peel.len());
    println!("  stage ops — compile {tc}, project {tp}, filter(F₃ Gauss) {tf}, join(coset split/dedup) {tj}, decode {td}; total {total}");
    println!("  representation R (cosets in the dictionary): start 1 → R_max {rmax} → end {}{}", dict.len(), if overflow { format!(" (CAP {cap} EXCEEDED: the exponential sits in R, not in any stage operator)") } else { String::new() });
    match (overflow, &witness) { (true, _) => println!("  ⇒ UNDECIDED within the representation cap; T_total is polynomial·R and R blew up (T358.path_poly, triangle_not_coset)"),
        (false, Some(_)) => println!("  ⇒ 3-colourable: witness reconstructed from a coset and verified on G; T_total = {total} ops, R_max = {rmax}"),
        (false, None) => println!("  ⇒ NOT 3-colourable: every coset collapsed (empty dictionary); all stages are equivalences") }
}
