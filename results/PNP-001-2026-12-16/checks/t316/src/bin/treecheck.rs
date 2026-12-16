// PNP-001 independent checker for core13 refutation trees (Claude, 2026-12-05). Shares no code with core13/lab13.
// treecheck <core cnf> <tree>: replays the pre-order tree; at "L" the current partial assignment must yield a conflict under
// exact-one closure (own implementation: repeat {clause with two 1s or all 0s => conflict; one 1 => others 0; two 0s => third 1}).
use std::collections::HashMap;
fn closure(cl: &[[usize; 3]], mut asg: HashMap<usize, u8>) -> Option<HashMap<usize, u8>> {
    let mut changed = true;
    while changed { changed = false;
        for c in cl { let val: Vec<Option<u8>> = c.iter().map(|x| asg.get(x).copied()).collect();
            let ones = val.iter().filter(|v| **v == Some(1)).count(); let zeros = val.iter().filter(|v| **v == Some(0)).count();
            if ones >= 2 || zeros == 3 { return None; }
            for k in 0..3 { if val[k].is_none() { let set = if ones == 1 { Some(0) } else if zeros == 2 { Some(1) } else { None };
                if let Some(b) = set { asg.insert(c[k], b); changed = true; } } } } }
    Some(asg) }
fn walk(cl: &[[usize; 3]], it: &mut std::slice::Iter<String>, asg: HashMap<usize, u8>) -> bool {
    let line = it.next().expect("tree truncated");
    let Some(a2) = closure(cl, asg) else { return line == "L" };
    if line == "L" { return false; } // claimed leaf but no conflict
    let v: usize = line.strip_prefix("B ").expect("bad node").parse().unwrap();
    assert!(!a2.contains_key(&v), "branch on assigned variable");
    for b in [1u8, 0] { let mut a3 = a2.clone(); a3.insert(v, b); if !walk(cl, it, a3) { return false; } }
    true }
fn main() {
    let a: Vec<String> = std::env::args().collect();
    let cl: Vec<[usize; 3]> = std::fs::read_to_string(&a[1]).unwrap().lines().filter(|l| !l.trim().is_empty())
        .map(|l| { let x: Vec<usize> = l.split_whitespace().map(|s| s.parse().unwrap()).collect(); [x[0], x[1], x[2]] }).collect();
    let tree: Vec<String> = std::fs::read_to_string(&a[2]).unwrap().lines().map(String::from).collect();
    let mut it = tree.iter(); let ok = walk(&cl, &mut it, HashMap::new()) && it.next().is_none();
    println!("treecheck {} ({} clauses, {} nodes): {}", a[1], cl.len(), tree.len(), if ok { "UNSAT CERTIFIED" } else { "REJECTED" });
    std::process::exit(if ok { 0 } else { 1 }); }
