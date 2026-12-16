use std::collections::BTreeSet;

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

#[derive(Clone)]
enum Step { Module(usize, usize), Low(usize, Vec<usize>) }

fn decode(n: usize, edges: &[Edge]) -> Result<(Vec<usize>, usize), String> {
    let mut adj = vec![BTreeSet::new(); n];
    for &(u, v) in edges { adj[u].insert(v); adj[v].insert(u); }
    let mut alive = vec![true; n];
    let mut steps = Vec::new();
    let mut remaining = n;
    while remaining > 0 {
        // A false-twin module contracts to one representative; its color is a dependency witness.
        let module = (0..n).find_map(|u| (u + 1..n).find_map(|v| {
            (alive[u] && alive[v] && !adj[u].contains(&v)
                && adj[u].iter().filter(|&&w| w != v).eq(adj[v].iter().filter(|&&w| w != u)))
                .then_some((u, v))
        }));
        if let Some((u, v)) = module {
            let neighbors: Vec<_> = adj[u].iter().copied().collect();
            for w in neighbors { adj[w].remove(&u); }
            adj[u].clear(); alive[u] = false; remaining -= 1;
            steps.push(Step::Module(u, v));
            continue;
        }
        if let Some(u) = (0..n).find(|&u| alive[u] && adj[u].len() <= 2) {
            let neighbors: Vec<_> = adj[u].iter().copied().collect();
            for &w in &neighbors { adj[w].remove(&u); }
            adj[u].clear(); alive[u] = false; remaining -= 1;
            steps.push(Step::Low(u, neighbors));
            continue;
        }
        return Err(format!("STALLED: {remaining} cells remain; no false-twin module or LOW witness"));
    }
    let mut colors = vec![usize::MAX; n];
    for step in steps.iter().rev() {
        match step {
            Step::Module(u, v) => colors[*u] = colors[*v],
            Step::Low(u, neighbors) => {
                let used: BTreeSet<_> = neighbors.iter().map(|&v| colors[v]).collect();
                colors[*u] = (0..3).find(|c| !used.contains(c)).ok_or_else(|| format!("LOW lift failed at {u}"))?;
            }
        }
    }
    let module_steps = steps.iter().filter(|s| matches!(s, Step::Module(_, _))).count();
    if !verify_cook(n, edges, &colors) { return Err("verify_cook rejected module lift".into()); }
    Ok((colors, module_steps))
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

fn multipartite(parts: usize) -> (usize, Vec<Edge>) {
    let n = 2 * parts;
    let edges = (0..n).flat_map(|u| (u + 1..n).filter_map(move |v| (u / 2 != v / 2).then_some((u, v)))).collect();
    (n, edges)
}

fn main() {
    println!("MODULE dependency witness: contract an independent false-twin class to one representative; backward g_S copies its color to the removed twins.");
    println!("Correctness: equal external neighborhoods and no internal edges make every copied representative color legal; LOW steps use an unused one-hot color. verify_cook checks the original relation.");
    println!("Applicability: at least two nonadjacent cells have identical external neighborhoods. Landau: pair detection O(V^3) per contraction, at most V contractions, O(V^4 + V+E) overall.");
    println!("case | V | E | result");
    for (parts, name) in [(3, "K2,2,2"), (4, "K2,2,2,2")] {
        let (n, edges) = multipartite(parts);
        match decode(n, &edges) {
            Ok((colors, modules)) => {
                assert!(verify_cook(n, &edges, &colors), "MODULE cert rejected by verify_cook: {name}");
                println!("{name} | {n} | {} | DECODED VALID_CERT (MODULE folds={modules})", edges.len());
            }
            Err(reason) => {
                assert_eq!(name, "K2,2,2,2", "unexpected module decode failure: {name}: {reason}");
                let clique_witness: Vec<_> = (0..parts).map(|p| 2 * p).collect();
                assert!(clique_witness.iter().enumerate().all(|(i, &u)| clique_witness.iter().skip(i + 1).all(|&v| edges.contains(&(u.min(v), u.max(v))))));
                println!("{name} | {n} | {} | NOT REDUCED ({reason}); K4 subgraph proves no valid 3-colouring/Cook cert", edges.len());
            }
        }
    }
    println!("Acceptance limit: K2,2,2,2 cannot be a valid-cert positive case; it contains K4 by selecting one vertex per part.");
}
