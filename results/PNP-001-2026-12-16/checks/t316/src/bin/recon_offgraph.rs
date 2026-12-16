// Synthetic F3 reconstruction checks; the bounded decoder enumerates remaining colours.

const SAMPLES: usize = 200;
const RANDOM_TRIALS: usize = 32;
const BASE_SEED: u64 = 0x504e_505f_4f46_4631;

struct Rng(u64);

impl Rng {
    fn next(&mut self) -> u64 {
        self.0 = self.0.wrapping_add(0x9e37_79b9_7f4a_7c15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xbf58_476d_1ce4_e5b9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94d0_49bb_1331_11eb);
        z ^ (z >> 31)
    }

    fn f3(&mut self) -> u8 { (self.next() % 3) as u8 }
}

fn add(a: u8, b: u8) -> u8 { (a + b) % 3 }
fn sub(a: u8, b: u8) -> u8 { (a + 3 - b) % 3 }
fn mul(a: u8, b: u8) -> u8 { (a * b) % 3 }

fn rref(mut a: Vec<Vec<u8>>, vars: usize) -> (Vec<Vec<u8>>, Vec<usize>, bool) {
    let rows = a.len();
    let mut pivots = Vec::new();
    let mut rank = 0;
    for col in 0..vars {
        let Some(p) = (rank..rows).find(|&r| a[r][col] != 0) else { continue };
        a.swap(rank, p);
        if a[rank][col] == 2 {
            for j in col..=vars { a[rank][j] = mul(a[rank][j], 2); }
        }
        for r in 0..rows {
            if r != rank {
                let factor = a[r][col];
                if factor != 0 {
                    for j in col..=vars { a[r][j] = sub(a[r][j], mul(factor, a[rank][j])); }
                }
            }
        }
        pivots.push(col);
        rank += 1;
        if rank == rows { break; }
    }
    let consistent = (rank..rows).all(|r| (0..vars).any(|c| a[r][c] != 0) || a[r][vars] == 0);
    (a, pivots, consistent)
}

fn solve(rref: &[Vec<u8>], pivots: &[usize], vars: usize, free_values: &[u8]) -> Vec<u8> {
    let mut x = vec![0; vars];
    let mut free = 0;
    let mut is_pivot = vec![false; vars];
    for &p in pivots { is_pivot[p] = true; }
    for c in 0..vars {
        if !is_pivot[c] { x[c] = free_values[free]; free += 1; }
    }
    for (r, &p) in pivots.iter().enumerate() {
        let mut value = rref[r][vars];
        for c in 0..vars { if c != p { value = sub(value, mul(rref[r][c], x[c])); } }
        x[p] = value;
    }
    x
}

fn mat_vec(h: &[Vec<u8>], y: &[u8]) -> Vec<u8> {
    h.iter().map(|row| row.iter().zip(y).fold(0, |v, (&a, &b)| add(v, mul(a, b)))).collect()
}

fn one_hot(y: &[u8]) -> bool {
    y.len() % 3 == 0 && y.chunks_exact(3).all(|t| t.iter().all(|&v| v <= 1) && t.iter().filter(|&&v| v == 1).count() == 1)
}

// T357 inverse at q=0; the third coordinate enforces a+b+d=1 in F3.
fn morph_colour(c: u8) -> [u8; 3] {
    let b = mul(2, mul(c, sub(c, 1)));
    let a = sub(c, mul(2, b));
    [a, b, sub(1, add(a, b))]
}

fn morph_valid(y: &[u8]) -> bool {
    y.len() % 3 == 0 && y.chunks_exact(3).all(|t| {
        let c = add(t[0], mul(2, t[1]));
        let q = sub(t[1], mul(2, mul(c, sub(c, 1))));
        add(add(t[0], t[1]), t[2]) == 1 && q == 0
    })
}

fn affine_forced_once(h: &[Vec<u8>], s: &[u8], n: usize, triples: usize, fixed: &[Option<u8>]) -> Option<Vec<Option<u8>>> {
    let m = h.len();
    let vars = triples + n - 3 * triples;
    let q_transpose: Vec<Vec<u8>> = (0..triples).filter(|&j| fixed[j].is_none()).map(|j| {
        let mut row: Vec<u8> = h.iter().map(|r| add(add(r[3*j], r[3*j+1]), r[3*j+2])).collect();
        row.push(0);
        row
    }).collect();
    let (q_reduced, q_pivots, _) = rref(q_transpose, m);
    let free_count = m - q_pivots.len();
    let mut consequences = Vec::with_capacity(free_count);
    for f in 0..free_count {
        let mut free = vec![0; free_count]; free[f] = 1;
        let weights = solve(&q_reduced, &q_pivots, m, &free);
        let mut equation = vec![0; vars + 1];
        for (i, row) in h.iter().enumerate() {
            let w = weights[i];
            let mut constant = 0;
            for j in 0..triples {
                if let Some(c) = fixed[j] {
                    for (x, value) in morph_colour(c).iter().enumerate() {
                        constant = add(constant, mul(row[3*j+x], *value));
                    }
                } else {
                    equation[j] = add(equation[j], mul(w, add(mul(2, row[3*j]), row[3*j+1])));
                    constant = add(constant, row[3*j+2]);
                }
            }
            for j in 3*triples..n { equation[triples+j-3*triples] = add(equation[triples+j-3*triples], mul(w, row[j])); }
            equation[vars] = add(equation[vars], mul(w, sub(s[i], constant)));
        }
        consequences.push(equation);
    }
    let (reduced, pivots, consistent) = rref(consequences, vars);
    if !consistent { return None; }
    let mut result = vec![None; triples];
    for (r, &p) in pivots.iter().enumerate() {
        if p < triples && (0..vars).all(|c| c == p || reduced[r][c] == 0) {
            result[p] = Some(reduced[r][vars]);
        }
    }
    Some(result)
}

fn affine_forced(h: &[Vec<u8>], s: &[u8], n: usize, triples: usize) -> Option<Vec<Option<u8>>> {
    let mut fixed = vec![None; triples];
    loop {
        let next = affine_forced_once(h, s, n, triples, &fixed)?;
        let mut changed = false;
        for j in 0..triples {
            if fixed[j].is_none() && next[j].is_some() { fixed[j] = next[j]; changed = true; }
        }
        if changed { continue; }
        for j in 0..triples {
            if fixed[j].is_some() { continue; }
            let mut possible = Vec::new();
            for c in 0..3 {
                fixed[j] = Some(c);
                if affine_forced_once(h, s, n, triples, &fixed).is_some() { possible.push(c); }
            }
            fixed[j] = None;
            if possible.is_empty() { return None; }
            if possible.len() == 1 { fixed[j] = Some(possible[0]); changed = true; break; }
        }
        if !changed { return Some(fixed); }
    }
}

#[test]
fn affine_consequences_identify_forced_values_and_contradictions() {
    assert_eq!(affine_forced(&[vec![1, 2, 0]], &[2], 3, 1), Some(vec![Some(2)]));
    assert_eq!(affine_forced(&[vec![1, 2, 0], vec![1, 2, 0]], &[1, 2], 3, 1), None);
    assert_eq!(affine_forced_once(&[vec![1, 0, 0]], &[1], 3, 1, &[None]), Some(vec![None]));
    assert_eq!(affine_forced(&[vec![1, 1, 2]], &[2], 3, 1), Some(vec![Some(0)]));
    assert_eq!(affine_forced(&[vec![1, 0, 0], vec![0, 1, 0]], &[1, 0], 3, 1), Some(vec![Some(1)]));
    let h = vec![vec![1, 0, 0, 1, 2, 0], vec![0, 1, 0, 1, 0, 0], vec![0, 0, 0, 0, 1, 0]];
    assert_eq!(affine_forced(&h, &[0, 0, 1], 6, 2), Some(vec![Some(1), Some(2)]));
    assert_eq!(decode_bounded_nonlinear(&[], &[], 3, 1), Some(vec![0, 0, 1]));
    assert_eq!(decode_bounded_nonlinear(&[vec![]], &[1], 0, 0), None);
}

fn decode_bounded_nonlinear(h: &[Vec<u8>], s: &[u8], n: usize, triples: usize) -> Option<Vec<u8>> {
    assert!(triples <= n / 3 && h.len() == s.len());
    assert!(s.iter().all(|&x| x < 3) && h.iter().all(|r| r.len() == n && r.iter().all(|&x| x < 3)));
    let forced = affine_forced(h, s, n, triples)?;
    let active: Vec<usize> = (0..triples).filter(|&j| h.iter().any(|r| add(add(r[3*j], r[3*j+1]), r[3*j+2]) != 0)).collect();
    let linear: Vec<usize> = (0..triples).filter(|j| !active.contains(j)).collect();
    let search: Vec<usize> = active.iter().copied().filter(|&j| forced[j].is_none()).collect();
    let vars = linear.len() + n - 3 * triples;
    let mut digits = vec![0u8; search.len()];
    let mut colours: Vec<u8> = forced.iter().map(|x| x.unwrap_or(0)).collect();
    loop {
        for (&j, &c) in search.iter().zip(&digits) { colours[j] = c; }
        let augmented: Vec<Vec<u8>> = h.iter().zip(s).map(|(row, &rhs)| {
            let mut constant = 0;
            for &j in &active {
                let t = morph_colour(colours[j]);
                for x in 0..3 { constant = add(constant, mul(row[3*j+x], t[x])); }
            }
            let mut equation = Vec::with_capacity(vars + 1);
            for &j in &linear {
                equation.push(add(mul(2, row[3*j]), row[3*j+1]));
                constant = add(constant, row[3*j+2]);
            }
            equation.extend_from_slice(&row[3*triples..]);
            equation.push(sub(rhs, constant));
            equation
        }).collect();
        let (reduced, pivots, consistent) = rref(augmented, vars);
        if consistent {
            let solution = solve(&reduced, &pivots, vars, &vec![0; vars - pivots.len()]);
            let mut y = vec![0; n];
            for &j in &active { y[3*j..3*j+3].copy_from_slice(&morph_colour(colours[j])); }
            for (&j, &c) in linear.iter().zip(&solution) { y[3*j..3*j+3].copy_from_slice(&morph_colour(c)); }
            y[3*triples..].copy_from_slice(&solution[linear.len()..]);
            assert!(one_hot(&y[..3*triples]) && mat_vec(h, &y) == s);
            return Some(y);
        }
        let mut i = 0;
        while i < digits.len() && digits[i] == 2 { digits[i] = 0; i += 1; }
        if i == digits.len() { return None; }
        digits[i] += 1;
    }
}

#[test]
fn linked_colour_chain_has_exponential_fixed_order_search_prefix() {
    let t = 8;
    let mut h = vec![];
    for i in 0..t-1 {
        let mut a = vec![0; 3*t]; a[3*(i+1)] = 1; a[3*i+2] = 2; h.push(a);
        let mut b = vec![0; 3*t]; b[3*(i+1)+1] = 1; b[3*i] = 2; h.push(b);
    }
    let s = vec![0; h.len()];
    assert_eq!(affine_forced(&h, &s, 3*t, t), Some(vec![None; t]));
    let mut first = None;
    for mut ordinal in 0..3usize.pow(t as u32) {
        let index = ordinal;
        let mut y = Vec::new();
        for _ in 0..t { y.extend_from_slice(&morph_colour((ordinal % 3) as u8)); ordinal /= 3; }
        if mat_vec(&h, &y) == s { first = Some(index); break; }
    }
    let first = first.expect("three rotations are satisfiable");
    assert!(first >= 2 * 3usize.pow(t as u32 - 2));
    assert!(decode_bounded_nonlinear(&h, &s, 3*t, t).is_some());
    println!("t={t}: first satisfying zero-based branch={first}");
}

#[test]
fn bounded_decoder_exhausts_all_two_row_one_triple_systems() {
    for mut code in 0..3u32.pow(8) {
        let mut h = vec![vec![0; 3]; 2];
        for row in &mut h { for value in row { *value = (code % 3) as u8; code /= 3; } }
        let s = vec![(code % 3) as u8, ((code / 3) % 3) as u8];
        let expected = (0..3).any(|position| {
            let mut y = vec![0; 3]; y[position] = 1;
            mat_vec(&h, &y) == s
        });
        let result = decode_bounded_nonlinear(&h, &s, 3, 1);
        assert_eq!(result.is_some(), expected, "h={h:?}, s={s:?}");
        if let Some(y) = result { assert!(one_hot(&y) && mat_vec(&h, &y) == s); }
    }
}

#[test]
fn bounded_decoder_matches_exhaustive_original_relation() {
    for seed in 0..500u64 {
        let mut rng = Rng(seed);
        let n = 6;
        let h: Vec<Vec<u8>> = (0..3).map(|_| (0..n).map(|_| rng.f3()).collect()).collect();
        let s: Vec<u8> = (0..3).map(|_| rng.f3()).collect();
        let expected = (0..3).any(|a| (0..3).any(|b| {
            let mut y = vec![0; n];
            y[a] = 1;
            y[3 + b] = 1;
            mat_vec(&h, &y) == s
        }));
        let actual = decode_bounded_nonlinear(&h, &s, n, 2);
        assert_eq!(actual.is_some(), expected, "seed {seed}");
        if let Some(y) = actual { assert!(one_hot(&y) && mat_vec(&h, &y) == s); }
    }
}

#[test]
fn bounded_decoder_mixed_affine_and_nonlinear_with_leftover() {
    let mut satisfiable = 0;
    let mut unsatisfiable = 0;
    for k in 0..=2 {
        for seed in 0..200u64 {
            let mut rng = Rng(seed ^ 0x321f_edba);
            let n = 7;
            let h: Vec<Vec<u8>> = (0..3).map(|_| {
                let mut row = vec![];
                for j in 0..2 {
                    let a = rng.f3(); let b = rng.f3();
                    let c = if j < k { rng.f3() } else { sub(0, add(a, b)) };
                    row.extend([a, b, c]);
                }
                row.push(rng.f3());
                row
            }).collect();
            let s: Vec<u8> = (0..3).map(|_| rng.f3()).collect();
            let expected = (0..3).any(|a| (0..3).any(|b| (0..3).any(|tail| {
                let mut y = vec![0; n]; y[a] = 1; y[3 + b] = 1; y[6] = tail;
                mat_vec(&h, &y) == s
            })));
            if expected { satisfiable += 1; } else { unsatisfiable += 1; }
            let actual = decode_bounded_nonlinear(&h, &s, n, 2);
            assert_eq!(actual.is_some(), expected, "k {k} seed {seed}");
            if let Some(y) = actual { assert!(one_hot(&y[..6]) && mat_vec(&h, &y) == s); }
        }
    }
    assert!(satisfiable > 0 && unsatisfiable > 0);
    println!("mixed cases: {satisfiable} satisfiable, {unsatisfiable} unsatisfiable");
}

fn random_full_rank_h(rng: &mut Rng, checks: usize, n: usize) -> Vec<Vec<u8>> {
    loop {
        let h: Vec<Vec<u8>> = (0..checks).map(|_| (0..n).map(|_| rng.f3()).collect()).collect();
        let augmented: Vec<Vec<u8>> = h.iter().map(|row| { let mut r = row.clone(); r.push(0); r }).collect();
        let (_, pivots, _) = rref(augmented, n);
        if pivots.len() == checks { return h; }
    }
}

fn instance(n: usize, seed: u64, planted_one_hot: bool) -> (Vec<Vec<u8>>, Vec<u8>, Vec<u8>, Vec<Vec<u8>>, Vec<usize>) {
    let k = n / 2;
    let mut rng = Rng(seed);
    let y: Vec<u8> = if planted_one_hot {
        let triples = n / 3;
        let mut y = vec![0; n];
        for t in 0..triples { y[3 * t + (rng.next() as usize % 3)] = 1; }
        for v in y.iter_mut().skip(triples * 3) { *v = rng.f3(); }
        y
    } else { (0..n).map(|_| rng.f3()).collect() };
    let h = random_full_rank_h(&mut rng, n - k, n);
    let s = mat_vec(&h, &y);
    let mut aug = h.clone();
    for (row, &rhs) in aug.iter_mut().zip(&s) { row.push(rhs); }
    let (reduced, pivots, consistent) = rref(aug, n);
    assert!(consistent && pivots.len() == n - k);
    (h, s, y, reduced, pivots)
}

fn main() {
    assert!(!one_hot(&[1, 2, 2]));
    assert!(!rref(vec![vec![1, 0], vec![1, 1]], 1).2);
    for c in 0..3 {
        let t = morph_colour(c);
        assert!(one_hot(&t) && add(t[0], mul(2, t[1])) == c);
    }
    println!("Synthetic F3 certificate reconstruction off graph-colouring");
    println!("R((H,s),y)=1 iff H*y=s over F3; H is uniformly sampled conditional on full row rank.");
    println!("Seeded SplitMix64-style RNG uses wrapping arithmetic; n=8,16,32,48; k=n/2; N={SAMPLES} each.");
    println!("A1 uses free variables 0. A2 planted y satisfies one-hot on floor(n/3) triples over first 3*floor(n/3) coordinates.");
    println!("A2 best-of means any hit among {RANDOM_TRIALS} independent uniform assignments to free variables; no nullspace enumeration.");
    println!();
    println!("A1: pure affine reconstruction, independent matrix-vector verification");
    println!(" n  k  solved  fraction  Landau");
    for n in [8, 16, 32, 48] {
        let k = n / 2;
        let mut solved = 0;
        for sample in 0..SAMPLES {
            let seed = BASE_SEED ^ ((n as u64) << 32) ^ (sample as u64).wrapping_mul(0xd6e8_feb8_6659_fd93);
            let (h, s, _, reduced, pivots) = instance(n, seed, false);
            let candidate = solve(&reduced, &pivots, n, &vec![0; k]);
            if mat_vec(&h, &candidate) == s { solved += 1; }
        }
        println!("{n:>2} {k:>3} {solved:>4}/{SAMPLES}  {:>7.3}  O(n^3)", solved as f64 / SAMPLES as f64);
    }
    println!();
    println!("A2: affine solution AND one-hot overlay (same independent H*y check)");
    println!(" n  triples  particular success/failure  best-of-{RANDOM_TRIALS} success/failure");
    for n in [8, 16, 32, 48] {
        let k = n / 2;
        let triples = n / 3;
        let mut particular = 0;
        let mut best = 0;
        for sample in 0..SAMPLES {
            let seed = BASE_SEED ^ 0xa2a2_0000_0000_0000 ^ ((n as u64) << 32) ^ (sample as u64).wrapping_mul(0xa076_1d64_78bd_642f);
            let (h, s, planted, reduced, pivots) = instance(n, seed, true);
            assert!(one_hot(&planted[..triples * 3]) && mat_vec(&h, &planted) == s);
            let zero = vec![0; k];
            let candidate = solve(&reduced, &pivots, n, &zero);
            assert_eq!(one_hot(&candidate[..triples * 3]), morph_valid(&candidate[..triples * 3]));
            let affine_and_overlay = mat_vec(&h, &candidate) == s && one_hot(&candidate[..triples * 3]);
            particular += usize::from(affine_and_overlay);
            let mut found = false;
            let mut rng = Rng(seed ^ 0x4f1b_bcdd_9a13_7e21);
            for _ in 0..RANDOM_TRIALS {
                let free: Vec<u8> = (0..k).map(|_| rng.f3()).collect();
                let candidate = solve(&reduced, &pivots, n, &free);
                assert_eq!(one_hot(&candidate[..triples * 3]), morph_valid(&candidate[..triples * 3]));
                found |= mat_vec(&h, &candidate) == s && one_hot(&candidate[..triples * 3]);
            }
            best += usize::from(found);
        }
        println!("{n:>2} {triples:>7}  {particular:>3}/{SAMPLES} success, {:>3}/{SAMPLES} fail  {best:>3}/{SAMPLES} success, {:>3}/{SAMPLES} fail", SAMPLES - particular, SAMPLES - best);
    }
    println!();
    println!("Complexity: F3 RREF/back-substitution is O((n-k)^2*n + (n-k)*n) = O(n^3) field operations.");
    println!("Generating/rejecting rank-deficient H has expected O(n^3) work at these dimensions; A2's fixed 32 trials remain O(n^3).");
    println!("A2 failures are honest failures of this affine candidate sampler on satisfiable planted instances; they motivate examining combinatorial choice operators, not a P=NP claim.");
    println!("A3: sample 32 T357 colour coordinates with q=0; verify original one-hot and H*y=s");
    println!("Paired A2 candidates: T357 q=0 plus affine triple sums matched exact one-hot on every candidate.");
    for n in [8, 16, 32, 48] {
        let triples = n / 3;
        let mut hits = 0;
        for sample in 0..SAMPLES {
            let seed = BASE_SEED ^ 0xa2a2_0000_0000_0000 ^ ((n as u64) << 32) ^ (sample as u64).wrapping_mul(0xa076_1d64_78bd_642f);
            let (h, s, _, _, _) = instance(n, seed, true);
            let mut rng = Rng(seed ^ 0x4133_5f6d_6f72_7068);
            let mut found = false;
            for _ in 0..RANDOM_TRIALS {
                let mut y = Vec::with_capacity(n);
                for _ in 0..triples { y.extend_from_slice(&morph_colour(rng.f3())); }
                while y.len() < n { y.push(rng.f3()); }
                assert!(one_hot(&y[..triples * 3]));
                found |= mat_vec(&h, &y) == s;
            }
            hits += usize::from(found);
        }
        println!("{n:>2} {triples:>7}  {hits:>3}/{SAMPLES} success, {:>3}/{SAMPLES} fail", SAMPLES - hits);
    }
    println!("A3 samples one-hot colours directly; it does not solve the transformed non-linear constraints. Fixed-trial cost O(n^2) per instance after generation.");
    println!("A3 affine subclass: every H row sums to zero within every one-hot triple");
    for n in [8, 16, 32, 48] {
        let triples = n / 3;
        let vars = triples + n % 3;
        let mut hits = 0;
        for sample in 0..SAMPLES {
            let mut rng = Rng(BASE_SEED ^ 0xa4a4_0000_0000_0000 ^ ((n as u64) << 32) ^ sample as u64);
            let mut planted = Vec::with_capacity(n);
            for _ in 0..triples { planted.extend_from_slice(&morph_colour(rng.f3())); }
            while planted.len() < n { planted.push(rng.f3()); }
            let h: Vec<Vec<u8>> = (0..n / 2).map(|_| {
                let mut row = Vec::with_capacity(n);
                for _ in 0..triples { let a = rng.f3(); let b = rng.f3(); row.extend([a, b, sub(0, add(a, b))]); }
                while row.len() < n { row.push(rng.f3()); }
                row
            }).collect();
            let s = mat_vec(&h, &planted);
            let augmented: Vec<Vec<u8>> = h.iter().zip(&s).map(|(row, &rhs)| {
                let mut a = Vec::with_capacity(vars + 1);
                let mut constant = 0;
                for t in row[..triples * 3].chunks_exact(3) {
                    a.push(add(mul(2, t[0]), t[1]));
                    constant = add(constant, t[2]);
                }
                a.extend_from_slice(&row[triples * 3..]);
                a.push(sub(rhs, constant));
                a
            }).collect();
            let (reduced, pivots, consistent) = rref(augmented, vars);
            assert!(consistent);
            let coordinates = solve(&reduced, &pivots, vars, &vec![0; vars - pivots.len()]);
            let mut y = Vec::with_capacity(n);
            for &c in &coordinates[..triples] { y.extend_from_slice(&morph_colour(c)); }
            y.extend_from_slice(&coordinates[triples..]);
            assert!(one_hot(&y[..triples * 3]) && mat_vec(&h, &y) == s);
            hits += 1;
        }
        println!("{n:>2} {hits:>3}/{SAMPLES} valid certificates");
    }
}
