#[cfg(test)]
use std::collections::VecDeque;

// A fiber is an explicitly supplied list of local states. Every local state is
// reachable; a global fiber changes one block and fixes all other blocks.
fn normalize(n: usize, fibers: &[Vec<usize>]) -> Result<(Vec<usize>, Vec<usize>), &'static str> {
    if n == 0 { return Err("empty local domain"); }
    let mut parent: Vec<usize> = (0..n).collect();
    fn root(p: &mut [usize], x: usize) -> usize {
        if p[x] != x { p[x] = root(p, p[x]); }
        p[x]
    }
    for fiber in fibers {
        if fiber.iter().any(|&v| v >= n) { return Err("state outside domain"); }
        if let Some((&a, tail)) = fiber.split_first() {
            for &b in tail {
                let (ra, rb) = (root(&mut parent, a), root(&mut parent, b));
                if ra != rb { let (lo, hi) = (ra.min(rb), ra.max(rb)); parent[hi] = lo; }
            }
        }
    }
    let roots: Vec<_> = (0..n).map(|i| root(&mut parent, i)).collect();
    let mut sizes = vec![0; n];
    for &r in &roots { sizes[r] += 1; }
    Ok((roots, sizes))
}

fn main() {
    let start = std::time::Instant::now();
    let (rep, sizes) = normalize(4, &[vec![0, 1, 2], vec![3]]).unwrap();
    let k = 128;
    assert_eq!(rep, [0, 0, 0, 3]);
    assert_eq!((sizes[0], sizes[3]), (3, 1));
    println!("blocks={k}, variables={}, classes=2^{k}, states=4^{k}, local_mapping={rep:?}, construction_us={}", 2*k, start.elapsed().as_micros());
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn compare_global_partition_with_bfs() {
        // Independent reachability enumeration on 4^3 states.
        for pattern in 0u32..256 {
            let fibers: Vec<Vec<usize>> = (0..2).map(|i| (0..4).filter(|v| pattern & (1 << (i*4+v)) != 0).collect()).collect();
            let (rep, _) = normalize(4, &fibers).unwrap();
            for start in 0..64usize {
                let mut seen = [false; 64];
                let mut todo = VecDeque::from([start]); seen[start] = true;
                while let Some(v) = todo.pop_front() {
                    for block in 0..3 {
                        let shift = 2*block; let a = (v >> shift) & 3;
                        for f in &fibers { if f.contains(&a) { for &b in f {
                            let w = (v & !(3 << shift)) | (b << shift);
                            if !seen[w] { seen[w] = true; todo.push_back(w); }
                        } } }
                    }
                }
                for (v, reachable) in seen.iter().enumerate() {
                    let same = (0..3).all(|b| rep[(start >> (2*b)) & 3] == rep[(v >> (2*b)) & 3]);
                    assert_eq!(*reachable, same, "pattern {pattern} start {start} end {v}");
                }
            }
        }
        assert!(normalize(2, &[vec![2]]).is_err());
    }
}
