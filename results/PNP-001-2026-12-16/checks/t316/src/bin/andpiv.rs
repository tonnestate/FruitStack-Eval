// PNP-001 T363 §23.18–23.21 (Claude, 2026-12-05): the reduction cycle U1–U4 as a program, plus portfolio member P10.
//   U1/U2 Cl: affine members Q0 of span{q_j} (§16) eliminated by Gauss substitution (solution bijection)
//   U3    complete pivot search over candidate spaces C (§23.20 (4)); exact fixed-direction test (§23.19 (F),
//         cubic criterion B_s ∧ c = 0 checked as B_s|ker c = 0)
//   U4    polar contraction x = y + q*(y)·d (§23.19 (D)), factors re-linearised via L·X|_{L=1} (§23.20 (1))
//   P10   owner control-set operator (2026-12-05): basis of factor forms, greedy matching cover C, 2^|C| × 2-SAT
// Every step is a solution bijection, so #Sol(residual) = #Sol(F) is checked against brute force in selftest.
// Witnesses are mapped back through the step stack and checked against the CNF.
//   andpiv selftest | andpiv fam <prism|owner|sel|tseitin|cex1|cex2> <r> [seed] | andpiv <file of 0-based triples>
// env: ANDCHK=1 brute-verify every contraction (d ≤ 14); ANDEX=1 exhaustive direction search vs candidate search (d ≤ 14)
use std::collections::HashSet;
use std::sync::atomic::{AtomicUsize, Ordering::Relaxed};
type V = Vec<u8>;
static PIV: AtomicUsize = AtomicUsize::new(0);
static REPFAIL: AtomicUsize = AtomicUsize::new(0);
static XN: AtomicUsize = AtomicUsize::new(0);
static EXMISS: AtomicUsize = AtomicUsize::new(0);
static EXCALLS: AtomicUsize = AtomicUsize::new(0);
static LASTC: AtomicUsize = AtomicUsize::new(0);
fn xr(a: &mut V, b: &V) { for (x, y) in a.iter_mut().zip(b) { *x ^= y; } }
fn dot(a: &[u8], b: &[u8]) -> u8 { a.iter().zip(b).fold(0, |s, (x, y)| s ^ (x & y)) }
fn drop_(v: &V, k: usize) -> V { let mut w = v.clone(); w.remove(k); w }
fn ev(a: &V, z: &[u8]) -> u8 { dot(&a[..z.len()], z) ^ a[z.len()] }
fn nz(v: &[u8]) -> bool { v.iter().any(|&x| x == 1) }
// RREF over the first nc columns (an extra column = RHS). Returns (rows, pivots, consistent).
fn gauss(rows: impl IntoIterator<Item = V>, nc: usize) -> (Vec<V>, Vec<usize>, bool) {
    let (mut r, mut piv): (Vec<V>, Vec<usize>) = (vec![], vec![]);
    for mut v in rows { for k in 0..r.len() { if v[piv[k]] == 1 { xr(&mut v, &r[k]); } }
        match (0..nc).find(|&i| v[i] == 1) {
            Some(p) => { for k in 0..r.len() { if r[k][p] == 1 { xr(&mut r[k], &v); } } r.push(v); piv.push(p); }
            None => if v.len() > nc && v[nc] == 1 { return (r, piv, false); } } }
    (r, piv, true)
}
fn nullspace(r: &[V], piv: &[usize], nc: usize) -> Vec<V> {
    let ps: HashSet<usize> = piv.iter().copied().collect();
    (0..nc).filter(|f| !ps.contains(f)).map(|f| { let mut v = vec![0; nc]; v[f] = 1; for (k, &p) in piv.iter().enumerate() { v[p] = r[k][f]; } v }).collect()
}

// incremental RREF span: canonical coset representative via reduce
#[derive(Clone, Default)] struct Span { rows: Vec<V>, piv: Vec<usize> }
impl Span {
    fn reduce(&self, v: &V) -> V { let mut w = v.clone(); for (r, &p) in self.rows.iter().zip(&self.piv) { if w[p] == 1 { xr(&mut w, r); } } w }
    fn add(&mut self, v: &V) -> bool { let w = self.reduce(v); match w.iter().position(|&x| x == 1) {
        Some(p) => { for r in self.rows.iter_mut() { if r[p] == 1 { xr(r, &w); } } self.rows.push(w); self.piv.push(p); true } None => false } }
    fn contains(&self, v: &V) -> bool { !nz(&self.reduce(v)) }
    fn dim(&self) -> usize { self.rows.len() }
}
fn solve_lin(rows: Vec<V>, nc: usize) -> Option<V> { let (r, piv, ok) = gauss(rows, nc); if !ok { return None; } let mut x = vec![0u8; nc]; for (k, &p) in piv.iter().enumerate() { x[p] = r[k][nc]; } Some(x) }
// caterpillar width of an order: f_i = dim W_prefix + dim W_suffix − dim W; returns (max f_i, min f_i over balanced cuts n/3..2n/3)
fn width(order: &[usize], vecs: &dyn Fn(usize) -> Vec<V>) -> (usize, usize) {
    let n = order.len(); let mut suf = vec![0usize; n + 1]; let mut sp = Span::default();
    for i in (0..n).rev() { for v in vecs(order[i]) { sp.add(&v); } suf[i] = sp.dim(); }
    let total = suf[0]; let mut pre = Span::default(); let (mut b, mut mb) = (0, usize::MAX);
    for i in 0..n { for v in vecs(order[i]) { pre.add(&v); } if i + 1 < n { let f = pre.dim() + suf[i + 1] - total; b = b.max(f); if 3 * (i + 1) >= n && 3 * (i + 1) <= 2 * n { mb = mb.min(f); } } }
    (b, if mb == usize::MAX { 0 } else { mb })
}
// quadratic function on F2^d: monomial z_p z_r (p≠r) coefficient m[p*d+r] (stored symmetric), linear l, constant c
#[derive(Clone)] struct Q { d: usize, m: V, l: V, c: u8 }
impl Q {
    fn zero(d: usize) -> Q { Q { d, m: vec![0; d * d], l: vec![0; d], c: 0 } }
    fn aff(a: &V) -> Q { let d = a.len() - 1; Q { d, m: vec![0; d * d], l: a[..d].to_vec(), c: a[d] } }
    fn prod(a: &V, b: &V) -> Q { let d = a.len() - 1; let mut q = Q::zero(d);
        for p in 0..d { for r in 0..d { if p != r { q.m[p * d + r] = (a[p] & b[r]) ^ (a[r] & b[p]); } } q.l[p] = (a[p] & b[p]) ^ (a[d] & b[p]) ^ (b[d] & a[p]); }
        q.c = a[d] & b[d]; q }
    fn add(&mut self, o: &Q) { xr(&mut self.m, &o.m); xr(&mut self.l, &o.l); self.c ^= o.c; }
    fn ev(&self, z: &[u8]) -> u8 { let d = self.d; let mut s = self.c ^ dot(&self.l, z);
        for p in 0..d { if z[p] == 1 { for r in p + 1..d { s ^= self.m[p * d + r] & z[r]; } } } s }
    fn is_aff(&self) -> bool { !nz(&self.m) }
    fn flat(&self) -> V { let d = self.d; let mut v = vec![]; for p in 0..d { for r in p + 1..d { v.push(self.m[p * d + r]); } } v.extend(&self.l); v.push(self.c); v }
}
enum Step { Aff { k: usize, e: V }, Pol { i: usize, dir: V, s: Q } }
#[derive(Default)] struct St { d: usize, defs: Vec<(V, V)>, steps: Vec<Step> }
fn sub(f: &V, k: usize, e: &V) -> V { let mut g = drop_(f, k); if f[k] == 1 { xr(&mut g, e); } g }
impl St {
    fn elim_all(&mut self, mut eqs: Vec<V>) -> Result<(), ()> {
        while let Some(eq) = eqs.pop() { let d = self.d;
            match (0..d).find(|&k| eq[k] == 1) { None => if eq[d] == 1 { return Err(()); },
                Some(k) => { let e = drop_(&eq, k);
                    self.defs = self.defs.iter().map(|(a, b)| (sub(a, k, &e), sub(b, k, &e))).collect();
                    eqs = eqs.iter().map(|f| sub(f, k, &e)).collect(); self.steps.push(Step::Aff { k, e }); self.d -= 1; } } }
        Ok(())
    }
    // U1/U2: Cl to fixpoint. Err = refuted (constant 1 in Q0, sound since Q vanishes on Sol)
    fn cl(&mut self) -> Result<(), ()> { loop {
        let d = self.d;
        self.defs.retain(|(a, b)| (nz(&a[..d]) || a[d] == 1) && (nz(&b[..d]) || b[d] == 1));
        let nq = d * d.saturating_sub(1) / 2; let len = nq + d + 1;
        let (r, piv, _) = gauss(self.defs.iter().map(|(a, b)| Q::prod(a, b).flat()), len);
        let eqs: Vec<V> = r.iter().zip(&piv).filter(|(_, &p)| p >= nq).map(|(row, _)| row[nq..].to_vec()).collect();
        if eqs.is_empty() { return Ok(()); } XN.fetch_add(eqs.len(), Relaxed); self.elim_all(eqs)?; } }
    // exact test along a fixed direction (§23.19 (F)): λ with Δ_dir q* ≡ 1 and B_s ∧ c = 0 on H = {z_i = 0}
    fn test_dir(&self, dir: &V) -> Option<(usize, V)> {
        let (d, m) = (self.d, self.defs.len()); let i = (0..d).find(|&k| dir[k] == 1)?;
        let al: V = self.defs.iter().map(|(a, _)| dot(&a[..d], dir)).collect(); let be: V = self.defs.iter().map(|(_, b)| dot(&b[..d], dir)).collect();
        let mut rows: Vec<V> = vec![];
        for p in 0..=d { let mut row: V = (0..m).map(|j| { let (a, b) = &self.defs[j]; (al[j] & b[p]) ^ (be[j] & a[p]) ^ if p == d { al[j] & be[j] } else { 0 } }).collect(); row.push((p == d) as u8); rows.push(row); }
        let lc: Vec<V> = (0..m).map(|j| { let (a, b) = &self.defs[j]; let v: V = (0..d).map(|p| (al[j] & b[p]) ^ (be[j] & a[p])).collect(); drop_(&v, i) }).collect();
        let (cb, cp, _) = gauss(lc, d - 1);
        let ah: Vec<V> = self.defs.iter().map(|(a, _)| drop_(&a[..d].to_vec(), i)).collect(); let bh: Vec<V> = self.defs.iter().map(|(_, b)| drop_(&b[..d].to_vec(), i)).collect();
        for (c, &t) in cb.iter().zip(&cp) { // basis of ker c: v_p = e_p + c_p e_t (p ≠ t); B_s(v_p, v_r) = 0
            let ks: Vec<usize> = (0..d - 1).filter(|&p| p != t).collect();
            let av: Vec<V> = (0..m).map(|j| ks.iter().map(|&p| ah[j][p] ^ (c[p] & ah[j][t])).collect()).collect();
            let bv: Vec<V> = (0..m).map(|j| ks.iter().map(|&p| bh[j][p] ^ (c[p] & bh[j][t])).collect()).collect();
            for x in 0..ks.len() { for y in x + 1..ks.len() { let mut row: V = (0..m).map(|j| (av[j][x] & bv[j][y]) ^ (av[j][y] & bv[j][x])).collect(); if nz(&row) { row.push(0); rows.push(row); } } } }
        let (r, piv, ok) = gauss(rows, m); if !ok { return None; }
        let mut lam = vec![0; m]; for (k, &p) in piv.iter().enumerate() { lam[p] = r[k][m]; } Some((i, lam))
    }
    // U4. false = representation not product-preserving for this λ (counted, step not taken)
    fn contract(&mut self, dir: &V, i: usize, lam: &[u8]) -> bool {
        let (d, dh) = (self.d, self.d - 1); let mut one = vec![0; dh + 1]; one[dh] = 1;
        let hs: Vec<(V, V)> = self.defs.iter().map(|(a, b)| (drop_(a, i), drop_(b, i))).collect();
        let mut s = Q::zero(dh); for j in 0..hs.len() { if lam[j] == 1 { s.add(&Q::prod(&hs[j].0, &hs[j].1)); } }
        let mut nd: Vec<Option<(V, V)>> = vec![];
        for (j, (a, b)) in self.defs.iter().enumerate() { let (al, be) = (dot(&a[..d], dir), dot(&b[..d], dir)); let (ah, bh) = hs[j].clone();
            if al == 0 && be == 0 { nd.push(Some((ah, bh))); continue; }
            let (l, x0) = match (al, be) { (1, 0) => (bh, ah), (0, 1) => (ah, bh), _ => { let mut l = ah.clone(); xr(&mut l, &bh); l[dh] ^= 1; (l, ah) } };
            let mut x = Q::aff(&x0); x.add(&s); let mm = |p: usize, r: usize| x.m[p * dh + r];
            match (0..dh).find(|&k| l[k] == 1) {
                None => { if l[dh] == 0 { nd.push(None); continue; } if !x.is_aff() { REPFAIL.fetch_add(1, Relaxed); return false; }
                    let mut g = x.l.clone(); g.push(x.c); nd.push(Some((g, one.clone()))); }
                Some(k) => { let t = l[dh] ^ 1; // y0 = t·e_k lies on {L = 1}; X must be affine on that hyperplane
                    for p in (0..dh).filter(|&p| p != k) { for r in (p + 1..dh).filter(|&r| r != k) { if mm(p, r) ^ (l[r] & mm(p, k)) ^ (l[p] & mm(k, r)) == 1 { REPFAIL.fetch_add(1, Relaxed); return false; } } }
                    let mut g = vec![0u8; dh + 1]; for p in (0..dh).filter(|&p| p != k) { g[p] = (t & mm(k, p)) ^ (l[p] & mm(p, k)) ^ x.l[p] ^ (l[p] & x.l[k]); }
                    g[dh] = (t & x.l[k]) ^ x.c; nd.push(Some((l, g))); } } }
        if std::env::var("ANDCHK").is_ok() && dh <= 14 { for ym in 0..1usize << dh { let y: V = (0..dh).map(|p| (ym >> p & 1) as u8).collect();
            let mut z = y.clone(); z.insert(i, 0); if s.ev(&y) == 1 { xr(&mut z, dir); }
            for (j, (a, b)) in self.defs.iter().enumerate() { let new = nd[j].as_ref().map_or(0, |(p, q)| ev(p, &y) & ev(q, &y)); assert_eq!(ev(a, &z) & ev(b, &z), new, "contraction identity fails"); } } }
        self.steps.push(Step::Pol { i, dir: dir.clone(), s }); self.defs = nd.into_iter().flatten().collect(); self.d = dh; true
    }
    // U3: complete search §23.20 (4): candidate lines/planes C, D_C linear, directions b_i and b_i + b_j of a basis of D_C
    fn find_pivot(&mut self) -> bool {
        let d = self.d; let lin: Vec<(V, V)> = self.defs.iter().map(|(a, b)| (a[..d].to_vec(), b[..d].to_vec())).collect();
        let (mut cand, mut seen) = (vec![], HashSet::new());
        for (a, b) in &lin { let mut ab = a.clone(); xr(&mut ab, b); for v in [a.clone(), b.clone(), ab] { if nz(&v) && seen.insert(v.clone()) { cand.push(v); } } }
        let mut cs: Vec<Vec<V>> = cand.iter().map(|v| vec![v.clone()]).collect(); let mut ps = HashSet::new();
        for x in 0..cand.len() { for y in x + 1..cand.len() { let mut w = cand[x].clone(); xr(&mut w, &cand[y]); let mut key = vec![cand[x].clone(), cand[y].clone(), w]; key.sort(); if ps.insert(key) { cs.push(vec![cand[x].clone(), cand[y].clone()]); } } }
        let ex = std::env::var("ANDEX").is_ok() && d <= 14 && { EXCALLS.fetch_add(1, Relaxed); (1..1usize << d).any(|dm| self.test_dir(&(0..d).map(|p| (dm >> p & 1) as u8).collect()).is_some()) };
        let (mut tested, mut found) = (HashSet::new(), false);
        for gens in cs {
            let inc = |f: &V| !nz(f) || gens.contains(f) || (gens.len() == 2 && { let mut w = gens[0].clone(); xr(&mut w, &gens[1]); *f == w });
            let mut rows: Vec<V> = gens.clone();
            for (a, b) in &lin { let mut ab = a.clone(); xr(&mut ab, b); let (p10, p01, p11) = (inc(b), inc(a), inc(&ab));
                if p10 && p01 {} else if p10 { rows.push(b.clone()) } else if p01 { rows.push(a.clone()) } else if p11 { rows.push(ab) } else { rows.push(a.clone()); rows.push(b.clone()); } }
            let (r, piv, _) = gauss(rows, d); let ns = nullspace(&r, &piv, d);
            let mut dirs = ns.clone(); for x in 0..ns.len() { for y in x + 1..ns.len() { let mut w = ns[x].clone(); xr(&mut w, &ns[y]); dirs.push(w); } } // ponytail: O(dim²) directions per C
            for dir in dirs { if !tested.insert(dir.clone()) { continue; }
                if let Some((i, lam)) = self.test_dir(&dir) { found = true; if self.contract(&dir, i, &lam) { return true; } } } }
        if ex && !found { EXMISS.fetch_add(1, Relaxed); eprintln!("EXMISS d={d} m={}", self.defs.len()); }
        false
    }
    fn back(&self, mut z: V) -> V { for st in self.steps.iter().rev() { match st {
        Step::Aff { k, e } => { let v = ev(e, &z); z.insert(*k, v); }
        Step::Pol { i, dir, s } => { let f = s.ev(&z); z.insert(*i, 0); if f == 1 { xr(&mut z, dir); } } } } z }
    fn sat_at(&self, z: &[u8]) -> bool { self.defs.iter().all(|(a, b)| ev(a, z) & ev(b, z) == 0) }
    fn count(&self) -> usize { (0..1usize << self.d).filter(|zm| self.sat_at(&(0..self.d).map(|p| (zm >> p & 1) as u8).collect::<V>())).count() }
    // P10: Ok(Some(z)) witness, Ok(None) refuted over all 2^|C| branches (sound), Err(|C|) cover above limit
    // seed 0: RREF basis; seed > 0: a maximal independent subset of the factor forms in shuffled order (owner basis freedom)
    fn ctrl(&self, limit: usize, seed: u64) -> Result<Option<V>, usize> {
        let d = self.d; let forms: Vec<&V> = self.defs.iter().flat_map(|(a, b)| [a, b]).collect();
        let bs: Vec<V> = if seed == 0 { gauss(forms.iter().map(|f| f[..d].to_vec()), d).0 } else {
            let mut ix: Vec<usize> = (0..forms.len()).collect(); let mut rnd = rng(seed); for i in (1..ix.len()).rev() { ix.swap(i, rnd(i + 1)); }
            let mut sp = Span::default(); ix.iter().filter(|&&i| sp.add(&forms[i][..d].to_vec())).map(|&i| forms[i][..d].to_vec()).collect() };
        let r = bs.len();
        let sup: Vec<Vec<usize>> = forms.iter().map(|f| { let x = solve_lin((0..d).map(|t| { let mut row: V = bs.iter().map(|b| b[t]).collect(); row.push(f[t]); row }).collect(), r).expect("form outside basis span"); (0..r).filter(|&k| x[k] == 1).collect() }).collect();
        let mut cov = vec![false; r];
        for s in &sup { let fr: Vec<usize> = s.iter().copied().filter(|&k| !cov[k]).collect(); for pr in fr.chunks(2) { if pr.len() == 2 { cov[pr[0]] = true; cov[pr[1]] = true; } } }
        let cs: Vec<usize> = (0..r).filter(|&k| cov[k]).collect(); LASTC.store(cs.len(), Relaxed); if cs.len() > limit { return Err(cs.len()); }
        for mask in 0..1usize << cs.len() { let mut y = vec![0u8; r]; for (t, &k) in cs.iter().enumerate() { y[k] = (mask >> t & 1) as u8; }
            // factor = const + y_free; "factor = 0" is a literal (k, value) or a constant
            let lit = |f: &V, s: &Vec<usize>| -> Result<(usize, u8), bool> { let mut v = f[d]; let mut fr = None; for &k in s { if cov[k] { v ^= y[k]; } else { fr = Some(k); } }
                match fr { Some(k) => Ok((k, v)), None => Err(v == 0) } };
            let mut cl: Vec<((usize, u8), (usize, u8))> = vec![]; let mut dead = false;
            for j in 0..self.defs.len() { match (lit(forms[2 * j], &sup[2 * j]), lit(forms[2 * j + 1], &sup[2 * j + 1])) {
                (Err(true), _) | (_, Err(true)) => {}, (Err(false), Err(false)) => { dead = true; break; }
                (Ok(x), Err(false)) | (Err(false), Ok(x)) => cl.push((x, x)), (Ok(x), Ok(w)) => cl.push((x, w)) } }
            if dead { continue; }
            if let Some(val) = two_sat(r, &cl) { for k in 0..r { if !cov[k] { y[k] = val[k]; } }
                let z = solve_lin((0..r).map(|k| { let mut row = bs[k].clone(); row.push(y[k]); row }).collect(), d).expect("basis values inconsistent");
                assert!(self.sat_at(&z), "P10 witness fails residual"); return Ok(Some(z)); } }
        Ok(None)
    }
    // owner message #6 metrics on the residual: p forms, rank, h = p − rank, G-components k, max local h_i, interface width b
    // for the component order by first form index (order not optimised: b is an upper bound for this order only)
    fn metrics(&self) -> String {
        let d = self.d; let mut idx: std::collections::HashMap<V, usize> = Default::default(); let mut list: Vec<V> = vec![];
        let mut id = |f: &V, list: &mut Vec<V>| -> Option<usize> { let l = f[..d].to_vec(); if !nz(&l) { return None; } Some(*idx.entry(l.clone()).or_insert_with(|| { list.push(l); list.len() - 1 })) };
        let mut edges = vec![]; for (a, b) in &self.defs { if let (Some(x), Some(y)) = (id(a, &mut list), id(b, &mut list)) { edges.push((x, y)); } }
        let p = list.len(); let mut uf: Vec<usize> = (0..p).collect();
        fn f(u: &mut Vec<usize>, x: usize) -> usize { if u[x] != x { let r = f(u, u[x]); u[x] = r; } u[x] }
        for (x, y) in edges { let (a, b) = (f(&mut uf, x), f(&mut uf, y)); uf[a] = b; }
        let mut comps: Vec<Vec<usize>> = vec![]; let mut cid = std::collections::HashMap::new();
        for i in 0..p { let r = f(&mut uf, i); let c = *cid.entry(r).or_insert_with(|| { comps.push(vec![]); comps.len() - 1 }); comps[c].push(i); }
        let rk = |ids: &[usize]| gauss(ids.iter().map(|&i| list[i].clone()), d).0.len();
        let all: Vec<usize> = (0..p).collect(); let r = rk(&all);
        let hmax = comps.iter().map(|c| c.len() - rk(c)).max().unwrap_or(0);
        let mut b = 0; for i in 1..comps.len() { let x: Vec<usize> = comps[..i].concat(); let y: Vec<usize> = comps[i..].concat(); b = b.max(rk(&x) + rk(&y) - r); }
        format!("p={p} rank={r} h={} k={} max_hi={hmax} b={b}", p - r, comps.len())
    }
    // BFS order of the given defect groups (adjacent = share a z-coordinate), components one after another
    fn bfs_order(&self, groups: &[usize]) -> Vec<usize> {
        let d = self.d; let mut by: Vec<Vec<usize>> = vec![vec![]; d];
        for &j in groups { let (a, b) = &self.defs[j]; for t in 0..d { if a[t] == 1 || b[t] == 1 { by[t].push(j); } } }
        let nb = |j: usize| -> Vec<usize> { let (a, b) = &self.defs[j]; let mut v: Vec<usize> = (0..d).filter(|&t| a[t] == 1 || b[t] == 1).flat_map(|t| by[t].clone()).collect(); v.sort(); v.dedup(); v };
        let bfs = |s: usize, seen: &mut HashSet<usize>| -> Vec<usize> { let mut q = std::collections::VecDeque::from([s]); seen.insert(s); let mut o = vec![];
            while let Some(u) = q.pop_front() { o.push(u); for w in nb(u) { if seen.insert(w) { q.push_back(w); } } } o };
        let (mut seen, mut order) = (HashSet::new(), vec![]);
        for &g in groups { if seen.contains(&g) { continue; } let far = *bfs(g, &mut seen.clone()).last().unwrap(); order.extend(bfs(far, &mut seen)); }
        order
    }
    // P12 owner syndrome tree composition (2026-12-05 #6–#9) with recursive affine absorption (§10), caterpillar decomposition in
    // BFS order (heuristic: b is an upper bound of the branch-width for this order only). Returns (result, metrics).
    fn p12(&self, cap: usize) -> (Result<Option<V>, usize>, String) {
        let (d, m) = (self.d, self.defs.len()); let forms: Vec<V> = self.defs.iter().flat_map(|(a, b)| [a.clone(), b.clone()]).collect();
        let (kr, kp, _) = gauss((0..d).map(|t| forms.iter().map(|f| f[t]).collect::<V>()), 2 * m); let hk = nullspace(&kr, &kp, 2 * m); let s = hk.len();
        let h: Vec<V> = (0..2 * m).map(|i| hk.iter().map(|w| w[i]).collect()).collect();
        let t: V = hk.iter().map(|w| (0..2 * m).fold(0u8, |x, i| x ^ (w[i] & forms[i][d]))).collect();
        let (mut lsp, mut absorbed, mut isab) = (Span::default(), vec![], vec![false; m]);
        loop { let mut ch = false; for j in 0..m { if isab[j] { continue; } let (pa, pb) = (lsp.reduce(&h[2 * j]), lsp.reduce(&h[2 * j + 1]));
                if !nz(&pa) || !nz(&pb) || pa == pb { lsp.add(&pa); lsp.add(&pb); isab[j] = true; absorbed.push(j); ch = true; } } if !ch { break; } }
        let core: Vec<usize> = (0..m).filter(|&j| !isab[j]).collect(); let g = |i: usize| lsp.reduce(&h[i]);
        let all: Vec<usize> = (0..m).collect(); let (bfull, _) = width(&self.bfs_order(&all), &|j| vec![h[2 * j].clone(), h[2 * j + 1].clone()]);
        let order = self.bfs_order(&core); let (b, minbal) = width(&order, &|j| vec![g(2 * j), g(2 * j + 1)]);
        let met = format!("s={s} absorbed={} core={} b_full={bfull} b_NL={b} minbal_NL={minbal}", absorbed.len(), core.len());
        // shift: π(t) = Σ τ_j, τ_j ∈ π(W_j)
        let pt = lsp.reduce(&t); let nc = 2 * core.len();
        let x = match solve_lin((0..s).map(|k| { let mut row: V = core.iter().flat_map(|&j| [g(2 * j)[k], g(2 * j + 1)[k]]).collect(); row.push(pt[k]); row }).collect(), nc) { Some(x) => x, None => return (Ok(None), met) };
        if b > cap { return (Err(b), met); }
        let mut suf = vec![Span::default(); order.len() + 1]; for i in (0..order.len()).rev() { suf[i] = suf[i + 1].clone(); suf[i].add(&g(2 * order[i])); suf[i].add(&g(2 * order[i] + 1)); }
        let pos: std::collections::HashMap<usize, usize> = core.iter().enumerate().map(|(k, &j)| (j, k)).collect();
        let mut tables: Vec<std::collections::HashMap<V, (V, u8)>> = vec![]; let zero = vec![0u8; s];
        let mut cur: std::collections::HashMap<V, (V, u8)> = [(zero.clone(), (zero.clone(), 0))].into();
        for (i, &j) in order.iter().enumerate() { let k = pos[&j]; let (ga, gb) = (g(2 * j), g(2 * j + 1));
            let mut tau = vec![0u8; s]; if x[2 * k] == 1 { xr(&mut tau, &ga); } if x[2 * k + 1] == 1 { xr(&mut tau, &gb); }
            let leaves = [tau.clone(), { let mut v = tau.clone(); xr(&mut v, &ga); v }, { let mut v = tau.clone(); xr(&mut v, &gb); v }];
            let mut next = std::collections::HashMap::new();
            for u in cur.keys() { for (c, lf) in leaves.iter().enumerate() { let mut w = u.clone(); xr(&mut w, lf); if suf[i + 1].contains(&w) { next.entry(w).or_insert((u.clone(), c as u8)); } } }
            if next.len() > 1 << cap { return (Err(b), met); } if next.is_empty() { return (Ok(None), met); }
            tables.push(next.clone()); cur = next; }
        if !cur.contains_key(&zero) { return (Ok(None), met); }
        let mut choice = vec![0u8; m]; let mut st = zero.clone();
        for i in (0..order.len()).rev() { let (prev, c) = tables[i][&st].clone(); choice[order[i]] = c; st = prev; }
        let contrib = |j: usize, c: u8| -> V { match c { 1 => h[2 * j].clone(), 2 => h[2 * j + 1].clone(), _ => vec![0u8; s] } };
        let mut r = t.clone(); for &j in &core { xr(&mut r, &contrib(j, choice[j])); }
        for idx in (0..absorbed.len()).rev() { let j = absorbed[idx]; let mut lp = Span::default(); for &q in &absorbed[..idx] { lp.add(&h[2 * q]); lp.add(&h[2 * q + 1]); }
            let c = (0..3u8).find(|&c| { let mut w = r.clone(); xr(&mut w, &contrib(j, c)); lp.contains(&w) }).expect("absorption back-substitution failed");
            choice[j] = c; xr(&mut r, &contrib(j, c)); }
        assert!(!nz(&r), "syndrome not cleared");
        let y: V = (0..2 * m).map(|i| ((i % 2 == 0 && choice[i / 2] == 1) || (i % 2 == 1 && choice[i / 2] == 2)) as u8).collect();
        let z = solve_lin((0..2 * m).map(|i| { let mut row = forms[i][..d].to_vec(); row.push(y[i] ^ forms[i][d]); row }).collect(), d).expect("Hy = t but Az = y + c inconsistent");
        assert!(self.sat_at(&z), "P12 witness fails residual"); (Ok(Some(z)), met)
    }
    // P11 owner syndrome correction (2026-12-05): y = distinct factor forms, G 2-CNF, Hy = 0 (h = p − rank rows);
    // minimal correction = implication closure of ≤ h start vertices. Ok(Some) witness, Ok(None) refuted, Err(h) above limit
    fn synd(&self, hmax: usize) -> Result<Option<V>, usize> {
        let d = self.d; let mut idx: std::collections::HashMap<V, usize> = Default::default(); let mut list: Vec<V> = vec![];
        for (a, b) in &self.defs { for f in [a, b] { let l = f[..d].to_vec(); if nz(&l) && !idx.contains_key(&l) { idx.insert(l.clone(), list.len()); list.push(l); } } }
        let p = list.len(); let (kr, kp, _) = gauss((0..d).map(|t| list.iter().map(|a| a[t]).collect::<V>()), p); let hk = nullspace(&kr, &kp, p);
        if hk.len() > hmax { return Err(hk.len()); }
        let lit = |f: &V| -> Result<(usize, u8), bool> { let l = f[..d].to_vec(); if nz(&l) { Ok((idx[&l], f[d])) } else { Err(f[d] == 0) } };
        let mut cl = vec![];
        for (a, b) in &self.defs { match (lit(a), lit(b)) { (Err(true), _) | (_, Err(true)) => {}, (Err(false), Err(false)) => return Ok(None),
            (Ok(x), Err(false)) | (Err(false), Ok(x)) => cl.push((x, x)), (Ok(x), Ok(w)) => cl.push((x, w)) } }
        let y0 = match two_sat(p, &cl) { Some(y) => y, None => return Ok(None) };
        let tgt: V = hk.iter().map(|w| dot(w, &y0)).collect();
        let (mut imp, mut conf) = (vec![vec![]; p], vec![]);
        for &(x, w) in &cl { match (x.1 ^ y0[x.0], w.1 ^ y0[w.0]) { (0, 0) => conf.push((x.0, w.0)), (0, 1) => imp[x.0].push(w.0), (1, 0) => imp[w.0].push(x.0), _ => panic!("y0 violates G") } }
        let mut found = None;
        fn rec(start: usize, k: usize, cur: &mut Vec<usize>, p: usize, f: &mut dyn FnMut(&[usize]) -> bool) -> bool {
            if f(cur) { return true; } if k == 0 { return false; }
            for i in start..p { cur.push(i); if rec(i + 1, k - 1, cur, p, f) { return true; } cur.pop(); } false }
        rec(0, hk.len(), &mut vec![], p, &mut |sv: &[usize]| {
            let mut u = vec![0u8; p]; let mut stk: Vec<usize> = sv.to_vec(); for &i in sv { u[i] = 1; }
            while let Some(i) = stk.pop() { for &j in &imp[i] { if u[j] == 0 { u[j] = 1; stk.push(j); } } }
            if conf.iter().any(|&(i, j)| u[i] == 1 && u[j] == 1) || hk.iter().zip(&tgt).any(|(w, &t)| dot(w, &u) != t) { return false; }
            let y: V = (0..p).map(|i| y0[i] ^ u[i]).collect();
            let (r, piv, ok) = gauss((0..p).map(|i| { let mut v = list[i].clone(); v.push(y[i]); v }), d); assert!(ok, "Hy = 0 but A z = y inconsistent");
            let mut z = vec![0u8; d]; for (k, &q) in piv.iter().enumerate() { z[q] = r[k][d]; } found = Some(z); true });
        if let Some(z) = &found { assert!(self.sat_at(z), "P11 witness fails residual"); }
        Ok(found)
    }
}
// 2-SAT, literal (k, v) means y_k = v; node 2k+v. Kosaraju; y_k = 1 iff comp(y_k=1) after comp(y_k=0) in topological order.
fn two_sat(r: usize, cl: &[((usize, u8), (usize, u8))]) -> Option<V> {
    let n = 2 * r; let (mut g, mut gt) = (vec![vec![]; n], vec![vec![]; n]); let node = |(k, v): (usize, u8)| 2 * k + v as usize;
    for &(a, b) in cl { let (na, nb) = (node(a), node(b)); g[na ^ 1].push(nb); g[nb ^ 1].push(na); gt[nb].push(na ^ 1); gt[na].push(nb ^ 1); }
    let mut order = vec![]; let mut vis = vec![false; n];
    for s in 0..n { if vis[s] { continue; } let mut st = vec![(s, 0usize)]; vis[s] = true;
        while let Some(&mut (u, ref mut it)) = st.last_mut() { if *it < g[u].len() { let w = g[u][*it]; *it += 1; if !vis[w] { vis[w] = true; st.push((w, 0)); } } else { order.push(u); st.pop(); } } }
    let mut comp = vec![usize::MAX; n]; let mut c = 0;
    for &s in order.iter().rev() { if comp[s] != usize::MAX { continue; } let mut st = vec![s]; comp[s] = c;
        while let Some(u) = st.pop() { for &w in &gt[u] { if comp[w] == usize::MAX { comp[w] = c; st.push(w); } } } c += 1; }
    (0..r).map(|k| if comp[2 * k] == comp[2 * k + 1] { None } else { Some((comp[2 * k + 1] > comp[2 * k]) as u8) }).collect()
}
fn unit(n: usize, i: usize) -> V { let mut v = vec![0; n + 1]; v[i] = 1; v }
// clause E(a,b,c) on F2^n: parity a+b+c = 1 and defect x_a·x_b = 0. zeros: variables fixed to 0 (constant slots).
fn from_cnf(h: &[[usize; 3]], n: usize, zeros: &[usize]) -> Result<St, ()> {
    let mut st = St { d: n, defs: h.iter().map(|t| (unit(n, t[0]), unit(n, t[1]))).collect(), steps: vec![] };
    let mut eqs: Vec<V> = h.iter().map(|t| { let mut v = vec![0; n + 1]; for &i in t { v[i] ^= 1; } v[n] ^= 1; v }).collect();
    eqs.extend(zeros.iter().map(|&z| unit(n, z))); st.elim_all(eqs)?; Ok(st)
}
fn check(h: &[[usize; 3]], x: &[u8]) -> bool { h.iter().all(|t| t.iter().filter(|&&i| x[i] == 1).count() == 1) }
#[derive(Debug)] enum Out { Poly, P10, P11, P12, Bf, Unsat(&'static str), Blocked }
// U1–U4 to the blocked residual, then P10 and P11 (both always evaluated, for cross-checking), then brute force (d ≤ 22, lab only)
struct Res { o: Out, w: Option<V>, d: usize, m: usize, p10: String, p11: String, met: String }
fn solve(st: &mut St, limit: usize, hmax: usize) -> Res {
    loop { if st.cl().is_err() { return Res { o: Out::Unsat("Cl"), w: None, d: st.d, m: st.defs.len(), p10: "-".into(), p11: "-".into(), met: "-".into() }; }
        if st.defs.is_empty() || !st.find_pivot() { break; } PIV.fetch_add(1, Relaxed); }
    let (d, m) = (st.d, st.defs.len());
    if m == 0 { return Res { o: Out::Poly, w: Some(st.back(vec![0; d])), d, m, p10: "-".into(), p11: "-".into(), met: "-".into() }; }
    let bseeds: u64 = std::env::var("BSEEDS").map_or(0, |x| x.parse().unwrap()); let cap: usize = std::env::var("P12CAP").map_or(18, |x| x.parse().unwrap());
    let mut c10 = st.ctrl(limit, 0); let mut best = LASTC.load(Relaxed);
    for sd in 1..=bseeds { if !matches!(c10, Err(_)) { break; } let r = st.ctrl(limit, sd); best = best.min(LASTC.load(Relaxed)); if !matches!(r, Err(_)) { c10 = r; } }
    let c11 = st.synd(hmax); let (c12, m12) = st.p12(cap);
    let f = |r: &Result<Option<V>, usize>| match r { Ok(Some(_)) => "sat".to_string(), Ok(None) => "refuted".into(), Err(k) => format!("over({k})") };
    let (p10, p11) = (format!("{}|C|min={}", f(&c10), best), format!("{} p12={} [{m12}]", f(&c11), f(&c12)));
    let (o, w) = match (c10, c11, c12) { (Ok(Some(z)), _, _) => (Out::P10, Some(st.back(z))), (_, Ok(Some(z)), _) => (Out::P11, Some(st.back(z))), (_, _, Ok(Some(z))) => (Out::P12, Some(st.back(z))),
        (Ok(None), _, _) => (Out::Unsat("P10 all branches"), None), (_, Ok(None), _) => (Out::Unsat("P11 exhaustive"), None), (_, _, Ok(None)) => (Out::Unsat("P12"), None),
        _ => if d <= 22 { match (0..1usize << d).map(|zm| (0..d).map(|p| (zm >> p & 1) as u8).collect::<V>()).find(|z| st.sat_at(z)) {
            Some(z) => (Out::Bf, Some(st.back(z))), None => (Out::Unsat("residual brute force"), None) } } else { (Out::Blocked, None) } };
    Res { o, w, d, m, p10, p11, met: st.metrics() }
}
fn rng(seed: u64) -> impl FnMut(usize) -> usize { let mut st = seed | 1; move |k| { st ^= st << 13; st ^= st >> 7; st ^= st << 17; (st as usize) % k } }
// ladder (prism graph) C_r × K2: cubic, bipartite iff r even. edges as vertex pairs
fn cubic(nv: usize, seed: u64) -> Vec<(usize, usize)> { let mut rnd = rng(seed); loop { // pairing model, retry until simple and connected
    let mut pts: Vec<usize> = (0..3 * nv).map(|i| i / 3).collect(); for i in (1..pts.len()).rev() { pts.swap(i, rnd(i + 1)); }
    let e: Vec<(usize, usize)> = pts.chunks(2).map(|c| (c[0].min(c[1]), c[0].max(c[1]))).collect(); let mut u = e.clone(); u.sort(); u.dedup();
    if u.len() != e.len() || e.iter().any(|&(a, b)| a == b) { continue; }
    let mut seen = vec![false; nv]; let mut st = vec![0]; seen[0] = true; while let Some(x) = st.pop() { for &(a, b) in &e { for (p, q) in [(a, b), (b, a)] { if p == x && !seen[q] { seen[q] = true; st.push(q); } } } }
    if seen.iter().all(|&x| x) { return e; } } }
// Tseitin (all charges 1) through the Exact-One parity gadget (lean/T363_DnnfExt.lean); vars: edges, zero slot, 9 aux per vertex
fn tseitin_cnf(e: &[(usize, usize)], nv: usize) -> (Vec<[usize; 3]>, usize, usize) { let z = e.len(); let mut n = z + 1; let mut h = vec![];
    for v in 0..nv { let inc: Vec<usize> = (0..e.len()).filter(|&k| e[k].0 == v || e[k].1 == v).collect(); let b = n; n += 9;
        let (x, y, w, ga, gb, gc, gd, u, vv, xb, yb, zb) = (inc[0], inc[1], inc[2], b, b + 1, b + 2, b + 3, b + 4, b + 5, b + 6, b + 7, b + 8);
        h.extend([[ga, gb, u], [gc, gd, vv], [u, vv, z], [ga, gd, xb], [gb, gd, yb], [gc, gd, zb], [x, xb, z], [y, yb, z], [w, zb, z]]); }
    (h, n, z) }
fn ladder(r: usize) -> Vec<(usize, usize)> { (0..r).flat_map(|i| [(i, (i + 1) % r), (r + i, r + (i + 1) % r), (i, r + i)]).collect() }
fn main() {
    let a: Vec<String> = std::env::args().collect(); let limit: usize = std::env::var("CTRLMAX").map_or(20, |s| s.parse().unwrap()); let hmax: usize = std::env::var("HMAX").map_or(3, |s| s.parse().unwrap());
    let stats = || format!("pivots={} repfail={} extracted={} exmiss={}/{}", PIV.load(Relaxed), REPFAIL.load(Relaxed), XN.load(Relaxed), EXMISS.load(Relaxed), EXCALLS.load(Relaxed));
    // replay <cnf> <eqs>: residual = CNF ∧ given affine equations (each line: variable indices with coefficient 1, then "= rhs").
    // Used for factorsel stalls: the equations are its S rows (all implied by CNF ∧ certified commits), so Sol is unchanged.
    if a[1] == "replay" { let h: Vec<[usize; 3]> = std::fs::read_to_string(&a[2]).unwrap().lines().filter(|l| !l.trim().is_empty()).map(|l| { let x: Vec<usize> = l.split_whitespace().map(|t| t.parse().unwrap()).collect(); [x[0], x[1], x[2]] }).collect();
        let n: usize = a[4].parse().unwrap();
        let eqs: Vec<V> = std::fs::read_to_string(&a[3]).unwrap().lines().filter(|l| !l.trim().is_empty()).map(|l| { let (lhs, rhs) = l.split_once('=').unwrap(); let mut v = vec![0u8; n + 1]; for t in lhs.split_whitespace() { v[t.parse::<usize>().unwrap()] ^= 1; } v[n] = rhs.trim().parse().unwrap(); v }).collect();
        let t0 = std::time::Instant::now();
        // equations are in ORIGINAL coordinates: eliminate them together with the parity rows (elim_all works on the current coordinates)
        let d0 = match from_cnf(&h, n, &[]) { Ok(s) => s.d, Err(()) => { println!("REPLAY Unsat(parity)"); return; } };
        let mut st = St { d: n, defs: h.iter().map(|t| (unit(n, t[0]), unit(n, t[1]))).collect(), steps: vec![] };
        let mut all: Vec<V> = h.iter().map(|t| { let mut v = vec![0; n + 1]; for &i in t { v[i] ^= 1; } v[n] ^= 1; v }).collect(); all.extend(eqs);
        if st.elim_all(all).is_err() { println!("REPLAY Unsat(eqs)"); return; } let (d1, m1) = (st.d, st.defs.len());
        let r = solve(&mut st, limit, hmax); let ok = r.w.as_ref().map(|w| check(&h, w));
        println!("REPLAY d_parity={d0} d_after_eqs={d1} defs={m1} -> d_blk={} m_blk={} out={:?} witness_cnf_ok={ok:?} p10={} p11={} met={} secs={:.2} {}", r.d, r.m, r.o, r.p10, r.p11, r.met, t0.elapsed().as_secs_f64(), stats()); return; }
    if a[1] == "selftest" { let mut rnd = rng(0x9E3779B97F4A7C15); let mut tally = std::collections::BTreeMap::new();
        for _ in 0..600 { let n = 10 + rnd(9); let m = 2 + rnd(n);
            let h: Vec<[usize; 3]> = (0..m).map(|_| loop { let t = [rnd(n), rnd(n), rnd(n)]; if t[0] != t[1] && t[1] != t[2] && t[0] != t[2] { break t; } }).collect();
            let cnt = (0..1usize << n).filter(|s| h.iter().all(|t| t.iter().filter(|&&i| s >> i & 1 == 1).count() == 1)).count();
            let r = match from_cnf(&h, n, &[]) { Err(()) => Res { o: Out::Unsat("parity"), w: None, d: 0, m: 0, p10: "-".into(), p11: "-".into(), met: "-".into() }, Ok(mut st) => { let r = solve(&mut st, limit, hmax);
                if !matches!(r.o, Out::Unsat("Cl") | Out::Unsat("parity")) { assert_eq!(st.count(), cnt, "residual count differs (bijection broken)"); } r } };
            match &r.o { Out::Unsat(_) => assert_eq!(cnt, 0, "unsound UNSAT"), Out::Blocked => {}, _ => { assert!(check(&h, r.w.as_ref().unwrap()), "witness fails CNF"); } }
            if cnt > 0 { assert!(!r.p10.starts_with("refuted"), "P10 refuted a SAT instance"); assert!(!r.p11.starts_with("refuted"), "P11 refuted a SAT instance"); assert!(!r.p11.contains("p12=refuted"), "P12 refuted a SAT instance"); }
            if cnt == 0 { assert!(!r.p10.starts_with("sat") && !r.p11.starts_with("sat") && !r.p11.contains("p12=sat")); }
            let key = format!("{} {} p10={} p11={}", if cnt > 0 { "SAT" } else { "UNSAT" }, match r.o { Out::Unsat(x) => format!("Unsat({x})"), x => format!("{x:?}") }, r.p10.split("|C|").next().unwrap(), r.p11.split(" [").next().unwrap());
            *tally.entry(key).or_insert(0usize) += 1; }
        println!("SELFTEST PASSED (600, brute-force counts equal): {tally:?} {}", stats()); return; }
    if a[1] == "fam" { let r: usize = a[3].parse().unwrap(); let seed: u64 = a.get(4).map_or(1, |s| s.parse().unwrap());
        let (h, n, zeros, prod): (Vec<[usize; 3]>, usize, Vec<usize>, Option<St>) = match a[2].as_str() {
            "prism" => ((0..r).flat_map(|i| { let p = (i + r - 1) % r; [[p, i, 2 * r + i], [r + p, r + i, 2 * r + i]] }).collect(), 3 * r, vec![], None),
            "tseitin" | "tseitx" => { let (e, nv) = if a[2] == "tseitin" { (ladder(r), 2 * r) } else { (cubic(r, seed), r) }; let (h, n, z) = tseitin_cnf(&e, nv); (h, n, vec![z], None) }
            "col3" => { let e = cubic(r, seed); let n = 2 * r; // (1+x_v)(1+y_v) = 0, (1+x_u+x_v)(1+y_u+y_v) = 0; x_v at v, y_v at r+v. SAT by Brooks (cubic, not K4)
                let f = |ids: &[usize]| { let mut x = vec![0; n + 1]; for &i in ids { x[i] ^= 1; } x[n] = 1; x };
                let mut defs: Vec<(V, V)> = (0..r).map(|v| (f(&[v]), f(&[r + v]))).collect(); defs.extend(e.iter().map(|&(u, v)| (f(&[u, v]), f(&[r + u, r + v]))));
                (vec![], n, vec![], Some(St { d: n, defs, steps: vec![] })) }
            "sel" => { let (nh, mh) = (r, r * 7 / 10 + 1); let mut rnd = rng(seed); // H: random positive 1-in-3, typically UNSAT for this density? recorded, not assumed
                let hh: Vec<[usize; 3]> = (0..mh).map(|_| loop { let t = [rnd(nh), rnd(nh), rnd(nh)]; if t[0] != t[1] && t[1] != t[2] && t[0] != t[2] { break t; } }).collect();
                let (s, z) = (nh, nh + 1); let mut n = nh + 2; let mut h = vec![];
                for t in &hh { let (u, v, tt) = (n, n + 1, n + 2); n += 3; h.extend([[t[0], t[1], u], [t[2], tt, v], [u, v, z], [s, tt, z]]); }
                (h, n, vec![z], None) }
            "owner" => { let e = ladder(r); let n = 2 * r + 1; let hv = 2 * r; // z_u z_v = 0, (z_u+h)(z_v+h) = 0
                let f = |u: usize, sh: bool| { let mut v = unit(n, u); if sh { v[hv] = 1; } v };
                (vec![], n, vec![], Some(St { d: n, defs: e.iter().flat_map(|&(u, v)| [(f(u, false), f(v, false)), (f(u, true), f(v, true))]).collect(), steps: vec![] })) }
            "cex1" | "cex2" => { let (p, u, v, w, t) = (0, 1, 2, 3, 4); let n = if a[2] == "cex1" { 5 } else { 3 };
                let f = |ids: &[usize], c: u8| { let mut x = vec![0; n + 1]; for &i in ids { x[i] = 1; } x[n] = c; x };
                let defs = if a[2] == "cex1" { vec![(f(&[p], 0), f(&[u], 1)), (f(&[p, v], 0), f(&[u], 0)), (f(&[u], 0), f(&[w], 0)), (f(&[v], 0), f(&[t], 0))] }
                    else { vec![(f(&[p], 0), f(&[u], 1)), (f(&[p, v], 0), f(&[u], 0)), (f(&[p, u], 1), f(&[v], 0))] };
                (vec![], n, vec![], Some(St { d: n, defs, steps: vec![] })) }
            x => panic!("unknown family {x}") };
        let mut st = match prod { Some(s) => s, None => match from_cnf(&h, n, &zeros) { Ok(s) => s, Err(()) => { println!("FAM {} r={r} n={n} RESULT Unsat(parity)", a[2]); return; } } };
        if a[2] == "tseitin" && std::env::var("HALFCUT").is_ok() { // f at the natural half-ladder cut, on the parity-reduced start state (def index = clause index)
            let d = st.d; let rk = |ids: &[usize]| gauss(ids.iter().flat_map(|&j| [st.defs[j].0[..d].to_vec(), st.defs[j].1[..d].to_vec()]), d).0.len();
            let inx = |j: usize| { let v = j / 9; let i = if v < r { v } else { v - r }; i < r / 2 };
            let x: Vec<usize> = (0..st.defs.len()).filter(|&j| inx(j)).collect(); let y: Vec<usize> = (0..st.defs.len()).filter(|&j| !inx(j)).collect();
            let all: Vec<usize> = (0..st.defs.len()).collect(); println!("HALFCUT r={r} f={} (|X|={}, d={d})", rk(&x) + rk(&y) - rk(&all), x.len()); return; }
        let (d0, m0) = (st.d, st.defs.len()); let c0 = if d0 <= 22 { st.count().to_string() } else { "-".into() };
        let t0 = std::time::Instant::now(); let Res { o, w, d, m, p10, p11, met } = solve(&mut st, limit, hmax);
        let ok = w.as_ref().map(|x| if h.is_empty() { true } else { check(&h, x) });
        let c1 = if d <= 22 && !matches!(o, Out::Unsat(_)) { st.count().to_string() } else { "-".into() };
        println!("FAM {} r={r} seed={seed} n={n} clauses={} start d={d0} m={m0} #sol={c0} | residual d={d} m={m} #sol={c1} | RESULT {o:?} p10={p10} p11={p11} [{met}] witness_ok={ok:?} {:.2}s {}", a[2], h.len(), t0.elapsed().as_secs_f64(), stats());
        return; }
    let h: Vec<[usize; 3]> = std::fs::read_to_string(&a[1]).unwrap().lines().filter(|l| !l.trim().is_empty())
        .map(|l| { let x: Vec<usize> = l.split_whitespace().map(|s| s.parse().unwrap()).collect(); [x[0], x[1], x[2]] }).collect();
    let n = h.iter().flatten().max().unwrap() + 1; let t0 = std::time::Instant::now();
    match from_cnf(&h, n, &[]) { Err(()) => println!("RESULT Unsat(parity)"), Ok(mut st) => { let d0 = st.d; let Res { o, w, d, m, p10, p11, met } = solve(&mut st, limit, hmax);
        println!("n={n} m={} start_d={d0} residual d={d} m={m} RESULT {o:?} p10={p10} p11={p11} [{met}] witness_ok={:?} {:.2}s {}", h.len(), w.map(|x| check(&h, &x)), t0.elapsed().as_secs_f64(), stats()); } }
}
