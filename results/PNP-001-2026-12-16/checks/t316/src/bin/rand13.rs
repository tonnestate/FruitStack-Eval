use std::collections::{BTreeSet, VecDeque};

type Triple = [usize; 3];

#[derive(Clone, Copy)]
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;
        self.0
    }
    fn below(&mut self, n: usize) -> usize { (self.next() as usize) % n }
    fn shuffle<T>(&mut self, xs: &mut [T]) {
        for i in (1..xs.len()).rev() { xs.swap(i, self.below(i + 1)); }
    }
}

fn arbitrary(n: usize, m: usize, seed: u64) -> Vec<Triple> {
    let mut rng = Rng(seed | 1); let mut set = BTreeSet::new();
    while set.len() < m { let mut t = [rng.below(n), rng.below(n), rng.below(n)];
        if t[0] == t[1] || t[0] == t[2] || t[1] == t[2] { continue; } t.sort_unstable(); set.insert(t); }
    set.into_iter().collect()
}
// exact reference: plain DPLL on integer exact-one only (independent of F2/F3/SAC machinery)
fn exact(n: usize, h: &[Triple], v: &mut Vec<i8>) -> bool {
    loop { let mut ch = false;
        for t in h { let ones = t.iter().filter(|&&i| v[i] == 1).count(); let fr: Vec<usize> = t.iter().copied().filter(|&i| v[i] < 0).collect();
            if ones > 1 || (ones == 0 && fr.is_empty()) { return false; }
            if ones == 1 { for &i in &fr { v[i] = 0; ch = true; } } else if fr.len() == 1 { v[fr[0]] = 1; ch = true; } }
        if !ch { break; } }
    let Some(j) = (0..n).find(|&j| v[j] < 0) else { return true };
    for b in [1i8, 0] { let mut w = v.clone(); w[j] = b; if exact(n, h, &mut w) { *v = w; return true; } }
    false
}
// rand13 <n> <m> <count> <seed> <outdir>: arbitrary positive 1-in-3 instances (no plant), labelled by exact DPLL
fn main() {
    let a: Vec<String> = std::env::args().collect();
    let (n, m, cnt, seed): (usize, usize, usize, u64) = (a[1].parse().unwrap(), a[2].parse().unwrap(), a[3].parse().unwrap(), a[4].parse().unwrap());
    let (mut s, mut u) = (0, 0);
    for i in 0..cnt { let h = arbitrary(n, m, seed.wrapping_mul(1_000_003) + 2 * i as u64); let mut v = vec![-1i8; n];
        let sat = if a.get(6).map(|s| s.as_str()) == Some("nolabel") { false } else { exact(n, &h, &mut v) }; if sat { s += 1 } else { u += 1 }
        let body: String = h.iter().map(|t| format!("{} {} {}\n", t[0], t[1], t[2])).collect();
        std::fs::write(format!("{}/r13-n{n}-m{m}-{i}-{}.cnf", a[5], if a.get(6).is_some() { "unl" } else if sat { "sat" } else { "unsat" }), body).unwrap(); }
    println!("n={n} m={m}: sat={s} unsat={u}");
}
