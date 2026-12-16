// PNP-001 T317 — constructive degree-list colouring (ERT/Brooks/Lovász steps) and exact Gallai block-tree contraction
// with Boolean 3×3 transfer matrices; extension counts through RustedDuck ir::Session (shared expression DAG, unmodified,
// pinned rev 3c6ae53). Lean: lean/T317_GallaiContraction.lean. Usage: t317 <graph> [branch_nodes].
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

/// Constructive degree-list colouring of connected w with |avail(v)| ≥ deg_w(v). Returns false only on tight Gallai trees.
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
struct Gal<'a> { adj: &'a [Set], col: &'a [usize], vb: HashMap<usize, Vec<usize>>, bl: Vec<(Set, Vec<(usize, usize)>)>, mask: HashMap<usize, [bool; 3]>, cnt: HashMap<usize, [NodeId; 3]> }
impl<'a> Gal<'a> {
    fn cycle_from(&self, b: usize, v: usize) -> Vec<usize> { let (bv, es) = (&self.bl[b].0, &self.bl[b].1); let mut walk = vec![v]; let mut prev = NONE;
        while walk.len() < bv.len() { let cur = *walk.last().unwrap(); let nx = es.iter().filter_map(|&(a, c)| if a == cur { Some(c) } else if c == cur { Some(a) } else { None }).find(|&u| u != prev && !walk.contains(&u)).unwrap(); prev = cur; walk.push(nx); }
        walk[1..].to_vec() }
    fn vertex(&mut self, v: usize, pb: usize, s: &mut Session) -> ([bool; 3], [NodeId; 3]) {
        let al = avail(v, self.adj, self.col); let mut m = [0, 1, 2].map(|c| al.contains(&c)); let one = s.constant(1); let zero = s.constant(0);
        let mut n = [0, 1, 2].map(|c| if m[c] { one } else { zero });
        for b in self.vb[&v].clone() { if b == pb { continue; } let (bm, bn) = self.block(b, v, s); for c in 0..3 { m[c] &= bm[c]; n[c] = s.product(&[n[c], bn[c]]).unwrap(); } }
        self.mask.insert(v, m); self.cnt.insert(v, n); (m, n) }
    fn block(&mut self, b: usize, v: usize, s: &mut Session) -> ([bool; 3], [NodeId; 3]) {
        let k = self.bl[b].0.len(); let zero = s.constant(0);
        if kind(&self.bl[b]) == "complete" && k >= 4 { return ([false; 3], [zero; 3]); } // K4: T317 k4_mask
        let path = self.cycle_from(b, v); let ch: Vec<([bool; 3], [NodeId; 3])> = path.iter().map(|&u| self.vertex(u, b, s)).collect();
        if k == 2 { let (cm, cn) = ch[0]; return ([0, 1, 2].map(|c| (0..3).any(|d| d != c && cm[d])), [0, 1, 2].map(|c| { let t: Vec<NodeId> = (0..3).filter(|&d| d != c).map(|d| cn[d]).collect(); s.sum(&t).unwrap() })); }
        // odd cycle: T = D · diag(m1) · D ⋯ diag(mk) · D, mask = diagonal (T317 trans_iff / cycle_mask)
        let one = s.constant(1); let mut tb = [[false; 3]; 3]; let mut tn = [[zero; 3]; 3]; for a in 0..3 { for c in 0..3 { tb[a][c] = a != c; tn[a][c] = if a != c { one } else { zero }; } }
        for (cm, cn) in ch { let mut nb = [[false; 3]; 3]; let mut nn = [[zero; 3]; 3];
            for a in 0..3 { for c in 0..3 { nb[a][c] = (0..3).any(|j| j != c && tb[a][j] && cm[j]);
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
fn contract(s_: &Set, adj: &[Set], col: &mut Vec<usize>) -> (bool, usize, u128) {
    let bl = blocks(s_, adj); let mut vb: HashMap<usize, Vec<usize>> = s_.iter().map(|&v| (v, vec![])).collect();
    for (i, b) in bl.iter().enumerate() { for &v in &b.0 { vb.get_mut(&v).unwrap().push(i); } }
    let mut sess = Session::new(budget()); let snapshot = col.clone(); let mut g = Gal { adj, col: &snapshot, vb, bl, mask: HashMap::new(), cnt: HashMap::new() };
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
            let (ok, nd, _) = contract(s_, &adj, &mut col); nodes_dag += nd; table_digits += bd.len() as f64 * 3f64.log10();
            if !ok { conflict = Some((s_.clone(), bd)); break; } }
        let Some((s_, bd)) = conflict else { println!("  Gallai contraction: {} regions, DAG nodes {}, boundary tables avoided ≈ 10^{:.1} entries, learned defects {} in {} rounds", gal.len(), nodes_dag, table_digits, learned.len(), round); break; };
        let pat: Vec<usize> = bd.iter().map(|&u| col[u]).collect(); let cls: BTreeSet<usize> = pat.iter().cloned().collect();
        let pairs: Vec<(usize, usize)> = (0..bd.len()).flat_map(|i| (i + 1..bd.len()).map(move |j| (i, j))).filter(|&(i, j)| pat[i] == pat[j]).collect();
        if bd.len() - cls.len() != 1 { println!("  undecided: Gallai conflict |S|={} |∂|={} with pattern of codimension {} > 2 (not a branch.rs defect)", s_.len(), bd.len(), 2 * (bd.len() - cls.len())); return; }
        // coarser patterns: all maps of the colour classes onto ≤ 3 colours (constant number), each must be non-extendable
        let cl: Vec<usize> = cls.into_iter().collect(); let mut sound = true;
        for f in 0..27usize { let img: Vec<usize> = (0..cl.len()).map(|i| (f / 3usize.pow(i as u32)) % 3).collect(); if (cl.len()..3).any(|i| (f / 3usize.pow(i as u32)) % 3 != 0) { continue; }
            let mut c2 = col.clone(); for (i, &u) in bd.iter().enumerate() { c2[u] = img[cl.iter().position(|&c| c == pat[i]).unwrap()]; } for &v in &s_ { c2[v] = NONE; }
            if contract(&s_, &adj, &mut c2).0 { sound = false; break; } }
        if !sound { println!("  undecided: Gallai conflict not closed under coarsening; codim-2 learning unsound here"); return; }
        let (i, j) = pairs[0]; println!("  round {}: Gallai region |S|={} |∂|={} learned interface defect y_{} = y_{}", round, s_.len(), bd.len(), bd[i], bd[j]); learned.push((bd[i], bd[j]));
    }
    for (is_ert, vs) in ops.iter().rev() { if *is_ert { if !dlc(vs, &adj, &mut col) { println!("  constructive ERT colouring FAILED on |S|={}", vs.len()); return; } }
        else { let v = *vs.iter().next().unwrap(); col[v] = *avail(v, &adj, &col).first().unwrap(); } }
    println!("  colouring reconstructed (no width limit for absorbed regions), proper: {}", g.es.iter().all(|&(u, v)| col[u] != col[v] && col[u] < 3));
}
