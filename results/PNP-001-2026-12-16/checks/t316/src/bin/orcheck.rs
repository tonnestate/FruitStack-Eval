// Independent checker for `ortree solve` outputs (shares no code with ortree.rs). Claude, 2026-12-05.
//   orcheck <inst.csp> <result>
// SAT: every constraint's tuple under the assignment is allowed.
// UNSAT: preorder tree of "N u:c ... ; w:c ..." / "L vars" "p P" "e λ ci:a1,..,ak:b" ... "end".
//   (1) node splits its variable set into disjoint X, Y; root set = all variables;
//   (2) for every u∈X, w∈Y some binary constraint on {u,w} forbids (c_u, c_w);
//   (3) leaf: genuine domain of v = {0..dom_v-1} minus the labels of its ancestors must be {0..P-1}, P prime;
//       every equation holds mod P on every allowed tuple of its constraint whose values are all genuine;
//       Σ λ·equation = (0,…,0 | r) with r ≠ 0 mod P.
// Soundness of (1)–(3) => UNSAT: induction over the tree with Lean T363.or_unsat / y_step.
use std::collections::{HashMap, HashSet};
fn main() {
    let a: Vec<String> = std::env::args().collect();
    let inst = std::fs::read_to_string(&a[1]).unwrap();
    let mut dom: Vec<usize> = vec![]; let mut cons: Vec<(Vec<usize>, HashSet<Vec<usize>>)> = vec![];
    for l in inst.lines() { if let Some(r) = l.strip_prefix("d ") { dom = r.split_whitespace().map(|x| x.parse().unwrap()).collect(); }
        if let Some(r) = l.strip_prefix("c ") { let (h, t) = r.split_once(':').unwrap(); let hv: Vec<usize> = h.split_whitespace().map(|x| x.parse().unwrap()).collect();
            cons.push((hv[1..].to_vec(), t.split('|').map(|x| x.split_whitespace().map(|y| y.parse().unwrap()).collect()).collect())); } }
    let res = std::fs::read_to_string(&a[2]).unwrap(); let lines: Vec<&str> = res.lines().collect();
    if lines[0] == "SAT" {
        let mut asg = HashMap::new(); for l in &lines[1..] { let v: Vec<usize> = l[2..].split_whitespace().map(|x| x.parse().unwrap()).collect(); asg.insert(v[0], v[1]); }
        assert_eq!(asg.len(), dom.len(), "assignment incomplete");
        for (v, &x) in &asg { assert!(x < dom[*v], "value outside domain"); }
        for (i, (sc, tu)) in cons.iter().enumerate() { let t: Vec<usize> = sc.iter().map(|v| asg[v]).collect(); assert!(tu.contains(&t), "constraint {i} violated"); }
        println!("SAT VERIFIED: {} constraints satisfied", cons.len()); return; }
    assert_eq!(lines[0], "UNSAT");
    let mut bin: HashMap<(usize, usize), Vec<usize>> = HashMap::new();
    for (i, (sc, _)) in cons.iter().enumerate() { if sc.len() == 2 { bin.entry((sc[0], sc[1])).or_default().push(i); } }
    let forbids = |u: usize, cu: usize, w: usize, cw: usize| -> bool {
        bin.get(&(u, w)).map_or(false, |cs| cs.iter().any(|&i| !cons[i].1.contains(&vec![cu, cw]))) ||
        bin.get(&(w, u)).map_or(false, |cs| cs.iter().any(|&i| !cons[i].1.contains(&vec![cw, cu]))) };
    let mut pos = 1usize;
    fn rec(set: Vec<usize>, anc: &HashMap<usize, Vec<usize>>, lines: &[&str], pos: &mut usize, dom: &[usize], cons: &[(Vec<usize>, HashSet<Vec<usize>>)],
           forbids: &dyn Fn(usize, usize, usize, usize) -> bool, cnt: &mut (usize, usize, usize)) {
        let l = lines[*pos]; *pos += 1;
        if let Some(r) = l.strip_prefix("N ") { cnt.0 += 1;
            let (xs, ys) = r.split_once(" ; ").unwrap();
            let pr = |s: &str| -> Vec<(usize, usize)> { s.split_whitespace().map(|x| { let (v, c) = x.split_once(':').unwrap(); (v.parse().unwrap(), c.parse().unwrap()) }).collect() };
            let (x, y) = (pr(xs), pr(ys));
            let mut all: Vec<usize> = x.iter().chain(y.iter()).map(|p| p.0).collect(); all.sort(); let mut s2 = set.clone(); s2.sort();
            assert_eq!(all, s2, "node does not partition its variable set"); assert!(!x.is_empty() && !y.is_empty());
            for &(u, cu) in &x { for &(w, cw) in &y { assert!(forbids(u, cu, w, cw), "no constraint forbids ({u}:{cu}, {w}:{cw})"); } }
            let mut an = anc.clone(); for &(v, c) in x.iter().chain(y.iter()) { an.entry(v).or_default().push(c); }
            rec(x.iter().map(|p| p.0).collect(), &an, lines, pos, dom, cons, forbids, cnt);
            rec(y.iter().map(|p| p.0).collect(), &an, lines, pos, dom, cons, forbids, cnt);
            return; }
        let r = l.strip_prefix("L ").expect("expected N or L"); cnt.1 += 1;
        let mut vs: Vec<usize> = r.split_whitespace().map(|x| x.parse().unwrap()).collect(); vs.sort(); let mut s2 = set.clone(); s2.sort(); assert_eq!(vs, s2, "leaf set mismatch");
        let p: i64 = lines[*pos].strip_prefix("p ").unwrap().parse().unwrap(); *pos += 1;
        assert!(p >= 2 && (2..p).all(|d| p % d != 0), "P not prime");
        let genv = |v: usize| -> Vec<usize> { (0..dom[v]).filter(|x| !anc.get(&v).map_or(false, |e| e.contains(x))).collect() };
        for &v in &vs { assert_eq!(genv(v), (0..p as usize).collect::<Vec<_>>(), "genuine domain of {v} is not 0..P-1"); }
        let inleaf: HashSet<usize> = vs.iter().copied().collect(); let mut acc: HashMap<usize, i64> = HashMap::new(); let mut rhs = 0i64;
        while lines[*pos] != "end" { let e: Vec<&str> = lines[*pos][2..].splitn(2, ' ').collect(); *pos += 1; cnt.2 += 1;
            let lam: i64 = e[0].parse().unwrap(); let parts: Vec<&str> = e[1].split(':').collect();
            let ci: usize = parts[0].parse().unwrap(); let co: Vec<i64> = parts[1].split(',').map(|x| x.parse().unwrap()).collect(); let b: i64 = parts[2].parse().unwrap();
            let (sc, tu) = &cons[ci]; assert!(sc.iter().all(|v| inleaf.contains(v)), "equation constraint outside leaf"); assert_eq!(co.len(), sc.len());
            let g: Vec<Vec<usize>> = sc.iter().map(|&v| genv(v)).collect();
            for t in tu { if t.iter().zip(&g).all(|(x, gv)| gv.contains(x)) {
                assert_eq!((co.iter().zip(t).map(|(c, &x)| c * x as i64).sum::<i64>() - b).rem_euclid(p), 0, "equation invalid on a genuine tuple of constraint {ci}"); } }
            for (j, &v) in sc.iter().enumerate() { *acc.entry(v).or_insert(0) += lam * co[j]; } rhs += lam * b; }
        *pos += 1;
        assert!(acc.values().all(|&c| c.rem_euclid(p) == 0), "combination has nonzero variable coefficients");
        assert!(rhs.rem_euclid(p) != 0, "combination rhs is 0");
    }
    let mut cnt = (0, 0, 0);
    rec((0..dom.len()).collect(), &HashMap::new(), &lines, &mut pos, &dom, &cons, &forbids, &mut cnt);
    assert_eq!(pos, lines.len(), "trailing certificate lines");
    let (nodes, leaves, eqs) = cnt;
    println!("UNSAT CERTIFIED: {nodes} OR-nodes, {leaves} leaves, {eqs} leaf equations; all crossing pairs forbid (c_X,c_Y)");
}
