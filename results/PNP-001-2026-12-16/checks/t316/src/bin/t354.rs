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
/// T354: sound propagation = unit propagation + parity components (T351.both_parities_force); false = refuted
fn prop(nb: &[Vec<usize>], d: &mut [u8], props: &mut u64) -> bool { *props += 1; let n = d.len(); loop { let mut ch = false;
    loop { let mut c2 = false; for v in 0..n { if d[v].count_ones() == 1 { for &x in &nb[v] { if d[x] & d[v] != 0 { d[x] &= !d[v]; if d[x] == 0 { return false } c2 = true; } } } } if !c2 { break } ch = true; }
    for mask in [3u8, 5, 6] { let mut comp = vec![usize::MAX; n]; let mut par = vec![0u8; n]; let mut nc = 0;
        for s in 0..n { if d[s] != mask || comp[s] != usize::MAX { continue } comp[s] = nc; let mut st = vec![s]; while let Some(x) = st.pop() { for &y in &nb[x] { if d[y] != mask { continue }
            if comp[y] == usize::MAX { comp[y] = nc; par[y] = par[x] ^ 1; st.push(y); } else if par[y] == par[x] { return false } } } nc += 1; }
        if nc == 0 { continue } let mut seen = vec![0u8; nc];
        for x in 0..n { if d[x] == mask || d[x] & mask == 0 || nb[x].is_empty() { continue } let mut hit = vec![]; let mut both = false;
            for &y in &nb[x] { if d[y] == mask { let c = comp[y]; if seen[c] == 0 { hit.push(c); } seen[c] |= 1 << par[y]; if seen[c] == 3 { both = true; } } } for c in hit { seen[c] = 0; }
            if both { d[x] &= !mask; if d[x] == 0 { return false } ch = true; } } }
    if !ch { return true } } }
fn main() {
    let arg = std::env::args().nth(1).unwrap();
    let g = if let Some(r) = arg.strip_prefix("rand:") { let p: Vec<u64> = r.split(':').map(|x| x.parse().unwrap()).collect(); let (n, mut sd) = (p[0] as usize, p[2]); let mut es = vec![]; let mut set = HashSet::new();
        while es.len() < n * p[1] as usize / 20 { sd = sd.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let a = (sd >> 33) as usize % n; sd = sd.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let b = (sd >> 33) as usize % n;
            if a != b && set.insert((a.min(b), a.max(b))) { es.push((a, b)); } } norm(n, es) } else { graph(&arg) };
    let n = g.n; let mut s = St { n, adj: vec![vec![false; n]; n], alive: vec![true; n], stamp: vec![0; n], t: 0 }; for &(a, b) in &g.es { s.adj[a][b] = true; s.adj[b][a] = true; }
    let mut log: Vec<Inv> = vec![]; let (mut peeled, mut pm, mut pe, mut lm, mut le, mut rounds, mut props, mut tests, mut work) = (0usize, 0usize, 0usize, 0usize, 0usize, 0usize, 0u64, 0u64, 0u64);
    let mut neg: HashMap<(usize, usize, u8), u64> = HashMap::new(); let mut refuted: Option<String> = None; let mut to: Vec<usize> = (0..n).collect();
    'outer: loop {
        loop { let Some(v) = (0..n).find(|&v| s.alive[v] && s.nb(v).len() <= 2) else { break }; log.push(Inv::Peel(v, s.nb(v))); s.kill(v); peeled += 1; }
        let al: Vec<usize> = (0..n).filter(|&v| s.alive[v]).collect(); if al.is_empty() { break }
        // gauged probing round
        rounds += 1; let nb: Vec<Vec<usize>> = (0..n).map(|v| s.nb(v)).collect();
        let a = *al.iter().max_by_key(|&&v| nb[v].len()).unwrap(); let b = *nb[a].iter().max_by_key(|&&v| nb[v].len()).unwrap(); let t = nb[a].iter().copied().find(|&x| s.adj[b][x]);
        let mut base = vec![7u8; n]; base[a] = 1; base[b] = 2; if let Some(t) = t { base[t] = 4; }
        if !prop(&nb, &mut base, &mut props) { refuted = Some("gauged propagation refutes the kernel (T354.gauged)".into()); break }
        let mut eqs: Vec<(usize, usize)> = vec![]; let mut nes: Vec<(usize, usize)> = vec![];
        for &u in &al { if base[u].count_ones() == 1 { continue } let mut res: Vec<(u8, Vec<u8>)> = vec![];
            for k in 0..3u8 { if base[u] >> k & 1 == 0 { continue } let mut d = base.clone(); d[u] = 1 << k; if prop(&nb, &mut d, &mut props) { res.push((1 << k, d)); } else { base[u] &= !(1 << k); } }
            if res.is_empty() { refuted = Some(format!("complete case split on one register refuted (T354.split_refutation), round {rounds}")); break 'outer }
            if res.len() < 3 && !prop(&nb, &mut base, &mut props) { refuted = Some("gauged propagation refutes the kernel after a failed case".into()); break 'outer }
            for &v in &al { if v == u || s.adj[u][v] { continue } if res.iter().all(|(m, d)| d[v] == *m) { eqs.push((u, v)); } else if res.iter().all(|(m, d)| d[v] & *m == 0) { nes.push((u, v)); } } }
        let anchors = [Some(a), Some(b), t]; let mut third: Option<usize> = t;
        for &u in &al { for k in 0..3 { if base[u] == 1 << k { match anchors[k] { Some(x) if x != u => eqs.push((u, x)), None => { if let Some(z) = third { eqs.push((u, z)); } else { third = Some(u); } } _ => {} } }
            else if base[u] >> k & 1 == 0 { if let Some(x) = anchors[k] { if x != u && !s.adj[u][x] { nes.push((u, x)); } } } } }
        let find = |s: &St, to: &Vec<usize>, mut x: usize| { while !s.alive[x] { x = to[x]; } x }; let mut done = 0;
        for &(u, v) in &eqs { let (ru, rv) = (find(&s, &to, u), find(&s, &to, v)); if ru == rv { continue }
            if s.adj[ru][rv] { refuted = Some("two registers forced equal are adjacent (T354.forced_conflict)".into()); break 'outer }
            log.push(Inv::Merge(ru, rv)); for x in s.nb(ru) { s.link(rv, x); } s.kill(ru); to[ru] = rv; pm += 1; done += 1; }
        if done > 0 { continue }
        for &(u, v) in &nes { if !s.adj[u][v] { s.link(u, v); pe += 1; done += 1; } }
        if done > 0 { continue }
        // local certificates (T353)
        for lvl in 1..=2u8 { for u in 0..n { if !s.alive[u] { continue } for v in u + 1..n { if !s.alive[v] || s.adj[u][v] { continue }
            let common: Vec<usize> = (0..n).filter(|&x| s.adj[u][x] && s.adj[v][x]).collect(); if common.is_empty() { continue }
            let mut w: Vec<usize> = vec![u, v]; let add = |w: &mut Vec<usize>, x: usize| if !w.contains(&x) { w.push(x) };
            for x in s.nb(u) { add(&mut w, x) } for x in s.nb(v) { add(&mut w, x) } let l1 = w.len(); if lvl == 2 { for &c in &common { for x in s.nb(c) { add(&mut w, x) } } if w.len() == l1 { continue } }
            if w.len() > CAP { continue }
            if let Some(&t0) = neg.get(&(u, v, lvl)) { if w.iter().all(|&x| s.stamp[x] <= t0) { continue } }
            tests += 1; let (empty, mg, ed) = test(&s, &w, u, v, &mut work);
            if empty { refuted = Some("local refutation (T353.local_refutation)".into()); break 'outer }
            if mg { log.push(Inv::Merge(u, v)); for x in s.nb(u) { s.link(v, x); } s.kill(u); to[u] = v; lm += 1; continue 'outer }
            if ed { s.link(u, v); le += 1; continue 'outer }
            neg.insert((u, v, lvl), s.t); } } }
        break }
    let k: Vec<usize> = (0..n).filter(|&v| s.alive[v]).collect(); let ke: usize = k.iter().map(|&v| s.nb(v).len()).sum::<usize>() / 2;
    println!("{arg}: n = {n}, |E| = {}", g.es.len());
    println!("  transformations: {peeled} peeled; probing: {pm} merges, {pe} edges in {rounds} rounds ({props} propagations); local certificates: {lm} merges, {le} edges ({tests} checked, {work} colouring nodes)");
    println!("  kernel: {} vertices, {ke} edges ⇒ {:.1} of {:.1} candidate bits eliminated by exact transformations", k.len(), (n - k.len()) as f64 * 3f64.log2(), n as f64 * 3f64.log2());
    let mut c = vec![3u8; n]; let mut budget = 1u64 << 26; let res = if refuted.is_some() { Some(false) } else { close(&s, &mut c, &mut budget) }; let used = (1u64 << 26) - budget;
    match res {
        None => println!("  ⇒ kernel UNDECIDED by the closure search (budget 2^26); no statement about G"),
        Some(false) => match &refuted { Some(w) => println!("  ⇒ NOT 3-colourable: {w}; all transformations are equivalences"), None => println!("  ⇒ NOT 3-colourable: kernel refuted by exhaustive closure search ({used} nodes)") },
        Some(true) => { for inv in log.iter().rev() { match inv { Inv::Merge(u, v) => c[*u] = c[*v], Inv::Peel(v, ns) => c[*v] = (0..3u8).find(|k| ns.iter().all(|&x| c[x] != *k)).unwrap() } }
            assert!(c.iter().all(|&x| x < 3) && g.es.iter().all(|&(a, b)| c[a] != c[b]), "decode");
            println!("  ⇒ 3-colourable: closure search used {used} nodes{}; Decode replays {} inverse instructions; certificate verified on G", if used as usize <= k.len() { " (no backtracking)" } else { "" }, log.len()) } }
}
