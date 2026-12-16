// PNP-001 T361 — pessimistic-estimator witness decoder (T269 Prop 269.4), measured.
//
// Object (T269): Exact-One-3SAT. Variables x_0..x_{n-1} over F2. Per clause {a,b,c}:
//   A   = parity space  {x : x_a ⊕ x_b ⊕ x_c = 1  ∀ clause}   (odd weight: 1 or 3 true)
//   B_j = A ∩ {x_a=x_b=x_c=1}                                  (weight 3 = all three true)
//   Sol = A \ ⋃_j B_j                                          (weight exactly 1 = exact-one)
// Potential  φ(A_fix) = |A_fix| − Σ_j |A_fix ∩ B_j|   (first-Bonferroni / Boole lower bound).
// Each cardinality is 2^dim, dim = n − rank over F2 (Gaussian elimination, poly). No oracle,
// no presupposed witness: the decoder fixes one bit at a time, keeping φ>0 (Lean: additivity+descent).
//
// Measures per instance: φ_root; union bound Σ_j 2^{-c_j}; whether the φ-descent reconstructs a
// verified exact-one witness in n steps; and the GAP — instances that are satisfiable yet have
// φ_root ≤ 0, where the decoder is silent though a witness exists (Lean `phi_not_necessary`).
// Local/synthetic data only. Rust only.

type Eq = (u64, u8); // (coefficient bitmask over n vars, rhs in {0,1})

/// dim of the affine solution set of a GF(2) system: Some(n - rank) if consistent, None if empty.
fn dim(n: u32, eqs: &[Eq]) -> Option<u32> {
    let mut rows: Vec<Eq> = eqs.to_vec();
    let mut rank = 0usize;
    for col in 0..n {
        let bit = 1u64 << col;
        // find a pivot row at index >= rank with this column set
        let mut piv = None;
        for i in rank..rows.len() {
            if rows[i].0 & bit != 0 { piv = Some(i); break; }
        }
        let Some(p) = piv else { continue };
        rows.swap(rank, p);
        let (pr_mask, pr_rhs) = rows[rank];
        for i in 0..rows.len() {
            if i != rank && rows[i].0 & bit != 0 {
                rows[i].0 ^= pr_mask;
                rows[i].1 ^= pr_rhs;
            }
        }
        rank += 1;
    }
    // consistency: no row 0 = 1
    for &(mask, rhs) in &rows {
        if mask == 0 && rhs == 1 { return None; }
    }
    Some(n - rank as u32)
}

/// φ over the current region given by `base` (parity eqs + any fixings).
fn phi(n: u32, base: &[Eq], clauses: &[[usize; 3]]) -> i128 {
    let Some(da) = dim(n, base) else { return 0 }; // empty region: |A|=0, all B_j=0 → φ=0
    let mut s: i128 = 1i128 << da;
    for cl in clauses {
        let mut e = base.to_vec();
        for &v in cl { e.push((1u64 << v, 1)); } // x_v = 1
        if let Some(d) = dim(n, &e) { s -= 1i128 << d; }
    }
    s
}

/// union bound Σ_j 2^{-c_j}, c_j = codim of B_j in A (T269: Σ<1 ⇒ SAT with poly witness).
fn union_bound(n: u32, parity: &[Eq], clauses: &[[usize; 3]]) -> f64 {
    let Some(da) = dim(n, parity) else { return 0.0 };
    let mut acc = 0.0f64;
    for cl in clauses {
        let mut e = parity.to_vec();
        for &v in cl { e.push((1u64 << v, 1)); }
        if let Some(d) = dim(n, &e) {
            let c = da as i64 - d as i64; // codim ≥ 0
            acc += 2f64.powi(-(c as i32));
        }
    }
    acc
}

/// φ-descent decoder: fix one bit at a time into a child that keeps φ>0, return the point.
/// Returns None only if some step has no positive child (impossible when φ_root>0, by the theorem).
fn decode(n: u32, parity: &[Eq], clauses: &[[usize; 3]]) -> Option<Vec<u8>> {
    let mut fixed = parity.to_vec();
    let mut asg = vec![0u8; n as usize];
    let mut steps = 0u32;
    for v in 0..n {
        let mut e0 = fixed.clone(); e0.push((1u64 << v, 0));
        let mut e1 = fixed.clone(); e1.push((1u64 << v, 1));
        steps += 2;
        if phi(n, &e0, clauses) > 0 { fixed = e0; asg[v as usize] = 0; }
        else if phi(n, &e1, clauses) > 0 { fixed = e1; asg[v as usize] = 1; }
        else { return None; }
    }
    let _ = steps;
    Some(asg)
}

fn is_exact_one(asg: &[u8], clauses: &[[usize; 3]]) -> bool {
    clauses.iter().all(|cl| cl.iter().filter(|&&v| asg[v] == 1).count() == 1)
}

/// brute force: does an exact-one solution exist? (n ≤ 24 only; identifies the φ≤0 gap)
fn brute_sat(n: u32, clauses: &[[usize; 3]]) -> bool {
    let asg = |x: u64, i: usize| ((x >> i) & 1) as u8;
    (0..(1u64 << n)).any(|x| {
        clauses.iter().all(|cl| cl.iter().filter(|&&v| asg(x, v) == 1).count() == 1)
    })
}

fn parity_eqs(clauses: &[[usize; 3]]) -> Vec<Eq> {
    clauses.iter().map(|cl| {
        let mask = cl.iter().fold(0u64, |m, &v| m | (1u64 << v));
        (mask, 1u8)
    }).collect()
}

// deterministic xorshift (no std rand; reproducible)
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 { let mut x = self.0; x ^= x << 13; x ^= x >> 7; x ^= x << 17; self.0 = x; x }
    fn below(&mut self, k: usize) -> usize { (self.next() % k as u64) as usize }
}

fn rand_instance(rng: &mut Rng, n: u32, m: usize) -> Vec<[usize; 3]> {
    let mut cls = Vec::with_capacity(m);
    for _ in 0..m {
        let mut t = [0usize; 3];
        loop {
            t[0] = rng.below(n as usize);
            t[1] = rng.below(n as usize);
            t[2] = rng.below(n as usize);
            if t[0] != t[1] && t[1] != t[2] && t[0] != t[2] { break; }
        }
        cls.push(t);
    }
    cls
}

fn report(tag: &str, n: u32, clauses: &[[usize; 3]]) {
    let parity = parity_eqs(clauses);
    let m = clauses.len();
    let ub = union_bound(n, &parity, clauses);
    let phi_root = phi(n, &parity, clauses);
    let sat = brute_sat(n, clauses);
    let (decoded, verified) = if phi_root > 0 {
        match decode(n, &parity, clauses) {
            Some(asg) => (true, is_exact_one(&asg, clauses)),
            None => (false, false),
        }
    } else { (false, false) };
    let verdict = if phi_root > 0 {
        if decoded && verified { "DECODED+VERIFIED (poly, n steps)" } else { "DECODE-BUG" }
    } else if sat {
        "GAP: SAT but φ≤0 → decoder silent"
    } else {
        "correctly silent (UNSAT)"
    };
    println!(
        "{:<22} n={:>2} m={:>3} | φ_root={:>12} | Σ2^-c_j={:>7.3} | SAT={:<5} | {}",
        tag, n, m, phi_root, ub, sat, verdict
    );
}

fn main() {
    println!("# T361 pessimistic-estimator witness decoder (T269 Prop 269.4), measured\n");

    // --- hand-built: the exact gap (Lean phi_not_necessary analogue over exact-one) ---
    // sparse SAT instance where φ_root > 0 (decoder succeeds)
    report("sparse:n8", 8, &[[0,1,2],[3,4,5]]);
    report("sparse:n12", 12, &[[0,1,2],[3,4,5],[6,7,8],[9,10,11]]);

    // dense overlapping instance: satisfiable but many weight-3 pins drive φ_root ≤ 0
    let dense: Vec<[usize;3]> = (0..10).map(|i| [0, (i%7)+1, (i%6)+2]).collect();
    report("dense-overlap:n8", 8, &dense);

    println!();
    // --- random Exact-One-3SAT across densities; identify DECODE region vs GAP ---
    let mut rng = Rng(0x9E3779B97F4A7C15);
    let n = 16u32;
    for &m in &[6usize, 10, 14, 18, 24, 32] {
        // aggregate over a few seeds
        let (mut decoded, mut gap, mut unsat, mut sat_pos) = (0, 0, 0, 0);
        for _ in 0..40 {
            let cls = rand_instance(&mut rng, n, m);
            let parity = parity_eqs(&cls);
            let phi_root = phi(n, &parity, &cls);
            let sat = brute_sat(n, &cls);
            if phi_root > 0 {
                if sat { sat_pos += 1; }
                let ok = decode(n, &parity, &cls).map(|a| is_exact_one(&a, &cls)).unwrap_or(false);
                if ok { decoded += 1; }
            } else if sat {
                gap += 1;
            } else {
                unsat += 1;
            }
        }
        println!(
            "random n={} m={:>2}  over 40: φ>0&decoded={:>2}  (of φ>0&SAT={:>2})  | GAP(SAT,φ≤0)={:>2}  | UNSAT(φ≤0)={:>2}",
            n, m, decoded, sat_pos, gap, unsat
        );
    }

    println!();
    // --- positive region scales in n: fixed m=3 disjoint triples, growing n (no brute force) ---
    for &nn in &[9u32, 21, 42, 60] {
        let cls = vec![[0usize,1,2],[3,4,5],[6,7,8]];
        let parity = parity_eqs(&cls);
        let phi_root = phi(nn, &parity, &cls);
        let ok = if phi_root > 0 {
            decode(nn, &parity, &cls).map(|a| is_exact_one(&a, &cls)).unwrap_or(false)
        } else { false };
        println!(
            "scale m=3 n={:>2}  φ_root={:>20}  decoded+verified={}  ({} fixing-steps, each poly rank)",
            nn, phi_root, ok, nn
        );
    }

    println!("\n# reading: φ_root>0 ⇒ witness reconstructed in n Gaussian eliminations (poly, verified).");
    println!("# GAP columns = satisfiable instances with φ_root ≤ 0: the decoder is silent though a");
    println!("# witness exists. Closing that gap for ALL satisfiable F is the P=NP-equivalent step");
    println!("# (full inclusion–exclusion, T269 Prop 269.5, support not poly-bounded). No P=NP claim.");
}
