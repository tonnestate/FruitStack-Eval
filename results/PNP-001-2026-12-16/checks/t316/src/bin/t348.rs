// PNP-001 T348 — algebraic echo stream (owner directive 2026-12-04; Claude). Lean: lean/T348_AlgebraicEchoStream.lean.
// Forward contraction stream: sum-product frontier contraction of Z(t) = Σ_{x∈Sol} Π t_{i,x_i} on the exact 2-core
// under the S₃ gauge window. Reverse differentiation stream: one backward sweep over the SAME transitions yields
// ∂Z/∂t_{i,a}|_{t=1} = #{x ∈ Sol : x_i = a} for every (i,a) (T348.echo_deriv), cross-checked by a weight probe
// (t_{i,a} = 2 ⇒ Z = N + N_{i,a}) and by conditional restriction. Witness: reverse walk through the forward tables.
// The stream program (register references, shared step signatures, identity dictionary) is serialized, Brotli-coded,
// decoded, and the DECODED program is executed. RustedDuck unmodified (not called: sum-product over ℕ on colour
// frontiers lies outside its GF(2) kernels). Usage: t348 <graph>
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
/// forward contraction stream; optional weight probe t_{v,a} = m
const BUDGET: usize = 1 << 22; // dynamic register budget per step (sparse support: only proper partial states are stored)
fn forward(prog: &[Step], allowed: &[u8], wt: Option<(usize, u8, u128)>) -> (Vec<Tab>, u64) { let mut tabs: Vec<Tab> = vec![HashMap::from([(vec![], 1u128)])]; let mut ops = 0u64;
    for (v, pos, keep) in prog { let mut nt: Tab = HashMap::new();
        for (st, &val) in tabs.last().unwrap() { for c in 0..3u8 { if allowed[*v] >> c & 1 == 0 { continue; } ops += 1; if pos.iter().any(|&i| st[i] == c) { continue; }
                let mut ns = st.clone(); ns.push(c); let key: Vec<u8> = keep.iter().map(|&i| ns[i]).collect();
                let w = match wt { Some((x, a, m)) if x == *v && a == c => m, _ => 1 }; *nt.entry(key).or_insert(0) += val * w; } }
        if nt.len() > BUDGET { println!("  register budget 2^22 exceeded at step {} of {}: declined", tabs.len(), prog.len()); std::process::exit(0); } tabs.push(nt); } (tabs, ops) }
fn total(tabs: &[Tab]) -> u128 { tabs.last().unwrap().get(&vec![]).copied().unwrap_or(0) }

fn main() {
    let arg = std::env::args().nth(1).expect("graph"); let g = graph(&arg); let n = g.n;
    let mut adj: Vec<HashSet<usize>> = vec![HashSet::new(); n]; for &(a, b) in &g.es { adj[a].insert(b); adj[b].insert(a); }
    let mut alive = vec![true; n]; let mut peel = vec![];
    loop { match (0..n).find(|&v| alive[v] && adj[v].iter().filter(|u| alive[**u]).count() <= 2) { Some(v) => { alive[v] = false; peel.push(v); } None => break } }
    let core: Vec<usize> = (0..n).filter(|&v| alive[v]).collect(); let d = core.len();
    if d == 0 { println!("{}: 2-core empty ⇒ 3-colourable by peeling alone", arg); return; }
    let nb: Vec<Vec<usize>> = (0..n).map(|v| adj[v].iter().filter(|u| alive[**u]).cloned().collect()).collect();
    let (mut done, mut fr, mut width, mut prog) = (vec![false; n], Vec::<usize>::new(), 0usize, Vec::<Step>::new());
    for _ in 0..d { let v = core.iter().cloned().filter(|&v| !done[v]).min_by_key(|&v| fr.iter().filter(|&&u| nb[u].iter().any(|&w| !done[w] && w != v)).count() + nb[v].iter().any(|&w| !done[w]) as usize).unwrap();
        done[v] = true; let pos: Vec<usize> = (0..fr.len()).filter(|&i| nb[v].contains(&fr[i])).collect(); fr.push(v);
        let keep: Vec<usize> = (0..fr.len()).filter(|&i| nb[fr[i]].iter().any(|&w| !done[w])).collect(); fr = keep.iter().map(|&i| fr[i]).collect(); width = width.max(fr.len()); prog.push((v, pos, keep)); }
    println!("{}: n = {}, |E| = {}, 2-core d = {}, frontier width {}", arg, n, g.es.len(), d, width);
    // ---- algebraic dictionary: serialize → Brotli → decode; the DECODED program is executed ----
    let (lit, _) = serialize(&prog, false); let (tok, nsig) = serialize(&prog, true); let (bz, back) = brotli_rt(&tok); assert_eq!(back, tok); let prog = { let p = deserialize(&back); assert_eq!(p, prog); p };
    println!("  stream program: {} steps, {} distinct step signatures (shared DAG nodes); bytes literal {} → shared {} → Brotli {} (dictionary: {} identities) — byte compression only", d, nsig, lit.len(), tok.len(), bz, DICT.len());
    // ---- gauge window + forward stream ----
    let (ga, gb) = *g.es.iter().find(|&&(a, b)| alive[a] && alive[b]).unwrap(); let mut allowed = vec![7u8; n]; allowed[ga] = 1; allowed[gb] = 2;
    let (tabs, ops_f) = forward(&prog, &allowed, None); let nn = total(&tabs);
    let (regs, maxreg) = (tabs.iter().map(|t| t.len()).sum::<usize>(), tabs.iter().map(|t| t.len()).max().unwrap());
    println!("  forward stream: N = {} gauged core colourings (N₀(core) = 6N); {} operations; registers: {} total, max {} per step (dense bound 3^w = 3^{})", nn, ops_f, regs, maxreg, width);
    if nn == 0 { println!("  ⇒ NOT 3-colourable (∃ as aggregation: count = 0, T348.exists_agg); every echo vanishes"); return; }
    // ---- reverse differentiation stream: all marginals in one sweep ----
    let mut b: Tab = HashMap::from([(vec![], 1u128)]); let mut marg = vec![[0u128; 3]; n]; let mut ops_r = 0u64;
    for k in (0..d).rev() { let (v, pos, keep) = &prog[k]; let mut nbk: Tab = HashMap::new();
        for (st, &f) in &tabs[k] { let mut acc = 0u128; for c in 0..3u8 { if allowed[*v] >> c & 1 == 0 { continue; } ops_r += 1; if pos.iter().any(|&i| st[i] == c) { continue; }
                let mut ns = st.clone(); ns.push(c); let key: Vec<u8> = keep.iter().map(|&i| ns[i]).collect();
                if let Some(&bv) = b.get(&key) { acc += bv; marg[*v][c as usize] += f * bv; } } nbk.insert(st.clone(), acc); } b = nbk; }
    assert_eq!(b[&vec![]], nn, "reverse stream reproduces Z"); for &v in &core { assert_eq!(marg[v].iter().sum::<u128>(), nn, "T348.marginal_sum"); }
    let frozen = core.iter().filter(|&&v| marg[v].iter().filter(|&&m| m > 0).count() == 1).count();
    println!("  reverse stream (echo): {} operations (ratio {:.2} to forward); all {} derivatives ∂Z/∂t_(i,a)|_(t=1) obtained; Σ_a = N on every vertex; {} of {} core vertices frozen (one colour carries all solutions)", ops_r, ops_r as f64 / ops_f as f64, 3 * d, frozen, d);
    // ---- echo law checks on the weakest nonzero mode ----
    if let Some((v, a, m)) = core.iter().flat_map(|&v| (0..3u8).map(move |a| (v, a))).map(|(v, a)| (v, a, marg[v][a as usize])).filter(|&(_, _, m)| m > 0 && m < nn).min_by_key(|&(_, _, m)| m) {
        let z2 = total(&forward(&prog, &allowed, Some((v, a, 2))).0); assert_eq!(z2, nn + m, "T348.echo_affine: Z(t_(v,a) = 2) = N + N_(v,a)");
        let mut al2 = allowed.clone(); al2[v] = 1 << a; let zr = total(&forward(&prog, &al2, None).0); assert_eq!(zr, m, "conditional restriction = echo");
        println!("  weakest nonzero mode: vertex {} colour {} carries {} of {} solutions; probe Z(t=2) − Z(1) = {} and conditional restriction = {} both equal the echo", v, a, m, nn, z2 - nn, zr);
    } else { println!("  every nonzero mode carries all N solutions (all core vertices frozen under the gauge)"); }
    // ---- witness: reverse walk through the forward registers ----
    let mut col = vec![u8::MAX; n]; let mut cur: Vec<u8> = vec![];
    for k in (0..d).rev() { let (v, pos, keep) = &prog[k]; let mut found = false;
        'f: for st in tabs[k].keys() { for c in 0..3u8 { if allowed[*v] >> c & 1 == 0 || pos.iter().any(|&i| st[i] == c) { continue; }
                let mut ns = st.clone(); ns.push(c); if keep.iter().map(|&i| ns[i]).collect::<Vec<u8>>() == cur { col[*v] = c; cur = st.clone(); found = true; break 'f; } } }
        assert!(found, "reverse register"); }
    for &v in peel.iter().rev() { col[v] = (0..3u8).find(|&c| adj[v].iter().all(|&u| col[u] != c)).unwrap(); }
    assert!(g.es.iter().all(|&(a, b)| col[a] != col[b]) && col.iter().all(|&c| c < 3));
    println!("  decoder: witness from the reverse stream + peel reinsertion verified on G (proper 3-colouring)");
}
