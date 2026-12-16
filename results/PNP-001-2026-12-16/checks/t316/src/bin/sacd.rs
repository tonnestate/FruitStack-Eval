// PNP-001 — nested singleton probing SAC_d with exact-one propagation only (Claude, 2026-12-05).
// sacd <cnf> <dmax> [tree]: reports the least d <= dmax such that SAC_d refutes (SAC_0 = propagation, SAC_1 = classical SAC,
// SAC_d: a literal is removed if SAC_{d-1} refutes it; iterated to fixpoint). With "tree": also prints depth of a tree file.
type T = [usize; 3];
fn prop(h: &[T], v: &mut Vec<i8>) -> bool { loop { let mut ch = false;
    for t in h { let ones = t.iter().filter(|&&i| v[i] == 1).count(); let fr: Vec<usize> = t.iter().copied().filter(|&i| v[i] < 0).collect();
        if ones > 1 || (ones == 0 && fr.is_empty()) { return false; }
        if ones == 1 { for &i in &fr { v[i] = 0; ch = true; } } else if fr.len() == 1 { v[fr[0]] = 1; ch = true; } }
    if !ch { return true; } } }
use std::collections::HashMap;
use std::cell::RefCell;
thread_local! { static ST: RefCell<(Vec<u64>, HashMap<(usize, u64), u64>, Vec<usize>)> = RefCell::new((vec![0; 8], HashMap::new(), vec![])); }
fn key(v: &[i8]) -> u64 { use std::hash::{Hash, Hasher}; let mut s = std::collections::hash_map::DefaultHasher::new(); v.hash(&mut s); s.finish() }
// STATS: per level d count calls and DISTINCT post-propagation states (exact contraction potential = calls - distinct).
fn refute(h: &[T], vars: &[usize], v: &mut Vec<i8>, d: usize) -> bool {
    if !prop(h, v) { return true; }
    ST.with(|s| { let mut s = s.borrow_mut(); s.0[d] += 1; *s.1.entry((d, key(v))).or_insert(0) += 1; });
    if d == 0 { return false; }
    loop { let mut changed = false;
        for &x in vars { if v[x] >= 0 { continue; } for b in [1i8, 0] { let mut w = v.clone(); w[x] = b;
            if refute(h, vars, &mut w, d - 1) { v[x] = 1 - b; changed = true; if d == 2 { ST.with(|s| s.borrow_mut().2.push(x)); } if !prop(h, v) { return true; } break; } } }
        if !changed { return false; } } }
fn depth(t: &[String], i: &mut usize) -> usize { let x = &t[*i]; *i += 1; if x == "L" { 0 } else { 1 + depth(t, i).max(depth(t, i)) } }
fn main() { let a: Vec<String> = std::env::args().collect();
    if a.get(1).map(|s| s.as_str()) == Some("tree") { let t: Vec<String> = std::fs::read_to_string(&a[2]).unwrap().lines().filter(|l| !l.is_empty()).map(String::from).collect();
        println!("{} tree depth {}", a[2], depth(&t, &mut 0)); return; }
    let h: Vec<T> = std::fs::read_to_string(&a[1]).unwrap().lines().filter(|l| !l.trim().is_empty())
        .map(|l| { let x: Vec<usize> = l.split_whitespace().map(|s| s.parse().unwrap()).collect(); [x[0], x[1], x[2]] }).collect();
    let n = h.iter().flatten().max().unwrap() + 1; let mut vars: Vec<usize> = h.iter().flatten().copied().collect(); vars.sort(); vars.dedup();
    let dmax: usize = a[2].parse().unwrap();
    for d in 0..=dmax { let t0 = std::time::Instant::now(); let r = refute(&h, &vars, &mut vec![-1; n], d);
        println!("{}: SAC_{d} {} ({:.1} s)", a[1], if r { "REFUTES" } else { "does not refute" }, t0.elapsed().as_secs_f64()); if std::env::var("STATS").is_ok() { ST.with(|s| { let s = s.borrow(); for l in 0..=d { let dist = s.1.keys().filter(|k| k.0 == l).count(); if s.0[l] > 0 { println!("  level {l}: calls {} distinct states {} (repeat {:.1}%)", s.0[l], dist, 100.0 * (1.0 - dist as f64 / s.0[l] as f64)); } } println!("  top-level learned literals (SAC_2 outer): {} {:?}", s.2.len(), &s.2[..s.2.len().min(12)]); }); ST.with(|s| { let mut s = s.borrow_mut(); s.0 = vec![0; 8]; s.1.clear(); s.2.clear(); }); }
        if r { break; } } }
