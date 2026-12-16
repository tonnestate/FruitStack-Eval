// T363 §21.3 check: linear spaces of alternating forms over F2 all of rank <= 2
// are (i) common vector in all images or (ii) all images inside one 3-dim space.
type M = Vec<u32>; // rows of an n x n alternating matrix, bit j of row i
fn form(mask: u64, n: usize) -> M {
    let mut m = vec![0u32; n];
    let mut k = 0;
    for i in 0..n { for j in i + 1..n { if mask >> k & 1 == 1 { m[i] |= 1 << j; m[j] |= 1 << i; } k += 1; } }
    m
}
fn rank(rows: &[u32]) -> usize {
    let mut r: Vec<u32> = rows.to_vec(); let mut rk = 0;
    for bit in 0..32 { if let Some(p) = (rk..r.len()).find(|&i| r[i] >> bit & 1 == 1) {
        r.swap(rk, p); let pv = r[rk]; for i in 0..r.len() { if i != rk && r[i] >> bit & 1 == 1 { r[i] ^= pv; } } rk += 1; } }
    rk
}
fn in_image(m: &M, v: u32) -> bool { // image = row space (symmetric)
    let mut a = m.clone(); let r0 = rank(&a); a.push(v); rank(&a) == r0
}
fn main() {
    let mut rng: u64 = 0x9E3779B97F4A7C15;
    let mut next = || { rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; rng };
    for &(n, mode) in &[(4usize, 0u8), (5, 1), (5, 2), (6, 2)] {
        let p = n * (n - 1) / 2; let nf = 1u64 << p;
        let mut gens: Vec<Vec<u64>> = Vec::new();
        match mode {
            0 => for a in 1..nf { for b in a..nf { for c in b..nf { gens.push(vec![a, b, c]); } } },
            1 => for a in 1..nf { for b in a..nf { gens.push(vec![a, b]); } },
            _ => for _ in 0..200_000 { gens.push(vec![next() % nf, next() % nf, next() % nf]); },
        }
        let (mut low, mut bad, mut conv) = (0u64, 0u64, 0u64);
        for g in &gens {
            let k = g.len();
            let elems: Vec<u64> = (1..1u64 << k).map(|s| (0..k).fold(0, |x, i| if s >> i & 1 == 1 { x ^ g[i] } else { x })).filter(|&x| x != 0).collect();
            let ms: Vec<M> = elems.iter().map(|&x| form(x, n)).collect();
            let all_low = ms.iter().all(|m| rank(m) <= 2);
            let common = (1..1u32 << n).any(|v| ms.iter().all(|m| in_image(m, v)));
            let sum3 = rank(&ms.iter().flatten().copied().collect::<Vec<_>>()) <= 3;
            if all_low { low += 1; if !(common || sum3) { bad += 1; } }
            // converse: (common or sum3) with all generators rank<=2 must give all_low
            let gen_low = g.iter().filter(|&&x| x != 0).all(|&x| rank(&form(x, n)) <= 2);
            if gen_low && (common || sum3) && !all_low { conv += 1; }
        }
        println!("n={n} mode={mode} spaces={} all_rank<=2={low} classification_violations={bad} converse_violations={conv}", gens.len());
    }
}
