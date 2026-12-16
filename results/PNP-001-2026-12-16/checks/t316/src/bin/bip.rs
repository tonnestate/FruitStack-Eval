use std::collections::VecDeque;

type Edge = (usize, usize);
type Clause = [usize; 3];

fn md(x: i32) -> i32 { ((x % 3) + 3) % 3 }

fn encode(n: usize, edges: &[Edge]) -> (Vec<Clause>, usize) {
    let mut clauses = Vec::with_capacity(n + 3 * edges.len());
    for v in 0..n { clauses.push([3 * v, 3 * v + 1, 3 * v + 2]); }
    for (i, &(u, v)) in edges.iter().enumerate() {
        for c in 0..3 { clauses.push([3 * u + c, 3 * v + c, 3 * n + 3 * i + c]); }
    }
    (clauses, 3 * n + 3 * edges.len())
}

// The BFS side is the dependency witness; side 0/1 is the explicit F3 one-hot lift.
fn decode(n: usize, edges: &[Edge]) -> Result<Vec<usize>, String> {
    let mut adj = vec![Vec::new(); n];
    for &(u, v) in edges { adj[u].push(v); adj[v].push(u); }
    let mut color = vec![usize::MAX; n];
    for root in 0..n {
        if color[root] != usize::MAX { continue; }
        color[root] = 0;
        let mut q = VecDeque::from([root]);
        while let Some(u) = q.pop_front() {
            for &v in &adj[u] {
                if color[v] == usize::MAX { color[v] = 1 - color[u]; q.push_back(v); }
                else if color[v] == color[u] { return Err("residual graph is not bipartite".into()); }
            }
        }
    }
    Ok(color)
}

fn verify_cook(n: usize, edges: &[Edge], colors: &[usize]) -> bool {
    if colors.len() != n || colors.iter().any(|&c| c > 1) || edges.iter().any(|&(u, v)| colors[u] == colors[v]) { return false; }
    let (clauses, n_vars) = encode(n, edges);
    let mut z = vec![0i32; n_vars];
    for (v, &c) in colors.iter().enumerate() { z[3 * v + c] = 1; }
    for (i, &(u, v)) in edges.iter().enumerate() {
        for c in 0..3 { z[3 * n + 3 * i + c] = md(1 - z[3 * u + c] - z[3 * v + c]); }
    }
    clauses.iter().all(|c| md(z[c[0]] + z[c[1]] + z[c[2]]) == 1)
        && z.into_iter().collect::<std::collections::BTreeSet<_>>().len() <= 2
}

#[derive(Clone, Copy)]
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; self.0 }
    fn below(&mut self, n: usize) -> usize { self.next() as usize % n }
}

fn bipartite(n: usize, seed: u64) -> Vec<Edge> {
    let left = n / 2;
    let mut rng = Rng(seed | 1);
    let mut edges = std::collections::BTreeSet::new();
    for v in left..n { edges.insert((0, v)); }
    for u in 0..left { for v in 0..(n - left) { if rng.below(100) < 32 { edges.insert((u, left + v)); } } }
    edges.into_iter().collect()
}

fn max_degree(n: usize, edges: &[Edge]) -> usize {
    let mut deg = vec![0; n];
    for &(u, v) in edges { deg[u] += 1; deg[v] += 1; }
    *deg.iter().max().unwrap_or(&0)
}

fn main() {
    const BASE: u64 = 0x71a4_20b1_2026_1205;
    let cases = [
        ("K4,4", 8, (0..4).flat_map(|u| (4..8).map(move |v| (u, v))).collect::<Vec<_>>()),
        ("K5,5", 10, (0..5).flat_map(|u| (5..10).map(move |v| (u, v))).collect::<Vec<_>>()),
    ];
    println!("BIP dependency witness: BFS 2-colouring, arbitrary degree; g_S maps one seed per component to its two sides.");
    println!("Correctness: opposite sides on every edge; one-hot x(v,c) over F3 and slack y=1-x(u,c)-x(v,c) satisfy every original Cook row and use only values {{0,1}}.");
    println!("Applicability: residual adjacency graph is bipartite. Landau: BFS plus certificate construction/verify_cook is O(V+E).");
    println!("case | V | samples | E range | min max-degree | valid Cook certs");
    for (name, n, edges) in cases {
        let d = max_degree(n, &edges);
        let colors = decode(n, &edges).expect("constructed input must be bipartite");
        assert!(verify_cook(n, &edges, &colors), "BIP output rejected by verify_cook: V={n}, E={}", edges.len());
        println!("{name} | {n} | 1 | {}..{} | {d} | 1/1", edges.len(), edges.len());
    }
    let mut random_total = 0;
    for n in [8, 16, 24, 32, 40, 48] {
        let mut min_edges = usize::MAX; let mut max_edges = 0; let mut min_degree = usize::MAX; let mut decoded = 0;
        for sample in 0..32 {
            let seed = BASE ^ ((n as u64) << 32) ^ (sample as u64).wrapping_mul(0x9e37_79b9_7f4a_7c15);
            let edges = bipartite(n, seed); let d = max_degree(n, &edges);
            assert!(d >= 4, "random witness max-degree below 4: V={n}, d={d}");
            min_edges = min_edges.min(edges.len()); max_edges = max_edges.max(edges.len()); min_degree = min_degree.min(d);
            let colors = decode(n, &edges).expect("seeded random bipartite graph must decode");
            assert!(verify_cook(n, &edges, &colors), "BIP output rejected by verify_cook: V={n}, sample={sample}, seed={seed:#x}");
            decoded += 1; random_total += 1;
        }
        println!("seeded random bipartite | {n} | 32 | {min_edges}..{max_edges} | {min_degree} | {decoded}/32");
    }
    assert_eq!(random_total, 192);
}
