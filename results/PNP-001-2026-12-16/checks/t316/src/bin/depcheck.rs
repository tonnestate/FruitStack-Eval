// PNP-001 (Claude, 2026-12-05): independent verifier for the external dependency analysis (ChatGPT, 34 instances).
// Shares no code with the producer. Uses only our own export (clause lists) as ground truth.
//   depcheck <our-export.json> <dependency-analysis.json>
// Per witness (order3_witness_violated_circuit, order5_witness_violated_circuit), checks:
//   (1) instance id + source_sha256_prefix match our export;
//   (2) each selected factor's original_variable lies in its original_clause (a legal "x_v = 0" choice; on the parity
//       space this is equivalent to that clause's exact-one avoidance of 111);
//   (3) XOR of the listed parity rows (x_a+x_b+x_c = 1 per clause) has LHS = exactly the selected variable set and RHS 1
//       => any x with all selected variables 0 violates parity: an exact contradiction certificate for this selection;
//   (4) inclusion-minimality: the unit vectors of the selected variables have rank |C|-1 modulo the parity row space.
use serde_json::Value;
use std::collections::{BTreeSet, HashMap};
fn rank_mod(rows: &[Vec<u64>], extra: &[Vec<u64>]) -> (usize, usize) { // (rank(rows), rank(rows ∪ extra))
    let mut basis: Vec<(usize, Vec<u64>)> = vec![];
    let mut ins = |v: &Vec<u64>, basis: &mut Vec<(usize, Vec<u64>)>| -> bool { let mut w = v.clone();
        for (p, b) in basis.iter() { if w[p / 64] >> (p % 64) & 1 == 1 { for (x, y) in w.iter_mut().zip(b) { *x ^= y; } } }
        match (0..w.len() * 64).find(|&i| w[i / 64] >> (i % 64) & 1 == 1) { Some(p) => { basis.push((p, w)); true } None => false } };
    let r0 = rows.iter().filter(|r| ins(r, &mut basis)).count(); let r1 = extra.iter().filter(|r| ins(r, &mut basis)).count(); (r0, r0 + r1)
}
fn main() {
    let a: Vec<String> = std::env::args().collect();
    let ours: Value = serde_json::from_str(&std::fs::read_to_string(&a[1]).unwrap()).unwrap();
    let dep: Value = serde_json::from_str(&std::fs::read_to_string(&a[2]).unwrap()).unwrap();
    let mut by_id: HashMap<String, &Value> = HashMap::new();
    for i in ours["instances"].as_array().unwrap() { by_id.insert(i["id"].as_str().unwrap().into(), i); }
    let (mut ok, mut total, mut sizes) = (0, 0, vec![]);
    for di in dep["instances"].as_array().unwrap() {
        let id = di["id"].as_str().unwrap(); let oi = by_id.get(id).unwrap_or_else(|| panic!("{id}: not in our export"));
        assert_eq!(di["source_sha256_prefix"], oi["source_sha256_prefix"], "{id}: source hash mismatch");
        let n = oi["n_vars"].as_u64().unwrap() as usize; let w = (n + 63) / 64;
        let cl: Vec<[usize; 3]> = oi["clauses"].as_array().unwrap().iter().map(|c| { let v: Vec<usize> = c.as_array().unwrap().iter().map(|x| x.as_u64().unwrap() as usize).collect(); [v[0], v[1], v[2]] }).collect();
        let rows: Vec<Vec<u64>> = cl.iter().map(|t| { let mut r = vec![0u64; w]; for &i in t { r[i / 64] ^= 1 << (i % 64); } r }).collect();
        for key in ["order3_witness_violated_circuit", "order5_witness_violated_circuit"] {
            let wt = &di[key]; if wt.is_null() { println!("{id} {key}: absent"); continue; } total += 1;
            let sel: Vec<(usize, usize)> = wt["selected_factors"].as_array().unwrap().iter().map(|f| (f["original_clause"].as_u64().unwrap() as usize, f["original_variable"].as_u64().unwrap() as usize)).collect();
            for &(c, v) in &sel { assert!(cl[c].contains(&v), "{id} {key}: variable {v} not in clause {c}"); }
            let vars: BTreeSet<usize> = sel.iter().map(|x| x.1).collect();
            let listed: BTreeSet<usize> = wt["selected_variables"].as_array().unwrap().iter().map(|x| x.as_u64().unwrap() as usize).collect();
            assert_eq!(vars, listed, "{id} {key}: selected_variables inconsistent with selected_factors");
            let src: Vec<usize> = wt["parity_source_rows"].as_array().unwrap().iter().map(|x| x.as_u64().unwrap() as usize).collect();
            let uniq: BTreeSet<usize> = src.iter().copied().collect(); assert_eq!(uniq.len(), src.len(), "{id} {key}: repeated parity row");
            let mut lhs = vec![0u64; w]; for &r in &src { for (x, y) in lhs.iter_mut().zip(&rows[r]) { *x ^= y; } }
            let lhs_set: BTreeSet<usize> = (0..n).filter(|&i| lhs[i / 64] >> (i % 64) & 1 == 1).collect();
            assert_eq!(lhs_set, vars, "{id} {key}: XOR of parity rows != selected variable set");
            assert!(src.len() % 2 == 1, "{id} {key}: RHS is 0 (even number of rows) — no contradiction");
            let units: Vec<Vec<u64>> = vars.iter().map(|&v| { let mut u = vec![0u64; w]; u[v / 64] |= 1 << (v % 64); u }).collect();
            let (r0, r1) = rank_mod(&rows, &units);
            assert_eq!(r1 - r0, vars.len() - 1, "{id} {key}: not inclusion-minimal (rank mod rowspace {} for |C| = {})", r1 - r0, vars.len());
            ok += 1; sizes.push(vars.len()); }
    }
    sizes.sort(); println!("VERIFIED {ok}/{total} contradiction witnesses: parity-row XOR = selected set, RHS 1, inclusion-minimal; circuit sizes min {} median {} max {}",
        sizes[0], sizes[sizes.len() / 2], sizes[sizes.len() - 1]);
}
