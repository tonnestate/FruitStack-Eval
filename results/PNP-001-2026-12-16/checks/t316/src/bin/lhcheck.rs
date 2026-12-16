// Independent checker for lhull refutation certificates (shares no code with lhull).
// Accepts iff (1) every region clause occurs in the CNF, (2) every form holds mod q on EVERY 0/1 assignment of its
// region's variables satisfying all region clauses with integer sum exactly 1 (Cook R restricted to the region),
// (3) sum_j lambda_j * form_j = (0,...,0 | t) mod q with t != 0. Then no global Cook-R certificate exists.
use std::collections::{BTreeSet, HashMap, HashSet};
fn models(cl: &[[usize; 3]], vars: &[usize]) -> Vec<HashMap<usize, i64>> {
    fn ok(cl: &[[usize; 3]], a: &HashMap<usize, i64>, full: bool) -> bool {
        cl.iter().all(|c| { let s: i64 = c.iter().filter_map(|v| a.get(v)).sum(); let k = c.iter().filter(|v| a.contains_key(v)).count();
            s <= 1 && (k < 3 || s == 1) && (!full || s == 1) })
    }
    fn rec(cl: &[[usize; 3]], vars: &[usize], i: usize, a: &mut HashMap<usize, i64>, out: &mut Vec<HashMap<usize, i64>>) {
        if !ok(cl, a, false) { return; }
        if i == vars.len() { if ok(cl, a, true) { out.push(a.clone()); } return; }
        for b in [0, 1] { a.insert(vars[i], b); rec(cl, vars, i + 1, a, out); a.remove(&vars[i]); }
    }
    let mut out = vec![]; rec(cl, vars, 0, &mut HashMap::new(), &mut out); out
}
fn main() {
    let a: Vec<String> = std::env::args().collect();
    let cnf: HashSet<[usize; 3]> = std::fs::read_to_string(&a[1]).unwrap().lines().filter(|l| !l.trim().is_empty())
        .map(|l| { let v: Vec<usize> = l.split_whitespace().map(|x| x.parse().unwrap()).collect(); [v[0], v[1], v[2]] }).collect();
    let cert = std::fs::read_to_string(&a[2]).unwrap(); let mut ls = cert.lines();
    let hd: Vec<i64> = ls.next().unwrap().split_whitespace().skip(1).step_by(2).map(|x| x.parse().unwrap()).collect();
    let (q, n, t) = (hd[0], hd[1] as usize, hd[2]);
    // Optional root literals "v=b,..." (branch certificate): own exact-one propagation gives the hypothesis set;
    // region models are filtered by it and "H" lines must be in it.
    let mut hyp: HashMap<usize, i64> = HashMap::new();
    if let Some(r) = a.get(3) { for t in r.split(',') { let (v, b) = t.split_once('=').unwrap(); hyp.insert(v.parse().unwrap(), b.parse().unwrap()); }
        let cls: Vec<[usize; 3]> = cnf.iter().copied().collect();
        loop { let mut ch = false; for c in &cls { let ones = c.iter().filter(|v| hyp.get(v) == Some(&1)).count(); let free: Vec<usize> = c.iter().copied().filter(|v| !hyp.contains_key(v)).collect();
            assert!(ones <= 1 && !(ones == 0 && free.is_empty()), "root literals propagate to a conflict (branch refuted by propagation alone)");
            if ones == 1 { for v in free { hyp.insert(v, 0); ch = true; } } else if free.len() == 1 { hyp.insert(free[0], 1); ch = true; } }
            if !ch { break; } } }
    let mut acc = vec![0i64; n + 1]; let mut nf = 0; let mut nm = 0usize;
    for l in ls {
        let p: Vec<&str> = l[2..].split(" | ").collect();
        let lam: i64 = p[0].trim().parse().unwrap(); let rhs: i64 = p[1].trim().parse().unwrap();
        let f: Vec<(usize, i64)> = p[2].split_whitespace().map(|x| { let (i, c) = x.split_once(':').unwrap(); (i.parse().unwrap(), c.parse().unwrap()) }).collect();
        if p[3].trim() == "H" { assert!(f.len() == 1 && f[0].1 == 1 && hyp.get(&f[0].0) == Some(&rhs), "hypothesis line not implied by the root literals");
            acc[f[0].0] = (acc[f[0].0] + lam).rem_euclid(q); acc[n] = (acc[n] + lam * rhs).rem_euclid(q); nf += 1; continue; }
        let cl: Vec<[usize; 3]> = p[3].split_whitespace().map(|x| { let v: Vec<usize> = x.split(',').map(|y| y.parse().unwrap()).collect(); [v[0], v[1], v[2]] }).collect();
        for c in &cl { assert!(cnf.contains(c), "region clause {c:?} not in CNF"); }
        let vars: Vec<usize> = cl.iter().flatten().copied().collect::<BTreeSet<_>>().into_iter().collect();
        for &(i, _) in &f { assert!(vars.contains(&i), "form variable {i} outside its region"); }
        let ms: Vec<_> = models(&cl, &vars).into_iter().filter(|m| m.iter().all(|(v, b)| hyp.get(v).map_or(true, |h| h == b))).collect(); nm += ms.len();
        for m in &ms { let s: i64 = f.iter().map(|&(i, c)| c * m[&i]).sum(); assert_eq!((s - rhs).rem_euclid(q), 0, "form invalid on a region model"); }
        for &(i, c) in &f { acc[i] = (acc[i] + lam * c).rem_euclid(q); } acc[n] = (acc[n] + lam * rhs).rem_euclid(q); nf += 1;
    }
    assert!(acc[..n].iter().all(|&x| x == 0), "combination has nonzero coefficients");
    assert!(acc[n] != 0 && acc[n] == t.rem_euclid(q), "combination rhs {} vs claimed {t}", acc[n]);
    println!("CERT VALID{}: {nf} forms", if hyp.is_empty() { String::new() } else { format!(" (branch: {} root+propagated literals)", hyp.len()) }); println!("  detail: {nf} forms, {nm} region models checked; sum lambda*form = (0 | {}) mod {q} => no 0/1 certificate", acc[n]);
}
