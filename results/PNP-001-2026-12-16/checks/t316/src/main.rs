// PNP-001 T316 — structural absorption (T314 peeling + Borodin/Erdős–Rubin–Taylor degree-choosability) before
// tensor construction; residual decided by RustedDuck branch::decide_cover (reused unmodified, pinned rev 3c6ae53).
// Lean: lean/T316_ERTAbsorption.lean. Usage: pnp_t316 <graph> [branch_nodes].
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
use rustedduck::gf2::{mobius::AffineSpace, branch::{decide_cover, BranchBudget}};
use std::collections::BTreeSet;
const ENC: [(u128, u128); 3] = [(1, 0), (0, 1), (1, 1)]; // colours = nonzero vectors of F2^2 (T315 enc)

/// Gallai tree test of the subgraph induced by `s` (connected): every block complete or an odd cycle (Tarjan blocks).
fn gallai_tree(adj: &[BTreeSet<usize>], s: &BTreeSet<usize>) -> bool {
    let n = adj.len(); let (mut disc, mut low) = (vec![usize::MAX; n], vec![0; n]); let mut t = 0; let mut estack: Vec<(usize, usize)> = vec![]; let mut ok = true;
    let root = *s.iter().next().unwrap();
    // iterative DFS: (v, parent, neighbour list, index)
    let nb = |v: usize| adj[v].iter().cloned().filter(|u| s.contains(u)).collect::<Vec<_>>();
    let mut st = vec![(root, usize::MAX, nb(root), 0usize)]; disc[root] = t; low[root] = t; t += 1;
    while let Some(top) = st.last_mut() { let (v, p) = (top.0, top.1);
        if top.3 < top.2.len() { let u = top.2[top.3]; top.3 += 1;
            if disc[u] == usize::MAX { estack.push((v, u)); disc[u] = t; low[u] = t; t += 1; let l = nb(u); st.push((u, v, l, 0)); }
            else if u != p && disc[u] < disc[v] { estack.push((v, u)); low[v] = low[v].min(disc[u]); }
        } else { st.pop(); if let Some(par) = st.last_mut() { let pv = par.0; low[pv] = low[pv].min(low[v]);
                if low[v] >= disc[pv] { let mut es = vec![]; while let Some(e) = estack.pop() { es.push(e); if e == (pv, v) { break; } }
                    let vs: BTreeSet<usize> = es.iter().flat_map(|&(a, b)| [a, b]).collect(); let (k, m) = (vs.len(), es.len());
                    let complete = m == k * (k - 1) / 2; let odd_cycle = m == k && k % 2 == 1 && vs.iter().all(|&x| es.iter().filter(|e| e.0 == x || e.1 == x).count() == 2);
                    if !(complete || odd_cycle) { ok = false; } } } } }
    ok }

/// Encode list-3-colouring of `vs` (boundary colours fixed) as F2^{2|vs|} minus codim-2 affine defects; decide with RustedDuck.
fn solve(adj: &[BTreeSet<usize>], vs: &[usize], col: &[usize], nodes: usize) -> Result<Option<Vec<usize>>, String> {
    let w = 2 * vs.len(); if w > 128 { return Err(format!("width {} > 128", w)); }
    let pos = |x: usize| vs.iter().position(|&y| y == x); let mut forb = vec![];
    let sp = |eqs: &[(u128, bool)]| AffineSpace::from_equations(w, eqs).unwrap().unwrap();
    for (i, &v) in vs.iter().enumerate() { let (a, b) = (1u128 << (2 * i), 1u128 << (2 * i + 1)); forb.push(sp(&[(a, false), (b, false)])); // y_v = 0
        for &u in &adj[v] { match pos(u) { Some(j) if j > i => { let (c, d) = (1u128 << (2 * j), 1u128 << (2 * j + 1)); forb.push(sp(&[(a | c, false), (b | d, false)])); } // y_u = y_v
            Some(_) => {}, None => if col[u] != usize::MAX { let e = ENC[col[u]]; forb.push(sp(&[(a, e.0 == 1), (b, e.1 == 1)])); } } } } // y_v = enc(boundary colour)
    let dec = decide_cover(&AffineSpace::full(w).unwrap(), &forb, BranchBudget { nodes, intersections: nodes.saturating_mul(64) }).map_err(|e| format!("{:?}", e))?;
    let d = dec.ok_or("outside codim-2 class")?; eprintln!("    decide_cover: defects={} stats={:?}", forb.len(), d.stats);
    Ok(d.witness.map(|x| (0..vs.len()).map(|i| { let y = ((x >> (2 * i)) & 1, (x >> (2 * i + 1)) & 1); ENC.iter().position(|&e| e == y).unwrap() }).collect())) }

fn main() {
    let a: Vec<String> = std::env::args().collect(); let g = graph(&a[1]); let nodes: usize = a.get(2).map_or(1 << 20, |x| x.parse().unwrap()); let n = g.n;
    let mut adj = vec![BTreeSet::new(); n]; for &(u, v) in &g.es { adj[u].insert(v); adj[v].insert(u); }
    let mut alive = vec![true; n]; let mut ops: Vec<(bool, Vec<usize>)> = vec![]; // (is_ert_region, vertices) in removal order
    let deg = |v: usize, alive: &Vec<bool>| adj[v].iter().filter(|&&u| alive[u]).count();
    loop { let mut changed = false;
        // T314 absorption: degree ≤ 2
        let mut st: Vec<usize> = (0..n).filter(|&v| alive[v] && deg(v, &alive) <= 2).collect();
        while let Some(v) = st.pop() { if !alive[v] || deg(v, &alive) > 2 { continue; } alive[v] = false; ops.push((false, vec![v])); changed = true;
            for &u in &adj[v] { if alive[u] && deg(u, &alive) <= 2 { st.push(u); } } }
        // ERT absorption: components of degree-3 vertices that are not Gallai trees
        let mut seen = vec![false; n];
        for r in 0..n { if !alive[r] || seen[r] || deg(r, &alive) != 3 { continue; }
            let mut comp = BTreeSet::new(); let mut q = vec![r]; seen[r] = true;
            while let Some(v) = q.pop() { comp.insert(v); for &u in &adj[v] { if alive[u] && !seen[u] && deg(u, &alive) == 3 { seen[u] = true; q.push(u); } } }
            if !gallai_tree(&adj, &comp) { ops.push((true, comp.iter().cloned().collect())); for &v in &comp { alive[v] = false; } changed = true; } }
        if !changed { break; } }
    let core: Vec<usize> = (0..n).filter(|&v| alive[v]).collect();
    let ert: usize = ops.iter().filter(|o| o.0).map(|o| o.1.len()).sum(); let peeled: usize = ops.iter().filter(|o| !o.0).count();
    let core_deg4 = core.iter().filter(|&&v| deg(v, &alive) >= 4).count();
    println!("{}: n={} m={} peeled={} ERT-absorbed={} in {} regions; residual={} (deg≥4: {}, deg3 in Gallai trees: {})", a[1], n, g.es.len(), peeled, ert, ops.iter().filter(|o| o.0).count(), core.len(), core_deg4, core.len() - core_deg4);
    let mut col = vec![usize::MAX; n];
    if !core.is_empty() { match solve(&adj, &core, &col, nodes) { Ok(Some(c)) => { for (i, &v) in core.iter().enumerate() { col[v] = c[i]; } }
            Ok(None) => { println!("  residual NOT 3-colourable (RustedDuck decide_cover, exact) ⇒ graph not 3-colourable"); return; }
            Err(e) => { println!("  residual undecided: {}", e); return; } } }
    for (is_ert, vs) in ops.iter().rev() { if *is_ert { // existence guaranteed by ERT; witness by decide_cover on the region with boundary fixed
            match solve(&adj, vs, &col, nodes) { Ok(Some(c)) => { for (i, &v) in vs.iter().enumerate() { col[v] = c[i]; } }, r => { println!("  ERT region reconstruction failed: {:?}", r.map(|x| x.is_some())); return; } } }
        else { let v = vs[0]; let used: Vec<usize> = adj[v].iter().map(|&u| col[u]).collect(); col[v] = (0..3).find(|c| !used.contains(c)).unwrap(); } }
    println!("  colouring reconstructed, proper: {}", g.es.iter().all(|&(u, v)| col[u] != col[v] && col[u] < 3));
}
