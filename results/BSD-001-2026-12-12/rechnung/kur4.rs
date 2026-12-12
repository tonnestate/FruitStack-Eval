// kur4: Kurihara numbers delta_{q1 q2} for 389a1, division-free hot loop, all p | g_odd in one pass.
// Same math as kur3 (Kim 2203.12159 §1.4.3); eliminations: (1) symbol lookup t[d*inv(c) mod 389] (L1-resident,
// const-divisor reductions), (2) small partial quotients by subtraction, (3) CRT residues by counters,
// (4) dlogs mod g_odd = gcd(q1-1,q2-1)_odd so one pass gives delta mod every p | g_odd (H-R10-A1),
// (5) inner sum T[x] += s*L2[y] without modular reduction. Optional asm eval: build with --cfg asm.
// usage: kur4 check | kur4 pair q1 e1 q2 e2 [threads] | kur4 bench a0 count n
use std::fs;
const N: u64 = 389;
struct Ms { t: [i64; 390], inv: [u64; 389] }
impl Ms {
    fn load() -> Ms {
        let s = fs::read_to_string("manin.txt").unwrap();
        let v: Vec<i64> = s.lines().skip(1).map(|l| l.trim().parse().unwrap()).collect();
        let mut t = [0i64; 390]; t.copy_from_slice(&v[..390]);
        let mut inv = [0u64; 389];
        for c in 1..N { inv[c as usize] = (1..N).find(|&x| x * c % N == 1).unwrap(); }
        Ms { t, inv }
    }
    // x^+({oo -> a/n}) = sum_j sym(q_j, (-1)^{j-1} q_{j-1}), sym(c,d) = t[d*c^{-1} mod N] (c != 0), t[N] (c == 0)
    #[inline(always)]
    fn eval_rs(&self, a: u64, n: u64) -> i64 {
        let (mut num, mut den) = (a, n);
        let (mut r1, mut r2) = (0u64, 1u64); // q_{j-1}, q_{j-2} mod N
        let mut neg = true; // sign (-1)^{j-1}: j=0 -> -1
        let mut s = 0i64;
        loop {
            let (c, r) = if num < den { (0, num) } else {
                let r = num - den;
                if r < den { (1, r) } else if r - den < den { (2, r - den) } else { (num / den, num % den) }
            };
            let rj = ((c % N) * r1 + r2) % N;
            let d = if neg { (N - r1) % N } else { r1 };
            s += if rj == 0 { self.t[N as usize] } else { self.t[(d * self.inv[rj as usize] % N) as usize] };
            r2 = r1; r1 = rj; neg = !neg;
            if r == 0 { break; }
            num = den; den = r;
        }
        s
    }
    #[inline(always)]
    fn eval(&self, a: u64, n: u64) -> i64 {
        #[cfg(asm)] { unsafe { eval389(a, n, self.t.as_ptr(), self.inv.as_ptr()) } }
        #[cfg(not(asm))] { self.eval_rs(a, n) }
    }
}
#[cfg(asm)]
extern "C" { fn eval389(a: u64, n: u64, t: *const i64, inv: *const u64) -> i64; }

fn dlog(q: u64, eta: u64, g: u64) -> Vec<u64> {
    let mut l = vec![0u64; q as usize]; let mut x = 1u64;
    for k in 0..q - 1 { l[x as usize] = k % g; x = x * eta % q; } l
}
fn gcd(a: u64, b: u64) -> u64 { if b == 0 { a } else { gcd(b, a % b) } }
fn odd(mut g: u64) -> u64 { while g % 2 == 0 { g /= 2; } g }

// S = sum_{0<a<n/2, (a,n)=1} [a/n]^+ L1(a) L2(a) mod g; delta_p = 2S mod p for p | g (log(-1) = (q-1)/2 = 0 mod g_odd).
fn delta2(m: &Ms, q1: u64, e1: u64, q2: u64, e2: u64, th: u64) -> (u64, u64) {
    let g = odd(gcd(q1 - 1, q2 - 1));
    let (l1, l2) = (dlog(q1, e1, g), dlog(q2, e2, g));
    let n = q1 * q2; let half = (n + 1) / 2; let chunk = (half - 1 + th - 1) / th;
    let s: u128 = std::thread::scope(|sc| {
        let hs: Vec<_> = (0..th).map(|t| { let (l1, l2) = (&l1, &l2); sc.spawn(move || {
            let a0 = 1 + t * chunk; let a1 = (a0 + chunk).min(half);
            let mut tx = vec![0i64; q1 as usize];
            let (mut x, mut y) = (a0 % q1, a0 % q2);
            for a in a0..a1 {
                if x != 0 && y != 0 { let w = l2[y as usize]; if w != 0 && l1[x as usize] != 0 { tx[x as usize] += m.eval(a, n) * w as i64; } }
                x += 1; if x == q1 { x = 0; } y += 1; if y == q2 { y = 0; }
            }
            let gi = g as i128; let mut acc: i128 = 0;
            for xx in 1..q1 as usize { acc = (acc + (tx[xx] as i128).rem_euclid(gi) * l1[xx] as i128) % gi; }
            acc as u128 }) }).collect();
        hs.into_iter().map(|h| h.join().unwrap()).sum()
    });
    ((2 * s % g as u128) as u64, g)
}
fn main() {
    let a: Vec<String> = std::env::args().collect(); let m = Ms::load(); let g = |i: usize| a[i].parse::<u64>().unwrap();
    match a[1].as_str() {
        "check" => { let (mut ok, mut bad) = (0, 0);
            for l in fs::read_to_string("check.txt").unwrap().lines() {
                let v: Vec<i64> = l.split_whitespace().map(|x| x.parse().unwrap()).collect();
                if m.eval(v[0] as u64, v[1] as u64) == v[2] { ok += 1 } else { bad += 1 } }
            println!("check ok={} bad={}", ok, bad); }
        "pair" => { let th = if a.len() > 6 { g(6) } else { 6 }; let t0 = std::time::Instant::now();
            let (s, gg) = delta2(&m, g(2), g(3), g(4), g(5), th);
            let ps: Vec<u64> = (3..=gg).filter(|&p| gg % p == 0 && (2..p).take_while(|d| d * d <= p).all(|d| p % d != 0)).collect();
            let ds: Vec<String> = ps.iter().map(|p| format!("{}:{}", p, s % p)).collect();
            println!("n={}*{} g_odd={} S2={} delta[p]={} secs={:.1}", g(2), g(4), gg, s, ds.join(","), t0.elapsed().as_secs_f64()); }
        "bench" => { let (a0, cnt, n) = (g(2), g(3), g(4)); let t0 = std::time::Instant::now(); let mut s = 0i64;
            for a in a0..a0 + cnt { s += m.eval(a, n); }
            println!("sum={} ns_per_eval={:.1}", s, t0.elapsed().as_nanos() as f64 / cnt as f64); }
        "equiv" => { let cnt = g(2); let mut st: u64 = 0x9E3779B97F4A7C15; let mut bad = 0u64; // xorshift; a small/large, n up to 2^36
            for i in 0..cnt { st ^= st << 13; st ^= st >> 7; st ^= st << 17;
                let n = 2 + (st >> 28) % (1u64 << 36); let a = if i % 4 == 0 { 1 + st % 1000 } else { 1 + st % (n - 1) };
                if gcd(a, n) != 1 { continue; } if m.eval(a, n) != m.eval_rs(a, n) { bad += 1; } }
            println!("equiv cnt={} bad={}", cnt, bad); }
        _ => {}
    }
}
