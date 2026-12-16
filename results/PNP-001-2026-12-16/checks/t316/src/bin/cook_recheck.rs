use std::collections::{BTreeSet, VecDeque};

// Synthetic positive 1-in-3 constraints and graph-colouring encodings share
// the original Cook relation: every row sums to 1 mod 3 and the full witness
// uses at most two values. No plant information reaches either decoder.
type Triple = [usize; 3];

#[derive(Clone, Copy)]
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;
        self.0
    }
    fn below(&mut self, n: usize) -> usize { (self.next() as usize) % n }
    fn shuffle<T>(&mut self, xs: &mut [T]) {
        for i in (1..xs.len()).rev() { xs.swap(i, self.below(i + 1)); }
    }
}

fn md(x: i32) -> i32 { ((x % 3) + 3) % 3 }
fn mix(seed: u64, x: u64) -> u64 { seed ^ x.wrapping_mul(0x9e37_79b9_7f4a_7c15) }

fn plant(n: usize, rng: &mut Rng) -> Vec<bool> {
    let mut ids: Vec<_> = (0..n).collect();
    rng.shuffle(&mut ids);
    let mut one = vec![false; n];
    for &v in ids.iter().take(n / 3) { one[v] = true; }
    one
}

fn random_code(n: usize, m: usize, seed: u64) -> Vec<Triple> {
    let mut rng = Rng(seed | 1);
    let one = plant(n, &mut rng);
    let mut clauses = BTreeSet::new();
    let limit = n * n * n;
    for _ in 0..limit {
        if clauses.len() == m { break; }
        let mut t = [rng.below(n), rng.below(n), rng.below(n)];
        if t[0] == t[1] || t[0] == t[2] || t[1] == t[2] { continue; }
        t.sort_unstable();
        if t.iter().filter(|&&v| one[v]).count() == 1 { clauses.insert(t); }
    }
    assert_eq!(clauses.len(), m, "seeded planted triple sampler exhausted: n={n}, m={m}, seed={seed:#x}");
    clauses.into_iter().collect()
}

fn link(h: &[Triple], v: usize, alive: &[bool]) -> BTreeSet<[usize; 2]> {
    h.iter().filter(|t| t.contains(&v) && t.iter().all(|&x| alive[x]))
        .map(|t| { let mut p: Vec<_> = t.iter().copied().filter(|&x| x != v).collect(); p.sort_unstable(); [p[0], p[1]] })
        .collect()
}

#[derive(Clone)]
enum HStep { Dom(usize, usize), Module(usize, usize), Low(usize, Vec<Triple>) }

fn decode_hyper(n: usize, h: &[Triple]) -> (Option<Vec<i32>>, [usize; 3]) {
    let mut alive = vec![true; n];
    let mut steps = Vec::new();
    let mut fired = [0; 3]; // DOM, LOW, MODULE
    loop {
        let live = alive.iter().filter(|&&x| x).count();
        if live == 0 { break; }
        let links: Vec<_> = (0..n).map(|v| link(h, v, &alive)).collect();
        let mut found = None;
        'dom: for u in 0..n { if alive[u] {
            let lu = &links[u];
            for v in 0..n { if alive[v] && u != v {
                let lv = &links[v];
                if lu.iter().all(|p| !p.contains(&v) && lv.contains(p)) { found = Some((u, v)); break 'dom; }
            }}
        }}
        if let Some((u, v)) = found { alive[u] = false; steps.push(HStep::Dom(u, v)); fired[0] += 1; continue; }
        let module = (0..n).find_map(|u| if alive[u] {
            (u + 1..n).find_map(|v| if alive[v] && !h.iter().any(|t| t.contains(&u) && t.contains(&v) && t.iter().all(|&x| alive[x])) && links[u] == links[v] { Some((u, v)) } else { None })
        } else { None });
        if let Some((u, v)) = module { alive[u] = false; steps.push(HStep::Module(u, v)); fired[2] += 1; continue; }
        let low = (0..n).find(|&u| alive[u] && h.iter().filter(|t| t.contains(&u) && t.iter().all(|&x| alive[x])).count() <= 2);
        if let Some(u) = low {
            let incident = h.iter().copied().filter(|t| t.contains(&u) && t.iter().all(|&x| alive[x])).collect();
            alive[u] = false; steps.push(HStep::Low(u, incident)); fired[1] += 1; continue;
        }
        return (None, fired);
    }
    let mut z = vec![i32::MIN; n];
    for step in steps.into_iter().rev() {
        match step {
            HStep::Dom(u, v) | HStep::Module(u, v) => z[u] = z[v],
            HStep::Low(u, rows) => {
                let mut req = None;
                for t in rows {
                    let sum: i32 = t.iter().filter(|&&x| x != u).map(|&x| z[x]).sum();
                    let val = md(1 - sum);
                    if req.is_some_and(|r| r != val) { return (None, fired); }
                    req = Some(val);
                }
                z[u] = req.unwrap_or(0);
            }
        }
    }
    if z.iter().copied().collect::<BTreeSet<_>>().len() > 2 { return (None, fired); }
    (Some(z), fired)
}

// Independent original-relation verifier; it does not call or inspect decoder state.
fn verify_original(n: usize, rows: &[Triple], z: &[i32]) -> bool {
    z.len() == n && z.iter().all(|&x| (0..=2).contains(&x))
        && z.iter().copied().collect::<BTreeSet<_>>().len() <= 2
        && rows.iter().all(|r| md(z[r[0]] + z[r[1]] + z[r[2]]) == 1)
}

fn graph_edges(n: usize, m: usize, seed: u64) -> Vec<(usize, usize)> {
    let mut rng = Rng(seed | 1);
    let mut vertices: Vec<_> = (0..n).collect();
    rng.shuffle(&mut vertices);
    let mut part = vec![0; n];
    for (i, &v) in vertices.iter().enumerate() { part[v] = i % 3; }
    let mut candidates = Vec::new();
    for u in 0..n { for v in u + 1..n { if part[u] != part[v] { candidates.push((u, v)); } }}
    assert!(m <= candidates.len());
    let mut candidates = candidates;
    rng.shuffle(&mut candidates);
    candidates.truncate(m);
    candidates.sort_unstable();
    candidates
}

fn encode_graph(n: usize, edges: &[(usize, usize)]) -> (Vec<Triple>, usize) {
    let vars = 3 * n + 3 * edges.len();
    let mut rows = Vec::with_capacity(n + 3 * edges.len());
    for v in 0..n { rows.push([3 * v, 3 * v + 1, 3 * v + 2]); }
    for (i, &(u, v)) in edges.iter().enumerate() { for c in 0..3 { rows.push([3 * u + c, 3 * v + c, 3 * n + 3 * i + c]); } }
    (rows, vars)
}

#[derive(Clone)]
enum GStep { Dom(usize, usize), Module(usize, usize), Low(usize, Vec<usize>), Core(Vec<(usize, usize)>) }

fn bfs_bip(adj: &[BTreeSet<usize>], alive: &[bool]) -> Option<Vec<usize>> {
    let mut c = vec![usize::MAX; alive.len()];
    for root in 0..alive.len() { if alive[root] && c[root] == usize::MAX {
        c[root] = 0; let mut q = VecDeque::from([root]);
        while let Some(u) = q.pop_front() { for &v in &adj[u] { if alive[v] {
            if c[v] == usize::MAX { c[v] = 1 - c[u]; q.push_back(v); } else if c[v] == c[u] { return None; }
        }}}
    }}
    Some(c)
}

fn brooks(adj: &[BTreeSet<usize>], alive: &[bool]) -> Option<Vec<(usize, usize)>> {
    let live: Vec<_> = (0..alive.len()).filter(|&u| alive[u]).collect();
    if live.len() < 5 || live.iter().any(|&u| adj[u].iter().filter(|&&v| alive[v]).count() != 3) { return None; }
    for &v in &live {
        let nb: Vec<_> = adj[v].iter().copied().filter(|&u| alive[u]).collect();
        for i in 0..nb.len() { for j in i + 1..nb.len() {
            let (a, b) = (nb[i], nb[j]); if adj[a].contains(&b) { continue; }
            let mut seen = vec![false; alive.len()]; seen[v] = true; let mut q = vec![v]; let mut k = 0;
            while k < q.len() { for &w in &adj[q[k]] { if alive[w] && w != a && w != b && !seen[w] { seen[w] = true; q.push(w); } } k += 1; }
            if q.len() + 2 != live.len() { continue; }
            q.retain(|&u| u != v); q.reverse(); q.push(v);
            let mut c = vec![usize::MAX; alive.len()]; c[a] = 1; c[b] = 1;
            let mut valid = true;
            for u in q { let used: BTreeSet<_> = adj[u].iter().filter(|&&w| alive[w] && c[w] != usize::MAX).map(|&w| c[w]).collect();
                if let Some(x) = (0..3).find(|x| !used.contains(x)) { c[u] = x; } else { valid = false; break; }
            }
            if valid { return Some(c.into_iter().enumerate().filter(|(u, _)| alive[*u]).collect()); }
        }}
    }
    None
}

fn decode_graph(n: usize, edges: &[(usize, usize)]) -> (Option<Vec<usize>>, [usize; 5]) {
    let mut adj = vec![BTreeSet::new(); n];
    for &(u, v) in edges { adj[u].insert(v); adj[v].insert(u); }
    let mut alive = vec![true; n]; let mut steps = Vec::new(); let mut fired = [0; 5];
    loop {
        if !alive.iter().any(|&x| x) { break; }
        let module = (0..n).find_map(|u| (u + 1..n).find_map(|v| if alive[u] && alive[v] && !adj[u].contains(&v) && adj[u] == adj[v] { Some((u,v)) } else { None }));
        if let Some((u,v)) = module { let ns: Vec<_> = adj[u].iter().copied().collect(); for w in ns { adj[w].remove(&u); } adj[u].clear(); alive[u]=false; steps.push(GStep::Module(u,v)); fired[4]+=1; continue; }
        let dom = (0..n).find_map(|u| (0..n).find_map(|v| (alive[u] && alive[v] && u!=v && !adj[u].contains(&v) && adj[u].is_subset(&adj[v])).then_some((u,v))));
        if let Some((u,v)) = dom { let ns: Vec<_> = adj[u].iter().copied().collect(); for w in ns { adj[w].remove(&u); } adj[u].clear(); alive[u]=false; steps.push(GStep::Dom(u,v)); fired[0]+=1; continue; }
        if let Some(u) = (0..n).find(|&u| alive[u] && adj[u].iter().filter(|&&v| alive[v]).count() <= 2) {
            let nb: Vec<_>=adj[u].iter().copied().filter(|&v| alive[v]).collect(); for &w in &nb { adj[w].remove(&u); } adj[u].clear(); alive[u]=false; steps.push(GStep::Low(u,nb)); fired[1]+=1; continue;
        }
        if let Some(c) = brooks(&adj, &alive) { steps.push(GStep::Core(c)); fired[2]+=1; break; }
        if let Some(c) = bfs_bip(&adj, &alive) { steps.push(GStep::Core(c.into_iter().enumerate().filter(|(u,_)| alive[*u]).collect())); fired[3]+=1; break; }
        return (None, fired);
    }
    let mut c=vec![usize::MAX;n];
    for step in steps.into_iter().rev() { match step {
        GStep::Dom(u,v)|GStep::Module(u,v)=>c[u]=c[v],
        GStep::Low(u,nb)=>{let used:BTreeSet<_>=nb.iter().map(|&v|c[v]).collect(); if let Some(x)=(0..3).find(|x|!used.contains(x)){c[u]=x}else{return(None,fired)}},
        GStep::Core(xs)=>for (u,x) in xs {c[u]=x},
    }}
    (Some(c), fired)
}

fn graph_certificate(n: usize, edges: &[(usize, usize)], c: &[usize]) -> (Vec<Triple>, Vec<i32>) {
    let (rows, vars) = encode_graph(n, edges); let mut z=vec![0;vars];
    for (v,&x) in c.iter().enumerate() { z[3*v+x]=1; }
    for (i,&(u,v)) in edges.iter().enumerate() { for color in 0..3 { z[3*n+3*i+color]=md(1-z[3*u+color]-z[3*v+color]); }}
    (rows,z)
}

// ---------------------------------------------------------------------------
// COOK-RECHECK 2026-12-05. Everything above is copied VERBATIM from witness_on_code.rs
// (generators + decoders under test). Everything below is new. `cook_r` is written from
// Cook's definition only: y in {0,1}^n and every clause has INTEGER sum exactly 1.
// It shares no code and no modular arithmetic with the decoders or with verify_original.
fn cook_r(n: usize, rows: &[Triple], y: &[i32]) -> bool {
    y.len() == n && y.iter().all(|&b| b == 0 || b == 1)
        && rows.iter().all(|r| r.iter().all(|&i| i < n) && r.iter().map(|&i| y[i] as i64).sum::<i64>() == 1)
}
// Affine images verify_original cannot distinguish from a witness: z=2-2y and z=1+y.
fn undo_maps(z: &[i32]) -> [Vec<i32>; 2] {
    [z.iter().map(|&x| match x { 0 => 1, 2 => 0, _ => -1 }).collect(), z.iter().map(|&x| x - 1).collect()]
}
fn mutation_tests() {
    let rows: Vec<Triple> = vec![[0, 1, 2], [2, 3, 4], [1, 4, 5]];
    let y = vec![1, 0, 0, 1, 0, 1];
    assert!(cook_r(6, &rows, &y), "valid witness rejected");
    let m_two: Vec<i32> = y.iter().map(|&b| 2 - 2 * b).collect();
    let m_shift: Vec<i32> = y.iter().map(|&b| 1 + b).collect();
    let mut m_flip = y.clone(); m_flip[0] = 0;
    let all_one = vec![1; 6];
    for (name, z) in [("2-2y", &m_two), ("1+y", &m_shift), ("bitflip", &m_flip), ("all-ones", &all_one)] {
        assert!(!cook_r(6, &rows, z), "cook_r accepted known-bad mutant {name}");
        println!("mutant {name:>8}: cook_r=REJECT  legacy verify_original={}", if verify_original(6, &rows, z) { "ACCEPT (defect)" } else { "reject" });
    }
    // Graph side: all 3^4 colourings of the diamond; legacy vs properness vs cook_r.
    let e = vec![(0, 1), (0, 2), (1, 2), (1, 3), (2, 3)];
    let (mut agree, mut proper_n) = (0, 0);
    for code in 0..81usize {
        let c: Vec<usize> = (0..4).map(|i| code / 3usize.pow(i as u32) % 3).collect();
        let proper = e.iter().all(|&(u, v)| c[u] != c[v]);
        let (r, z) = graph_certificate(4, &e, &c);
        let nv = 12 + 3 * e.len();
        let (leg, cr) = (verify_original(nv, &r, &z), cook_r(nv, &r, &z));
        assert_eq!(cr, proper, "cook_r disagrees with properness");
        agree += usize::from(leg == proper); proper_n += usize::from(proper);
    }
    println!("diamond 81 colourings: proper={proper_n}; cook_r==proper 81/81; legacy==proper {agree}/81");
}
#[derive(Default)]
struct Cls { total: usize, legacy_ok: usize, r_direct: usize, r_after_map: usize, invalid: usize }
fn classify(c: &mut Cls, n: usize, rows: &[Triple], z: Option<Vec<i32>>) {
    c.total += 1;
    let Some(z) = z else { return };
    c.legacy_ok += usize::from(verify_original(n, rows, &z));
    if cook_r(n, rows, &z) { c.r_direct += 1; }
    else if undo_maps(&z).iter().any(|y| cook_r(n, rows, y)) { c.r_after_map += 1; }
    else { c.invalid += 1; }
}
fn main() {
    mutation_tests();
    const BASE: u64 = 0x5a31_0cde_2026_1205;
    println!("density n | code: decoded legacy_ok R_direct R_after_affine_undo INVALID | graph: decoded R_direct INVALID");
    for n in [12usize, 24, 48] { for half in 1..=6 {
        let d = half as f64 / 2.0; let m = (half * n + 1) / 2;
        let (mut cc, mut gc) = (Cls::default(), Cls::default());
        for sample in 0..200usize {
            let seed = mix(BASE ^ ((n as u64) << 32) ^ ((half as u64) << 16), sample as u64);
            let h = random_code(n, m, seed);
            classify(&mut cc, n, &h, decode_hyper(n, &h).0);
            let e = graph_edges(n, m, mix(seed, 0x4752415048));
            let z = decode_graph(n, &e).0.map(|c| graph_certificate(n, &e, &c));
            match z { Some((rows, z)) => classify(&mut gc, 3 * n + 3 * e.len(), &rows, Some(z)), None => gc.total += 1 }
        }
        let dec = |c: &Cls| c.r_direct + c.r_after_map + c.invalid;
        println!("{d:.1} {n:>2} | {:>3} {:>3} {:>3} {:>3} {:>3} | {:>3} {:>3} {:>3}",
            dec(&cc), cc.legacy_ok, cc.r_direct, cc.r_after_map, cc.invalid, dec(&gc), gc.r_direct, gc.invalid);
    }}
}
