// lab13 <cnf>...: independent label for positive 1-in-3 files (lines "a b c"): DPLL (rand13::exact copy,
// branch on most-frequent free var); SAT witness re-checked clause by clause. Prints "<file> SAT|UNSAT".
type T = [usize; 3];
fn exact(h: &[T], occ: &[usize], v: &mut Vec<i8>) -> bool {
    loop { let mut ch = false;
        for t in h { let ones = t.iter().filter(|&&i| v[i] == 1).count(); let fr: Vec<usize> = t.iter().copied().filter(|&i| v[i] < 0).collect();
            if ones > 1 || (ones == 0 && fr.is_empty()) { return false; }
            if ones == 1 { for &i in &fr { v[i] = 0; ch = true; } } else if fr.len() == 1 { v[fr[0]] = 1; ch = true; } }
        if !ch { break; } }
    let Some(j) = (0..v.len()).filter(|&j| v[j] < 0).max_by_key(|&j| occ[j]) else { return true };
    for b in [1i8, 0] { let mut w = v.clone(); w[j] = b; if exact(h, occ, &mut w) { *v = w; return true; } }
    false
}
fn main() {
    for f in std::env::args().skip(1) {
        let h: Vec<T> = std::fs::read_to_string(&f).unwrap().lines().filter(|l| !l.trim().is_empty())
            .map(|l| { let x: Vec<usize> = l.split_whitespace().map(|s| s.parse().unwrap()).collect(); [x[0], x[1], x[2]] }).collect();
        let n = h.iter().flatten().max().map_or(0, |&m| m + 1);
        let mut occ = vec![0; n]; for t in &h { for &i in t { occ[i] += 1; } }
        let mut v = vec![-1i8; n];
        let sat = exact(&h, &occ, &mut v);
        if sat { for t in &h { assert_eq!(t.iter().filter(|&&i| v[i] == 1).count(), 1, "witness check failed"); } }
        println!("{f} {}", if sat { "SAT" } else { "UNSAT" });
    }
}
