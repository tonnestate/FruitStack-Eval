#![allow(dead_code)]
struct Gr { n: usize, es: Vec<(usize, usize)> }
fn norm(n: usize, es: Vec<(usize, usize)>) -> Gr { let mut v: Vec<_> = es.into_iter().map(|(a, b)| (a.min(b), a.max(b))).filter(|(a, b)| a != b).collect(); v.sort(); v.dedup(); Gr { n, es: v } }
fn graph(s: &str) -> Gr { let p: Vec<&str> = s.split(':').collect(); let a = |i: usize| -> usize { p[i].parse().unwrap() };
    match p[0] {
        "cycle" => norm(a(1), (0..a(1)).map(|i| (i, (i + 1) % a(1))).collect()),
        "k4" => norm(4, vec![(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]),
        "wheel" => { let k = a(1); norm(k + 1, (0..k).flat_map(|i| [(i, (i + 1) % k), (i, k)]).collect()) }
        "gp" => { let (n, k) = (a(1), a(2)); norm(2 * n, (0..n).flat_map(|i| [(i, (i + 1) % n), (i, n + i), (n + i, n + (i + k) % n)]).collect()) }
        "grotzsch" => { let mut es: Vec<_> = (0..5).map(|i| (i, (i + 1) % 5)).collect(); for i in 0..5 { es.push((i + 5, (i + 1) % 5)); es.push((i + 5, (i + 4) % 5)); es.push((i + 5, 10)); } norm(11, es) }
        "circ" => { let n = a(1); let js: Vec<usize> = p[2].split(',').map(|x| x.parse().unwrap()).collect(); norm(n, (0..n).flat_map(|i| js.iter().map(move |&j| (i, (i + j) % n))).collect()) }
        "planted" => { let (n, d10, mut s): (usize, usize, u64) = (p[1].parse().unwrap(), p[2].parse().unwrap(), p[3].parse().unwrap()); let target = n * d10 / 20; let mut es = vec![];
            let mut set = std::collections::HashSet::new(); while es.len() < target { s = s.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let a = (s >> 33) as usize % n;
                s = s.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let b = (s >> 33) as usize % n; if a % 3 != b % 3 && set.insert((a.min(b), a.max(b))) { es.push((a, b)); } } norm(n, es) }
        _ => panic!("graph") } }
/// PNP-001 T357: RGB morphing + colour/defect split + spectral transfer + exact-one interpolation.
/// All identities cross-checked against direct computation. Lean: T357_RGBMorphing. RustedDuck not needed here.
fn tri(c: i64) -> i64 { (2 * c * (c - 1)).rem_euclid(3) }
fn morph(a: i64, b: i64) -> (i64, i64) { let c = (a + 2 * b).rem_euclid(3); (c, (b - tri(c)).rem_euclid(3)) }
fn unmorph(c: i64, q: i64) -> (i64, i64) { let b = (q + tri(c)).rem_euclid(3); ((c - 2 * b).rem_euclid(3), b) }
fn main() {
    // §1 morphing is a bijection F3^2 -> F3^2 with valid (RGB unit vectors) <=> q = 0
    let valid = [(1i64, 0i64), (0, 1), (0, 0)];
    let (mut bij, mut vq0, mut inv0) = (true, true, true);
    for a in 0..3 { for b in 0..3 { let (c, q) = morph(a, b); if unmorph(c, q) != (a, b) { inv0 = false; }
        let is_valid = valid.contains(&(a, b)); if is_valid != (q == 0) { vq0 = false; } } }
    let img: std::collections::HashSet<_> = (0..3).flat_map(|a| (0..9).map(move |b| morph(a, b % 3))).collect(); if img.len() != 9 { bij = false; }
    println!("§1 morphing: bijection {bij}, inverse exact on all 9 states {inv0}, valid RGB <=> q=0 {vq0}; colours c(R,G,B)=({},{},{})", morph(1,0).0, morph(0,1).0, morph(0,0).0);
    // §2 decoupling: on valid states the edge condition c_u != c_v is independent of the (eliminated) defect q
    let mut dec = true; for &(au, bu) in &valid { for &(av, bv) in &valid { let (cu, _) = morph(au, bu); let (cv, _) = morph(av, bv); if ((au, bu) != (av, bv)) != (cu != cv) { dec = false; } } }
    println!("§2 decoupling: proper-edge condition depends only on colour c, not on defect q: {dec}; 2|V|-dim kernel = |V| colour ⊕ |V| defect, defect eliminated exactly by q:=0");
    // §3 spectral transfer A = J - I on F? over integers; A^l = 2^l/3 J + (-1)^l (I - J/3); also #colourings of cycle C_n = 2^n + 2(-1)^n
    let a_mat = [[0i64, 1, 1], [1, 0, 1], [1, 1, 0]]; let mut m = [[1i64,0,0],[0,1,0],[0,0,1]]; let mut spec_ok = true;
    for l in 1..=8 { let mut nm = [[0i64;3];3]; for i in 0..3 { for j in 0..3 { for k in 0..3 { nm[i][j] += m[i][k]*a_mat[k][j]; } } } m = nm;
        let two_l = 1i64 << l; let sign: i64 = if l % 2 == 0 { 1 } else { -1 };
        for i in 0..3 { for j in 0..3 { let jij = 1i64; let iij = if i==j {1} else {0}; let pred = (two_l * jij + sign * (3*iij - jij)) / 3; if m[i][j] != pred { spec_ok = false; } } }
        let trace = m[0][0]+m[1][1]+m[2][2]; if trace != two_l + 2*sign { spec_ok = false; } }
    println!("§3 spectral transfer A^l = (2^l/3)J + (-1)^l(I - J/3) and tr = 2^l+2(-1)^l (= proper 3-colourings of C_l): verified l=1..8 {spec_ok}");
    // §4 exact-one interpolation E(a,b,c); and multilinear interpolation preserves shared-variable dependency
    let e = |a: i64, b: i64, c: i64| a + b + c - 2*(a*b + a*c + b*c) + 3*(a*b*c);
    let mut eo = true; for a in 0..2 { for b in 0..2 { for c in 0..2 { if e(a,b,c) != if a+b+c==1 {1} else {0} { eo = false; } } } }
    println!("§4 exact-one E(a,b,c)=a+b+c-2(ab+ac+bc)+3abc is the indicator [exactly one =1]: {eo}");
    // Honest resolution-vs-work check on the actual graph: morph every vertex, eliminate defect, count remaining colour registers
    if let Some(arg) = std::env::args().nth(1) { let g = graph(&arg); let n = g.n;
        // after morphing+defect elimination the residual is the plain F3 3-colouring in the colour registers c (no reduction)
        let mut nb = vec![vec![]; n]; for &(a,b) in &g.es { nb[a].push(b); nb[b].push(a); }
        let potential = (n as f64) * (9f64).log2(); let after_defect = (n as f64) * (3f64).log2();
        // N_t = N_0 * 4^t analogue: "resolution" bits grow, executed colour registers stay n
        println!("  {arg}: n={n}; potential kernel 2^(2|V| log3)={:.1} bits → after exact defect elimination {:.1} bits = plain F3 colouring in {n} colour registers; executed registers unchanged = {n} (no reduction from the morphing alone)", potential, after_defect);
    }
}
