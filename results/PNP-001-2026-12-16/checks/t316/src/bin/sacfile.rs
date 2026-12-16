// SACFILE 2026-12-05: SAC + one-literal probing with INTEGER exact-one unit propagation only
// (zspan showed the linear F2/F3/Z stages derive nothing on the Z4 gadget family). Reads a CNF of triples.
use std::io::Read;
type T = [usize; 3];
fn prop(h: &[T], occ: &[Vec<usize>], mut v: Vec<i8>) -> Result<Vec<i8>, ()> {
    let mut q: Vec<usize> = (0..h.len()).collect();
    while let Some(ci) = q.pop() {
        let t = h[ci];
        let ones = t.iter().filter(|&&i| v[i] == 1).count();
        let fr: Vec<usize> = t.iter().copied().filter(|&i| v[i] < 0).collect();
        if ones > 1 || (ones == 0 && fr.is_empty()) { return Err(()); }
        let set: Vec<(usize, i8)> = if ones == 1 { fr.iter().map(|&i| (i, 0)).collect() } else if fr.len() == 1 { vec![(fr[0], 1)] } else { vec![] };
        for (i, b) in set { v[i] = b; q.extend(occ[i].iter().copied()); }
    }
    Ok(v)
}
fn sac(h: &[T], occ: &[Vec<usize>], v: Vec<i8>) -> Result<Vec<i8>, ()> {
    let mut v = prop(h, occ, v)?;
    loop { let mut ch = false;
        for i in 0..v.len() { if v[i] < 0 {
            let ok: Vec<bool> = [0i8, 1].iter().map(|&b| { let mut w = v.clone(); w[i] = b; prop(h, occ, w).is_ok() }).collect();
            match (ok[0], ok[1]) { (false, false) => return Err(()), (true, false) => { v[i] = 0; v = prop(h, occ, v)?; ch = true; }
                                   (false, true) => { v[i] = 1; v = prop(h, occ, v)?; ch = true; } _ => {} } } }
        if !ch { return Ok(v); } }
}
fn main() {
    let f = std::env::args().nth(1).unwrap();
    let mut s = String::new(); std::fs::File::open(&f).unwrap().read_to_string(&mut s).unwrap();
    let h: Vec<T> = s.lines().filter(|l| !l.trim().is_empty()).map(|l| { let v: Vec<usize> = l.split_whitespace().map(|x| x.parse().unwrap()).collect(); [v[0], v[1], v[2]] }).collect();
    let n = h.iter().flatten().max().unwrap() + 1;
    let mut occ = vec![vec![]; n]; for (ci, t) in h.iter().enumerate() { for &i in t { occ[i].push(ci); } }
    let Ok(mut v) = sac(&h, &occ, vec![-1; n]) else { println!("{f}: REFUTED by SAC (n={n}, m={})", h.len()); return };
    let mut probes = 0;
    while let Some(j) = (0..n).find(|&j| v[j] < 0) {
        let mut next = None;
        for b in [0i8, 1] { let mut w = v.clone(); w[j] = b; if let Ok(r) = sac(&h, &occ, w) { next = Some(r); break; } }
        match next { Some(r) => { v = r; probes += 1; } None => { println!("{f}: STALLED after {probes} probes"); return } }
    }
    let ok = h.iter().all(|t| t.iter().map(|&i| v[i] as i32).sum::<i32>() == 1) && v.iter().all(|&x| x == 0 || x == 1);
    println!("{f}: CERTIFICATE after {probes} probes, cook_r={}", if ok { "PASS" } else { "FAIL" });
}
