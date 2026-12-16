// PNP-001 — Lasserre level 1 (degree-2 moment SDP) for positive 1-in-3, numerical evidence only (Claude, 2026-12-05).
// las1 <cnf> [iters]: M (k+1)x(k+1), M00=1, M0i=Mii=p_i, Mij=E[y_i y_j]. Equalities: clause p_a+p_b+p_c=1; in-clause M_ab=0;
// localizing y_j·(y_a+y_b+y_c-1)=0: M_aj+M_bj+M_cj - M_0j = 0 for every clause and every j. Alternating projections between
// the affine set (weighted least squares via CG, Frobenius metric) and the PSD cone. Reports residual distance.
fn jacobi(mut a: Vec<Vec<f64>>) -> (Vec<f64>, Vec<Vec<f64>>) { let n = a.len(); let mut v = vec![vec![0.0; n]; n]; for i in 0..n { v[i][i] = 1.0; }
    for _ in 0..60 { let mut off = 0.0; for p in 0..n { for q in p + 1..n { off += a[p][q] * a[p][q]; } } if off < 1e-20 { break; }
        for p in 0..n { for q in p + 1..n { if a[p][q].abs() < 1e-300 { continue; } let th = (a[q][q] - a[p][p]) / (2.0 * a[p][q]);
            let t = if th == 0.0 { 1.0 } else { th.signum() / (th.abs() + (th * th + 1.0).sqrt()) }; let c = 1.0 / (t * t + 1.0).sqrt(); let s = t * c;
            for k in 0..n { let (x, y) = (a[k][p], a[k][q]); a[k][p] = c * x - s * y; a[k][q] = s * x + c * y; }
            for k in 0..n { let (x, y) = (a[p][k], a[q][k]); a[p][k] = c * x - s * y; a[q][k] = s * x + c * y; }
            for k in 0..n { let (x, y) = (v[k][p], v[k][q]); v[k][p] = c * x - s * y; v[k][q] = s * x + c * y; } } } }
    ((0..n).map(|i| a[i][i]).collect(), v) }
fn main() {
    let a: Vec<String> = std::env::args().collect(); let iters: usize = a.get(2).map_or(1500, |s| s.parse().unwrap());
    let cl: Vec<[usize; 3]> = std::fs::read_to_string(&a[1]).unwrap().lines().filter(|l| !l.trim().is_empty())
        .map(|l| { let x: Vec<usize> = l.split_whitespace().map(|s| s.parse().unwrap()).collect(); [x[0], x[1], x[2]] }).collect();
    let mut vs: Vec<usize> = cl.iter().flatten().copied().collect(); vs.sort(); vs.dedup(); let k = vs.len(); let id = |x: usize| vs.binary_search(&x).unwrap() + 1;
    let d = k + 1; let ix = |i: usize, j: usize| { let (i, j) = (i.min(j), i.max(j)); i * d - i * (i + 1) / 2 + j }; let nvar = d * (d + 1) / 2;
    let w: Vec<f64> = (0..d).flat_map(|i| (i..d).map(move |j| if i == j { 1.0 } else { 2.0 })).collect();
    let mut rows: Vec<(Vec<(usize, f64)>, f64)> = vec![(vec![(ix(0, 0), 1.0)], 1.0)];
    for i in 1..d { rows.push((vec![(ix(0, i), 1.0), (ix(i, i), -1.0)], 0.0)); }
    for c in &cl { let t = [id(c[0]), id(c[1]), id(c[2])]; rows.push((t.iter().map(|&x| (ix(0, x), 1.0)).collect(), 1.0));
        for p in 0..3 { for q in p + 1..3 { rows.push((vec![(ix(t[p], t[q]), 1.0)], 0.0)); } }
        for j in 1..d { let mut r: Vec<(usize, f64)> = vec![]; for &x in &t { r.push((ix(x, j), 1.0)); } r.push((ix(0, j), -1.0));
            let mut acc: std::collections::BTreeMap<usize, f64> = Default::default(); for (u, v) in r { *acc.entry(u).or_insert(0.0) += v; }
            rows.push((acc.into_iter().filter(|x| x.1 != 0.0).collect(), 0.0)); } }
    let nr = rows.len();
    // affine projection: x = z - W^-1 Aᵀ y, (A W^-1 Aᵀ) y = A z - b   (CG)
    let proj = |z: &Vec<f64>| -> (Vec<f64>, f64) {
        let ax = |x: &Vec<f64>| -> Vec<f64> { rows.iter().map(|(r, _)| r.iter().map(|&(u, c)| c * x[u]).sum()).collect() };
        let atw = |y: &Vec<f64>| -> Vec<f64> { let mut o = vec![0.0; nvar]; for (t, (r, _)) in rows.iter().enumerate() { for &(u, c) in r { o[u] += c * y[t] / w[u]; } } o };
        let res: Vec<f64> = ax(z).iter().zip(&rows).map(|(v, (_, b))| v - b).collect(); let r0: f64 = res.iter().map(|x| x * x).sum::<f64>().sqrt();
        let mut y = vec![0.0; nr]; let mut r = res.clone(); let mut p = r.clone(); let mut rs: f64 = r.iter().map(|x| x * x).sum();
        for _ in 0..400 { if rs < 1e-24 { break; } let ap = ax(&atw(&p)); let al = rs / p.iter().zip(&ap).map(|(a, b)| a * b).sum::<f64>();
            for t in 0..nr { y[t] += al * p[t]; r[t] -= al * ap[t]; } let rn: f64 = r.iter().map(|x| x * x).sum(); for t in 0..nr { p[t] = r[t] + rn / rs * p[t]; } rs = rn; }
        let c = atw(&y); (z.iter().zip(&c).map(|(a, b)| a - b).collect(), r0) };
    let tomat = |x: &Vec<f64>| -> Vec<Vec<f64>> { (0..d).map(|i| (0..d).map(|j| x[ix(i, j)]).collect()).collect() };
    let mut z = vec![0.0; nvar]; z[ix(0, 0)] = 1.0; for i in 1..d { z[ix(0, i)] = 1.0 / 3.0; z[ix(i, i)] = 1.0 / 3.0; }
    let (mut gap, mut lmin) = (0.0, 0.0);
    for it in 0..iters { let (x, _) = proj(&z); let (ev, vv) = jacobi(tomat(&x)); lmin = ev.iter().cloned().fold(1e9, f64::min);
        let mut p = vec![0.0; nvar]; for t in 0..d { if ev[t] <= 0.0 { continue; } for i in 0..d { for j in i..d { p[ix(i, j)] += ev[t] * vv[i][t] * vv[j][t]; } } }
        gap = x.iter().zip(&p).zip(&w).map(|((a, b), c)| c * (a - b) * (a - b)).sum::<f64>().sqrt(); z = p;
        if it % 250 == 0 || it + 1 == iters { eprintln!("it {it}: dist(affine point, PSD cone) = {gap:.3e}, λmin(affine point) = {lmin:.3e}"); } }
    println!("las1 {}: clauses={} vars={} rows={} | final dist(affine,PSD)={:.3e} λmin={:.3e} -> {}", a[1], cl.len(), k, nr, gap, lmin,
        if gap.is_nan() { "affine system inconsistent or ill-posed (linear-level refutation?)" } else if gap < 1e-6 { "FEASIBLE (numerical): Lasserre-1 does NOT refute" } else if gap > 1e-3 { "apparently INFEASIBLE (numerical; needs exact certificate)" } else { "INCONCLUSIVE" }); }
