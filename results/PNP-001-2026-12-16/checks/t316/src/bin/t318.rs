// PNP-001 T318 — constructive Rubin absorption (minimal induced non-Gallai core by one-pass deletion, greedy toward
// the core, core from its degree lists); Gallai masks through RustedDuck expression::ExpressionProgram (hash-consed
// Boolean DAG); counts through ir::Session; symbolic boundary masks for conditional absorption. RustedDuck unmodified,
// pinned rev 3c6ae53. Lean: lean/T317_GallaiContraction.lean, lean/T318_RubinAbsorption.lean. Usage: t318 <graph> [nodes].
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
use std::collections::{BTreeSet, HashMap, VecDeque};
use rustedduck::expression::{Expression, ExpressionProgram};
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

fn main() {
    let a: Vec<String> = std::env::args().collect();
    // rimhub:k — odd rim C_k (a Gallai region of degree-3 vertices) whose vertex i is joined to hub i mod 2
    let g = if let Some(k) = a[1].strip_prefix("rimhub:") { let k: usize = k.parse().unwrap(); norm(k + 2, (0..k).flat_map(|i| [(i, (i + 1) % k), (i, k + i % 2)]).collect()) } else { graph(&a[1]) }; let nodes: usize = a.get(2).map_or(1 << 20, |x| x.parse().unwrap()); let n = g.n;
    let mut adj = vec![Set::new(); n]; for &(u, v) in &g.es { adj[u].insert(v); adj[v].insert(u); }
    let mut alive = vec![true; n]; let mut ops: Vec<(bool, Set)> = vec![];
    let deg = |v: usize, al: &Vec<bool>| adj[v].iter().filter(|&&u| al[u]).count();
    loop { let mut changed = false; let mut st: Vec<usize> = (0..n).filter(|&v| alive[v] && deg(v, &alive) <= 2).collect();
        while let Some(v) = st.pop() { if !alive[v] || deg(v, &alive) > 2 { continue; } alive[v] = false; ops.push((false, [v].into())); changed = true; for &u in &adj[v] { if alive[u] { st.push(u); } } }
        let live3: Set = (0..n).filter(|&v| alive[v] && deg(v, &alive) == 3).collect();
        for c in components(&live3, &adj) { if blocks(&c, &adj).iter().any(|b| { let k = kind(b); k == "good" || k == "even" }) { for &v in &c { alive[v] = false; } ops.push((true, c)); changed = true; } }
        if !changed { break; } }
    let res: Set = (0..n).filter(|&v| alive[v]).collect(); let res3: Set = res.iter().cloned().filter(|&v| deg(v, &alive) == 3).collect();
    let gal = components(&res3, &adj); let core4: Vec<usize> = res.iter().cloned().filter(|v| !res3.contains(v)).collect();
    println!("{}: n={} m={} peeled={} ERT-absorbed={} ({} regions) residual={} = deg≥4 core {} + {} Gallai regions ({} vertices)", a[1], n, g.es.len(),
        ops.iter().filter(|o| !o.0).count(), ops.iter().filter(|o| o.0).map(|o| o.1.len()).sum::<usize>(), ops.iter().filter(|o| o.0).count(), res.len(), core4.len(), gal.len(), res3.len());
    // degree-4 conditional absorption candidates (T317 deg4_condition): non-Gallai components of deg≤4 residual vertices
    let res4: Set = res.iter().cloned().filter(|&v| deg(v, &alive) <= 4).collect(); let mut cand = vec![];
    for c in components(&res4, &adj) { if c.iter().any(|&v| deg(v, &alive) == 4) && blocks(&c, &adj).iter().any(|b| { let k = kind(b); k == "good" || k == "even" }) {
            let need: Vec<usize> = c.iter().cloned().filter(|&v| deg(v, &alive) == 4).collect(); let ok_out = need.iter().all(|&v| adj[v].iter().filter(|&&u| alive[u] && !c.contains(&u)).count() >= 2); cand.push((c, need, ok_out)); } }
    println!("  deg-4 conditional candidates: {} regions, sizes {:?}, all deg-4 vertices with ≥2 outside nbrs: {:?}", cand.len(), cand.iter().map(|c| c.0.len()).collect::<Vec<_>>(), cand.iter().map(|c| c.2).collect::<Vec<_>>());
    let mut col = vec![NONE; n];
    let progs = Progs::new(); let mut shapes = [0usize; 3];
    let phis = symbolic_conditions(&res, &alive, &adj);
    let (target, gal_contract): (Vec<usize>, bool) = if res.len() <= 64 { (res.iter().cloned().collect(), false) } else { (core4.clone(), true) };
    // core decision + Gallai interface learning: a conflict pattern P with one merged pair (a,b) is learned as the codim-2
    // defect y_a = y_b only if every coarser boundary pattern is also non-extendable (≤ Bell(3) = 5 checks, colour symmetry)
    let mut learned: Vec<(usize, usize)> = vec![];
    for round in 0..=target.len() * target.len() {
        for v in 0..n { col[v] = NONE; }
        if !target.is_empty() { match solve_cover(&adj, &target, &col, nodes, &learned) { Ok(Some(c)) => { for (i, &v) in target.iter().enumerate() { col[v] = c[i]; } },
                Ok(None) => { println!("  {} NOT 3-colourable under {} learned interface defects (RustedDuck decide_cover, exact) ⇒ graph not 3-colourable", if gal_contract { "deg≥4 core" } else { "residual" }, learned.len()); return; }
                Err(e) => { println!("  residual undecided: {}", e); return; } } }
        let mut conflict = None; let (mut nodes_dag, mut table_digits) = (0usize, 0f64);
        for s_ in &gal { for &v in s_ { col[v] = NONE; } let bd: Vec<usize> = s_.iter().flat_map(|&v| adj[v].iter().cloned()).filter(|u| !s_.contains(u) && alive[*u]).collect::<Set>().into_iter().collect();
            let (ok, nd, _) = contract(&progs, s_, &adj, &mut col); nodes_dag += nd; table_digits += bd.len() as f64 * 3f64.log10();
            if !ok { conflict = Some((s_.clone(), bd)); break; } }
        let Some((s_, bd)) = conflict else { println!("  Gallai contraction: {} regions, DAG nodes {}, boundary tables avoided ≈ 10^{:.1} entries, learned defects {} in {} rounds", gal.len(), nodes_dag, table_digits, learned.len(), round); break; };
        let pat: Vec<usize> = bd.iter().map(|&u| col[u]).collect(); let cls: BTreeSet<usize> = pat.iter().cloned().collect();
        let pairs: Vec<(usize, usize)> = (0..bd.len()).flat_map(|i| (i + 1..bd.len()).map(move |j| (i, j))).filter(|&(i, j)| pat[i] == pat[j]).collect();
        if bd.len() - cls.len() != 1 { println!("  undecided: Gallai conflict |S|={} |∂|={} with pattern of codimension {} > 2 (not a branch.rs defect)", s_.len(), bd.len(), 2 * (bd.len() - cls.len())); return; }
        // coarser patterns: all maps of the colour classes onto ≤ 3 colours (constant number), each must be non-extendable
        let cl: Vec<usize> = cls.into_iter().collect(); let mut sound = true;
        for f in 0..27usize { let img: Vec<usize> = (0..cl.len()).map(|i| (f / 3usize.pow(i as u32)) % 3).collect(); if (cl.len()..3).any(|i| (f / 3usize.pow(i as u32)) % 3 != 0) { continue; }
            let mut c2 = col.clone(); for (i, &u) in bd.iter().enumerate() { c2[u] = img[cl.iter().position(|&c| c == pat[i]).unwrap()]; } for &v in &s_ { c2[v] = NONE; }
            if contract(&progs, &s_, &adj, &mut c2).0 { sound = false; break; } }
        if !sound { println!("  undecided: Gallai conflict not closed under coarsening; codim-2 learning unsound here"); return; }
        let (i, j) = pairs[0]; println!("  round {}: Gallai region |S|={} |∂|={} learned interface defect y_{} = y_{}", round, s_.len(), bd.len(), bd[i], bd[j]); learned.push((bd[i], bd[j]));
    }
    for (is_ert, vs) in ops.iter().rev() { if *is_ert { if !rubin_absorb(vs, &adj, &mut col, &mut shapes) { println!("  constructive Rubin colouring FAILED on |S|={}", vs.len()); return; } }
        else { let v = *vs.iter().next().unwrap(); col[v] = *avail(v, &adj, &col).first().unwrap(); } }
    println!("  Rubin cores used: even cycles {}, even cycles + one chord {}, other {} (Rubin lemma predicts other = 0)", shapes[0], shapes[1], shapes[2]);
    println!("  Boolean DAG kernel: programs edge/step/and = {}/{}/{} instructions, executions {}", progs.edge.instruction_count(), progs.step.instruction_count(), progs.and.instruction_count(), progs.runs.get());
    for (k, (prog, bd, _)) in phis.iter().enumerate() { let cr = &col; let row: Vec<bool> = bd.iter().flat_map(|&u| (0..3).map(move |c| cr[u] == c)).collect(); let r = run(prog, &row, &progs.runs); println!("  residual Rubin core {}: Φ_K holds on the found colouring: {}", k, r[0]); }
    println!("  colouring reconstructed (no width limit for absorbed regions), proper: {}", g.es.iter().all(|&(u, v)| col[u] != col[v] && col[u] < 3));
}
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
fn symbolic_conditions(res: &Set, alive: &[bool], adj: &[Set]) -> Vec<(ExpressionProgram, Vec<usize>, usize)> {
    let mut out = vec![];
    for comp in components(res, adj) { if !non_gallai(&comp, adj) { continue; } let k = rubin_core(&comp, adj);
        let bd: Vec<usize> = k.iter().flat_map(|&v| adj[v].iter().cloned()).filter(|u| alive[*u] && !k.contains(u)).collect::<Set>().into_iter().collect();
        let bi: HashMap<usize, usize> = bd.iter().enumerate().map(|(i, &u)| (u, i)).collect(); let mut phi = Expression::Literal(Some(1)); let (mut codim, mut sat) = (0usize, true);
        for &v in &k { let outs: Vec<usize> = adj[v].iter().cloned().filter(|u| alive[*u] && !k.contains(u)).collect(); if outs.is_empty() { continue; }
            let seen: Vec<Expression> = (0..3).map(|c| outs.iter().map(|&u| e_col(3 * bi[&u] + c)).reduce(e_or).unwrap()).collect();
            let cond = if degw(v, adj, &k) >= 3 { sat = false; e_not(e_or(e_or(seen[0].clone(), seen[1].clone()), seen[2].clone())) } // T318 deg3_mask
                else { codim += 2 * (outs.len() - 1); e_and(e_and(e_not(e_and(seen[0].clone(), seen[1].clone())), e_not(e_and(seen[0].clone(), seen[2].clone()))), e_not(e_and(seen[1].clone(), seen[2].clone()))) }; // deg2_mask
            phi = e_and(phi, cond); }
        let prog = ExpressionProgram::compile(3 * bd.len(), &[phi]).unwrap();
        println!("  residual Rubin core |K|={} edges={} |∂K|={}: Φ_K DAG {} instructions; {}", k.len(), k.iter().map(|&v| degw(v, adj, &k)).sum::<usize>() / 2, bd.len(), prog.instruction_count(),
            if sat { format!("Φ_K = affine subspace of codimension {} (equalities y_a = y_b)", codim) } else { "Φ_K unsatisfiable (a chord vertex has outside neighbours)".to_string() });
        out.push((prog, bd, codim)); }
    out }
