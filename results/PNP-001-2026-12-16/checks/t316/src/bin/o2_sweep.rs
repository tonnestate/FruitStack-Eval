use std::collections::{BTreeSet, HashMap};

type Edge = (usize, usize);
type Clause = [usize; 3];

fn md(x: i32) -> i32 { ((x % 3) + 3) % 3 }

#[derive(Clone, Copy)]
struct Rng(u64);

impl Rng {
    fn new(seed: u64) -> Self { Self(seed) }
    fn next(&mut self) -> u64 {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;
        self.0
    }
    fn below(&mut self, n: usize) -> usize { (self.next() % n as u64) as usize }
    fn shuffle<T>(&mut self, xs: &mut [T]) {
        for i in (1..xs.len()).rev() { xs.swap(i, self.below(i + 1)); }
    }
}

fn pair(u: usize, v: usize) -> Edge { if u < v { (u, v) } else { (v, u) } }

fn add(edges: &mut BTreeSet<Edge>, u: usize, v: usize) { assert_ne!(u, v); edges.insert(pair(u, v)); }

fn two_degenerate(n: usize, seed: u64) -> Vec<Edge> {
    let mut rng = Rng::new(seed);
    let mut e = BTreeSet::new();
    add(&mut e, 0, 1); add(&mut e, 1, 2); add(&mut e, 0, 2);
    for v in 3..n {
        let a = rng.below(v);
        let mut b = rng.below(v - 1);
        if b >= a { b += 1; }
        add(&mut e, a, v); add(&mut e, b, v);
    }
    e.into_iter().collect()
}

fn matching(n: usize, rng: &mut Rng, edges: &BTreeSet<Edge>) -> Vec<Edge> {
    for _ in 0..100_000 {
        let mut vs: Vec<_> = (0..n).collect();
        rng.shuffle(&mut vs);
        let m: Vec<_> = vs.chunks_exact(2).map(|p| pair(p[0], p[1])).collect();
        if m.iter().all(|p| !edges.contains(p)) { return m; }
    }
    panic!("seeded matching rejection limit reached");
}

fn regular(n: usize, degree: usize, seed: u64) -> Vec<Edge> {
    assert!(n >= 6 && n % 2 == 0 && (degree == 3 || degree == 4));
    let mut e = BTreeSet::new();
    for u in 0..n { add(&mut e, u, (u + 1) % n); }
    let mut rng = Rng::new(seed);
    for _ in 2..degree { for p in matching(n, &mut rng, &e) { e.insert(p); } }
    e.into_iter().collect()
}

fn planar_stacked(n: usize, seed: u64) -> Vec<Edge> {
    let mut rng = Rng::new(seed);
    let mut e = BTreeSet::new();
    let mut classes = [vec![0, 3], vec![1, 4], vec![2, 5]];
    for i in 0..3 { for j in i + 1..3 { for &u in &classes[i] { for &v in &classes[j] { add(&mut e, u, v); } } } }
    let mut faces: Vec<[usize; 3]> = (0..2).flat_map(|a| (0..2).flat_map(move |b| (0..2).map(move |c| [a * 3, 1 + b * 3, 2 + c * 3]))).collect();
    for _ in 0..(n - 6) / 3 {
        let i = rng.below(faces.len());
        let old = faces.swap_remove(i);
        let base = classes[0].len() + classes[1].len() + classes[2].len();
        let fresh = [base, base + 1, base + 2];
        for color in 0..3 { classes[color].push(fresh[color]); }
        for a in 0..3 { for b in a + 1..3 { add(&mut e, fresh[a], fresh[b]); } }
        for a in 0..3 { for b in 0..3 { if a != b { add(&mut e, fresh[a], old[b]); } } }
        let choices = [[old[0], fresh[0]], [old[1], fresh[1]], [old[2], fresh[2]]];
        for a in 0..2 { for b in 0..2 { for c in 0..2 {
            if a + b + c != 0 && a + b + c != 3 { faces.push([choices[0][a], choices[1][b], choices[2][c]]); }
        }}}
    }
    e.into_iter().collect()
}

fn series_parallel(n: usize, seed: u64) -> Vec<Edge> {
    let mut rng = Rng::new(seed);
    let mut e = BTreeSet::new();
    add(&mut e, 0, 1);
    for v in 2..n {
        let old: Vec<_> = e.iter().copied().collect();
        let (a, b) = old[rng.below(old.len())];
        add(&mut e, a, v); add(&mut e, b, v);
    }
    e.into_iter().collect()
}

// The triangular prism has treewidth 3; attaching degree-two vertices preserves it.
fn treewidth_three(n: usize, seed: u64) -> Vec<Edge> {
    let mut rng = Rng::new(seed);
    let mut e = BTreeSet::new();
    for &(u, v) in &[(0, 1), (1, 2), (0, 2), (3, 4), (4, 5), (3, 5), (0, 3), (1, 4), (2, 5)] { add(&mut e, u, v); }
    for v in 6..n {
        let old: Vec<_> = e.iter().copied().collect();
        let (a, b) = old[rng.below(old.len())];
        add(&mut e, a, v); add(&mut e, b, v);
    }
    e.into_iter().collect()
}

fn encode(n: usize, edges: &[Edge]) -> (Vec<Clause>, usize) {
    let mut clauses = Vec::with_capacity(n + 3 * edges.len());
    for v in 0..n { clauses.push([3 * v, 3 * v + 1, 3 * v + 2]); }
    for (i, &(u, v)) in edges.iter().enumerate() {
        for c in 0..3 { clauses.push([3 * u + c, 3 * v + c, 3 * n + 3 * i + c]); }
    }
    (clauses, 3 * n + 3 * edges.len())
}

enum Step { Dom(usize, usize), Low(usize, Vec<usize>), Brooks(Vec<(usize, usize)>) }

fn brooks_block(adj: &[BTreeSet<usize>], alive: &[bool]) -> Result<Vec<(usize, usize)>, String> {
    let live: Vec<_> = (0..alive.len()).filter(|&u| alive[u]).collect();
    if live.iter().any(|&u| adj[u].len() != 3) { return Err("Brooks residual is not 3-regular".into()); }
    if live.len() == 4 { return Err("Brooks residual is K4".into()); }
    let connected_without = |a: usize, b: usize| {
        let start = *live.iter().find(|&&u| u != a && u != b)?;
        let mut seen = vec![false; alive.len()];
        seen[start] = true;
        let mut q = vec![start];
        let mut i = 0;
        while i < q.len() {
            for &w in &adj[q[i]] {
                if alive[w] && w != a && w != b && !seen[w] { seen[w] = true; q.push(w); }
            }
            i += 1;
        }
        Some(live.iter().all(|&u| u == a || u == b || seen[u]))
    };
    for &v in &live {
        let nb: Vec<_> = adj[v].iter().copied().filter(|&u| alive[u]).collect();
        for i in 0..nb.len() { for j in i + 1..nb.len() {
            let (a, b) = (nb[i], nb[j]);
            if adj[a].contains(&b) || !connected_without(a, b).unwrap_or(false) { continue; }
            let mut order = vec![v];
            let mut seen = vec![false; alive.len()];
            seen[v] = true;
            let mut q = vec![v];
            let mut k = 0;
            while k < q.len() {
                for &w in &adj[q[k]] {
                    if alive[w] && w != a && w != b && !seen[w] { seen[w] = true; q.push(w); order.push(w); }
                }
                k += 1;
            }
            if order.len() + 2 != live.len() { continue; }
            order.retain(|&u| u != v);
            order.reverse();
            order.push(v);
            let mut color = vec![usize::MAX; alive.len()];
            color[a] = 1; color[b] = 1;
            for u in order {
                let used: BTreeSet<_> = adj[u].iter().filter(|&&w| alive[w] && color[w] != usize::MAX).map(|&w| color[w]).collect();
                color[u] = (0..3).find(|c| !used.contains(c)).ok_or_else(|| format!("Brooks lift failed at cell {u}"))?;
            }
            let mut block = vec![(a, 1), (b, 1)];
            block.extend(live.iter().filter(|&&u| u != a && u != b).map(|&u| (u, color[u])));
            return Ok(block);
        }}
    }
    Err("no Lovasz anchor pair found by common-neighbour search".into())
}

fn decode(clauses: &[Clause], n_vars: usize, n_cells: usize) -> (Result<(Vec<usize>, Vec<usize>), String>, usize) {
    let mut freq = vec![0usize; n_vars];
    for c in clauses { for &x in c { freq[x] += 1; } }
    let cell_rows: Vec<_> = clauses.iter().enumerate().filter_map(|(i, c)| c.iter().all(|&x| freq[x] > 1).then_some(i)).collect();
    if cell_rows.len() != n_cells { return (Err("cell incidence inference failed".into()), 0); }
    let mut member = HashMap::<usize, (usize, usize)>::new();
    let mut is_cell = vec![false; clauses.len()];
    for (cell, &ri) in cell_rows.iter().enumerate() {
        is_cell[ri] = true;
        for (color, &x) in clauses[ri].iter().enumerate() {
            if member.insert(x, (cell, color)).is_some() { return (Err("overlapping cell clauses".into()), 0); }
        }
    }
    let mut adj = vec![BTreeSet::new(); n_cells];
    for (ri, c) in clauses.iter().enumerate() {
        if is_cell[ri] { continue; }
        let hits: Vec<_> = c.iter().filter_map(|x| member.get(x).copied()).collect();
        if hits.len() != 2 || hits[0].0 == hits[1].0 || hits[0].1 != hits[1].1
            || c.iter().any(|x| !member.contains_key(x) && freq[*x] != 1) {
            return (Err(format!("non-cell clause {ri} violates link incidence")), 0);
        }
        adj[hits[0].0].insert(hits[1].0); adj[hits[1].0].insert(hits[0].0);
    }
    let mut alive = vec![true; n_cells];
    let mut steps = Vec::new();
    let mut remaining = n_cells;
    while remaining > 0 {
        let mut dom = None;
        'find: for u in 0..n_cells { if alive[u] { for v in 0..n_cells {
            if alive[v] && u != v && !adj[u].contains(&v) && adj[u].is_subset(&adj[v]) { dom = Some((u, v)); break 'find; }
        }}}
        if let Some((u, v)) = dom {
            let nb: Vec<_> = adj[u].iter().copied().collect();
            for w in nb { adj[w].remove(&u); }
            adj[u].clear(); alive[u] = false; remaining -= 1; steps.push(Step::Dom(u, v)); continue;
        }
        if let Some(u) = (0..n_cells).find(|&u| alive[u] && adj[u].len() <= 2) {
            let nb: Vec<_> = adj[u].iter().copied().collect();
            for &w in &nb { adj[w].remove(&u); }
            adj[u].clear(); alive[u] = false; remaining -= 1; steps.push(Step::Low(u, nb)); continue;
        }
        match brooks_block(&adj, &alive) {
            Ok(block) => { steps.push(Step::Brooks(block)); break; }
            Err(e) => return (Err(e), steps.len()),
        }
    }
    let count = steps.len();
    let mut colors = vec![usize::MAX; n_cells];
    for step in steps.into_iter().rev() {
        match step {
            Step::Dom(u, v) => colors[u] = colors[v],
            Step::Low(u, nb) => {
                let used: BTreeSet<_> = nb.iter().map(|&w| colors[w]).collect();
                colors[u] = (0..3).find(|c| !used.contains(c)).unwrap();
            }
            Step::Brooks(block) => for (u, c) in block { colors[u] = c; },
        }
    }
    (Ok((cell_rows, colors)), count)
}

fn verify_cook(n: usize, edges: &[Edge], clauses: &[Clause], n_vars: usize, cell_rows: &[usize], colors: &[usize]) -> bool {
    let mut z = vec![0i32; n_vars];
    for (v, &c) in colors.iter().enumerate() { z[3 * v + c] = 1; }
    let cell: BTreeSet<_> = cell_rows.iter().copied().collect();
    for (ri, c) in clauses.iter().enumerate() {
        if cell.contains(&ri) { continue; }
        let s = c.iter().copied().find(|&x| x >= 3 * n).expect("edge clause lacks slack variable");
        z[s] = md(1 - c.iter().filter(|&&x| x != s).map(|&x| z[x]).sum::<i32>());
    }
    let ae_z = clauses.iter().all(|c| md(z[c[0]] + z[c[1]] + z[c[2]]) == 1);
    let values: BTreeSet<_> = z.into_iter().collect();
    let two_value = values.len() <= 2;
    let proper = edges.iter().all(|&(u, v)| colors[u] != colors[v]);
    ae_z && two_value && proper
}

fn main() {
    const SAMPLES: usize = 200;
    const VERTICES: usize = 48;
    const BASE_SEED: u64 = 0x4f32_5a17_2026_1205;
    let families: [(&str, fn(usize, u64) -> Vec<Edge>, u64); 6] = [
        ("2-degenerate", two_degenerate, 0x1020_3040_5060_7001),
        ("random 3-regular", |n, s| regular(n + n % 2, 3, s), 0x1020_3040_5060_7002),
        ("random 4-regular", |n, s| regular(n + n % 2, 4, s), 0x1020_3040_5060_7003),
        ("planar triangulations (octahedral stack)", planar_stacked, 0x1020_3040_5060_7004),
        ("series-parallel", series_parallel, 0x1020_3040_5060_7005),
        ("treewidth <=3", treewidth_three, 0x1020_3040_5060_7006),
    ];
    println!("family | N | reducible-fraction | mean steps");
    for (name, make, family_seed) in families {
        let mut reducible = 0usize;
        let mut total_steps = 0usize;
        for sample in 0..SAMPLES {
            let seed = BASE_SEED ^ family_seed ^ (sample as u64).wrapping_mul(0x9e37_79b9_7f4a_7c15);
            let edges = make(VERTICES, seed);
            let (clauses, n_vars) = encode(VERTICES, &edges);
            let (result, steps) = decode(&clauses, n_vars, VERTICES);
            total_steps += steps;
            match result {
                Ok((cell_rows, colors)) => {
                    assert!(verify_cook(VERTICES, &edges, &clauses, n_vars, &cell_rows, &colors),
                        "REDUCIBLE cert failed verify_cook: family={name}, sample={sample}, seed={seed:#x}");
                    reducible += 1;
                }
                Err(_) => {}
            }
        }
        println!("{name} | {SAMPLES} | {:.3} | {:.2}", reducible as f64 / SAMPLES as f64, total_steps as f64 / SAMPLES as f64);
    }
}
