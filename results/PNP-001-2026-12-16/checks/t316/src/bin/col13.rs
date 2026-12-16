// col13 <graph> > out.cnf : 3-colouring as positive 1-in-3 (synthetic graphs only).
// vertex v: (x_v0,x_v1,x_v2); edge e=(u,v), colour c: (x_uc, x_vc, z_ec)  [z_ec = 1 iff neither endpoint has colour c]
use std::collections::BTreeSet;
fn graph(name: &str) -> (usize, Vec<(usize, usize)>) {
    let mut s = BTreeSet::new(); let mut add = |a: usize, b: usize| { s.insert((a.min(b), a.max(b))); };
    let n = match name {
        "b21" => { for i in 0..7 { let (a, b, c) = (|j: usize| j % 7, |j: usize| 7 + j % 7, |j: usize| 14 + j % 7);
            for (x, y) in [(a(i), a(i + 1)), (a(i), b(i)), (a(i), b(i + 3)), (b(i), c(i)), (b(i), c(i + 1)), (c(i), c(i + 2))] { add(x, y); } } 21 }
        "grotzsch" => { for i in 0..5 { add(i, (i + 1) % 5); add(5 + i, (i + 1) % 5); add(5 + i, (i + 4) % 5); add(10, 5 + i); } 11 }
        "gp72" => { for i in 0..7 { add(i, (i + 1) % 7); add(i, 7 + i); add(7 + i, 7 + (i + 2) % 7); } 14 }
        "m2c5" => { // Mycielski of Groetzsch (chi 5)
            let (n0, e0) = graph("grotzsch"); for &(x, y) in &e0 { add(x, y); add(n0 + x, y); add(n0 + y, x); } for i in 0..n0 { add(2 * n0, n0 + i); } 2 * n0 + 1 }
        "c13" => { for i in 0..13 { add(i, (i + 1) % 13); add(i, (i + 5) % 13); } 13 }
        "petersen" => { for i in 0..5 { add(i, (i + 1) % 5); add(i, 5 + i); add(5 + i, 5 + (i + 2) % 5); } 10 }
        _ => panic!("unknown graph"),
    };
    (n, s.into_iter().collect())
}
fn main() {
    let (n, es) = graph(&std::env::args().nth(1).unwrap());
    if std::env::args().nth(2).as_deref() == Some("pair") {
        // exact pair encoding: p_{e,a,b} = x_ua * x_vb (a != b); orientation delta_e = 2(p01+p12+p20) - 1 is LINEAR.
        // w_vc = 1 - x_vc via (x_vc, w_vc, f); f forced 0 by (f,a,b),(f? no) -> gadget (f,g0,g1),(f? ) below.
        // w_vc = 1 - x_vc via (x_vc, w_vc, f_v); per-vertex FALSE gadget f_v (no hub variable):
        // (a,b,f),(a,b,g),(f,g,h): f=1 => a=b=0 => g=1 => f+g=2, so f=0.
        let w = |v: usize, c: usize| 3 * n + 3 * v + c; let fb = |v: usize| 6 * n + 5 * v;
        for v in 0..n { let (f, g, a, b, h) = (fb(v), fb(v) + 1, fb(v) + 2, fb(v) + 3, fb(v) + 4);
            println!("{a} {b} {f}"); println!("{a} {b} {g}"); println!("{f} {g} {h}");
            println!("{} {} {}", 3 * v, 3 * v + 1, 3 * v + 2); for c in 0..3 { println!("{} {} {f}", 3 * v + c, w(v, c)); } }
        let mut nv = 11 * n;
        for &(u, v) in &es { let base = nv; nv += 6; let pv = |x: usize, y: usize| base + [(0, 1), (0, 2), (1, 0), (1, 2), (2, 0), (2, 1)].iter().position(|&t| t == (x, y)).unwrap();
            for c in 0..3 { let o: Vec<usize> = (0..3).filter(|&d| d != c).collect();
                println!("{} {} {}", pv(c, o[0]), pv(c, o[1]), w(u, c)); // sum_b p_{c,b} = x_uc
                println!("{} {} {}", pv(o[0], c), pv(o[1], c), w(v, c)); } } // sum_a p_{a,c} = x_vc
        eprintln!("pair encoding: n={n} m={} vars={nv}", es.len()); return;
    }
    for v in 0..n { println!("{} {} {}", 3 * v, 3 * v + 1, 3 * v + 2); }
    for (e, &(u, v)) in es.iter().enumerate() { for c in 0..3 { println!("{} {} {}", 3 * u + c, 3 * v + c, 3 * n + 3 * e + c); } }
    eprintln!("n={n} m={}", es.len());
}
