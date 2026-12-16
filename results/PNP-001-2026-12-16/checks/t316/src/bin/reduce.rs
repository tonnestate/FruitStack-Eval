// reduce.rs — CONSTRUCTIVE certificate reconstruction by recursive graph reduction + backward lifting
// (owner directive 2026-12-05: distinguish forced equality from constructive equality).
// NOT forced-information extraction. Two reversible reduction operators, each with an explicit lift:
//   (DOM) domination fold: nonadjacent u,v with N(u) ⊆ N(v)  =>  remove u; lift c(u):=c(v).
//         valid: c(v) avoids N(v) ⊇ N(u), and u~v is a non-edge, so c(u)=c(v) is proper. (diamond/book)
//   (LOW) degree-≤(k-1) elimination: remove u of degree ≤2; lift c(u):= a colour not used by its (≤2)
//         live neighbours (list-colouring: ≥1 of 3 colours free). backward reconstruction. (C5/C7/C9)
// If the graph reduces to empty, D(w) is an explicit poly decoder for that instance with NO enumeration,
// NO prior certificate, NO extendability oracle. The output is then checked against COOK'S ORIGINAL
// relation R: the lifted colouring must give z∈𝔽₃ with A_E z = 1 (mod 3) AND ≤2 distinct values —
// verified on the original relation, not merely its modular representation. Rust only, synthetic only.

type F3 = i32;
fn md(x: i32) -> F3 { ((x % 3) + 3) % 3 }

fn encode(vv: usize, edges: &[(usize, usize)]) -> (Vec<[usize; 3]>, usize) {
    let n = 3 * vv + 3 * edges.len();
    let mut cls = Vec::new();
    for v in 0..vv { cls.push([3 * v, 3 * v + 1, 3 * v + 2]); }
    for (e, &(u, w)) in edges.iter().enumerate() {
        for c in 0..3 { cls.push([3 * u + c, 3 * w + c, 3 * vv + 3 * e + c]); }
    }
    (cls, n)
}

enum Step { Dom(usize, usize), Low(usize, Vec<usize>) } // (u,v) fold ; (u, live-neighbours snapshot)

// constructive 3-colouring by reduction; returns Some(colouring) or None if the rule set stalls.
fn decode(vv: usize, edges: &[(usize, usize)]) -> (Option<Vec<usize>>, usize) {
    let mut adj = vec![std::collections::BTreeSet::<usize>::new(); vv];
    for &(u, w) in edges { adj[u].insert(w); adj[w].insert(u); }
    let mut alive = vec![true; vv];
    let mut steps: Vec<Step> = Vec::new();
    let mut remaining = vv;
    'outer: while remaining > 0 {
        // DOM: nonadjacent u,v, N(u) ⊆ N(v)  (live neighbours)
        for u in 0..vv { if !alive[u] { continue; }
            for v in 0..vv { if !alive[v] || v == u || adj[u].contains(&v) { continue; }
                if adj[u].is_subset(&adj[v]) {
                    steps.push(Step::Dom(u, v));
                    let nu: Vec<usize> = adj[u].iter().copied().collect();
                    for w in nu { adj[w].remove(&u); adj[u].remove(&w); }
                    alive[u] = false; remaining -= 1; continue 'outer;
                }
            }
        }
        // LOW: degree ≤ 2
        for u in 0..vv { if alive[u] && adj[u].len() <= 2 {
            let nb: Vec<usize> = adj[u].iter().copied().collect();
            steps.push(Step::Low(u, nb.clone()));
            for w in &nb { adj[*w].remove(&u); }
            adj[u].clear(); alive[u] = false; remaining -= 1; continue 'outer;
        } }
        // no rule applies and graph nonempty -> stall
        return (None, remaining);
    }
    // backward lift
    let mut col = vec![usize::MAX; vv];
    for step in steps.into_iter().rev() {
        match step {
            Step::Dom(u, v) => col[u] = col[v],
            Step::Low(u, nb) => {
                let used: std::collections::BTreeSet<usize> = nb.iter().filter(|&&w| col[w] != usize::MAX).map(|&w| col[w]).collect();
                col[u] = (0..3).find(|c| !used.contains(c)).unwrap();
            }
        }
    }
    (Some(col), 0)
}

// verify against COOK's original relation: build z, require A_E z = 1 mod 3 and ≤2 distinct values.
fn verify_cook(vv: usize, edges: &[(usize, usize)], col: &[usize]) -> (bool, bool, bool) {
    // proper colouring on original edges?
    let proper = edges.iter().all(|&(u, w)| col[u] != col[w]);
    let (cls, n) = encode(vv, edges);
    let mut z = vec![0 as F3; n];
    for v in 0..vv { z[3 * v + col[v]] = 1; }
    for (e, &(u, w)) in edges.iter().enumerate() {
        for c in 0..3 { // slack y = 1 - x_{u,c} - x_{v,c}
            z[3 * vv + 3 * e + c] = md(1 - z[3 * u + c] - z[3 * w + c]);
        }
    }
    let sat = cls.iter().all(|cl| md(cl.iter().map(|&i| z[i]).sum::<F3>()) == 1);
    let mut vals = [false; 3]; for &x in &z { vals[x as usize] = true; }
    let two_value = vals.iter().filter(|&&b| b).count() <= 2;
    (proper, sat, two_value)
}

fn main() {
    println!("=== constructive reduction+lift decoder (DOM fold + LOW degree-2 elim), verified vs Cook's R ===");
    let graphs: Vec<(&str, usize, Vec<(usize, usize)>)> = vec![
        ("diamond K4-e", 4, vec![(0, 1), (0, 2), (1, 2), (1, 3), (2, 3)]),
        ("book B2",      4, vec![(0, 1), (0, 2), (1, 2), (0, 3), (1, 3)]),
        ("C5",  5, vec![(0,1),(1,2),(2,3),(3,4),(4,0)]),
        ("C7",  7, vec![(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,0)]),
        ("C9",  9, vec![(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,0)]),
        ("Petersen (3-reg, min-deg 3)", 10, vec![(0,1),(1,2),(2,3),(3,4),(4,0),(0,5),(1,6),(2,7),(3,8),(4,9),(5,7),(7,9),(9,6),(6,8),(8,5)]),
        ("K4 (not 3-colourable)", 4, vec![(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]),
    ];
    for (name, vv, edges) in graphs {
        let (res, rem) = decode(vv, &edges);
        match res {
            Some(col) => {
                let (proper, sat, two) = verify_cook(vv, &edges, &col);
                println!("{name}: DECODED col={:?}  proper={proper}  Cook_Az=1={sat}  ≤2-value={two}  => VALID_CERT={}",
                         col, proper && sat && two);
            }
            None => println!("{name}: STALLED with {rem} vertices (rule set needs branching here — min-degree ≥3, no DOM pair)"),
        }
    }
    println!("\nReading: VALID_CERT=true => D(w) constructively produced a certificate satisfying Cook's ORIGINAL");
    println!("relation with no enumeration/oracle. odd cycles solved by LOW (degree-2) backward lift; diamond/book by");
    println!("DOM fold. STALL on min-degree-≥3 (Petersen) marks the boundary of THIS operator set -> the generalization");
    println!("target: which recursive contractions on the 1-in-3 hypergraph extend the reducible class (per Cook).");
}
