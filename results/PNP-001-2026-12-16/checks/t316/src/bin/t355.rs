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

/// PNP-001 T355: affine invariants of the gauged solution family from probe hulls (Lean: T355_AffineHull).
/// colour encoding (α, β): 0 = (1,0), 1 = (0,1), 2 = (1,1); variable 2v = α_v, 2v+1 = β_v; bit 2n = right-hand side.
const A: [u8; 3] = [1, 0, 1]; const B: [u8; 3] = [0, 1, 1]; const NO: usize = usize::MAX;
type Bv = Vec<u64>;
fn bit(v: &Bv, i: usize) -> bool { v[i >> 6] >> (i & 63) & 1 == 1 }
fn flip(v: &mut Bv, i: usize) { v[i >> 6] ^= 1 << (i & 63) }
fn xor(a: &mut Bv, b: &Bv) { for (x, y) in a.iter_mut().zip(b) { *x ^= *y } }
fn low(v: &Bv, w: usize) -> Option<usize> { for (k, &x) in v.iter().enumerate() { if x != 0 { let i = k * 64 + x.trailing_zeros() as usize; return if i < w { Some(i) } else { None } } } None }
/// fully reduced echelon store of affine relations; `bad` = inconsistent
struct Rel { w: usize, piv: Vec<(usize, Bv)>, bad: bool }
impl Rel { fn insert(&mut self, mut r: Bv) -> bool { for (p, q) in &self.piv { if bit(&r, *p) { xor(&mut r, q) } }
    match low(&r, self.w) { Some(p) => { for (_, q) in self.piv.iter_mut() { if bit(q, p) { xor(q, &r) } } self.piv.push((p, r)); true } None => { if r.iter().any(|&x| x != 0) { self.bad = true; } false } } } }
fn comps(nb: &[Vec<usize>], d: &[u8], mask: u8) -> Option<(Vec<usize>, Vec<u8>, usize)> { let n = d.len(); let (mut comp, mut par, mut nc) = (vec![NO; n], vec![0u8; n], 0);
    for s in 0..n { if d[s] != mask || comp[s] != NO { continue } comp[s] = nc; let mut st = vec![s]; while let Some(x) = st.pop() { for &y in &nb[x] { if d[y] != mask { continue }
        if comp[y] == NO { comp[y] = nc; par[y] = par[x] ^ 1; st.push(y); } else if par[y] == par[x] { return None } } } nc += 1; } Some((comp, par, nc)) }
/// unit propagation + parity components (T351.both_parities_force); false = refuted
fn prop(nb: &[Vec<usize>], d: &mut [u8], props: &mut u64) -> bool { *props += 1; let n = d.len(); loop { let mut ch = false;
    loop { let mut c2 = false; for v in 0..n { if d[v].count_ones() == 1 { for &x in &nb[v] { if d[x] & d[v] != 0 { d[x] &= !d[v]; if d[x] == 0 { return false } c2 = true; } } } } if !c2 { break } ch = true; }
    for mask in [3u8, 5, 6] { let Some((comp, par, nc)) = comps(nb, d, mask) else { return false }; if nc == 0 { continue } let mut seen = vec![0u8; nc];
        for x in 0..n { if d[x] == mask || d[x] & mask == 0 { continue } let mut hit = vec![]; let mut both = false;
            for &y in &nb[x] { if d[y] == mask { let c = comp[y]; if seen[c] == 0 { hit.push(c); } seen[c] |= 1 << par[y]; if seen[c] == 3 { both = true; } } } for c in hit { seen[c] = 0; }
            if both { d[x] &= !mask; if d[x] == 0 { return false } ch = true; } } }
    if !ch { return true } } }
/// propagation with the learned affine relations: substitute the register structure of d into every relation,
/// eliminate over the remaining free symbols, feed forced symbols back into the registers
fn prop_plus(nb: &[Vec<usize>], d: &mut [u8], m: &Rel, props: &mut u64) -> bool { let n = d.len(); loop {
    if !prop(nb, d, props) { return false } if m.piv.is_empty() { return true }
    let mut map = vec![(0u8, NO); 2 * n]; let mut fr: Vec<(u8, Vec<(usize, u8)>)> = vec![];
    for mask in [3u8, 5, 6] { let (comp, par, nc) = comps(nb, d, mask).unwrap(); let b0 = fr.len(); for _ in 0..nc { fr.push((mask, vec![])); }
        for v in 0..n { if d[v] == mask { let f = b0 + comp[v]; fr[f].1.push((v, par[v])); match mask { 6 => { map[2 * v] = (par[v], f); map[2 * v + 1] = (1, NO); } 5 => { map[2 * v] = (1, NO); map[2 * v + 1] = (par[v], f); } _ => { map[2 * v] = (par[v], f); map[2 * v + 1] = (1 ^ par[v], f); } } } } }
    for v in 0..n { if d[v] == 7 { fr.push((7, vec![(v, 0)])); map[2 * v] = (0, fr.len() - 1); fr.push((8, vec![(v, 0)])); map[2 * v + 1] = (0, fr.len() - 1); }
        else if d[v].count_ones() == 1 { let c = d[v].trailing_zeros() as usize; map[2 * v] = (A[c], NO); map[2 * v + 1] = (B[c], NO); } }
    let f = fr.len(); let mut sub = Rel { w: f, piv: vec![], bad: false };
    for (_, r) in &m.piv { let mut q = vec![0u64; f / 64 + 1]; let mut c = bit(r, 2 * n) as u8; for i in 0..2 * n { if bit(r, i) { let (k, fi) = map[i]; c ^= k; if fi != NO { flip(&mut q, fi); } } } if c == 1 { flip(&mut q, f); } sub.insert(q); if sub.bad { return false } }
    let mut ch = false;
    for (p, r) in &sub.piv { let b = bit(r, f); let vars: Vec<usize> = (0..f).filter(|&i| bit(r, i)).take(3).collect(); let (tag, mem) = &fr[*p];
        if vars.len() == 1 { match *tag { 7 | 8 => { let v = mem[0].0; let k = if *tag == 7 { if b { 5 } else { 2 } } else if b { 6 } else { 1 }; if d[v] & k != d[v] { d[v] &= k; ch = true; } if d[v] == 0 { return false } }
            mask => { for &(v, pr) in mem { let val = b as u8 ^ pr; let c = match mask { 6 => if val == 1 { 2 } else { 1 }, 5 => if val == 1 { 2 } else { 0 }, _ => if val == 1 { 0 } else { 1 } }; d[v] = 1 << c; } ch = true; } } }
        else if vars.len() == 2 && *tag == 7 && fr[vars[1]].0 == 8 && fr[vars[1]].1[0].0 == mem[0].0 { let v = mem[0].0; let k = if b { 3 } else { 4 }; if d[v] & k != d[v] { d[v] &= k; ch = true; } if d[v] == 0 { return false } } }
    if !ch { return true } } }
/// affine relations implied by a register vector
fn eqs(nb: &[Vec<usize>], d: &[u8], live: &[bool]) -> Vec<Bv> { let n = d.len(); let w = (2 * n) / 64 + 1; let mut out = vec![];
    let mut row = |bits: &[usize], rhs: u8| { let mut r = vec![0u64; w]; for &i in bits { flip(&mut r, i); } if rhs == 1 { flip(&mut r, 2 * n); } out.push(r); };
    for v in (0..n).filter(|&v| live[v]) { match d[v] { 3 => row(&[2 * v, 2 * v + 1], 1), 5 => row(&[2 * v], 1), 6 => row(&[2 * v + 1], 1), 7 => {}, x => { let c = x.trailing_zeros() as usize; row(&[2 * v], A[c]); row(&[2 * v + 1], B[c]); } } }
    for mask in [3u8, 5, 6] { let (comp, par, nc) = comps(nb, d, mask).unwrap(); let mut root = vec![NO; nc]; let o = if mask == 5 { 1 } else { 0 };
        for v in 0..n { if d[v] == mask { let c = comp[v]; if root[c] == NO { root[c] = v; } else { row(&[2 * v + o, 2 * root[c] + o], par[v] ^ par[root[c]]); } } } } out }
/// a point and a spanning set of directions of an affine space containing every colouring compatible with d
fn hull(nb: &[Vec<usize>], d: &[u8], live: &[bool]) -> (Bv, Vec<Bv>) { let n = d.len(); let w = (2 * n) / 64 + 1; let mut p = vec![0u64; w]; let mut dirs = vec![];
    for v in (0..n).filter(|&v| live[v]) { if d[v] == 7 { flip(&mut p, 2 * v); for o in 0..2 { let mut e = vec![0u64; w]; flip(&mut e, 2 * v + o); dirs.push(e); } }
        else if d[v].count_ones() == 1 { let c = d[v].trailing_zeros() as usize; if A[c] == 1 { flip(&mut p, 2 * v); } if B[c] == 1 { flip(&mut p, 2 * v + 1); } } }
    for mask in [3u8, 5, 6] { let (comp, par, nc) = comps(nb, d, mask).unwrap(); let mut tg = vec![vec![0u64; w]; nc];
        for v in 0..n { if d[v] == mask { let (a, b) = match mask { 6 => (par[v], 1), 5 => (1, par[v]), _ => (par[v], 1 ^ par[v]) }; if a == 1 { flip(&mut p, 2 * v); } if b == 1 { flip(&mut p, 2 * v + 1); }
            if mask != 5 { flip(&mut tg[comp[v]], 2 * v); } if mask != 6 { flip(&mut tg[comp[v]], 2 * v + 1); } } } dirs.extend(tg); } (p, dirs) }
fn search(nb: &[Vec<usize>], d: &[u8], m: &Rel, nodes: &mut u64, props: &mut u64) -> Option<Option<Vec<u8>>> {
    let Some(v) = (0..d.len()).filter(|&v| d[v].count_ones() > 1).min_by_key(|&v| d[v].count_ones()) else { return Some(Some(d.to_vec())) };
    for k in 0..3 { if d[v] >> k & 1 == 1 { if *nodes >= 1 << 20 { return None } *nodes += 1; let mut e = d.to_vec(); e[v] = 1 << k; if prop_plus(nb, &mut e, m, props) { match search(nb, &e, m, nodes, props) { Some(None) => {} r => return r } } } } Some(None) }
fn main() {
    let arg = std::env::args().nth(1).unwrap();
    let g = if let Some(r) = arg.strip_prefix("rand:") { let p: Vec<u64> = r.split(':').map(|x| x.parse().unwrap()).collect(); let (n, mut sd) = (p[0] as usize, p[2]); let mut es = vec![]; let mut set = HashSet::new();
        while es.len() < n * p[1] as usize / 20 { sd = sd.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let a = (sd >> 33) as usize % n; sd = sd.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let b = (sd >> 33) as usize % n;
            if a != b && set.insert((a.min(b), a.max(b))) { es.push((a, b)); } } norm(n, es) } else { graph(&arg) };
    let n = g.n; let mut nb: Vec<Vec<usize>> = vec![vec![]; n]; for &(a, b) in &g.es { nb[a].push(b); nb[b].push(a); }
    let mut live = vec![true; n]; let mut peel: Vec<(usize, Vec<usize>)> = vec![];
    loop { let Some(v) = (0..n).find(|&v| live[v] && nb[v].iter().filter(|&&x| live[x]).count() <= 2) else { break }; peel.push((v, nb[v].iter().copied().filter(|&x| live[x]).collect())); live[v] = false; }
    for v in 0..n { if live[v] { nb[v].retain(|&x| live[x]); } else { nb[v].clear(); } }
    let al: Vec<usize> = (0..n).filter(|&v| live[v]).collect(); let kn = al.len(); let w = (2 * n) / 64 + 1; let (mut props, mut learned, mut rounds) = (0u64, 0usize, 0usize);
    println!("{arg}: n = {n}, |E| = {}; {} peeled, kernel {kn} vertices = {} register bits", g.es.len(), peel.len(), 2 * kn);
    let mut verdict: Option<String> = None; let mut m = Rel { w: 2 * n, piv: vec![], bad: false }; let mut base = vec![7u8; n]; for v in 0..n { if !live[v] { base[v] = 1; } } let mut base0 = base.clone(); let mut r0 = 0; let mut anch: Vec<usize> = vec![];
    if kn > 0 { let a = *al.iter().max_by_key(|&&v| nb[v].len()).unwrap(); let b = *nb[a].iter().max_by_key(|&&v| nb[v].len()).unwrap(); base[a] = 1; base[b] = 2; anch = vec![a, b]; if let Some(t) = nb[a].iter().copied().find(|x| nb[b].contains(x)) { base[t] = 4; anch.push(t); }
        if !prop(&nb, &mut base, &mut props) { verdict = Some("gauged propagation refutes the kernel".into()); } else { base0 = base.clone(); for r in eqs(&nb, &base, &live) { m.insert(r); } r0 = m.piv.len();
            'rounds: loop { rounds += 1; let before = (m.piv.len(), base.clone());
                for &u in &al { if base[u].count_ones() == 1 { continue } let mut res: Vec<Vec<u8>> = vec![];
                    for k in 0..3 { if base[u] >> k & 1 == 0 { continue } let mut d = base.clone(); d[u] = 1 << k; if prop_plus(&nb, &mut d, &m, &mut props) { res.push(d); } else { base[u] &= !(1 << k); } }
                    if res.is_empty() { verdict = Some(format!("complete case split on one register refuted in round {rounds} (T354.split_refutation)")); break 'rounds }
                    if res.len() < 3 { if !prop_plus(&nb, &mut base, &m, &mut props) { verdict = Some("propagation refutes the kernel after a failed case".into()); break 'rounds } for r in eqs(&nb, &base, &live) { m.insert(r); } }
                    // affine hull of the surviving cases: p₁ + span(directions, p_k − p₁); every annihilating functional is an invariant
                    let (p1, mut gens) = hull(&nb, &res[0], &live); for d in &res[1..] { let (mut p, ds) = hull(&nb, d, &live); xor(&mut p, &p1); gens.push(p); gens.extend(ds); }
                    let mut gr = Rel { w: 2 * n, piv: vec![], bad: false }; for x in gens { gr.insert(x); } let mut pc = vec![NO; 2 * n]; for (i, (p, _)) in gr.piv.iter().enumerate() { pc[*p] = i; }
                    for &v in &al { for j in [2 * v, 2 * v + 1] { if pc[j] != NO { continue } let mut a = vec![0u64; w]; flip(&mut a, j); for (p, r) in &gr.piv { if bit(r, j) { flip(&mut a, *p); } }
                        if a.iter().zip(&p1).map(|(x, y)| (x & y).count_ones()).sum::<u32>() % 2 == 1 { flip(&mut a, 2 * n); } if m.insert(a) { learned += 1; } } }
                    if m.bad { verdict = Some("learned relations are inconsistent: no gauged colouring".into()); break 'rounds } }
                if !prop_plus(&nb, &mut base, &m, &mut props) { verdict = Some("propagation with the learned relations refutes the kernel".into()); break } for r in eqs(&nb, &base, &live) { m.insert(r); }
                if (m.piv.len(), base.clone()) == before || rounds == 20 { break } } } }
    let open = |d: &[u8]| al.iter().map(|&v| (d[v].count_ones() as f64).log2()).sum::<f64>();
    println!("  invariants: rank {r0} after gauged propagation → {} after {rounds} probing rounds ({learned} relations from probe hulls, rest from register reductions); affine dimension {} → {}; open register bits {:.1} → {:.1}; {props} propagations",
        m.piv.len(), 2 * kn as i64 - r0 as i64, 2 * kn as i64 - m.piv.len() as i64, open(&base0), open(&base));
    if let Some(vd) = verdict { println!("  ⇒ NOT 3-colourable: {vd}; peeling is an equivalence"); return }
    let (mut n0, mut n1, mut q) = (0u64, 0u64, 0u64); let none = Rel { w: 2 * n, piv: vec![], bad: false };
    let s0 = search(&nb, &base0, &none, &mut n0, &mut q); let s1 = search(&nb, &base, &m, &mut n1, &mut q);
    let fmt = |s: &Option<Option<Vec<u8>>>, k: u64| match s { None => "undecided (budget 2^20)".to_string(), Some(None) => format!("refuted, {k} nodes"), Some(Some(_)) => format!("solved, {k} nodes") };
    println!("  closure search: without relations {}; with relations {}", fmt(&s0, n0), fmt(&s1, n1));
    match s1 { None => println!("  ⇒ UNDECIDED; no statement about G"), Some(None) => println!("  ⇒ NOT 3-colourable: exhaustive closure search under sound propagation"),
        Some(Some(d)) => { let mut c: Vec<u8> = (0..n).map(|v| if live[v] { d[v].trailing_zeros() as u8 } else { 3 }).collect(); for (v, ns) in peel.iter().rev() { c[*v] = (0..3u8).find(|k| ns.iter().all(|&x| c[x] != *k)).unwrap(); }
            assert!(g.es.iter().all(|&(a, b)| c[a] < 3 && c[b] < 3 && c[a] != c[b]), "decode");
            let x: Vec<u64> = { let mut x = vec![0u64; w]; for &v in &al { if A[c[v] as usize] == 1 { flip(&mut x, 2 * v); } if B[c[v] as usize] == 1 { flip(&mut x, 2 * v + 1); } } x };
            let ok = m.piv.iter().all(|(_, r)| (r.iter().zip(&x).map(|(a, b)| (a & b).count_ones()).sum::<u32>() % 2 == 1) == bit(r, 2 * n));
            println!("  ⇒ 3-colourable: certificate verified on G; the certificate satisfies all {} relations: {ok}", m.piv.len());
            // Kempe mobility (witness used only to measure and falsify the invariants, never to decide):
            // x' = x + 1_C ⊗ (a + b) for a Kempe component C of colours a, b that avoids the gauge anchors
            let moves = |c: &[u8]| -> Vec<(Vec<usize>, u8)> { let mut out = vec![]; for (a, b) in [(0u8, 1u8), (0, 2), (1, 2)] { let mut seen = vec![false; n];
                for &s in &al { if seen[s] || (c[s] != a && c[s] != b) { continue } let mut comp = vec![s]; seen[s] = true; let mut i = 0; while i < comp.len() { let x = comp[i]; i += 1; for &y in &nb[x] { if !seen[y] && (c[y] == a || c[y] == b) { seen[y] = true; comp.push(y); } } }
                    if !comp.iter().any(|x| anch.contains(x)) { out.push((comp, 3 - a - b)); } } } out };
            let dir = |comp: &[usize], t: u8| { let mut ix = vec![]; for &v in comp { if A[t as usize] == 1 { ix.push(2 * v); } if B[t as usize] == 1 { ix.push(2 * v + 1); } } BitVector::from_indices(2 * n, &ix).unwrap() };
            let apply = |c: &[u8], comp: &[usize], t: u8| { let mut e = c.to_vec(); for &v in comp { e[v] = 3 - t - e[v]; } e };
            let proper = |c: &[u8]| al.iter().all(|&v| nb[v].iter().all(|&x| c[x] != c[v]));
            let m0 = moves(&c); let (mut comm, mut dep) = (0usize, 0usize);
            for i in 0..m0.len() { for j in i + 1..m0.len() { let e = apply(&apply(&c, &m0[i].0, m0[i].1), &m0[j].0, m0[j].1); if proper(&e) { comm += 1 } else { dep += 1 } } }
            let mut dbas = DynamicBasis::new(2 * n); let mut seen: HashSet<Vec<u8>> = HashSet::new(); let mut q = VecDeque::new(); seen.insert(c.clone()); q.push_back(c.clone()); let (mut visited, mut capped) = (0usize, false);
            while let Some(x) = q.pop_front() { visited += 1; for (comp, t) in moves(&x) { dbas.insert(dir(&comp, t)).unwrap(); let e = apply(&x, &comp, t); if seen.len() < 4096 { if seen.insert(e.clone()) { q.push_back(e); } } else if !seen.contains(&e) { capped = true; } } }
            let viol = m.piv.iter().filter(|(_, r)| { let ix: Vec<usize> = (0..2 * n).filter(|&i| bit(r, i)).collect(); let l = BitVector::from_indices(2 * n, &ix).unwrap(); dbas.vectors().any(|d| l.dot(d).unwrap()) }).count();
            println!("  Kempe mobility: {} moves at the witness, of their pairs {comm} compose to a proper colouring and {dep} do not (state-dependent); {visited} gauged colourings visited{}; direction rank ρ = {} (RustedDuck DynamicBasis)",
                m0.len(), if capped { " (cap 4096, class not exhausted)" } else { " (Kempe class exhausted)" }, dbas.rank());
            println!("  duality L·D = 0: {viol} of {} relations violated; invariant rank {} ≤ {} = 2·{kn} − ρ; gap {}", m.piv.len(), m.piv.len(), 2 * kn - dbas.rank(), 2 * kn as i64 - dbas.rank() as i64 - m.piv.len() as i64); } }
}
