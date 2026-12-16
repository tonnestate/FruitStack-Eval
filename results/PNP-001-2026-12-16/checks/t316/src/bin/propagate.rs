// propagate.rs — measure how far a POLY inference closure reconstructs a certificate without search
// (owner directive 2026-12-04: characterise the second implication type beyond twins).
// Reconstruction of a <=2-value cert == solving positive 1-in-3-SAT on the encoding clauses (Boolean
// image phi=z-t is translate-invariant: phi_a+phi_b+phi_c = 1 mod 3 == exactly-one). The closure uses
// three POLY rules only, to a fixpoint — NO branching, NO enumeration, NO extendability oracle:
//   (R1) 1-in-3 unit propagation: a true var falsifies its clause-mates; two false + one unknown forces true.
//   (R2) twin equality: non-adjacent false twins with a clique-(k-1) shared nbhd share every colour var.
//   (R3) one symmetry-break seed: vertex 0 gets colour 0 (colour classes are symmetric -> WLOG, poly).
// Output: fraction of variables fixed by the closure, consistency, and whether the instance is FULLY
// decided (poly-solved) or STALLS (needs search). Stall on a 3-colourable instance = a genuinely
// non-unit-propagable global implication (the obstruction candidate). Rust only, synthetic only. No P=NP claim.

type F3 = i32;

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

// union-find for twin equalities (per colour: vertex colour vars 3u+c and 3v+c merged)
fn find(p: &mut Vec<usize>, x: usize) -> usize { if p[x] != x { let r = find(p, p[x]); p[x] = r; } p[x] }
fn union(p: &mut Vec<usize>, a: usize, b: usize) { let (ra, rb) = (find(p, a), find(p, b)); if ra != rb { p[ra] = rb; } }

fn twin_pairs(vv: usize, a: &[Vec<bool>]) -> Vec<(usize, usize)> {
    let mut out = Vec::new();
    for u in 0..vv { for v in (u + 1)..vv {
        if a[u][v] { continue; }
        let nu: Vec<usize> = (0..vv).filter(|&w| a[u][w]).collect();
        let nv: Vec<usize> = (0..vv).filter(|&w| a[v][w]).collect();
        if nu != nv || nu.is_empty() { continue; }
        let clique = nu.iter().enumerate().any(|(i, &x)| nu[i + 1..].iter().any(|&y| a[x][y]));
        if clique { out.push((u, v)); }
    } }
    out
}

fn main() {
    println!("=== poly inference closure (1-in-3 unit prop + twin equality + 1 seed), NO search ===");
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
        // equality classes from twins (R2)
        let mut parent: Vec<usize> = (0..n).collect();
        for (u, v) in twin_pairs(vv, &a) { for c in 0..3 { union(&mut parent, 3 * u + c, 3 * v + c); } }
        // assignment keyed by class representative
        let mut val: Vec<Option<bool>> = vec![None; n];
        let mut consistent = true;
        let set = |val: &mut Vec<Option<bool>>, parent: &mut Vec<usize>, i: usize, b: bool, ok: &mut bool| {
            let r = find(parent, i);
            match val[r] { Some(x) if x != b => *ok = false, None => val[r] = Some(b), _ => {} }
        };
        // R3 seed: vertex 0 colour 0 true
        set(&mut val, &mut parent, 0, true, &mut consistent);
        // fixpoint of R1 (unit prop) using class reps
        let mut changed = true;
        while changed && consistent {
            changed = false;
            for cl in &cls {
                let v: Vec<Option<bool>> = cl.iter().map(|&i| val[find(&mut parent, i)]).collect();
                let trues = v.iter().filter(|&&x| x == Some(true)).count();
                let falses = v.iter().filter(|&&x| x == Some(false)).count();
                if trues > 1 || (falses == 3) { consistent = false; break; }
                if trues == 1 && falses < 2 { // force the other unknowns false
                    for (k, &i) in cl.iter().enumerate() { if v[k].is_none() { set(&mut val, &mut parent, i, false, &mut consistent); changed = true; } }
                } else if falses == 2 && trues == 0 { // force the single unknown true
                    for (k, &i) in cl.iter().enumerate() { if v[k].is_none() { set(&mut val, &mut parent, i, true, &mut consistent); changed = true; } }
                }
            }
        }
        // count fixed variables (over classes, projected to all n vars)
        let fixed = (0..n).filter(|&i| val[find(&mut parent, i)].is_some()).count();
        let decided = fixed == n && consistent;
        // sanity: does the vertex-colour part assign exactly one colour per vertex where decided?
        let mut proper = consistent;
        for v in 0..vv {
            let cols: Vec<Option<bool>> = (0..3).map(|c| val[find(&mut parent, 3 * v + c)]).collect();
            if cols.iter().filter(|&&x| x == Some(true)).count() > 1 { proper = false; }
        }
        println!("{name}: n={n}  fixed_by_closure={fixed}/{n} ({:.0}%)  consistent={consistent}  FULLY_DECIDED={decided}  proper_so_far={proper}",
                 100.0 * fixed as f64 / n as f64);
        let _ = F3::default;
    }
    println!("\nReading: FULLY_DECIDED=true => the poly closure reconstructs a certificate with NO search for that");
    println!("instance (twin+unit-prop suffice). A 3-colourable instance with FULLY_DECIDED=false but consistent=true");
    println!("STALLS: the closure fixes a prefix then halts with unknowns and no unit/twin firing -> the remaining");
    println!("forced structure is a global implication NOT captured by 1-in-3 unit propagation or twins. That stall");
    println!("point is the obstruction candidate and the target for the next poly rule (parity/Gaussian over F2, cycle).");
}
