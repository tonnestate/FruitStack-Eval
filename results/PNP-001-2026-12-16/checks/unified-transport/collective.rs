use std::collections::{HashSet, VecDeque};
use std::time::Instant;

// Literal 2*v is !x_v; literal 2*v+1 is x_v. Each pair forbids both literals.
pub(crate) type Constraint = (usize, usize);

pub(crate) fn family(k: usize) -> (usize, Vec<Constraint>) {
    let n = 1 + 2*k + k*k;
    let mut q = Vec::new();
    for i in 0..k { q.push((1, 2*(1+i)+1)); }
    for j in 0..k { q.push((0, 2*(1+k+j)+1)); }
    for i in 0..k { for j in 0..k {
        let z = 1+2*k+i*k+j;
        q.push((2*(1+i), 2*z+1));
        q.push((2*(1+k+j), 2*z+1));
    }}
    (n, q)
}

pub(crate) fn graph(n: usize, q: &[Constraint]) -> Vec<Vec<(usize, usize)>> {
    let mut g = vec![Vec::new(); 2*n];
    for (id, &(a,b)) in q.iter().enumerate() {
        g[a].push((b^1, id)); g[b].push((a^1, id));
    }
    g
}

// An implication path pair from x to y and !y is an independently checkable proof x=0.
fn forced_zero(g: &[Vec<(usize,usize)>], q: &[Constraint], var: usize) -> Option<usize> {
    let root = 2*var+1;
    let mut parent = vec![None; g.len()];
    parent[root] = Some((root, usize::MAX));
    let mut queue = VecDeque::from([root]);
    while let Some(u) = queue.pop_front() {
        for &(v, id) in &g[u] {
            if parent[v].is_some() { continue; }
            parent[v] = Some((u,id));
            if parent[v^1].is_some() {
                let mut length = 0;
                for mut p in [v, v^1] {
                    while p != root {
                        let (prev, cid) = parent[p]?;
                        let (a,b) = *q.get(cid)?;
                        if !((prev == a && p == b^1) || (prev == b && p == a^1)) { return None; }
                        p = prev; length += 1;
                        if length > 2*g.len() { return None; }
                    }
                }
                return Some(length);
            }
            queue.push_back(v);
        }
    }
    None
}

fn satisfied(q: &[Constraint], hot: &[usize]) -> bool {
    let lit = |x: usize| hot.contains(&(x/2)) == (x%2 == 1);
    q.iter().all(|&(a,b)| !(lit(a) && lit(b)))
}

fn run(k: usize) {
    let start = Instant::now();
    let (n,q) = family(k);
    let g = graph(n,&q);
    let pairs: HashSet<_> = q.iter().map(|&(a,b)| { let (a,b)=(a/2,b/2); (a.min(b),a.max(b)) }).collect();
    assert_eq!(pairs.len(),q.len());
    let mut fixed = vec![false;n];
    let mut path_edges = 0;
    for (v, entry) in fixed.iter_mut().enumerate() {
        if let Some(len) = forced_zero(&g,&q,v) { *entry = true; path_edges += len; }
    }
    assert!(satisfied(&q,&[]));
    let mut witnesses = 1;
    for (v,&zero) in fixed.iter().enumerate() {
        if !zero {
            let witness = if (1+k..1+2*k).contains(&v) { vec![0,v] } else { vec![v] };
            assert!(satisfied(&q,&witness));
            witnesses += 1;
        }
    }
    assert_eq!(fixed.iter().filter(|&&x| x).count(), k*k);
    assert_eq!(witnesses,2*k+2);
    println!("k={k} variables={n} constraints={} forced={} witnesses={witnesses} path_edges={path_edges} wall_ms={}",q.len(),k*k,start.elapsed().as_millis());
}

fn main() {
    for k in [1, 3, 10, 30, 100] { run(k); }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn implication_proofs_match_exhaustive_satisfiable_systems() {
        let n = 6;
        let mut seed = 41_u64;
        let mut checked = 0;
        for _ in 0..2000 {
            let mut q = Vec::new();
            for _ in 0..10 {
                seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1);
                let a = ((seed >> 32) as usize) % (2*n);
                seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1);
                let b = ((seed >> 32) as usize) % (2*n);
                q.push((a,b));
            }
            let models: Vec<usize> = (0..1<<n).filter(|mask| q.iter().all(|&(a,b)| {
                let lit = |x: usize| ((mask >> (x/2)) & 1 != 0) == (x%2 == 1);
                !(lit(a) && lit(b))
            })).collect();
            if models.is_empty() { continue; }
            checked += 1;
            let g = graph(n,&q);
            for v in 0..n {
                assert_eq!(forced_zero(&g,&q,v).is_some(), models.iter().all(|m| m & (1<<v) == 0));
            }
        }
        assert!(checked > 500);
    }
}
