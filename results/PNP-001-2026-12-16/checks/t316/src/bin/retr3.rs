// T363 §23.14–16 (Claude, 2026-12-05): search for a satisfiable product system (affine pairs over F2^d) where
// NO value-dependent translation retraction exists for any pair j / target t (exact classes), NO single-direction
// affine retraction exists for any linear form λ (§18 type), and the matroid-parity core is trivial.
// Output: the first instance found, as (a_j, alpha_j, b_j, beta_j) with forms l_j(z) = a_j·z + alpha_j.
fn dot(a: u32, z: u32) -> u32 { (a & z).count_ones() & 1 }
fn main() {
    let a: Vec<String> = std::env::args().collect();
    let (d, m, tries): (u32, usize, u64) = (a[1].parse().unwrap(), a[2].parse().unwrap(), a[3].parse().unwrap());
    let mut st: u64 = a.get(4).map_or(0x9E3779B97F4A7C15, |s| s.parse().unwrap()) | 1;
    let mut rnd = |k: u32| { st ^= st << 13; st ^= st >> 7; st ^= st << 17; (st % k as u64) as u32 };
    let pts = 1u32 << d;
    'tr: for _ in 0..tries {
        let p: Vec<(u32, u32, u32, u32)> = (0..m).map(|_| (1 + rnd(pts - 1), rnd(2), 1 + rnd(pts - 1), rnd(2))).collect();
        let val = |j: usize, z: u32| { let (a, al, b, be) = p[j]; (dot(a, z) ^ al, dot(b, z) ^ be) };
        let sol: Vec<u32> = (0..pts).filter(|&z| (0..m).all(|j| { let (x, y) = val(j, z); x & y == 0 })).collect();
        if sol.len() < 2 { continue; }
        let ins = |z: u32| sol.binary_search(&z).is_ok();
        // value-dependent translation retraction for pair j, target t
        for j in 0..m { for t in [(0, 0), (0, 1), (1, 0)] {
            let ok = [(0u32, 0u32), (0, 1), (1, 0)].iter().all(|&v| { let cls: Vec<u32> = sol.iter().copied().filter(|&z| val(j, z) == v).collect();
                cls.is_empty() || (0..pts).any(|dd| cls.iter().all(|&z| ins(z ^ dd) && val(j, z ^ dd) == t)) });
            if ok { continue 'tr; } } }
        // single-direction retraction for a linear form λ (commit λ·z = c)
        for lam in 1..pts { for c in 0..2u32 { let other: Vec<u32> = sol.iter().copied().filter(|&z| dot(lam, z) != c).collect();
            if (0..pts).any(|dd| dot(lam, dd) == 1 && other.iter().all(|&z| ins(z ^ dd))) { continue 'tr; } } }
        // matroid-parity core: nu* and intersection of spans of maximum packings (brute force)
        let rank = |vs: &[u32]| { let mut b: Vec<u32> = vec![]; for &v in vs { let mut w = v; for &x in &b { w = w.min(w ^ x); } if w != 0 { b.push(w); } } b.len() };
        let mut best = 0; let mut spans: Vec<Vec<u32>> = vec![];
        for s in 0u32..1 << m { let vs: Vec<u32> = (0..m).filter(|&j| s >> j & 1 == 1).flat_map(|j| [p[j].0, p[j].2]).collect();
            let k = (s.count_ones()) as usize; if rank(&vs) == 2 * k { if k > best { best = k; spans.clear(); } if k == best { spans.push(vs); } } }
        let in_span = |vs: &Vec<u32>, x: u32| rank(&[vs.clone(), vec![x]].concat()) == rank(vs);
        let core: Vec<u32> = (1..pts).filter(|&x| spans.iter().all(|vs| in_span(vs, x))).collect();
        if !core.is_empty() { continue; }
        println!("FOUND d={d} m={m} |Sol|={} nu*={best} core=trivial", sol.len());
        for (j, q) in p.iter().enumerate() { println!("pair {j}: a={:0w$b} alpha={} b={:0w$b} beta={}", q.0, q.1, q.2, q.3, w = d as usize); }
        println!("Sol = {:?}", sol.iter().map(|z| format!("{:0w$b}", z, w = d as usize)).collect::<Vec<_>>());
        for j in 0..m { let cls: Vec<Vec<String>> = [(0u32, 0u32), (0, 1), (1, 0)].iter().map(|&v| sol.iter().filter(|&&z| val(j, z) == v).map(|z| format!("{:0w$b}", z, w = d as usize)).collect()).collect();
            println!("pair {j} classes 00/01/10: {cls:?}"); }
        return;
    }
    println!("NONE");
}
