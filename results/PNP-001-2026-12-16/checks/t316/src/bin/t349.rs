// PNP-001 T349 — asynchronous bidirectional algebraic streaming (owner directive 2026-12-04; Claude).
// Lean: lean/T349_AsynchronousSaturation.lean (Δ(AB) identity; soundness, order independence, termination of
// asynchronous saturation; parallel rounds ≥ W/p).
// One architecture: peel → S₃ gauge → Brotli-coded stream program (decoded program is executed) →
// asynchronous saturation of colour domains (differential: only changes are propagated; two schedules, same fixed point)
// → demand-driven bidirectional stream: a register R_(k,state) = Future("steps k.. can be completed from this frontier
// state") is evaluated only when the backward reconstruction requests it; failed registers are learned conflicts
// (never recomputed) → witness along the request path → peel reinsertion → β recomputed from α through RustedDuck's
// AffineSpace (T331/T344 affine reconstruction; rev 3c6ae53 unmodified). Usage: t349 <graph>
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
use rustedduck::gf2::mobius::AffineSpace;
use std::collections::VecDeque;

const WORK: u64 = 1 << 24; // request budget
struct Ctx<'a> { prog: &'a [Step], frs: &'a [Vec<usize>], nb: &'a [Vec<usize>], pruned: u64, failed: HashSet<(u32, Vec<u8>)>, evals: u64, hits: u64, col: Vec<u8>, over: bool }
/// Future R_(k,st): can steps k.. be completed from frontier state st?  Evaluated on demand, failures memoised.
fn request(x: &mut Ctx, k: usize, st: &[u8], dom: &[u8]) -> bool {
    if k == x.prog.len() { return true; } if x.evals > WORK { x.over = true; return false; }
    let (v, pos, keep) = &x.prog[k];
    for c in 0..3u8 { if dom[*v] >> c & 1 == 0 { continue; } x.evals += 1; if pos.iter().any(|&i| st[i] == c) { continue; }
        let key: Vec<u8> = keep.iter().map(|&i| if i < st.len() { st[i] } else { c }).collect();
        if x.failed.contains(&(k as u32 + 1, key.clone())) { x.hits += 1; continue; }
        // recombination: saturate the domains under the requested frontier state (a function of the register only ⇒ memo stays sound)
        let mut s2 = dom.to_vec(); s2[*v] = 1 << c; for (i, &u) in x.frs[k + 1].iter().enumerate() { s2[u] = 1 << key[i]; }
        let (d2, _, _) = saturate(s2.len(), x.nb, &s2, true);
        if d2[*v] == 0 { x.pruned += 1; x.failed.insert((k as u32 + 1, key)); continue; }
        if request(x, k + 1, &key, &d2) { x.col[*v] = c; return true; } if x.over { return false; } }
    x.failed.insert((k as u32, st.to_vec())); false }
/// asynchronous saturation of domains under a schedule (fifo / lifo worklist); returns (domains, changing steps, operator applications)
fn saturate(n: usize, nb: &[Vec<usize>], start: &[u8], fifo: bool) -> (Vec<u8>, usize, usize) { let mut dom = start.to_vec(); let mut wl: VecDeque<usize> = (0..n).filter(|&v| dom[v].count_ones() == 1).collect(); let (mut ch, mut ap) = (0, 0);
    while let Some(u) = if fifo { wl.pop_front() } else { wl.pop_back() } { if dom[u].count_ones() != 1 { continue; }
        for &v in &nb[u] { ap += 1; let nd = dom[v] & !dom[u]; if nd != dom[v] { dom[v] = nd; ch += 1; if nd == 0 { for x in dom.iter_mut() { *x = 0; } return (dom, ch, ap); } // ⊥ is absorbing: keeps the operators monotone (T349.order_independent needs it)
            if nd.count_ones() == 1 { wl.push_back(v); } } } }   // Δ only: a vertex re-enters the worklist when its domain changed to a singleton
    (dom, ch, ap) }

fn main() {
    let arg = std::env::args().nth(1).expect("graph"); let g = graph(&arg); let n = g.n;
    let mut adj: Vec<HashSet<usize>> = vec![HashSet::new(); n]; for &(a, b) in &g.es { adj[a].insert(b); adj[b].insert(a); }
    let mut alive = vec![true; n]; let mut peel = vec![];
    loop { match (0..n).find(|&v| alive[v] && adj[v].iter().filter(|u| alive[**u]).count() <= 2) { Some(v) => { alive[v] = false; peel.push(v); } None => break } }
    let core: Vec<usize> = (0..n).filter(|&v| alive[v]).collect(); let d = core.len();
    if d == 0 { println!("{}: 2-core empty ⇒ 3-colourable by peeling alone", arg); return; }
    let nb: Vec<Vec<usize>> = (0..n).map(|v| if alive[v] { adj[v].iter().filter(|u| alive[**u]).cloned().collect() } else { vec![] }).collect();
    let (mut done, mut fr, mut width, mut prog) = (vec![false; n], Vec::<usize>::new(), 0usize, Vec::<Step>::new()); let mut frs: Vec<Vec<usize>> = vec![];
    for _ in 0..d { let v = core.iter().cloned().filter(|&v| !done[v]).min_by_key(|&v| fr.iter().filter(|&&u| nb[u].iter().any(|&w| !done[w] && w != v)).count() + nb[v].iter().any(|&w| !done[w]) as usize).unwrap();
        done[v] = true; frs.push(fr.clone()); let pos: Vec<usize> = (0..fr.len()).filter(|&i| nb[v].contains(&fr[i])).collect(); fr.push(v);
        let keep: Vec<usize> = (0..fr.len()).filter(|&i| nb[fr[i]].iter().any(|&w| !done[w])).collect(); fr = keep.iter().map(|&i| fr[i]).collect(); width = width.max(fr.len()); prog.push((v, pos, keep)); } frs.push(fr.clone());
    println!("{}: n = {}, |E| = {}, 2-core d = {}, frontier width {}", arg, n, g.es.len(), d, width);
    let (tok, nsig) = serialize(&prog, true); let (bz, back) = brotli_rt(&tok); assert_eq!(back, tok); let prog = { let p = deserialize(&back); assert_eq!(p, prog); p };
    println!("  encoding: stream program {} steps / {} signatures, {} B tokens → {} B Brotli (communication cost; decoded program executed)", d, nsig, tok.len(), bz);
    // ---- gauge + asynchronous saturation under two schedules ----
    let (ga, gb) = *g.es.iter().find(|&&(a, b)| alive[a] && alive[b]).unwrap(); let mut start = vec![7u8; n]; start[ga] = 1; start[gb] = 2;
    let (dom, ch1, ap1) = saturate(n, &nb, &start, true); let (dom2, ch2, ap2) = saturate(n, &nb, &start, false);
    assert_eq!(dom, dom2, "T349.order_independent"); let mu: usize = core.iter().map(|&v| start[v].count_ones() as usize).sum(); assert!(ch1 <= mu && ch2 <= mu, "T349.termination");
    println!("  saturation: FIFO {} changes / {} applications, LIFO {} / {}; identical fixed point (order independence); bound μ = {}; {} of {} core domains reduced, {} singletons", ch1, ap1, ch2, ap2, mu,
        core.iter().filter(|&&v| dom[v] != 7).count(), d, core.iter().filter(|&&v| dom[v].count_ones() == 1).count());
    if core.iter().any(|&v| dom[v] == 0) { println!("  ⇒ NOT 3-colourable: saturation emptied a domain (sound by T349.sound)"); return; }
    // ---- demand-driven bidirectional stream ----
    let mut x = Ctx { prog: &prog, frs: &frs, nb: &nb, pruned: 0, failed: HashSet::new(), evals: 0, hits: 0, col: vec![u8::MAX; n], over: false };
    let ok = request(&mut x, 0, &[], &dom);
    let dense: f64 = (0..d).map(|_| 3f64.powi(width as i32)).sum();
    println!("  demand stream: {} forward evaluations triggered by backward requests; {} registers materialised as learned conflicts ({} reuses, {} by saturation under the requested state); critical path {} steps; dense register bound d·3^w ≈ 2^{:.1}", x.evals, x.failed.len(), x.hits, x.pruned, d, dense.log2());
    if x.over { println!("  request budget 2^24 exceeded: declined (undecided)"); return; }
    if !ok { println!("  ⇒ NOT 3-colourable: the root register failed after exhausting every requested register"); return; }
    let mut col = x.col.clone(); for &v in peel.iter().rev() { col[v] = (0..3u8).find(|&c| adj[v].iter().all(|&u| col[u] != c)).unwrap(); }
    assert!(g.es.iter().all(|&(a, b)| col[a] != col[b]) && col.iter().all(|&c| c < 3));
    // ---- affine reconstruction through RustedDuck: β recomputed from α ----
    if n <= 128 { let al = |v: usize| col[v] != 1; let mut eqs: Vec<(u128, bool)> = vec![];
        for v in 0..n { if !al(v) { eqs.push((1u128 << v, true)); } } for &(a, b) in &g.es { if al(a) == al(b) { eqs.push(((1u128 << a) | (1u128 << b), true)); } }
        let sp = AffineSpace::from_equations(n, &eqs).unwrap().expect("β-system consistent (T331.beta_elimination)");
        println!("  decoder: witness verified on G; β recomputed from α by RustedDuck AffineSpace: rank {}, latent dimension k_α = {} (fibre 2^{})", sp.rank(), sp.dimension(), sp.dimension());
    } else { println!("  decoder: witness verified on G"); }
}
