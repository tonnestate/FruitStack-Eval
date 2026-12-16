// diamond.rs — algebraic derivation of the forced colour-equality in the diamond graph K4-e
// (owner directive 2026-12-04). Diamond: vertices 0,1,2,3; missing edge 0-3; edges 0-1,0-2,1-2,1-3,2-3.
// Shared edge {1,2} (deg 3); apexes 0,3 (deg 2) are NONADJACENT and forced to the SAME colour in every
// proper 3-colouring. Question: is  z_{0,c} = z_{3,c}  a LINEAR consequence of A_E z=1 over F3 (then it is
// poly-derivable by the SAME Gaussian elimination, i.e. the "missing implication" is captured by the affine
// structure), or does it hold ONLY on the <=2-value (Boolean) certificate subset (then it is a genuinely
// Boolean implication the affine-space estimator cannot see)?  Exact extendability is a LAB REFERENCE here,
// never an oracle inside a decoder. Synthetic only, Rust only, CMP-001 frozen. No P=NP claim.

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
        let mut colv = vec![0 as F3; n];
        colv[fv] = 1;
        for r in 0..rank { colv[piv[r]] = md(-a[r][fv]); }
        nb.push(colv);
    }
    Some((z0, nb))
}

// §3 encoding of a graph given by its edge list; x_{v,c}=3v+c, y_{e,c}=3V+3e+c.
fn encode(vv: usize, edges: &[(usize, usize)]) -> (Vec<[usize; 3]>, usize) {
    let n = 3 * vv + 3 * edges.len();
    let mut cls = Vec::new();
    for v in 0..vv { cls.push([3 * v, 3 * v + 1, 3 * v + 2]); }
    for (e, &(u, w)) in edges.iter().enumerate() {
        for c in 0..3 { cls.push([3 * u + c, 3 * w + c, 3 * vv + 3 * e + c]); }
    }
    (cls, n)
}

// is the linear functional g constant on z0+colspace(B)?  returns (constant?, value_at_z0)
fn functional_const(g: &[(usize, F3)], z0: &[F3], nb: &[Vec<F3>]) -> (bool, F3) {
    let dot = |z: &[F3]| -> F3 { md(g.iter().map(|&(i, c)| c * z[i]).sum::<F3>()) };
    let constant = nb.iter().all(|b| dot(b) == 0);
    (constant, dot(z0))
}

fn main() {
    // diamond K4 - e : missing edge 0-3
    let edges = [(0usize, 1usize), (0, 2), (1, 2), (1, 3), (2, 3)];
    let vv = 4;
    let (cls, n) = encode(vv, &edges);
    let (z0, nb) = solve_affine(&cls, n).expect("diamond affine inconsistent?!");
    let r = nb.len();
    println!("=== diamond K4-e : n={n}, rank={}, nullspace r={r}, |A_E|={} ===", n - r, 3u64.pow(r as u32));

    // (1) LINEAR test: is z_{0,c} - z_{3,c} = 0 forced on ALL of A_E, for each colour c?
    println!("-- (1) linear implication z_{{0,c}} = z_{{3,c}} on the whole affine space A_E:");
    for c in 0..3 {
        let g = [(3 * 0 + c, 1 as F3), (3 * 3 + c, md(-1))]; // e_{0,c} - e_{3,c}
        let (constant, val) = functional_const(&g, &z0, &nb);
        println!("   colour {c}: constant_on_A_E={constant}, value={val}  => linearly_forced_equal={}",
                 constant && val == 0);
    }

    // (2) BOOLEAN/<=2-value test: among actual colourings (<=2-value certs), is x_{0,c}=x_{3,c} always true?
    //     (lab reference via exact enumeration; NOT a decoder oracle)
    let mut certs = 0usize;
    let mut eq_all = [true; 3];
    for code in 0u64..3u64.pow(r as u32) {
        let mut lam = vec![0 as F3; r]; let mut cc = code; for k in 0..r { lam[k] = (cc % 3) as F3; cc /= 3; }
        let mut z = z0.clone();
        for k in 0..r { if lam[k] != 0 { for i in 0..n { z[i] = md(z[i] + nb[k][i] * lam[k]); } } }
        // a certificate for some translate t: all coords in {t,t+1}
        let mut vals = [false; 3]; for i in 0..n { vals[z[i] as usize] = true; }
        if vals.iter().filter(|&&b| b).count() > 2 { continue; }
        certs += 1;
        for c in 0..3 { if z[3 * 0 + c] != z[3 * 3 + c] { eq_all[c] = false; } }
    }
    println!("-- (2) on the {certs} <=2-value certificates: x_{{0,c}}=x_{{3,c}} holds for all certs? {:?}", eq_all);

    // (3) the decisive comparison
    let lin = (0..3).all(|c| {
        let g = [(3 * 0 + c, 1 as F3), (3 * 3 + c, md(-1))];
        let (k, v) = functional_const(&g, &z0, &nb); k && v == 0
    });
    let boolean = eq_all.iter().all(|&b| b);
    println!("\nVERDICT: linearly_forced_on_A_E={lin} ; boolean_forced_on_certs={boolean}");
    if boolean && !lin {
        println!("=> The forced equality is a BOOLEAN (<=2-value) implication, NOT linear on A_E. This is exactly");
        println!("   why the affine-space first-order estimator misses it: the dependency is invisible to Gaussian");
        println!("   elimination on A_E and lives only on the certificate subset. A poly decoder must derive it from");
        println!("   the 1-in-3 structure (s_L+s_R=1 / module detection), NOT from the affine span. Open: is that poly?");
    } else if lin {
        println!("=> The forced equality IS linear on A_E => poly-derivable by the SAME Gaussian elimination; propagation");
        println!("   of such linear consequences is poly and should be added to the decoder before any greedy choice.");
    }
}
