use std::collections::BTreeSet;

type Poly = BTreeSet<u64>;
fn toggle(p: &mut Poly, x: u64) { if !p.insert(x) { p.remove(&x); } }
fn derivative(p: &Poly, i: usize) -> Poly {
    p.iter().filter(|&&m| m & (1 << i) != 0).map(|&m| m ^ (1 << i)).collect()
}
fn integrate(g: &[Poly], initial: bool) -> Result<Poly, (usize, usize)> {
    assert!(g.len() <= 63);
    for i in 0..g.len() {
        if !derivative(&g[i], i).is_empty() { return Err((i, i)); }
        for j in 0..i {
            if derivative(&g[i], j) != derivative(&g[j], i) { return Err((i, j)); }
        }
    }
    let mut f = Poly::new();
    if initial { f.insert(0); }
    for (i, p) in g.iter().enumerate() {
        for &m in p { if m >> i == 0 { toggle(&mut f, m | (1 << i)); } }
    }
    Ok(f)
}

// The existing recexchange span_insert, extended to 64-bit rows.
fn span_insert(b: &mut Vec<u64>, mut v: u64) -> bool {
    for &x in b.iter() { v = v.min(v ^ x); }
    if v == 0 { false } else { b.push(v); b.sort_unstable_by(|a, c| c.cmp(a)); true }
}
fn in_span(b: &[u64], mut v: u64) -> bool {
    for &x in b { v = v.min(v ^ x); }
    v == 0
}
// Coefficients of the transition vectors in ANF, each (input monomial, output vector).
// shortcut: the caller must independently certify the entire input cube feasible.
fn extract(k: usize, n: usize, terms: &[Vec<(u64,u64)>]) -> (Vec<u64>, Vec<u64>, bool) {
    assert!(k <= 63 && n < 63);
    for p in terms { for &(m,v) in p { assert!(m >> k == 0 && m.count_ones() <= 2 && v >> (n+1) == 0); } }
    let mut basis = Vec::new();
    let mut selected = vec![0];
    let mut points = Vec::new();
    for i in 0..k { points.push(1u64 << i); }
    for i in 0..k { for j in 0..i { points.push((1u64 << i) | (1u64 << j)); } }
    for x in points {
        let mut added = false;
        for p in terms {
            let a = p.iter().fold(0, |v, &(m,c)| if m & x == m { v ^ c } else { v });
            // Subtract the transition at the reference point, which need not be zero in input.
            let a0 = p.iter().filter(|&&(m,_)| m == 0).fold(0, |v, &(_,c)| v ^ c);
            added |= span_insert(&mut basis, a ^ a0);
        }
        if added { selected.push(x); }
        if in_span(&basis, 1u64 << n) { return (basis, selected, true); }
    }
    (basis, selected, false)
}

#[cfg(test)]
mod tests {
    use super::*;
    fn p(ms: &[u64]) -> Poly { ms.iter().copied().collect() }
    #[test] fn sparse_integration_and_obstructions() {
        let f=p(&[0, 1, 3, 0b1100, 0b111111]);
        let g=(0..6).map(|i| derivative(&f,i)).collect::<Vec<_>>();
        assert_eq!(integrate(&g,true),Ok(f));
        let mut bad=g.clone(); toggle(&mut bad[0],1); assert!(integrate(&bad,true).is_err());
        let mut bad=g; toggle(&mut bad[0],2); assert!(integrate(&bad,true).is_err());
        let high=p(&[(1u64<<50)-1]);
        let g=(0..50).map(|i| derivative(&high,i)).collect::<Vec<_>>();
        assert_eq!(integrate(&g,false),Ok(high));
    }
    #[test] fn quadratic_region_full_span_and_early_contradiction() {
        let terms=vec![vec![(1,1),(3,2),(4,4)],vec![(2,8),(5,3)]];
        let (basis,selected,empty)=extract(4,4,&terms);
        assert!(!empty); assert!(selected.len()<=6);
        for x in 0..16 { for p in &terms {
            let v=p.iter().fold(0,|v,&(m,c)| if m&x==m {v^c}else{v});
            assert!(in_span(&basis,v));
        }}
        let (basis,selected,empty)=extract(4,4,&[vec![(3,16)]]);
        assert!(empty && in_span(&basis,16) && selected.len()<=6);
    }
    #[test] #[should_panic] fn rejects_cubic_input() { extract(3,2,&[vec![(7,1)]]); }
}
fn main() { println!("Run with: rustc --test main.rs -O -o /tmp/symbolic_drift_test && /tmp/symbolic_drift_test"); }
