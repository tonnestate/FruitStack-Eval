// PNP-001 T362 — the selection vector is the exact missing piece of Cook certificate reconstruction.
//
// Universal residual (Cook–Levin: ANY verifier R compiles to this, format-independent): over F₂,
//   ∀ clause j:  ℓ_j(t) · k_j(t) = 0,   ℓ_j, k_j affine.
// Owner's selection encoding:  (1−s_j)·ℓ_j(t) + s_j·k_j(t) = 0,  s_j ∈ {0,1}.
// For a FIXED side-vector s the system is LINEAR → one GF(2) Gaussian solve = D(w,s) (poly).
// Certificate decomposition y = (A(w), D(w,A(w))): the open piece is A(w) = a GLOBALLY consistent s.
//
// This program shows: (1) D(w,s) is one poly solve; (2) on the owner's instance a greedy clause-local
// selection commits a globally-inconsistent s though a consistent one exists (Lean local_not_global);
// (3) on scalable product-of-affine families, how many s-bits propagation can FORCE (poly, no search)
// vs free (β = the exponent of the s-search) — the format-independent wall. Synthetic data only. Rust only.

#[derive(Clone, Copy)]
struct Aff { mask: u64, c: u8 } // <a,t> + c over F₂
impl Aff {
    fn eval(&self, t: u64) -> u8 { ((self.mask & t).count_ones() as u8 & 1) ^ self.c }
}

/// GF(2) solve of {row_i(t)=0}: a particular solution bitmask (free vars = 0), or None if inconsistent.
fn solve(n: u32, rows: &[(u64, u8)]) -> Option<u64> {
    let mut m: Vec<(u64, u8)> = rows.to_vec();
    let mut where_pivot = vec![usize::MAX; n as usize];
    let mut r = 0usize;
    for col in 0..n as usize {
        let bit = 1u64 << col;
        let mut piv = None;
        for i in r..m.len() { if m[i].0 & bit != 0 { piv = Some(i); break; } }
        let Some(p) = piv else { continue };
        m.swap(r, p);
        for i in 0..m.len() {
            if i != r && m[i].0 & bit != 0 { m[i].0 ^= m[r].0; m[i].1 ^= m[r].1; }
        }
        where_pivot[col] = r;
        r += 1;
    }
    for &(mask, rhs) in &m { if mask == 0 && rhs == 1 { return None; } }
    let mut t = 0u64; // full RREF: each pivot col appears only in its row; free cols = 0
    for col in 0..n as usize {
        let ri = where_pivot[col];
        if ri != usize::MAX && m[ri].1 == 1 { t |= 1u64 << col; }
    }
    Some(t)
}

/// the linear side-system for a fixed selection vector s (bit j of s picks k_j over ℓ_j).
fn side_system(ell: &[Aff], k: &[Aff], s: u64) -> Vec<(u64, u8)> {
    (0..ell.len()).map(|j| {
        let f = if (s >> j) & 1 == 0 { ell[j] } else { k[j] };
        (f.mask, f.c) // f(t)=0  ⟺  <a,t> = c
    }).collect()
}

fn residual_ok(ell: &[Aff], k: &[Aff], t: u64) -> bool {
    (0..ell.len()).all(|j| ell[j].eval(t) * k[j].eval(t) == 0)
}

/// greedy clause-local selection: commit s_j to the first side (preference `prefer_k`) whose hyperplane
/// is consistent with the equations committed so far (no lookahead). None on dead-end. The result is
/// preference-dependent — that IS the obstruction: no clause-local rule is sound without global search.
fn greedy_local(n: u32, ell: &[Aff], k: &[Aff], prefer_k: bool) -> Option<(u64, u64)> {
    let mut acc: Vec<(u64, u8)> = Vec::new();
    let mut s = 0u64;
    for j in 0..ell.len() {
        let try_side = |f: Aff, acc: &[(u64, u8)]| {
            let mut e = acc.to_vec(); e.push((f.mask, f.c)); solve(n, &e).is_some()
        };
        let order = if prefer_k { [(k[j], 1u64), (ell[j], 0)] } else { [(ell[j], 0), (k[j], 1)] };
        let mut committed = false;
        for (f, bit) in order {
            if try_side(f, &acc) { acc.push((f.mask, f.c)); s |= bit << j; committed = true; break; }
        }
        if !committed { return None; } // dead-end: neither side consistent with commitments
    }
    solve(n, &acc).map(|t| (s, t))
}

/// global search: smallest consistent selection vector and its reconstructed certificate.
fn global_search(n: u32, ell: &[Aff], k: &[Aff]) -> Option<(u64, u64)> {
    let m = ell.len();
    (0..(1u64 << m)).find_map(|s| solve(n, &side_system(ell, k, s)).map(|t| (s, t)))
}

/// how many s-bits propagation can FORCE: clause j is forced if one side is UNSAT on the whole space
/// (constant 1), so the other side is mandatory. Free bits β = clauses with both sides satisfiable.
fn forced_bits(n: u32, ell: &[Aff], k: &[Aff]) -> (u32, u32) {
    let sat = |f: Aff| solve(n, &[(f.mask, f.c)]).is_some(); // a single affine eq is SAT unless 0=1
    let mut forced = 0; let mut free = 0;
    for j in 0..ell.len() {
        let (a, b) = (sat(ell[j]), sat(k[j]));
        if a && b { free += 1; } else { forced += 1; }
    }
    (forced, free)
}

// deterministic xorshift
struct Rng(u64);
impl Rng { fn next(&mut self) -> u64 { let mut x=self.0; x^=x<<13; x^=x>>7; x^=x<<17; self.0=x; x } }

fn main() {
    println!("# T362 selection-vector reconstruction (owner directive 2026-12-04), measured\n");

    // --- (1)+(2) owner counterexample: xy=0, (1+x)(1+y)=0, x(1+y)=0 ; unique cert (0,1) ---
    let x = Aff { mask: 0b01, c: 0 };
    let y = Aff { mask: 0b10, c: 0 };
    let x1 = Aff { mask: 0b01, c: 1 }; // 1+x
    let y1 = Aff { mask: 0b10, c: 1 }; // 1+y
    let ell = [x, x1, x];
    let k = [y, y1, y1];

    println!("owner instance (3 clauses, n=2):");
    let mut consistent_s = vec![];
    for s in 0u64..8 {
        if let Some(t) = solve(2, &side_system(&ell, &k, s)) {
            let ok = residual_ok(&ell, &k, t);
            consistent_s.push((s, t, ok));
        }
    }
    for (s, t, ok) in &consistent_s {
        println!("  consistent s={:03b} -> t=(x={},y={})  residual_ok={}", s, t & 1, (t >> 1) & 1, ok);
    }
    let g = global_search(2, &ell, &k).unwrap();
    println!("  global_search: s={:03b} -> cert (x={},y={})  [D(w,s)=1 Gaussian solve]", g.0, g.1 & 1, (g.1 >> 1) & 1);
    for (pref, name) in [(false, "ℓ-first"), (true, "k-first")] {
        match greedy_local(2, &ell, &k, pref) {
            Some((s, t)) if residual_ok(&ell, &k, t) =>
                println!("  greedy_local ({}): s={:03b} cert (x={},y={}) OK", name, s, t & 1, (t >> 1) & 1),
            Some((s, _)) => println!("  greedy_local ({}): s={:03b} solved system but NOT a residual certificate", name, s),
            None => println!("  greedy_local ({}): DEAD-END — a globally-inconsistent side committed though a witness exists", name),
        }
    }
    println!("  => greedy result is preference-dependent: local side-consistency ⊬ certificate (Lean local_not_global).\n");

    // --- (3) scalable families: forcible vs free s-bits (β = s-search exponent) ---
    println!("forcing-complete family (each clause has a constant-1 factor: side forced, β=0):");
    for &nn in &[8u32, 24, 48] {
        // clause j: ℓ_j = x_j (satisfiable), k_j = (1) i.e. the constant 1 (never 0) -> forces side ℓ_j
        let ellf: Vec<Aff> = (0..nn as usize).map(|j| Aff { mask: 1 << j, c: 0 }).collect();
        let kf: Vec<Aff> = (0..nn as usize).map(|_| Aff { mask: 0, c: 1 }).collect(); // constant 1
        let (forced, free) = forced_bits(nn, &ellf, &kf);
        // forced => s determined => one solve
        let s = (0..nn).fold(0u64, |acc, j| if solve(nn, &[(kf[j as usize].mask, kf[j as usize].c)]).is_none() { acc } else { acc }); // k unsat? no. pick ℓ side (s_j=0)
        let t = solve(nn, &side_system(&ellf, &kf, s)).unwrap();
        println!("  n={:>2} m={:>2}: forced={:>2} free(β)={:>2} -> s determined, cert by 1 solve, residual_ok={}",
            nn, nn, forced, free, residual_ok(&ellf, &kf, t));
    }

    println!("\ngeneric product-of-affine family (both sides satisfiable: nothing forced, β=m):");
    let mut rng = Rng(0xDEADBEEF1234);
    for &m in &[4usize, 6, 8, 10] {
        let n = 12u32;
        let (mut free_tot, mut cons_tot, mut trials) = (0u64, 0u64, 0u64);
        for _ in 0..20 {
            let rmask = |r: &mut Rng| (r.next() & ((1 << n) - 1)) | 1; // nonzero
            let ellg: Vec<Aff> = (0..m).map(|_| Aff { mask: rmask(&mut rng), c: (rng.next() & 1) as u8 }).collect();
            let kg: Vec<Aff> = (0..m).map(|_| Aff { mask: rmask(&mut rng), c: (rng.next() & 1) as u8 }).collect();
            let (_f, free) = forced_bits(n, &ellg, &kg);
            let cons = (0..(1u64 << m)).filter(|&s| solve(n, &side_system(&ellg, &kg, s)).is_some()).count() as u64;
            free_tot += free as u64; cons_tot += cons; trials += 1;
        }
        println!("  n=12 m={:>2} (20 inst): avg free(β)={:>4.1}/{}  avg consistent-s={:>6.1} of 2^{}={}  (search is 2^β)",
            m, free_tot as f64 / trials as f64, m, cons_tot as f64 / trials as f64, m, 1u64 << m);
    }

    println!("\n# reading: given a consistent s, the certificate is ONE Gaussian solve, D(w,s), poly & verified.");
    println!("# FORCED s-bits are determined by propagation (poly, no search). FREE bits β are not:");
    println!("# finding a consistent s among the 2^β free assignments is the open step. Generic instances");
    println!("# (and non-affine crypto circuits: AES S-box, RSA/EC/hash/lattice nonlinearity) force 0 bits,");
    println!("# β=m. Determining s poly for ALL R = P=NP. T362 fixes the exact missing piece. No P=NP claim.");
}
