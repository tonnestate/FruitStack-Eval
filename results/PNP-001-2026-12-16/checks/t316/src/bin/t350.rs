// PNP-001 T350 — asynchronous algebraic tunnel with interpolative reconstruction (owner directives 2026-12-04; Claude).
// Lean: lean/T350_AlgebraicTunnel.lean. Execution baseline T349 (t349.rs) is left untouched.
// A register is a complete STATE FAMILY, not one state:
//   R_(k, α|frontier, Π) with Π = canonical RREF of the affine β-family projected to the frontier (RustedDuck AffineSpace).
// Per step the family is transformed as a whole: the new linear constraints (T331 β-elimination: β = 1 on S ∩ ker α) are
// inserted (Δ = rank gained = exact halvings of the family), the leaving variables are contracted out (affine tensor
// contraction; free leaving variables multiply the family weight by 2 — the latent weight law of the affine autoencoder),
// and the eliminated rows are kept as reconstruction instructions (inverse operators). Colour-domain saturation (T349)
// acts on the same register. Each evaluation emits an atom A_t = (R_t, Δ_t, W_t, C_t). UNSAT is reported only after every
// failed register has been re-derived from the log. SAT: the whole certificate family (2^K members) is decoded by back
// substitution, one member is sent through the interpolative receiver (P_x over F_p, erasures, exact Lagrange), aberrated
// and corrected by exact linear β-correction, and verified on G. RustedDuck rev 3c6ae53 unmodified. Usage: t350 <graph>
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
use std::collections::{HashMap, HashSet};
use std::io::{Read, Write};

type Step = (usize, Vec<usize>, Vec<usize>); // (vertex, neighbour registers in the frontier, registers kept)
type Tab = HashMap<Vec<u8>, u128>;
const DICT: [&str; 6] = ["PEEL T344.peel_free", "GAUGE T332.gauge_exists", "STEP sum-product contraction", "REF shared step signature", "ECHO T348.echo_deriv", "WITNESS T348.echo_witness"];
fn brotli_rt(x: &[u8]) -> (usize, Vec<u8>) {
    let mut c = vec![]; { let mut w = brotli::CompressorWriter::new(&mut c, 4096, 11, 22); w.write_all(x).unwrap(); }
    let mut back = vec![]; brotli::Decompressor::new(&c[..], 4096).read_to_end(&mut back).unwrap(); (c.len(), back) }
fn put(o: &mut Vec<u8>, mut x: usize) { loop { let b = (x & 127) as u8; x >>= 7; if x == 0 { o.push(b); break } o.push(b | 128); } }
fn get(b: &[u8], i: &mut usize) -> usize { let (mut x, mut s) = (0, 0); loop { let c = b[*i]; *i += 1; x |= ((c & 127) as usize) << s; s += 7; if c & 128 == 0 { return x } } }
/// token stream: per step the vertex, then either REF(id) to an earlier identical signature or a literal STEP signature
fn serialize(prog: &[Step], share: bool) -> (Vec<u8>, usize) { let mut o = vec![]; put(&mut o, prog.len()); let mut seen: Vec<(&Vec<usize>, &Vec<usize>)> = vec![];
    for (v, pos, keep) in prog { put(&mut o, *v);
        match seen.iter().position(|s| share && *s == (pos, keep)) { Some(id) => { put(&mut o, 3); put(&mut o, id); }
            None => { put(&mut o, 2); put(&mut o, pos.len()); for &p in pos { put(&mut o, p); } put(&mut o, keep.len()); for &k in keep { put(&mut o, k); } seen.push((pos, keep)); } } }
    (o, seen.len()) }
fn deserialize(b: &[u8]) -> Vec<Step> { let mut i = 0; let n = get(b, &mut i); let mut sigs: Vec<(Vec<usize>, Vec<usize>)> = vec![]; let mut prog = vec![];
    for _ in 0..n { let v = get(b, &mut i); let (pos, keep) = if get(b, &mut i) == 3 { sigs[get(b, &mut i)].clone() } else {
            let pos: Vec<usize> = (0..get(b, &mut i)).map(|_| 0).collect::<Vec<_>>().iter().map(|_| get(b, &mut i)).collect();
            let keep: Vec<usize> = (0..get(b, &mut i)).map(|_| 0).collect::<Vec<_>>().iter().map(|_| get(b, &mut i)).collect(); sigs.push((pos.clone(), keep.clone())); (pos, keep) };
        prog.push((v, pos, keep)); } prog }
/// asynchronous saturation of domains under a schedule (fifo / lifo worklist); returns (domains, changing steps, operator applications)
fn saturate(n: usize, nb: &[Vec<usize>], start: &[u8], fifo: bool) -> (Vec<u8>, usize, usize) { let mut dom = start.to_vec(); let mut wl: VecDeque<usize> = (0..n).filter(|&v| dom[v].count_ones() == 1).collect(); let (mut ch, mut ap) = (0, 0);
    while let Some(u) = if fifo { wl.pop_front() } else { wl.pop_back() } { if dom[u].count_ones() != 1 { continue; }
        for &v in &nb[u] { ap += 1; let nd = dom[v] & !dom[u]; if nd != dom[v] { dom[v] = nd; ch += 1; if nd == 0 { for x in dom.iter_mut() { *x = 0; } return (dom, ch, ap); } // ⊥ is absorbing: keeps the operators monotone (T349.order_independent needs it)
            if nd.count_ones() == 1 { wl.push_back(v); } } } }   // Δ only: a vertex re-enters the worklist when its domain changed to a singleton
    (dom, ch, ap) }

use rustedduck::gf2::mobius::AffineSpace;
use std::collections::VecDeque;

const WORK: u64 = 1 << 22;
const P: u128 = (1u128 << 61) - 1;
fn mpow(mut b: u128, mut e: u128) -> u128 { let mut r = 1; b %= P; while e > 0 { if e & 1 == 1 { r = r * b % P; } b = b * b % P; e >>= 1; } r }
type Rows = Vec<(u128, bool)>;
type Key = (u32, Vec<u8>, Rows);
/// reconstruction instruction: β[pivot] = rhs ⊕ Σ β[others]
type Recon = (usize, Vec<usize>, bool);
struct Child { alpha: Vec<u8>, rows: Rows, recon: Vec<Recon>, leaving: Vec<usize>, dom: Vec<u8>, gain: usize, free: usize }
struct Ctx<'a> { prog: &'a [Step], frs: &'a [Vec<usize>], nb: &'a [Vec<usize>], stat: &'a [u8], failed: HashSet<Key>, log: Vec<Key>, ids: HashMap<Key, usize>, atoms: Vec<u8>, natoms: usize,
    evals: u64, gauss: u64, hits: u64, dead: [u64; 3], path: Vec<Option<(u8, Vec<Recon>, Vec<usize>)>>, over: bool, gain: usize, free: usize, forced: usize }
/// colour domains under a family register (colours: 0 = (1,0), 1 = (0,1), 2 = (1,1) as (α, β)); None = ⊥
fn under(x: &Ctx, k: usize, alpha: &[u8], rows: &Rows) -> Option<Vec<u8>> { let mut s = x.stat.to_vec();
    for (j, &u) in x.frs[k].iter().enumerate() { let m = if alpha[j] == 0 { 2 } else { match rows.iter().find(|r| r.0 == 1u128 << j) { Some(r) => if r.1 { 4 } else { 1 }, None => 5 } }; s[u] &= m; if s[u] == 0 { return None; } }
    let (d, _, _) = saturate(s.len(), x.nb, &s, true); if d.iter().all(|&z| z == 0) { None } else { Some(d) } }
/// transformation of the whole family by one step with α_v = a; Err(kind): 0 domain, 1 rank (Gauss) conflict, 2 saturation
fn child(x: &mut Ctx, k: usize, ast: &[u8], rows: &Rows, dom: &[u8], a: u8) -> Result<Child, usize> {
    let (v, pos, keep) = &x.prog[k]; let m = ast.len(); let dv = dom[*v] & if a == 0 { 2 } else { 5 }; if dv == 0 { return Err(0); }
    let mut leaving_pos = vec![]; let bit: Vec<u32> = (0..=m).map(|p| match keep.iter().position(|&i| i == p) { Some(j) => j as u32, None => { leaving_pos.push(p); 63 + leaving_pos.len() as u32 } }).collect();
    let remap = |r: u128| (0..m).filter(|&p| r >> p & 1 == 1).fold(0u128, |acc, p| acc | 1u128 << bit[p]);
    let mut eqs: Rows = rows.iter().map(|&(r, c)| (remap(r), c)).collect(); let bv = 1u128 << bit[m];
    if a == 0 { eqs.push((bv, true)); } else if dv == 1 { eqs.push((bv, false)); } else if dv == 4 { eqs.push((bv, true)); }    // domain form / certified domain
    for &i in pos { if ast[i] == a { eqs.push(((1u128 << bit[i]) | bv, true)); } }                                              // edge form with α(s) = 0 ⇒ β(s) = 1
    x.gauss += 1; let Some(sp) = AffineSpace::from_equations(128, &eqs).unwrap() else { return Err(1) };
    let nf = |p: usize| if p < m { x.frs[k][p] } else { *v }; let leaving: Vec<usize> = leaving_pos.iter().map(|&p| nf(p)).collect();
    let name = |b: u32| if b >= 64 { leaving[b as usize - 64] } else { x.frs[k + 1][b as usize] };
    let (mut lo, mut recon): (Rows, Vec<Recon>) = (vec![], vec![]);
    for &(r, c) in sp.equations() { let top = 127 - r.leading_zeros(); if top >= 64 { recon.push((name(top), (0..top).filter(|&b| r >> b & 1 == 1).map(name).collect(), c)); } else { lo.push((r, c)); } }
    lo.sort(); let alpha: Vec<u8> = keep.iter().map(|&i| if i < m { ast[i] } else { a }).collect();
    let Some(d2) = under(x, k + 1, &alpha, &lo) else { return Err(2) };
    Ok(Child { gain: sp.rank() - rows.len(), free: leaving.len() - recon.len(), alpha, rows: lo, recon, leaving, dom: d2 }) }
fn request(x: &mut Ctx, k: usize, ast: &[u8], rows: &Rows, dom: &[u8]) -> bool {
    if k == x.prog.len() { return true; } if x.evals > WORK { x.over = true; return false; }
    let both = dom[x.prog[k].0] & 2 != 0 && dom[x.prog[k].0] & 5 != 0;
    for a in [1u8, 0] { x.evals += 1;
        let ch = match child(x, k, ast, rows, dom, a) { Ok(c) => c, Err(kind) => { x.dead[kind] += 1; if kind > 0 { put(&mut x.atoms, 0); put(&mut x.atoms, 0); put(&mut x.atoms, 0); put(&mut x.atoms, kind); x.natoms += 1; } continue } };
        let rk: Key = (k as u32 + 1, ch.alpha.clone(), ch.rows.clone()); if x.failed.contains(&rk) { x.hits += 1; continue; }
        let nid = x.ids.len() + 1; let id = *x.ids.entry(rk.clone()).or_insert(nid);
        let w = x.prog[k + 1..].iter().filter(|s| ch.dom[s.0] & 2 != 0 && ch.dom[s.0] & 5 != 0).count() + x.frs[k + 1].len() - ch.rows.len();        // certified log₂ bound on the remaining family
        put(&mut x.atoms, id); put(&mut x.atoms, ch.gain); put(&mut x.atoms, w); put(&mut x.atoms, 3); x.natoms += 1;                                     // A_t = (R, Δ, W, C)
        if request(x, k + 1, &ch.alpha, &ch.rows, &ch.dom) { x.gain += ch.gain; x.free += ch.free; if !both { x.forced += 1; } x.path[k] = Some((a, ch.recon, ch.leaving)); return true; }
        if x.over { return false; } }
    let me: Key = (k as u32, ast.to_vec(), rows.clone()); x.failed.insert(me.clone()); x.log.push(me); false }

fn main() {
    let arg = std::env::args().nth(1).expect("graph"); let g = graph(&arg); let n = g.n; assert!(n <= 128, "width");
    let mut adj: Vec<HashSet<usize>> = vec![HashSet::new(); n]; for &(a, b) in &g.es { adj[a].insert(b); adj[b].insert(a); }
    let mut alive = vec![true; n]; let mut peel = vec![];
    loop { match (0..n).find(|&v| alive[v] && adj[v].iter().filter(|u| alive[**u]).count() <= 2) { Some(v) => { alive[v] = false; peel.push(v); } None => break } }
    let core: Vec<usize> = (0..n).filter(|&v| alive[v]).collect(); let d = core.len();
    if d == 0 { println!("{}: 2-core empty ⇒ 3-colourable by peeling alone", arg); return; }
    let nb: Vec<Vec<usize>> = (0..n).map(|v| if alive[v] { adj[v].iter().filter(|u| alive[**u]).cloned().collect() } else { vec![] }).collect();
    let (mut done, mut fr, mut width, mut prog) = (vec![false; n], Vec::<usize>::new(), 0usize, Vec::<Step>::new()); let mut frs: Vec<Vec<usize>> = vec![];
    for _ in 0..d { let v = core.iter().cloned().filter(|&v| !done[v]).min_by_key(|&v| fr.iter().filter(|&&u| nb[u].iter().any(|&w| !done[w] && w != v)).count() + nb[v].iter().any(|&w| !done[w]) as usize).unwrap();
        done[v] = true; frs.push(fr.clone()); let pos: Vec<usize> = (0..fr.len()).filter(|&i| nb[v].contains(&fr[i])).collect(); fr.push(v);
        let keep: Vec<usize> = (0..fr.len()).filter(|&i| nb[fr[i]].iter().any(|&w| !done[w])).collect(); fr = keep.iter().map(|&i| fr[i]).collect(); width = width.max(fr.len()); prog.push((v, pos, keep)); } frs.push(fr.clone());
    assert!(width < 64, "frontier fits the low half of the 128-bit kernel width");
    println!("{}: n = {}, |E| = {}, 2-core d = {}, frontier width {}", arg, n, g.es.len(), d, width);
    let (tok, _) = serialize(&prog, true); let (bz, back) = brotli_rt(&tok); assert_eq!(back, tok); let prog = { let p = deserialize(&back); assert_eq!(p, prog); p };   // dictionary on the decision path: the decoded program is executed
    let (ga, gb) = *g.es.iter().find(|&&(a, b)| alive[a] && alive[b]).unwrap(); let mut start = vec![7u8; n]; start[ga] = 1; start[gb] = 2;
    let (stat, _, _) = saturate(n, &nb, &start, true); let (stat2, _, _) = saturate(n, &nb, &start, false); assert_eq!(stat, stat2, "T349.order_independent");
    let mut x = Ctx { prog: &prog, frs: &frs, nb: &nb, stat: &stat, failed: HashSet::new(), log: vec![], ids: HashMap::new(), atoms: vec![], natoms: 0, evals: 0, gauss: 0, hits: 0, dead: [0; 3], path: vec![None; d], over: false, gain: 0, free: 0, forced: 0 };
    let root_ok = stat[ga] != 0; let ok = root_ok && request(&mut x, 0, &[], &vec![], &stat);
    let (abz, aback) = brotli_rt(&x.atoms); assert_eq!(aback, x.atoms);
    println!("  tunnel: {} family transformations requested ({} Gaussian eliminations in RustedDuck); dead by domain/rank/saturation = {}/{}/{}; {} failed family registers ({} reuses); critical path {}", x.evals, x.gauss, x.dead[0], x.dead[1], x.dead[2], x.failed.len(), x.hits, d);
    println!("  stream: {} atoms (R, Δ, W, C) = {} B → {} B Brotli; program {} B → {} B Brotli (byte costs only)", x.natoms, x.atoms.len(), abz, tok.len(), bz);
    if x.over { println!("  request budget 2^22 exceeded: UNDECIDED (no certificate, no verdict)"); return; }
    if !ok {
        let mut ver: HashSet<Key> = HashSet::new(); let log = x.log.clone();
        for (k, ast, rows) in &log { let dom = if *k == 0 { stat.clone() } else { under(&x, *k as usize, ast, rows).expect("register was live when requested") };
            for a in [1u8, 0] { if let Ok(ch) = child(&mut x, *k as usize, ast, rows, &dom, a) { assert!(ver.contains(&(*k + 1, ch.alpha, ch.rows)), "child certificate"); } }
            ver.insert((*k, ast.clone(), rows.clone())); }
        assert!(!root_ok || ver.contains(&(0, vec![], vec![])), "root certificate");
        println!("  ⇒ NOT 3-colourable: refutation certificate of {} family registers re-derived from the log{}", log.len(), if root_ok { "" } else { " (root saturation alone)" });
        return; }
    // ---- decoder: inverse operators in reverse order (back substitution of the eliminated rows) ----
    let (mut al, mut be) = (vec![false; n], vec![false; n]);
    for k in (0..d).rev() { let (a, recon, leaving) = x.path[k].clone().unwrap(); al[prog[k].0] = a == 1; for &u in &leaving { be[u] = false; }
        for (pv, others, c) in &recon { be[*pv] = others.iter().fold(*c, |acc, &u| acc ^ be[u]); } }
    let mut col = vec![u8::MAX; n]; for &v in &core { col[v] = match (al[v], be[v]) { (true, false) => 0, (false, true) => 1, (true, true) => 2, _ => panic!("L(e_v) = 0") }; }
    for &v in peel.iter().rev() { col[v] = (0..3u8).find(|&c| adj[v].iter().all(|&u| col[u] != c)).unwrap(); }
    assert!(g.es.iter().all(|&(a, b)| col[a] != col[b]) && col.iter().all(|&c| c < 3));
    println!("  family: the reached register is a certificate family of 2^{} members (latent dimension K = Σ free eliminated variables); rank gained on the path = {} exact halvings of the β-family (M preserved for the fixed α); α-steps: {} forced by the register's domain, {} free decisions", x.free, x.gain, x.forced, d - x.forced);
    println!("  decoder: one member decoded by back substitution of {} reconstruction rows; verified on G (proper 3-colouring)", x.path.iter().map(|p| p.as_ref().unwrap().1.len()).sum::<usize>());
    // ---- interpolative receiver ----
    let bits: Vec<u128> = (0..n).map(|v| (col[v] != 1) as u128).chain((0..n).map(|v| (col[v] != 0) as u128)).collect(); let nn = bits.len(); let r = 8;
    let chan: Vec<(u128, u128)> = (1..=(nn + r) as u128).map(|t| (t, bits.iter().rev().fold(0u128, |acc, &b| (acc * t + b) % P))).collect();
    let kept: Vec<(u128, u128)> = chan.iter().enumerate().filter(|(j, _)| !(j % ((nn + r) / r) == 3 && j / ((nn + r) / r) < r)).map(|(_, &c)| c).take(nn).collect(); assert_eq!(kept.len(), nn);
    let mut master = vec![0u128; nn + 1]; master[0] = 1; for (i, &(t, _)) in kept.iter().enumerate() { for j in (0..=i).rev() { master[j + 1] = (master[j + 1] + master[j]) % P; master[j] = master[j] * (P - t) % P; } }
    let mut coef = vec![0u128; nn];
    for &(t, y) in &kept { let mut q = vec![0u128; nn]; let mut carry = 0u128; for j in (0..nn).rev() { carry = (master[j + 1] + carry * t) % P; q[j] = carry; }
        let den = q.iter().rev().fold(0u128, |acc, &b| (acc * t + b) % P); let w = y * mpow(den, P - 2) % P; for j in 0..nn { coef[j] = (coef[j] + w * q[j]) % P; } }
    assert_eq!(coef, bits, "exact Lagrange reconstruction");
    println!("  receiver: {} certificate bits as P_x over F_p (p = 2^61 − 1); {} channels, {} dropped; exact Lagrange interpolation from {} evaluations reproduces every bit ({} field multiplications ≈ 3N²)", nn, nn + r, chan.len() - nn, nn, 3 * nn * nn);
    // ---- intermediate state correction: aberration on β, exact linear correction in the subspace a = 0 ----
    let alv = |v: usize| col[v] != 1; let mut beta: u128 = (0..n).filter(|&v| col[v] != 0).fold(0, |m, v| m | 1u128 << v); let beta0 = beta;
    let flips: Vec<usize> = (0..5).map(|i| (7 * i + 3) % n).collect(); for &v in &flips { beta ^= 1u128 << v; }
    let forms: Vec<u128> = (0..n).map(|v| 1u128 << v).chain(g.es.iter().map(|&(a, b)| (1u128 << a) | (1u128 << b))).collect();
    let alf = |s: u128| (0..n).filter(|&v| s >> v & 1 == 1 && alv(v)).count() % 2 == 1; let par = |s: u128, b: u128| (s & b).count_ones() % 2 == 1;
    let viol = forms.iter().filter(|&&s| !alf(s) && !par(s, beta)).count();
    let eqs: Rows = forms.iter().filter(|&&s| !alf(s)).map(|&s| (s, !par(s, beta))).collect();                         // (1 + α(s)) b(s) = q_s
    let sp = AffineSpace::from_equations(n, &eqs).unwrap().expect("correction system consistent");
    let b = sp.equations().iter().filter(|e| e.1).fold(0u128, |m, e| m | 1u128 << (127 - e.0.leading_zeros())); assert!(sp.contains(b).unwrap());
    let fixed = beta ^ b; assert!(forms.iter().all(|&s| alf(s) || par(s, fixed)), "all forms corrected");
    let c2: Vec<u8> = (0..n).map(|v| match (alv(v), fixed >> v & 1 == 1) { (true, false) => 0, (false, true) => 1, (true, true) => 2, _ => 9 }).collect();
    assert!(c2.iter().all(|&c| c < 3) && g.es.iter().all(|&(a, b)| c2[a] != c2[b]));
    println!("  correction: {} β-bits aberrated ⇒ {} violated forms; one Gaussian elimination (rank {}, k_α = {}) gives the exact correction b in the subspace a = 0; corrected certificate verified on G ({} original β)", flips.len(), viol, sp.rank(), sp.dimension(), if fixed == beta0 { "equals the" } else { "another member of the family, not the" });
}
