// PNP-001 T363 §12 — explicit OR-trees: generator, BLIND decomposition recognition, bottom-up decision with
// certificate / SAT reconstruction (Claude, 2026-12-05).
//
//   ortree gen <bal|cat> <depth> <N> <seed> <mask U/S per leaf, e.g. UUSU>   > inst.csp
//   ortree perm <inst.csp> <seed>          > permuted.csp   (blind-recognition control)
//   ortree solve <inst.csp> <cert-out>      -> prints SAT / UNSAT / UNKNOWN; writes assignment or certificate
//
// CSP text format:  "d s0 s1 ...": domain sizes;  "c k v1..vk : t1 | t2 | ...": constraint with allowed tuples.
// Semantics (Lichter–Pago intractable OR, W = A, nested): node at depth δ gives every variable below it the wildcard
// value p+δ; a leaf relation allows its genuine Z_p Tseitin tuples and EVERY tuple containing some wildcard;
// for u in X, w in Y of a node at depth δ the binary S constraint forbids exactly (p_u+δ, p_w+δ).
//
// solve uses NO generator metadata: S-edges = binary constraints missing exactly one pair; leaves = blocks of
// variables joined by non-S constraints or by a missing S-edge; splits are found from u's forbidden labels and
// validated on all crossing pairs.  Leaf oracle: Z_p-affine detection + Gaussian elimination (complete for affine
// leaves); non-affine leaf -> UNKNOWN.  SAT(t) = SAT(X) ∨ SAT(Y) (three-valued); each leaf evaluated once.
use std::collections::HashMap;
use std::io::Write;

struct Csp { dom: Vec<usize>, cons: Vec<(Vec<usize>, Vec<Vec<usize>>)> }
fn parse(s: &str) -> Csp {
    let mut dom = vec![]; let mut cons = vec![];
    for l in s.lines() { let l = l.trim(); if l.starts_with("d ") { dom = l[2..].split_whitespace().map(|x| x.parse().unwrap()).collect(); }
        else if l.starts_with("c ") { let (h, t) = l[2..].split_once(':').unwrap(); let hv: Vec<usize> = h.split_whitespace().map(|x| x.parse().unwrap()).collect();
            let sc = hv[1..].to_vec(); let tu = t.split('|').map(|x| x.split_whitespace().map(|y| y.parse().unwrap()).collect()).collect(); cons.push((sc, tu)); } }
    Csp { dom, cons }
}

// ---------------- generator ----------------
fn regular3(n: usize, seed: u64) -> Vec<(usize, usize)> {
    let mut st = seed.wrapping_mul(0x9E3779B97F4A7C15) | 1; let mut rnd = |k: usize| { st ^= st << 13; st ^= st >> 7; st ^= st << 17; (st as usize) % k };
    loop { let mut pts: Vec<usize> = (0..3 * n).map(|i| i / 3).collect();
        for i in (1..pts.len()).rev() { let j = rnd(i + 1); pts.swap(i, j); }
        let es: Vec<(usize, usize)> = pts.chunks(2).map(|c| (c[0].min(c[1]), c[0].max(c[1]))).collect();
        let mut s = es.clone(); s.sort(); s.dedup();
        if s.len() == es.len() && es.iter().all(|e| e.0 != e.1) { return es; } }
}
enum Tr { Leaf, Node(Box<Tr>, Box<Tr>) }
fn shape(kind: &str, d: usize) -> Tr { if d == 0 { return Tr::Leaf; }
    match kind { "bal" => Tr::Node(Box::new(shape(kind, d - 1)), Box::new(shape(kind, d - 1))), _ => Tr::Node(Box::new(shape(kind, d - 1)), Box::new(Tr::Leaf)) } }
fn gen(tr: &Tr, depth: usize, n: usize, seed: u64, mask: &[u8], li: &mut usize, dom: &mut Vec<usize>, cons: &mut Vec<(Vec<usize>, Vec<Vec<usize>>)>) -> Vec<usize> {
    match tr {
        Tr::Leaf => { let i = *li; *li += 1; let p = if i % 2 == 0 { 2 } else { 3 }; let ch = if mask.get(i) == Some(&b'S') { 0 } else { 1 };
            let es = regular3(n, seed + 1000 * i as u64); let base = dom.len(); let ds = p + depth;
            for _ in 0..es.len() { dom.push(ds); }
            for u in 0..n { let inc: Vec<(usize, i64)> = es.iter().enumerate().filter(|(_, e)| e.0 == u || e.1 == u).map(|(k, e)| (k, if e.0 == u { 1 } else { -1 })).collect();
                let c = if u == 0 { ch } else { 0 }; let mut tu = vec![];
                for a in 0..ds * ds * ds { let t = [a % ds, a / ds % ds, a / (ds * ds)];
                    let gen = t.iter().all(|&x| x < p) && (0..3).map(|k| inc[k].1 * t[k] as i64).sum::<i64>().rem_euclid(p as i64) == c;
                    if gen || t.iter().any(|&x| x >= p) { tu.push(t.to_vec()); } }
                cons.push((inc.iter().map(|x| base + x.0).collect(), tu)); }
            (base..base + es.len()).collect() }
        Tr::Node(x, y) => { let vx = gen(x, depth + 1, n, seed, mask, li, dom, cons); let vy = gen(y, depth + 1, n, seed, mask, li, dom, cons);
            for &u in &vx { for &w in &vy { let (cu, cw) = (gp(u) + depth, gp(w) + depth); let mut tu = vec![];
                for a in 0..dom[u] { for b in 0..dom[w] { if !(a == cu && b == cw) { tu.push(vec![a, b]); } } } cons.push((vec![u, w], tu)); } }
            vx.into_iter().chain(vy).collect() }
    }
}
// wildcard value of the ancestor at depth δ: domain = p + D (D = leaf depth) and values p..p+D-1 are the wildcards of depths 0..D-1
fn gp(v: usize) -> usize { GP.with(|g| g.borrow()[v]) } // genuine p of variable v; wildcard of the ancestor at depth δ = p + δ
thread_local! { static GP: std::cell::RefCell<Vec<usize>> = std::cell::RefCell::new(vec![]); }

// ---------------- Z_p affine leaf oracle ----------------
fn inv(a: i64, p: i64) -> i64 { (1..p).find(|&x| (a * x).rem_euclid(p) == 1).unwrap() }
// affine hull test: returns Some(equations a·x = b valid on all tuples, each exactly spanning the hull) if tuples form an affine subspace
fn affine_eqs(tu: &[Vec<usize>], k: usize, p: i64) -> Option<Vec<(Vec<i64>, i64)>> {
    if tu.is_empty() { return Some(vec![(vec![0; k], 1)]); }
    let t0: Vec<i64> = tu[0].iter().map(|&x| x as i64).collect();
    // row-reduce differences to get direction basis
    let mut basis: Vec<Vec<i64>> = vec![];
    for t in tu { let mut d: Vec<i64> = (0..k).map(|i| (t[i] as i64 - t0[i]).rem_euclid(p)).collect();
        for b in &basis { let piv = b.iter().position(|&x| x != 0).unwrap(); if d[piv] != 0 { let f = d[piv]; for i in 0..k { d[i] = (d[i] - f * b[i]).rem_euclid(p); } } }
        if let Some(piv) = d.iter().position(|&x| x != 0) { let iv = inv(d[piv], p); for x in d.iter_mut() { *x = (*x * iv).rem_euclid(p); }
            for b in basis.iter_mut() { if b[piv] != 0 { let f = b[piv]; for i in 0..k { b[i] = (b[i] - f * d[i]).rem_euclid(p); } } } basis.push(d); } }
    let r = basis.len(); if (p as usize).pow(r as u32) != tu.len() { return None; }
    // annihilator: solve a·b = 0 for all basis b  (nullspace of basis matrix)
    let pivs: Vec<usize> = basis.iter().map(|b| b.iter().position(|&x| x != 0).unwrap()).collect();
    let mut eqs = vec![];
    for f in (0..k).filter(|i| !pivs.contains(i)) { let mut a = vec![0i64; k]; a[f] = 1;
        for (b, &pc) in basis.iter().zip(&pivs) { a[pc] = (-b[f]).rem_euclid(p); }
        let rhs = (0..k).map(|i| a[i] * t0[i]).sum::<i64>().rem_euclid(p); eqs.push((a, rhs)); }
    // verify on all tuples (closure check)
    for t in tu { for (a, b) in &eqs { if (0..k).map(|i| a[i] * t[i] as i64).sum::<i64>().rem_euclid(p) != *b { return None; } } }
    Some(eqs)
}
enum Res { Sat(HashMap<usize, usize>), Unsat(Vec<String>), Unknown(String) }
// leaf: vars, genuine domains (value sets); constraints inside
fn leaf_oracle(csp: &Csp, vars: &[usize], gen: &HashMap<usize, Vec<usize>>) -> Res {
    let p = gen[&vars[0]].len();
    if !(2..=97).contains(&p) || (2..p).any(|d| p % d == 0) { return Res::Unknown(format!("genuine domain size {p} not prime")); }
    for v in vars { if gen[v] != (0..p).collect::<Vec<_>>() { return Res::Unknown("genuine domain not 0..p-1".into()); } }
    let pi = p as i64; let idx: HashMap<usize, usize> = vars.iter().enumerate().map(|(i, &v)| (v, i)).collect(); let n = vars.len();
    // rows: (coeffs over leaf vars, rhs, provenance (constraint id, local eq), combination vector)
    let mut rows: Vec<(Vec<i64>, i64, String)> = vec![];
    for (ci, (sc, tu)) in csp.cons.iter().enumerate() { if !sc.iter().all(|v| idx.contains_key(v)) { continue; }
        let gt: Vec<Vec<usize>> = tu.iter().filter(|t| t.iter().zip(sc).all(|(x, v)| gen[v].contains(x))).cloned().collect();
        let Some(eqs) = affine_eqs(&gt, sc.len(), pi) else { return Res::Unknown(format!("constraint {ci} not Z_{p}-affine")) };
        for (a, b) in eqs { let mut g = vec![0i64; n]; for (j, v) in sc.iter().enumerate() { g[idx[v]] = (g[idx[v]] + a[j]).rem_euclid(pi); }
            rows.push((g, b, format!("{ci}:{}:{b}", a.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(",")))); } }
    // Gaussian elimination with combination tracking
    let m = rows.len(); let mut comb: Vec<Vec<i64>> = (0..m).map(|i| { let mut c = vec![0i64; m]; c[i] = 1; c }).collect();
    let mut a: Vec<Vec<i64>> = rows.iter().map(|r| { let mut x = r.0.clone(); x.push(r.1); x }).collect();
    let mut piv_of = vec![usize::MAX; n]; let mut r = 0;
    for col in 0..n { let Some(pr) = (r..m).find(|&i| a[i][col] != 0) else { continue };
        a.swap(r, pr); comb.swap(r, pr); let iv = inv(a[r][col], pi);
        for x in a[r].iter_mut() { *x = (*x * iv).rem_euclid(pi); } for x in comb[r].iter_mut() { *x = (*x * iv).rem_euclid(pi); }
        for i in 0..m { if i != r && a[i][col] != 0 { let f = a[i][col]; let (ar, cr) = (a[r].clone(), comb[r].clone());
            for j in 0..=n { a[i][j] = (a[i][j] - f * ar[j]).rem_euclid(pi); } for j in 0..m { comb[i][j] = (comb[i][j] - f * cr[j]).rem_euclid(pi); } } }
        piv_of[col] = r; r += 1; }
    if let Some(i) = (r..m).find(|&i| a[i][n] != 0) {
        let mut cert = vec![format!("p {p}")];
        for (j, &l) in comb[i].iter().enumerate() { if l != 0 { cert.push(format!("e {l} {}", rows[j].2)); } }
        return Res::Unsat(cert); }
    let mut sol = HashMap::new(); for (c, &v) in vars.iter().enumerate() { sol.insert(v, if piv_of[c] == usize::MAX { 0 } else { a[piv_of[c]][n] as usize }); }
    // free vars set to 0: recompute pivot values accordingly (free=0 => pivot = rhs) — already the case in RREF
    Res::Sat(sol)
}

// ---------------- blind recognition + bottom-up ----------------
enum Rt { Leaf(Vec<usize>), Node(Vec<usize>, Vec<usize>, HashMap<usize, usize>, HashMap<usize, usize>, Box<Rt>, Box<Rt>) }
fn recognise(vars: Vec<usize>, blocks: &[Vec<usize>], bof: &HashMap<usize, usize>, s: &HashMap<(usize, usize), (usize, usize)>) -> Result<Rt, String> {
    let mut bl: Vec<usize> = vars.iter().map(|v| bof[v]).collect(); bl.sort(); bl.dedup();
    if bl.len() == 1 { return Ok(Rt::Leaf(vars)); }
    let u = blocks[bl[0]][0];
    let mut groups: HashMap<usize, Vec<usize>> = HashMap::new();
    for &b in &bl[1..] { let w = blocks[b][0]; let Some(&(cu, _)) = s.get(&(u, w)) else { return Err(format!("no S-edge {u}-{w}")) }; groups.entry(cu).or_default().push(b); }
    let mut cands: Vec<(usize, Vec<usize>)> = groups.into_iter().collect(); cands.sort();
    for (_, yb) in cands {
        let yv: Vec<usize> = yb.iter().flat_map(|&b| blocks[b].clone()).collect(); let xv: Vec<usize> = vars.iter().copied().filter(|v| !yv.contains(v)).collect();
        let (mut cx, mut cy): (HashMap<usize, usize>, HashMap<usize, usize>) = (HashMap::new(), HashMap::new()); let mut ok = true;
        'outer: for &a in &xv { for &b in &yv { match s.get(&(a, b)) { Some(&(ca, cb)) => {
            if *cx.entry(a).or_insert(ca) != ca || *cy.entry(b).or_insert(cb) != cb { ok = false; break 'outer; } } None => { ok = false; break 'outer; } } } }
        if ok { let tx = recognise(xv.clone(), blocks, bof, s)?; let ty = recognise(yv.clone(), blocks, bof, s)?;
            return Ok(Rt::Node(xv, yv, cx, cy, Box::new(tx), Box::new(ty))); } }
    Err("no valid split".into())
}
struct Stats { leaves: usize, oracle_calls: usize }
fn decide(csp: &Csp, t: &Rt, excl: &HashMap<usize, Vec<usize>>, out: &mut Vec<String>, st: &mut Stats) -> Res {
    match t {
        Rt::Leaf(vars) => { st.leaves += 1; st.oracle_calls += 1;
            let gen: HashMap<usize, Vec<usize>> = vars.iter().map(|&v| (v, (0..csp.dom[v]).filter(|x| !excl.get(&v).map_or(false, |e| e.contains(x))).collect())).collect();
            let r = leaf_oracle(csp, vars, &gen);
            if let Res::Unsat(c) = &r { out.push(format!("L {}", vars.iter().map(|v| v.to_string()).collect::<Vec<_>>().join(" "))); out.extend(c.iter().cloned()); out.push("end".into()); }
            r }
        Rt::Node(xv, yv, cx, cy, tx, ty) => {
            out.push(format!("N {} ; {}", xv.iter().map(|v| format!("{v}:{}", cx[v])).collect::<Vec<_>>().join(" "), yv.iter().map(|v| format!("{v}:{}", cy[v])).collect::<Vec<_>>().join(" ")));
            let mut ex = excl.clone(); for (v, c) in cx.iter().chain(cy.iter()) { ex.entry(*v).or_default().push(*c); }
            let rx = decide(csp, tx, &ex, out, st);
            if let Res::Sat(mut a) = rx { for (&w, &c) in cy { a.insert(w, c); } out.clear(); return Res::Sat(a); }  // X genuine SAT, Y all wildcard
            let ry = decide(csp, ty, &ex, out, st);
            match (rx, ry) {
                (_, Res::Sat(mut a)) => { for (&u, &c) in cx { a.insert(u, c); } out.clear(); Res::Sat(a) }
                (Res::Unsat(_), Res::Unsat(_)) => Res::Unsat(vec![]),
                (Res::Unknown(e), _) | (_, Res::Unknown(e)) => Res::Unknown(e),
                _ => unreachable!() } }
    }
}

fn main() {
    let a: Vec<String> = std::env::args().collect();
    if a[1] == "gen" { let (kind, d, n, seed) = (a[2].as_str(), a[3].parse().unwrap(), a[4].parse().unwrap(), a[5].parse().unwrap()); let mask = a[6].as_bytes();
        // precompute genuine p per variable lazily: generate twice (first pass records p)
        let tr = shape(kind, d); let (mut dom, mut cons) = (vec![], vec![]);
        // genuine p is needed inside S-construction: record via a pre-pass on leaves
        fn plist(t: &Tr, depth: usize, n: usize, li: &mut usize, out: &mut Vec<usize>) { match t { Tr::Leaf => { let p = if *li % 2 == 0 { 2 } else { 3 }; *li += 1; for _ in 0..3 * n / 2 { out.push(p); } let _ = depth; } Tr::Node(x, y) => { plist(x, depth + 1, n, li, out); plist(y, depth + 1, n, li, out); } } }
        let mut gp = vec![]; plist(&tr, 0, n, &mut 0, &mut gp); GP.with(|g| *g.borrow_mut() = gp);
        gen(&tr, 0, n, seed, mask, &mut 0, &mut dom, &mut cons);
        let o = std::io::stdout(); let mut o = std::io::BufWriter::new(o.lock());
        writeln!(o, "d {}", dom.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" ")).unwrap();
        for (sc, tu) in &cons { writeln!(o, "c {} {} : {}", sc.len(), sc.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" "),
            tu.iter().map(|t| t.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" ")).collect::<Vec<_>>().join(" | ")).unwrap(); }
        eprintln!("vars={} constraints={}", dom.len(), cons.len()); return; }
    if a[1] == "perm" { // relabel variables and shuffle constraint + scope order (blind-recognition control)
        let csp = parse(&std::fs::read_to_string(&a[2]).unwrap()); let seed: u64 = a[3].parse().unwrap(); let nv = csp.dom.len();
        let mut st = seed.wrapping_mul(0x9E3779B97F4A7C15) | 1; let mut rnd = |k: usize| { st ^= st << 13; st ^= st >> 7; st ^= st << 17; (st as usize) % k };
        let mut pi: Vec<usize> = (0..nv).collect(); for i in (1..nv).rev() { let j = rnd(i + 1); pi.swap(i, j); }
        let mut dom = vec![0; nv]; for v in 0..nv { dom[pi[v]] = csp.dom[v]; }
        let mut cons: Vec<(Vec<usize>, Vec<Vec<usize>>)> = csp.cons.iter().map(|(sc, tu)| { let k = sc.len(); let mut ord: Vec<usize> = (0..k).collect();
            for i in (1..k).rev() { let j = rnd(i + 1); ord.swap(i, j); }
            (ord.iter().map(|&i| pi[sc[i]]).collect(), tu.iter().map(|t| ord.iter().map(|&i| t[i]).collect()).collect()) }).collect();
        for i in (1..cons.len()).rev() { let j = rnd(i + 1); cons.swap(i, j); }
        let o = std::io::stdout(); let mut o = std::io::BufWriter::new(o.lock());
        writeln!(o, "d {}", dom.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" ")).unwrap();
        for (sc, tu) in &cons { writeln!(o, "c {} {} : {}", sc.len(), sc.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" "),
            tu.iter().map(|t| t.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" ")).collect::<Vec<_>>().join(" | ")).unwrap(); }
        return; }
    if a[1] == "solve" { let t0 = std::time::Instant::now(); let csp = parse(&std::fs::read_to_string(&a[2]).unwrap()); let nv = csp.dom.len(); let tp = t0.elapsed();
        // S-edges: binary constraints missing exactly one pair
        let mut s: HashMap<(usize, usize), (usize, usize)> = HashMap::new(); let mut uf: Vec<usize> = (0..nv).collect();
        fn f(uf: &mut Vec<usize>, x: usize) -> usize { let mut r = x; while uf[r] != r { r = uf[r]; } let mut y = x; while uf[y] != r { let nx = uf[y]; uf[y] = r; y = nx; } r }
        for (sc, tu) in &csp.cons {
            if sc.len() == 2 && tu.len() + 1 == csp.dom[sc[0]] * csp.dom[sc[1]] { let mut seen = vec![false; csp.dom[sc[0]] * csp.dom[sc[1]]];
                for t in tu { seen[t[0] * csp.dom[sc[1]] + t[1]] = true; } let miss = seen.iter().position(|&x| !x).unwrap();
                let (x, y) = (miss / csp.dom[sc[1]], miss % csp.dom[sc[1]]); s.insert((sc[0], sc[1]), (x, y)); s.insert((sc[1], sc[0]), (y, x)); }
            else { for w in sc.windows(2) { let (r1, r2) = (f(&mut uf, w[0]), f(&mut uf, w[1])); uf[r1] = r2; } } }
        // merge blocks lacking a crossing S-edge
        loop { let mut changed = false; let mut reps: Vec<usize> = (0..nv).map(|v| f(&mut uf, v)).collect(); reps.sort(); reps.dedup();
            let mem: HashMap<usize, Vec<usize>> = (0..nv).fold(HashMap::new(), |mut m, v| { m.entry(f(&mut uf, v)).or_insert_with(Vec::new).push(v); m });
            'm: for i in 0..reps.len() { for j in i + 1..reps.len() { for &u in &mem[&reps[i]] { for &w in &mem[&reps[j]] { if !s.contains_key(&(u, w)) { uf[reps[i]] = reps[j]; changed = true; break 'm; } } } } }
            if !changed { break; } }
        let mut bmap: HashMap<usize, usize> = HashMap::new(); let mut blocks: Vec<Vec<usize>> = vec![]; let mut bof = HashMap::new();
        for v in 0..nv { let r = f(&mut uf, v); let b = *bmap.entry(r).or_insert_with(|| { blocks.push(vec![]); blocks.len() - 1 }); blocks[b].push(v); bof.insert(v, b); }
        let trec = t0.elapsed();
        let rt = match recognise((0..nv).collect(), &blocks, &bof, &s) { Ok(t) => t, Err(e) => { println!("UNKNOWN (recognition failed: {e})"); return; } };
        let trec2 = t0.elapsed();
        let mut out = vec![]; let mut st = Stats { leaves: 0, oracle_calls: 0 };
        let r = decide(&csp, &rt, &HashMap::new(), &mut out, &mut st);
        let tdec = t0.elapsed();
        let mut o = std::fs::File::create(&a[3]).unwrap();
        match r { Res::Sat(asg) => { let mut v: Vec<_> = asg.into_iter().collect(); v.sort(); writeln!(o, "SAT").unwrap(); for (x, y) in v { writeln!(o, "a {x} {y}").unwrap(); } print!("SAT"); }
                  Res::Unsat(_) => { writeln!(o, "UNSAT").unwrap(); for l in &out { writeln!(o, "{l}").unwrap(); } print!("UNSAT"); }
                  Res::Unknown(e) => { println!("UNKNOWN ({e})"); return; } }
        println!("  vars={nv} blocks={} leaves_evaluated={} oracle_calls={} | parse {:.2}s blocks {:.2}s recognise {:.2}s decide {:.2}s",
            blocks.len(), st.leaves, st.oracle_calls, tp.as_secs_f64(), (trec - tp).as_secs_f64(), (trec2 - trec).as_secs_f64(), (tdec - trec2).as_secs_f64()); }
}
