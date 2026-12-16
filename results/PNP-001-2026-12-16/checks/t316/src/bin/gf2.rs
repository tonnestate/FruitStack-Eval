// gf2.rs — does adding the F2-parity/Gaussian layer close the stall? (owner directive 2026-12-04).
// Poly closure to a fixpoint, NO search/enumeration/oracle:
//   (R1) 1-in-3 unit propagation; (R2) twin equalities (union-find); (R3) seed vertex0=colour0;
//   (R4) F2-GAUSSIAN: exactly-one => parity x_a⊕x_b⊕x_c=1 (LINEAR over F2). Solve {parity} ∪ {current
//        Boolean fixes} by F2 Gaussian elimination; any variable forced to a constant (a reduced row
//        with a single variable) becomes a new fix. Iterate R1/R4 to a joint fixpoint.
// Measures whether {unit-prop, twin, F2-Gaussian} fully reconstructs. The F2 parity is a RELAXATION of
// exactly-one (it also admits all-three-true), so a full F2-decided assignment must be re-checked for
// genuine at-most-one; we report proper_coloring on the vertex vars. Rust only, synthetic only. No P=NP claim.

fn encode(vv: usize, edges: &[(usize, usize)]) -> (Vec<[usize; 3]>, usize) {
    let n = 3 * vv + 3 * edges.len();
    let mut cls = Vec::new();
    for v in 0..vv { cls.push([3 * v, 3 * v + 1, 3 * v + 2]); }
    for (e, &(u, w)) in edges.iter().enumerate() {
        for c in 0..3 { cls.push([3 * u + c, 3 * w + c, 3 * vv + 3 * e + c]); }
    }
    (cls, n)
}
fn adj(vv: usize, edges: &[(usize, usize)]) -> Vec<Vec<bool>> {
    let mut a = vec![vec![false; vv]; vv];
    for &(u, w) in edges { a[u][w] = true; a[w][u] = true; }
    a
}
fn find(p: &mut Vec<usize>, x: usize) -> usize { if p[x] != x { let r = find(p, p[x]); p[x] = r; } p[x] }
fn union(p: &mut Vec<usize>, a: usize, b: usize) { let (ra, rb) = (find(p, a), find(p, b)); if ra != rb { p[ra] = rb; } }
fn twin_pairs(vv: usize, a: &[Vec<bool>]) -> Vec<(usize, usize)> {
    let mut out = Vec::new();
    for u in 0..vv { for v in (u + 1)..vv {
        if a[u][v] { continue; }
        let nu: Vec<usize> = (0..vv).filter(|&w| a[u][w]).collect();
        let nv: Vec<usize> = (0..vv).filter(|&w| a[v][w]).collect();
        if nu != nv || nu.is_empty() { continue; }
        if nu.iter().enumerate().any(|(i, &x)| nu[i + 1..].iter().any(|&y| a[x][y])) { out.push((u, v)); }
    } }
    out
}

// F2 Gaussian: equations as Vec<u8> length n+1 (cols 0..n = vars, col n = RHS). Returns forced (var,val)
// pairs where a reduced row isolates a single variable. Operates on class representatives already applied.
fn f2_forced(rows: &mut Vec<Vec<u8>>, n: usize) -> Vec<(usize, u8)> {
    let m = rows.len();
    let (mut rank, mut col) = (0usize, 0usize);
    while col < n && rank < m {
        let mut piv = None;
        for r in rank..m { if rows[r][col] == 1 { piv = Some(r); break; } }
        if let Some(pr) = piv {
            rows.swap(rank, pr);
            for r in 0..m { if r != rank && rows[r][col] == 1 { for k in 0..=n { rows[r][k] ^= rows[rank][k]; } } }
            rank += 1;
        }
        col += 1;
    }
    let mut forced = Vec::new();
    for r in 0..m {
        let ones: Vec<usize> = (0..n).filter(|&k| rows[r][k] == 1).collect();
        if ones.len() == 1 { forced.push((ones[0], rows[r][n])); }
        // ones.len()==0 && RHS==1 => inconsistent; caller detects via unit-prop too
    }
    forced
}

fn main() {
    println!("=== closure + F2-parity Gaussian (R1 unit, R2 twin, R3 seed, R4 F2) — NO search ===");
    let graphs: Vec<(&str, usize, Vec<(usize, usize)>)> = vec![
        ("diamond K4-e", 4, vec![(0, 1), (0, 2), (1, 2), (1, 3), (2, 3)]),
        ("book B2",      4, vec![(0, 1), (0, 2), (1, 2), (0, 3), (1, 3)]),
        ("C5 odd cycle", 5, vec![(0, 1), (1, 2), (2, 3), (3, 4), (4, 0)]),
        ("C7 odd cycle", 7, vec![(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,0)]),
        ("C9 odd cycle", 9, vec![(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,0)]),
    ];
    for (name, vv, edges) in graphs {
        let (cls, n) = encode(vv, &edges);
        let a = adj(vv, &edges);
        let mut parent: Vec<usize> = (0..n).collect();
        for (u, v) in twin_pairs(vv, &a) { for c in 0..3 { union(&mut parent, 3 * u + c, 3 * v + c); } }
        let mut val: Vec<Option<u8>> = vec![None; n];
        let mut consistent = true;
        macro_rules! set { ($i:expr,$b:expr) => {{
            let r = find(&mut parent, $i);
            match val[r] { Some(x) if x != $b => consistent = false, None => val[r] = Some($b), _ => {} }
        }}; }
        set!(0, 1u8); // R3 seed
        let mut changed = true;
        while changed && consistent {
            changed = false;
            // R1: 1-in-3 unit prop
            for cl in &cls {
                let v: Vec<Option<u8>> = cl.iter().map(|&i| val[find(&mut parent, i)]).collect();
                let trues = v.iter().filter(|&&x| x == Some(1)).count();
                let falses = v.iter().filter(|&&x| x == Some(0)).count();
                if trues > 1 || falses == 3 { consistent = false; break; }
                if trues == 1 && falses < 2 { for (k, &i) in cl.iter().enumerate() { if v[k].is_none() { set!(i, 0u8); changed = true; } } }
                else if falses == 2 && trues == 0 { for (k, &i) in cl.iter().enumerate() { if v[k].is_none() { set!(i, 1u8); changed = true; } } }
            }
            if !consistent { break; }
            // R4: F2-parity Gaussian on class reps
            // map class reps to compact column indices
            let reps: Vec<usize> = (0..n).map(|i| find(&mut parent, i)).collect();
            let mut colidx = std::collections::BTreeMap::new();
            for &r in &reps { let c = colidx.len(); colidx.entry(r).or_insert(c); }
            let nc = colidx.len();
            let mut rows: Vec<Vec<u8>> = Vec::new();
            for cl in &cls { // parity: x_a⊕x_b⊕x_c = 1
                let mut row = vec![0u8; nc + 1];
                for &i in cl { row[colidx[&find(&mut parent, i)]] ^= 1; }
                row[nc] = 1; rows.push(row);
            }
            for i in 0..n { if let Some(b) = val[find(&mut parent, i)] { // current fixes
                let mut row = vec![0u8; nc + 1]; row[colidx[&find(&mut parent, i)]] = 1; row[nc] = b; rows.push(row);
            } }
            let forced = f2_forced(&mut rows, nc);
            // translate forced compact-col back to a representative var and set it
            let inv: std::collections::BTreeMap<usize, usize> = colidx.iter().map(|(&r, &c)| (c, r)).collect();
            for (c, b) in forced { if let Some(&r) = inv.get(&c) { if val[r].is_none() { val[r] = Some(b); changed = true; } else if val[r] != Some(b) { consistent = false; } } }
        }
        let fixed = (0..n).filter(|&i| val[find(&mut parent, i)].is_some()).count();
        let decided = fixed == n && consistent;
        let mut proper = consistent;
        for v in 0..vv {
            let t = (0..3).filter(|&c| val[find(&mut parent, 3 * v + c)] == Some(1)).count();
            if t > 1 { proper = false; }
            if decided && t != 1 { proper = false; }
        }
        println!("{name}: n={n}  fixed={fixed}/{n} ({:.0}%)  consistent={consistent}  FULLY_DECIDED={decided}  proper_coloring={proper}",
                 100.0 * fixed as f64 / n as f64);
    }
    println!("\nReading: compare to propagate.rs (no F2). If FULLY_DECIDED flips to true with proper_coloring=true,");
    println!("the F2-parity layer supplies the missing odd-cycle implication and {{unit,twin,F2}} is a candidate poly");
    println!("decoder for this family (then stress on twin-free higher-treewidth instances). If it still STALLS, the");
    println!("obstruction survives linear (F2+F3) reasoning and needs a genuinely non-linear poly rule or is the real wall.");
}
