// PNP-001 T363 §10.3 — H-core probe (Claude, 2026-12-05): recover OR-node probe families from the 1-in-3 CNF alone.
// coreclust <cnf> <theta> [family1.txt family2.txt ...]
// For every variable v: closure C(v) of v=1 under exact-one unit propagation (conflict => v is a failed literal).
// Greedy clustering: seed = the non-failed v with the largest closure not yet clustered; members = all u with
// |C(u) ∩ C(seed)| >= theta * min(|C(u)|, |C(seed)|) and |C(u)| >= 1% of n. Report clusters with >= 3 members,
// their common core size, and (if family files are given: comma-separated var lists) recall/precision per family.
use std::collections::HashSet;
type T = [usize; 3];
fn closure(h: &[T], occ: &[Vec<usize>], n: usize, v0: usize) -> Option<Vec<(usize, i8)>> {
    let mut v = vec![-1i8; n]; v[v0] = 1; let mut q: Vec<usize> = occ[v0].clone(); let mut set = vec![(v0, 1i8)];
    while let Some(ci) = q.pop() { let t = h[ci];
        let ones = t.iter().filter(|&&i| v[i] == 1).count(); let fr: Vec<usize> = t.iter().copied().filter(|&i| v[i] < 0).collect();
        if ones > 1 || (ones == 0 && fr.is_empty()) { return None; }
        let val = if ones == 1 { 0 } else if fr.len() == 1 { 1 } else { continue };
        for i in fr { v[i] = val; set.push((i, val)); q.extend(occ[i].iter().copied()); } }
    set.sort(); Some(set)
}
fn main() {
    let a: Vec<String> = std::env::args().collect();
    let h: Vec<T> = std::fs::read_to_string(&a[1]).unwrap().lines().filter(|l| !l.trim().is_empty())
        .map(|l| { let x: Vec<usize> = l.split_whitespace().map(|s| s.parse().unwrap()).collect(); [x[0], x[1], x[2]] }).collect();
    let theta: f64 = a[2].parse().unwrap();
    let n = h.iter().flatten().max().unwrap() + 1;
    let mut occ = vec![vec![]; n]; for (ci, t) in h.iter().enumerate() { for &i in t { occ[i].push(ci); } }
    let cl: Vec<Option<HashSet<(usize, i8)>>> = (0..n).map(|v| closure(&h, &occ, n, v).map(|s| s.into_iter().collect())).collect();
    let failed = cl.iter().filter(|c| c.is_none()).count();
    let minsz = (n / 100).max(2);
    let mut order: Vec<usize> = (0..n).filter(|&v| cl[v].as_ref().map_or(false, |c| c.len() >= minsz)).collect();
    order.sort_by_key(|&v| std::cmp::Reverse(cl[v].as_ref().unwrap().len()));
    println!("n={n} failed_literals={failed} candidates(|C|>={minsz})={}", order.len());
    let mut used = vec![false; n]; let mut clusters: Vec<(Vec<usize>, usize)> = vec![];
    for &s in &order { if used[s] { continue; } let cs = cl[s].as_ref().unwrap();
        let mut mem = vec![s]; let mut core: HashSet<(usize, i8)> = cs.clone();
        for &u in &order { if u == s || used[u] { continue; } let cu = cl[u].as_ref().unwrap();
            let inter = cs.iter().filter(|x| cu.contains(x)).count();
            if inter as f64 >= theta * cs.len().min(cu.len()) as f64 { mem.push(u); core.retain(|x| cu.contains(x)); } }
        if mem.len() >= 3 { for &u in &mem { used[u] = true; } clusters.push((mem, core.len())); } else { used[s] = true; } }
    clusters.sort_by_key(|c| std::cmp::Reverse(c.1));
    for (i, (m, core)) in clusters.iter().take(12).enumerate() { let mut m = m.clone(); m.sort();
        println!("cluster {i}: size {} core {} members {:?}{}", m.len(), core, &m[..m.len().min(12)], if m.len() > 12 { " ..." } else { "" }); }
    for f in &a[3..] { let fam: HashSet<usize> = std::fs::read_to_string(f).unwrap().trim().split(',').map(|x| x.parse().unwrap()).collect();
        let best = clusters.iter().enumerate().map(|(i, (m, _))| (i, m.iter().filter(|u| fam.contains(u)).count(), m.len())).max_by_key(|x| x.1);
        match best { Some((i, hit, sz)) if hit > 0 => println!("family {f}: |F|={} best cluster {i}: recall {}/{} precision {}/{}", fam.len(), hit, fam.len(), hit, sz),
                     _ => println!("family {f}: |F|={} not recovered", fam.len()) } }
}
