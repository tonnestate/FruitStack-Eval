#[allow(dead_code)]
mod pnp {
    include!("../certtransport/src/main.rs");
    pub fn plus(a: &[u32], b: &[u32]) -> Vec<u32> { add(&a.to_vec(), &b.to_vec()) }
    pub fn times(a: &[u32], b: &[u32]) -> Vec<u32> { mul(&a.to_vec(), &b.to_vec()) }
}
use pnp::{plus, times};
use std::collections::BTreeMap;

type Poly = Vec<u32>;

// Monomial multipliers are deliberately bounded; failure means unknown, not invalid.
fn construct(q: &[Poly], target: &[u32], n: u32, degree: u32) -> Option<Vec<Poly>> {
    assert!(n <= 16);
    let mut basis: BTreeMap<u32, (Poly, Vec<usize>)> = BTreeMap::new();
    let mut cols = Vec::new();
    for (j, generator) in q.iter().enumerate() {
        for mask in 0..(1u32 << n) {
            if mask.count_ones() > degree { continue; }
            let id = cols.len();
            cols.push((j, mask));
            let mut p = times(&[mask], generator);
            let mut witness = vec![id];
            while let Some(&pivot) = p.last() {
                if let Some((b, w)) = basis.get(&pivot) {
                    p = plus(&p, b);
                    witness = xor_indices(&witness, w);
                } else {
                    basis.insert(pivot, (p, witness));
                    break;
                }
            }
        }
    }
    let mut p = target.to_vec();
    let mut witness = Vec::new();
    while let Some(&pivot) = p.last() {
        let (b, w) = basis.get(&pivot)?;
        p = plus(&p, b);
        witness = xor_indices(&witness, w);
    }
    let mut out = vec![Vec::new(); q.len()];
    for id in witness { let (j, mask) = cols[id]; out[j] = plus(&out[j], &[mask]); }
    Some(out)
}

fn xor_indices(a: &[usize], b: &[usize]) -> Vec<usize> {
    let mut all = a.iter().chain(b).copied().collect::<Vec<_>>();
    all.sort_unstable();
    let mut out = Vec::new();
    for i in all { if out.last() == Some(&i) { out.pop(); } else { out.push(i); } }
    out
}

fn verify(q: &[Poly], target: &[u32], multipliers: &[Poly]) -> bool {
    q.len() == multipliers.len() && q.iter().zip(multipliers).fold(Vec::new(), |s, (q, p)| plus(&s, &times(q, p))) == target
}

fn synthesize(q: &[Poly], f: &[u32], observations: &[Poly], n: u32, degree: u32) -> Option<Vec<Poly>> {
    let mut product = vec![0];
    let mut local = Vec::new();
    let mut prefixes = Vec::new();
    for b in observations {
        prefixes.push(product.clone());
        let target = times(b, f);
        let cert = construct(q, &target, n, degree)?;
        if !verify(q, &target, &cert) { return None; }
        local.push(cert);
        product = times(&product, &plus(&[0], b));
    }
    let cover = construct(q, &product, n, degree)?;
    if !verify(q, &product, &cover) { return None; }
    let mut result = cover.iter().map(|p| times(f, p)).collect::<Vec<_>>();
    for (prefix, cert) in prefixes.iter().zip(local) {
        for (out, p) in result.iter_mut().zip(cert) { *out = plus(out, &times(prefix, &p)); }
    }
    if verify(q, f, &result) { Some(result) } else { None }
}

fn main() {
    // Coupled gadget xy=0, (1+x)z=0, (1+y)z=0. No solution enumeration.
    let q = vec![vec![3], vec![4, 5], vec![4, 6]];
    let mut discovery = None;
    for candidate in 0..3 {
        let target = vec![1 << candidate];
        if construct(&q, &target, 3, 0).is_some() { continue; }
        for split in 0..3 {
            let bit = 1 << split;
            let observations = vec![vec![bit], vec![0, bit]];
            if let Some(cert) = synthesize(&q, &target, &observations, 3, 1) {
                discovery = Some((target, observations, cert));
                break;
            }
        }
        if discovery.is_some() { break; }
    }
    let (f, observations, cert) = discovery.expect("discover a new affine consequence");
    assert_eq!(f, vec![4]);
    assert!(verify(&q, &f, &cert));
    assert!(synthesize(&q, &f, &[vec![1]], 3, 1).is_none());
    assert!(synthesize(&q, &[0], &observations, 3, 1).is_none());
    let mut damaged = cert.clone();
    damaged[0] = plus(&damaged[0], &[0]);
    assert!(!verify(&q, &f, &damaged));
    let direct = construct(&q, &f, 3, 1).expect("direct baseline");
    assert!(verify(&q, &f, &direct));
    println!("automatically discovered target={f:?} split={observations:?}; composed certificate={cert:?}; uncovered and false-target controls=passed; corrupt certificate=rejected; direct baseline=passed");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn coupled_synthetic_search_and_exhaustive_controls() {
        let n = 5u32;
        let mut seed = 0x6a09e667u32;
        let mut local_wins = 0;
        let mut instances = 0;
        let mut checked = 0;
        for _ in 0..120 {
            let mut q = Vec::new();
            for _ in 0..5 {
                let mut affine = || {
                    seed ^= seed << 13; seed ^= seed >> 17; seed ^= seed << 5;
                    let bits = seed & 63;
                    (0..=n).filter(|i| bits & (1 << i) != 0)
                        .map(|i| if i == n { 0 } else { 1 << i }).collect::<Vec<_>>()
                };
                let (a, b) = (affine(), affine());
                let mut a = a; let mut b = b;
                a.sort_unstable(); b.sort_unstable();
                q.push(times(&a, &b));
            }
            instances += 1;
            for candidate in 0..n {
                let f = vec![1 << candidate];
                if construct(&q, &f, n, 0).is_some() { continue; }
                for split in 0..n {
                    let bit = 1 << split;
                    if let Some(cert) = synthesize(&q, &f, &[vec![bit], vec![0, bit]], n, 0) {
                        assert!(verify(&q, &f, &cert));
                        for x in 0..(1 << n) {
                            let eval = |p: &Poly| p.iter().filter(|&&m| x & m == m).count() % 2 == 1;
                            assert!(!q.iter().all(|p| !eval(p)) || !eval(&f));
                        }
                        // Composition can raise multiplier degree by one.
                        assert!(construct(&q, &f, n, 1).is_some());
                        checked += 1;
                        local_wins += 1;
                        break;
                    }
                }
            }
        }
        println!("instances={instances} bounded_local_degree0_vs_direct_degree0={local_wins} independently_exhaustive_checked={checked} direct_degree1_also_succeeds={checked}");
    }
}
