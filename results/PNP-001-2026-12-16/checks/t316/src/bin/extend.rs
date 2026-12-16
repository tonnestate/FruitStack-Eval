// extend.rs — locate the FIRST reconstruction decision that loses global extendability, and identify
// the missing mathematical dependency (owner Structural Reconstruction Directive, 2026-12-04).
// Parametrization-FREE: extendability is a property of the point set A_E (basis-independent), not of λ.
// Synthetic only, Rust only, CMP-001 frozen. No P=NP claim.
//
// Object: positive Exact-One over F3 from a 3-colouring encoding (manuscript §3) of an ODD CYCLE C_k
// (3-colourable => satisfiable; small => exact extendability by enumerating A_E).
// A certificate = z in A_E with all coords in {t,t+1} for some translate t (Thm 1 / Cor 4).
// Reconstruction assigns z-coords in order to values in {t,t+1}; at each step
//   EXTENDABLE(prefix) := exists a certificate z in A_E (translate t) agreeing with the prefix.
// The GREEDY (first-order conditional-expectation) policy picks each coord's value to minimise the
// expected number of forbidden coords in a uniform completion over A_E. We find the first coordinate
// where greedy kills extendability although the OTHER value would keep it, and we test whether the
// correct value was already GLOBALLY IMPLIED (all surviving certificates agree on it) = the missing
// dependency the local estimator ignores (the T362 local != global phenomenon, s_L+s_R=1 compatibility).

type F3 = i32;
fn md(x: i32) -> F3 { ((x % 3) + 3) % 3 }

// ---- GF(3) affine solve of [A|1] : returns (z0, nullspace basis cols) or None if inconsistent ----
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
        let mut colv = vec![0 as F3; n];
        colv[fv] = 1;
        for r in 0..rank { colv[piv[r]] = md(-a[r][fv]); }
        nb.push(colv);
    }
    Some((z0, nb))
}

// manuscript §3 encoding of an odd cycle C_k with a planted proper 3-colouring
fn cycle_coloring(k: usize) -> (Vec<[usize; 3]>, usize) {
    // vertices 0..k in a cycle; proper 3-colouring col[v]
    let col: Vec<usize> = (0..k).map(|v| v % 3).collect(); // may clash on the closing edge of an odd cycle...
    // fix the closing edge for odd k: recolour the last vertex to differ from both neighbours
    let mut col = col;
    if col[k - 1] == col[0] || col[k - 1] == col[k - 2] {
        for c in 0..3 { if c != col[0] && c != col[k - 2] { col[k - 1] = c; break; } }
    }
    let edges: Vec<(usize, usize)> = (0..k).map(|v| (v, (v + 1) % k)).collect();
    let n = 3 * k + 3 * edges.len();
    let mut cls = Vec::new();
    for v in 0..k { cls.push([3 * v, 3 * v + 1, 3 * v + 2]); }                  // (14) one colour per vertex
    for (e, &(u, w)) in edges.iter().enumerate() {
        for c in 0..3 { cls.push([3 * u + c, 3 * w + c, 3 * k + 3 * e + c]); }  // (15) edge/colour slack
    }
    (cls, n)
}

fn main() {
    for k in [5usize, 7, 9] {
        let (cls, n) = cycle_coloring(k);
        let (z0, nb) = match solve_affine(&cls, n) { Some(v) => v, None => { println!("C{k}: inconsistent?!"); continue; } };
        let r = nb.len();
        if r > 13 { println!("C{k}: n={n} r={r} too large for exact enumeration, skipped"); continue; }
        // materialise A_E
        let mut ae: Vec<Vec<F3>> = Vec::with_capacity(3usize.pow(r as u32));
        for code in 0u64..3u64.pow(r as u32) {
            let mut lam = vec![0 as F3; r]; let mut c = code; for kk in 0..r { lam[kk] = (c % 3) as F3; c /= 3; }
            let mut z = z0.clone();
            for kk in 0..r { if lam[kk] != 0 { for i in 0..n { z[i] = md(z[i] + nb[kk][i] * lam[kk]); } } }
            ae.push(z);
        }
        println!("\n=== C{k}: n={n}, r={r}, |A_E|={} ===", ae.len());
        let mut reported = false;
        for t in 0..3 {
            let f = md(t + 2); // forbidden value for this translate
            // certificate set for translate t
            let certs: Vec<&Vec<F3>> = ae.iter().filter(|z| z.iter().all(|&v| v != f)).collect();
            if certs.is_empty() { continue; }
            // GREEDY reconstruction over coords 0..n, value in {t,t+1}; estimator = expected #forbidden
            // coords over uniform completion of A_E consistent with the prefix.
            // Track extendability using the certificate set `certs`.
            let mut prefix: Vec<Option<F3>> = vec![None; n];
            let mut alive: Vec<bool> = vec![true; certs.len()]; // certs consistent with prefix
            let consistent = |z: &Vec<F3>, pre: &Vec<Option<F3>>| pre.iter().enumerate().all(|(i, o)| o.map_or(true, |v| z[i] == v));
            let mut first_loss: Option<(usize, F3, F3, bool)> = None; // (coord, greedy_val, correct_val, was_globally_implied)
            for i in 0..n {
                // candidate values for coord i: {t, t+1} = {t, md(t+1)}
                let vals = [md(t), md(t + 1)];
                // estimator: for each candidate value, expected #forbidden coords over A_E consistent with (prefix + coord i = val)
                let est = |val: F3| -> f64 {
                    let mut tot = 0usize; let mut hit = 0usize;
                    for z in &ae {
                        if !consistent(z, &prefix) || z[i] != val { continue; }
                        tot += 1;
                        hit += (0..n).filter(|&j| z[j] == f).count();
                    }
                    if tot == 0 { f64::INFINITY } else { hit as f64 / tot as f64 }
                };
                let (e0, e1) = (est(vals[0]), est(vals[1]));
                let greedy = if e0 <= e1 { vals[0] } else { vals[1] };
                let other = if greedy == vals[0] { vals[1] } else { vals[0] };
                // extendability of each choice via the certificate set
                let ext = |val: F3| certs.iter().enumerate().any(|(ci, z)| alive[ci] && z[i] == val);
                let greedy_ext = ext(greedy);
                let other_ext = ext(other);
                // was coord i globally implied before this step? (all currently-alive certs agree on coord i)
                let alive_vals: std::collections::BTreeSet<F3> =
                    certs.iter().enumerate().filter(|(ci, _)| alive[*ci]).map(|(_, z)| z[i]).collect();
                let implied = alive_vals.len() == 1;
                if !greedy_ext && other_ext && first_loss.is_none() {
                    first_loss = Some((i, greedy, other, implied));
                }
                // commit the greedy choice (as the algorithm would), update prefix + alive
                prefix[i] = Some(greedy);
                for (ci, z) in certs.iter().enumerate() { if alive[ci] && z[i] != greedy { alive[ci] = false; } }
            }
            let final_ok = alive.iter().any(|&b| b);
            match first_loss {
                Some((i, g, c, implied)) => {
                    println!("  translate t={t}: certs={}  FIRST extendability-loss at coord {i}: greedy chose {g}, extendable value was {c}; globally_implied_before_step={implied}; final_reconstruction_ok={final_ok}",
                             certs.len());
                    reported = true;
                }
                None => println!("  translate t={t}: certs={}  no greedy-induced extendability loss; final_ok={final_ok}", certs.len()),
            }
        }
        if !reported { println!("  (no translate exhibited a first-order greedy extendability loss)"); }
    }
    println!("\nReading: 'globally_implied_before_step=true' at the first loss means the correct coordinate value was");
    println!("ALREADY forced by the surviving certificate set, yet the first-order (degree-1) estimator ignored it and");
    println!("chose the other value -> the MISSING DEPENDENCY is the global implication / compatibility among coords");
    println!("(T362 local != global; s_L+s_R=1), NOT estimator degree. Constructive correction = propagate implied");
    println!("coords (unit/global propagation on A_E) BEFORE each greedy choice; to be built on our operators + verified.");
}
