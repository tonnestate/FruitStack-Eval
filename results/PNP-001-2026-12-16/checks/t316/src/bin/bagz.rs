// PNP-001 T306 — Z_q contraction over cycle bags and overlapping cycle-pair bags (Claude, 2026-12-05).
// bagz <graph> <Lmax> <moduli e.g. 8,9,5,7> [deg2]
// delta encoding: edge e=(u<v), d_e in {0,1}, delta_e = 2d_e-1 = c(v)-c(u) in {+-1} (mod 3). A bag's states are all
// assignments of its edges with sum_i sigma_i delta_{e_i} = 0 (mod 3) on each of its cycles (Lean T306 encode_sound).
// Pair bag (C,D) sharing >= 1 edge: joint states agreeing on shared edges == the cells of K with P = sK (incompatible
// cells absent). Valid forms: Z_q affine hull of the bag's states (in d, and with deg2 also in d_e d_f). Global Gauss
// over each Z_q (chain-ring echelon). Sound: every 3-colouring restricts to a state of every bag.
use std::collections::{BTreeSet, HashMap};
include!("../chain_inc.rs");
fn graph(name: &str) -> (usize, Vec<(usize, usize)>) {
    let mut s = BTreeSet::new(); let mut add = |a: usize, b: usize| { s.insert((a.min(b), a.max(b))); };
    let n = match name {
        "b21" => { for i in 0..7 { let (a, b, c) = (|j: usize| j % 7, |j: usize| 7 + j % 7, |j: usize| 14 + j % 7);
            for (x, y) in [(a(i), a(i + 1)), (a(i), b(i)), (a(i), b(i + 3)), (b(i), c(i)), (b(i), c(i + 1)), (c(i), c(i + 2))] { add(x, y); } } 21 }
        "grotzsch" => { for i in 0..5 { add(i, (i + 1) % 5); add(5 + i, (i + 1) % 5); add(5 + i, (i + 4) % 5); add(10, 5 + i); } 11 }
        "m2c5" => { let (n0, e0) = graph("grotzsch"); for &(x, y) in &e0 { add(x, y); add(n0 + x, y); add(n0 + y, x); } for i in 0..n0 { add(2 * n0, n0 + i); } 2 * n0 + 1 }
        "c13" => { for i in 0..13 { add(i, (i + 1) % 13); add(i, (i + 5) % 13); } 13 }
        "gp72" => { for i in 0..7 { add(i, (i + 1) % 7); add(i, 7 + i); add(7 + i, 7 + (i + 2) % 7); } 14 }
        "petersen" => { for i in 0..5 { add(i, (i + 1) % 5); add(i, 5 + i); add(5 + i, 5 + (i + 2) % 5); } 10 }
        "k4" => { for i in 0..4 { for j in i + 1..4 { add(i, j); } } 4 }
        _ => panic!("unknown graph"),
    };
    (n, s.into_iter().collect())
}
// simple cycles of length <= lmax as (edge index, sigma) lists; each cycle once (min vertex start, one direction)
fn cycles(n: usize, es: &[(usize, usize)], lmax: usize) -> Vec<Vec<(usize, i64)>> {
    let mut adj = vec![vec![]; n]; for (i, &(u, v)) in es.iter().enumerate() { adj[u].push((v, i)); adj[v].push((u, i)); }
    let mut out = BTreeSet::new();
    fn dfs(s: usize, v: usize, path: &mut Vec<usize>, adj: &[Vec<(usize, usize)>], lmax: usize, out: &mut BTreeSet<Vec<usize>>) {
        for &(w, _) in &adj[v] { if w == s && path.len() >= 3 { if path[1] < path[path.len() - 1] { out.insert(path.clone()); } }
            else if w > s && !path.contains(&w) && path.len() < lmax { path.push(w); dfs(s, w, path, adj, lmax, out); path.pop(); } }
    }
    for s in 0..n { dfs(s, s, &mut vec![s], &adj, lmax, &mut out); }
    let eid: HashMap<(usize, usize), usize> = es.iter().enumerate().map(|(i, &e)| (e, i)).collect();
    out.into_iter().map(|p| (0..p.len()).map(|i| { let (a, b) = (p[i], p[(i + 1) % p.len()]); (eid[&(a.min(b), a.max(b))], if a < b { 1 } else { -1 }) }).collect()).collect()
}
fn main() {
    let a: Vec<String> = std::env::args().collect();
    let (n, es) = graph(&a[1]); let lmax: usize = a[2].parse().unwrap(); let deg2 = a.get(4).map_or(false, |s| s == "deg2");
    let cyc = cycles(n, &es, lmax); let m = es.len();
    let mut bags: Vec<Vec<usize>> = cyc.iter().map(|c| vec![]).enumerate().map(|(i, _): (usize, Vec<usize>)| vec![i]).collect();
    let mut npairs = 0;
    for i in 0..cyc.len() { for j in i + 1..cyc.len() { if cyc[i].iter().any(|x| cyc[j].iter().any(|y| y.0 == x.0)) { bags.push(vec![i, j]); npairs += 1; } } }
    // SYM=1 (b21 only): rotation rho(v) = 7*(v/7) + (v%7+1)%7 is an automorphism of order 7. Since 7 is a unit mod 8, 9, 5,
    // the Z_q system is consistent iff it has a rho-invariant solution (average over the group). Keep one bag per orbit and
    // add invariance equations y = T y (T = induced affine action on d_e and d_e d_f, with orientation flips).
    let sym = std::env::var("SYM").is_ok(); assert!(!sym || a[1] == "b21");
    let rv = |v: usize| 7 * (v / 7) + (v % 7 + 1) % 7;
    let eidx: HashMap<(usize, usize), usize> = es.iter().enumerate().map(|(i, &e)| (e, i)).collect();
    let rho_e: Vec<(usize, bool)> = es.iter().map(|&(u, v)| { let (x, y) = (rv(u), rv(v)); (eidx[&(x.min(y), x.max(y))], x > y) }).collect(); // (image, flipped)
    let ckey = |c: &Vec<(usize, i64)>| -> Vec<usize> { let mut k: Vec<usize> = c.iter().map(|x| x.0).collect(); k.sort(); k };
    let cidx: HashMap<Vec<usize>, usize> = cyc.iter().enumerate().map(|(i, c)| (ckey(c), i)).collect();
    let rho_c: Vec<usize> = cyc.iter().map(|c| { let mut k: Vec<usize> = c.iter().map(|x| rho_e[x.0].0).collect(); k.sort(); cidx[&k] }).collect();
    let mut pidx: HashMap<(usize, usize), usize> = HashMap::new(); let mut nv = m;
    if deg2 { for bag in &bags { let edges: Vec<usize> = bag.iter().flat_map(|&c| cyc[c].iter().map(|x| x.0)).collect::<BTreeSet<_>>().into_iter().collect();
        for i in 0..edges.len() { for j in i + 1..edges.len() { pidx.entry((edges[i], edges[j])).or_insert_with(|| { nv += 1; nv - 1 }); } } } }
    let allbags = bags.clone();
    if sym { bags.retain(|b| { let mut cur = b.clone(); let mut best = b.clone();
        for _ in 0..6 { cur = cur.iter().map(|&c| rho_c[c]).collect(); cur.sort(); if cur < best { best = cur.clone(); } } best == *b }); }
    // variables: d_e (0..m), then products d_e d_f (e<f) created on demand
    let mut allforms: Vec<(Vec<usize>, Vec<i64>)> = vec![]; // (var ids, coefficients incl. rhs last) sparse per bag
    let qs: Vec<i64> = a[3].split(',').map(|t| t.parse().unwrap()).collect();
    let mut bstates = 0usize;
    let mut perq: Vec<Vec<(Vec<usize>, Vec<i64>)>> = vec![vec![]; qs.len()];
    let mut bagof: Vec<Vec<usize>> = vec![vec![]; qs.len()];
    for (bi, bag) in bags.iter().enumerate() {
        let edges: Vec<usize> = bag.iter().flat_map(|&c| cyc[c].iter().map(|x| x.0)).collect::<BTreeSet<_>>().into_iter().collect();
        let pos: HashMap<usize, usize> = edges.iter().enumerate().map(|(i, &e)| (e, i)).collect();
        let k = edges.len(); let mut states = vec![];
        for mask in 0u64..(1 << k) { if bag.iter().all(|&c| cyc[c].iter().map(|&(e, s)| s * (2 * ((mask >> pos[&e]) & 1) as i64 - 1)).sum::<i64>().rem_euclid(3) == 0) { states.push(mask); } }
        bstates += states.len();
        let mut vars: Vec<usize> = edges.clone();
        if deg2 { for i in 0..k { for j in i + 1..k { let key = (edges[i], edges[j]); let id = *pidx.entry(key).or_insert_with(|| { nv += 1; nv - 1 }); vars.push(id); } } }
        let rows: Vec<Vec<i64>> = states.iter().map(|&s| { let bit = |i: usize| ((s >> i) & 1) as i64; let mut r: Vec<i64> = (0..k).map(bit).collect();
            if deg2 { for i in 0..k { for j in i + 1..k { r.push(bit(i) * bit(j)); } } } r.push(-1); r }).collect();
        for (qi, &q) in qs.iter().enumerate() { let p = (2..=q).find(|d| q % d == 0).unwrap();
            for f in kernel_chain(&rows, vars.len() + 1, Ch { p, q }) { perq[qi].push((vars.clone(), f)); bagof[qi].push(bi); } }
    }
    let _ = &mut allforms;
    println!("{} Lmax={lmax}{}: cycles={} pair bags={npairs} bag states={bstates} vars={nv}", a[1], if deg2 { " deg2" } else { "" }, cyc.len());
    for (qi, &q) in qs.iter().enumerate() { let p = (2..=q).find(|d| q % d == 0).unwrap(); let c = Ch { p, q };
        let mut b = ChainBasis { c, n: nv, rows: Default::default(), nf: 0 };
        if sym { // ensure all product vars exist was guaranteed? missing products are simply unconstrained; only use existing ones
            let pv = |e: usize, f: usize| pidx.get(&(e.min(f), e.max(f))).copied();
            for e in 0..m { let (ge, fl) = rho_e[e]; let mut g = vec![0i64; nv + 1]; // T y_e - y_e = 0 ; T y_e = fl ? 1 - y_ge : y_ge
                if fl { g[ge] = q - 1; g[nv] = q - 1; } else { g[ge] = 1; } g[e] = (g[e] + q - 1) % q; assert!(b.insert(g).is_none()); }
            for (&(e, f), &v) in pidx.iter() { let (ge, fe) = rho_e[e]; let (gf, ff) = rho_e[f]; let Some(w) = pv(ge, gf) else { continue };
                let mut g = vec![0i64; nv + 1]; let mut add = |i: usize, x: i64| { g[i] = (g[i] + x).rem_euclid(q); };
                // T(y_e y_f) = (fe?1-y_ge:y_ge)(ff?1-y_gf:y_gf) expanded; constant goes to column nv with sign convention form·(y,-1)
                match (fe, ff) { (false, false) => add(w, 1), (true, false) => { add(gf, 1); add(w, -1) }, (false, true) => { add(ge, 1); add(w, -1) },
                    (true, true) => { add(nv, -1); add(ge, -1); add(gf, -1); add(w, 1) } }
                add(v, -1); assert!(b.insert(g).is_none()); }
            println!("  Z_{q}: invariance rank {}", b.rows.len()); }
        for (vars, f) in &perq[qi] { let mut g = vec![0i64; nv + 1]; for (i, &v) in vars.iter().enumerate() { g[v] = f[i]; } g[nv] = f[vars.len()];
            if let Some((t, lam)) = b.insert(g) { println!("  REFUTED over Z_{q}: 0 ≡ {t} (order {}), forms used {} of {}", q / c.pw(c.val(t)), lam.len(), perq[qi].len());
                if let Ok(path) = std::env::var("CERT") { use std::io::Write; let mut o = std::fs::File::create(&path).unwrap();
                    let inv: HashMap<usize, (usize, usize)> = pidx.iter().map(|(&k, &v)| (v, k)).collect();
                    let ename = |e: usize| format!("{}-{}", es[e].0, es[e].1);
                    writeln!(o, "graph {} q {q} t {t}", a[1]).unwrap();
                    let mut ks: Vec<u32> = lam.keys().copied().collect(); ks.sort();
                    for k in ks { let (vars, f) = &perq[qi][k as usize];
                        let cyc_s: Vec<String> = bags[bagof[qi][k as usize]].iter().map(|&ci| cyc[ci].iter().map(|&(e, _)| ename(e)).collect::<Vec<_>>().join(",")).collect();
                        let terms: Vec<String> = vars.iter().zip(f).filter(|(_, &x)| x != 0).map(|(&v, &x)| if v < m { format!("{x}*{}", ename(v)) } else { let (e1, e2) = inv[&v]; format!("{x}*{}^{}", ename(e1), ename(e2)) }).collect();
                        writeln!(o, "F {} | {} | {} | {}", lam[&k], f[vars.len()], terms.join(" "), cyc_s.join(" ; ")).unwrap(); } }
                return; } }
        println!("  Z_{q}: consistent, rank {} of {} forms", b.rows.len(), perq[qi].len());
        // WIT=<path>: explicit solution y (all lifted vars) + per-bag Z_q-affine combination of bag states equal to y|bag,
        // for EVERY bag (not only orbit representatives). Checked independently by bagwit.rs.
        if let Ok(path) = std::env::var("WIT") { use std::io::Write;
            let y = b.solve().expect("back substitution failed (basis not Howell-closed)");
            for (vars, f) in &perq[qi] { let s: i64 = vars.iter().zip(f).map(|(&v, &x)| x * y[v]).sum::<i64>() - f[vars.len()]; assert_eq!(s.rem_euclid(q), 0, "y violates a form"); }
            let mut o = std::io::BufWriter::new(std::fs::File::create(format!("{path}.q{q}")).unwrap());
            let ename = |e: usize| format!("{}-{}", es[e].0, es[e].1);
            writeln!(o, "graph {} Lmax {lmax} q {q} deg2 {deg2}", a[1]).unwrap();
            for e in 0..m { writeln!(o, "Y {} {}", ename(e), y[e]).unwrap(); }
            for (&(e, f), &v) in pidx.iter() { writeln!(o, "Y {}^{} {}", ename(e), ename(f), y[v]).unwrap(); }
            for bag in &allbags {
                let edges: Vec<usize> = bag.iter().flat_map(|&c| cyc[c].iter().map(|x| x.0)).collect::<BTreeSet<_>>().into_iter().collect();
                let pos: HashMap<usize, usize> = edges.iter().enumerate().map(|(i, &e)| (e, i)).collect(); let k = edges.len();
                let states: Vec<u64> = (0u64..(1 << k)).filter(|&mask| bag.iter().all(|&c| cyc[c].iter().map(|&(e, s)| s * (2 * ((mask >> pos[&e]) & 1) as i64 - 1)).sum::<i64>().rem_euclid(3) == 0)).collect();
                // equations over mu (one column per state): coordinates d_e, d_e d_f (deg2), and sum mu = 1
                let ns = states.len(); let mut sb = ChainBasis { c, n: ns, rows: Default::default(), nf: 0 };
                let bit = |s: u64, i: usize| ((s >> i) & 1) as i64;
                for i in 0..k { let mut g: Vec<i64> = states.iter().map(|&s| bit(s, i)).collect(); g.push(y[edges[i]]); assert!(sb.insert(g).is_none(), "bag hull misses y"); }
                if deg2 { for i in 0..k { for j in i + 1..k { let mut g: Vec<i64> = states.iter().map(|&s| bit(s, i) * bit(s, j)).collect(); g.push(y[pidx[&(edges[i], edges[j])]]); assert!(sb.insert(g).is_none(), "bag hull misses y"); } } }
                let mut g = vec![1i64; ns]; g.push(1); assert!(sb.insert(g).is_none());
                let mu = sb.solve().expect("mu back substitution failed");
                let cs: Vec<String> = bag.iter().map(|&ci| cyc[ci].iter().map(|&(e, _)| ename(e)).collect::<Vec<_>>().join(",")).collect();
                let terms: Vec<String> = states.iter().zip(&mu).filter(|(_, &x)| x != 0).map(|(&s, &x)| { let ones: Vec<String> = (0..k).filter(|&i| bit(s, i) == 1).map(|i| ename(edges[i])).collect(); format!("{x}:{}", ones.join("+")) }).collect();
                writeln!(o, "B {} | {}", cs.join(" ; "), terms.join(" ")).unwrap(); }
            println!("  Z_{q}: witness written to {path}.q{q} ({} bags)", allbags.len()); }
    }
}
