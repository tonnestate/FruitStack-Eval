use std::collections::{BTreeSet, VecDeque};

type Edge = (usize, usize);
type Clause = [usize; 3];

fn md(x: i32) -> i32 { ((x % 3) + 3) % 3 }
fn pair(u: usize, v: usize) -> Edge { (u.min(v), u.max(v)) }

#[derive(Clone, Copy)]
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; self.0 }
    fn below(&mut self, n: usize) -> usize { self.next() as usize % n }
    fn shuffle<T>(&mut self, xs: &mut [T]) { for i in (1..xs.len()).rev() { xs.swap(i, self.below(i + 1)); } }
}

fn encode(n: usize, edges: &[Edge]) -> (Vec<Clause>, usize) {
    let mut clauses = Vec::with_capacity(n + 3 * edges.len());
    for v in 0..n { clauses.push([3 * v, 3 * v + 1, 3 * v + 2]); }
    for (i, &(u, v)) in edges.iter().enumerate() {
        for c in 0..3 { clauses.push([3 * u + c, 3 * v + c, 3 * n + 3 * i + c]); }
    }
    (clauses, 3 * n + 3 * edges.len())
}

fn verify_cook(n: usize, edges: &[Edge], colors: &[usize]) -> bool {
    if colors.len() != n || colors.iter().any(|&c| c >= 3) || edges.iter().any(|&(u, v)| colors[u] == colors[v]) { return false; }
    let (clauses, n_vars) = encode(n, edges);
    let mut z = vec![0i32; n_vars];
    for (v, &c) in colors.iter().enumerate() { z[3 * v + c] = 1; }
    for (i, &(u, v)) in edges.iter().enumerate() {
        for c in 0..3 { z[3 * n + 3 * i + c] = md(1 - z[3 * u + c] - z[3 * v + c]); }
    }
    clauses.iter().all(|c| md(z[c[0]] + z[c[1]] + z[c[2]]) == 1)
        && z.into_iter().collect::<BTreeSet<_>>().len() <= 2
}

fn false_twins(adj: &[BTreeSet<usize>], alive: &[bool]) -> Option<(usize, usize)> {
    (0..alive.len()).find_map(|u| (u + 1..alive.len()).find_map(|v| {
        (alive[u] && alive[v] && !adj[u].contains(&v)
            && adj[u].iter().filter(|&&w| w != v).eq(adj[v].iter().filter(|&&w| w != u)))
            .then_some((u, v))
    }))
}

fn dom_pair(adj: &[BTreeSet<usize>], alive: &[bool]) -> Option<(usize, usize)> {
    (0..alive.len()).find_map(|u| (0..alive.len()).find_map(|v| {
        (alive[u] && alive[v] && u != v && !adj[u].contains(&v) && adj[u].is_subset(&adj[v])).then_some((u, v))
    }))
}

fn bip_colors(adj: &[BTreeSet<usize>], alive: &[bool]) -> Option<Vec<usize>> {
    let mut colors = vec![usize::MAX; alive.len()];
    for root in 0..alive.len() {
        if !alive[root] || colors[root] != usize::MAX { continue; }
        colors[root] = 0;
        let mut q = VecDeque::from([root]);
        while let Some(u) = q.pop_front() {
            for &v in &adj[u] {
                if !alive[v] { continue; }
                if colors[v] == usize::MAX { colors[v] = 1 - colors[u]; q.push_back(v); }
                else if colors[v] == colors[u] { return None; }
            }
        }
    }
    Some(colors)
}

fn brooks(adj: &[BTreeSet<usize>], alive: &[bool]) -> Option<Vec<usize>> {
    let live: Vec<_> = (0..alive.len()).filter(|&u| alive[u]).collect();
    if live.len() < 5 || live.iter().any(|&u| adj[u].len() != 3) { return None; }
    let connected_without = |a: usize, b: usize| {
        let start = *live.iter().find(|&&u| u != a && u != b)?;
        let mut seen = vec![false; alive.len()]; seen[start] = true;
        let mut q = vec![start]; let mut i = 0;
        while i < q.len() { for &v in &adj[q[i]] { if alive[v] && v != a && v != b && !seen[v] { seen[v] = true; q.push(v); } } i += 1; }
        Some(live.iter().all(|&u| u == a || u == b || seen[u]))
    };
    for &v in &live {
        let nb: Vec<_> = adj[v].iter().copied().filter(|&u| alive[u]).collect();
        for i in 0..nb.len() { for j in i + 1..nb.len() {
            let (a, b) = (nb[i], nb[j]);
            if adj[a].contains(&b) || !connected_without(a, b).unwrap_or(false) { continue; }
            let mut order = vec![v]; let mut seen = vec![false; alive.len()]; seen[v] = true;
            let mut q = vec![v]; let mut k = 0;
            while k < q.len() { for &w in &adj[q[k]] { if alive[w] && w != a && w != b && !seen[w] { seen[w] = true; q.push(w); order.push(w); } } k += 1; }
            if order.len() + 2 != live.len() { continue; }
            order.retain(|&u| u != v); order.reverse(); order.push(v);
            let mut color = vec![usize::MAX; alive.len()]; color[a] = 1; color[b] = 1;
            for u in order {
                let used: BTreeSet<_> = adj[u].iter().filter(|&&w| alive[w] && color[w] != usize::MAX).map(|&w| color[w]).collect();
                color[u] = (0..3).find(|c| !used.contains(c))?;
            }
            return Some(color);
        }}
    }
    None
}

#[derive(Clone)]
enum Step { Module(usize, usize), Dom(usize, usize), Low(usize, Vec<usize>), Core(Vec<usize>) }

fn decode(n: usize, edges: &[Edge]) -> (Option<Vec<usize>>, [usize; 5]) {
    let mut adj = vec![BTreeSet::new(); n];
    for &(u, v) in edges { adj[u].insert(v); adj[v].insert(u); }
    let mut alive = vec![true; n]; let mut remaining = n; let mut steps = Vec::new(); let mut fired = [0; 5];
    while remaining > 0 {
        if let Some((u, v)) = false_twins(&adj, &alive) {
            let neighbors: Vec<_> = adj[u].iter().copied().collect();
            for w in neighbors { adj[w].remove(&u); } adj[u].clear(); alive[u] = false; remaining -= 1;
            steps.push(Step::Module(u, v)); fired[1] += 1; continue;
        }
        if let Some((u, v)) = dom_pair(&adj, &alive) {
            let neighbors: Vec<_> = adj[u].iter().copied().collect();
            for w in neighbors { adj[w].remove(&u); } adj[u].clear(); alive[u] = false; remaining -= 1;
            steps.push(Step::Dom(u, v)); fired[0] += 1; continue;
        }
        if let Some(u) = (0..n).find(|&u| alive[u] && adj[u].len() <= 2) {
            let nb: Vec<_> = adj[u].iter().copied().collect(); for &w in &nb { adj[w].remove(&u); }
            adj[u].clear(); alive[u] = false; remaining -= 1; steps.push(Step::Low(u, nb)); fired[2] += 1; continue;
        }
        if let Some(colors) = brooks(&adj, &alive) { steps.push(Step::Core(colors)); fired[3] += 1; break; }
        if let Some(colors) = bip_colors(&adj, &alive) { steps.push(Step::Core(colors)); fired[4] += 1; break; }
        return (None, fired);
    }
    let mut colors = vec![usize::MAX; n];
    for step in steps.iter().rev() {
        match step {
            Step::Module(u, v) | Step::Dom(u, v) => colors[*u] = colors[*v],
            Step::Low(u, nb) => {
                let used: BTreeSet<_> = nb.iter().map(|&v| colors[v]).collect();
                let Some(c) = (0..3).find(|c| !used.contains(c)) else { return (None, fired); }; colors[*u] = c;
            }
            Step::Core(core) => for i in 0..n { if core[i] != usize::MAX { colors[i] = core[i]; } },
        }
    }
    if verify_cook(n, edges, &colors) { (Some(colors), fired) } else { (None, fired) }
}

fn matching(n: usize, rng: &mut Rng, edges: &BTreeSet<Edge>) -> Vec<Edge> {
    for _ in 0..100_000 {
        let mut vs: Vec<_> = (0..n).collect(); rng.shuffle(&mut vs);
        let m: Vec<_> = vs.chunks_exact(2).map(|p| pair(p[0], p[1])).collect();
        if m.iter().all(|p| !edges.contains(p)) { return m; }
    }
    panic!("seeded matching rejection limit reached");
}

fn regular(n: usize, degree: usize, seed: u64) -> Vec<Edge> {
    let mut edges = BTreeSet::new();
    for u in 0..n { edges.insert(pair(u, (u + 1) % n)); }
    let mut rng = Rng(seed | 1);
    for _ in 2..degree { for e in matching(n, &mut rng, &edges) { edges.insert(e); } }
    edges.into_iter().collect()
}

fn random_bipartite(n: usize, seed: u64) -> Vec<Edge> {
    let side = n / 2; let mut rng = Rng(seed | 1); let mut edges = BTreeSet::new();
    for u in 0..side { for d in 0..4 { edges.insert((u, side + (u + d) % side)); } }
    for u in 0..side { for v in side..n { if rng.below(100) < 12 { edges.insert((u, v)); } } }
    edges.into_iter().collect()
}

fn complete_tripartite(per_part: usize) -> (usize, Vec<Edge>) {
    let n = 3 * per_part;
    let edges = (0..n).flat_map(|u| (u + 1..n).filter_map(move |v| (u / per_part != v / per_part).then_some((u, v)))).collect();
    (n, edges)
}

fn show(name: &str, cases: Vec<(usize, Vec<Edge>, u64)>) {
    let mut reduced = 0; let mut firings = [0usize; 5];
    for (n, edges, seed) in &cases {
        let (colors, fired) = decode(*n, edges);
        for i in 0..5 { firings[i] += fired[i]; }
        if let Some(colors) = colors {
            assert!(verify_cook(*n, edges, &colors), "REDUCIBLE cert failed verify_cook: family={name}, seed={seed:#x}");
            reduced += 1;
        }
    }
    let total = cases.len();
    println!("{name} | N={total} | reducible={reduced}/{total} ({:.3}) | witness firings DOM={} MODULE={} LOW={} BROOKS={} BIP={}",
        reduced as f64 / total as f64, firings[0], firings[1], firings[2], firings[3], firings[4]);
}

fn main() {
    const BASE: u64 = 0x41e7_2a99_2026_1205;
    println!("Dependency-witness sweep (seeded synthetic graphs only); random families use N=200.");
    println!("DOM: nonadjacent N(u) subset N(v); MODULE: independent false twins; LOW: degree <=2; BROOKS: verified cubic anchor witness; BIP: residual BFS two-colouring.");
    println!("family | samples | reducible-fraction | witness fired (step counts)");
    for (i, p) in [2, 3].into_iter().enumerate() {
        let (n, edges) = complete_tripartite(p);
        show(if p == 2 { "complete tripartite K2,2,2" } else { "complete tripartite K3,3,3" }, vec![(n, edges, BASE + i as u64)]);
    }
    let bip = (0..200).map(|i| { let seed = BASE ^ 0xb1b1_0000_0000_0000 ^ (i as u64).wrapping_mul(0x9e37_79b9_7f4a_7c15); (48, random_bipartite(48, seed), seed) }).collect();
    show("random bipartite high-degree V=48", bip);
    let r4 = (0..200).map(|i| { let seed = BASE ^ 0x4444_0000_0000_0000 ^ (i as u64).wrapping_mul(0x9e37_79b9_7f4a_7c15); (48, regular(48, 4, seed), seed) }).collect();
    show("random 4-regular (witness density)", r4);
    let r3 = (0..200).map(|i| { let seed = BASE ^ 0x3333_0000_0000_0000 ^ (i as u64).wrapping_mul(0x9e37_79b9_7f4a_7c15); (48, regular(48, 3, seed), seed) }).collect();
    show("random 3-regular", r3);
    println!("Reading: a zero fraction is this rule set's witness density for the sampled family, not a degree wall or an uncolourability claim.");
}
