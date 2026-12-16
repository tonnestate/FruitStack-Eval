use std::collections::{BTreeSet, HashMap};

type Clause = [usize; 3];
type F3 = i32;

fn md(x: i32) -> F3 { ((x % 3) + 3) % 3 }

fn encode(vv: usize, edges: &[(usize, usize)]) -> (Vec<Clause>, usize) {
    let n = 3 * vv + 3 * edges.len();
    let mut clauses = Vec::new();
    for v in 0..vv { clauses.push([3 * v, 3 * v + 1, 3 * v + 2]); }
    for (e, &(u, w)) in edges.iter().enumerate() {
        for c in 0..3 { clauses.push([3 * u + c, 3 * w + c, 3 * vv + 3 * e + c]); }
    }
    (clauses, n)
}

#[derive(Clone)]
enum Step { Dom(usize, usize), Low(usize, Vec<usize>), Brooks(Vec<(usize, usize)>) }

fn brooks_block(adj: &[BTreeSet<usize>], alive: &[bool]) -> Result<Vec<(usize, usize)>, String> {
    let live: Vec<_> = (0..alive.len()).filter(|&u| alive[u]).collect();
    if live.iter().any(|&u| adj[u].len() > 3) { return Err("STALL: Brooks requires maximum link-degree <=3".into()); }
    if live.iter().any(|&u| adj[u].len() != 3) { return Err("STALL: residual after LOW is not 3-regular".into()); }
    if live.len() == 4 && live.iter().all(|&u| adj[u].iter().filter(|v| alive[**v]).count() == 3) {
        return Err("STALL: residual is K4".into());
    }
    let connected_without = |a: usize, b: usize| {
        let start = live.iter().copied().find(|&u| u != a && u != b).unwrap();
        let mut seen = vec![false; alive.len()];
        seen[start] = true;
        let mut queue = vec![start];
        let mut i = 0;
        while i < queue.len() {
            let u = queue[i]; i += 1;
            for &w in &adj[u] {
                if alive[w] && w != a && w != b && !seen[w] { seen[w] = true; queue.push(w); }
            }
        }
        live.iter().all(|&u| u == a || u == b || seen[u])
    };
    // At most three neighbours per anchor; the first successful anchor pair is the Lovasz witness.
    for &v in &live {
        let nb: Vec<_> = adj[v].iter().copied().filter(|&u| alive[u]).collect();
        for i in 0..nb.len() { for j in i + 1..nb.len() {
            let (a, b) = (nb[i], nb[j]);
            if adj[a].contains(&b) || !connected_without(a, b) { continue; }
            let mut order = vec![v];
            let mut seen = vec![false; alive.len()];
            seen[v] = true;
            let mut q = vec![v];
            let mut k = 0;
            while k < q.len() {
                let u = q[k]; k += 1;
                for &w in &adj[u] {
                    if alive[w] && w != a && w != b && !seen[w] { seen[w] = true; q.push(w); order.push(w); }
                }
            }
            if order.len() + 2 != live.len() { continue; }
            order.retain(|&u| u != v);
            order.push(v); // v is coloured last; its two anchors already have colour 1.
            let mut color = vec![usize::MAX; alive.len()];
            color[a] = 1; color[b] = 1;
            for u in order {
                let used: BTreeSet<_> = adj[u].iter().filter(|&&w| alive[w] && color[w] != usize::MAX).map(|&w| color[w]).collect();
                color[u] = (0..3).find(|c| !used.contains(c)).ok_or_else(|| format!("STALL: Brooks greedy lift failed at cell {u}"))?;
            }
            let mut block = vec![(a, 1), (b, 1)];
            block.extend(live.iter().filter(|&&u| u != a && u != b).map(|&u| (u, color[u])));
            return Ok(block);
        }}
    }
    Err("STALL: no Lovasz anchor pair found".into())
}

// Infer exact-one cells and same-member mutex links from clause-variable incidence.
fn incidence_reduction(clauses: &[Clause], n: usize) -> Result<(Vec<usize>, Vec<usize>), String> {
    let mut freq = vec![0usize; n];
    for clause in clauses { for &x in clause { freq[x] += 1; } }
    let cell_rows: Vec<usize> = clauses.iter().enumerate()
        .filter_map(|(i, c)| c.iter().all(|&x| freq[x] > 1).then_some(i)).collect();
    if cell_rows.is_empty() { return Err("STALL: no cell clauses detected".into()); }

    let mut member = HashMap::<usize, (usize, usize)>::new();
    let mut cell_clause = vec![false; clauses.len()];
    for (cell, &ri) in cell_rows.iter().enumerate() {
        cell_clause[ri] = true;
        for (color, &x) in clauses[ri].iter().enumerate() {
            if member.insert(x, (cell, color)).is_some() {
                return Err("STALL: inferred cell clauses overlap".into());
            }
        }
    }

    let mut adj = vec![BTreeSet::<usize>::new(); cell_rows.len()];
    for (ri, clause) in clauses.iter().enumerate() {
        if cell_clause[ri] { continue; }
        let hits: Vec<_> = clause.iter().filter_map(|x| member.get(x).copied()).collect();
        if hits.len() != 2 || hits[0].0 == hits[1].0 || hits[0].1 != hits[1].1
            || clause.iter().any(|x| !member.contains_key(x) && freq[*x] != 1)
        {
            return Err(format!("STALL: clause {ri} is neither a cell nor an inferred mutex link"));
        }
        adj[hits[0].0].insert(hits[1].0);
        adj[hits[1].0].insert(hits[0].0);
    }

    let mut alive = vec![true; cell_rows.len()];
    let mut steps = Vec::new();
    let mut remaining = cell_rows.len();
    let mut residual = false;
    while remaining > 0 {
        let mut dom = None;
        'find_dom: for u in 0..cell_rows.len() {
            if !alive[u] { continue; }
            for v in 0..cell_rows.len() {
                if alive[v] && u != v && !adj[u].contains(&v) && adj[u].is_subset(&adj[v]) {
                    dom = Some((u, v));
                    break 'find_dom;
                }
            }
        }
        if let Some((u, v)) = dom {
            let neighbors: Vec<_> = adj[u].iter().copied().collect();
            for w in neighbors { adj[w].remove(&u); }
            adj[u].clear(); alive[u] = false; remaining -= 1;
            steps.push(Step::Dom(u, v));
            continue;
        }
        if let Some(u) = (0..cell_rows.len()).find(|&u| alive[u] && adj[u].len() <= 2) {
            let neighbors: Vec<_> = adj[u].iter().copied().collect();
            for &w in &neighbors { adj[w].remove(&u); }
            adj[u].clear(); alive[u] = false; remaining -= 1;
            steps.push(Step::Low(u, neighbors));
            continue;
        }
        residual = true;
        break;
    }

    let mut colors = vec![usize::MAX; cell_rows.len()];
    if residual {
        let block = brooks_block(&adj, &alive)?;
        for &(u, c) in &block { colors[u] = c; }
        steps.push(Step::Brooks(block));
    }
    for step in steps.into_iter().rev() {
        match step {
            Step::Dom(u, v) => colors[u] = colors[v],
            Step::Low(u, neighbors) => {
                let used: BTreeSet<_> = neighbors.iter().map(|&w| colors[w]).collect();
                colors[u] = (0..3).find(|c| !used.contains(c))
                    .ok_or_else(|| format!("STALL: no LOW color available for cell {u}"))?;
            }
            Step::Brooks(block) => for (u, c) in block { colors[u] = c; },
        }
    }
    Ok((cell_rows, colors))
}

fn certificate(clauses: &[Clause], n: usize, cell_rows: &[usize], colors: &[usize]) -> Vec<F3> {
    let mut z = vec![0; n];
    for (cell, &ri) in cell_rows.iter().enumerate() { z[clauses[ri][colors[cell]]] = 1; }
    // Solve every non-cell clause's unique slack from its two one-hot cell members.
    for (ri, clause) in clauses.iter().enumerate() {
        if cell_rows.contains(&ri) { continue; }
        let slack = clause.iter().copied().find(|&x| cell_rows.iter().all(|&cr| !clauses[cr].contains(&x)));
        if let Some(s) = slack {
            let others: i32 = clause.iter().filter(|&&x| x != s).map(|&x| z[x]).sum();
            z[s] = md(1 - others);
        }
    }
    z
}

// Independent verifier over the untouched original relation and full certificate.
fn verify(clauses: &[Clause], z: &[F3]) -> bool {
    clauses.iter().all(|c| md(z[c[0]] + z[c[1]] + z[c[2]]) == 1)
        && z.iter().copied().collect::<BTreeSet<_>>().len() <= 2
}

fn cycle(n: usize) -> Vec<(usize, usize)> { (0..n).map(|i| (i, (i + 1) % n)).collect() }

fn main() {
    let cases: Vec<(&str, usize, Vec<(usize, usize)>)> = vec![
        ("diamond", 4, vec![(0,1),(0,2),(1,2),(1,3),(2,3)]),
        ("book", 4, vec![(0,1),(0,2),(1,2),(0,3),(1,3)]),
        ("C5", 5, cycle(5)), ("C7", 7, cycle(7)), ("C9", 9, cycle(9)),
        ("K4", 4, vec![(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]),
        ("Petersen", 10, vec![(0,1),(1,2),(2,3),(3,4),(4,0),(0,5),(1,6),(2,7),(3,8),(4,9),(5,7),(7,9),(9,6),(6,8),(8,5)]),
        ("cube", 8, vec![(0,1),(0,3),(0,4),(1,2),(1,5),(2,3),(2,6),(3,7),(4,5),(4,7),(5,6),(6,7)]),
    ];
    println!("Cell-level incidence reductions (F3)");
    println!("DOM: nonadjacent cells u,v with linkNeighbourhood(u) ⊆ linkNeighbourhood(v); lift value(u)=value(v).");
    println!("LOW: remove a cell of link-degree ≤2; lift with a one-hot value unused by its removal-time neighbours.");
    for (name, vv, edges) in cases {
        let (clauses, n) = encode(vv, &edges);
        match incidence_reduction(&clauses, n) {
            Ok((cells, colors)) => {
                let z = certificate(&clauses, n, &cells, &colors);
                let pass = verify(&clauses, &z);
                println!("{name}: {} colors={colors:?} cert={z:?}", if pass { "PASS" } else { "FAIL" });
            }
            Err(reason) => println!("{name}: {reason}"),
        }
    }
}
