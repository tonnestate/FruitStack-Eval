// TVM — Two-Value Membership lab (owner manuscript "Linear Overlap Invariants of Positive
// Exact-One Satisfiability", Thm 1 / Cor 4), synthetic only, Rust only, GF(3).
//
// Pipeline for a positive Exact-One (1-in-3) instance E on n vars, m clauses (each clause = 3
// distinct vars, exact-one over {0,1}):
//   1. clause-incidence A over F3 (m x n, three 1s per row), RHS b = 1 (Thm 1 setup: A z = 1).
//   2. Gaussian elimination over F3 -> consistency, particular z0, nullspace basis NB (n x r).
//      A_E = { z0 + NB*lambda : lambda in F3^r }   (the affine skeleton, polynomial).
//   3. Thm 1 (checked, not assumed): E satisfiable  <=>  exists z in A_E with <= 2 distinct values.
//      Over F3 the <=2-value set is  U_{t in F3} {t,t+1}^n  (3 translates of the Boolean cube).
//   4. Reconstruction target = TWO-VALUE MEMBERSHIP. For translate t, forbidden value f = t+2:
//         want lambda with (z0 + NB*lambda)_i != f  for all i
//      i.e. lambda avoids the union of n affine hyperplanes  H_i = { <NB_i,lambda> = f - z0[i] }.
//      This is the T269/T361 pessimistic-estimator object in F3 hyperplane-avoidance form.
//   5. Witness-free constructor = method of conditional expectations on the expected number of
//      hit hyperplanes E[prefix] (exact, polynomial). Start E = (#nonzero NB rows)/3; if < 1 a
//      certificate is forced (phi_t>0). We MEASURE how often greedy descent reaches a certificate
//      vs. dead-ends (sat but every t starts with E>=1) = the hard core = the open implication.
//
// Self-checks (assert): descent output is always a valid exact-one certificate (soundness);
// Thm 1 equivalence holds on every sampled instance; phi_t>0 => descent succeeds.

type F3 = i32; // values in {0,1,2}
fn md(x: i32) -> F3 { ((x % 3) + 3) % 3 }

// ---- tiny deterministic PRNG (no Date/rand; seeded per run) ----
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; self.0 }
    fn below(&mut self, n: usize) -> usize { (self.next() % n as u64) as usize }
}

// random positive 1-in-3 instance: returns clauses (each 3 distinct var indices)
fn gen_instance(n: usize, m: usize, rng: &mut Rng) -> Vec<[usize; 3]> {
    let mut cls = Vec::with_capacity(m);
    for _ in 0..m {
        let mut v = [0usize; 3];
        loop {
            v[0] = rng.below(n); v[1] = rng.below(n); v[2] = rng.below(n);
            if v[0] != v[1] && v[1] != v[2] && v[0] != v[2] { break; }
        }
        cls.push(v);
    }
    cls
}

fn exact_one_sat(cls: &[[usize; 3]], x: &[u8]) -> bool {
    cls.iter().all(|c| (x[c[0]] + x[c[1]] + x[c[2]]) == 1)
}

// planted-satisfiable instance: x* has true-set S (|S| ~ frac*n). Every clause gets exactly one
// var from S and two from its complement, so x* is an exact-one certificate by construction.
// No brute needed -> tests descent COMPLETENESS at scale.
fn gen_planted(n: usize, m: usize, frac: f64, rng: &mut Rng) -> (Vec<[usize; 3]>, Vec<u8>) {
    let s_sz = (frac * n as f64).round().max(1.0) as usize;
    let mut perm: Vec<usize> = (0..n).collect();
    for i in (1..n).rev() { let j = rng.below(i + 1); perm.swap(i, j); }
    let s: Vec<usize> = perm[..s_sz].to_vec();
    let comp: Vec<usize> = perm[s_sz..].to_vec();
    let mut x = vec![0u8; n];
    for &v in &s { x[v] = 1; }
    let mut cls = Vec::with_capacity(m);
    if comp.len() < 2 { return (cls, x); }
    for _ in 0..m {
        let t = s[rng.below(s.len())];
        let (mut a, mut b);
        loop { a = comp[rng.below(comp.len())]; b = comp[rng.below(comp.len())]; if a != b { break; } }
        let mut v = [t, a, b];
        // shuffle positions
        for i in (1..3).rev() { let j = rng.below(i + 1); v.swap(i, j); }
        cls.push(v);
    }
    (cls, x)
}

// brute Boolean ground truth (n small)
fn brute_sat(cls: &[[usize; 3]], n: usize) -> Option<Vec<u8>> {
    for mask in 0u32..(1u32 << n) {
        let x: Vec<u8> = (0..n).map(|i| ((mask >> i) & 1) as u8).collect();
        if exact_one_sat(cls, &x) { return Some(x); }
    }
    None
}

// Gaussian elimination over F3 on [A|b]; A is m x n incidence, b all-ones.
// Returns None if inconsistent; else (z0 : n, NB : Vec<col>, each col length n) with r = NB.len().
fn solve_affine(cls: &[[usize; 3]], n: usize) -> Option<(Vec<F3>, Vec<Vec<F3>>)> {
    let m = cls.len();
    // augmented rows: n coeffs + 1 rhs
    let mut a: Vec<Vec<F3>> = Vec::with_capacity(m);
    for c in cls {
        let mut row = vec![0 as F3; n + 1];
        for &v in c { row[v] = md(row[v] + 1); }
        row[n] = 1;
        a.push(row);
    }
    let inv3 = |x: F3| -> F3 { if x == 1 { 1 } else { 2 } }; // inverses: 1->1, 2->2 (2*2=4=1)
    let mut piv_col = vec![usize::MAX; m];
    let mut rank = 0usize;
    let mut col = 0usize;
    while col < n && rank < m {
        // find pivot
        let mut p = None;
        for r in rank..m { if a[r][col] != 0 { p = Some(r); break; } }
        if let Some(pr) = p {
            a.swap(rank, pr);
            let iv = inv3(a[rank][col]);
            for k in 0..=n { a[rank][k] = md(a[rank][k] * iv); }
            for r in 0..m {
                if r != rank && a[r][col] != 0 {
                    let fac = a[r][col];
                    for k in 0..=n { a[r][k] = md(a[r][k] - fac * a[rank][k]); }
                }
            }
            piv_col[rank] = col;
            rank += 1;
        }
        col += 1;
    }
    // inconsistency: a row 0...0 | nonzero
    for r in 0..m {
        if (0..n).all(|k| a[r][k] == 0) && a[r][n] != 0 { return None; }
    }
    // particular solution: free vars = 0, pivot var = rhs
    let mut is_piv = vec![false; n];
    let mut z0 = vec![0 as F3; n];
    for r in 0..rank { let pc = piv_col[r]; is_piv[pc] = true; z0[pc] = a[r][n]; }
    // nullspace basis: one column per free var
    let free: Vec<usize> = (0..n).filter(|&c| !is_piv[c]).collect();
    let mut nb: Vec<Vec<F3>> = Vec::new();
    for &fv in &free {
        let mut colv = vec![0 as F3; n];
        colv[fv] = 1;
        for r in 0..rank { let pc = piv_col[r]; colv[pc] = md(-a[r][fv]); }
        nb.push(colv);
    }
    Some((z0, nb))
}

// Manuscript §3 encoding: graph 3-colouring -> positive exact-one. Planted proper 3-colouring makes
// the instance satisfiable. Vars: x_{v,c}=3v+c (v in 0..V, c in 0..3); y_{uv,c}=3V+3*e+c (edge e).
// Constraints: (14) sum_c x_{v,c}=1 per vertex; (15) x_{u,c}+x_{v,c}+y_{uv,c}=1 per edge,colour.
// Edges added only between differently-coloured vertices (random planted colouring) -> 3-colourable.
fn gen_coloring(vv: usize, deg: f64, rng: &mut Rng) -> (Vec<[usize; 3]>, usize) {
    let col: Vec<usize> = (0..vv).map(|_| rng.below(3)).collect();
    // candidate edges between different colours, sampled to target average degree
    let target = ((deg * vv as f64) / 2.0).round() as usize;
    let mut edges: Vec<(usize, usize)> = Vec::new();
    let mut tries = 0;
    while edges.len() < target && tries < target * 40 + 100 {
        tries += 1;
        let u = rng.below(vv); let w = rng.below(vv);
        if u != w && col[u] != col[w] && !edges.iter().any(|&(a, b)| (a == u && b == w) || (a == w && b == u)) {
            edges.push((u, w));
        }
    }
    let n = 3 * vv + 3 * edges.len();
    let mut cls: Vec<[usize; 3]> = Vec::new();
    for v in 0..vv { cls.push([3 * v, 3 * v + 1, 3 * v + 2]); } // (14): exactly one colour
    for (e, &(u, w)) in edges.iter().enumerate() {
        for c in 0..3 { cls.push([3 * u + c, 3 * w + c, 3 * vv + 3 * e + c]); } // (15)
    }
    (cls, n)
}

// value at coordinate i for a lambda: z0[i] + sum_k NB[k][i]*lambda[k]
fn coord(z0: &[F3], nb: &[Vec<F3>], lam: &[F3], i: usize) -> F3 {
    let mut s = z0[i];
    for k in 0..nb.len() { s += nb[k][i] * lam[k]; }
    md(s)
}

// Thm 1 ground truth: does A_E contain a <=2-value vector? (brute over lambda, r small)
fn has_two_value(z0: &[F3], nb: &[Vec<F3>], n: usize) -> bool {
    let r = nb.len();
    for code in 0u64..3u64.pow(r as u32) {
        let mut lam = vec![0 as F3; r];
        let mut c = code; for k in 0..r { lam[k] = (c % 3) as F3; c /= 3; }
        let mut vals = [false; 3];
        for i in 0..n { vals[coord(z0, nb, &lam, i) as usize] = true; }
        if vals.iter().filter(|&&b| b).count() <= 2 { return true; }
    }
    false
}

// Method of conditional expectations for translate t (forbidden value f=t+2):
// greedily fix lambda_0..lambda_{r-1} to minimize E = sum_i Pr[coord_i == f | prefix].
// Returns Some(lambda) if the final assignment hits no forbidden value, else None.
fn descend(z0: &[F3], nb: &[Vec<F3>], n: usize, f: F3) -> Option<(Vec<F3>, f64, bool)> {
    let r = nb.len();
    let a: Vec<F3> = (0..n).map(|i| md(f - z0[i])).collect(); // want <NB_i,lambda> != a_i
    // conditional expected #hits given a full-length prefix 'lam' fixed on first 'fixed' coords
    let cond_e = |lam: &[F3], fixed: usize| -> f64 {
        let mut e = 0.0;
        for i in 0..n {
            // partial = sum_{k<fixed} NB_k[i]*lam[k]; remaining coeffs NB_k[i], k>=fixed
            let mut partial = 0 as F3;
            for k in 0..fixed { partial += nb[k][i] * lam[k]; }
            partial = md(partial);
            let free_nonzero = (fixed..r).any(|k| nb[k][i] != 0);
            if free_nonzero { e += 1.0 / 3.0; }        // uniform over remainder -> prob 1/3
            else if partial == a[i] { e += 1.0; }      // forced hit
            // else forced miss, contributes 0
        }
        e
    };
    let start_e = cond_e(&vec![0 as F3; r], 0);
    let mut lam = vec![0 as F3; r];
    for k in 0..r {
        let mut best = (f64::INFINITY, 0 as F3);
        for val in 0..3 {
            lam[k] = val;
            let e = cond_e(&lam, k + 1);
            if e < best.0 { best = (e, val); }
        }
        lam[k] = best.1;
    }
    let ok = (0..n).all(|i| coord(z0, nb, &lam, i) != f);
    Some((lam, start_e, ok))
}

// INTEGRITY AUDIT (owner directive §4): is a planted "success" vacuous (z0 already <=2-value, lambda=0)
// or a genuine lambda!=0 reconstruction? And is there EVER a false success on UNSAT?
// descend() is a pure function of (z0,nb) from the clause incidence: no x*, no seed, no S reaches it.
fn z0_trivial(z0: &[F3], n: usize) -> bool {
    // lambda=0 => z=z0; trivial iff z0 itself has <=2 distinct values (any translate)
    let mut vals = [false; 3];
    for i in 0..n { vals[z0[i] as usize] = true; }
    vals.iter().filter(|&&b| b).count() <= 2
}

fn audit() {
    println!("=== INTEGRITY AUDIT (owner §4): planted-leakage + false-success control ===");
    let mut rng = Rng(0xDEADBEEF12345678);
    let tr = 3000;
    // (A) UNSAT control: descent must NEVER return a certificate on an unsatisfiable instance.
    // Build guaranteed-unsat 1-in-3: 4 clauses on 4 vars that force a contradiction is fiddly;
    // instead brute-label random small instances and count false successes on the unsat ones.
    let (mut unsat_seen, mut false_succ) = (0usize, 0usize);
    // (B) planted vs random: fraction of descent-successes that are TRIVIAL (z0 already <=2-value).
    for (label, planted) in [("random", false), ("planted", true)] {
        let (n, m) = (10usize, 10usize);
        let (mut sat, mut succ, mut trivial, mut nontrivial) = (0usize, 0, 0, 0);
        for _ in 0..tr {
            let (cls, xstar_opt): (Vec<[usize;3]>, Option<Vec<u8>>) = if planted {
                let (c, x) = gen_planted(n, m, 0.33, &mut rng); (c, Some(x))
            } else { (gen_instance(n, m, &mut rng), None) };
            if cls.is_empty() { continue; }
            let bf = brute_sat(&cls, n);
            let (z0, nb) = match solve_affine(&cls, n) { Some(v)=>v, None=>{ if bf.is_none(){unsat_seen+=1;} continue; } };
            let mut any = false;
            for t in 0..3 {
                let f = md(t+2);
                if let Some((lam,_e,ok)) = descend(&z0,&nb,n,f) {
                    if ok {
                        let tt = md(t);
                        let x: Vec<u8> = (0..n).map(|i| md(coord(&z0,&nb,&lam,i)-tt) as u8).collect();
                        // EVERY claimed reconstruction is verified against the ORIGINAL relation:
                        assert!(x.iter().all(|&b| b<=1) && exact_one_sat(&cls,&x), "audit: invalid cert emitted");
                        any = true;
                    }
                }
            }
            if bf.is_none() { unsat_seen += 1; if any { false_succ += 1; } }   // (A)
            else {
                sat += 1;
                // sanity: planted x* really is a certificate
                if let Some(ref xs) = xstar_opt { assert!(exact_one_sat(&cls, xs)); }
                if any { succ += 1; if z0_trivial(&z0,n) { trivial += 1; } else { nontrivial += 1; } }
            }
        }
        println!("{:>8}: sat={sat} descent_succ={succ}  trivial(lambda0,z0<=2val)={trivial}  nontrivial(lambda!=0)={nontrivial}", label);
    }
    println!("UNSAT control: unsat_instances_seen={unsat_seen}  FALSE_SUCCESSES={false_succ}  (must be 0)");
    assert_eq!(false_succ, 0, "FALSE SUCCESS ON UNSAT — integrity breach");
    println!("Data flow: descend(z0,nb,n,f) reads only the clause-incidence; no x*, seed, or true-set S reaches it.\n");
}

fn main() {
    audit();
    let trials = 4000;
    // sweep clause density; n kept small for brute ground truth
    let configs = [(8usize, 6usize), (8, 8), (8, 10), (9, 9), (9, 12), (10, 10), (10, 13)];
    println!("TVM lab — positive 1-in-3 / Exact-One, F3 two-value membership (synthetic). trials/config={trials}");
    println!("{:<10} {:>6} {:>8} {:>10} {:>12} {:>12} {:>14}",
             "n,m", "sat", "sat%", "phi>0", "descent_ok", "hard_core", "thm1_checked");
    let mut rng = Rng(0x9E3779B97F4A7C15);
    for (n, m) in configs {
        let (mut sat, mut phi_pos, mut descent_ok, mut hard) = (0usize, 0, 0, 0);
        for _ in 0..trials {
            let cls = gen_instance(n, m, &mut rng);
            let bf = brute_sat(&cls, n);
            let aff = solve_affine(&cls, n);
            // Theorem 1 equivalence check (checked, not assumed):
            let tv = aff.as_ref().map(|(z0, nb)| has_two_value(z0, nb, n)).unwrap_or(false);
            assert_eq!(bf.is_some(), tv, "Theorem 1 violated: boolean-sat != exists <=2-value in A_E");
            if bf.is_none() { continue; }
            sat += 1;
            let (z0, nb) = aff.unwrap();
            // try the 3 translates; record phi>0 (forced) and whether descent reaches a certificate
            let mut any_forced = false;
            let mut any_ok = false;
            for t in 0..3 {
                let f = md(t + 2);
                if let Some((lam, start_e, ok)) = descend(&z0, &nb, n, f) {
                    if start_e < 1.0 { any_forced = true; }
                    if ok {
                        any_ok = true;
                        // SOUNDNESS: reconstruct boolean x and verify exact-one
                        let tt = md(t);
                        let x: Vec<u8> = (0..n).map(|i| md(coord(&z0, &nb, &lam, i) - tt) as u8).collect();
                        assert!(x.iter().all(|&b| b <= 1), "descent produced non-boolean coordinate");
                        assert!(exact_one_sat(&cls, &x), "descent certificate fails exact-one");
                    }
                }
            }
            if any_forced { phi_pos += 1; assert!(any_ok, "phi>0 but descent failed (completeness)"); }
            if any_ok { descent_ok += 1; } else { hard += 1; }
        }
        println!("{:<10} {:>6} {:>7.1}% {:>10} {:>12} {:>12} {:>14}",
                 format!("{},{}", n, m), sat, 100.0 * sat as f64 / trials as f64,
                 phi_pos, descent_ok, hard, "ok");
    }
    // ---- planted-satisfiable scale probe (no brute; certificate guaranteed) ----
    println!("\nPLANTED scale probe — descent completeness on guaranteed-satisfiable instances:");
    println!("{:<12} {:>6} {:>12} {:>12} {:>12}", "n,m,frac", "trials", "descent_ok", "dead_end", "ok%");
    let planted = [(16usize, 24usize, 0.33f64), (24, 40, 0.33), (32, 56, 0.33), (40, 72, 0.33),
                   (24, 60, 0.33), (32, 90, 0.33), (40, 120, 0.33),
                   (32, 56, 0.2), (32, 56, 0.5)];
    let ptr = 2000;
    for (n, m, frac) in planted {
        let (mut ok, mut dead) = (0usize, 0usize);
        for _ in 0..ptr {
            let (cls, xstar) = gen_planted(n, m, frac, &mut rng);
            if cls.is_empty() { continue; }
            assert!(exact_one_sat(&cls, &xstar), "planted x* is not a certificate");
            let (z0, nb) = match solve_affine(&cls, n) { Some(v) => v, None => { dead += 1; continue; } };
            let mut any_ok = false;
            for t in 0..3 {
                let f = md(t + 2);
                if let Some((lam, _e, good)) = descend(&z0, &nb, n, f) {
                    if good {
                        let tt = md(t);
                        let x: Vec<u8> = (0..n).map(|i| md(coord(&z0, &nb, &lam, i) - tt) as u8).collect();
                        assert!(x.iter().all(|&b| b <= 1) && exact_one_sat(&cls, &x), "planted descent cert invalid");
                        any_ok = true;
                    }
                }
            }
            if any_ok { ok += 1; } else { dead += 1; }
        }
        println!("{:<12} {:>6} {:>12} {:>12} {:>11.1}%",
                 format!("{},{},{:.2}", n, m, frac), ptr, ok, dead, 100.0 * ok as f64 / ptr as f64);
    }

    // ---- adversarial: manuscript §3 graph-3-colouring encodings (3-colourable => satisfiable) ----
    println!("\nCOLOURING adversarial probe — descent on 3-colouring exact-one encodings (satisfiable):");
    println!("{:<14} {:>6} {:>8} {:>12} {:>12} {:>10}", "V,deg", "trials", "avg_n", "descent_ok", "dead_end", "ok%");
    let col_cfg = [(10usize, 2.0f64), (14, 3.0), (18, 3.5), (22, 4.0), (26, 4.5), (30, 5.0), (20, 6.0), (16, 8.0)];
    let ctr = 1500;
    for (vv, deg) in col_cfg {
        let (mut ok, mut dead, mut sumn) = (0usize, 0usize, 0usize);
        for _ in 0..ctr {
            let (cls, n) = gen_coloring(vv, deg, &mut rng);
            if cls.is_empty() || n == 0 { continue; }
            sumn += n;
            let (z0, nb) = match solve_affine(&cls, n) { Some(v) => v, None => { dead += 1; continue; } };
            let mut any_ok = false;
            for t in 0..3 {
                let f = md(t + 2);
                if let Some((lam, _e, good)) = descend(&z0, &nb, n, f) {
                    if good {
                        let tt = md(t);
                        let x: Vec<u8> = (0..n).map(|i| md(coord(&z0, &nb, &lam, i) - tt) as u8).collect();
                        assert!(x.iter().all(|&b| b <= 1) && exact_one_sat(&cls, &x), "colouring descent cert invalid");
                        any_ok = true;
                    }
                }
            }
            if any_ok { ok += 1; } else { dead += 1; }
        }
        println!("{:<14} {:>6} {:>8} {:>12} {:>12} {:>9.1}%",
                 format!("{},{:.1}", vv, deg), ctr, sumn / ctr.max(1), ok, dead, 100.0 * ok as f64 / ctr as f64);
    }

    println!("\nReading: 'descent_ok' = sat instances where the polynomial conditional-expectation");
    println!("hyperplane-avoidance constructor reaches a certificate with NO search. 'hard_core' =");
    println!("sat instances where every translate starts with E>=1 AND greedy dead-ends = the exact");
    println!("open implication (manuscript Cor 4 nonlinear membership). phi>0 => forced (always ok).");
}
