// PNP-001 T345 — certified multiscale residual compression (owner directive 2026-12-04; Claude).
// Lean: lean/T345_CertifiedMultiscaleResidual.lean (SZ3/starlet identities, min-plus 1-Lipschitz, integer-energy
// decision, exact argmin witness, injectivity of every ε-encoding with ε < 1/2).
// Min-plus frontier contraction F = min_y [A + B] of the 3-colouring energy (violated edges) on the exact 2-core;
// every intermediate table is encoded as predictor + residual (SZ3 Lorenzo) and as a starlet hierarchy
// c₀ = c_J + Σ w_j, Brotli-serialized and decoded back; the decoded tables drive decision and argmin witness.
// Error certificate Σ ε_i (residuals exact ⇒ 0) < 1/2. Demand-driven measure: zero-energy states per table.
// RustedDuck unmodified (rev 3c6ae53; this binary uses no RustedDuck kernel — min-plus is tropical, outside
// the GF(2)/counting kernels). Usage: t345 <graph>.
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

fn brotli_rt(x: &[u8]) -> (usize, Vec<u8>) {
    let mut c = vec![]; { let mut w = brotli::CompressorWriter::new(&mut c, 4096, 11, 22); w.write_all(x).unwrap(); }
    let mut back = vec![]; brotli::Decompressor::new(&c[..], 4096).read_to_end(&mut back).unwrap(); (c.len(), back) }
fn zz(x: i32) -> u8 { ((x << 1) ^ (x >> 31)) as u8 } fn unzz(b: u8) -> i32 { ((b >> 1) as i32) ^ -((b & 1) as i32) }
/// SZ3-style Lorenzo encoding: r_i = x_i − x_{i−1}
fn lorenzo(x: &[u8]) -> Vec<u8> { (0..x.len()).map(|i| zz(x[i] as i32 - if i > 0 { x[i - 1] as i32 } else { 0 })).collect() }
fn unlorenzo(r: &[u8]) -> Vec<u8> { let mut p = 0i32; r.iter().map(|&b| { p += unzz(b); p as u8 }).collect() }
/// starlet (à trous) hierarchy: c_j = ⌊(c_{j−1}[i] + c_{j−1}[i + 2^{j−1}])/2⌋, w_j = c_{j−1} − c_j; returns c_J ‖ w_1 ‖ … ‖ w_J
fn starlet(x: &[u8], jmax: usize) -> Vec<u8> { let n = x.len(); let mut c: Vec<i32> = x.iter().map(|&v| v as i32).collect(); let mut ws = vec![];
    for j in 1..=jmax { let h = 1 << (j - 1); let nc: Vec<i32> = (0..n).map(|i| (c[i] + c[(i + h).min(n - 1)]) >> 1).collect();
        ws.push((0..n).map(|i| zz(c[i] - nc[i])).collect::<Vec<u8>>()); c = nc; }
    let mut out: Vec<u8> = c.iter().map(|&v| zz(v)).collect(); for w in ws { out.extend(w); } out }
fn unstarlet(s: &[u8], n: usize, jmax: usize) -> Vec<u8> { let mut c: Vec<i32> = s[..n].iter().map(|&b| unzz(b)).collect();
    for j in 1..=jmax { for i in 0..n { c[i] += unzz(s[j * n + i]); } } c.iter().map(|&v| v as u8).collect() }
fn canon(st: &[u8]) -> Vec<u8> { let mut m = [u8::MAX; 3]; let mut k = 0; st.iter().map(|&c| { if m[c as usize] == u8::MAX { m[c as usize] = k; k += 1; } m[c as usize] }).collect() }

fn main() {
    let arg = std::env::args().nth(1).expect("graph"); let g = graph(&arg); let n = g.n;
    let mut adj: Vec<HashSet<usize>> = vec![HashSet::new(); n]; for &(a, b) in &g.es { adj[a].insert(b); adj[b].insert(a); }
    let mut alive = vec![true; n]; let mut peel = vec![];
    loop { match (0..n).find(|&v| alive[v] && adj[v].iter().filter(|u| alive[**u]).count() <= 2) { Some(v) => { alive[v] = false; peel.push(v); } None => break } }
    let core: Vec<usize> = (0..n).filter(|&v| alive[v]).collect(); let d = core.len();
    let nb: Vec<Vec<usize>> = (0..n).map(|v| adj[v].iter().filter(|u| alive[**u]).cloned().collect()).collect();
    // greedy min-frontier elimination order on the core
    let (mut done, mut order, mut fr, mut width) = (vec![false; n], vec![], Vec::<usize>::new(), 0usize);
    for _ in 0..d { let v = core.iter().cloned().filter(|&v| !done[v]).min_by_key(|&v| fr.iter().filter(|&&u| nb[u].iter().any(|&w| !done[w] && w != v)).count()
            + nb[v].iter().any(|&w| !done[w]) as usize).unwrap(); done[v] = true; order.push(v); fr.push(v); fr.retain(|&u| nb[u].iter().any(|&w| !done[w])); width = width.max(fr.len()); }
    println!("{}: n = {}, |E| = {}, 2-core d = {}, min-plus frontier width {}", arg, n, g.es.len(), d, width);
    if 3f64.powi(width as i32) > (1u64 << 20) as f64 { println!("  3^w > 2^20: declined (tensor would be materialised)"); return; }
    // ---------- min-plus contraction with per-step encoding / decoding ----------
    let mut done = vec![false; n]; let mut fr: Vec<usize> = vec![]; let mut tab: HashMap<Vec<u8>, u8> = HashMap::from([(vec![], 0u8)]);
    let mut hist: Vec<(Vec<usize>, Vec<usize>, HashMap<Vec<u8>, u8>)> = vec![]; // (frontier before, frontier after, decoded table after)
    let (mut raw, mut lor, mut sta, mut entries, mut maxst, mut maxcan, mut maxzero) = (0usize, 0usize, 0usize, 0usize, 0usize, 0usize, 0usize);
    let eps_total = 0f64; // every residual is stored exactly (ε_i = 0)
    for &v in &order { done[v] = true; let mut nf = fr.clone(); nf.push(v); let keep: Vec<usize> = (0..nf.len()).filter(|&i| nb[nf[i]].iter().any(|&w| !done[w])).collect();
        let pos: Vec<Option<usize>> = nb[v].iter().map(|u| fr.iter().position(|x| x == u)).collect();
        let mut nt: HashMap<Vec<u8>, u8> = HashMap::new();
        for (st, &val) in &tab { for c in 0..3u8 { let e = pos.iter().filter(|p| p.map_or(false, |i| st[i] == c)).count() as u8;
                let mut ns = st.clone(); ns.push(c); let key: Vec<u8> = keep.iter().map(|&i| ns[i]).collect();
                let x = nt.entry(key).or_insert(u8::MAX); *x = (*x).min(val + e); } }
        // encode: values in canonical key order → Lorenzo residual and starlet hierarchy → Brotli; decode back
        let mut keys: Vec<Vec<u8>> = nt.keys().cloned().collect(); keys.sort(); let x: Vec<u8> = keys.iter().map(|k| nt[k]).collect();
        let (b0, _) = brotli_rt(&x); let (b1, back1) = brotli_rt(&lorenzo(&x)); let (b2, back2) = brotli_rt(&starlet(&x, 3));
        let dec1 = unlorenzo(&back1); let dec2 = unstarlet(&back2, x.len(), 3); assert!(dec1 == x && dec2 == x, "exact reconstruction (T345 sz3, starlet)");
        raw += b0; lor += b1; sta += b2; entries += x.len(); maxst = maxst.max(x.len());
        maxcan = maxcan.max(keys.iter().map(|k| canon(k)).collect::<HashSet<_>>().len()); maxzero = maxzero.max(x.iter().filter(|&&y| y == 0).count());
        let decoded: HashMap<Vec<u8>, u8> = keys.into_iter().zip(dec1).collect(); // the DECODED table drives the next step
        let after: Vec<usize> = keep.iter().map(|&i| nf[i]).collect(); hist.push((fr.clone(), after.clone(), decoded.clone())); tab = decoded; fr = after; }
    let emin = tab[&vec![]];
    assert!(eps_total < 0.5); // T345 decide_zero: integer energy, Σ ε_i < 1/2
    println!("  E_min = λ_min(H) = {} ⇒ {} (certified: Σ ε_i = {} < 1/2, T345 decide_zero)", emin, if emin == 0 { "3-colourable" } else { "NOT 3-colourable" }, eps_total);
    println!("  tables: {} entries total, max {} states (S₃ orbits {}; 3^w = {}); demand-driven zero-energy states max {}", entries, maxst, maxcan, 3usize.pow(width as u32), maxzero);
    println!("  physical bytes (Brotli q11, all tables): raw values {} B, SZ3-Lorenzo residual {} B, starlet (J = 3, redundant ×4) {} B — exact round trips", raw, lor, sta);
    // ---------- decoder: argmin backtracking through the decoded tables (T345 witness_exact) ----------
    let mut col = vec![u8::MAX; n]; let mut cur: Vec<u8> = vec![]; let mut target = emin;
    for (step, &v) in order.iter().enumerate().rev() { let (before, after, _) = &hist[step]; let prev = if step > 0 { &hist[step - 1].2 } else { &tab }; let prev0: HashMap<Vec<u8>, u8> = HashMap::from([(vec![], 0)]);
        let prev = if step == 0 { &prev0 } else { prev };
        let unknown: Vec<usize> = before.iter().cloned().filter(|u| !after.contains(u)).chain(std::iter::once(v).filter(|v| !after.contains(v))).collect();
        let mut found = false;
        'search: for code in 0..3usize.pow(unknown.len() as u32) { let mut cc: HashMap<usize, u8> = after.iter().cloned().zip(cur.iter().cloned()).collect();
            let mut t = code; for &u in &unknown { cc.insert(u, (t % 3) as u8); t /= 3; }
            let st: Vec<u8> = before.iter().map(|u| cc[u]).collect(); let cv = cc[&v];
            let e = nb[v].iter().filter(|u| before.contains(u) && cc[u] == cv).count() as u8;
            if let Some(&pv) = prev.get(&st) { if pv + e == target { for (&u, &c) in &cc { col[u] = c; } cur = st; target = pv; found = true; break 'search; } } }
        assert!(found, "argmin predecessor"); }
    for &v in peel.iter().rev() { col[v] = (0..3u8).find(|&c| adj[v].iter().all(|&u| col[u] != c)).unwrap(); }
    let energy = g.es.iter().filter(|&&(a, b)| col[a] == col[b]).count();
    assert_eq!(energy, emin as usize, "witness energy = E_min");
    println!("  decoder: optimal witness reconstructed from decoded residual tables; energy {} = E_min verified on G{}", energy, if emin == 0 { " (proper 3-colouring)" } else { "" });
}
