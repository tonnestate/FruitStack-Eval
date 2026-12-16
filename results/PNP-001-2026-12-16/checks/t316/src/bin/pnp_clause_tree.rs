// Exact solver for positive 1-in-3 SAT when the clause-copy interaction graph is a forest.
use std::collections::BTreeMap;

#[derive(Debug, PartialEq, Eq)]
enum ResultKind { Sat(Vec<u8>), Unsat, NonForest }

struct Edge { u: usize, v: usize, allowed: [[bool; 3]; 3] }
type Anchors = Vec<Option<(usize, usize)>>;

fn build_graph(n: usize, clauses: &[[usize; 3]]) -> (Anchors, Vec<[bool; 3]>, Vec<Edge>) {
    let m = clauses.len();
    let mut anchors = vec![None; n];
    let mut unary = vec![[true; 3]; m];
    let mut edges: Vec<Edge> = Vec::new();
    let mut lookup = BTreeMap::new();
    for (i, clause) in clauses.iter().enumerate() {
        for (p, &x) in clause.iter().enumerate() {
            if let Some((j, q)) = anchors[x] {
                if i == j {
                    for c in 0..3 { unary[i][c] &= (c == p) == (c == q); }
                } else {
                    let edge = *lookup.entry((j, i)).or_insert_with(|| {
                        edges.push(Edge { u: j, v: i, allowed: [[true; 3]; 3] });
                        edges.len() - 1
                    });
                    for a in 0..3 { for b in 0..3 {
                        edges[edge].allowed[a][b] &= (a == q) == (b == p);
                    }}
                }
            } else { anchors[x] = Some((i, p)); }
        }
    }
    (anchors, unary, edges)
}

fn solve(n: usize, clauses: &[[usize; 3]]) -> ResultKind {
    solve_with_cut(n, clauses, &[])
}

fn solve_with_cut(n: usize, clauses: &[[usize; 3]], cut: &[usize]) -> ResultKind {
    assert!(clauses.iter().flatten().all(|&x| x < n));
    let m = clauses.len();
    let mut is_cut = vec![false; m];
    for &u in cut {
        if u >= m || is_cut[u] { return ResultKind::NonForest; }
        is_cut[u] = true;
    }
    let (anchors, unary, edges) = build_graph(n, clauses);
    let mut adj = vec![Vec::new(); m];
    for (id, edge) in edges.iter().enumerate() {
        adj[edge.u].push((edge.v, id)); adj[edge.v].push((edge.u, id));
    }
    let mut parent = vec![None; m];
    let mut seen = vec![false; m];
    let mut order = Vec::with_capacity(m);
    for root in 0..m {
        if seen[root] || is_cut[root] { continue; }
        seen[root] = true;
        let mut stack = vec![root];
        while let Some(u) = stack.pop() {
            order.push(u);
            for &(v, edge) in &adj[u] {
                if is_cut[v] { continue; }
                if !seen[v] {
                    seen[v] = true; parent[v] = Some((u, edge)); stack.push(v);
                } else if parent[u].map(|(p, _)| p) != Some(v) {
                    return ResultKind::NonForest;
                }
            }
        }
    }
    let permits = |edge: &Edge, u: usize, a: usize, b: usize| {
        if edge.u == u { edge.allowed[a][b] } else { edge.allowed[b][a] }
    };
    let mut colours = vec![0; m];
    let mut digits = vec![0; cut.len()];
    loop {
        for (&u, &c) in cut.iter().zip(&digits) { colours[u] = c; }
        let mut supported = unary.clone();
        let mut possible = cut.iter().all(|&u| unary[u][colours[u]]);
        for edge in &edges {
            match (is_cut[edge.u], is_cut[edge.v]) {
                (true, true) => possible &= edge.allowed[colours[edge.u]][colours[edge.v]],
                (true, false) => for b in 0..3 { supported[edge.v][b] &= edge.allowed[colours[edge.u]][b]; },
                (false, true) => for a in 0..3 { supported[edge.u][a] &= edge.allowed[a][colours[edge.v]]; },
                (false, false) => {}
            }
        }
        for &u in order.iter().rev() {
            if let Some((p, e)) = parent[u] {
                for a in 0..3 {
                    supported[p][a] &= (0..3).any(|b| supported[u][b] && permits(&edges[e], p, a, b));
                }
            }
        }
        for &u in &order {
            let colour = (0..3).find(|&c| supported[u][c] && match parent[u] {
                None => true,
                Some((p, e)) => permits(&edges[e], p, colours[p], c),
            });
            if let Some(c) = colour { colours[u] = c; } else { possible = false; break; }
        }
        if possible {
            let mut witness = vec![0; n];
            for (x, anchor) in anchors.iter().enumerate() {
                if let Some((i, p)) = anchor { witness[x] = u8::from(colours[*i] == *p); }
            }
            assert!(clauses.iter().all(|c| c.iter().map(|&x| usize::from(witness[x])).sum::<usize>() == 1));
            return ResultKind::Sat(witness);
        }
        let mut i = 0;
        while i < digits.len() && digits[i] == 2 { digits[i] = 0; i += 1; }
        if i == digits.len() { return ResultKind::Unsat; }
        digits[i] += 1;
    }
}

fn biconnected(m: usize, edges: &[Edge], adj: &[Vec<(usize, usize)>]) -> Vec<Vec<usize>> {
    let mut disc = vec![0; m]; let mut low = vec![0; m];
    let mut time = 0; let mut edge_stack = Vec::new(); let mut out = Vec::new();
    let mut parent_edge = vec![None; m]; let mut next = vec![0; m];
    for root in 0..m {
        if disc[root] != 0 || adj[root].is_empty() { continue; }
        time += 1; disc[root] = time; low[root] = time;
        let mut stack = vec![root];
        while let Some(&u) = stack.last() {
            if next[u] < adj[u].len() {
                let (v, e) = adj[u][next[u]]; next[u] += 1;
                if Some(e) == parent_edge[u] { continue; }
                if disc[v] == 0 {
                    edge_stack.push(e); parent_edge[v] = Some(e);
                    time += 1; disc[v] = time; low[v] = time; stack.push(v);
                } else if disc[v] < disc[u] {
                    edge_stack.push(e); low[u] = low[u].min(disc[v]);
                }
            } else {
                stack.pop();
                if let Some(e) = parent_edge[u] {
                    let p = if edges[e].u == u { edges[e].v } else { edges[e].u };
                    low[p] = low[p].min(low[u]);
                    if low[u] >= disc[p] {
                        let mut block = Vec::new();
                        loop { let x = edge_stack.pop().unwrap(); block.push(x); if x == e { break; } }
                        out.push(block);
                    }
                }
            }
        }
    }
    out
}

struct Block { vertices: Vec<usize>, edges: Vec<Edge>, adj: Vec<Vec<(usize, usize)>> }

fn solve_block(block: &Block, unary: &[[bool; 3]]) -> Option<Vec<usize>> {
    let size = block.vertices.len();
    let mut seen = vec![false; size]; let mut tree_edge = vec![false; block.edges.len()];
    for root in 0..size {
        if seen[root] { continue; }
        seen[root] = true; let mut stack = vec![root];
        while let Some(u) = stack.pop() {
            for &(v, e) in &block.adj[u] {
                if !seen[v] { seen[v] = true; tree_edge[e] = true; stack.push(v); }
            }
        }
    }
    let mut is_cut = vec![false; size];
    for (e, edge) in block.edges.iter().enumerate() { if !tree_edge[e] { is_cut[edge.u] = true; } }
    let cut: Vec<usize> = (0..size).filter(|&u| is_cut[u]).collect();
    let mut parent = vec![None; size]; let mut order = Vec::new();
    let mut seen = is_cut.clone();
    for root in 0..size {
        if seen[root] { continue; }
        seen[root] = true; let mut stack = vec![root];
        while let Some(u) = stack.pop() {
            order.push(u);
            for &(v, e) in &block.adj[u] {
                if !seen[v] { seen[v] = true; parent[v] = Some((u, e)); stack.push(v); }
            }
        }
    }
    let permits = |edge: &Edge, u: usize, a: usize, b: usize| {
        if edge.u == u { edge.allowed[a][b] } else { edge.allowed[b][a] }
    };
    let mut colours = vec![0; size]; let mut digits = vec![0; cut.len()];
    loop {
        for (&u, &c) in cut.iter().zip(&digits) { colours[u] = c; }
        let mut supported = unary.to_vec();
        let mut possible = cut.iter().all(|&u| unary[u][colours[u]]);
        for edge in &block.edges {
            match (is_cut[edge.u], is_cut[edge.v]) {
                (true, true) => possible &= edge.allowed[colours[edge.u]][colours[edge.v]],
                (true, false) => for b in 0..3 { supported[edge.v][b] &= edge.allowed[colours[edge.u]][b]; },
                (false, true) => for a in 0..3 { supported[edge.u][a] &= edge.allowed[a][colours[edge.v]]; },
                _ => {}
            }
        }
        for &u in order.iter().rev() {
            if let Some((p, e)) = parent[u] {
                for a in 0..3 {
                    supported[p][a] &= (0..3).any(|b| supported[u][b] && permits(&block.edges[e], p, a, b));
                }
            }
        }
        for &u in &order {
            let colour = (0..3).find(|&c| supported[u][c] && match parent[u] {
                None => true, Some((p, e)) => permits(&block.edges[e], p, colours[p], c),
            });
            if let Some(c) = colour { colours[u] = c; } else { possible = false; break; }
        }
        if possible { return Some(colours); }
        let mut i = 0;
        while i < digits.len() && digits[i] == 2 { digits[i] = 0; i += 1; }
        if i == digits.len() { return None; }
        digits[i] += 1;
    }
}

fn solve_blocks(n: usize, clauses: &[[usize; 3]]) -> ResultKind {
    assert!(clauses.iter().flatten().all(|&x| x < n));
    let m = clauses.len(); let (anchors, unary, edges) = build_graph(n, clauses);
    let mut adj = vec![Vec::new(); m];
    for (i, e) in edges.iter().enumerate() { adj[e.u].push((e.v, i)); adj[e.v].push((e.u, i)); }
    let mut groups = biconnected(m, &edges, &adj);
    // Isolated clauses are handled by singleton blocks below.
    let mut blocks = Vec::new();
    for group in groups.drain(..) {
        let mut vertices: Vec<usize> = group.iter().flat_map(|&e| [edges[e].u, edges[e].v]).collect();
        vertices.sort_unstable(); vertices.dedup();
        let mut local_edges = Vec::new(); let mut local_adj = vec![Vec::new(); vertices.len()];
        for e in group {
            let u = vertices.binary_search(&edges[e].u).unwrap();
            let v = vertices.binary_search(&edges[e].v).unwrap();
            let id = local_edges.len();
            local_edges.push(Edge { u, v, allowed: edges[e].allowed });
            local_adj[u].push((v, id)); local_adj[v].push((u, id));
        }
        blocks.push(Block { vertices, edges: local_edges, adj: local_adj });
    }
    for u in 0..m { if adj[u].is_empty() { blocks.push(Block { vertices: vec![u], edges: vec![], adj: vec![vec![]] }); } }
    let mut incident = vec![Vec::new(); m];
    for (b, block) in blocks.iter().enumerate() { for &u in &block.vertices { incident[u].push(b); } }
    let mut seen = vec![false; blocks.len()]; let mut parent_art = vec![None; blocks.len()];
    let mut seen_art = vec![false; m]; let mut children = vec![Vec::new(); blocks.len()];
    let mut order = Vec::new();
    for root in 0..blocks.len() {
        if seen[root] { continue; }
        seen[root] = true; let mut stack = vec![root];
        while let Some(b) = stack.pop() {
            order.push(b);
            for &u in &blocks[b].vertices {
                if seen_art[u] { continue; }
                seen_art[u] = true;
                for &child in &incident[u] {
                    if !seen[child] { seen[child] = true; parent_art[child] = Some(u); children[b].push((u, child)); stack.push(child); }
                }
            }
        }
    }
    let mut states: Vec<[Option<Vec<usize>>; 3]> = vec![[None, None, None]; blocks.len()];
    for &b in order.iter().rev() {
        let block = &blocks[b];
        let mut local_unary: Vec<[bool; 3]> = block.vertices.iter().map(|&u| unary[u]).collect();
        for &(u, child) in &children[b] {
            let i = block.vertices.binary_search(&u).unwrap();
            for c in 0..3 { local_unary[i][c] &= states[child][c].is_some(); }
        }
        for c in 0..3 {
            let mut allowed = local_unary.clone();
            if let Some(u) = parent_art[b] {
                let i = block.vertices.binary_search(&u).unwrap();
                for d in 0..3 { allowed[i][d] &= c == d; }
            }
            states[b][c] = solve_block(block, &allowed);
        }
    }
    let mut colours = vec![0; m];
    for &b in &order {
        let c = parent_art[b].map_or(0, |u| colours[u]);
        let Some(local) = &states[b][c] else { return ResultKind::Unsat };
        for (i, &u) in blocks[b].vertices.iter().enumerate() { colours[u] = local[i]; }
    }
    let mut witness = vec![0; n];
    for (x, anchor) in anchors.iter().enumerate() {
        if let Some((i, p)) = anchor { witness[x] = u8::from(colours[*i] == *p); }
    }
    assert!(clauses.iter().all(|c| c.iter().map(|&x| usize::from(witness[x])).sum::<usize>() == 1));
    ResultKind::Sat(witness)
}

fn main() {
    let clauses = [[0, 1, 3], [1, 2, 4]];
    println!("forest: {:?}", solve(5, &clauses));
    println!("blocks: {:?}", solve_blocks(5, &clauses));
}

#[cfg(test)]
mod tests {
    use super::*;

    fn exists(n: usize, clauses: &[[usize; 3]]) -> bool {
        (0..(1usize << n)).any(|bits| clauses.iter().all(|row| {
            row.iter().map(|&x| (bits >> x) & 1).sum::<usize>() == 1
        }))
    }

    #[test]
    fn original_relation_exhaustive_small_instances() {
        let n = 3;
        let (mut sat, mut unsat, mut nonforest) = (0, 0, 0);
        for count in 0..=3u32 {
            for mut encoded in 0..27usize.pow(count) {
                let mut clauses = vec![];
                for _ in 0..count {
                    let mut row = [0; 3];
                    for x in &mut row { *x = encoded % n; encoded /= n; }
                    clauses.push(row);
                }
                let expected = exists(n, &clauses);
                match solve(n, &clauses) {
                    ResultKind::Sat(y) => {
                        sat += 1;
                        assert!(expected);
                        assert!(clauses.iter().all(|r| r.iter().map(|&x| y[x] as usize).sum::<usize>() == 1));
                    }
                    ResultKind::Unsat => { unsat += 1; assert!(!expected, "{clauses:?}"); }
                    ResultKind::NonForest => { nonforest += 1; }
                }
            }
        }
        assert!(sat > 0 && unsat > 0 && nonforest > 0);
        println!("sat={sat} unsat={unsat} nonforest={nonforest}");
    }

    #[test]
    fn repeated_parallel_isolated_and_cycle_cases() {
        assert_eq!(solve(1, &[[0, 0, 0]]), ResultKind::Unsat);
        assert_eq!(solve(3, &[[0, 0, 1]]), ResultKind::Sat(vec![0, 1, 0]));
        assert!(matches!(solve(3, &[[0, 1, 2], [0, 1, 2]]), ResultKind::Sat(_)));
        assert_eq!(solve(6, &[[0, 2, 3], [0, 1, 4], [1, 2, 5]]), ResultKind::NonForest);
        assert_eq!(solve(0, &[]), ResultKind::Sat(vec![]));
    }

    #[test]
    fn feedback_set_cycles_and_invalid_indices() {
        let triangle = [[0, 2, 3], [0, 1, 4], [1, 2, 5]];
        assert!(matches!(solve_with_cut(6, &triangle, &[0]), ResultKind::Sat(_)));
        assert_eq!(solve_with_cut(6, &triangle, &[]), ResultKind::NonForest);
        assert_eq!(solve_with_cut(6, &triangle, &[3]), ResultKind::NonForest);
        assert_eq!(solve_with_cut(6, &triangle, &[0, 0]), ResultKind::NonForest);
        assert_eq!(solve_with_cut(1, &[[0, 0, 0]], &[0]), ResultKind::Unsat);
    }

    #[test]
    fn feedback_set_exhaustive_small_instances() {
        let n = 3;
        for count in 0..=3u32 {
            let cut: Vec<usize> = (0..count as usize).collect();
            for mut encoded in 0..27usize.pow(count) {
                let mut clauses = vec![];
                for _ in 0..count {
                    let mut row = [0; 3];
                    for x in &mut row { *x = encoded % n; encoded /= n; }
                    clauses.push(row);
                }
                let actual = solve_with_cut(n, &clauses, &cut);
                assert_eq!(matches!(actual, ResultKind::Sat(_)), exists(n, &clauses), "{clauses:?}");
                if let ResultKind::Sat(y) = actual {
                    assert!(clauses.iter().all(|r| r.iter().map(|&x| y[x] as usize).sum::<usize>() == 1));
                }
            }
        }
    }

    #[test]
    fn feedback_set_four_variable_sample() {
        let mut state = 0x504e_505f_4355_5431u64;
        let (mut sat, mut unsat) = (0, 0);
        for _ in 0..2000 {
            let mut clauses = vec![[0; 3]; 5];
            for row in &mut clauses { for x in row {
                state = state.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407);
                *x = ((state >> 32) % 4) as usize;
            }}
            let expected = exists(4, &clauses);
            let block_answer = solve_blocks(4, &clauses);
            assert_eq!(matches!(block_answer, ResultKind::Sat(_)), expected, "block {clauses:?}");
            if let ResultKind::Sat(ref y) = block_answer {
                assert!(clauses.iter().all(|r| r.iter().map(|&x| y[x] as usize).sum::<usize>() == 1));
            }
            let actual = solve_with_cut(4, &clauses, &[0, 1, 2]);
            match actual {
                ResultKind::Sat(y) => {
                    sat += 1;
                    assert!(expected);
                    assert!(clauses.iter().all(|r| r.iter().map(|&x| y[x] as usize).sum::<usize>() == 1));
                }
                ResultKind::Unsat => { unsat += 1; assert!(!expected, "{clauses:?}"); }
                ResultKind::NonForest => panic!("two remaining vertices always form a forest"),
            }
        }
        assert!(sat > 0 && unsat > 0);
        println!("four-variable sample: sat={sat} unsat={unsat}");
    }

    #[test]
    fn block_decoder_exhaustive_and_triangle_chain() {
        for count in 0..=3u32 {
            for mut encoded in 0..27usize.pow(count) {
                let mut clauses = vec![];
                for _ in 0..count {
                    let mut row = [0; 3];
                    for x in &mut row { *x = encoded % 3; encoded /= 3; }
                    clauses.push(row);
                }
                let answer = solve_blocks(3, &clauses);
                assert_eq!(matches!(answer, ResultKind::Sat(_)), exists(3, &clauses), "{clauses:?}");
                if let ResultKind::Sat(y) = answer {
                    assert!(clauses.iter().all(|r| r.iter().map(|&x| y[x] as usize).sum::<usize>() == 1));
                }
            }
        }
        let clauses = [[0, 2, 6], [0, 1, 7], [1, 2, 8],
                       [3, 5, 6], [3, 4, 9], [4, 5, 10]];
        assert_eq!(solve(11, &clauses), ResultKind::NonForest);
        assert!(matches!(solve_blocks(11, &clauses), ResultKind::Sat(_)));
        let (_, _, edges) = build_graph(11, &clauses);
        let mut adj = vec![vec![]; clauses.len()];
        for (i, e) in edges.iter().enumerate() { adj[e.u].push((e.v, i)); adj[e.v].push((e.u, i)); }
        let groups = biconnected(clauses.len(), &edges, &adj);
        assert_eq!(groups.iter().filter(|g| g.len() == 3).count(), 2);
        assert_eq!(groups.iter().filter(|g| g.len() == 1).count(), 1);
    }

    #[test]
    fn block_decoder_long_path_uses_iterative_traversal() {
        let m = 5000;
        let clauses: Vec<[usize; 3]> = (0..m).map(|i| [i, i+1, m+1+i]).collect();
        assert!(matches!(solve_blocks(2*m+1, &clauses), ResultKind::Sat(_)));
    }

    #[test]
    fn block_decoder_high_degree_articulation() {
        let m = 5000;
        let clauses: Vec<[usize; 3]> = (0..m).map(|i| [0, 2*i+1, 2*i+2]).collect();
        assert!(matches!(solve_blocks(2*m+1, &clauses), ResultKind::Sat(_)));
    }
}
