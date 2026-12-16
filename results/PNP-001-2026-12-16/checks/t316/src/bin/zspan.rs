// ZSPAN 2026-12-05: exact lattice membership. Rows r_i = [h_i | 1] (clause i: y_a+y_b+y_c = 1).
// Question: is the affine form t = [coeffs | rhs] in  span_Z{r_i} + m*Z^{n+1} ?
// If yes, every Cook certificate satisfies <coeffs,y> ≡ rhs (mod m) and the integer stage can
// derive it by Z-combinations. Method: Hermite normal form (gcd row ops, i128) of the basis
// {r_i} ∪ {m e_j}, then reduction of t. Landau: O((M+n)·n²) row ops, entries bounded by m-multiples after reduction.
use std::io::Read;
fn hnf(mut b: Vec<Vec<i128>>, cols: usize) -> Vec<Vec<i128>> {
    let mut r = 0;
    for c in 0..cols {
        loop {
            let nz: Vec<usize> = (r..b.len()).filter(|&i| b[i][c] != 0).collect();
            if nz.is_empty() { break; }
            let p = *nz.iter().min_by_key(|&&i| b[i][c].abs()).unwrap();
            b.swap(r, p);
            if b[r][c] < 0 { for x in b[r].iter_mut() { *x = -*x; } }
            let mut clean = true;
            for i in r + 1..b.len() { if b[i][c] != 0 {
                let q = b[i][c].div_euclid(b[r][c]);
                for k in 0..cols { b[i][k] -= q * b[r][k]; }
                if b[i][c] != 0 { clean = false; }
            }}
            if clean { r += 1; break; }
        }
        if r == b.len() { break; }
    }
    b.truncate(r); b
}
fn member(rows: &[Vec<i128>], m: i128, t: &[i128]) -> bool {
    let cols = t.len();
    let mut basis: Vec<Vec<i128>> = rows.to_vec();
    for j in 0..cols { let mut e = vec![0; cols]; e[j] = m; basis.push(e); }
    let h = hnf(basis, cols);
    let mut v = t.to_vec();
    for row in &h {
        let c = (0..cols).find(|&k| row[k] != 0).unwrap();
        if v[c] % row[c] != 0 { return false; }
        let q = v[c] / row[c];
        for k in 0..cols { v[k] -= q * row[k]; }
    }
    v.iter().all(|&x| x == 0)
}
fn rows_of(n: usize, clauses: &[[usize; 3]]) -> Vec<Vec<i128>> {
    clauses.iter().map(|c| { let mut r = vec![0i128; n + 1]; for &i in c { r[i] = 1; } r[n] = 1; r }).collect()
}
fn self_test() {
    // single clause on 3 vars
    let r = rows_of(3, &[[0, 1, 2]]);
    assert!(member(&r, 4, &[1, 1, 1, 1]));            // the clause itself
    assert!(member(&r, 4, &[3, 3, 3, 3]));            // 3x clause
    assert!(!member(&r, 4, &[1, 0, 0, 0]));           // y0 ≡ 0 not derivable
    assert!(member(&r, 4, &[4, 0, 0, 0]));            // trivially 0 mod 4
    assert!(!member(&r, 4, &[2, 2, 2, 0]));           // 2*(sum)=2 ≢ 0
    assert!(member(&r, 2, &[1, 1, 1, 1]) && member(&r, 3, &[2, 2, 2, 2]));
    // shared-pair clauses: (0,1,2),(0,1,3) => y2 - y3 = 0 is in the Z-span
    let r2 = rows_of(4, &[[0, 1, 2], [0, 1, 3]]);
    assert!(member(&r2, 4, &[0, 0, 1, 3, 0]));        // y2 - y3 ≡ 0 mod 4
    assert!(!member(&r2, 4, &[0, 0, 1, 0, 0]));
    println!("zspan self-test: 10/10 assertions passed");
}
fn main() {
    self_test();
    // optional: file mode  zspan <cnf> <m> <target as 'c0 c1 ... cn-1 rhs'>
    let a: Vec<String> = std::env::args().collect();
    if a.len() >= 4 {
        let mut s = String::new(); std::fs::File::open(&a[1]).unwrap().read_to_string(&mut s).unwrap();
        let cl: Vec<[usize; 3]> = s.lines().filter(|l| !l.trim().is_empty()).map(|l| { let v: Vec<usize> = l.split_whitespace().map(|x| x.parse().unwrap()).collect(); [v[0], v[1], v[2]] }).collect();
        let n = cl.iter().flatten().max().map_or(0, |&x| x + 1);
        let m: i128 = a[2].parse().unwrap();
        let t: Vec<i128> = a[3].split_whitespace().map(|x| x.parse().unwrap()).collect();
        assert_eq!(t.len(), n + 1, "target needs n coefficients + rhs (n={n})");
        println!("member = {}", member(&rows_of(n, &cl), m, &t));
    }
}
