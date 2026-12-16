// PNP-001 T342 — quantum Krylov compression and coherent Gaussian elimination (owner directive 2026-12-04; Claude).
// Lean: lean/T342_KrylovFilter.lean (dim K ≤ m+1, exact filter ∏(1 − H/j), latent coordinates = histogram N_j),
// lean/T341_CertifiedAlgebraicAutoencoder.lean (integer gap, Schur criterion, coordinate-latent obstruction).
// (1) exact energy histogram N_j of H = Σ_s Π_{L(s)=0} over (F₂²)^n (domain + edge constraints) by frontier
//     dynamic programming (no state enumeration of (F₂²)^n; cost 4^frontier · m);
// (2) resource accounting: Krylov dimension, latent qubits, ground overlap N₀/4ⁿ, amplitude amplification;
// (3) explicit reversible circuit (X/CNOT/Toffoli gate list) for α-controlled Gaussian elimination of
//     β = 1 on S ∩ ker α with consistency flag; validated on basis inputs against RustedDuck AffineSpace.
// RustedDuck unmodified (rev 3c6ae53). Usage: t342 <graph>.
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
use rustedduck::gf2::mobius::AffineSpace;
use std::collections::HashMap;

/// (1) frontier DP for Σ_σ x^{E(σ)}; labels 0..3 = F₂² (0 = zero vector), coefficient vectors over j = 0..m.
fn histogram(n: usize, es: &[(usize, usize)], cap: usize) -> Result<(Vec<u128>, usize), usize> {
    let m = n + es.len(); let mut adj = vec![vec![]; n]; for &(a, b) in es { adj[a].push(b); adj[b].push(a); }
    // greedy min-frontier order
    let (mut done, mut order, mut fr): (Vec<bool>, Vec<usize>, Vec<usize>) = (vec![false; n], vec![], vec![]); let mut width = 0;
    for _ in 0..n { let v = (0..n).filter(|&v| !done[v]).min_by_key(|&v| { let nf = fr.iter().filter(|&&u| adj[u].iter().any(|&w| !done[w] && w != v)).count()
            + adj[v].iter().any(|&w| !done[w]) as usize; (nf, usize::MAX - adj[v].iter().filter(|&&w| done[w]).count()) }).unwrap();
        done[v] = true; order.push(v); fr.push(v); fr.retain(|&u| adj[u].iter().any(|&w| !done[w])); width = width.max(fr.len()); }
    if 4usize.saturating_pow(width as u32).saturating_mul(m + 1) > cap { return Err(width); }
    let mut done = vec![false; n]; let mut fr: Vec<usize> = vec![];
    let mut tab: HashMap<Vec<u8>, Vec<u128>> = HashMap::new(); let mut one = vec![0u128; m + 1]; one[0] = 1; tab.insert(vec![], one);
    for &v in &order { done[v] = true; let mut nf = fr.clone(); nf.push(v); let keep: Vec<usize> = (0..nf.len()).filter(|&i| adj[nf[i]].iter().any(|&w| !done[w])).collect();
        let mut nt: HashMap<Vec<u8>, Vec<u128>> = HashMap::new();
        for (st, poly) in &tab { for c in 0..4u8 { let e = (c == 0) as usize + adj[v].iter().filter(|&&u| fr.iter().position(|&x| x == u).map_or(false, |i| st[i] == c)).count();
                let mut ns: Vec<u8> = st.clone(); ns.push(c); let key: Vec<u8> = keep.iter().map(|&i| ns[i]).collect();
                let t = nt.entry(key).or_insert_with(|| vec![0; m + 1]); for j in 0..=m - e { if poly[j] != 0 { t[j + e] = t[j + e].checked_add(poly[j]).expect("u128"); } } } }
        tab = nt; fr = keep.iter().map(|&i| nf[i]).collect(); }
    Ok((tab.remove(&vec![]).unwrap(), width)) }

/// (3) reversible gate: X(t), CX(c,t), CCX(c1,c2,t)
#[derive(Clone, Copy)] enum G { X(usize), Cx(usize, usize), Ccx(usize, usize, usize) }
struct Circ { g: Vec<G>, q: usize }
impl Circ { fn alloc(&mut self, k: usize) -> Vec<usize> { let r = (self.q..self.q + k).collect(); self.q += k; r }
    fn run(&self, st: &mut [bool]) { for &g in &self.g { match g { G::X(t) => st[t] ^= true, G::Cx(c, t) => st[t] ^= st[c], G::Ccx(a, b, t) => st[t] ^= st[a] & st[b] } } } }
/// coherent conditional elimination: rows (s, 1) enabled iff α(s) = 0, inserted into a reversible echelon basis
/// (column 0 = rhs, columns 1..=d = variables); flag = pivot of column 0 used ⇔ inconsistent.
fn gauss_circuit(d: usize, s: &[u128]) -> (Circ, Vec<usize>, usize) {
    let mut c = Circ { g: vec![], q: 0 }; let alpha = c.alloc(d); let w = d + 1;
    let bas: Vec<Vec<usize>> = (0..w).map(|_| c.alloc(w)).collect(); let used = c.alloc(w);
    for &f in s { let a = c.alloc(1)[0]; for i in 0..d { if f >> i & 1 == 1 { c.g.push(G::Cx(alpha[i], a)); } } // a = α(s)
        let r = c.alloc(w); c.g.push(G::X(a)); // r = (s,1) if α(s) = 0
        for i in 0..d { if f >> i & 1 == 1 { c.g.push(G::Cx(a, r[i + 1])); } } c.g.push(G::Cx(a, r[0])); c.g.push(G::X(a));
        for col in (0..w).rev() { let t = c.alloc(1)[0]; c.g.push(G::Ccx(r[col], used[col], t)); // reduce by stored pivot row
            for b in 0..=col { c.g.push(G::Ccx(t, bas[col][b], r[b])); } }
        let done = c.alloc(1)[0];
        for col in (0..w).rev() { let ins = c.alloc(1)[0]; c.g.push(G::X(done)); c.g.push(G::Ccx(r[col], done, ins)); c.g.push(G::X(done)); // ins = r[col] ∧ ¬done
            c.g.push(G::Cx(ins, used[col])); c.g.push(G::Cx(ins, done)); for b in 0..=col { c.g.push(G::Ccx(ins, r[b], bas[col][b])); } } }
    (c, alpha, used[0]) }

fn main() {
    let arg = std::env::args().nth(1).expect("graph"); let g = graph(&arg); let (n, m) = (g.n, g.n + g.es.len());
    println!("{}: n = {}, |E| = {}, m = |S| = {} (domain + edge projectors), N = 4^n", arg, n, g.es.len(), m);
    let k = (usize::BITS - m.leading_zeros()) as usize; // ⌈log₂(m+1)⌉
    match histogram(n, &g.es, 1 << 27) {
        Err(w) => println!("  (1) histogram declined: frontier width {} ⇒ 4^w·(m+1) entries exceed 2^27", w),
        Ok((h, w)) => { let tot: u128 = h.iter().sum(); assert!(n >= 64 || tot == 1u128 << (2 * n), "Σ N_j = 4^n");
            let sup: Vec<usize> = (0..=m).filter(|&j| h[j] > 0).collect();
            println!("  (1) frontier width {}; Σ_j N_j = 4^{} checked; Krylov dimension = #{{j : N_j > 0}} = {} ≤ m+1 = {} (T342 krylov_dim); latent qubits ⌈log₂(m+1)⌉ = {}",
                w, n, sup.len(), m + 1, k);
            println!("      N_0 = {} (= #proper 3-colourings) ; N_1.. = {:?} …", h[0], &h[1..h.len().min(6)]);
            let p0 = h[0] as f64 / (4f64).powi(n as i32);
            println!("  (2) ground overlap ‖P₀ψ‖² = N₀/4^n = {:.3e} (f64 display only); amplitude amplification ≈ (π/4)·√(4^n/N₀) = {} iterations{}",
                p0, if h[0] > 0 { format!("{:.3e}", std::f64::consts::FRAC_PI_4 / p0.sqrt()) } else { "∞".into() }, if h[0] == 0 { " (P₀ψ = 0: not colourable)" } else { "" });
            println!("      Schumacher/Krylov encoder: the latent amplitudes are √(N_j/4^n) (T342 level_norm), i.e. the histogram itself; a uniform encoder must therefore produce N₀ (#P-information)"); } }
    // oracle cost (exact counts for the explicit construction below are printed for the Gauss circuit)
    let oracle = 2 * (2 * n + 5 * g.es.len() + m * 2 * k + 2 * k);
    println!("  (2) energy-filter oracle (compute E into k-bit counter, test E = 0, uncompute): ≈ {} gates ({} qubits + O(k) ancillas); state preparation 2n = {} Hadamards", oracle, 2 * n + k, 2 * n);
    // (3) coherent Gaussian elimination over α on the full constraint set S
    if n <= 127 { let s: Vec<u128> = (0..n).map(|i| 1u128 << i).chain(g.es.iter().map(|&(a, b)| 1u128 << a | 1u128 << b)).collect();
        let (c, alpha, flag) = gauss_circuit(n, &s);
        let (nx, ncx, nccx) = c.g.iter().fold((0, 0, 0), |a, g| match g { G::X(_) => (a.0 + 1, a.1, a.2), G::Cx(..) => (a.0, a.1 + 1, a.2), G::Ccx(..) => (a.0, a.1, a.2 + 1) });
        println!("  (3) α-controlled Gauss circuit: {} qubits, gates X {} / CNOT {} / Toffoli {} (×2 with Bennett uncomputation for coherence)", c.q, nx, ncx, nccx);
        let mut agree = 0; let mut seed = 0x9e3779b97f4a7c15u64; let mut cons = 0;
        for _ in 0..8 { seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let a: u128 = (seed as u128 | (seed.rotate_left(17) as u128) << 64) & ((1u128 << n) - 1);
            let mut st = vec![false; c.q]; for i in 0..n { st[alpha[i]] = a >> i & 1 == 1; } c.run(&mut st);
            let eq: Vec<(u128, bool)> = s.iter().filter(|&&f| (f & a).count_ones() % 2 == 0).map(|&f| (f, true)).collect();
            let ok = AffineSpace::from_equations(n, &eq).unwrap().is_some(); cons += ok as usize; if ok == !st[flag] { agree += 1; } }
        // deterministic probes: α ≡ 1 (consistent iff G bipartite) and, for planted graphs, α of the planted colouring
        let mut probes: Vec<(&str, u128)> = vec![("α≡1", (1u128 << n) - 1)]; if arg.starts_with("planted") { probes.push(("planted", (0..n).filter(|v| v % 3 != 1).fold(0, |x, v| x | 1u128 << v))); }
        for (name, a) in probes { let mut st = vec![false; c.q]; for i in 0..n { st[alpha[i]] = a >> i & 1 == 1; } c.run(&mut st);
            let eq: Vec<(u128, bool)> = s.iter().filter(|&&f| (f & a).count_ones() % 2 == 0).map(|&f| (f, true)).collect(); let ok = AffineSpace::from_equations(n, &eq).unwrap().is_some();
            assert_eq!(ok, !st[flag]); println!("      probe {}: circuit flag = Gaussian consistency = {}", name, ok); }
        println!("      basis-input validation against RustedDuck AffineSpace: {}/8 agree ({} consistent α among them)", agree, cons);
        assert_eq!(agree, 8, "circuit flag disagrees with Gaussian consistency"); }
}
