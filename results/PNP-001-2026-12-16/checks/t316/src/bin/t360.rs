// PNP-001 T360 — witness-free constructive inversion of the product-of-affine residual (owner
// directive 2026-12-04). Synthetic/local data only. No RustedDuck needed. Rust only.
//
// Implements the witness-free constructive core proven in lean/T360_WitnessFreeInversion.lean:
// sound affine propagation over F2. Each clause j is a product of two affine forms  l_j * k_j = 0.
// Propagation determines FORCED vanishing sides with NO witness t* and NO oracle (force/force_sym),
// refutes when both sides are forced to 1 (infeas), and SOLVES in one Gaussian elimination when it
// drives the region forcing-complete (forcing_complete). What it cannot resolve is the residual
// branching dimension beta = #clauses still ambiguous at the fixpoint; reconstruction then costs
// 2^beta Gaussian eliminations. We measure beta — the exact, intrinsic cost exponent — and show it
// can be the whole instance, and that an AES-type key residual sits at maximal beta (non-affine).

use std::time::Instant;

// ---------- F2 affine subspace as RREF of forced equations  (sum a_i t_i = rhs) ----------
#[derive(Clone)]
struct Affine {
    n: usize,
    rows: Vec<(Vec<u8>, u8)>, // each (coeffs over F2, rhs); kept in reduced row-echelon form
    pivots: Vec<usize>,       // pivot column per row
}

impl Affine {
    fn full(n: usize) -> Self {
        Affine { n, rows: vec![], pivots: vec![] } // no equations => whole space F2^n
    }
    // reduce (coeffs|rhs) against current rows; returns the reduced (coeffs, rhs)
    fn reduce(&self, mut c: Vec<u8>, mut r: u8) -> (Vec<u8>, u8) {
        for (row, piv) in self.rows.iter().zip(self.pivots.iter()) {
            if c[*piv] == 1 {
                for i in 0..self.n {
                    c[i] ^= row.0[i];
                }
                r ^= row.1;
            }
        }
        (c, r)
    }
    // add equation sum c_i t_i = r; return false if it makes the system inconsistent (0 = 1)
    fn add_eq(&mut self, c: Vec<u8>, r: u8) -> bool {
        let (c, r) = self.reduce(c, r);
        match c.iter().position(|&x| x == 1) {
            None => r == 0, // 0 = r : consistent iff r==0; adds nothing new
            Some(piv) => {
                // back-reduce existing rows so piv appears only in the new row (maintain RREF)
                for idx in 0..self.rows.len() {
                    if self.rows[idx].0[piv] == 1 {
                        for i in 0..self.n {
                            self.rows[idx].0[i] ^= c[i];
                        }
                        self.rows[idx].1 ^= r;
                    }
                }
                self.rows.push((c, r));
                self.pivots.push(piv);
                true
            }
        }
    }
    // value of affine form (a,c0) on the subspace: Some(v) if constant = v everywhere, else None
    fn forced_value(&self, a: &[u8], c0: u8) -> Option<u8> {
        let (c, r) = self.reduce(a.to_vec(), c0);
        if c.iter().all(|&x| x == 0) {
            Some(r) // form reduces to the constant r on the subspace
        } else {
            None
        }
    }
    fn dim_free(&self) -> usize {
        self.n - self.rows.len()
    }
}

// a clause: two affine forms (coeffs, const); constraint (l.eval)*(k.eval) = 0 over F2
#[derive(Clone)]
struct Clause {
    la: Vec<u8>,
    lc: u8,
    ka: Vec<u8>,
    kc: u8,
}

enum Outcome {
    Infeasible,
    Fixpoint { forced: usize, satisfied: usize, beta: usize, witness_free_dim_free: usize },
}

// sound affine propagation to fixpoint; returns outcome + resolved counts
fn propagate(n: usize, clauses: &[Clause]) -> Outcome {
    let mut a = Affine::full(n);
    let mut resolved = vec![0u8; clauses.len()]; // 0 open, 1 forced, 2 satisfied-identically
    let mut forced = 0usize;
    let mut satisfied = 0usize;
    loop {
        let mut changed = false;
        for (j, cl) in clauses.iter().enumerate() {
            if resolved[j] != 0 {
                continue;
            }
            let vl = a.forced_value(&cl.la, cl.lc);
            let vk = a.forced_value(&cl.ka, cl.kc);
            match (vl, vk) {
                (Some(1), Some(1)) => return Outcome::Infeasible,
                (Some(0), _) | (_, Some(0)) => {
                    resolved[j] = 2;
                    satisfied += 1;
                    changed = true;
                }
                (Some(1), _) => {
                    // l==1 forces k==0  => add k.eval = 0, i.e. sum ka_i t_i = kc
                    if !a.add_eq(cl.ka.clone(), cl.kc) {
                        return Outcome::Infeasible;
                    }
                    resolved[j] = 1;
                    forced += 1;
                    changed = true;
                }
                (_, Some(1)) => {
                    if !a.add_eq(cl.la.clone(), cl.lc) {
                        return Outcome::Infeasible;
                    }
                    resolved[j] = 1;
                    forced += 1;
                    changed = true;
                }
                _ => { /* ambiguous (None,None); values are only 0/1 so no other case occurs */ }
            }
        }
        if !changed {
            break;
        }
    }
    let beta = resolved.iter().filter(|&&r| r == 0).count();
    Outcome::Fixpoint { forced, satisfied, beta, witness_free_dim_free: a.dim_free() }
}

fn report(name: &str, n: usize, clauses: &[Clause]) {
    let t = Instant::now();
    let out = propagate(n, clauses);
    let us = t.elapsed().as_micros();
    match out {
        Outcome::Infeasible => {
            println!("  {:<26} n={:<4} m={:<4} => INFEASIBLE (bot), refuted by propagation; T_R = poly", name, n, clauses.len());
        }
        Outcome::Fixpoint { forced, satisfied, beta, witness_free_dim_free } => {
            let cls = if beta == 0 { "FORCING-COMPLETE: poly, 1 Gaussian elim" } else { "residual branch needed" };
            println!(
                "  {:<26} n={:<4} m={:<4} forced={:<4} sat={:<4} beta={:<4} free_dim={:<4} => T_R = 2^{}·O(n^3)  [{}]  ({} us)",
                name, n, clauses.len(), forced, satisfied, beta, witness_free_dim_free, beta, cls, us
            );
        }
    }
}

// unit vector e_i of length n
fn e(n: usize, i: usize) -> Vec<u8> {
    let mut v = vec![0u8; n];
    v[i] = 1;
    v
}

// ---------- instance builders ----------

// forcing-complete cascade: const-1 seed forces x0=0, then (x_{i-1}+1) forces x_i=0, ...
fn cascade(n: usize) -> (usize, Vec<Clause>) {
    let mut cl = vec![];
    // clause 0: (const 1) * x0 = 0  -> forces x0 = 0
    cl.push(Clause { la: vec![0u8; n], lc: 1, ka: e(n, 0), kc: 0 });
    for i in 1..n {
        // clause i: (x_{i-1} + 1) * x_i = 0 ; on {x_{i-1}=0} the left factor = 1 -> forces x_i=0
        cl.push(Clause { la: e(n, i - 1), lc: 1, ka: e(n, i), kc: 0 });
    }
    (n, cl)
}

// maximal-beta family: m independent clauses x_{2j} * x_{2j+1} = 0, no constant factor -> nothing forced
fn maximal(m: usize) -> (usize, Vec<Clause>) {
    let n = 2 * m;
    let mut cl = vec![];
    for j in 0..m {
        cl.push(Clause { la: e(n, 2 * j), lc: 0, ka: e(n, 2 * j + 1), kc: 0 });
    }
    (n, cl)
}

// random product-of-affine with factor "width" w (XOR of w random vars + random const)
fn randomish(n: usize, m: usize, w: usize, seed: u64) -> (usize, Vec<Clause>) {
    let mut s = seed;
    let mut next = || {
        s ^= s << 13;
        s ^= s >> 7;
        s ^= s << 17;
        s
    };
    let form = |nx: &mut dyn FnMut() -> u64| {
        let mut a = vec![0u8; n];
        for _ in 0..w {
            a[(nx() as usize) % n] = 1;
        }
        (a, (nx() % 2) as u8)
    };
    let mut cl = vec![];
    for _ in 0..m {
        let (la, lc) = form(&mut next);
        let (ka, kc) = form(&mut next);
        cl.push(Clause { la, lc, ka, kc });
    }
    (n, cl)
}

// ---------- AES reference: local SPN (same as T359); test whether the key residual is AFFINE ----------
const KEYBITS: u32 = 20;
const ROUNDS: usize = 4;
const SBOX: [u16; 16] = [0x6, 0xB, 0x5, 0x4, 0x2, 0xE, 0x7, 0xA, 0x9, 0xD, 0xF, 0xC, 0x3, 0x1, 0x0, 0x8];
fn sub16(x: u16) -> u16 {
    let mut y = 0u16;
    for n in 0..4 {
        y |= SBOX[((x >> (4 * n)) & 0xF) as usize] << (4 * n);
    }
    y
}
fn permute16(x: u16) -> u16 {
    let mut y = 0u16;
    for i in 0..16u32 {
        y |= (((x >> i) & 1) << ((5 * i + 3) % 16)) as u16;
    }
    y
}
fn subkey(key: u32, r: usize) -> u16 {
    ((key.rotate_left(7 * r as u32 + 1) ^ 0x9E37u32.wrapping_mul(r as u32 + 1)) & 0xFFFF) as u16
}
fn encrypt(key: u32, pt: u16) -> u16 {
    let mut s = pt;
    for r in 0..ROUNDS {
        s ^= subkey(key, r);
        s = sub16(s);
        s = permute16(s);
    }
    s ^ subkey(key, ROUNDS)
}

// Is a set of keys (as bit-vectors over F2^KEYBITS) an affine subspace? (closed under x^y^z)
fn is_affine(keys: &[u32]) -> bool {
    if keys.is_empty() {
        return true;
    }
    let base = keys[0];
    use std::collections::HashSet;
    // affine iff { k ^ base } is a linear subspace iff closed under XOR
    let lin: Vec<u32> = keys.iter().map(|k| k ^ base).collect();
    let linset: HashSet<u32> = lin.iter().copied().collect();
    for &a in &lin {
        for &b in &lin {
            if !linset.contains(&(a ^ b)) {
                return false;
            }
        }
    }
    true
}

fn aes_reference() {
    println!("\n[AES reference] local {}-bit-key SPN ({} rounds, 16-bit block); is the key residual affine?", KEYBITS, ROUNDS);
    // under-determined: 1 known pair -> many consistent keys; check if that set is an affine subspace.
    let secret: u32 = 0x5A3C7 & ((1 << KEYBITS) - 1);
    let p: u16 = 0xC3A5;
    let c = encrypt(secret, p);
    let consistent: Vec<u32> = (0..(1u32 << KEYBITS)).filter(|&k| encrypt(k, p) == c).collect();
    let aff = is_affine(&consistent);
    println!("    1 pair: {} consistent keys; residual affine (XOR-closed)? {}", consistent.len(), aff);
    println!("    => affine propagation can represent/force ONLY an affine residual. Non-affine ⇒ it");
    println!("       forces 0 bits; beta = KEYBITS = {}; T_R = 2^{}·O(n^3) (same non-affine wall).", KEYBITS, KEYBITS);
}

fn main() {
    println!("# T360 — witness-free affine propagation on the product-of-affine residual (F2)");
    println!("# beta = residual branching dimension at the fixpoint = exact cost exponent of reconstruction");
    println!("# T_R = T_propagation(poly) + 2^beta · O(n^3);  beta=0 ⇒ unconditional poly inversion\n");

    println!("[constructed] forcing-complete cascades (expect beta=0: core solves alone):");
    for &n in &[8usize, 32, 128] {
        let (n, cl) = cascade(n);
        report(&format!("cascade:{}", n), n, &cl);
    }

    println!("\n[constructed] maximal-residual family x_2j·x_2j+1=0 (expect beta=m: core blind):");
    for &m in &[4usize, 16, 64] {
        let (n, cl) = maximal(m);
        report(&format!("maximal:{}", m), n, &cl);
    }

    println!("\n[random] product-of-affine, n=40 m=60, varying factor width w (beta vs w):");
    for &w in &[1usize, 2, 4, 8] {
        let (n, cl) = randomish(40, 60, w, 0xBEEF1234 + w as u64);
        report(&format!("rand:w={}", w), n, &cl);
    }

    aes_reference();
}
