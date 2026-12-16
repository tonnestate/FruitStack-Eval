// Independent checker for bagz certificates (shares no code with bagz.rs / chain_inc.rs).
// Accepts iff: every bag cycle is a closed walk of distinct vertices along edges of the graph (rebuilt here from its
// defining rule); every form holds mod q on EVERY 0/1 assignment d of the bag's edges with, on each of the bag's cycles,
// sum_i sigma_i (2d_i - 1) = 0 mod 3 (sigma from traversal vs. edge orientation low->high) -- the necessary condition
// for delta_e = c(v)-c(u) of a proper 3-colouring; and sum_j lambda_j form_j = (0 | t) mod q, t != 0.
// Then the graph has no proper 3-colouring.
use std::collections::{BTreeSet, HashMap, HashSet};
fn edges(g: &str) -> HashSet<(usize, usize)> {
    let mut s = HashSet::new(); let mut add = |a: usize, b: usize| { s.insert((a.min(b), a.max(b))); };
    match g {
        "c13" => for i in 0..13 { add(i, (i + 1) % 13); add(i, (i + 5) % 13); },
        "grotzsch" => for i in 0..5 { add(i, (i + 1) % 5); add(5 + i, (i + 1) % 5); add(5 + i, (i + 4) % 5); add(10, 5 + i); },
        _ => panic!("graph not supported by checker"),
    }
    s
}
fn pe(x: &str) -> (usize, usize) { let (a, b) = x.split_once('-').unwrap(); (a.parse().unwrap(), b.parse().unwrap()) }
fn main() {
    let a: Vec<String> = std::env::args().collect(); let txt = std::fs::read_to_string(&a[1]).unwrap(); let mut ls = txt.lines();
    let h: Vec<&str> = ls.next().unwrap().split_whitespace().collect(); let (g, q, t): (&str, i64, i64) = (h[1], h[3].parse().unwrap(), h[5].parse().unwrap());
    let es = edges(g); let mut acc: HashMap<String, i64> = HashMap::new(); let mut rhs = 0i64; let (mut nf, mut nst) = (0, 0);
    for l in ls {
        let p: Vec<&str> = l[2..].split(" | ").collect(); let lam: i64 = p[0].parse().unwrap(); let r: i64 = p[1].parse().unwrap();
        // cycles: closed vertex walk check, sigma
        let cycs: Vec<Vec<((usize, usize), i64)>> = p[3].split(" ; ").map(|c| {
            let ed: Vec<(usize, usize)> = c.split(',').map(pe).collect();
            for e in &ed { assert!(es.contains(e) && e.0 < e.1, "edge {e:?} not in graph"); }
            let k = ed.len(); assert!(k >= 3);
            // start vertex: the one of ed[0] not shared with ed[1]
            let mut cur = if ed[0].0 == ed[1].0 || ed[0].0 == ed[1].1 { ed[0].1 } else { ed[0].0 };
            let start = cur; let mut seen = BTreeSet::new(); let mut out = vec![];
            for &(u, v) in &ed { assert!(cur == u || cur == v, "not a walk"); let nx = if cur == u { v } else { u };
                out.push(((u, v), if cur < nx { 1 } else { -1 })); assert!(seen.insert(cur), "repeated vertex"); cur = nx; }
            assert_eq!(cur, start, "not closed"); out }).collect();
        let bag: Vec<(usize, usize)> = cycs.iter().flatten().map(|x| x.0).collect::<BTreeSet<_>>().into_iter().collect();
        let pos: HashMap<(usize, usize), usize> = bag.iter().enumerate().map(|(i, &e)| (e, i)).collect();
        let terms: Vec<(i64, Vec<usize>, String)> = p[2].split_whitespace().map(|x| { let (c, v) = x.split_once('*').unwrap();
            let idx: Vec<usize> = v.split('^').map(|e| *pos.get(&pe(e)).expect("form variable outside bag")).collect(); (c.parse().unwrap(), idx, v.to_string()) }).collect();
        for mask in 0u64..(1 << bag.len()) {
            let d = |i: usize| ((mask >> i) & 1) as i64;
            if !cycs.iter().all(|c| c.iter().map(|&(e, s)| s * (2 * d(pos[&e]) - 1)).sum::<i64>().rem_euclid(3) == 0) { continue; }
            nst += 1;
            let val: i64 = terms.iter().map(|(c, idx, _)| c * idx.iter().map(|&i| d(i)).product::<i64>()).sum();
            assert_eq!((val - r).rem_euclid(q), 0, "form invalid on a bag state");
        }
        for (c, _, name) in &terms { let canon = { let mut v: Vec<&str> = name.split('^').collect(); v.sort(); v.join("^") };
            *acc.entry(canon).or_insert(0) += lam * c; }
        rhs += lam * r; nf += 1;
    }
    assert!(acc.values().all(|&x| x.rem_euclid(q) == 0), "combination has a nonzero coefficient");
    assert!(rhs.rem_euclid(q) != 0 && rhs.rem_euclid(q) == t.rem_euclid(q), "rhs mismatch");
    println!("CERT VALID: {g}: {nf} forms, {nst} bag states checked; sum lambda*form = (0 | {}) mod {q} => no proper 3-colouring", rhs.rem_euclid(q));
}
