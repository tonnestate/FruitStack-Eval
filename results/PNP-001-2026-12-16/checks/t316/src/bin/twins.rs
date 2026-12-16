// twins.rs — a STRUCTURAL implication-extractor for forced colour-equalities (owner directive 2026-12-04).
// Derives "u,v forced to the same colour" from graph structure ALONE (no certificate enumeration, no decoder
// oracle): u,v non-adjacent FALSE TWINS (N(u)=N(v)) whose common neighbourhood contains a clique of size k-1.
// Then independently VERIFIES the prediction against the enumerated <=2-value certificate set (LAB REFERENCE
// only). Also measures completeness: does twin-extraction recover the forced structure of C_k (odd cycle)?
// Synthetic only, Rust only, CMP-001 frozen. No P=NP claim.  k=3 colours throughout.

type F3 = i32;
fn md(x: i32) -> F3 { ((x % 3) + 3) % 3 }

fn solve_affine(cls: &[[usize; 3]], n: usize) -> Option<(Vec<F3>, Vec<Vec<F3>>)> {
    let m = cls.len();
    let mut a: Vec<Vec<F3>> = Vec::with_capacity(m);
    for c in cls { let mut r = vec![0 as F3; n + 1]; for &v in c { r[v] = md(r[v] + 1); } r[n] = 1; a.push(r); }
    let inv3 = |x: F3| if x == 1 { 1 } else { 2 };
    let mut piv = vec![usize::MAX; m];
    let (mut rank, mut col) = (0usize, 0usize);
    while col < n && rank < m {
        let mut p = None;
        for r in rank..m { if a[r][col] != 0 { p = Some(r); break; } }
        if let Some(pr) = p {
            a.swap(rank, pr);
            let iv = inv3(a[rank][col]);
            for k in 0..=n { a[rank][k] = md(a[rank][k] * iv); }
            for r in 0..m { if r != rank && a[r][col] != 0 { let f = a[r][col]; for k in 0..=n { a[r][k] = md(a[r][k] - f * a[rank][k]); } } }
            piv[rank] = col; rank += 1;
        }
        col += 1;
    }
    for r in 0..m { if (0..n).all(|k| a[r][k] == 0) && a[r][n] != 0 { return None; } }
    let mut is_piv = vec![false; n];
    let mut z0 = vec![0 as F3; n];
    for r in 0..rank { is_piv[piv[r]] = true; z0[piv[r]] = a[r][n]; }
    let mut nb = Vec::new();
    for fv in (0..n).filter(|&c| !is_piv[c]) {
        let mut colv = vec![0 as F3; n]; colv[fv] = 1;
        for r in 0..rank { colv[piv[r]] = md(-a[r][fv]); }
        nb.push(colv);
    }
    Some((z0, nb))
}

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
fn nbr(a: &[Vec<bool>], v: usize) -> std::collections::BTreeSet<usize> {
    (0..a.len()).filter(|&u| a[v][u]).collect()
}

// STRUCTURAL predictor: non-adjacent false twins whose common neighbourhood has a clique of size >=2 (=k-1).
fn forced_equal_pairs(vv: usize, a: &[Vec<bool>]) -> Vec<(usize, usize)> {
    let mut out = Vec::new();
    for u in 0..vv { for v in (u + 1)..vv {
        if a[u][v] { continue; }                         // must be non-adjacent
        let (nu, nv) = (nbr(a, u), nbr(a, v));
        if nu != nv || nu.is_empty() { continue; }       // false twins, shared neighbourhood
        // common neighbourhood contains a clique of size 2 (k-1): any adjacent pair inside nu
        let ns: Vec<usize> = nu.iter().copied().collect();
        let has_edge = ns.iter().enumerate().any(|(i, &x)| ns[i + 1..].iter().any(|&y| a[x][y]));
        if has_edge { out.push((u, v)); }
    } }
    out
}

fn verify_graph(name: &str, vv: usize, edges: &[(usize, usize)]) {
    let (cls, n) = encode(vv, edges);
    let (z0, nb) = match solve_affine(&cls, n) { Some(v) => v, None => { println!("{name}: inconsistent"); return; } };
    let r = nb.len();
    if r > 13 { println!("{name}: r={r} too large to enumerate certs (lab ref)"); return; }
    let a = adj(vv, edges);
    let predicted = forced_equal_pairs(vv, &a);           // STRUCTURAL, no enumeration
    // lab reference: all forced-equal vertex pairs over the <=2-value certificates
    let mut actual: Vec<(usize, usize)> = Vec::new();
    // enumerate certs once
    let mut certs: Vec<Vec<F3>> = Vec::new();
    for code in 0u64..3u64.pow(r as u32) {
        let mut lam = vec![0 as F3; r]; let mut cc = code; for k in 0..r { lam[k] = (cc % 3) as F3; cc /= 3; }
        let mut z = z0.clone();
        for k in 0..r { if lam[k] != 0 { for i in 0..n { z[i] = md(z[i] + nb[k][i] * lam[k]); } } }
        let mut vals = [false; 3]; for i in 0..n { vals[z[i] as usize] = true; }
        if vals.iter().filter(|&&b| b).count() <= 2 { certs.push(z); }
    }
    let same_colour = |z: &Vec<F3>, u: usize, v: usize| (0..3).all(|c| z[3 * u + c] == z[3 * v + c]);
    for u in 0..vv { for v in (u + 1)..vv {
        if !a[u][v] && !certs.is_empty() && certs.iter().all(|z| same_colour(z, u, v)) { actual.push((u, v)); }
    } }
    // scoring: predicted correct (subset of actual), and actual not covered by twins
    let correct = predicted.iter().all(|p| actual.contains(p));
    let missed: Vec<_> = actual.iter().filter(|p| !predicted.contains(p)).collect();
    println!("{name}: certs={} | structural_predicted={:?} (sound={correct}) | actual_forced_equal={:?} | twin_misses={:?}",
             certs.len(), predicted, actual, missed);
}

fn main() {
    println!("=== structural forced-equal extractor vs lab-reference certificates (k=3) ===");
    // diamond K4-e: missing edge 0-3; 0,3 are false twins with N={1,2} (a clique)
    verify_graph("diamond K4-e", 4, &[(0, 1), (0, 2), (1, 2), (1, 3), (2, 3)]);
    // two diamonds sharing apexes -> module-decomposable; book graph: apex pairs forced
    verify_graph("book B2 (two triangles on edge 0-1)", 4, &[(0, 1), (0, 2), (1, 2), (0, 3), (1, 3)]);
    // odd cycle C5: NO false twins -> twin-extractor must find nothing, yet the cycle forces structure
    verify_graph("C5 odd cycle", 5, &[(0, 1), (1, 2), (2, 3), (3, 4), (4, 0)]);
    // C7
    verify_graph("C7 odd cycle", 7, &[(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,0)]);
    println!("\nReading: 'sound=true' = every structurally predicted forced-equal pair really is forced on the");
    println!("certificates (no oracle used to predict). 'twin_misses' = forced-equal pairs the twin rule does NOT");
    println!("capture. Odd cycles have no twins: twin-extraction is poly and SOUND but INCOMPLETE -> there is a");
    println!("second implication type (cycle/parity) beyond twins. Whether finitely many poly-detectable types");
    println!("suffice for all satisfiable instances is the open crux (NOT assumed; a finite set would imply P=NP).");
}

