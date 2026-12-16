// PNP-001 T363 §15 (Claude, 2026-12-05): factor selection for the V26 Thm 5.1 residual  ℓ_j·k_j = 0.
// Combines  FORCING (sound conditional refutation, oracle = Thm 5.1 propagation),
//           INDEPENDENCE (Rado / matroid intersection: partition matroid × linear matroid mod S) with the
//                         core reduction SAT(I) ⇔ SAT(core S*)  (Theorem 15.2, self-certified at runtime),
//           COMMITTING (T269 Prop 269.4 / T361 estimator, Bonferroni order K, per V26-Thm-7.1 block of the core).
// No witness is used anywhere; every SAT answer is verified against the CNF; UNSAT only from sound refutations;
// otherwise STALL (not an UNSAT certificate, not a lower bound).
//   factorsel <cnf 0-based triples> [K=3]        |   factorsel selftest
use std::collections::{HashMap, VecDeque};
type B = Vec<u64>;
#[derive(Clone)] struct Sys { n: usize, rows: Vec<B>, piv: Vec<usize> }
fn bit(v: &B, i: usize) -> bool { v[i / 64] >> (i % 64) & 1 == 1 }
// env flags read once (hot loops called std::env::var per iteration; 2026-12-16 profiling)
fn flag(name: &str) -> bool { static C: std::sync::OnceLock<std::collections::HashSet<String>> = std::sync::OnceLock::new();
    C.get_or_init(|| std::env::vars().map(|(k, _)| k).collect()).contains(name) }
// first set bit among coordinates 0..n (word scan; same result as (0..n).find(|&i| bit(w, i)))
fn first_bit(w: &B, n: usize) -> Option<usize> { for (k, &x) in w.iter().enumerate() { let base = k * 64; if base >= n { return None; }
    let mut x = x; if base + 64 > n { x &= (1u64 << (n - base)) - 1; } if x != 0 { return Some(base + x.trailing_zeros() as usize); } } None }
fn flip(v: &mut B, i: usize) { v[i / 64] ^= 1 << (i % 64); }
fn xor(a: &mut B, b: &B) { for (x, y) in a.iter_mut().zip(b) { *x ^= y; } }
fn coeff_zero(v: &B, n: usize) -> bool { (0..n).all(|i| !bit(v, i)) } // ponytail: O(n) scan, word scan if hot
impl Sys {
    fn new(n: usize) -> Self { Sys { n, rows: vec![], piv: vec![] } }
    fn unit(&self, i: usize, rhs: bool) -> B { let mut v = vec![0u64; (self.n + 64) / 64]; flip(&mut v, i); if rhs { flip(&mut v, self.n); } v }
    fn reduce(&self, v: &B) -> B { let mut w = v.clone(); for (r, &p) in self.rows.iter().zip(&self.piv) { if bit(&w, p) { xor(&mut w, r); } } w }
    // Ok(true) new row, Ok(false) redundant, Err inconsistent
    fn add(&mut self, v: &B) -> Result<bool, ()> { let w = self.reduce(v);
        match first_bit(&w, self.n) { Some(p) => { self.rows.push(w); self.piv.push(p); Ok(true) } None => if bit(&w, self.n) { Err(()) } else { Ok(false) } } }
    fn solve(&self) -> Vec<bool> { let mut x = vec![false; self.n];
        for (r, &p) in self.rows.iter().zip(&self.piv).rev() { let mut s = bit(r, self.n); for i in 0..self.n { if i != p && bit(r, i) && x[i] { s = !s; } } x[p] = s; } x }
}
#[derive(Clone, Copy, PartialEq, Debug)] enum Cls { Empty, Full, Half, Two }
// classify clause-defect {x_a=x_b=x_c=1} relative to S; returns class and (for Half) the equation to add, (for Two) the two option equations
fn classify(s: &Sys, t: &[usize; 3]) -> (Cls, Vec<B>) {
    let res: Vec<B> = t.iter().map(|&i| s.reduce(&s.unit(i, true))).collect();
    let mut tmp = Sys::new(s.n); let mut ind = vec![];
    for r in &res { match tmp.add(r) { Err(()) => return (Cls::Empty, vec![]), Ok(true) => ind.push(r.clone()), Ok(false) => {} } }
    let mut opts: Vec<B> = ind.iter().map(|r| { let mut o = r.clone(); flip(&mut o, s.n); o }).collect(); // option: residual equation negated
    match ind.len() { 0 => (Cls::Full, vec![]), 1 => (Cls::Half, opts), 2 => (Cls::Two, std::mem::take(&mut opts)), _ => panic!("codim 3 contradicts V26 Thm 5.1") }
}
// V26 Thm 5.1 fixpoint. Err = refuted. Ok(active Two-defects with options)
fn propagate(s: &mut Sys, h: &[[usize; 3]], act: &[usize]) -> Result<Vec<(usize, Vec<B>)>, ()> {
    loop { let mut out = vec![]; let mut changed = false;
        for &j in act { let (c, e) = classify(s, &h[j]);
            match c { Cls::Full => return Err(()), Cls::Empty => {}, Cls::Two => out.push((j, e)),
                      Cls::Half => { s.add(&e[0]).map_err(|_| ())?; changed = true; } } }
        if !changed { return Ok(out); } }
}
// ---------- T363 §16 phase-cancellation closure: affine members of span{q_j} restricted to S (V26 Thm 6.2 space Q) ----------
// q_j = f_{e0}·f_{e1} with f_e(z) = a·z + c on the free coordinates z of S. Eliminate the quadratic monomials over
// span{q_j}; every combination with zero quadratic part is an affine function that vanishes on Sol: add it to S.
// Constant 1 = refutation. Returns Ok(true) iff S grew.
static SDIM: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
static CN: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
static F2N: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
static RN: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
static CSN: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
static TRACE: std::sync::Mutex<Vec<B>> = std::sync::Mutex::new(Vec::new());
static STALLID: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
thread_local! { static EXACT: std::cell::RefCell<Option<u64>> = const { std::cell::RefCell::new(None) }; static EXACTRES: std::cell::RefCell<Option<bool>> = const { std::cell::RefCell::new(None) }; }
static XN: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
fn extract(s: &mut Sys, act: &[(usize, Vec<B>)]) -> Result<bool, ()> {
    let n = s.n; let piv: std::collections::HashSet<usize> = s.piv.iter().copied().collect();
    let fv: Vec<usize> = (0..n).filter(|i| !piv.contains(i)).collect(); let d = fv.len(); let len = d * d + d + 1; let w = (len + 63) / 64;
    let aff = |e: &B| -> (Vec<bool>, bool) { let r = s.reduce(e); (fv.iter().map(|&i| bit(&r, i)).collect(), bit(&r, n)) };
    let mut basis: Vec<(usize, B)> = vec![]; let mut grew = false; let mut eqs: Vec<B> = vec![];
    for (_, e) in act { let ((a, c), (b, dd)) = (aff(&e[0]), aff(&e[1])); let mut r = vec![0u64; w];
        for i in 0..d { if !a[i] { continue; } for k in 0..d { if b[k] { if i == k { flip(&mut r, d * d + i) } else { let (p, q) = (i.min(k), i.max(k)); flip(&mut r, p * d + q) } } } }
        for i in 0..d { if dd && a[i] { flip(&mut r, d * d + i) } if c && b[i] { flip(&mut r, d * d + i) } } if c && dd { flip(&mut r, len - 1) }
        for (p, br) in &basis { if bit(&r, *p) { xor(&mut r, br); } }
        match (0..len).find(|&i| bit(&r, i)) { None => {}, Some(p) if p < d * d => basis.push((p, r)),
            Some(_) => { let mut v = vec![0u64; (n + 64) / 64]; for i in 0..d { if bit(&r, d * d + i) { flip(&mut v, fv[i]); } } if bit(&r, len - 1) { flip(&mut v, n); } eqs.push(v); } } }
    for v in eqs { if s.add(&v)? { grew = true; XN.fetch_add(1, std::sync::atomic::Ordering::Relaxed); } } Ok(grew)
}
// ---------- T363 §18 affine retraction certificate (owner 2026-12-05: Aranda-Corral / Gemini / Järvisalo-Biere unification) ----------
// Commit "option e holds" (ℓ = f_e = 0) is satisfiability-preserving if some direction d of S with a·d = 1 makes
// R(z) = z + ℓ(z)·d map Sol into Sol.  q_j(Rz) = q_j(z) + ℓ(z)·r_j(z), r_j = α_j k_j + β_j ℓ_j + α_jβ_j (α_j = a_j·d,
// β_j = b_j·d) is AFFINE for fixed (α_j,β_j); it suffices that r_j vanishes on S1 = Cl(S ∧ ℓ=1) ⊇ Sol ∩ {ℓ=1}.
// Per defect the admissible (α_j,β_j) are (0,0) plus those whose r_j is implied on S1; we keep a linear subset
// -> one Gaussian system in d.  Returns true iff a certificate exists (or the branch ℓ=1 is refuted outright).
fn retract(s: &Sys, h: &[[usize; 3]], act: &[(usize, Vec<B>)], e: &B) -> bool { retract_o(s, h, act, e, None) }
// pts = Some(points of Sol ∩ {ℓ=1}) replaces Cl(S ∧ ℓ=1) by the exact set (lab oracle, n ≤ 63, diagnostics only)
fn retract_o(s: &Sys, h: &[[usize; 3]], act: &[(usize, Vec<B>)], e: &B, pts: Option<&[usize]>) -> bool {
    let n = s.n; let mut ne = e.clone(); flip(&mut ne, n); let mut s1 = s.clone();
    if s1.add(&ne).is_err() { return true; }
    let ids: Vec<usize> = act.iter().map(|a| a.0).collect(); if close(&mut s1, h, &ids).is_err() { return true; }
    let zero = |v: &B| match pts { None => { let w = s1.reduce(v); (0..=n).all(|i| !bit(&w, i)) },
        Some(p) => p.iter().all(|&x| { let mut val = bit(v, n); for i in 0..n { if bit(v, i) && x >> i & 1 == 1 { val = !val; } } !val }) };
    let mut ds = Sys::new(n); for r in &s.rows { let _ = ds.add(&coef(r, n)); } // d in direction space of S
    let lin = |v: &B, rhs: bool| { let mut w = coef(v, n); if rhs { flip(&mut w, n); } w };
    if ds.add(&lin(e, true)).is_err() { return false; } // a·d = 1
    let mut choice: Vec<Vec<Vec<B>>> = vec![];
    for (_, o) in act { let mut c = o[0].clone(); xor(&mut c, &o[1]); flip(&mut c, n);
        let (z0, z1, z2) = (zero(&o[0]), zero(&o[1]), zero(&c)); let (al, be) = (lin(&o[0], false), lin(&o[1], false));
        let mut ab = al.clone(); xor(&mut ab, &be);
        // admissible sets with a choice (NAND-type: two implied forms) become a selection; others are linear rows
        let alts: Vec<Vec<B>> = if z0 && z1 && z2 && EXACT.with(|c| c.borrow().is_some()) { vec![vec![]] } else if z0 && z1 { vec![vec![be.clone()], vec![al.clone()]] } else if z1 && z2 { vec![vec![be.clone()], vec![ab.clone()]] } else if z0 && z2 { vec![vec![al.clone()], vec![ab.clone()]] }
            else if z1 { vec![vec![be.clone()]] } else if z0 { vec![vec![al.clone()]] } else if z2 { vec![vec![ab.clone()]] } else { vec![vec![al.clone(), be.clone()]] };
        if alts.len() == 1 { for r in &alts[0] { if ds.add(r).is_err() { return false; } } } else { choice.push(alts); } }
    if let Some(cap) = EXACT.with(|c| *c.borrow()) { // exact DFS over all admissible choices (Thm 7.12 search space), node cap
        fn dfs(ds: &Sys, ch: &[Vec<Vec<B>>], i: usize, nodes: &mut u64, cap: u64) -> Option<bool> { *nodes += 1; if *nodes > cap { return None; } if i == ch.len() { return Some(true); }
            let mut unk = false; for alt in &ch[i] { let mut t = ds.clone(); if alt.iter().all(|r| t.add(r).is_ok()) { match dfs(&t, ch, i + 1, nodes, cap) { Some(true) => return Some(true), None => unk = true, _ => {} } } }
            if unk { None } else { Some(false) } }
        let mut nodes = 0; let r = dfs(&ds, &choice, 0, &mut nodes, cap); EXACTRES.with(|c| *c.borrow_mut() = r); return r == Some(true); }
    // T363 §20: the certificate search is itself a factor selection (product-zero pairs) in direction space; greedy, not complete
    for alts in choice { let mut ok = false; for alt in &alts { let mut t = ds.clone(); if alt.iter().all(|r| t.add(r).is_ok()) { ds = t; ok = true; break; } } if !ok { return false; } }
    true
}
// propagation closure used everywhere; PHASE=1 interleaves V26 Thm 5.1 propagation with phase-cancellation extraction
fn close(s: &mut Sys, h: &[[usize; 3]], act: &[usize]) -> Result<Vec<(usize, Vec<B>)>, ()> {
    loop { let a = propagate(s, h, act)?; if !flag("PHASE") || !extract(s, &a)? { return Ok(a); } }
}
// ---------- linear matroid mod S on option vectors (coefficients only) ----------
fn coef(v: &B, n: usize) -> B { let mut w = v.clone(); if bit(&w, n) { flip(&mut w, n); } w }
fn span_of(s: &Sys) -> Sys { let mut z = Sys::new(s.n); for r in &s.rows { let _ = z.add(&coef(r, s.n)); } z }
// max independent transversal; returns (chosen option per defect index or None, reached defects in final exchange graph)
fn rado(base: &Sys, opts: &[(usize, Vec<B>)]) -> (Vec<Option<usize>>, Vec<bool>) {
    let n = base.n; let m = opts.len(); let el: Vec<(usize, usize)> = (0..m).flat_map(|d| (0..2).map(move |o| (d, o))).collect();
    let mut ch: Vec<Option<usize>> = vec![None; m];
    loop {
        // basis of base + I with tracking over I-elements
        let ine: Vec<usize> = (0..el.len()).filter(|&e| ch[el[e].0] == Some(el[e].1)).collect(); let k = ine.len();
        let sys = base.clone(); let mut trk_rows: Vec<(B, Vec<bool>, usize)> = vec![];
        for (ii, &e) in ine.iter().enumerate() { let mut w = sys.reduce(&coef(&opts[el[e].0].1[el[e].1], n)); let mut t = vec![false; k]; t[ii] = true;
            for (r, tt, p) in &trk_rows { if bit(&w, *p) { xor(&mut w, r); for q in 0..k { t[q] ^= tt[q]; } } }
            let p = (0..n).find(|&i| bit(&w, i)).expect("I dependent"); trk_rows.push((w, t, p)); }
        let mut x2 = vec![false; el.len()]; let mut circ: HashMap<usize, Vec<usize>> = HashMap::new();
        for e in 0..el.len() { if ch[el[e].0] == Some(el[e].1) { continue; } let mut w = sys.reduce(&coef(&opts[el[e].0].1[el[e].1], n)); let mut t = vec![false; k];
            for (r, tt, p) in &trk_rows { if bit(&w, *p) { xor(&mut w, r); for q in 0..k { t[q] ^= tt[q]; } } }
            if coeff_zero(&w, n) { circ.insert(e, (0..k).filter(|&q| t[q]).map(|q| ine[q]).collect()); } else { x2[e] = true; } }
        // BFS: sources X1 = elements of uncovered defects; y->x (x in circuit of y); x->y' (same defect, y' not in I)
        let mut prev = vec![usize::MAX; el.len()]; let mut seen = vec![false; el.len()]; let mut dq = VecDeque::new();
        for e in 0..el.len() { if ch[el[e].0].is_none() { seen[e] = true; dq.push_back(e); } }
        let mut hit = None;
        while let Some(u) = dq.pop_front() { let in_i = ch[el[u].0] == Some(el[u].1);
            if !in_i && x2[u] { hit = Some(u); break; }
            let nb: Vec<usize> = if in_i { vec![2 * el[u].0 + 1 - el[u].1] } else { circ.get(&u).cloned().unwrap_or_default() };
            for v in nb { if !seen[v] { seen[v] = true; prev[v] = u; dq.push_back(v); } } }
        match hit { Some(mut u) => { let mut path = vec![]; loop { path.push(u); if prev[u] == usize::MAX { break; } u = prev[u]; }
                let was: Vec<bool> = path.iter().map(|&e| ch[el[e].0] == Some(el[e].1)).collect();
                for (pi, &e) in path.iter().enumerate() { if was[pi] { ch[el[e].0] = None; } }
                for (pi, &e) in path.iter().enumerate() { if !was[pi] { ch[el[e].0] = Some(el[e].1); } }
                // path alternates: non-I elements become chosen; I elements removed (their defect is re-covered by the next non-I element of the same defect)
            }
            None => { let mut reached = vec![false; m]; for e in 0..el.len() { if seen[e] { reached[el[e].0] = true; } } return (ch, reached); } }
    }
}
fn rank_mod(base: &Sys, vs: &[B]) -> usize { let mut s = span_of(base); vs.iter().filter(|v| s.add(&coef(v, base.n)).unwrap_or(false)).count() }
// ---------- Bonferroni estimator of order K (odd) on defect set D relative to S; returns scaled integer φ_K ----------
fn phi(s: &Sys, h: &[[usize; 3]], d: &[usize], kmax: usize) -> i128 {
    let sc = 2 * kmax; let mut tot: i128 = 1 << sc; // |S| scaled
    let mut stack: Vec<(usize, Vec<usize>)> = d.iter().enumerate().map(|(i, _)| (i, vec![i])).collect();
    while let Some((last, t)) = stack.pop() {
        let mut ss = s.clone(); let mut ok = true; let mut cod = 0;
        for &i in &t { for &v in &h[d[i]] { match ss.add(&ss.unit(v, true)) { Err(()) => { ok = false; break; } Ok(true) => cod += 1, Ok(false) => {} } } if !ok { break; } }
        if !ok { continue; } // empty intersection: term 0, and all supersets are empty too
        let sign: i128 = if t.len() % 2 == 1 { -1 } else { 1 }; tot += sign * if cod <= sc { 1i128 << (sc - cod) } else { 0 };
        if t.len() < kmax { for j in last + 1..d.len() { let mut t2 = t.clone(); t2.push(j); stack.push((j, t2)); } } }
    tot
}
// descent (Prop 269.4): fix free variables keeping φ_K>0; returns a point of S avoiding all B_j (j in d)
fn descent(s: &Sys, h: &[[usize; 3]], d: &[usize], k: usize) -> Vec<bool> {
    let mut cur = s.clone();
    for v in 0..s.n { let w = cur.reduce(&cur.unit(v, false)); if coeff_zero(&w, s.n) { continue; } // v determined
        let mut c0 = cur.clone(); c0.add(&cur.unit(v, false)).unwrap();
        if phi(&c0, h, d, k) > 0 { cur = c0; } else { let mut c1 = cur.clone(); c1.add(&cur.unit(v, true)).unwrap(); assert!(phi(&c1, h, d, k) > 0, "additivity violated"); cur = c1; } }
    cur.solve()
}
// V26 Thm 7.1 blocks: defects joined when their option spans are matroid-connected mod S (via fundamental circuits)
fn blocks(base: &Sys, opts: &[(usize, Vec<B>)], idx: &[usize]) -> Vec<Vec<usize>> {
    let n = base.n; let mut uf: Vec<usize> = (0..idx.len()).collect();
    fn f(u: &mut Vec<usize>, x: usize) -> usize { if u[x] != x { let r = f(u, u[x]); u[x] = r; } u[x] }
    let sys = span_of(base); let mut trk: Vec<(B, Vec<usize>, usize)> = vec![]; // rows with owner set (defect positions)
    let mut pend = vec![];
    for (pi, &i) in idx.iter().enumerate() { for o in 0..2 { pend.push((pi, coef(&opts[i].1[o], n))); } }
    for (pi, v) in pend { let mut w = sys.reduce(&v); let mut own = vec![pi];
        for (r, ow, p) in &trk { if bit(&w, *p) { xor(&mut w, r); own.extend(ow.iter().copied()); } }
        for &o in &own { let (a, b) = (f(&mut uf, pi), f(&mut uf, o)); uf[a] = b; }
        if let Some(p) = (0..n).find(|&i| bit(&w, i)) { trk.push((w, own, p)); } }
    let mut g: HashMap<usize, Vec<usize>> = HashMap::new(); for pi in 0..idx.len() { let r = f(&mut uf, pi); g.entry(r).or_default().push(idx[pi]); }
    g.into_values().collect()
}
fn check(h: &[[usize; 3]], x: &[bool]) -> bool { h.iter().all(|t| t.iter().filter(|&&i| x[i]).count() == 1) }
#[derive(Debug, PartialEq)] enum Out { Sat, Unsat(&'static str), Stall }
fn run(h: &[[usize; 3]], n: usize, k: usize, verbose: bool, extra: &[B], cert: bool) -> Out {
    let mut s = Sys::new(n);
    for t in h { let mut v = vec![0u64; (n + 64) / 64]; for &i in t { flip(&mut v, i); } flip(&mut v, n); if s.add(&v).is_err() { return Out::Unsat("parity"); } }
    for e in extra { if s.add(e).is_err() { return Out::Unsat(if cert { "after certified retraction commits" } else { "committed branch" }); } } // COMMIT recursion only; never reported as UNSAT of F
    let all: Vec<usize> = (0..h.len()).collect();
    let mut act = match close(&mut s, h, &all) { Err(()) => return Out::Unsat("Thm5.1 propagation"), Ok(a) => a };
    // FORCING to fixpoint
    let mut forced = 0;
    'f: loop { for (j, e) in &act { let mut ok = [true; 2];
            for o in 0..2 { let mut s2 = s.clone(); ok[o] = s2.add(&e[o]).is_ok() && close(&mut s2, h, &act.iter().map(|a| a.0).collect::<Vec<_>>()).is_ok(); }
            match ok { [false, false] => return Out::Unsat("forcing (both factors refuted)"),
                       [true, false] | [false, true] => { let o = if ok[0] { 0 } else { 1 }; s.add(&e[o]).unwrap(); forced += 1; let _ = j;
                           act = match close(&mut s, h, &act.iter().map(|a| a.0).collect::<Vec<_>>()) { Err(()) => return Out::Unsat("propagation after forcing"), Ok(a) => a }; continue 'f; }
                       _ => { if flag("FORCE2") { // T363 §17: also test "option o FALSE" (f_e = 1) = the u·v-membership operator on directions u = f_e + 1
                           for o in 0..2 { let mut ne = e[o].clone(); flip(&mut ne, n); let mut s2 = s.clone();
                               if !(s2.add(&ne).is_ok() && close(&mut s2, h, &act.iter().map(|a| a.0).collect::<Vec<_>>()).is_ok()) {
                                   s.add(&e[o]).map_err(|_| ()).ok(); forced += 1; F2N.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
                                   act = match close(&mut s, h, &act.iter().map(|a| a.0).collect::<Vec<_>>()) { Err(()) => return Out::Unsat("propagation after forcing2"), Ok(a) => a }; continue 'f; } } } } } }
        break; }
    // INDEPENDENCE
    let (ch, reached) = rado(&s, &act); let m = act.len(); let delta = ch.iter().filter(|c| c.is_none()).count();
    let core: Vec<usize> = (0..m).filter(|&d| reached[d]).collect(); let rest: Vec<usize> = (0..m).filter(|&d| !reached[d]).collect();
    // self-certification of Theorem 15.2's hypotheses
    if delta > 0 {
        let cv: Vec<B> = core.iter().flat_map(|&d| act[d].1.clone()).collect();
        assert_eq!(rank_mod(&s, &cv), core.len() - delta, "core rank certificate failed");
        let mut sc = span_of(&s); for v in &cv { let _ = sc.add(&coef(v, n)); }
        let ro: Vec<(usize, Vec<B>)> = rest.iter().map(|&d| act[d].clone()).collect(); let (rch, _) = rado(&sc, &ro);
        assert!(rch.iter().all(|c| c.is_some()), "rest has no independent transversal mod core span");
    }
    // COMMITTING on the core, per V26 Thm 7.1 block
    let bl = if core.is_empty() { vec![] } else { blocks(&s, &act, &core) };
    let mut stall_def: Option<usize> = None; let mut stalled = vec![]; let mut sel: Vec<B> = vec![];
    for b in &bl { let dj: Vec<usize> = b.iter().map(|&d| act[d].0).collect(); let p1 = phi(&s, h, &dj, 1); let pk = phi(&s, h, &dj, k);
        if pk > 0 { let x0 = descent(&s, h, &dj, k);
            for &d in b { let o = (0..2).find(|&o| { let e = &act[d].1[o]; let mut val = bit(e, n); for i in 0..n { if bit(e, i) && x0[i] { val = !val; } } !val }).expect("descent point violates defect"); sel.push(act[d].1[o].clone()); } }
        else { if stall_def.is_none() { stall_def = Some(b[0]); } let cv: Vec<B> = b.iter().flat_map(|&d| act[d].1.clone()).collect(); stalled.push((b.len(), rank_mod(&s, &cv), p1, pk)); } }
    if verbose { println!("n={n} m={} parity_dim={} active_defects={m} forced={forced} rado_deficiency={delta} core={} rest={} core_blocks={} stalled_blocks={}",
        h.len(), n - s.rows.len(), core.len(), rest.len(), bl.len(), stalled.len());
        for (sz, rk, p1, pk) in stalled.iter().take(6) { println!("  stalled block: defects={sz} span_rank={rk} (deficiency {}) phi1={} phi{k}={} (scaled 2^{})", *sz as i64 - *rk as i64, p1, pk, 2 * k); } }
    if !stalled.is_empty() { SDIM.store(n - s.rows.len(), std::sync::atomic::Ordering::Relaxed); 
        // T363 Thm 16.3: at a hull-exact closure every option of an active defect meets Sol, so commit option 0 and re-close.
        // Sound: only a verified witness is accepted; a failed branch is reported as Stall, never UNSAT.
        // T363 §20 case-split (conditional) retraction: commit e if for an affine split γ / ¬γ each branch has a retraction
        // certificate with d in that branch's direction space; the two maps preserve their branch, so SAT(F) ⇒ SAT(F ∧ e).
        if flag("ORACLE") && n <= 20 { let sols: Vec<usize> = (0..1usize << n).filter(|x| h.iter().all(|t| t.iter().filter(|&&i| x >> i & 1 == 1).count() == 1) && extra.iter().all(|e| { let mut val = bit(e, n); for i in 0..n { if bit(e, i) && x >> i & 1 == 1 { val = !val; } } !val })).collect();
            let (mut fo, mut fc) = (false, false); for v in 0..n { let e = s.unit(v, false); let pv: Vec<usize> = sols.iter().copied().filter(|x| x >> v & 1 == 1).collect(); if pv.is_empty() || pv.len() == sols.len() { continue; }
                if retract_o(&s, h, &act, &e, Some(&pv)) { fo = true; } if retract(&s, h, &act, &e) { fc = true; } }
            let mut ad = Sys::new(n); for &x in sols.iter().skip(1) { let mut v = vec![0u64; (n + 64) / 64]; for i in 0..n { if (x ^ sols[0]) >> i & 1 == 1 { flip(&mut v, i); } } let _ = ad.add(&v); }
            let rw: Vec<usize> = ad.rows.iter().map(|r| (0..n).filter(|&i| bit(r, i)).fold(0usize, |m, i| m | 1 << i)).collect(); let set: std::collections::HashSet<usize> = sols.iter().copied().collect(); let mut ex = false;
            'x: for v in 0..n { for dm in 1..1usize << rw.len() { let d = (0..rw.len()).filter(|&i| dm >> i & 1 == 1).fold(0usize, |m, i| m ^ rw[i]); if d >> v & 1 == 0 { continue; }
                for c in 0..2usize { let l = |x: usize| (x >> v & 1) ^ c == 1; if sols.iter().all(|&x| l(x)) || sols.iter().all(|&x| !l(x)) { continue; } if sols.iter().all(|&x| set.contains(&(if l(x) { x ^ d } else { x }))) { ex = true; break 'x; } } } }
            let mut exa = false; if !ex { 'y: for am in 1..1usize << rw.len() { let amask = (0..rw.len()).filter(|&i| am >> i & 1 == 1).fold(0usize, |m, i| m | 1 << ad.piv[i]);
                for dm in 1..1usize << rw.len() { let d = (0..rw.len()).filter(|&i| dm >> i & 1 == 1).fold(0usize, |m, i| m ^ rw[i]); if (amask & d).count_ones() % 2 == 0 { continue; }
                    for c in 0..2usize { let l = |x: usize| ((amask & x).count_ones() as usize + c) % 2 == 1; if sols.iter().all(|&x| l(x)) || sols.iter().all(|&x| !l(x)) { continue; } if sols.iter().all(|&x| set.contains(&(if l(x) { x ^ d } else { x }))) { exa = true; break 'y; } } } } }
            if !ex { println!("BLOCKED residual: any_affine_l_retraction={exa} sols={:?}", sols); }
            println!("ORACLE oracle_cert={fo} cl_cert_allv={fc} exact_retraction={ex} sols={} hulldim={}", sols.len(), rw.len()); }
        if flag("CSPLIT") {
            // same candidate order as the original nested loops; parallel evaluation, the FIRST success in that order is taken
            let cands: Vec<(&B, &B)> = act.iter().flat_map(|(_, o)| o.iter()).flat_map(|e| act.iter().flat_map(|(_, o2)| o2.iter()).filter(move |g| !std::ptr::eq(*g, e)).map(move |g| (e, g))).collect();
            let ok = |e: &B, g: &B, neg: bool| { let mut gg = g.clone(); if neg { flip(&mut gg, n); } let mut sb = s.clone(); sb.add(&gg).is_err() || retract(&sb, h, &act, e) };
            let th = if flag("CSPLIT_SEQ") { 1 } else { std::thread::available_parallelism().map_or(1, |x| x.get()).min(4) }; // ponytail: 4 threads, shared host
            let found = cands.chunks(th * 8).find_map(|ch| { let r: Vec<bool> = std::thread::scope(|sc| { let hs: Vec<_> = ch.chunks(8).map(|cc| sc.spawn(move || cc.iter().map(|&(e, g)| ok(e, g, false) && ok(e, g, true)).collect::<Vec<bool>>())).collect();
                hs.into_iter().flat_map(|hd| hd.join().unwrap()).collect() }); r.iter().position(|&b| b).map(|i| ch[i].0.clone()) });
            if let Some(e) = found { CSN.fetch_add(1, std::sync::atomic::Ordering::Relaxed); TRACE.lock().unwrap().push(e.clone()); let mut ex = extra.to_vec(); ex.push(e);
                return match run(h, n, k, verbose, &ex, cert) { Out::Sat => Out::Sat, Out::Unsat(r) if cert => Out::Unsat(r), _ => Out::Stall }; } }
        if flag("RETRACT") { let cands: Vec<B> = if flag("ALLV") { (0..n).flat_map(|v| [s.unit(v, false), s.unit(v, true)]).filter(|e| !coeff_zero(&s.reduce(e), n)).collect() } else { act.iter().flat_map(|a| a.1.clone()).collect() };
            for e in &cands { if retract(&s, h, &act, e) { RN.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
            let mut ex = extra.to_vec(); ex.push(e.clone()); // certified: SAT(F ∧ extras) ⇔ SAT(F ∧ extras ∧ e), so UNSAT propagates soundly when cert
            return match run(h, n, k, verbose, &ex, cert) { Out::Sat => Out::Sat, Out::Unsat(r) if cert => Out::Unsat(r), _ => Out::Stall }; } } }
        if flag("COMMIT") { let mut ex = extra.to_vec(); ex.push(act[stall_def.unwrap()].1[0].clone()); CN.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
            return match run(h, n, k, verbose, &ex, false) { Out::Sat => Out::Sat, _ => Out::Stall }; }
        if flag("STALLDUMP") { let dir = std::env::var("STALLDUMP").unwrap(); let id = STALLID.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
            let cnf: String = h.iter().map(|t| format!("{} {} {}\n", t[0], t[1], t[2])).collect();
            let eq: String = s.rows.iter().map(|r| { let ids: Vec<String> = (0..n).filter(|&i| bit(r, i)).map(|i| i.to_string()).collect(); format!("{} = {}\n", ids.join(" "), u8::from(bit(r, n))) }).collect();
            std::fs::write(format!("{dir}/stall{id}_n{n}.cnf"), cnf).unwrap(); std::fs::write(format!("{dir}/stall{id}_n{n}.eq"), eq).unwrap(); }
        if flag("EXACTCHK") { // single-literal certified retraction with EXACT certificate search, all literals (units + options)
            let mut lits: Vec<B> = (0..n).flat_map(|v| [s.unit(v, false), s.unit(v, true)]).filter(|e| !coeff_zero(&s.reduce(e), n)).collect(); lits.extend(act.iter().flat_map(|a| a.1.clone()));
            let (mut yes, mut unk) = (0, 0); EXACT.with(|c| *c.borrow_mut() = Some(2_000_000));
            for e in &lits { EXACTRES.with(|c| *c.borrow_mut() = Some(false)); if retract(&s, h, &act, e) { yes += 1; } else if EXACTRES.with(|c| c.borrow().is_none()) { unk += 1; } }
            EXACT.with(|c| *c.borrow_mut() = None);
            println!("EXACTRET literals={} certified={yes} unknown_capped={unk}", lits.len()); }
        if flag("TERMINAL") { terminal(&s, h, &act); }
        if flag("DUMPNU") { // T363 §23 H-23a: greedy packing ν₀ of the stalled residual (forms as functions on S)
            let mut g = span_of(&s); let mut nu0 = 0usize;
            for (_, e) in &act { let mut t = g.clone(); if t.add(&coef(&e[0], n)) == Ok(true) && t.add(&coef(&e[1], n)) == Ok(true) { g = t; nu0 += 1; } }
            println!("NU0 n={n} dimS={} active={} nu0={nu0}", n - s.rows.len(), act.len()); }
        return Out::Stall; }
    // assemble: S + core selections + rest transversal (mod S + core span), one solve
    let mut f = s.clone(); for e in &sel { f.add(e).expect("core selections inconsistent"); }
    let mut sc = span_of(&s); for &d in &core { for v in &act[d].1 { let _ = sc.add(&coef(v, n)); } }
    let ro: Vec<(usize, Vec<B>)> = rest.iter().map(|&d| act[d].clone()).collect(); let (rch, _) = rado(&sc, &ro);
    for (i, c) in rch.iter().enumerate() { f.add(&ro[i].1[c.unwrap()]).expect("Lemma E violated"); }
    let x = f.solve(); assert!(check(h, &x), "assembled witness fails CNF"); Out::Sat
}
// Prop 5.5 terminal evaluator at a stalled residual: greedy packing W, enumerate the 3 admissible values of each
// selected pair, solve affine eqs, then every remaining product is affine on the fibre; one more solve. Witness verified.
fn terminal(s: &Sys, h: &[[usize; 3]], act: &[(usize, Vec<B>)]) {
    let n = s.n; let mut g = span_of(s); let mut sel: Vec<usize> = vec![];
    for (i, (_, e)) in act.iter().enumerate() { let mut t = g.clone(); if t.add(&coef(&e[0], n)) == Ok(true) && t.add(&coef(&e[1], n)) == Ok(true) { g = t; sel.push(i); } }
    let nu0 = sel.len(); let dims = n - s.rows.len();
    // h = dim span of the Boolean functions q_j on S (quadratic + linear + constant coefficients in free coordinates)
    let piv: std::collections::HashSet<usize> = s.piv.iter().copied().collect(); let fv: Vec<usize> = (0..n).filter(|i| !piv.contains(i)).collect(); let d = fv.len();
    let mut hs = Sys::new(d * d + d); for (_, e) in act { let (a, c) = { let r = s.reduce(&e[0]); (fv.iter().map(|&i| bit(&r, i)).collect::<Vec<_>>(), bit(&r, n)) }; let (b, dd) = { let r = s.reduce(&e[1]); (fv.iter().map(|&i| bit(&r, i)).collect::<Vec<_>>(), bit(&r, n)) };
        let mut r = vec![0u64; (d * d + d + 64) / 64]; for i in 0..d { if !a[i] { continue; } for k in 0..d { if b[k] { if i == k { flip(&mut r, d * d + i) } else { let (p, q) = (i.min(k), i.max(k)); flip(&mut r, p * d + q) } } } }
        for i in 0..d { if dd && a[i] { flip(&mut r, d * d + i) } if c && b[i] { flip(&mut r, d * d + i) } } if c && dd { flip(&mut r, d * d + d) } let _ = hs.add(&r); }
    let hdim = hs.rows.len();
    let (mut tried, mut viol, mut wit) = (0u64, 0u64, false);
    let total = 3u64.pow(nu0 as u32);
    'outer: for code in 0..total { tried += 1; let mut f = s.clone(); let mut c = code; let mut okc = true;
        for &i in &sel { let v = c % 3; c /= 3; let (l, k) = (&act[i].1[0], &act[i].1[1]); // option e means form f_e = 0; values (l,k) in {(0,1),(1,0),(1,1)} as option-false flags
            // admissible: not both options false (defect = both forms 1). v: 0 -> l=0,k=0 ; 1 -> l=0,k=1 ; 2 -> l=1,k=0  (as values of the option forms)
            let (vl, vk) = [(false, false), (false, true), (true, false)][v as usize];
            let mut el = l.clone(); if vl { flip(&mut el, n); } let mut ek = k.clone(); if vk { flip(&mut ek, n); }
            if f.add(&el).is_err() || f.add(&ek).is_err() { okc = false; break; } }
        if !okc { continue; }
        for (i, (_, e)) in act.iter().enumerate() { if sel.contains(&i) { continue; }
            let (l, k) = (f.reduce(&e[0]), f.reduce(&e[1])); let (lc, kc) = (coeff_zero(&l, n), coeff_zero(&k, n));
            // defect: both option forms take value 1 is forbidden; option form value = form evaluated; constraint (l)(k) = 0 with l,k "value-1" indicators
            let eq: Option<B> = if lc { if bit(&l, n) { Some(k.clone()) } else { None } } else if kc { if bit(&k, n) { Some(l.clone()) } else { None } }
                else { let mut dl = l.clone(); xor(&mut dl, &k); if !coeff_zero(&dl, n) { viol += 1; None } else if bit(&dl, n) { None } else { Some(l.clone()) } }; // (L+a)(L+b): a≠b → identically 0
            // value(l)=1 and value(k)=1 forbidden: when l ≡ const 1, require k=0 i.e. add k (row means form = 0); equal-linear case forces l = 0 when l,k equal and both nonconstant
            if let Some(q) = eq { if f.add(&q).is_err() { continue 'outer; } } }
        let x = f.solve(); if check(h, &x) { wit = true; break; } }
    // FIBRES: full fibre table. After the selected-pair equations and the Prop 5.5 affine constraints, a feasible fibre is an
    // affine space A_c; every point of A_c satisfies all products (Prop 5.5), so its multiplicity is 2^{dim A_c} (rank-nullity).
    if flag("FIBRES") { let order2 = [(true, false), (false, true), (false, false)]; let mut kf = 0u64; let mut hist = std::collections::BTreeMap::new();
        let (mut first_a, mut first_b) = (None, None); let mut tot = 0u128; let mut hull = Sys::new(n); let mut x_ref: Option<Vec<bool>> = None; let mut bad = 0u64;
        let fibre = |code: u64, ord: &[(bool, bool); 3]| -> Option<Sys> { let mut f = s.clone(); let mut c = code;
            for &i in &sel { let (vl, vk) = ord[(c % 3) as usize]; c /= 3; let (l, k) = (&act[i].1[0], &act[i].1[1]);
                let mut el = l.clone(); if vl { flip(&mut el, n); } let mut ek = k.clone(); if vk { flip(&mut ek, n); } if f.add(&el).is_err() || f.add(&ek).is_err() { return None; } }
            for (i, (_, e)) in act.iter().enumerate() { if sel.contains(&i) { continue; } let (l, k) = (f.reduce(&e[0]), f.reduce(&e[1]));
                let eq = if coeff_zero(&l, n) { if bit(&l, n) { Some(k) } else { None } } else if coeff_zero(&k, n) { if bit(&k, n) { Some(l) } else { None } }
                    else { let mut dl = l.clone(); xor(&mut dl, &k); if !coeff_zero(&dl, n) { return None; } if bit(&dl, n) { None } else { Some(l) } };
                if let Some(q) = eq { if f.add(&q).is_err() { return None; } } } Some(f) };
        let ord1 = [(false, false), (false, true), (true, false)];
        for code in 0..total { if let Some(f) = fibre(code, &ord1) { let x = f.solve(); if !check(h, &x) { bad += 1; continue; } kf += 1; if first_a.is_none() { first_a = Some(code + 1); }
                let dimf = n - f.rows.len(); *hist.entry(dimf).or_insert(0u64) += 1; tot += 1u128 << dimf;
                match &x_ref { None => x_ref = Some(x.clone()), Some(r) => { let mut v = vec![0u64; (n + 64) / 64]; for i in 0..n { if x[i] != r[i] { flip(&mut v, i); } } let _ = hull.add(&v); } }
                let fp: std::collections::HashSet<usize> = f.piv.iter().copied().collect(); for fi in (0..n).filter(|i| !fp.contains(i)) { let mut hs2 = Sys::new(n); for r in &f.rows { let mut r2 = r.clone(); if bit(&r2, n) { flip(&mut r2, n); } let _ = hs2.add(&r2); }
                    for fj in (0..n).filter(|i| !fp.contains(i)) { let _ = hs2.add(&s.unit(fj, fj == fi)); } let d = hs2.solve(); let mut v = vec![0u64; (n + 64) / 64]; for i in 0..n { if d[i] { flip(&mut v, i); } } let _ = hull.add(&v); } } }
        for code in 0..total { if let Some(f) = fibre(code, &order2) { if check(h, &f.solve()) { first_b = Some(code + 1); break; } } }
        let et = (total as f64 + 1.0) / (kf as f64 + 1.0);
        println!("FIBRES M={total} K={kf} sol_from_fibres={tot} multiplicity_hist(dim:count)={hist:?} E[T]_random={et:.1} T_order(00,01,10)={first_a:?} T_order(10,01,00)={first_b:?} dimS={dims} dim_aff_Sol={} unverified_points={bad}", hull.rows.len()); }
    // exact |Sol ∩ S| by Gray-code enumeration of the affine space S (only for dim S ≤ 26)
    let mut nsol: i64 = -1; if flag("SOLCOUNT") && dims <= 26 { let x0: Vec<bool> = s.solve();
        let basis: Vec<Vec<bool>> = fv.iter().map(|&fi| { let mut t = s.clone(); for &fj in &fv { let _ = t.add(&s.unit(fj, fj == fi)); } let mut hs2 = Sys::new(n); for r in &s.rows { let mut r2 = r.clone(); if bit(&r2, n) { flip(&mut r2, n); } let _ = hs2.add(&r2); } for &fj in &fv { let _ = hs2.add(&s.unit(fj, fj == fi)); } let _ = t; hs2.solve() }).collect();
        let mut x = x0.clone(); nsol = i64::from(check(h, &x)); for g in 1u64..(1u64 << dims) { let i = g.trailing_zeros() as usize; for (xv, bv) in x.iter_mut().zip(&basis[i]) { *xv ^= *bv; } if check(h, &x) { nsol += 1; } } }
    println!("STALLREC nsol={nsol} dimS={dims} active={} nu0={nu0} h={hdim} settings_total={total} settings_tried={tried} witness={wit} prop55_violations={viol} rho/k'/r/u*=not_implemented", act.len());
}
fn main() {
    let a: Vec<String> = std::env::args().collect();
    if a[1] == "planted" { // planted n m count seed: SAT by construction; witness of the run is verified against the CNF
        let (n, m, cnt): (usize, usize, usize) = (a[2].parse().unwrap(), a[3].parse().unwrap(), a[4].parse().unwrap()); let mut st: u64 = a[5].parse::<u64>().unwrap() | 1;
        let mut rnd = |k: usize| { st ^= st << 13; st ^= st >> 7; st ^= st << 17; (st as usize) % k }; let mut tally: HashMap<String, usize> = HashMap::new();
        for _ in 0..cnt { let x: Vec<bool> = (0..n).map(|_| rnd(3) == 0).collect(); let (on, off): (Vec<usize>, Vec<usize>) = (0..n).partition(|&i| x[i]);
            let h: Vec<[usize; 3]> = (0..m).map(|_| loop { let t = [on[rnd(on.len())], off[rnd(off.len())], off[rnd(off.len())]]; if t[1] != t[2] { break t; } }).collect();
            let t0 = std::time::Instant::now(); TRACE.lock().unwrap().clear(); let o = run(&h, n, 3, false, &[], true);
            let nb = 3 * m * (usize::BITS - (n - 1).leading_zeros()) as usize; let tr = TRACE.lock().unwrap().iter().fold(0u64, |a, v| v.iter().fold(a.rotate_left(7) ^ 0x9E37, |b, w| b.rotate_left(13) ^ w));
            println!("INST n={n} m={m} N={nb} log2N={:.2} out={:?} secs={:.2} csplit_trace={tr:016x}", (nb as f64).log2(), o, t0.elapsed().as_secs_f64());
            assert!(!matches!(o, Out::Unsat(_)), "unsound UNSAT on planted instance"); *tally.entry(format!("{:?}", o)).or_default() += 1; }
        println!("PLANTED n={n} m={m}: {tally:?} csplit={} retract={} extracted_eqs={} commits={} forcing2={}", CSN.load(std::sync::atomic::Ordering::Relaxed), RN.load(std::sync::atomic::Ordering::Relaxed), XN.load(std::sync::atomic::Ordering::Relaxed), CN.load(std::sync::atomic::Ordering::Relaxed), F2N.load(std::sync::atomic::Ordering::Relaxed)); return; }
    if a[1] == "selftest" { let mut st = 0x9E3779B97F4A7C15u64; let mut rnd = |k: usize| { st ^= st << 13; st ^= st >> 7; st ^= st << 17; (st as usize) % k };
        let mut tally: HashMap<String, usize> = HashMap::new();
        for _ in 0..600 { let n = 10 + rnd(9); let m = 2 + rnd(n);
            let h: Vec<[usize; 3]> = (0..m).map(|_| loop { let t = [rnd(n), rnd(n), rnd(n)]; if t[0] != t[1] && t[1] != t[2] && t[0] != t[2] { break t; } }).collect();
            let sat = (0..1usize << n).any(|s| h.iter().all(|t| t.iter().filter(|&&i| s >> i & 1 == 1).count() == 1));
            let o = run(&h, n, 3, flag("FSV"), &[], true);
            match &o { Out::Sat => assert!(sat), Out::Unsat(_) => assert!(!sat, "unsound UNSAT"), Out::Stall => { let sols: Vec<usize> = (0..1usize << n).filter(|s| h.iter().all(|t| t.iter().filter(|&&i| s >> i & 1 == 1).count() == 1)).collect(); let mut a = Sys::new(n); for &x in &sols[1..] { let d = x ^ sols[0]; let mut v = vec![0u64; (n + 64) / 64]; for i in 0..n { if d >> i & 1 == 1 { flip(&mut v, i); } } let _ = a.add(&v); } if flag("EXACTR") { // exact search: affine retraction x -> x + l(x)d on aff(Sol) with l non-constant on Sol
                    let set: std::collections::HashSet<usize> = sols.iter().copied().collect(); let rw: Vec<usize> = a.rows.iter().map(|r| (0..n).filter(|&i| bit(r, i)).fold(0usize, |m, i| m | 1 << i)).collect(); let kk = rw.len(); let mut found = false;
                    's: for am in 0..1usize << kk { let amask = (0..kk).filter(|&i| am >> i & 1 == 1).fold(0usize, |m, i| m | 1 << a.piv[i]);
                        for dm in 1..1usize << kk { let d = (0..kk).filter(|&i| dm >> i & 1 == 1).fold(0usize, |m, i| m ^ rw[i]); if (amask & d).count_ones() % 2 == 0 { continue; }
                            for c in 0..2usize { let l = |x: usize| ((amask & x).count_ones() as usize + c) % 2 == 1; if sols.iter().all(|&x| l(x)) || sols.iter().all(|&x| !l(x)) { continue; }
                                if sols.iter().all(|&x| set.contains(&(if l(x) { x ^ d } else { x }))) { found = true; break 's; } } } }
                    let mut fv = false; 'v: for v in 0..n { for dm in 1..1usize << kk { let d = (0..kk).filter(|&i| dm >> i & 1 == 1).fold(0usize, |m, i| m ^ rw[i]); if d >> v & 1 == 0 { continue; }
                        for c in 0..(if flag("ONLYC0") { 1usize } else { 2 }) { let l = |x: usize| (x >> v & 1) ^ c == 1; if sols.iter().all(|&x| l(x)) || sols.iter().all(|&x| !l(x)) { continue; }
                            if sols.iter().all(|&x| set.contains(&(if l(x) { x ^ d } else { x }))) { fv = true; break 'v; } } } }
                    println!("EXACTV single-variable-l exists={fv}");
                    println!("EXACTR exists={found} dim={kk} sols={}", sols.len()); }
                let sd = SDIM.load(std::sync::atomic::Ordering::Relaxed); println!("AFFGAP sols={} dimS={} dimAff={} gap={}", sols.len(), sd, a.rows.len(), sd - a.rows.len()); } }
            *tally.entry(format!("{} {:?}", if sat { "SAT" } else { "UNSAT" }, match o { Out::Unsat(_) => Out::Unsat(""), x => x })).or_default() += 1; }
        let mut t: Vec<_> = tally.into_iter().collect(); t.sort(); println!("SELFTEST PASSED (brute force, 600 instances): {t:?} csplit={} retract={} extracted_eqs={} commits={} forcing2={}", CSN.load(std::sync::atomic::Ordering::Relaxed), RN.load(std::sync::atomic::Ordering::Relaxed), XN.load(std::sync::atomic::Ordering::Relaxed), CN.load(std::sync::atomic::Ordering::Relaxed), F2N.load(std::sync::atomic::Ordering::Relaxed)); return; }
    let h: Vec<[usize; 3]> = std::fs::read_to_string(&a[1]).unwrap().lines().filter(|l| !l.trim().is_empty())
        .map(|l| { let x: Vec<usize> = l.split_whitespace().map(|s| s.parse().unwrap()).collect(); [x[0], x[1], x[2]] }).collect();
    let n = h.iter().flatten().max().unwrap() + 1; let k: usize = a.get(2).map_or(3, |s| s.parse().unwrap());
    let t0 = std::time::Instant::now(); let o = run(&h, n, k, true, &[], true); println!("RESULT {:?}  {:.2}s forcing2={}", o, t0.elapsed().as_secs_f64(), F2N.load(std::sync::atomic::Ordering::Relaxed));
}
