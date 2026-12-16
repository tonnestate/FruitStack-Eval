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
use std::collections::{HashMap, HashSet, VecDeque};

/// PNP-001 T353: locally certified merges (Lean: T353.certified_relation, certified_merge, local_refutation).
struct St { n: usize, adj: Vec<Vec<bool>>, alive: Vec<bool>, stamp: Vec<u64>, t: u64 }
enum Inv { Peel(usize, Vec<usize>), Merge(usize, usize) }
impl St {
    fn nb(&self, v: usize) -> Vec<usize> { (0..self.n).filter(|&x| self.adj[v][x]).collect() }
    fn touch(&mut self, v: usize) { self.t += 1; self.stamp[v] = self.t; }
    fn link(&mut self, a: usize, b: usize) { if !self.adj[a][b] { self.adj[a][b] = true; self.adj[b][a] = true; self.touch(a); self.touch(b); } }
    fn kill(&mut self, v: usize) { for x in self.nb(v) { self.adj[v][x] = false; self.adj[x][v] = false; self.touch(x); } self.alive[v] = false; }
    fn girth(&self) -> usize { let mut g = usize::MAX; for s in (0..self.n).filter(|&s| self.alive[s]) { let mut d = vec![usize::MAX; self.n]; let mut par = vec![usize::MAX; self.n]; d[s] = 0;
        let mut q = VecDeque::from([s]); while let Some(x) = q.pop_front() { for y in self.nb(x) { if d[y] == usize::MAX { d[y] = d[x] + 1; par[y] = x; q.push_back(y); } else if par[x] != y { g = g.min(d[x] + d[y] + 1); } } } } g }
}
/// all proper colourings of G[W] (first vertex fixed to colour 0, a boundary vertex if one exists):
/// returns (no colouring, every boundary pattern realised with c(u) = c(v), every pattern realised with c(u) != c(v))
fn test(s: &St, w: &[usize], u: usize, v: usize, work: &mut u64) -> (bool, bool, bool) {
    let inw = |x: usize| w.contains(&x);
    let bd = |x: usize| (0..s.n).any(|y| s.adj[x][y] && !inw(y));
    let mut ord: Vec<usize> = w.iter().copied().filter(|&x| bd(x)).collect(); let nbd = ord.len(); ord.extend(w.iter().copied().filter(|&x| !bd(x)));
    let m = ord.len(); let (iu, iv) = (ord.iter().position(|&x| x == u).unwrap(), ord.iter().position(|&x| x == v).unwrap());
    let back: Vec<Vec<usize>> = (0..m).map(|i| (0..i).filter(|&j| s.adj[ord[i]][ord[j]]).collect()).collect();
    let (mut all, mut eq, mut ne) = (HashSet::new(), HashSet::new(), HashSet::new()); let mut col = vec![0u8; m]; let mut i = 0usize; let mut next = vec![0u8; m + 1];
    loop { // iterative backtracking
        if i == m { let key = (0..nbd).fold(0u64, |k, j| k << 2 | col[j] as u64); all.insert(key); if col[iu] == col[iv] { eq.insert(key); } else { ne.insert(key); } if i == 0 { break } i -= 1; continue }
        let lim = if i == 0 { 1 } else { 3 }; let mut placed = false;
        while next[i] < lim { let c = next[i]; next[i] += 1; *work += 1; if back[i].iter().all(|&j| col[j] != c) { col[i] = c; placed = true; break } }
        if placed { i += 1; next[i] = 0; } else { if i == 0 { break } i -= 1; } }
    (all.is_empty(), eq.len() == all.len(), ne.len() == all.len())
}
/// closure search on the kernel (plain backtracking, fewest-colours-first); not part of the elimination effect
fn close(s: &St, c: &mut Vec<u8>, budget: &mut u64) -> Option<bool> {
    let pick = (0..s.n).filter(|&v| s.alive[v] && c[v] == 3).map(|v| { let mut used = [false; 3]; for x in s.nb(v) { if c[x] < 3 { used[c[x] as usize] = true; } } (used.iter().filter(|&&b| !b).count(), v, used) }).min_by_key(|t| t.0);
    let Some((_, v, used)) = pick else { return Some(true) };
    for k in 0..3u8 { if !used[k as usize] { if *budget == 0 { return None } *budget -= 1; c[v] = k; match close(s, c, budget) { Some(true) => return Some(true), None => return None, _ => {} } } } c[v] = 3; Some(false)
}
const CAP: usize = 13;
fn main() {
    let arg = std::env::args().nth(1).unwrap();
    let g = if let Some(r) = arg.strip_prefix("rand:") { let p: Vec<u64> = r.split(':').map(|x| x.parse().unwrap()).collect(); let (n, mut sd) = (p[0] as usize, p[2]); let mut es = vec![]; let mut set = HashSet::new();
        while es.len() < n * p[1] as usize / 20 { sd = sd.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let a = (sd >> 33) as usize % n; sd = sd.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let b = (sd >> 33) as usize % n;
            if a != b && set.insert((a.min(b), a.max(b))) { es.push((a, b)); } } norm(n, es) } else { graph(&arg) };
    let n = g.n; let mut s = St { n, adj: vec![vec![false; n]; n], alive: vec![true; n], stamp: vec![0; n], t: 0 }; for &(a, b) in &g.es { s.adj[a][b] = true; s.adj[b][a] = true; }
    let g0 = s.girth(); let mut log: Vec<Inv> = vec![]; let (mut peeled, mut merges, mut edges, mut tests, mut skipped, mut work) = (0usize, [0usize; 3], [0usize; 3], 0u64, 0u64, 0u64);
    let mut neg: HashMap<(usize, usize, u8), u64> = HashMap::new(); let mut refuted: Option<Vec<usize>> = None;
    'outer: loop {
        loop { let Some(v) = (0..n).find(|&v| s.alive[v] && s.nb(v).len() <= 2) else { break }; log.push(Inv::Peel(v, s.nb(v))); s.kill(v); peeled += 1; }
        for lvl in 1..=2u8 { for u in 0..n { if !s.alive[u] { continue } for v in u + 1..n { if !s.alive[v] || s.adj[u][v] { continue }
            let common: Vec<usize> = (0..n).filter(|&x| s.adj[u][x] && s.adj[v][x]).collect(); if common.is_empty() { continue }
            let mut w: Vec<usize> = vec![u, v]; let mut add = |w: &mut Vec<usize>, x: usize| if !w.contains(&x) { w.push(x) };
            for x in s.nb(u) { add(&mut w, x) } for x in s.nb(v) { add(&mut w, x) } let l1 = w.len(); if lvl == 2 { for &c in &common { for x in s.nb(c) { add(&mut w, x) } } if w.len() == l1 { continue } }
            if w.len() > CAP { skipped += 1; continue }
            if let Some(&t0) = neg.get(&(u, v, lvl)) { if w.iter().all(|&x| s.stamp[x] <= t0) { continue } }
            tests += 1; let (empty, mg, ed) = test(&s, &w, u, v, &mut work);
            if empty { refuted = Some(w); break 'outer }
            if mg { log.push(Inv::Merge(u, v)); for x in s.nb(u) { s.link(v, x); } s.kill(u); merges[lvl as usize] += 1; continue 'outer }
            if ed { s.link(u, v); edges[lvl as usize] += 1; continue 'outer }
            neg.insert((u, v, lvl), s.t); } } }
        break }
    let k: Vec<usize> = (0..n).filter(|&v| s.alive[v]).collect(); let ke: usize = k.iter().map(|&v| s.nb(v).len()).sum::<usize>() / 2; let gk = s.girth();
    let tri = k.iter().map(|&a| s.nb(a).iter().filter(|&&b| b > a).map(|&b| s.nb(b).iter().filter(|&&c| c > b && s.adj[a][c]).count()).sum::<usize>()).sum::<usize>();
    println!("{arg}: n = {n}, |E| = {}, girth {}", g.es.len(), if g0 == usize::MAX { "∞".into() } else { g0.to_string() });
    println!("  certified transformations (Φ = |V|, each merge −1): {peeled} peeled; merges {} (W = N[u]∪N[v]) + {} (W also ∪N(common)); certified edges {} + {}; {tests} local certificates checked ({work} colouring nodes), {skipped} pairs skipped (|W| > {CAP})", merges[1], merges[2], edges[1], edges[2]);
    println!("  kernel: {} vertices, {ke} edges, girth {}, {tri} triangles ⇒ {:.1} of {:.1} candidate bits eliminated without evaluating a candidate", k.len(), if gk == usize::MAX { "∞".into() } else { gk.to_string() }, (n - k.len()) as f64 * 3f64.log2(), n as f64 * 3f64.log2());
    let mut c = vec![3u8; n]; let mut budget = 1u64 << 26;
    let res = if refuted.is_some() { Some(false) } else { close(&s, &mut c, &mut budget) }; let used = (1u64 << 26) - budget;
    match res {
        None => println!("  ⇒ kernel UNDECIDED by the closure search (budget 2^26); no statement about G"),
        Some(false) => match &refuted { Some(w) => println!("  ⇒ NOT 3-colourable: local refutation, G'[W] with |W| = {} has no proper colouring (T353.local_refutation through the certified equivalences)", w.len()),
            None => println!("  ⇒ NOT 3-colourable: kernel refuted by exhaustive closure search ({used} nodes); the transformations are equivalences") },
        Some(true) => { for inv in log.iter().rev() { match inv { Inv::Merge(u, v) => c[*u] = c[*v], Inv::Peel(v, ns) => c[*v] = (0..3u8).find(|k| ns.iter().all(|&x| c[x] != *k)).unwrap() } }
            assert!(c.iter().all(|&x| x < 3) && g.es.iter().all(|&(a, b)| c[a] != c[b]), "decode");
            println!("  ⇒ 3-colourable: kernel closed with {used} search nodes{}; Decode replays {} inverse instructions; certificate verified on G", if k.is_empty() { " (kernel empty: decided by transformations alone)" } else { "" }, log.len()) } }
}
