// PNP-001 T325–T330 — global quadratic information compression. After the T319 pipeline, q = q_L is a quadratic
// function with coefficient vector θ in the FIXED space F₂^{d(d+1)/2}; q(x) = <θ, ev(x)> is linear in θ. Global
// Gaussian closure (RustedDuck DynamicBasis, incremental, monotone rows) over a fixed polynomial dictionary; kernel
// quotienting by radical rows; certified pair incompatibility (span test) + 2-SAT saturation with bitset backbone;
// anchored rank-two Pfaffian residual report; witness by tensor self-reduction / decide_cover. Lean:
// lean/T325_QuadraticCoefficientClosure.lean. RustedDuck unmodified, pinned rev 3c6ae53. Usage: t325 <graph> [nodes].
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
use rustedduck::gf2::{mobius::{AffineSpace, MobiusBudget}, branch::{decide_cover, BranchBudget}, recursive::RecursiveBudget, HybridBudget,
    ir::{Session, IrBudget, NodeId}};
use std::collections::{BTreeSet, HashMap, HashSet, VecDeque};
use rustedduck::expression::{Expression, ExpressionProgram};
use rustedduck::gf2::dynamic::{BitVector, DynamicBasis, DynamicWeight, contract_blockwise};
use rustedduck::predicate::{Column, PredicateBlock, CacheLimit};
use std::cell::Cell;
type Set = BTreeSet<usize>;
const ENC: [(u128, u128); 3] = [(1, 0), (0, 1), (1, 1)];
const NONE: usize = usize::MAX;

fn avail(v: usize, adj: &[Set], col: &[usize]) -> Vec<usize> { (0..3).filter(|&c| adj[v].iter().all(|&u| col[u] != c)).collect() }
fn degw(v: usize, adj: &[Set], w: &Set) -> usize { adj[v].iter().filter(|u| w.contains(u)).count() }
fn bfs_order(w: &Set, r: usize, adj: &[Set]) -> Vec<usize> { let mut seen: Set = [r].into(); let mut q = VecDeque::from([r]); let mut ord = vec![];
    while let Some(v) = q.pop_front() { ord.push(v); for &u in &adj[v] { if w.contains(&u) && seen.insert(u) { q.push_back(u); } } } ord }
fn components(w: &Set, adj: &[Set]) -> Vec<Set> { let mut left = w.clone(); let mut out = vec![];
    while let Some(&r) = left.iter().next() { let c: Set = bfs_order(w, r, adj).into_iter().collect(); for x in &c { left.remove(x); } out.push(c); } out }
/// greedy in decreasing BFS distance from a slack root (every non-root vertex has its BFS parent uncoloured when coloured)
fn greedy(w: &Set, r: usize, adj: &[Set], col: &mut [usize]) -> bool { for v in bfs_order(w, r, adj).into_iter().rev() {
        match avail(v, adj, col).first() { Some(&c) => col[v] = c, None => return false } } true }
/// blocks of G[w] (Tarjan, iterative): vertex sets with their edges
fn blocks(w: &Set, adj: &[Set]) -> Vec<(Set, Vec<(usize, usize)>)> {
    let (mut disc, mut low): (HashMap<usize, usize>, HashMap<usize, usize>) = (HashMap::new(), HashMap::new()); let mut out = vec![]; let mut t = 0;
    for &root in w { if disc.contains_key(&root) { continue; } let nb = |v: usize| adj[v].iter().cloned().filter(|u| w.contains(u)).collect::<Vec<_>>();
        let mut es: Vec<(usize, usize)> = vec![]; disc.insert(root, t); low.insert(root, t); t += 1; let mut st = vec![(root, NONE, nb(root), 0usize)];
        while let Some(top) = st.last_mut() { let (v, p) = (top.0, top.1);
            if top.3 < top.2.len() { let u = top.2[top.3]; top.3 += 1;
                if !disc.contains_key(&u) { es.push((v, u)); disc.insert(u, t); low.insert(u, t); t += 1; let l = nb(u); st.push((u, v, l, 0)); }
                else if u != p && disc[&u] < disc[&v] { es.push((v, u)); let m = low[&v].min(disc[&u]); low.insert(v, m); }
            } else { st.pop(); if let Some(par) = st.last() { let pv = par.0; let m = low[&pv].min(low[&v]); low.insert(pv, m);
                    if low[&v] >= disc[&pv] { let mut be = vec![]; while let Some(e) = es.pop() { be.push(e); if e == (pv, v) { break; } }
                        out.push((be.iter().flat_map(|&(a, b)| [a, b]).collect(), be)); } } } } }
    out }
fn kind(b: &(Set, Vec<(usize, usize)>)) -> &'static str { let (k, m) = (b.0.len(), b.1.len());
    if m == k * (k - 1) / 2 { "complete" } else if m == k && k % 2 == 1 { "odd" } else if m == k { "even" } else { "good" } }

#[allow(dead_code)]
/// (T317) Constructive degree-list colouring of connected w with |avail(v)| ≥ deg_w(v). Returns false only on tight Gallai trees.
fn dlc(w: &Set, adj: &[Set], col: &mut [usize]) -> bool {
    if let Some(&r) = w.iter().find(|&&v| avail(v, adj, col).len() > degw(v, adj, w)) { return greedy(w, r, adj, col); }
    let bl = blocks(w, adj); let Some(b) = bl.iter().find(|b| { let k = kind(b); k == "good" || k == "even" }) else { return false };
    let bv = b.0.clone(); let rest: Set = w.difference(&bv).cloned().collect();
    for c in components(&rest, adj) { if !dlc(&c, adj, col) { return false; } } // each branch has slack next to its articulation
    if let Some(&r) = bv.iter().find(|&&v| avail(v, adj, col).len() > degw(v, adj, &bv)) { return greedy(&bv, r, adj, col); }
    for &(x, y) in &b.1 { for (u, v) in [(x, y), (y, x)] { let (lu, lv) = (avail(u, adj, col), avail(v, adj, col));
            if let Some(&c) = lu.iter().find(|c| !lv.contains(c)) { col[u] = c; let mut b2 = bv.clone(); b2.remove(&u); return greedy(&b2, v, adj, col); } } } // Rule 1
    let l0 = avail(*bv.iter().next().unwrap(), adj, col); // all lists equal, block regular of degree |l0|
    if l0.len() == 2 { let ord = bfs_order(&bv, *bv.iter().next().unwrap(), adj); // even cycle: alternate along the cycle walk
        let mut walk = vec![ord[0]]; let mut prev = NONE; while walk.len() < bv.len() { let cur = *walk.last().unwrap(); let nx = adj[cur].iter().cloned().find(|&u| bv.contains(&u) && u != prev && !walk.contains(&u)).unwrap(); prev = cur; walk.push(nx); }
        for (i, &v) in walk.iter().enumerate() { col[v] = l0[i % 2]; } return true; }
    for &v in &bv { let nv: Vec<usize> = adj[v].iter().cloned().filter(|u| bv.contains(u)).collect(); // Lovász step (Brooks)
        for i in 0..nv.len() { for j in i + 1..nv.len() { let (x, y) = (nv[i], nv[j]); if adj[x].contains(&y) { continue; }
            let mut b2 = bv.clone(); b2.remove(&x); b2.remove(&y); if components(&b2, adj).len() != 1 { continue; }
            col[x] = l0[0]; col[y] = l0[0]; return greedy(&b2, v, adj, col); } } }
    false }

/// Gallai block-tree contraction of region s (boundary already coloured): Boolean masks + ℕ extension counts in a
/// RustedDuck Session (hash-consed DAG). Interface of each articulation = 3-component mask.
struct Gal<'a> { pr: &'a Progs, adj: &'a [Set], col: &'a [usize], vb: HashMap<usize, Vec<usize>>, bl: Vec<(Set, Vec<(usize, usize)>)>, mask: HashMap<usize, [bool; 3]>, cnt: HashMap<usize, [NodeId; 3]> }
impl<'a> Gal<'a> {
    fn cycle_from(&self, b: usize, v: usize) -> Vec<usize> { let (bv, es) = (&self.bl[b].0, &self.bl[b].1); let mut walk = vec![v]; let mut prev = NONE;
        while walk.len() < bv.len() { let cur = *walk.last().unwrap(); let nx = es.iter().filter_map(|&(a, c)| if a == cur { Some(c) } else if c == cur { Some(a) } else { None }).find(|&u| u != prev && !walk.contains(&u)).unwrap(); prev = cur; walk.push(nx); }
        walk[1..].to_vec() }
    fn vertex(&mut self, v: usize, pb: usize, s: &mut Session) -> ([bool; 3], [NodeId; 3]) {
        let al = avail(v, self.adj, self.col); let mut m = [0, 1, 2].map(|c| al.contains(&c)); let one = s.constant(1); let zero = s.constant(0);
        let mut n = [0, 1, 2].map(|c| if m[c] { one } else { zero });
        for b in self.vb[&v].clone() { if b == pb { continue; } let (bm, bn) = self.block(b, v, s); let mm = run(&self.pr.and, &[m[0], m[1], m[2], bm[0], bm[1], bm[2]], &self.pr.runs); m = [mm[0], mm[1], mm[2]]; for c in 0..3 { n[c] = s.product(&[n[c], bn[c]]).unwrap(); } }
        self.mask.insert(v, m); self.cnt.insert(v, n); (m, n) }
    fn block(&mut self, b: usize, v: usize, s: &mut Session) -> ([bool; 3], [NodeId; 3]) {
        let k = self.bl[b].0.len(); let zero = s.constant(0);
        if kind(&self.bl[b]) == "complete" && k >= 4 { return ([false; 3], [zero; 3]); } // K4: T317 k4_mask
        let path = self.cycle_from(b, v); let ch: Vec<([bool; 3], [NodeId; 3])> = path.iter().map(|&u| self.vertex(u, b, s)).collect();
        if k == 2 { let (cm, cn) = ch[0]; return ({ let r = run(&self.pr.edge, &cm, &self.pr.runs); [r[0], r[1], r[2]] }, [0, 1, 2].map(|c| { let t: Vec<NodeId> = (0..3).filter(|&d| d != c).map(|d| cn[d]).collect(); s.sum(&t).unwrap() })); }
        // odd cycle: T = D · diag(m1) · D ⋯ diag(mk) · D, mask = diagonal (T317 trans_iff / cycle_mask)
        let one = s.constant(1); let mut tb = [[false; 3]; 3]; let mut tn = [[zero; 3]; 3]; for a in 0..3 { for c in 0..3 { tb[a][c] = a != c; tn[a][c] = if a != c { one } else { zero }; } }
        for (cm, cn) in ch { let mut nb = [[false; 3]; 3]; let mut nn = [[zero; 3]; 3];
            let inp: Vec<bool> = tb.iter().flatten().cloned().chain(cm.iter().cloned()).collect(); let r = run(&self.pr.step, &inp, &self.pr.runs);
            for a in 0..3 { for c in 0..3 { nb[a][c] = r[3 * a + c];
                let t: Vec<NodeId> = (0..3).filter(|&j| j != c).map(|j| s.product(&[tn[a][j], cn[j]]).unwrap()).collect(); nn[a][c] = s.sum(&t).unwrap(); } }
            tb = nb; tn = nn; }
        ([0, 1, 2].map(|c| tb[c][c]), [0, 1, 2].map(|c| tn[c][c])) }
    fn assign(&self, v: usize, c: usize, pb: usize, out: &mut [usize]) { out[v] = c;
        for &b in &self.vb[&v] { if b == pb { continue; } let path = self.cycle_from(b, v);
            if path.len() == 1 { let u = path[0]; let d = (0..3).find(|&d| d != c && self.mask[&u][d]).unwrap(); self.assign(u, d, b, out); continue; }
            let k = path.len(); let mut suf = vec![[false; 3]; k]; for i in (0..k).rev() { for x in 0..3 { suf[i][x] = self.mask[&path[i]][x] && if i + 1 == k { x != c } else { (0..3).any(|y| y != x && suf[i + 1][y]) }; } }
            let mut prev = c; for i in 0..k { let x = (0..3).find(|&x| x != prev && suf[i][x]).unwrap(); self.assign(path[i], x, b, out); prev = x; } } }
}
fn budget() -> IrBudget { let big = 1usize << 40; IrBudget { nodes: big, hybrid: HybridBudget { states: big, spectral_products: big, phase_sums: big,
    mobius: MobiusBudget { intersections: big, terms: big }, recursive: RecursiveBudget { nodes: big, interfaces: big } }, branching: BranchBudget { nodes: big, intersections: big }, dynamic_states: big } }
/// returns (extendable, DAG nodes, extension count) and writes the witness
fn contract(pr: &Progs, s_: &Set, adj: &[Set], col: &mut Vec<usize>) -> (bool, usize, u128) {
    let bl = blocks(s_, adj); let mut vb: HashMap<usize, Vec<usize>> = s_.iter().map(|&v| (v, vec![])).collect();
    for (i, b) in bl.iter().enumerate() { for &v in &b.0 { vb.get_mut(&v).unwrap().push(i); } }
    let mut sess = Session::new(budget()); let snapshot = col.clone(); let mut g = Gal { pr, adj, col: &snapshot, vb, bl, mask: HashMap::new(), cnt: HashMap::new() };
    let r = *s_.iter().next().unwrap(); let (m, n) = g.vertex(r, NONE, &mut sess); let tot = sess.sum(&n).unwrap(); let count = sess.evaluate(tot).unwrap();
    let ok = m.iter().any(|&x| x); assert_eq!(ok, count > 0, "Boolean mask and ℕ count disagree");
    if ok { let c = (0..3).find(|&c| m[c]).unwrap(); g.assign(r, c, NONE, col); }
    (ok, sess.program().len(), count) }
fn solve_cover(adj: &[Set], vs: &[usize], col: &[usize], nodes: usize, learned: &[(usize, usize)]) -> Result<Option<Vec<usize>>, String> {
    let w = 2 * vs.len(); if w > 128 { return Err(format!("width {} > 128", w)); } let pos: HashMap<usize, usize> = vs.iter().enumerate().map(|(i, &v)| (v, i)).collect(); let mut forb = vec![];
    let sp = |eqs: &[(u128, bool)]| AffineSpace::from_equations(w, eqs).unwrap().unwrap();
    for (i, &v) in vs.iter().enumerate() { let (a, b) = (1u128 << (2 * i), 1u128 << (2 * i + 1)); forb.push(sp(&[(a, false), (b, false)]));
        for &u in &adj[v] { match pos.get(&u) { Some(&j) if j > i => { let (c, d) = (1u128 << (2 * j), 1u128 << (2 * j + 1)); forb.push(sp(&[(a | c, false), (b | d, false)])); }
            Some(_) => {}, None => if col[u] != NONE { let e = ENC[col[u]]; forb.push(sp(&[(a, e.0 == 1), (b, e.1 == 1)])); } } } }
    for &(x, y) in learned { let (i, j) = (pos[&x], pos[&y]); forb.push(sp(&[((1u128 << (2 * i)) | (1u128 << (2 * j)), false), ((1u128 << (2 * i + 1)) | (1u128 << (2 * j + 1)), false)])); } // learned interface defect y_x = y_y
    let d = decide_cover(&AffineSpace::full(w).unwrap(), &forb, BranchBudget { nodes, intersections: nodes.saturating_mul(64) }).map_err(|e| format!("{:?}", e))?.ok_or("outside codim-2 class")?;
    Ok(d.witness.map(|x| (0..vs.len()).map(|i| { let y = ((x >> (2 * i)) & 1, (x >> (2 * i + 1)) & 1); ENC.iter().position(|&e| e == y).unwrap() }).collect())) }

// ---------- T318 additions ----------
fn e_col(i: usize) -> Expression { Expression::Column(i) }
fn e_and(a: Expression, b: Expression) -> Expression { Expression::Logic { conjunction: true, left: Box::new(a), right: Box::new(b) } }
fn e_or(a: Expression, b: Expression) -> Expression { Expression::Logic { conjunction: false, left: Box::new(a), right: Box::new(b) } }
fn e_not(a: Expression) -> Expression { Expression::Not(Box::new(a)) }
/// The three Boolean interface kernels, compiled once into RustedDuck's hash-consed DAG and reused for every block.
struct Progs { edge: ExpressionProgram, step: ExpressionProgram, and: ExpressionProgram, runs: Cell<usize> }
impl Progs { fn new() -> Self {
    // K₂ block: out_c = ⋁_{d≠c} m_d (D · diag m · J)
    let edge = (0..3).map(|c| { let d: Vec<usize> = (0..3).filter(|&d| d != c).collect(); e_or(e_col(d[0]), e_col(d[1])) }).collect::<Vec<_>>();
    // odd-cycle step: N[a][c] = ⋁_{j≠c} T[a][j] ∧ m_j   (T · diag m · D), inputs T (9) then m (3)
    let step = (0..9).map(|ac| { let (a, c) = (ac / 3, ac % 3); let j: Vec<usize> = (0..3).filter(|&j| j != c).collect();
        e_or(e_and(e_col(3 * a + j[0]), e_col(9 + j[0])), e_and(e_col(3 * a + j[1]), e_col(9 + j[1]))) }).collect::<Vec<_>>();
    let and = (0..3).map(|c| e_and(e_col(c), e_col(3 + c))).collect::<Vec<_>>();
    Progs { edge: ExpressionProgram::compile(3, &edge).unwrap(), step: ExpressionProgram::compile(12, &step).unwrap(), and: ExpressionProgram::compile(6, &and).unwrap(), runs: Cell::new(0) } } }
fn run(p: &ExpressionProgram, inp: &[bool], runs: &Cell<usize>) -> Vec<bool> { runs.set(runs.get() + 1);
    let block = PredicateBlock::from_columns(1, inp.iter().map(|&b| Column::from_values(vec![b as i64])).collect(), CacheLimit { entries: 64, bitmap_bytes: 1 << 16 }).unwrap();
    p.execute(&block, None).unwrap().iter().map(|c| c.get(0) == Some(1)).collect() }

fn non_gallai(w: &Set, adj: &[Set]) -> bool { blocks(w, adj).iter().any(|b| matches!(kind(b), "good" | "even")) }
/// One pass of successive deletion (T318 essential_stays): result is a minimal induced non-Gallai subgraph.
fn rubin_core(w: &Set, adj: &[Set]) -> Set { let mut s = w.clone();
    for v in w { if !s.contains(v) { continue; } let mut t = s.clone(); t.remove(v);
        if let Some(c) = components(&t, adj).into_iter().find(|c| non_gallai(c, adj)) { s = c; } } s }
/// Colour a 2-connected non-Gallai core from lists with |avail| ≥ deg_core (slack / Rule 1 / even cycle / Lovász).
fn colour_core(bv: &Set, adj: &[Set], col: &mut [usize]) -> bool {
    if let Some(&r) = bv.iter().find(|&&v| avail(v, adj, col).len() > degw(v, adj, bv)) { return greedy(bv, r, adj, col); }
    for &x in bv { for &y in adj[x].iter().filter(|y| bv.contains(y)) { let (lu, lv) = (avail(x, adj, col), avail(y, adj, col));
        if let Some(&c) = lu.iter().find(|c| !lv.contains(c)) { col[x] = c; let mut b2 = bv.clone(); b2.remove(&x); return greedy(&b2, y, adj, col); } } }
    let l0 = avail(*bv.iter().next().unwrap(), adj, col);
    if l0.len() == 2 { let s = *bv.iter().next().unwrap(); let mut walk = vec![s]; let mut prev = NONE;
        while walk.len() < bv.len() { let cur = *walk.last().unwrap(); let nx = adj[cur].iter().cloned().find(|&u| bv.contains(&u) && u != prev && !walk.contains(&u)).unwrap(); prev = cur; walk.push(nx); }
        for (i, &v) in walk.iter().enumerate() { col[v] = l0[i % 2]; } return true; }
    false }
/// Constructive Rubin absorption of a connected non-Gallai region w (|avail| ≥ deg_w).
fn rubin_absorb(w: &Set, adj: &[Set], col: &mut [usize], shapes: &mut [usize; 3]) -> bool {
    if let Some(&r) = w.iter().find(|&&v| avail(v, adj, col).len() > degw(v, adj, w)) { return greedy(w, r, adj, col); }
    let core = rubin_core(w, adj); let m: usize = core.iter().map(|&v| degw(v, adj, &core)).sum::<usize>() / 2;
    shapes[if m == core.len() && core.len() % 2 == 0 { 0 } else if m == core.len() + 1 { 1 } else { 2 }] += 1;
    // greedy toward the core: decreasing multi-source BFS distance, each vertex has an uncoloured closer neighbour
    let mut dist: HashMap<usize, usize> = core.iter().map(|&v| (v, 0)).collect(); let mut q: VecDeque<usize> = core.iter().cloned().collect();
    while let Some(v) = q.pop_front() { for &u in &adj[v] { if w.contains(&u) && !dist.contains_key(&u) { dist.insert(u, dist[&v] + 1); q.push_back(u); } } }
    let mut outer: Vec<usize> = w.iter().cloned().filter(|v| !core.contains(v)).collect(); outer.sort_by_key(|v| std::cmp::Reverse(dist[v]));
    for v in outer { match avail(v, adj, col).first() { Some(&c) => col[v] = c, None => return false } }
    colour_core(&core, adj, col) }
/// Conditional absorption of residual Rubin cores K: Φ_K over symbolic one-hot boundary columns (3 per boundary vertex).
// ---------- T319: symbolic Gallai obstruction over F₂² ----------
// Colour = nonzero vector of F₂²; a boundary vertex u carries the variable y_u. Every palette value of the bad-list
// characterisation is Σ_{u∈mask} y_u, so a colour expression is a u128 mask. Lean: lean/T319_GallaiObstruction.lean.
#[derive(Clone, Copy)]
enum It { One(u128), Two(u128), Full } // block palette: single colour / complement of z / all three
fn cyc(b: &(Set, Vec<(usize, usize)>), v: usize) -> Vec<usize> { let (bv, es) = (&b.0, &b.1); let mut walk = vec![v]; let mut prev = NONE;
    while walk.len() < bv.len() { let cur = *walk.last().unwrap(); let nx = es.iter().filter_map(|&(a, c)| if a == cur { Some(c) } else if c == cur { Some(a) } else { None }).find(|&u| u != prev && !walk.contains(&u)).unwrap(); prev = cur; walk.push(nx); }
    walk[1..].to_vec() }
struct Sym<'a> { adj: &'a [Set], bi: HashMap<usize, usize>, bl: Vec<(Set, Vec<(usize, usize)>)>, vb: HashMap<usize, Vec<usize>>, eqs: Vec<u128>, nz: Vec<u128>, rules: [usize; 4] }
impl<'a> Sym<'a> {
    /// items at w other than its parent block: outside colours (singles) and child-block palettes
    fn items(&mut self, w: usize, pb: usize) -> Vec<It> { let mut it: Vec<It> = self.adj[w].iter().filter_map(|u| self.bi.get(u).map(|&i| It::One(1u128 << i))).collect();
        for b in self.vb[&w].clone() { if b != pb { let x = self.block(b, w); it.push(x); } } it }
    /// palette that block b must have at its parent articulation v for the lists to be bad
    fn block(&mut self, b: usize, v: usize) -> It { let k = self.bl[b].0.len();
        if k >= 4 && kind(&self.bl[b]) == "complete" { return It::Full; } /* K₄, T317 k4_mask */ let path = cyc(&self.bl[b], v);
        if k == 2 { return match self.items(path[0], b)[..] { // T319 third_colour / sum_nonzero; single_pair
            [It::One(a), It::One(c)] => { self.rules[0] += 1; self.nz.push(a ^ c); It::One(a ^ c) } [It::Two(z)] => { self.rules[1] += 1; It::One(z) } _ => panic!("K2 mismatch") }; }
        let mut z = None; // odd cycle: every non-parent vertex has exactly one further single s_w, and z = s_w for all (x₁ = ⋯ = x_k)
        for &w in &path { match self.items(w, b)[..] { [It::One(s)] => { if let Some(z0) = z { self.rules[2] += 1; self.eqs.push(z0 ^ s) } else { z = Some(s) } } _ => panic!("cycle mismatch") } }
        It::Two(z.unwrap()) }
}
struct Fam { bd: Vec<usize>, eqs: Vec<u128>, nz: Vec<u128>, rules: [usize; 4] }
/// complete nonextendibility predicate N(y) = ⋀ eqs (Σ y = 0) ∧ ⋀ nz (Σ y ≠ 0) ∧ domain (y_u ≠ 0)
fn family(s_: &Set, adj: &[Set], alive: &[bool]) -> Fam {
    let bd: Vec<usize> = s_.iter().flat_map(|&v| adj[v].iter().cloned()).filter(|u| alive[*u] && !s_.contains(u)).collect::<Set>().into_iter().collect();
    let bl = blocks(s_, adj); let mut vb: HashMap<usize, Vec<usize>> = s_.iter().map(|&v| (v, vec![])).collect(); for (i, b) in bl.iter().enumerate() { for &v in &b.0 { vb.get_mut(&v).unwrap().push(i); } }
    let mut sy = Sym { adj, bi: bd.iter().enumerate().map(|(i, &u)| (u, i)).collect(), bl, vb, eqs: vec![], nz: vec![], rules: [0; 4] };
    let r = *s_.iter().next().unwrap(); let it = sy.items(r, NONE);
    let ones: Vec<u128> = it.iter().filter_map(|x| if let It::One(m) = x { Some(*m) } else { None }).collect(); let twos: Vec<u128> = it.iter().filter_map(|x| if let It::Two(m) = x { Some(*m) } else { None }).collect();
    match (ones.len(), twos.len(), it.len()) { (3, 0, 3) => { sy.rules[3] += 1; sy.eqs.push(ones[0] ^ ones[1] ^ ones[2]) } // T319 three_partition
        (1, 1, 2) => { sy.rules[1] += 1; sy.eqs.push(ones[0] ^ twos[0]) } (0, 0, 1) => {} _ => panic!("root mismatch: ones {} twos {} items {} blocks {:?}", ones.len(), twos.len(), it.len(), sy.vb[&r]) }
    let eqs = sy.eqs.into_iter().filter(|&m| m != 0).collect(); Fam { bd, eqs, nz: sy.nz, rules: sy.rules } }
fn spread(m: u128, c: usize) -> u128 { (0..64).filter(|i| m >> i & 1 == 1).fold(0, |a, i| a | 1u128 << (2 * i + c)) }
fn gather(r: u128, c: usize) -> u128 { (0..64).filter(|i| r >> (2 * i + c) & 1 == 1).fold(0, |a, i| a | 1u128 << i) }
fn val(m: u128, y: &[(u128, u128)]) -> (u128, u128) { (0..y.len()).filter(|i| m >> i & 1 == 1).fold((0, 0), |a, i| (a.0 ^ y[i].0, a.1 ^ y[i].1)) }
fn n_direct(f: &Fam, y: &[(u128, u128)]) -> bool { f.eqs.iter().all(|&m| val(m, y) == (0, 0)) && f.nz.iter().all(|&m| val(m, y) != (0, 0)) && y.iter().all(|&e| e != (0, 0)) }
enum Class { Empty, Edge(usize, usize), All, Keep(String, Option<Vec<usize>>) }
/// RustedDuck affine quotient: A = {Σ y = 0} normalised by AffineSpace::from_equations (RREF over 2|∂| bits)
fn classify(f: &Fam, adj: &[Set], alive: &[bool]) -> (Class, Option<AffineSpace>) {
    let w = 2 * f.bd.len(); if w > 128 { return (Class::Keep(format!("|∂|={} > 64", f.bd.len()), None), None); }
    let rows: Vec<(u128, bool)> = f.eqs.iter().flat_map(|&m| [(spread(m, 0), false), (spread(m, 1), false)]).collect();
    let a = AffineSpace::from_equations(w, &rows).unwrap().unwrap(); // homogeneous ⇒ nonempty
    let zero_on_a = |m: u128| m == 0 || { let mut r = a.equations().to_vec(); r.push((spread(m, 0), true)); AffineSpace::from_equations(w, &r).unwrap().is_none() };
    if f.nz.iter().any(|&m| zero_on_a(m)) || (0..f.bd.len()).any(|i| zero_on_a(1 << i)) { return (Class::Empty, Some(a)); }
    let masks: Vec<u128> = a.equations().iter().map(|&(r, _)| gather(r, 0)).filter(|&m| m != 0).collect(); let rk = masks.len();
    let implied = |l: u128| -> bool { (0..1usize << rk.min(6)).map(|s| (0..rk).filter(|j| s >> j & 1 == 1).fold(l, |x, j| x ^ masks[j])).any(|m| { let bs: Vec<usize> = (0..64).filter(|i| m >> i & 1 == 1).collect();
        bs.len() == 1 || (bs.len() == 2 && adj[f.bd[bs[0]]].contains(&f.bd[bs[1]]) && alive[f.bd[bs[0]]] && alive[f.bd[bs[1]]]) }) };
    let unimp = f.nz.iter().filter(|&&l| !implied(l)).count();
    let cl = match (rk, unimp) { (0, 0) => Class::All,
        (1, 0) if masks[0].count_ones() == 2 => { let bs: Vec<usize> = (0..64).filter(|i| masks[0] >> i & 1 == 1).collect(); Class::Edge(f.bd[bs[0]], f.bd[bs[1]]) }
        _ => Class::Keep(format!("codim {} (mask weights {:?}), {} non-implied ≠0", 2 * rk, masks.iter().map(|m| m.count_ones()).collect::<Vec<_>>(), unimp), if rk == 1 && unimp == 0 { Some((0..64).filter(|i| masks[0] >> i & 1 == 1).map(|i| f.bd[i]).collect()) } else { None }) };
    (cl, Some(a)) }
fn xor_e(a: Expression, b: Expression) -> Expression { e_or(e_and(a.clone(), e_not(b.clone())), e_and(e_not(a), b)) }
fn lin(r: u128) -> Expression { (0..128).filter(|i| r >> i & 1 == 1).map(e_col).reduce(xor_e).unwrap() }
/// N as one RustedDuck expression DAG over the 2|∂| bit columns (normalised rows of A, nonzero conditions, domain)
fn n_program(f: &Fam, a: &AffineSpace) -> ExpressionProgram {
    let mut conj: Vec<Expression> = a.equations().iter().map(|&(r, rhs)| if rhs { lin(r) } else { e_not(lin(r)) }).collect();
    for &m in &f.nz { conj.push(e_or(lin(spread(m, 0)), lin(spread(m, 1)))); }
    for i in 0..f.bd.len() { conj.push(e_or(e_col(2 * i), e_col(2 * i + 1))); }
    ExpressionProgram::compile(2 * f.bd.len(), &[conj.into_iter().reduce(e_and).unwrap()]).unwrap() }

/// T325–T330 global quadratic closure in the FIXED coefficient space θ = (a_i, b_ij) ∈ F₂^{d(d+1)/2}:
/// q(x) = ⟨θ, ev(x)⟩. Column 0 = right-hand side. Rows only accumulate (monotone rank growth).
struct Theta { d: usize, basis: DynamicBasis }
impl Theta {
    fn new(d: usize) -> Self { Theta { d, basis: DynamicBasis::new(1 + d + d * (d - 1) / 2) } }
    fn w(&self) -> usize { 1 + self.d + self.d * (self.d - 1) / 2 }
    fn ib(&self, i: usize, j: usize) -> usize { let (i, j) = (i.min(j), i.max(j)); 1 + self.d + i * (2 * self.d - i - 1) / 2 + (j - i - 1) }
    fn ev(&self, x: u128) -> BitVector { let s: Vec<usize> = (0..self.d).filter(|i| x >> i & 1 == 1).collect(); let mut ix: Vec<usize> = s.iter().map(|&i| 1 + i).collect();
        for a in 0..s.len() { for b in a + 1..s.len() { ix.push(self.ib(s[a], s[b])); } } BitVector::from_indices(self.w(), &ix).unwrap() }
    fn polar(&self, x: u128, y: u128) -> BitVector { let mut v = self.ev(x ^ y); v.xor_assign(&self.ev(x)).unwrap(); v.xor_assign(&self.ev(y)).unwrap(); v } // B(x,y)
    fn add(&mut self, mut v: BitVector, rhs: bool) -> bool { if rhs { v.set(0, !v.get(0).unwrap()).unwrap(); } self.basis.insert(v).unwrap() }
    fn inconsistent(&self) -> bool { self.basis.contains(BitVector::from_indices(self.w(), &[0]).unwrap()).unwrap() }
    /// kernel radical rows (T321 kernel_radical): q(t) = 0 and B(t, e_i) = 0 for every i
    fn kernel(&mut self, t: u128) -> usize { let mut k = self.add(self.ev(t), false) as usize; for i in 0..self.d { let r = self.polar(t, 1 << i); k += self.add(r, false) as usize; } k }
    /// canonical reduction modulo the row space (descending pivots); returns (homogeneous part, rhs)
    fn reduce(&self, piv: &[(usize, &BitVector)], mut v: BitVector) -> (Vec<u64>, bool) { for &(p, r) in piv { if v.get(p) == Some(true) { v.xor_assign(r).unwrap(); } }
        let rhs = v.get(0) == Some(true); let mut w = v.words().to_vec(); w[0] &= !1; (w, rhs) }
}
fn tarjan(g: &[Vec<usize>]) -> (Vec<usize>, usize) { // iterative Tarjan; comp ids in reverse topological order
    let n = g.len(); let (mut idx, mut low, mut comp) = (vec![usize::MAX; n], vec![0; n], vec![usize::MAX; n]); let (mut on, mut st, mut cnt, mut nc) = (vec![false; n], vec![], 0, 0);
    for s in 0..n { if idx[s] != usize::MAX { continue; } let mut cs = vec![(s, 0usize)]; idx[s] = cnt; low[s] = cnt; cnt += 1; st.push(s); on[s] = true;
        while let Some(&mut (v, ref mut k)) = cs.last_mut() { if *k < g[v].len() { let w = g[v][*k]; *k += 1;
                if idx[w] == usize::MAX { idx[w] = cnt; low[w] = cnt; cnt += 1; st.push(w); on[w] = true; cs.push((w, 0)); } else if on[w] { low[v] = low[v].min(idx[w]); } }
            else { cs.pop(); if let Some(&(p, _)) = cs.last() { low[p] = low[p].min(low[v]); }
                if low[v] == idx[v] { loop { let w = st.pop().unwrap(); on[w] = false; comp[w] = nc; if w == v { break; } } nc += 1; } } } }
    (comp, nc) }
#[derive(Default)] struct Stat { rounds: usize, lin0: usize, lin1: usize, sat0: usize, sat1: usize, clauses: usize, rank_hist: Vec<usize> }
/// Global quadratic closure over the fixed dictionary. Err = sound refutation (Lean T321/T325 rules).
fn close_theta(nr: usize, cons: &mut Vec<u128>, ker: &mut Vec<(u128, bool)>, dict: &[u128], th: &mut Theta, st: &mut Stat) -> Result<(), String> {
    let red = |c: u128, w: &AffineSpace| w.equations().iter().fold(c, |x, &(r, _)| if x >> (127 - r.leading_zeros()) & 1 == 1 { x ^ r } else { x });
    let mut clauses: HashSet<(usize, usize)> = HashSet::new(); // monotone (literal ids over dictionary index: 2k = [q=0], 2k+1 = [q=1])
    loop { st.rounds += 1; st.rank_hist.push(th.basis.rank());
        if th.inconsistent() { return Err(format!("round {}: θ-system inconsistent (no quadratic indicator fits the linear closure)", st.rounds)); }
        let wsp = AffineSpace::from_equations(nr, ker).unwrap().unwrap(); let cs: HashSet<u128> = cons.iter().map(|&c| red(c, &wsp)).collect();
        if cs.contains(&0) { return Err(format!("round {}: a colour form lies in the forced kernel", st.rounds)); }
        let mut pv: Vec<(usize, BitVector)> = th.basis.vectors().map(|r| (r.highest().unwrap(), r.clone())).collect(); pv.sort_by(|a, b| b.0.cmp(&a.0));
        let piv: Vec<(usize, &BitVector)> = pv.iter().map(|(p, r)| (*p, r)).collect();
        let (mut f0, mut f1): (Vec<u128>, Vec<u128>) = (vec![], vec![]); let mut unk: Vec<(usize, Vec<u64>, bool)> = vec![];
        for (k, &f) in dict.iter().enumerate() { let fr = red(f, &wsp); if fr == 0 || cs.contains(&fr) { continue; }
            let (h, r) = th.reduce(&piv, th.ev(f)); if h.iter().all(|&x| x == 0) { if r { f1.push(f) } else { f0.push(f) } } else { unk.push((k, h, r)); } }
        let mut new0 = 0; for &f in &f0 { if red(f, &wsp) != 0 { ker.push((f, false)); th.kernel(f); new0 += 1; } }
        st.lin0 += new0; st.lin1 += f1.len(); for &f in &f1 { cons.push(f); }
        if new0 > 0 { continue; }
        // 2-SAT over unknown dictionary indicators: equal reduced vectors ⇒ q(f) + q(g) = r_f + r_g; Gaussian incompatibility (span(W,t,t') ∋ c)
        let nv = unk.len(); let mut g: Vec<Vec<usize>> = vec![vec![]; 2 * nv]; let add = |a: usize, b: usize, g: &mut Vec<Vec<usize>>, cl: &mut HashSet<(usize, usize)>| { if cl.insert((a.min(b), a.max(b))) { g[a ^ 1].push(b); g[b ^ 1].push(a); } };
        let mut grp: HashMap<&Vec<u64>, Vec<usize>> = HashMap::new(); for (i, u) in unk.iter().enumerate() { grp.entry(&u.1).or_default().push(i); }
        let mut cl: HashSet<(usize, usize)> = HashSet::new();
        for (_, m) in &grp { let i = m[0]; for &j in &m[1..] { if unk[i].2 ^ unk[j].2 { add(2 * i, 2 * j, &mut g, &mut cl); add(2 * i + 1, 2 * j + 1, &mut g, &mut cl); } else { add(2 * i, 2 * j + 1, &mut g, &mut cl); add(2 * i + 1, 2 * j, &mut g, &mut cl); } } }
        let tr: Vec<u128> = unk.iter().map(|u| red(dict[u.0], &wsp)).collect(); let cv: Vec<u128> = cs.iter().cloned().collect();
        let mut byform: HashMap<u128, Vec<usize>> = HashMap::new(); for (i, &t) in tr.iter().enumerate() { byform.entry(t).or_default().push(i); }
        for i in 0..nv { let t = tr[i]; let h = 127 - t.leading_zeros(); let rt = |x: u128| if x >> h & 1 == 1 { x ^ t } else { x };
            let rs: HashSet<u128> = cv.iter().map(|&c| rt(c)).collect(); if rs.contains(&0) { add(2 * i + 1, 2 * i + 1, &mut g, &mut cl); continue; }
            // t' incompatible iff rt(t') ∈ rs: look up the preimages of each element of rs directly (incremental, no pair scan)
            for &c in &rs { for cand in [c, c ^ t] { if let Some(js) = byform.get(&cand) { for &j in js { if j != i && rs.contains(&rt(tr[j])) { add(2 * i + 1, 2 * j + 1, &mut g, &mut cl); } } } } } }
        st.clauses = st.clauses.max(cl.len()); clauses.extend(cl.iter().cloned());
        let (comp, ncomp) = tarjan(&g);
        for i in 0..nv { if comp[2 * i] == comp[2 * i + 1] { return Err(format!("round {}: 2-SAT over the dictionary unsatisfiable ({} clauses)", st.rounds, cl.len())); } }
        // backbone by bitset reachability on the condensation (comp ids are reverse topological: successors have smaller ids)
        let wds = (ncomp + 63) / 64; let mut reach = vec![0u64; ncomp * wds]; let mut succ: Vec<Vec<usize>> = vec![vec![]; ncomp];
        for v in 0..2 * nv { for &w in &g[v] { if comp[w] != comp[v] { succ[comp[v]].push(comp[w]); } } }
        for c in 0..ncomp { reach[c * wds + c / 64] |= 1 << (c % 64); let mut s = succ[c].clone(); s.sort(); s.dedup(); for d in s { for k in 0..wds { let x = reach[d * wds + k]; reach[c * wds + k] |= x; } } }
        let r = |a: usize, b: usize| reach[comp[a] * wds + comp[b] / 64] >> (comp[b] % 64) & 1 == 1;
        let mut forced = 0;
        for i in 0..nv { let f = dict[unk[i].0]; if r(2 * i + 1, 2 * i) { if red(f, &wsp) != 0 { ker.push((f, false)); th.kernel(f); st.sat0 += 1; forced += 1; } } else if r(2 * i, 2 * i + 1) { cons.push(f); th.add(th.ev(f), true); st.sat1 += 1; forced += 1; } }
        println!("  round {}: rank {} / {}, dictionary unknown {}, 2-SAT clauses {}, forced q=0/q=1 (linear {}/{}, 2-SAT this round {})", st.rounds, th.basis.rank(), th.w(), nv, cl.len(), new0, f1.len(), forced);
        if forced == 0 { return Ok(()); } } }

enum Op { Peel(usize), Ert(Set), Region(Set, Fam, Option<AffineSpace>) }
fn main() {
    let a: Vec<String> = std::env::args().collect();
    let g = if let Some(k) = a[1].strip_prefix("rimhub:") { let k: usize = k.parse().unwrap(); norm(k + 2, (0..k).flat_map(|i| [(i, (i + 1) % k), (i, k + i % 2)]).collect()) } else { graph(&a[1]) };
    let nodes: usize = a.get(2).map_or(1 << 20, |x| x.parse().unwrap()); let n = g.n;
    let mut adj = vec![Set::new(); n]; for &(u, v) in &g.es { adj[u].insert(v); adj[v].insert(u); }
    let mut alive = vec![true; n]; let mut ops: Vec<Op> = vec![]; let mut kept: Vec<(Op, Option<Vec<usize>>)> = vec![]; let mut added = 0usize; let mut rules = [0usize; 4];
    println!("{}: n={} m={}", a[1], n, g.es.len());
    for level in 0.. {
        let deg = |v: usize, al: &Vec<bool>, adj: &Vec<Set>| adj[v].iter().filter(|&&u| al[u]).count();
        let (mut np, mut ne) = (0, 0);
        loop { let mut changed = false; let mut st: Vec<usize> = (0..n).filter(|&v| alive[v] && deg(v, &alive, &adj) <= 2).collect();
            while let Some(v) = st.pop() { if !alive[v] || deg(v, &alive, &adj) > 2 { continue; } alive[v] = false; ops.push(Op::Peel(v)); np += 1; changed = true; for &u in &adj[v] { if alive[u] { st.push(u); } } }
            let live3: Set = (0..n).filter(|&v| alive[v] && deg(v, &alive, &adj) == 3).collect();
            for c in components(&live3, &adj) { if non_gallai(&c, &adj) { for &v in &c { alive[v] = false; } ne += c.len(); ops.push(Op::Ert(c)); changed = true; } }
            if !changed { break; } }
        let res3: Set = (0..n).filter(|&v| alive[v] && deg(v, &alive, &adj) == 3).collect(); let gal = components(&res3, &adj);
        let (mut removed, mut edges, mut empty) = (0, 0, 0); let mut keep: Vec<String> = vec![];
        for s_ in gal { let f = family(&s_, &adj, &alive); for i in 0..4 { rules[i] += f.rules[i]; } let (cl, sp) = classify(&f, &adj, &alive);
            match cl { Class::All => { println!("  level {}: Gallai region |S|={} |∂|={} has N = all boundary colourings (no equation, all ≠0 implied) ⇒ graph not 3-colourable", level, s_.len(), f.bd.len()); return; }
                Class::Keep(why, par) => { keep.push(format!("|S|={} |∂|={} {}", s_.len(), f.bd.len(), why)); kept.push((Op::Region(s_, f, sp), par)); }
                Class::Empty | Class::Edge(..) => { if let Class::Edge(x, y) = cl { if adj[x].insert(y) { adj[y].insert(x); added += 1; } edges += 1; } else { empty += 1; }
                    for &v in &s_ { alive[v] = false; } removed += 1; ops.push(Op::Region(s_, f, sp)); } } }
        if removed > 0 { kept.clear(); }
        let al: Vec<usize> = (0..n).filter(|&v| alive[v]).collect(); let dg: Vec<usize> = al.iter().map(|&v| deg(v, &alive, &adj)).collect();
        println!("  level {}: peeled {}, ERT-absorbed {}, Gallai regions eliminated {} (N=∅: {}, N = {{y_a = y_b}} → edge a–b: {}), kept {}; remaining {} vertices, degree min {:?} max {:?}",
            level, np, ne, removed, empty, edges, keep.len(), al.len(), dg.iter().min(), dg.iter().max());
        for k in keep.iter().take(6) { println!("    kept family: {}", k); } if keep.len() > 6 { println!("    … {} more kept families", keep.len() - 6); }
        if removed == 0 { break; } }
    println!("  propagation rules used: K₂ p=a+b with a≠b: {}, single=z: {}, cycle x_i=x_j: {}, root a+b+c=0: {}; edges added to the core: {}", rules[0], rules[1], rules[2], rules[3], added);
    // ---------- T321–T324: integrated quadratic closure ----------
    let mut parity: Vec<Vec<usize>> = vec![]; let mut kept2: Vec<Op> = vec![];
    for (op, par) in kept { match par { Some(p) => { if let Op::Region(s_, _, _) = &op { for &v in s_ { alive[v] = false; } } parity.push(p); ops.push(op); } None => kept2.push(op) } }
    let kept = kept2;
    let rest: Vec<usize> = (0..n).filter(|&v| alive[v]).collect(); let mut col = vec![NONE; n]; let nr = rest.len();
    let pos: HashMap<usize, usize> = rest.iter().enumerate().map(|(i, &v)| (v, i)).collect();
    println!("  T319 parity families absorbed as nonzero constraints: {} (weights {:?}); quadratic core: {} variables", parity.len(), parity.iter().map(|p| p.len()).collect::<BTreeSet<_>>(), nr);
    if nr > 0 {
        if nr > 128 { println!("  undecided: {} variables > 128 (RustedDuck AffineSpace width)", nr); return; }
        let bit = |v: usize| 1u128 << pos[&v];
        let mut cons: Vec<u128> = rest.iter().map(|&v| bit(v)).collect(); // q(e_v) = 1
        for &v in &rest { for &u in &adj[v] { if u > v && alive[u] { cons.push(bit(u) | bit(v)); } } } // q(e_u + e_v) = 1
        for p in &parity { cons.push(p.iter().fold(0, |m, &v| m ^ bit(v))); } // q(Σ_M e) = 1
        let red = |c: u128, w: &AffineSpace| w.equations().iter().fold(c, |x, &(r, _)| if x >> (127 - r.leading_zeros()) & 1 == 1 { x ^ r } else { x });
        let mut rows: Vec<(u128, bool)> = vec![];
        // ---------- T325–T330: global quadratic closure in the fixed coefficient space ----------
        // fixed polynomial dictionary: sums of two constraint forms whose supports touch (share or adjoin a vertex)
        let near: Vec<u128> = cons.iter().map(|&c| rest.iter().enumerate().filter(|&(i, _)| c >> i & 1 == 1).fold(c, |m, (_, &v)| adj[v].iter().filter(|u| alive[**u]).fold(m, |m, u| m | bit(*u)))).collect();
        let c0 = cons.clone(); let mut dict: Vec<u128> = vec![];
        for a in 0..c0.len() { for b in a + 1..c0.len() { if near[a] & c0[b] != 0 { dict.push(c0[a] ^ c0[b]); } } } dict.sort(); dict.dedup(); dict.retain(|&x| x != 0);
        let mut th = Theta::new(nr); for &c in &cons { th.add(th.ev(c), true); } let r0 = th.basis.rank();
        println!("  fixed coefficient space dimension {} (d = {}), dictionary {} forms, initial rank {}", th.w() - 1, nr, dict.len(), r0);
        let mut stt = Stat::default();
        if let Err(e) = close_theta(nr, &mut cons, &mut rows, &dict, &mut th, &mut stt) { println!("  {} ⇒ graph not 3-colourable", e); return; }
        let tot = [stt.lin0, stt.lin1, stt.sat0, stt.sat1]; let round = stt.rounds;
        println!("  saturation: {} rounds, rank growth {:?}, max clauses {}", stt.rounds, stt.rank_hist, stt.clauses);
        // anchored rank-two Pfaffian residual (T325 anchored_complete): α_i = B(e_i, u), β_i = B(e_i, v) for an anchor edge uv
        if let Some((u, v)) = { let al = &alive; let ad = &adj; rest.iter().flat_map(move |&a| ad[a].iter().filter(move |b| al[**b] && **b > a).map(move |&b| (a, b))).next() } {
            let (bu, bv) = (bit(u), bit(v)); let mut ext = DynamicBasis::new(th.w()); for r in th.basis.vectors() { let mut r = r.clone(); r.set(0, false).unwrap(); ext.insert(r).unwrap(); }
            let r_h = ext.rank(); let mut fixed = vec![false; 2 * nr];
            for i in 0..nr { for (k, a) in [bu, bv].iter().enumerate() { let f = th.polar(1 << i, *a); fixed[2 * i + k] = th.basis.contains(f.clone()).unwrap() || { let mut g = f.clone(); g.set(0, true).unwrap(); th.basis.contains(g).unwrap() }; ext.insert(f).unwrap(); } }
            let lin = (0..nr).flat_map(|i| (i..nr).map(move |j| (i, j))).filter(|&(i, j)| (fixed[2 * i] || fixed[2 * j + 1]) && (fixed[2 * i + 1] || fixed[2 * j])).count();
            println!("  anchored Pfaffian residual: anchor edge {}–{}; (α,β) coordinates free modulo the closure: {} of {} (fixed {}); anchored identities {} of which {} linear, {} genuinely quadratic",
                u, v, ext.rank() - r_h, 2 * nr, fixed.iter().filter(|&&x| x).count(), nr * (nr + 1) / 2, lin, nr * (nr + 1) / 2 - lin); }
        let wsp = AffineSpace::from_equations(nr, &rows).unwrap().unwrap();
        let cs: HashSet<u128> = cons.iter().map(|&c| red(c, &wsp)).collect();
        let piv: Vec<usize> = wsp.equations().iter().map(|&(r, _)| 127 - r.leading_zeros() as usize).collect(); let free: Vec<usize> = (0..nr).filter(|i| !piv.contains(i)).collect();
        println!("  closure saturated: rounds {}, forced kernel rank {} (linear {}, 2-SAT {}), derived nonzero forms {} (linear {}, 2-SAT {}), quotient dimension {}, |C̄|={}",
            round, wsp.rank(), tot[0], tot[2], tot[1] + tot[3], tot[1], tot[3], free.len(), cs.len());
        let d = free.len(); let w2 = 2 * d; let cpt = |c: u128| free.iter().enumerate().fold(0u128, |m, (j, &i)| if c >> i & 1 == 1 { m | 1 << j } else { m });
        let cc: Vec<u128> = cs.iter().map(|&c| cpt(c)).collect();
        // adaptive tensor contraction (RustedDuck dynamic::contract_blockwise): Σ_Y Π_c q(L(c)) with coordinates j < fixed.len() substituted
        let count = |fixed: &[(u128, u128)]| -> Result<u128, String> { let mut fs: Vec<Vec<BitVector>> = vec![]; let mut ws: Vec<Vec<u128>> = vec![];
            for &c in &cc { let off = (0..fixed.len()).filter(|j| c >> j & 1 == 1).fold((0u128, 0u128), |a, j| (a.0 ^ fixed[j].0, a.1 ^ fixed[j].1)); let cf = c >> fixed.len() << fixed.len();
                if cf == 0 { if off == (0, 0) { return Ok(0); } continue; }
                let ix0: Vec<usize> = (0..d).filter(|j| cf >> j & 1 == 1).map(|j| 2 * j).collect(); let ix1: Vec<usize> = ix0.iter().map(|k| k + 1).collect();
                fs.push(vec![BitVector::from_indices(w2, &ix0).unwrap(), BitVector::from_indices(w2, &ix1).unwrap()]);
                ws.push((0..4u128).map(|k| ((k & 1) ^ off.0, (k >> 1) ^ off.1)).map(|v| (v != (0, 0)) as u128).collect()); }
            let bl: Vec<DynamicWeight> = fs.iter().zip(&ws).map(|(f, w)| DynamicWeight { forms: f, weights: w }).collect();
            if bl.is_empty() { return Ok(1); } contract_blockwise(w2, &bl, 1 << 24).map(|r| r.value).map_err(|e| format!("{:?}", e)) };
        match count(&[]) {
            Ok(0) => { println!("  tensor contraction: 0 solutions of the quotient critical problem ⇒ graph not 3-colourable (exact)"); return; }
            Ok(v) => { println!("  tensor contraction: {} quotient solutions (= 6 × colourings of the core up to the kernel lift)", v);
                // constructive witness: self-reduction, one coordinate at a time (≤ 3·d further contractions)
                let mut fixed: Vec<(u128, u128)> = vec![];
                for _ in 0..d { let v = [(1, 0), (0, 1), (1, 1), (0, 0)].into_iter().find(|&v| { let mut f2 = fixed.clone(); f2.push(v); count(&f2).map_or(false, |x| x > 0) }).expect("self-reduction lost the witness"); fixed.push(v); }
                for &v in &rest { let m = cpt(red(bit(v), &wsp)); let y = (0..d).filter(|j| m >> j & 1 == 1).fold((0u128, 0u128), |a, j| (a.0 ^ fixed[j].0, a.1 ^ fixed[j].1)); col[v] = ENC.iter().position(|&e| e == y).unwrap(); }
                println!("  witness reconstructed by tensor self-reduction ({} coordinates) and lifted through the forced kernel", d); }
            Err(e) => { println!("  tensor contraction declined ({}); quotient width {}", e, w2);
                if w2 > 128 { println!("  residual undecided"); return; }
                let forb: Vec<AffineSpace> = cc.iter().map(|&m| AffineSpace::from_equations(w2, &[(spread(m, 0), false), (spread(m, 1), false)]).unwrap().unwrap()).collect();
                match decide_cover(&AffineSpace::full(w2).unwrap(), &forb, BranchBudget { nodes, intersections: nodes.saturating_mul(64) }) {
                    Ok(Some(dd)) => match dd.witness { None => { println!("  decide_cover: no solution ⇒ graph not 3-colourable"); return; }
                        Some(x) => { for &v in &rest { let m = cpt(red(bit(v), &wsp)); let y = (0..d).filter(|j| m >> j & 1 == 1).fold((0u128, 0u128), |a, j| (a.0 ^ (x >> (2 * j) & 1), a.1 ^ (x >> (2 * j + 1) & 1))); col[v] = ENC.iter().position(|&e| e == y).unwrap(); }
                            println!("  decide_cover witness lifted through the forced kernel"); } },
                    _ => { println!("  residual undecided"); return; } } } }
    }
    let progs = Progs::new(); let mut shapes = [0usize; 3]; let (mut checks, mut dag_ins) = (0usize, 0usize);
    for (op, is_kept) in kept.iter().map(|o| (o, true)).chain(ops.iter().rev().map(|o| (o, false))) { match op {
        Op::Peel(v) => { col[*v] = *avail(*v, &adj, &col).first().unwrap(); }
        Op::Ert(vs) => { if !rubin_absorb(vs, &adj, &mut col, &mut shapes) { println!("  constructive Rubin colouring FAILED on |S|={}", vs.len()); return; } }
        Op::Region(s_, f, sp) => {
            // predicate check: N(β) ⇔ ¬extendable, on the actual boundary colouring and on every single merge y_j := y_i (|∂| ≤ 10)
            let prog = sp.as_ref().filter(|_| !f.bd.is_empty()).map(|a| n_program(f, a)); if let Some(p) = &prog { dag_ins += p.instruction_count(); }
            let base: Vec<usize> = f.bd.iter().map(|&u| col[u]).collect(); let mut variants = vec![base.clone()];
            if f.bd.len() <= 10 { for i in 0..base.len() { for j in 0..base.len() { if i != j { let mut b = base.clone(); b[j] = base[i]; variants.push(b); } } } }
            for (k, b) in variants.iter().enumerate() { let mut c2 = col.clone(); for (i, &u) in f.bd.iter().enumerate() { c2[u] = b[i]; } for &v in s_ { c2[v] = NONE; }
                let ok = contract(&progs, s_, &adj, &mut c2).0; let y: Vec<(u128, u128)> = b.iter().map(|&c| ENC[c]).collect(); let nd = n_direct(f, &y);
                if let Some(p) = &prog { let row: Vec<bool> = y.iter().flat_map(|&(x0, x1)| [x0 == 1, x1 == 1]).collect(); assert_eq!(run(p, &row, &progs.runs)[0], nd, "DAG and direct N disagree"); }
                assert_eq!(nd, !ok, "N(β) ≠ ¬extendable on |S|={} variant {}", s_.len(), k); checks += 1; if k == 0 && !is_kept { col = c2; } } } } }
    println!("  N(β) ⇔ ¬extendable verified on {} boundary colourings (direct, DAG {} instructions total, Boolean-DAG contraction); Rubin cores even {}, even+chord {}, other {}", checks, dag_ins, shapes[0], shapes[1], shapes[2]);
    println!("  colouring reconstructed, proper on the original graph: {}", g.es.iter().all(|&(u, v)| col[u] != col[v] && col[u] < 3));
}
