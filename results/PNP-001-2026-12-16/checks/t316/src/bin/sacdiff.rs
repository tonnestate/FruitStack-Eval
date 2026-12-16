#![allow(dead_code, unused_imports)]
mod reference {
    include!("sac.rs");
    pub fn run(n: usize, h: &[[usize; 3]], v: Vec<Option<i32>>) -> Result<Vec<Option<i32>>, ()> { sac(n, h, v) }
}
mod fast {
    include!("sacfast.rs");
    pub fn run(n: usize, h: &[[usize; 3]], v: Vec<Option<i32>>) -> Result<Vec<Option<i32>>, ()> { sac(n, h, v) }
}
fn main() {
    if std::env::args().nth(1).as_deref() == Some("boundaries") {
        for n in [63, 64, 65, 127, 128, 129] {
            let h = vec![[0, n - 2, n - 1], [1, n - 3, n - 1]];
            let init = vec![None; n];
            assert_eq!(reference::run(n, &h, init.clone()), fast::run(n, &h, init), "n={n}");
        }
        println!("6/6 bitset-boundary cases identical");
        return;
    }
    let mut seed = 0x7261_6e64_6f6d_1235u64;
    let mut rnd = || { seed ^= seed << 13; seed ^= seed >> 7; seed ^= seed << 17; seed };
    let mut refuted = 0;
    let cases = std::env::args().nth(1).map(|s| s.parse().unwrap()).unwrap_or(300);
    for case in 0..cases {
        let n = 3 + rnd() as usize % 18;
        let m = rnd() as usize % (n * 2 + 1);
        let mut h = Vec::new();
        for _ in 0..m {
            let a = rnd() as usize % n;
            let mut b = rnd() as usize % n;
            while b == a { b = rnd() as usize % n; }
            let mut c = rnd() as usize % n;
            while c == a || c == b { c = rnd() as usize % n; }
            h.push([a, b, c]);
        }
        let mut init = vec![None; n];
        if case % 3 == 0 { let i = rnd() as usize % n; init[i] = Some((rnd() % 2) as i32); }
        let a = reference::run(n, &h, init.clone());
        let b = fast::run(n, &h, init.clone());
        assert_eq!(a, b, "case={case} n={n} h={h:?} init={init:?}");
        if a.is_err() { refuted += 1; }
    }
    println!("{cases}/{cases} identical results (refuted={refuted}, not_refuted={})", cases-refuted);
}
