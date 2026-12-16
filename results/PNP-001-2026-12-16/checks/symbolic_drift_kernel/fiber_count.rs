use rustedduck::gf2::dynamic::{contract_blockwise, BitVector, DynamicBasis, DynamicWeight};
use super::Clause;

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct LocalFact { pub fiber: usize, pub clause: usize, pub variable: usize, pub value: u8 }

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum ConflictCertificate { Empty { fiber: usize, clause: usize }, Opposite(LocalFact, LocalFact) }

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct PropagationCertificate { pub steps: Vec<LocalFact>, pub fiber: usize, pub clause: usize }

// Recompute a single clause after b = a + value; at most three output bits are enumerated.
fn local_support(cs: &[Clause], n: usize, inputs: &[usize], anchor: &[i8],
    dirs: &[Vec<u8>], selected: &[Vec<usize>], pair: [usize; 2], value: u8,
    fiber: usize, clause: usize) -> Option<(Vec<usize>, Vec<usize>)> {
    if anchor.len()!=n || inputs.iter().any(|&i| i>=n || !matches!(anchor[i],0|1))
        || dirs.iter().any(|d| d.len()!=n || inputs.iter().any(|&i| d[i]>1))
        || selected.iter().flatten().any(|&i| i>=dirs.len()) || value>1
        || pair[0]>=n || pair[1]>=n || pair[0]==pair[1]
        || pair.iter().any(|i| inputs.contains(i)) { return None; }
    let c = cs.get(clause)?;
    if c.iter().any(|&i| i>=n) { return None; }
    let selection = selected.get(fiber)?;
    let mut x = anchor.to_vec();
    for &d in selection { for &i in inputs { x[i] ^= dirs[d][i] as i8; } }
    let mut vars=Vec::new();
    for &i in c { if !inputs.contains(&i) { let j=if i==pair[1] { pair[0] } else { i }; if !vars.contains(&j) { vars.push(j); } } }
    let mut support=Vec::new();
    for bits in 0..(1usize<<vars.len()) {
        let sum: usize=c.iter().map(|&i| {
            if inputs.contains(&i) { x[i] as usize } else {
                let j=if i==pair[1] { pair[0] } else { i };
                ((bits >> vars.iter().position(|&v| v==j).unwrap()) & 1) ^ usize::from(i==pair[1] && value==1)
            }
        }).sum();
        if sum==1 { support.push(bits); }
    }
    Some((vars,support))
}

pub fn verify_conflict(cs: &[Clause], n: usize, inputs: &[usize], anchor: &[i8],
    dirs: &[Vec<u8>], selected: &[Vec<usize>], pair: [usize;2], value: u8,
    cert: &ConflictCertificate) -> bool {
    let rows = |fiber: usize, clause: usize| -> Option<Vec<Vec<(usize,u8)>>> {
        if anchor.len()!=n || value>1 || pair[0]>=n || pair[1]>=n || pair[0]==pair[1]
            || pair.iter().any(|i| inputs.contains(i)) || inputs.iter().any(|&i| i>=n || !matches!(anchor[i],0|1))
            || dirs.iter().any(|d| d.len()!=n || inputs.iter().any(|&i| d[i]>1)) { return None; }
        let c=cs.get(clause)?; let selection=selected.get(fiber)?;
        if c.iter().any(|&i| i>=n) || selection.iter().any(|&i| i>=dirs.len()) { return None; }
        let mut vars=Vec::new();
        for &v in c { if !inputs.contains(&v) { let v=if v==pair[1] {pair[0]} else {v}; if !vars.contains(&v) { vars.push(v); } } }
        let mut accepted=Vec::new();
        for mask in 0..(1usize<<vars.len()) {
            let assignment: Vec<_>=vars.iter().enumerate().map(|(i,&v)| (v,((mask>>i)&1) as u8)).collect();
            let mut sum=0u8;
            for &v in c {
                if inputs.contains(&v) { let mut bit=anchor[v] as u8; for &d in selection { bit ^= dirs[d][v]; } sum+=bit; }
                else { let root=if v==pair[1] {pair[0]} else {v}; let bit=assignment.iter().find(|&&(k,_)| k==root)?.1; sum+=bit ^ if v==pair[1] {value} else {0}; }
            }
            if sum==1 { accepted.push(assignment); }
        }
        Some(accepted)
    };
    let check = |f: &LocalFact| -> bool {
        if f.value>1 { return false; }
        let Some(support)=rows(f.fiber,f.clause) else { return false; };
        !support.is_empty() && support.iter().all(|a| a.iter().any(|&(v,b)| v==f.variable && b==f.value))
    };
    match cert {
        ConflictCertificate::Empty { fiber, clause } => rows(*fiber,*clause).map_or(false, |s| s.is_empty()),
        ConflictCertificate::Opposite(a,b) => a.variable==b.variable && a.value!=b.value && check(a) && check(b),
    }
}

pub fn discover_conflict(cs: &[Clause], n: usize, inputs: &[usize], anchor: &[i8],
    dirs: &[Vec<u8>], selected: &[Vec<usize>], pair: [usize;2], value: u8) -> Option<ConflictCertificate> {
    let mut facts=std::collections::BTreeMap::<usize,LocalFact>::new();
    for fiber in 0..selected.len() { for clause in 0..cs.len() {
        let (vars,support)=local_support(cs,n,inputs,anchor,dirs,selected,pair,value,fiber,clause)?;
        if support.is_empty() { return Some(ConflictCertificate::Empty { fiber,clause }); }
        for (i,&variable) in vars.iter().enumerate() {
            let bit=((support[0]>>i)&1) as u8;
            if support.iter().all(|v| ((v>>i)&1)==bit as usize) {
                let fact=LocalFact { fiber,clause,variable,value:bit };
                if let Some(old)=facts.get(&variable) { if old.value!=bit { return Some(ConflictCertificate::Opposite(old.clone(),fact)); } }
                else { facts.insert(variable,fact); }
            }
        }
    }}
    None
}

// Every inferred bit is justified by one local factor under earlier certified bits.
pub fn discover_propagation(cs: &[Clause], n: usize, inputs: &[usize], anchor: &[i8],
    dirs: &[Vec<u8>], selected: &[Vec<usize>], pair: [usize;2], value: u8) -> Option<PropagationCertificate> {
    let mut known = std::collections::BTreeMap::new();
    let mut steps = Vec::new();
    loop {
        let before = steps.len();
        for fiber in 0..selected.len() { for clause in 0..cs.len() {
            let (vars, mut support) = local_support(cs,n,inputs,anchor,dirs,selected,pair,value,fiber,clause)?;
            support.retain(|row| vars.iter().enumerate().all(|(i,v)| known.get(v).map_or(true, |&b| (row >> i) & 1 == b as usize)));
            if support.is_empty() { return Some(PropagationCertificate { steps, fiber, clause }); }
            for (i,&variable) in vars.iter().enumerate() {
                let bit = ((support[0] >> i) & 1) as u8;
                if !known.contains_key(&variable) && support.iter().all(|row| ((row >> i) & 1) == bit as usize) {
                    known.insert(variable,bit);
                    steps.push(LocalFact { fiber,clause,variable,value:bit });
                }
            }
        }}
        if steps.len() == before { return None; }
    }
}

pub fn verify_propagation(cs: &[Clause], n: usize, inputs: &[usize], anchor: &[i8],
    dirs: &[Vec<u8>], selected: &[Vec<usize>], pair: [usize;2], value: u8,
    cert: &PropagationCertificate) -> bool {
    if cert.steps.len() > n { return false; }
    let mut known = std::collections::BTreeMap::<usize,u8>::new();
    // Re-evaluate the clause from scratch; a claimed fact must follow from prior facts.
    let rows = |fiber: usize, clause: usize, facts: &std::collections::BTreeMap<usize,u8>| -> Option<Vec<Vec<(usize,u8)>>> {
        if anchor.len()!=n || value>1 || pair[0]>=n || pair[1]>=n || pair[0]==pair[1]
            || pair.iter().any(|i| inputs.contains(i)) || inputs.iter().any(|&i| i>=n || !matches!(anchor[i],0|1))
            || dirs.iter().any(|d| d.len()!=n || inputs.iter().any(|&i| d[i]>1)) { return None; }
        let c=cs.get(clause)?; let selection=selected.get(fiber)?;
        if c.iter().any(|&i| i>=n) || selection.iter().any(|&i| i>=dirs.len()) { return None; }
        let mut vars=Vec::new();
        for &v in c { if !inputs.contains(&v) { let root=if v==pair[1] {pair[0]} else {v}; if !vars.contains(&root) { vars.push(root); } } }
        let mut accepted=Vec::new();
        for mask in 0..(1usize<<vars.len()) {
            let assignment: Vec<_>=vars.iter().enumerate().map(|(i,&v)| (v,((mask>>i)&1) as u8)).collect();
            if assignment.iter().any(|(v,b)| facts.get(v).map_or(false, |known| known!=b)) { continue; }
            let mut sum=0u8;
            for &v in c {
                if inputs.contains(&v) { let mut bit=anchor[v] as u8; for &d in selection { bit ^= dirs[d][v]; } sum+=bit; }
                else { let root=if v==pair[1] {pair[0]} else {v}; let bit=assignment.iter().find(|&&(k,_)| k==root)?.1; sum+=bit ^ if v==pair[1] {value} else {0}; }
            }
            if sum==1 { accepted.push(assignment); }
        }
        Some(accepted)
    };
    for step in &cert.steps {
        if step.value>1 || known.contains_key(&step.variable) { return false; }
        let Some(support)=rows(step.fiber,step.clause,&known) else { return false; };
        if support.is_empty() || !support.iter().all(|row| row.iter().any(|&(v,b)| v==step.variable && b==step.value)) { return false; }
        known.insert(step.variable,step.value);
    }
    rows(cert.fiber,cert.clause,&known).map_or(false, |support| support.is_empty())
}

// Rank candidate pairs by shared constraint incidence; this is a heuristic, not a proof of speedup.
pub fn filter_candidates(cs: &[Clause], inputs: &[usize]) -> Vec<([usize; 2], usize)> {
    let mut scores = std::collections::BTreeMap::new();
    for clause in cs {
        for i in 0..3 { for j in i + 1..3 {
            let (a, b) = (clause[i].min(clause[j]), clause[i].max(clause[j]));
            if a != b && !inputs.contains(&a) && !inputs.contains(&b) {
                *scores.entry([a,b]).or_insert(0usize) += 1;
            }
        }}
    }
    let mut candidates: Vec<_> = scores.into_iter().collect();
    candidates.sort_by(|a,b| b.1.cmp(&a.1).then_with(|| a.0.cmp(&b.0)));
    candidates
}

// Count the common fiber over a certified selection, preserving multiplicity.
pub fn count(cs: &[Clause], n: usize, inputs: &[usize], anchor: &[i8],
             dirs: &[Vec<u8>], selected: &[Vec<usize>], budget: usize)
    -> Result<(u128, usize, usize), String> {
    count_filtered(cs,n,inputs,anchor,dirs,selected,budget,None)
}

#[derive(Debug)]
pub struct AdaptiveCount {
    pub value: u128,
    pub filter: Option<[usize; 2]>,
    pub attempted_filters: usize,
    pub successful_states: usize,
}

// The budget applies separately to each contraction, including unsuccessful ones.
pub fn count_adaptive(cs: &[Clause], n: usize, inputs: &[usize], anchor: &[i8],
             dirs: &[Vec<u8>], selected: &[Vec<usize>], budget: usize, max_filters: usize)
    -> Result<AdaptiveCount, String> {
    match count(cs,n,inputs,anchor,dirs,selected,budget) {
        Ok((value,_,states)) => return Ok(AdaptiveCount { value, filter: None, attempted_filters: 0, successful_states: states }),
        Err(e) if e == "StateBudget" => {},
        Err(e) => return Err(e),
    }
    for (attempt, (pair, _)) in filter_candidates(cs,inputs).into_iter().take(max_filters).enumerate() {
        let left = count_filtered(cs,n,inputs,anchor,dirs,selected,budget,Some((&pair,0)));
        let right = count_filtered(cs,n,inputs,anchor,dirs,selected,budget,Some((&pair,1)));
        for error in [left.as_ref().err(), right.as_ref().err()].into_iter().flatten() {
            if error != "StateBudget" { return Err(error.clone()); }
        }
        match (left,right) {
            (Ok((a,_,sa)),Ok((b,_,sb))) => return Ok(AdaptiveCount {
                value: a.checked_add(b).ok_or("Overflow")?, filter: Some(pair),
                attempted_filters: attempt+1, successful_states: sa.checked_add(sb).ok_or("Overflow")?,
            }),
            _ => {},
        }
    }
    Err(format!("StateBudget: baseline and up to {max_filters} filters exhausted"))
}

// A parity mask is evaluated on output variables and is shared by every fiber.
pub fn count_filtered(cs: &[Clause], n: usize, inputs: &[usize], anchor: &[i8],
             dirs: &[Vec<u8>], selected: &[Vec<usize>], budget: usize,
             filter: Option<(&[usize], u8)>) -> Result<(u128, usize, usize), String> {
    if selected.is_empty() || anchor.len() != n || inputs.iter().any(|&i| i >= n || !matches!(anchor[i],0|1))
        || inputs.iter().enumerate().any(|(i,v)| inputs[..i].contains(v))
        || cs.iter().flatten().any(|&i| i>=n)
        || dirs.iter().any(|d| d.len() != n || inputs.iter().any(|&i| d[i]>1))
        || selected.iter().flatten().any(|&i| i >= dirs.len()) {
        return Err("invalid fiber selection".into());
    }
    if let Some((indices, value)) = filter {
        let mut seen = std::collections::HashSet::new();
        if value > 1 || indices.iter().any(|&i| i >= n || inputs.contains(&i) || !seen.insert(i)) {
            return Err("invalid parity filter".into());
        }
    }
    // A two-variable parity condition allows a bijective substitution, eliminating one bit.
    let substitute = filter.and_then(|(indices, value)|
        (indices.len() == 2).then(|| (indices[0], indices[1], value)));
    if let Some((a,b,value)) = substitute {
        if let Some(cert) = discover_conflict(cs,n,inputs,anchor,dirs,selected,[a,b],value) {
            if !verify_conflict(cs,n,inputs,anchor,dirs,selected,[a,b],value,&cert) {
                return Err("invalid conflict certificate".into());
            }
            return Ok((0,0,0));
        }
        if let Some(cert) = discover_propagation(cs,n,inputs,anchor,dirs,selected,[a,b],value) {
            if !verify_propagation(cs,n,inputs,anchor,dirs,selected,[a,b],value,&cert) {
                return Err("invalid propagation certificate".into());
            }
            return Ok((0,0,0));
        }
    }
    let ys: Vec<_> = (0..n).filter(|i| !inputs.contains(i) && substitute.map_or(true, |(_, b, _)| *i != b)).collect();
    let mut positions = vec![None; n];
    for (i, &v) in ys.iter().enumerate() { positions[v] = Some(i); }
    let mut forms = Vec::new();
    let mut weights = Vec::new();
    for selection in selected {
        let mut x = anchor.to_vec();
        for &d in selection { for &i in inputs { x[i] ^= dirs[d][i] as i8; } }
        for clause in cs {
            let mut fixed = 0usize;
            let mut local = Vec::new();
            let mut flips = 0usize;
            for &i in clause {
                if i >= n { return Err("invalid clause".into()); }
                if let Some((a, b, value)) = substitute {
                    if i == b {
                        if value == 1 { flips |= 1 << local.len(); }
                        local.push(BitVector::from_indices(ys.len(), &[positions[a].unwrap()]).map_err(|e| format!("{e:?}"))?);
                        continue;
                    }
                }
                match positions[i] {
                    Some(j) => local.push(BitVector::from_indices(ys.len(), &[j]).map_err(|e| format!("{e:?}"))?),
                    None if x[i] == 0 || x[i] == 1 => fixed += x[i] as usize,
                    None => return Err("invalid input value".into()),
                }
            }
            if local.is_empty() {
                if fixed != 1 { return Ok((0, 0, 0)); }
            } else {
                // Substitution may identify forms; project the truth table before contraction.
                let mut unique = Vec::new();
                let mut map = Vec::new();
                for form in local {
                    let pos = unique.iter().position(|f| f == &form).unwrap_or_else(|| {
                        unique.push(form);
                        unique.len() - 1
                    });
                    map.push(pos);
                }
                weights.push((0..1usize << unique.len()).map(|v| {
                    let expanded = map.iter().enumerate().fold(0usize, |bits, (i, &j)| bits | (((v >> j) & 1) << i));
                    u128::from(fixed + (expanded ^ flips).count_ones() as usize == 1)
                }).collect::<Vec<_>>());
                forms.push(unique);
            }
        }
    }
    if let Some((indices, value)) = filter.filter(|_| substitute.is_none()) {
        let parity = BitVector::from_indices(ys.len(), &indices.iter().map(|&i| positions[i].unwrap()).collect::<Vec<_>>()).map_err(|e| format!("{e:?}"))?;
        forms.push(vec![parity]);
        weights.push(if value == 0 { vec![1,0] } else { vec![0,1] });
    }
    // Each supported local truth-table row must satisfy its forced affine bits.
    // An inconsistent collection certifies the branch empty before contraction.
    if filter.is_some() {
        let mut consequences = DynamicBasis::new(ys.len()+1);
        let contradiction = BitVector::from_indices(ys.len()+1, &[ys.len()]).map_err(|e| format!("{e:?}"))?;
        for (local, table) in forms.iter().zip(&weights) {
            let support: Vec<_> = table.iter().enumerate().filter_map(|(i,&w)| (w != 0).then_some(i)).collect();
            if support.is_empty() { return Ok((0,0,0)); }
            for (i, form) in local.iter().enumerate() {
                let bit = support[0] >> i & 1;
                if support.iter().all(|v| v >> i & 1 == bit) {
                    let mut row = BitVector::zero(ys.len()+1);
                    for j in 0..ys.len() { if form.get(j) == Some(true) { row.set(j,true).map_err(|e| format!("{e:?}"))?; } }
                    row.set(ys.len(), bit == 1).map_err(|e| format!("{e:?}"))?;
                    consequences.insert(row).map_err(|e| format!("{e:?}"))?;
                    if consequences.contains(contradiction.clone()).map_err(|e| format!("{e:?}"))? { return Ok((0,0,0)); }
                }
            }
        }
    }
    let factors: Vec<_> = forms.iter().zip(&weights).map(|(f,w)| DynamicWeight { forms:f, weights:w }).collect();
    let result = contract_blockwise(ys.len(), &factors, budget).map_err(|e| format!("{e:?}"))?;
    Ok((result.value, result.rank, result.states))
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn certified_propagation_finds_multiclause_conflict() {
        let clauses = [[0,1,2], [2,3,4], [3,5,6], [4,7,8]];
        let inputs = [5,6,7,8];
        let anchor = [0;9];
        let selected = vec![vec![]];
        let pair = [0,1];
        assert!(discover_conflict(&clauses,9,&inputs,&anchor,&[],&selected,pair,1).is_none());
        let cert = discover_propagation(&clauses,9,&inputs,&anchor,&[],&selected,pair,1).unwrap();
        assert!(verify_propagation(&clauses,9,&inputs,&anchor,&[],&selected,pair,1,&cert));
        assert_eq!(count_filtered(&clauses,9,&inputs,&anchor,&[],&selected,0,Some((&pair,1))).unwrap().0,0);
        let mut forged = cert.clone();
        forged.steps[0].value ^= 1;
        assert!(!verify_propagation(&clauses,9,&inputs,&anchor,&[],&selected,pair,1,&forged));
        let mut invalid = clauses.to_vec();
        invalid.push([9,0,1]);
        assert!(count_filtered(&invalid,9,&inputs,&anchor,&[],&selected,0,Some((&pair,1))).is_err());
    }
    #[test]
    fn complementary_branch_conflict_is_detected_before_contraction() {
        let clauses = [[0,1,2], [2,3,4]];
        let anchor = [0;5];
        let selected = vec![vec![]];
        let pair = [0,1];
        let cert=discover_conflict(&clauses,5,&[3,4],&anchor,&[],&selected,pair,1).unwrap();
        assert!(verify_conflict(&clauses,5,&[3,4],&anchor,&[],&selected,pair,1,&cert));
        assert!(!verify_conflict(&clauses,5,&[3,4],&anchor,&[],&selected,pair,0,&cert));
        let forged=ConflictCertificate::Empty { fiber: 999, clause: 0 };
        assert!(!verify_conflict(&clauses,5,&[3,4],&anchor,&[],&selected,pair,1,&forged));
        assert_eq!(count_filtered(&clauses,5,&[3,4],&anchor,&[],&selected,0,Some((&pair,1))).unwrap().0,0);
        assert_eq!(count_filtered(&clauses,5,&[3,4],&anchor,&[],&selected,100,Some((&pair,0))).unwrap().0,1);
        assert_eq!(count(&clauses,5,&[3,4],&anchor,&[],&selected,100).unwrap().0,1);
    }
    #[test]
    fn common_fiber_count_agrees_with_exhaustive_reference() {
        let cs = [[0, 2, 3], [1, 3, 4]];
        let anchor = [0; 5];
        let dirs = vec![vec![1,0,0,0,0], vec![0,1,0,0,0]];
        let selected = vec![vec![], vec![0], vec![1]];
        let exact = count(&cs, 5, &[0,1], &anchor, &dirs, &selected, 1000).unwrap().0;
        let reference = (0..8).filter(|&y| selected.iter().all(|s| {
            let mut x = [0i8; 5];
            for &d in s { for i in 0..2 { x[i] ^= dirs[d][i] as i8; } }
            for i in 0..3 { x[i+2] = ((y >> i) & 1) as i8; }
            super::super::test_witness(&cs, &x)
        })).count() as u128;
        assert_eq!(exact, reference);
    }
    #[test]
    fn free_variables_retain_multiplicity() {
        assert_eq!(count(&[[0,1,2]], 73, &[], &[0;73], &[], &[vec![]], 100).unwrap().0, 3u128 << 70);
    }
    #[test]
    fn complementary_noncoordinate_masks_recombine_exactly() {
        let cs = [[0, 1, 2], [2, 3, 4]];
        let args = (&cs[..], 5, &[][..], &[0;5][..], &[][..], &[vec![]][..], 1000);
        let total = count(args.0,args.1,args.2,args.3,args.4,args.5,args.6).unwrap().0;
        let left = count_filtered(args.0,args.1,args.2,args.3,args.4,args.5,args.6,Some((&[0,3],0))).unwrap().0;
        let right = count_filtered(args.0,args.1,args.2,args.3,args.4,args.5,args.6,Some((&[0,3],1))).unwrap().0;
        assert_eq!(left + right, total);
        let mut reference = [0u128; 2];
        for bits in 0..32 { let v: Vec<i8> = (0..5).map(|i| ((bits >> i) & 1) as i8).collect();
            if super::super::test_witness(&cs, &v) { reference[(v[0] ^ v[3]) as usize] += 1; }
        }
        assert_eq!([left,right], reference);
        assert!(count_filtered(args.0,args.1,args.2,args.3,args.4,args.5,args.6,Some((&[0,0],1))).is_err());
    }
    #[test]
    fn substitution_handles_both_variables_in_the_same_clause() {
        let cs = [[0, 2, 3], [1, 3, 4], [2, 3, 4]];
        let anchor = [0; 5];
        let dirs = vec![vec![1,0,0,0,0]];
        let selected = vec![vec![]];
        assert!(count(&cs,5,&[0,1],&anchor,&dirs,&selected,1000).unwrap().0 > 0);
        for pair in [[2,3], [2,4], [3,4]] {
            for value in 0..=1 {
                let got = count_filtered(&cs,5,&[0,1],&anchor,&dirs,&selected,1000,Some((&pair,value))).unwrap().0;
                let reference = (0..8).filter(|&bits| selected.iter().all(|selection| {
                    let mut x = [0i8;5];
                    for &d in selection { x[0] ^= dirs[d][0] as i8; }
                    for i in 0..3 { x[i+2] = ((bits >> i) & 1) as i8; }
                    (x[pair[0]] ^ x[pair[1]]) == value as i8 && super::super::test_witness(&cs, &x)
                })).count() as u128;
                assert_eq!(got, reference, "pair {pair:?} value {value}");
            }
        }
    }
    #[test]
    fn identified_forms_match_exhaustive_branch_counts() {
        let clauses = [[0,1,2], [0,2,3], [1,3,4], [0,4,5], [2,3,5], [1,4,5]];
        for mask in 1..64 {
            let cs: Vec<_> = clauses.iter().enumerate().filter_map(|(i,c)|
                ((mask >> i) & 1 == 1).then_some(*c)).collect();
            for a in 0..6 { for b in a+1..6 { for value in 0..=1 {
                let expected = (0..64).filter(|bits| {
                    let x: Vec<i8> = (0..6).map(|i| ((bits >> i) & 1) as i8).collect();
                    (x[a] ^ x[b]) == value as i8 && super::super::test_witness(&cs, &x)
                }).count() as u128;
                let got = count_filtered(&cs,6,&[],&[0;6],&[],&[vec![]],1024,Some((&[a,b],value))).unwrap().0;
                assert_eq!(got, expected, "mask {mask} pair {a},{b} value {value}");
            }}}
        }
    }
    #[test]
    fn identified_forms_reduce_the_dual_state_budget() {
        let x = BitVector::from_indices(2, &[0]).unwrap();
        let z = BitVector::from_indices(2, &[1]).unwrap();
        let repeated = vec![x.clone(), x.clone(), z.clone()];
        let unique = vec![x, z];
        for flip in 0..=1 {
            let original: Vec<u128> = (0usize..8).map(|v|
                u128::from((v ^ (flip << 1)).count_ones() == 1)).collect();
            let projected: Vec<u128> = (0usize..4).map(|v| {
                let expanded = (v & 1) | ((v & 1) << 1) | ((v & 2) << 1);
                original[expanded]
            }).collect();
            let old = [DynamicWeight { forms: &repeated, weights: &original }];
            let new = [DynamicWeight { forms: &unique, weights: &projected }];
            assert!(contract_blockwise(2, &old, 1).is_err());
            let compact = contract_blockwise(2, &new, 1).unwrap();
            assert_eq!(compact.value, contract_blockwise(2, &old, 2).unwrap().value);
            assert_eq!(compact.value, [1, 2][flip]);
            assert_eq!(compact.states, 1);
            assert_eq!(count_filtered(&[[0,1,2]],3,&[],&[0;3],&[],&[vec![]],1,
                Some((&[0,1],flip as u8))).unwrap().0, compact.value);
        }
    }
    #[test]
    fn incidence_candidates_are_deterministic_and_exclude_inputs() {
        let c = filter_candidates(&[[0,1,2], [0,1,3]], &[3]);
        assert_eq!(c[0], ([0,1], 2));
        assert!(c.iter().all(|(pair, _)| !pair.contains(&3)));
    }
    #[test]
    fn adaptive_count_preserves_errors_and_exact_counts() {
        let cs = [[0,1,2], [1,2,3], [2,3,4]];
        let anchor = [0;5];
        let selected = vec![vec![]];
        let expected = count(&cs,5,&[],&anchor,&[],&selected,1000).unwrap().0;
        let direct = count_adaptive(&cs,5,&[],&anchor,&[],&selected,1000,3).unwrap();
        assert_eq!(direct.value, expected);
        assert_eq!(direct.filter, None);
        assert!(count_adaptive(&cs,5,&[],&anchor,&[],&[],1000,3).is_err());
        for budget in 1..64 {
            if let Ok(result) = count_adaptive(&cs,5,&[],&anchor,&[],&selected,budget,3) {
                assert_eq!(result.value, expected);
                if result.filter.is_some() { assert!(result.attempted_filters > 0); }
            }
        }
    }
    #[test]
    fn adaptive_fallback_solves_both_branches() {
        let cs = [[4,3,2],[4,2,5],[3,2,5],[3,2,4],[2,4,6],[4,0,2],[3,0,2],[4,2,5]];
        assert_eq!(count(&cs,8,&[],&[0;8],&[],&[vec![]],32).unwrap_err(), "StateBudget");
        let result = count_adaptive(&cs,8,&[],&[0;8],&[],&[vec![]],32,4).unwrap();
        let exact = (0..256).filter(|bits| {
            let x: Vec<i8> = (0..8).map(|i| ((bits >> i) & 1) as i8).collect();
            super::super::test_witness(&cs,&x)
        }).count() as u128;
        assert_eq!(result.value, exact);
        assert_eq!(result.value, 4);
        assert_eq!(result.filter, Some([2,4]));
        assert_eq!(result.successful_states, 32);
    }
    #[test]
    #[ignore = "manual end-to-end comparison including selection and failed attempts"]
    fn benchmark_adaptive_against_complete_baseline() {
        use std::{hint::black_box, time::Instant};
        let cs = [[4,3,2],[4,2,5],[3,2,5],[3,2,4],[2,4,1],[4,0,2],[3,0,2],[4,2,5]];
        let selected = vec![vec![]];
        let reference = (0..64).filter(|bits| {
            let x: Vec<i8> = (0..6).map(|i| ((bits >> i) & 1) as i8).collect();
            super::super::test_witness(&cs, &x)
        }).count() as u128;
        assert_eq!(reference, 1);
        let iterations = 2000;
        let start = Instant::now();
        let mut baseline_states = 0;
        for _ in 0..iterations {
            let (value,_,states) = count(black_box(&cs),6,&[],&[0;6],&[],&selected,1024).unwrap();
            assert_eq!(value, 1);
            baseline_states = states;
        }
        let baseline = start.elapsed();
        let start = Instant::now();
        let mut branch_states = 0;
        for _ in 0..iterations {
            let result = count_adaptive(black_box(&cs),6,&[],&[0;6],&[],&selected,32,4).unwrap();
            assert_eq!(result.value, 1);
            assert!(result.filter.is_some());
            branch_states = result.successful_states;
        }
        let adaptive = start.elapsed();
        let start = Instant::now();
        for _ in 0..iterations {
            let pair = filter_candidates(black_box(&cs), &[])[0].0;
            let a = count_filtered(&cs,6,&[],&[0;6],&[],&selected,1024,Some((&pair,0))).unwrap().0;
            let b = count_filtered(&cs,6,&[],&[0;6],&[],&selected,1024,Some((&pair,1))).unwrap().0;
            assert_eq!(a.checked_add(b), Some(reference));
        }
        println!("iterations={iterations} baseline={baseline:?} adaptive={adaptive:?} proactive={:?} baseline_states={baseline_states} successful_branch_states={branch_states}; adaptive also includes failed baseline", start.elapsed());
    }
    #[test]
    #[ignore = "bounded search for a budget-separated synthetic instance"]
    fn find_filter_fallback_fixture() {
        let mut seed = 0x321f6a31u64;
        for _ in 0..400 {
            let mut cs = Vec::new();
            for _ in 0..8 {
                let mut clause = [0;3];
                for i in 0..3 {
                    loop {
                        seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1);
                        let v = ((seed >> 32) % 8) as usize;
                        if !clause[..i].contains(&v) { clause[i] = v; break; }
                    }
                }
                cs.push(clause);
            }
            for budget in 1..33 {
                if let Ok(result) = count_adaptive(&cs,8,&[],&[0;8],&[],&[vec![]],budget,4) {
                    if result.filter.is_some() && result.value > 0 {
                        println!("cs={cs:?} budget={budget} result={result:?}");
                        return;
                    }
                }
            }
        }
        println!("no budget-separated fixture found in 400 systems");
    }
    #[test]
    #[ignore = "manual bounded benchmark on the existing T316 instance"]
    fn benchmark_t316_filter() {
        use std::{fs, time::Instant};
        let data = fs::read_to_string("z4-k4-sat.cnf").unwrap();
        let cs: Vec<Clause> = data.lines().filter(|l| !l.trim().is_empty() && !l.starts_with('#')).map(|l| {
            let v: Vec<usize> = l.split_whitespace().map(|x| x.parse().unwrap()).collect();
            [v[0],v[1],v[2]]
        }).collect();
        let n = cs.iter().flatten().copied().max().unwrap()+1;
        let inputs = [5,11];
        let start = Instant::now();
        let candidates = filter_candidates(&cs, &inputs);
        let discovery = start.elapsed();
        let pair = candidates[0].0;
        let anchor = vec![0;n];
        let selection = vec![vec![]];
        let start = Instant::now();
        let base = count(&cs,n,&inputs,&anchor,&[],&selection,256);
        let base_time = start.elapsed();
        let start = Instant::now();
        let left = count_filtered(&cs,n,&inputs,&anchor,&[],&selection,256,Some((&pair,0)));
        let right = count_filtered(&cs,n,&inputs,&anchor,&[],&selection,256,Some((&pair,1)));
        let branch_time = start.elapsed();
        println!("candidate={pair:?} discovery={discovery:?} baseline={base:?} baseline_time={base_time:?} branches={left:?},{right:?} branch_time={branch_time:?}");
        if let (Ok((b,_,_)),Ok((l,_,_)),Ok((r,_,_))) = (base,left,right) { assert_eq!(b,l+r); }
    }
    #[test]
    #[ignore = "bounded real-fixture filter portfolio comparison"]
    fn benchmark_t316_filter_portfolio() {
        use std::{fs, time::Instant};
        for file in ["z4-k4-sat.cnf", "z4-random-4-sat.cnf", "z4-random-4-unsat.cnf"] {
            let data = fs::read_to_string(file).unwrap();
            let cs: Vec<Clause> = data.lines().filter(|l| !l.trim().is_empty() && !l.starts_with('#')).map(|l| {
                let v: Vec<usize> = l.split_whitespace().map(|x| x.parse().unwrap()).collect();
                [v[0]-1,v[1]-1,v[2]-1]
            }).collect();
            let n = cs.iter().flatten().copied().max().unwrap()+1;
            let anchor = vec![0;n];
            let selected = vec![vec![]];
            let start = Instant::now();
            let base = count(&cs,n,&[],&anchor,&[],&selected,1024);
            let base_time = start.elapsed();
            let start = Instant::now();
            let candidates = filter_candidates(&cs,&[]);
            let discovery = start.elapsed();
            for (pair, score) in candidates.into_iter().take(6) {
                let start = Instant::now();
                let left = count_filtered(&cs,n,&[],&anchor,&[],&selected,1024,Some((&pair,0)));
                let right = count_filtered(&cs,n,&[],&anchor,&[],&selected,1024,Some((&pair,1)));
                let elapsed = start.elapsed();
                if let (Ok((b,_,_)), Ok((l,_,_)), Ok((r,_,_))) = (&base,&left,&right) {
                    assert_eq!(*b,l.checked_add(*r).unwrap());
                }
                println!("{file} filter={pair:?} score={score} discovery={discovery:?} baseline={base:?} baseline_time={base_time:?} branches={left:?},{right:?} branch_time={elapsed:?}");
            }
        }
    }
}
