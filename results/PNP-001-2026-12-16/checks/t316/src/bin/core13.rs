// PNP-001 SAC-counterexample analysis (Claude, 2026-12-05). core13 <cnf> <outprefix>
// 1) deletion-based MINIMAL unsatisfiable core (every clause necessary) via exact DPLL (exact-one propagation);
// 2) structure: #clauses, #vars, variable degrees, Berge girth (shortest cycle in var–clause incidence graph / 2),
//    consistency of H y = 1 over F3 and over Q (rank), excess = m - n_core;
// 3) refutation-tree certificate of the core: lines "B v" (branch v=1 then v=0), "L" (leaf: propagation conflict). Pre-order.
type T = [usize; 3];
fn prop(h: &[T], v: &mut Vec<i8>) -> bool { loop { let mut ch = false;
    for t in h { let ones = t.iter().filter(|&&i| v[i] == 1).count(); let fr: Vec<usize> = t.iter().copied().filter(|&i| v[i] < 0).collect();
        if ones > 1 || (ones == 0 && fr.is_empty()) { return false; }
        if ones == 1 { for &i in &fr { v[i] = 0; ch = true; } } else if fr.len() == 1 { v[fr[0]] = 1; ch = true; } }
    if !ch { return true; } } }
fn sat(h: &[T], occ: &[usize], v: &mut Vec<i8>, tree: &mut Option<&mut Vec<String>>) -> bool {
    if !prop(h, v) { if let Some(t) = tree { t.push("L".into()); } return false; }
    let Some(j) = (0..v.len()).filter(|&j| v[j] < 0 && occ[j] > 0).max_by_key(|&j| occ[j]) else { return true };
    if let Some(t) = tree { t.push(format!("B {j}")); }
    for b in [1i8, 0] { let mut w = v.clone(); w[j] = b; if sat(h, occ, &mut w, tree) { *v = w; return true; } }
    false }
fn solve(h: &[T], n: usize) -> bool { let mut occ = vec![0; n]; for t in h { for &i in t { occ[i] += 1; } } sat(h, &occ, &mut vec![-1; n], &mut None) }
fn rank_mod(rows: &mut Vec<Vec<i64>>, p: i64) -> (usize, bool) { // rows with rhs last; returns (rank, consistent)
    let w = rows[0].len() - 1; let mut r = 0;
    for c in 0..w { let Some(k) = (r..rows.len()).find(|&k| rows[k][c].rem_euclid(p) != 0) else { continue }; rows.swap(r, k);
        let inv = (1..p).find(|x| (x * rows[r][c]).rem_euclid(p) == 1).unwrap(); for x in rows[r].iter_mut() { *x = (*x * inv).rem_euclid(p); }
        for k in 0..rows.len() { if k != r && rows[k][c].rem_euclid(p) != 0 { let f = rows[k][c]; for t in 0..=w { rows[k][t] = (rows[k][t] - f * rows[r][t]).rem_euclid(p); } } } r += 1; }
    (r, rows[r..].iter().all(|x| x[w].rem_euclid(p) == 0)) }
fn main() {
    let a: Vec<String> = std::env::args().collect();
    let h0: Vec<T> = std::fs::read_to_string(&a[1]).unwrap().lines().filter(|l| !l.trim().is_empty())
        .map(|l| { let x: Vec<usize> = l.split_whitespace().map(|s| s.parse().unwrap()).collect(); [x[0], x[1], x[2]] }).collect();
    let n = h0.iter().flatten().max().unwrap() + 1;
    assert!(!solve(&h0, n), "instance is SAT");
    let mut core = h0.clone(); let mut i = 0;
    while i < core.len() { let mut t = core.clone(); t.remove(i); if !solve(&t, n) { core = t; } else { i += 1; } }
    for i in 0..core.len() { let mut t = core.clone(); t.remove(i); assert!(solve(&t, n), "core not minimal"); }
    let vars: Vec<usize> = { let mut s: Vec<usize> = core.iter().flatten().copied().collect(); s.sort(); s.dedup(); s };
    let mut deg = vec![0usize; n]; for t in &core { for &x in t { deg[x] += 1; } }
    let mut dh = std::collections::BTreeMap::new(); for &x in &vars { *dh.entry(deg[x]).or_insert(0) += 1; }
    // Berge girth: BFS in bipartite incidence graph (vars 0..n, clauses n..n+m)
    let m = core.len(); let mut adj = vec![vec![]; n + m]; for (c, t) in core.iter().enumerate() { for &x in t { adj[x].push(n + c); adj[n + c].push(x); } }
    let mut girth = usize::MAX;
    for s in 0..n + m { if adj[s].is_empty() { continue; } let mut d = vec![usize::MAX; n + m]; let mut par = vec![usize::MAX; n + m]; d[s] = 0; let mut q = std::collections::VecDeque::from([s]);
        while let Some(u) = q.pop_front() { for &w in &adj[u] { if d[w] == usize::MAX { d[w] = d[u] + 1; par[w] = u; q.push_back(w); } else if par[u] != w { girth = girth.min(d[u] + d[w] + 1); } } } }
    let mk = || -> Vec<Vec<i64>> { core.iter().map(|t| { let mut r = vec![0i64; vars.len() + 1]; for &x in t { r[vars.binary_search(&x).unwrap()] += 1; } r[vars.len()] = 1; r }).collect() };
    let (r3, c3) = rank_mod(&mut mk(), 3); let (rq, cq) = rank_mod(&mut mk(), 1_000_000_007);
    let mut tree = vec![]; let mut occ = vec![0; n]; for t in &core { for &x in t { occ[x] += 1; } }
    assert!(!sat(&core, &occ, &mut vec![-1; n], &mut Some(&mut tree)));
    let body: String = core.iter().map(|t| format!("{} {} {}\n", t[0], t[1], t[2])).collect(); std::fs::write(format!("{}.core", a[2]), body).unwrap();
    std::fs::write(format!("{}.tree", a[2]), tree.join("\n") + "\n").unwrap();
    println!("{}: m={} n={} | MUS: clauses={} vars={} excess(m-n)={} deg-hist={:?} berge-girth={} | H y=1: F3 rank {} consistent={} ; Q(mod 1e9+7) rank {} consistent={} | tree nodes={} leaves={}",
        a[1], h0.len(), n, m, vars.len(), m as i64 - vars.len() as i64, dh, if girth == usize::MAX { 0 } else { girth / 2 }, r3, c3, rq, cq, tree.len(), tree.iter().filter(|x| *x == "L").count());
}
