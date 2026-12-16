// PNP-001 T351 — tunnel at baseline register strength with feasibility-preserving filters (Claude, 2026-12-04).
// Lean: lean/T351_FeasibilityFilter.lean (dominance filter + reconstruction), T350 (pruning_exact, receiver, correction),
// T349 (saturation). Baseline t349.rs is untouched; this binary carries the T349 register (colour state on the frontier,
// where the T350 β-family is a single point) through the complete tunnel:
//   reductions to a fixed point (peel: degree ≤ 2; dominance: N(u) ⊆ N(v), u ≁ v) with inverse instructions →
//   S₃ gauge → Brotli-decoded stream program → saturation → demand-driven registers, failures learned →
//   atoms (R, Δ, W, C) → UNSAT only after every failed register is re-derived from the log →
//   decoder (request path, inverse instructions) → interpolative receiver → exact β-correction (RustedDuck) → check on G.
// RustedDuck rev 3c6ae53 unmodified. Usage: t351 <graph>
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
use std::io::{Read, Write};

type Step = (usize, Vec<usize>, Vec<usize>); // (vertex, neighbour registers in the frontier, registers kept)
type Tab = HashMap<Vec<u8>, u128>;
const DICT: [&str; 6] = ["PEEL T344.peel_free", "GAUGE T332.gauge_exists", "STEP sum-product contraction", "REF shared step signature", "ECHO T348.echo_deriv", "WITNESS T348.echo_witness"];
fn brotli_rt(x: &[u8]) -> (usize, Vec<u8>) {
    let mut c = vec![]; { let mut w = brotli::CompressorWriter::new(&mut c, 4096, 11, 22); w.write_all(x).unwrap(); }
    let mut back = vec![]; brotli::Decompressor::new(&c[..], 4096).read_to_end(&mut back).unwrap(); (c.len(), back) }
fn put(o: &mut Vec<u8>, mut x: usize) { loop { let b = (x & 127) as u8; x >>= 7; if x == 0 { o.push(b); break } o.push(b | 128); } }
fn get(b: &[u8], i: &mut usize) -> usize { let (mut x, mut s) = (0, 0); loop { let c = b[*i]; *i += 1; x |= ((c & 127) as usize) << s; s += 7; if c & 128 == 0 { return x } } }
/// token stream: per step the vertex, then either REF(id) to an earlier identical signature or a literal STEP signature
fn serialize(prog: &[Step], share: bool) -> (Vec<u8>, usize) { let mut o = vec![]; put(&mut o, prog.len()); let mut seen: Vec<(&Vec<usize>, &Vec<usize>)> = vec![];
    for (v, pos, keep) in prog { put(&mut o, *v);
        match seen.iter().position(|s| share && *s == (pos, keep)) { Some(id) => { put(&mut o, 3); put(&mut o, id); }
            None => { put(&mut o, 2); put(&mut o, pos.len()); for &p in pos { put(&mut o, p); } put(&mut o, keep.len()); for &k in keep { put(&mut o, k); } seen.push((pos, keep)); } } }
    (o, seen.len()) }
fn deserialize(b: &[u8]) -> Vec<Step> { let mut i = 0; let n = get(b, &mut i); let mut sigs: Vec<(Vec<usize>, Vec<usize>)> = vec![]; let mut prog = vec![];
    for _ in 0..n { let v = get(b, &mut i); let (pos, keep) = if get(b, &mut i) == 3 { sigs[get(b, &mut i)].clone() } else {
            let pos: Vec<usize> = (0..get(b, &mut i)).map(|_| 0).collect::<Vec<_>>().iter().map(|_| get(b, &mut i)).collect();
            let keep: Vec<usize> = (0..get(b, &mut i)).map(|_| 0).collect::<Vec<_>>().iter().map(|_| get(b, &mut i)).collect(); sigs.push((pos.clone(), keep.clone())); (pos, keep) };
        prog.push((v, pos, keep)); } prog }
/// asynchronous saturation of domains under a schedule (fifo / lifo worklist); returns (domains, changing steps, operator applications)
fn saturate(n: usize, nb: &[Vec<usize>], start: &[u8], fifo: bool) -> (Vec<u8>, usize, usize) { let mut dom = start.to_vec(); let mut wl: VecDeque<usize> = (0..n).filter(|&v| dom[v].count_ones() == 1).collect(); let (mut ch, mut ap) = (0, 0);
    while let Some(u) = if fifo { wl.pop_front() } else { wl.pop_back() } { if dom[u].count_ones() != 1 { continue; }
        for &v in &nb[u] { ap += 1; let nd = dom[v] & !dom[u]; if nd != dom[v] { dom[v] = nd; ch += 1; if nd == 0 { for x in dom.iter_mut() { *x = 0; } return (dom, ch, ap); } // ⊥ is absorbing: keeps the operators monotone (T349.order_independent needs it)
            if nd.count_ones() == 1 { wl.push_back(v); } } } }   // Δ only: a vertex re-enters the worklist when its domain changed to a singleton
    (dom, ch, ap) }

use rustedduck::gf2::mobius::AffineSpace;
use std::collections::VecDeque;

const WORK: u64 = 1 << 22;
const P: u128 = (1u128 << 61) - 1;
fn mpow(mut b: u128, mut e: u128) -> u128 { let mut r = 1; b %= P; while e > 0 { if e & 1 == 1 { r = r * b % P; } b = b * b % P; e >>= 1; } r }
type Key = (u32, Vec<u8>);
enum Inv { Peel(usize), Copy(usize, usize) }
struct Ctx<'a> { prog: &'a [Step], frs: &'a [Vec<usize>], nb: &'a [Vec<usize>], stat: &'a [u8], failed: HashSet<Key>, log: Vec<(Key, u8)>, ids: HashMap<Key, usize>, atoms: Vec<u8>, natoms: usize,
    evals: u64, hits: u64, col: Vec<u8>, over: bool, dec: f64, sat: f64, halv: usize, syms: Vec<Option<u8>>, sealed: usize }
fn lg(prog: &[Step], k: usize, dom: &[u8]) -> f64 { prog[k..].iter().map(|s| (dom[s.0].count_ones() as f64).log2()).sum() }
/// colour domains under a register — a function of (k, frontier state) only; None = ⊥
fn under(x: &Ctx, k: usize, st: &[u8]) -> Option<(Vec<u8>, usize)> { let mut s = x.stat.to_vec(); for (i, &u) in x.frs[k].iter().enumerate() { s[u] &= 1 << st[i]; if s[u] == 0 { return None; } }
    let (d, ch, _) = saturate(s.len(), x.nb, &s, true); if d.iter().all(|&z| z == 0) { return None; } refine(x.nb, d).map(|d| (d, ch)) }
/// shared component registers: vertices with the same two-colour domain {a,b} that are connected form a component with
/// one shared bit b_C and parities p_v (colour(v) determined by b_C ⊕ p_v). Returns (component id, parity) per vertex.
fn components(nb: &[Vec<usize>], d: &[u8]) -> Option<(Vec<usize>, Vec<u8>, usize)> { let n = d.len(); let (mut comp, mut par, mut nc) = (vec![usize::MAX; n], vec![0u8; n], 0);
    for s in 0..n { if d[s].count_ones() != 2 || nb[s].is_empty() || comp[s] != usize::MAX { continue; } comp[s] = nc; let mut q = vec![s];
        while let Some(u) = q.pop() { for &w in &nb[u] { if d[w] != d[u] { continue; } if comp[w] == usize::MAX { comp[w] = nc; par[w] = par[u] ^ 1; q.push(w); } else if par[w] == par[u] { return None; } } }   // odd cycle inside a two-colour class
        nc += 1; } Some((comp, par, nc)) }
/// guarded boundary parity: a vertex adjacent to both parity classes of a component loses both colours of that component
fn refine(nb: &[Vec<usize>], mut d: Vec<u8>) -> Option<Vec<u8>> { loop { let (comp, par, _) = components(nb, &d)?; let mut changed = false;
        for u in 0..d.len() { if nb[u].is_empty() { continue; } let mut seen: Vec<(usize, u8)> = vec![];
            for &w in &nb[u] { if comp[w] != usize::MAX && comp[w] != comp[u] { if seen.contains(&(comp[w], par[w] ^ 1)) { let nd = d[u] & !d[w]; if nd != d[u] { d[u] = nd; changed = true; if nd == 0 { return None; } } } seen.push((comp[w], par[w])); } } }
        if !changed { return Some(d); } let (d2, _, _) = saturate(d.len(), nb, &d, true); if d2.iter().all(|&z| z == 0) { return None; } d = d2; } }
/// colours to request for the vertex of step k; a sealed two-colour component is fixed without branching (T351.sealed_flip)
fn choices(x: &Ctx, k: usize, dom: &[u8]) -> Vec<u8> { let v = x.prog[k].0; let cs: Vec<u8> = (0..3u8).filter(|&c| dom[v] >> c & 1 == 1).collect(); if cs.len() != 2 { return cs; }
    let (mut inc, mut q) = (HashSet::from([v]), vec![v]); while let Some(u) = q.pop() { for &w in &x.nb[u] { if dom[w] == dom[v] { if inc.insert(w) { q.push(w); } } else if dom[w] & dom[v] != 0 { return cs; } } }
    vec![cs[0]] }
fn request(x: &mut Ctx, k: usize, st: &[u8], dom: &[u8]) -> bool {
    if k == x.prog.len() { return true; } if x.evals > WORK { x.over = true; return false; }
    let (v, pos, keep) = x.prog[k].clone();
    let cs = choices(x, k, dom);
    for &c in &cs { x.evals += 1; if pos.iter().any(|&i| st[i] == c) { continue; }
        let key: Vec<u8> = keep.iter().map(|&i| if i < st.len() { st[i] } else { c }).collect(); let rk: Key = (k as u32 + 1, key.clone());
        if x.failed.contains(&rk) { x.hits += 1; continue; }
        let nid = x.ids.len() + 1; let id = *x.ids.entry(rk.clone()).or_insert(nid); let u = under(x, k + 1, &key);
        put(&mut x.atoms, id); put(&mut x.atoms, u.as_ref().map_or(0, |p| p.1)); put(&mut x.atoms, u.as_ref().map_or(0, |p| (lg(x.prog, k + 1, &p.0) * 16.0) as usize)); put(&mut x.atoms, u.is_none() as usize); x.natoms += 1;
        let Some((d2, _)) = u else { x.failed.insert(rk.clone()); x.log.push((rk, 1)); continue };
        if request(x, k + 1, &key, &d2) { x.col[v] = c; x.dec += (cs.len() as f64).log2(); x.syms[k] = if cs.len() > 1 { Some(cs.iter().position(|&z| z == c).unwrap() as u8) } else { None }; if cs.len() == 1 && dom[v].count_ones() == 2 { x.sealed += 1; } x.sat += lg(x.prog, k + 1, dom) - lg(x.prog, k + 1, &d2);
            x.halv += x.prog[k + 1..].iter().filter(|s| dom[s.0].count_ones() == 2 && d2[s.0].count_ones() == 1).count(); return true; }
        if x.over { return false; } }
    let me: Key = (k as u32, st.to_vec()); x.failed.insert(me.clone()); x.log.push((me, 2)); false }

fn main() {
    let arg = std::env::args().nth(1).expect("graph"); let g = graph(&arg); let n = g.n;
    let mut adj: Vec<HashSet<usize>> = vec![HashSet::new(); n]; for &(a, b) in &g.es { adj[a].insert(b); adj[b].insert(a); }
    // ---- feasibility-preserving reductions to a fixed point, with inverse instructions ----
    let mut alive = vec![true; n]; let mut inv: Vec<Inv> = vec![]; let (mut npeel, mut ndom) = (0, 0);
    loop { let live = |v: usize, al: &Vec<bool>| adj[v].iter().filter(|u| al[**u]).cloned().collect::<HashSet<usize>>();
        if let Some(v) = (0..n).find(|&v| alive[v] && live(v, &alive).len() <= 2) { alive[v] = false; inv.push(Inv::Peel(v)); npeel += 1; continue; }
        let mut hit = None; 'd: for u in 0..n { if !alive[u] { continue; } let nu = live(u, &alive);
            for &w in &nu { for &v in &adj[w] { if v != u && alive[v] && !adj[u].contains(&v) && nu.iter().all(|z| adj[v].contains(z)) { hit = Some((u, v)); break 'd; } } } }   // N(u) ⊆ N(v), u ≁ v (T351.dominance_iff)
        match hit { Some((u, v)) => { alive[u] = false; inv.push(Inv::Copy(u, v)); ndom += 1; } None => break } }
    let core: Vec<usize> = (0..n).filter(|&v| alive[v]).collect(); let d = core.len();
    println!("{}: n = {}, |E| = {}; filters: {} peeled, {} removed by dominance ⇒ kernel d = {} ({:.1} of {:.1} candidate bits removed, feasibility preserved)", arg, n, g.es.len(), npeel, ndom, d, (n - d) as f64 * 3f64.log2(), n as f64 * 3f64.log2());
    let decode = |col: &mut Vec<u8>| { for i in inv.iter().rev() { match *i { Inv::Peel(v) => col[v] = (0..3u8).find(|&c| adj[v].iter().all(|&u| col[u] != c)).unwrap(), Inv::Copy(u, v) => col[u] = col[v] } } };
    let mut col = vec![u8::MAX; n];
    if d == 0 { decode(&mut col); assert!(g.es.iter().all(|&(a, b)| col[a] != col[b])); println!("  kernel empty ⇒ 3-colourable; certificate rebuilt by the inverse instructions alone and verified on G"); return; }
    let nb: Vec<Vec<usize>> = (0..n).map(|v| if alive[v] { adj[v].iter().filter(|u| alive[**u]).cloned().collect() } else { vec![] }).collect();
    let (mut done, mut fr, mut width, mut prog) = (vec![false; n], Vec::<usize>::new(), 0usize, Vec::<Step>::new()); let mut frs: Vec<Vec<usize>> = vec![];
    for _ in 0..d { let v = core.iter().cloned().filter(|&v| !done[v]).min_by_key(|&v| fr.iter().filter(|&&u| nb[u].iter().any(|&w| !done[w] && w != v)).count() + nb[v].iter().any(|&w| !done[w]) as usize).unwrap();
        done[v] = true; frs.push(fr.clone()); let pos: Vec<usize> = (0..fr.len()).filter(|&i| nb[v].contains(&fr[i])).collect(); fr.push(v);
        let keep: Vec<usize> = (0..fr.len()).filter(|&i| nb[fr[i]].iter().any(|&w| !done[w])).collect(); fr = keep.iter().map(|&i| fr[i]).collect(); width = width.max(fr.len()); prog.push((v, pos, keep)); } frs.push(fr.clone());
    let (tok, _) = serialize(&prog, true); let (bz, back) = brotli_rt(&tok); assert_eq!(back, tok); let prog = { let p = deserialize(&back); assert_eq!(p, prog); p };
    let (ga, gb) = *g.es.iter().find(|&&(a, b)| alive[a] && alive[b]).unwrap(); let mut start = vec![7u8; n]; start[ga] = 1; start[gb] = 2;
    let (stat, _, _) = saturate(n, &nb, &start, true); let (stat2, _, _) = saturate(n, &nb, &start, false); assert_eq!(stat, stat2, "T349.order_independent");
    let stat = if stat[ga] == 0 { stat } else { refine(&nb, stat).unwrap_or(vec![0u8; n]) };
    let root_ok = stat[ga] != 0; let l0 = d as f64 * 3f64.log2();
    let mut x = Ctx { prog: &prog, frs: &frs, nb: &nb, stat: &stat, failed: HashSet::new(), log: vec![], ids: HashMap::new(), atoms: vec![], natoms: 0, evals: 0, hits: 0, col: vec![u8::MAX; n], over: false, dec: 0.0, sat: 0.0, halv: 0, syms: vec![None; d], sealed: 0 };
    let ok = root_ok && request(&mut x, 0, &[], &stat);
    let (abz, aback) = brotli_rt(&x.atoms); assert_eq!(aback, x.atoms);
    println!("  tunnel: frontier width {}; {} evaluations; {} failed registers ({} by saturation, {} reuses); {} atoms = {} B → {} B Brotli; program {} B → {} B; critical path {}", width, x.evals, x.failed.len(), x.log.iter().filter(|l| l.1 == 1).count(), x.hits, x.natoms, x.atoms.len(), abz, tok.len(), bz, d);
    if x.over { println!("  request budget 2^22 exceeded: UNDECIDED (no certificate, no verdict)"); return; }
    if !ok { let mut ver: HashSet<Key> = HashSet::new();
        for ((k, st), kind) in &x.log { let u = if *k == 0 { Some((stat.clone(), 0)) } else { under(&x, *k as usize, st) };
            if *kind == 1 { assert!(u.is_none(), "saturation certificate"); } else { let (dom, _) = u.expect("register live"); let (v, pos, keep) = &prog[*k as usize];
                for c in choices(&x, *k as usize, &dom) { if pos.iter().any(|&i| st[i] == c) { continue; } let key: Vec<u8> = keep.iter().map(|&i| if i < st.len() { st[i] } else { c }).collect(); assert!(ver.contains(&(*k + 1, key)), "child certificate"); } }
            ver.insert((*k, st.clone())); }
        assert!(!root_ok || ver.contains(&(0, vec![])), "root certificate");
        println!("  ⇒ NOT 3-colourable (kernel, hence G by T351.dominance_iff and peeling): refutation certificate of {} registers re-derived from the log{}", x.log.len(), if root_ok { "" } else { " (root saturation alone)" }); return; }
    println!("  amplification on the witness path (kernel bits log₂N₀ = {:.1}): gauge {:.1}; initial saturation {:.1}; path saturation {:.1} with {} exact halvings (all M-preserving); free decisions {:.1} (not M-preserving); {} sealed components fixed without branching (feasibility-preserving halving)", l0, 2.0 * 3f64.log2(), l0 - 2.0 * 3f64.log2() - lg(&prog, 0, &stat), x.sat, x.halv, x.dec, x.sealed);
    col = x.col.clone(); decode(&mut col); assert!(g.es.iter().all(|&(a, b)| col[a] != col[b]) && col.iter().all(|&c| c < 3));
    println!("  decoder: request path + {} inverse instructions; certificate verified on G (proper 3-colouring)", inv.len());
    // shared component registers on the certificate: β_v = b_C ⊕ p_v on every component of the α = 1 kernel
    let cd: Vec<u8> = (0..n).map(|v| if alive[v] && col[v] != 1 { 5 } else { 0 }).collect(); let (comp, par, nc) = components(&nb, &cd).expect("α = 1 kernel bipartite");
    let mut bc = vec![u8::MAX; nc]; for &v in &core { if comp[v] != usize::MAX { let b = (col[v] == 2) as u8 ^ par[v]; if bc[comp[v]] == u8::MAX { bc[comp[v]] = b; } assert_eq!(bc[comp[v]], b, "β_v = b_C ⊕ p_v"); } }
    let iso = core.iter().filter(|&&v| col[v] != 1 && comp[v] == usize::MAX).count();
    println!("  shared component registers: {} components (+ {} isolated α = 1 vertices) carry β on the kernel; β_v = b_C ⊕ p_v verified; kernel certificate = {} α-bits + {} shared bits instead of {} bits", nc, iso, d, nc + iso, 2 * d);
    // receiver inside the information generation: only the free decision symbols are transmitted; the receiver regenerates the certificate
    let bits: Vec<u128> = x.syms.iter().flatten().flat_map(|&s| [(s & 1) as u128, (s >> 1) as u128]).collect(); let nn = bits.len(); let r = 8;
    let chan: Vec<(u128, u128)> = (1..=(nn + r) as u128).map(|t| (t, bits.iter().rev().fold(0u128, |acc, &b| (acc * t + b) % P))).collect();
    let kept: Vec<(u128, u128)> = chan.iter().enumerate().filter(|(j, _)| !(j % ((nn + r) / r) == 3 && j / ((nn + r) / r) < r)).map(|(_, &c)| c).take(nn).collect(); assert_eq!(kept.len(), nn);
    let mut master = vec![0u128; nn + 1]; master[0] = 1; for (i, &(t, _)) in kept.iter().enumerate() { for j in (0..=i).rev() { master[j + 1] = (master[j + 1] + master[j]) % P; master[j] = master[j] * (P - t) % P; } }
    let mut coef = vec![0u128; nn];
    for &(t, y) in &kept { let mut q = vec![0u128; nn]; let mut carry = 0u128; for j in (0..nn).rev() { carry = (master[j + 1] + carry * t) % P; q[j] = carry; }
        let den = q.iter().rev().fold(0u128, |acc, &b| (acc * t + b) % P); let w = y * mpow(den, P - 2) % P; for j in 0..nn { coef[j] = (coef[j] + w * q[j]) % P; } }
    assert_eq!(coef, bits, "exact Lagrange reconstruction");
    let mut rc = vec![u8::MAX; n]; let (mut st, mut dom, mut bi, mut sats) = (Vec::<u8>::new(), stat.clone(), 0usize, 0usize);
    for k in 0..d { let (v, _, keep) = &prog[k]; let cs = choices(&x, k, &dom); let c = if cs.len() == 1 { cs[0] } else { let s = (coef[bi] + 2 * coef[bi + 1]) as usize; bi += 2; cs[s] }; rc[*v] = c;
        let key: Vec<u8> = keep.iter().map(|&i| if i < st.len() { st[i] } else { c }).collect(); dom = under(&x, k + 1, &key).expect("replay register live").0; sats += 1; st = key; }
    decode(&mut rc); assert_eq!(rc, col, "receiver regenerates the certificate");
    println!("  receiver: {} decision bits transmitted ({} channels, {} erased, exact Lagrange) instead of {} certificate bits; the receiver regenerates all {} colours by {} register transformations and the inverse instructions; identical certificate, verified on G", nn, nn + r, r, 2 * n, n, sats);
    if n <= 128 { let alv = |v: usize| col[v] != 1; let mut beta: u128 = (0..n).filter(|&v| col[v] != 0).fold(0, |m, v| m | 1u128 << v);
        let flips: Vec<usize> = (0..5).map(|i| (7 * i + 3) % n).collect(); for &v in &flips { beta ^= 1u128 << v; }
        let forms: Vec<u128> = (0..n).map(|v| 1u128 << v).chain(g.es.iter().map(|&(a, b)| (1u128 << a) | (1u128 << b))).collect();
        let alf = |s: u128| (0..n).filter(|&v| s >> v & 1 == 1 && alv(v)).count() % 2 == 1; let par = |s: u128, b: u128| (s & b).count_ones() % 2 == 1;
        let eqs: Vec<(u128, bool)> = forms.iter().filter(|&&s| !alf(s)).map(|&s| (s, !par(s, beta))).collect();
        let sp = AffineSpace::from_equations(n, &eqs).unwrap().expect("correction system consistent");
        let b = sp.equations().iter().filter(|e| e.1).fold(0u128, |m, e| m | 1u128 << (127 - e.0.leading_zeros())); let fixed = beta ^ b;
        let c2: Vec<u8> = (0..n).map(|v| match (alv(v), fixed >> v & 1 == 1) { (true, false) => 0, (false, true) => 1, (true, true) => 2, _ => 9 }).collect();
        assert!(c2.iter().all(|&c| c < 3) && g.es.iter().all(|&(a, b)| c2[a] != c2[b]));
        println!("  correction: 5 aberrated β-bits repaired by one Gaussian elimination in RustedDuck (rank {}, k_α = {}); corrected certificate verified on G", sp.rank(), sp.dimension()); }
}
