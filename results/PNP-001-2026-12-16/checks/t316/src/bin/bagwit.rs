// PNP-001 T306 G4 — independent checker for bagz WIT witnesses (Claude, 2026-12-05). Shares NO code with bagz/chain_inc.
// Claim checked: the vector Y (values mod q of d_e and d_e d_f) lies in the Z_q-affine hull of the valid states of EVERY bag
// (each cycle of length <= Lmax, each pair of such cycles sharing an edge). Hence the deg-2 Z_q bag contraction of B21 is
// consistent: no Z_q combination of valid bag forms can yield 0 = t != 0 (a form vanishing on all states of a bag vanishes on Y|bag).
// Own: B21 construction, cycle enumeration (BFS-free recursive search over vertex sequences), bag list, state validity.
use std::collections::{BTreeMap, BTreeSet};
fn main() {
    let path = std::env::args().nth(1).expect("bagwit FILE");
    let txt = std::fs::read_to_string(&path).unwrap(); let mut lines = txt.lines();
    let hdr: Vec<&str> = lines.next().unwrap().split_whitespace().collect();
    assert_eq!(hdr[1], "b21"); let lmax: usize = hdr[3].parse().unwrap(); let q: i64 = hdr[5].parse().unwrap(); let deg2 = hdr[7] == "true";
    // B21: a_i = i, b_i = 7+i, c_i = 14+i
    let mut adj: BTreeSet<(usize, usize)> = BTreeSet::new();
    for i in 0..7 { let j = |d: usize| (i + d) % 7;
        for (x, y) in [(i, j(1)), (i, 7 + i), (i, 7 + j(3)), (7 + i, 14 + i), (7 + i, 14 + j(1)), (14 + i, 14 + j(2))] { adj.insert((x, y)); adj.insert((y, x)); } }
    assert_eq!(adj.len(), 84);
    let name = |x: usize, y: usize| format!("{}-{}", x.min(y), x.max(y));
    // all simple cycles of length 3..=lmax as canonical sorted edge-name sets, with one vertex sequence each
    let mut cyc: BTreeMap<Vec<String>, Vec<usize>> = BTreeMap::new();
    fn ext(p: &mut Vec<usize>, adj: &BTreeSet<(usize, usize)>, lmax: usize, out: &mut Vec<Vec<usize>>) {
        let (s, x) = (p[0], *p.last().unwrap());
        for y in 0..21 { if !adj.contains(&(x, y)) { continue; }
            if y == s && p.len() >= 3 { out.push(p.clone()); }
            if y > s && !p.contains(&y) && p.len() < lmax { p.push(y); ext(p, adj, lmax, out); p.pop(); } } }
    let mut raw = vec![]; for s in 0..21 { ext(&mut vec![s], &adj, lmax, &mut raw); }
    for p in raw { let mut k: Vec<String> = (0..p.len()).map(|i| name(p[i], p[(i + 1) % p.len()])).collect(); k.sort(); cyc.entry(k).or_insert(p); }
    let keys: Vec<Vec<String>> = cyc.keys().cloned().collect();
    let mut want: BTreeSet<Vec<Vec<String>>> = keys.iter().map(|k| vec![k.clone()]).collect();
    for i in 0..keys.len() { for j in i + 1..keys.len() { if keys[i].iter().any(|e| keys[j].contains(e)) { want.insert(vec![keys[i].clone(), keys[j].clone()]); } } }
    let mut y: BTreeMap<String, i64> = BTreeMap::new(); let mut seen: BTreeSet<Vec<Vec<String>>> = BTreeSet::new(); let mut nstate = 0usize;
    for l in lines { if let Some(r) = l.strip_prefix("Y ") { let v: Vec<&str> = r.split_whitespace().collect(); y.insert(v[0].to_string(), v[1].parse::<i64>().unwrap().rem_euclid(q)); continue; }
        let r = l.strip_prefix("B ").expect("bad line"); let (cpart, mpart) = r.split_once(" | ").unwrap_or((r.trim_end_matches(" |"), ""));
        let mut bag: Vec<Vec<String>> = cpart.split(" ; ").map(|c| { let mut k: Vec<String> = c.split(',').map(String::from).collect(); k.sort(); k }).collect(); bag.sort();
        assert!(want.contains(&bag), "unknown bag {cpart}"); assert!(seen.insert(bag.clone()), "duplicate bag");
        let edges: BTreeSet<String> = bag.iter().flatten().cloned().collect();
        let (mut s1, mut acc1, mut acc2): (i64, BTreeMap<&String, i64>, BTreeMap<(&String, &String), i64>) = (0, BTreeMap::new(), BTreeMap::new());
        for t in mpart.split_whitespace() { let (c, st) = t.split_once(':').unwrap(); let c: i64 = c.parse().unwrap(); nstate += 1;
            let ones: BTreeSet<String> = st.split('+').filter(|x| !x.is_empty()).map(String::from).collect(); assert!(ones.is_subset(&edges), "edge outside bag");
            // validity: on every cycle of the bag, the traversal sum of delta = 2d-1 (oriented low->high) is 0 mod 3
            for k in &bag { let p = &cyc[k]; let mut sum = 0i64;
                for i in 0..p.len() { let (u, v) = (p[i], p[(i + 1) % p.len()]); let d = if ones.contains(&name(u, v)) { 1 } else { -1 }; sum += if u < v { d } else { -d }; }
                assert_eq!(sum.rem_euclid(3), 0, "invalid state in bag {cpart}"); }
            s1 += c; for e in &edges { if ones.contains(e) { *acc1.entry(e).or_insert(0) += c; } }
            if deg2 { for e in &edges { for f in &edges { if e < f && ones.contains(e) && ones.contains(f) { *acc2.entry((e, f)).or_insert(0) += c; } } } } }
        assert_eq!(s1.rem_euclid(q), 1, "sum mu != 1 in {cpart}");
        // edge names compare as strings; witness pair keys are ordered by bagz edge index. Accept either order.
        for e in &edges { assert_eq!(acc1.get(e).copied().unwrap_or(0).rem_euclid(q), y[e], "d mismatch {e} in {cpart}"); }
        if deg2 { for e in &edges { for f in &edges { if e < f { let yv = y.get(&format!("{e}^{f}")).or(y.get(&format!("{f}^{e}"))).expect("missing product var");
            assert_eq!(acc2.get(&(e, f)).copied().unwrap_or(0).rem_euclid(q), *yv, "dd mismatch {e}^{f} in {cpart}"); } } } } }
    assert_eq!(seen.len(), want.len(), "missing bags");
    println!("bagwit {path}: q={q} Lmax={lmax} deg2={deg2} cycles={} bags={} (all present) state terms={} Y vars={} -> WITNESS VALID", keys.len(), seen.len(), nstate, y.len());
}
