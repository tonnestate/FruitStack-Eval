use super::{Answer, Error, SAT_PORTS};
use rustedduck::gf2::dynamic::{BitVector, DynamicBasis};
use std::collections::{BTreeMap, BTreeSet, VecDeque};

pub(super) type Block<'a> = [Option<&'a str>; 3];

pub(super) fn absorb<'a>(
    clauses: &[[&'a str; 3]], stats: bool,
) -> Option<(Vec<Block<'a>>, BTreeMap<String, bool>)> {
    let start = std::time::Instant::now();
    let mut keys = BTreeSet::new();
    let mut blocks = Vec::new();
    let mut incidence: BTreeMap<&str, Vec<usize>> = BTreeMap::new();
    for &ports in clauses {
        let mut key = ports;
        key.sort_unstable();
        if keys.insert(key) {
            for name in ports {
                incidence.entry(name).or_default().push(blocks.len());
            }
            blocks.push(ports);
        }
    }

    let mut pins = BTreeMap::new();
    let mut queue: VecDeque<_> = (0..blocks.len()).collect();
    let mut queued = vec![true; blocks.len()];
    let mut live_rows = vec![SAT_PORTS; blocks.len()];
    let mut scans = 0;
    let mut wakeups = 0;
    let mut removed_rows = 0;
    while let Some(i) = queue.pop_front() {
        queued[i] = false;
        scans += 1;
        let ports = blocks[i];
        let known = ports.map(|name| pins.get(name).copied());
        let mut common = 7;
        let mut possible = 0;
        for row in 0..8 {
            let bit = |p| row & (1 << p) != 0;
            if live_rows[i] & (1 << row) == 0 {
                continue;
            }
            if (0..3).any(|p| known[p].is_some_and(|value| value != bit(p))
                    || (0..p).any(|q| ports[p] == ports[q] && bit(p) != bit(q)))
            {
                live_rows[i] &= !(1 << row);
                removed_rows += 1;
                continue;
            }
            common &= row;
            possible |= row;
        }
        if possible == 0 {
            if stats {
                eprintln!("defects conflict=local scans={scans} wakeups={wakeups} removed_rows={removed_rows} forced={} us={}",
                    pins.len(), start.elapsed().as_micros());
            }
            return None;
        }
        for (port, name) in ports.into_iter().enumerate() {
            let mask = 1 << port;
            if (common ^ possible) & mask == 0 && !pins.contains_key(name) {
                pins.insert(name, common & mask != 0);
                for &j in &incidence[name] {
                    if !std::mem::replace(&mut queued[j], true) {
                        queue.push_back(j);
                        wakeups += 1;
                    }
                }
            }
        }
    }

    let mut keys = BTreeSet::new();
    let mut residual = Vec::new();
    let mut settled = 0;
    for ports in &blocks {
        if ports.iter().any(|name| pins.get(name) == Some(&true)) {
            settled += 1;
        } else {
            let block = ports.map(|name| (!pins.contains_key(name)).then_some(name));
            let mut key = block;
            key.sort_unstable();
            if keys.insert(key) {
                residual.push(block);
            }
        }
    }
    if stats {
        eprintln!("defects scans={scans} wakeups={wakeups} removed_rows={removed_rows} forced={} settled={settled} duplicates={} residual={} us={}",
            pins.len(), clauses.len() - settled - residual.len(), residual.len(), start.elapsed().as_micros());
    }
    Some((residual, pins.into_iter().map(|(name, bit)| (name.to_owned(), bit)).collect()))
}

pub(super) fn affine(
    blocks: &[Block<'_>], previous: &BTreeMap<String, bool>, stats: bool,
) -> Result<Option<Answer>, Error> {
    if blocks.is_empty() {
        return Ok(None);
    }
    let start = std::time::Instant::now();
    let names: Vec<_> = blocks.iter().flatten().copied().flatten().collect::<BTreeSet<_>>()
        .into_iter().collect();
    let mut basis = DynamicBasis::new(names.len() + 1);
    let coordinates: Vec<_> = blocks.iter().map(|block| {
        block.map(|name| name.map(|name| names.binary_search(&name).unwrap() + 1))
    }).collect();
    for block in &coordinates {
        let mut row = BitVector::zero(names.len() + 1);
        row.set(0, true)?;
        for &i in block.iter().flatten() {
            row.set(i, !row.get(i).unwrap())?;
        }
        basis.insert(row)?;
    }
    let mut assignment = BitVector::zero(names.len() + 1);
    assignment.set(0, true)?;
    let mut conflict = basis.contains(assignment.clone())?;
    let mut live: Vec<_> = coordinates.iter().filter_map(|block| {
        match *block { [Some(a), Some(b), Some(c)] => Some([a, b, c]), _ => None }
    }).collect();
    let mut resolved = 0;
    let mut restricted = 0;
    let mut scans = 0;
    while !conflict {
        let before = restricted;
        let mut pending = Vec::new();
        for block in live {
            scans += 1;
            let mut forced_one = false;
            let mut free = None;
            let mut empty = false;
            for variable in block {
                let mut row = BitVector::zero(names.len() + 1);
                row.set(variable, true)?;
                if basis.contains(row.clone())? {
                    empty = true;
                    break;
                }
                row.set(0, true)?;
                if basis.contains(row)? {
                    forced_one = true;
                } else {
                    free = Some(variable);
                }
            }
            if empty {
                resolved += 1;
            } else if forced_one {
                let Some(variable) = free else {
                    conflict = true;
                    break;
                };
                let mut row = BitVector::zero(names.len() + 1);
                row.set(variable, true)?;
                let inserted = basis.insert(row)?;
                debug_assert!(inserted);
                restricted += 1;
                resolved += 1;
            } else {
                pending.push(block);
            }
        }
        if restricted == before {
            break;
        }
        live = pending;
    }
    let mut accepted = false;
    let result = if conflict {
        Some(Answer::Unsat)
    } else {
        for (i, &name) in names.iter().enumerate() {
            assignment.set(i + 1, previous.get(name).copied().unwrap_or(false))?;
        }
        // The highest set bit is the pivot. Ascending pivots make other bits final.
        for row in basis.vectors() {
            let pivot = row.highest().unwrap();
            let corrected = assignment.get(pivot).unwrap() ^ row.dot(&assignment)?;
            assignment.set(pivot, corrected)?;
        }
        accepted = blocks.iter().all(|block| block.iter().flatten().filter(|&&name| {
            assignment.get(names.binary_search(&name).unwrap() + 1).unwrap()
        }).count() == 1);
        accepted.then(|| Answer::Sat(names.iter().enumerate().map(|(i, &name)| {
            (name.to_owned(), assignment.get(i + 1).unwrap())
        }).collect()))
    };
    if stats {
        eprintln!("affine rows={} variables={} rank={} defect_scans={scans} resolved={resolved} restricted={restricted} conflict={conflict} accepted={accepted} us={}",
            blocks.len(), names.len(), basis.rank(), start.elapsed().as_micros());
    }
    Ok(result)
}
