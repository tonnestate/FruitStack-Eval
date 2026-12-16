#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn propagation_and_covering() {
        let f = Formula::new(vec![[0,1,2], [2,3,4]], 5);
        assert_eq!(f.propagate(&[(0,1)]).unwrap()[1], 0);
        assert_eq!(f.propagate(&[(0,0),(1,0)]).unwrap()[2], 1);
        assert!(f.propagate(&[(0,0),(1,0),(2,0)]).is_none());
    }
    #[test]
    fn maximal_cliques_include_auxiliary_one_hot_clauses() {
        let f = Formula::new(vec![[0,1,2], [3,4,5]], 6);
        let mut g = vec![vec![false; 6]; 6];
        for i in 0..6 {
            let a = f.propagate(&[(i, 1)]).unwrap();
            for j in 0..6 { if i != j && a[j] == 0 { g[i][j] = true; } }
        }
        let mut out = vec![];
        let mut budget = 1000;
        cliques(&g, &mut vec![], (0..6).collect(), vec![], &mut out, &mut budget);
        assert_eq!(out.len(), 2);
        assert!(out.iter().all(|b| f.propagate(&b.iter().map(|&v| (v, 0)).collect::<Vec<_>>()).is_none()));
    }
}

use std::collections::{BTreeMap, VecDeque};
use std::time::Instant;

struct Formula { clauses: Vec<[usize; 3]>, occ: Vec<Vec<usize>> }
impl Formula {
    fn new(clauses: Vec<[usize; 3]>, n: usize) -> Self {
        let mut occ = vec![vec![]; n];
        for (i,c) in clauses.iter().enumerate() { for &v in c { occ[v].push(i); } }
        Self { clauses, occ }
    }
    fn propagate(&self, assumptions: &[(usize,i8)]) -> Option<Vec<i8>> {
        let mut a = vec![-1; self.occ.len()];
        let mut q: VecDeque<(usize,i8)> = assumptions.iter().copied().collect();
        while let Some((v,x)) = q.pop_front() {
            if a[v] == x { continue; }
            if a[v] != -1 { return None; }
            a[v] = x;
            for &ci in &self.occ[v] {
                let c = self.clauses[ci];
                let mut ones = 0;
                let mut unknown = 0;
                let mut last = 0;
                for &w in &c { if a[w] == 1 { ones += 1; } else if a[w] == -1 { unknown += 1; last = w; } }
                if ones > 1 || (ones == 0 && unknown == 0) { return None; }
                if ones == 1 { for &w in &c { if a[w] == -1 { q.push_back((w,0)); } } }
                else if unknown == 1 { q.push_back((last,1)); }
            }
        }
        Some(a)
    }
}
fn cliques(g: &[Vec<bool>], r: &mut Vec<usize>, mut p: Vec<usize>, mut x: Vec<usize>, out: &mut Vec<Vec<usize>>, budget: &mut usize) {
    if *budget == 0 { return; }
    *budget -= 1;
    if p.is_empty() && x.is_empty() { if r.len() >= 3 { out.push(r.clone()); } return; }
    let pivot = p.iter().chain(x.iter()).copied().max_by_key(|&u| p.iter().filter(|&&v| g[u][v]).count());
    let candidates: Vec<_> = p.iter().copied().filter(|&v| pivot.map_or(true, |u| !g[u][v])).collect();
    for v in candidates {
        if *budget == 0 { break; }
        r.push(v);
        cliques(g, r, p.iter().copied().filter(|&u| g[v][u]).collect(), x.iter().copied().filter(|&u| g[v][u]).collect(), out, budget);
        r.pop();
        p.retain(|&u| u != v);
        x.push(v);
    }
}
fn run() -> Result<(), String> {
    let path = std::env::args().nth(1).ok_or("usage: recover FILE")?;
    let data = std::fs::read_to_string(path).map_err(|e| e.to_string())?;
    let mut ids = BTreeMap::new();
    let mut raw = Vec::new();
    for (ln,line) in data.lines().enumerate() {
        if line.trim().is_empty() { continue; }
        let values = line.split_whitespace().map(|s| s.parse::<u64>()).collect::<Result<Vec<_>,_>>().map_err(|_| format!("invalid integer on line {}", ln+1))?;
        if values.len()!=3 || values.contains(&0) || values[0]==values[1] || values[0]==values[2] || values[1]==values[2] { return Err(format!("expected three distinct positive variables on line {}", ln+1)); }
        for &v in &values { let next = ids.len(); ids.entry(v).or_insert(next); }
        raw.push([values[0],values[1],values[2]]);
    }
    if raw.is_empty() { return Err("empty formula".into()); }
    let names: Vec<_> = { let mut v=vec![0;ids.len()]; for (&k,&i) in &ids { v[i]=k; } v };
    let f = Formula::new(raw.into_iter().map(|c| [ids[&c[0]],ids[&c[1]],ids[&c[2]]]).collect(), ids.len());
    let start = Instant::now();
    let n=ids.len();
    let mut g=vec![vec![false;n];n];
    let mut refuted=0;
    for i in 0..n { if let Some(a)=f.propagate(&[(i,1)]) { for j in 0..n { if i!=j && a[j]==0 { g[i][j]=true; g[j][i]=true; } } } else { refuted+=1; } }
    let edges: usize = g.iter().map(|row| row.iter().filter(|&&e| e).count()).sum::<usize>() / 2;
    let mut candidates=Vec::new();
    // shortcut: stop after 100000 search nodes; use an output-sensitive search for complete recovery.
    let mut budget = 100_000;
    cliques(&g, &mut Vec::new(), (0..n).collect(), Vec::new(), &mut candidates, &mut budget);
    let complete = budget > 0;
    let mut blocks=Vec::new();
    for b in candidates { if f.propagate(&b.iter().map(|&i|(i,0)).collect::<Vec<_>>()).is_none() { blocks.push(b); } }
    println!("R1 variables={n} clauses={} refuted_singletons={refuted} exclusion_edges={edges} blocks={} complete={complete} elapsed={:.3}s", f.clauses.len(), blocks.len(),start.elapsed().as_secs_f64());
    for (i,b) in blocks.iter().enumerate() { println!("block {i}: {:?}", b.iter().map(|&v| names[v]).collect::<Vec<_>>()); }
    println!("R2 NOT IMPLEMENTED; R3 NOT IMPLEMENTED; R4 UNKNOWN");
    std::process::exit(3)
}
fn main() { if let Err(e)=run() { eprintln!("{e}"); std::process::exit(2); } }
