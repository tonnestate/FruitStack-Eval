use super::{key, Answer, BlowUp, Dag, Error, Id, Operation, RgbExtension, Work, FALSE, TRUE};
use super::defects::Block;
use super::spectral_reconstruction::{self, local_mask};
use rustedduck::gf2::dynamic::{BitVector, DynamicBasis};
use std::collections::{BTreeMap, BTreeSet};

mod adaptive;
pub(super) use adaptive::AdaptiveFields;

fn elimination_order(
    variables: usize, clauses: &[[Option<usize>; 3]],
) -> (Vec<usize>, Vec<usize>, usize) {
    let mut neighbors = vec![BTreeSet::new(); variables];
    for ports in clauses {
        for v in ports.iter().copied().flatten() {
            neighbors[v].extend(ports.iter().copied().flatten().filter(|&u| u != v));
        }
    }
    let mut queue: BTreeSet<_> = neighbors.iter().enumerate()
        .map(|(v, adjacent)| (adjacent.len(), v)).collect();
    let mut width = Vec::with_capacity(variables);
    let mut order = Vec::with_capacity(variables);
    let mut candidate_pairs = 0;
    while let Some((degree, v)) = queue.pop_first() {
        let boundary = std::mem::take(&mut neighbors[v]);
        debug_assert_eq!(degree, boundary.len());
        candidate_pairs += degree.saturating_mul(degree);
        for &u in &boundary {
            queue.remove(&(neighbors[u].len(), u));
            neighbors[u].remove(&v);
            neighbors[u].extend(boundary.iter().copied().filter(|&q| q != u));
            queue.insert((neighbors[u].len(), u));
        }
        order.push(v);
        width.push(degree);
    }
    (order, width, candidate_pairs)
}

fn affine_conflict(dag: &Dag, sides: &[Id], variables: usize) -> Result<(bool, usize, usize), Error> {
    if sides.contains(&FALSE) {
        return Ok((true, 0, 0));
    }
    let mut basis = DynamicBasis::new(variables + 1);
    let mut rows = 0;
    for &side in sides {
        // shortcut: inspect at most two observed bits, until wider certificates are available.
        let Some((coordinates, mask)) = local_mask(dag, side) else { continue };
        for (index, odd) in [0b1010, 0b1100, 0b0110].into_iter().enumerate() {
            let rhs = mask & odd == mask;
            if !rhs && mask & odd != 0 {
                continue;
            }
            let mut row = BitVector::zero(variables + 1);
            row.set(0, rhs)?;
            for (bit, coordinate) in coordinates.into_iter().enumerate() {
                if (index + 1) & (1 << bit) != 0 {
                    debug_assert_ne!(coordinate, usize::MAX);
                    row.set(coordinate + 1, true)?;
                }
            }
            basis.insert(row)?;
            rows += 1;
        }
    }
    if rows == 0 {
        return Ok((false, 0, 0));
    }
    let mut unit = BitVector::zero(variables + 1);
    unit.set(0, true)?;
    Ok((basis.contains(unit)?, rows, basis.rank()))
}

#[test]
fn parity_guard_annihilates_odd_cycle_before_product() {
    let mut dag = Dag::default();
    let x2 = dag.intern(2, [FALSE, TRUE]);
    let not_x2 = super::complement(x2);
    let x1 = dag.intern(1, [FALSE, TRUE]);
    let not_x1 = super::complement(x1);
    let f01 = dag.intern(0, [x1, not_x1]);
    let f02 = dag.intern(0, [x2, not_x2]);
    let f12 = dag.intern(1, [x2, not_x2]);
    let at_most_one = dag.intern(1, [TRUE, not_x2]);
    assert_eq!(affine_conflict(&dag, &[f01, f02, f12], 3).unwrap(), (true, 3, 3));
    assert_eq!(affine_conflict(&dag, &[f01, f02, at_most_one], 3).unwrap(), (false, 2, 2));
}

pub(super) fn ordered_names<'a>(mut names: Vec<&'a str>, clauses: &[Block<'_>]) -> (Vec<&'a str>, Vec<usize>, usize) {
    names.sort_unstable();
    names.dedup();
    let blocks: Vec<_> = clauses.iter().map(|ports| {
        ports.map(|name| name.map(|name| names.binary_search(&name).unwrap()))
    }).collect();
    let (order, width, candidates) = elimination_order(names.len(), &blocks);
    (order.into_iter().map(|v| names[v]).collect(), width, candidates)
}

fn buckets(
    names: &[&str], clauses: &[Block<'_>], dag: &mut Dag, depth: usize,
) -> Option<Vec<Vec<Id>>> {
    let rank: BTreeMap<_, _> = names.iter().enumerate().map(|(i, &name)| (name, i)).collect();
    let mut buckets = vec![Vec::new(); names.len()];
    let unpinned = vec![None; names.len()];
    for ports in clauses {
        let ports = ports.map(|name| name.map(|name| rank[name]));
        let mut distinct: Vec<_> = ports.iter().copied().flatten().collect();
        distinct.sort_unstable();
        distinct.dedup();
        let graph = BlowUp::new(&distinct, depth);
        let first = (0..3).min_by_key(|&port| ports[port].unwrap_or(usize::MAX)).unwrap();
        let rule = RgbExtension::new(ports.map(|v| v.map_or(distinct.len(), |v| distinct.binary_search(&v).unwrap())), first);
        let root = dag.local(rule, graph.representatives(), &unpinned, 0, 0);
        if root == FALSE {
            return None;
        }
        if root != TRUE {
            buckets[dag.top(root)].push(root);
        }
    }
    Some(buckets)
}

fn contract(
    dag: &mut Dag, v: usize, incoming: &[Id], variables: usize, limit: usize,
    boundary: Option<usize>, stats: bool,
) -> Result<Option<([Id; 2], Id)>, Error> {
    let step = std::time::Instant::now();
    let before = dag.nodes.len();
    let count = incoming.len();
    let mut memo = BTreeMap::new();
    let mut sides = [Vec::with_capacity(count), Vec::with_capacity(count)];
    for &root in incoming {
        let [low, high] = dag.at(root, v);
        sides[0].push(low);
        sides[1].push(high);
    }
    let mut cofactors = [TRUE; 2];
    let mut suppressed = 0;
    let mut phase_rows = [0; 2];
    let mut phase_rank = [0; 2];
    let mut spectral = spectral_reconstruction::Work::default();
    for (branch, mut factors) in sides.into_iter().enumerate() {
        let (conflict, rows, rank) = affine_conflict(dag, &factors, variables)?;
        phase_rows[branch] = rows;
        phase_rank[branch] = rank;
        if conflict || !spectral_reconstruction::fuse(dag, &mut factors, &mut spectral) {
            suppressed += 1;
            cofactors[branch] = FALSE;
            continue;
        }
        for factor in factors {
            if cofactors[branch] == FALSE {
                break;
            }
            if factor != TRUE {
                let Some((product, _)) = dag.eval_bounded(
                    key(Operation::And, cofactors[branch], factor), &mut memo, limit,
                ) else { return Ok(None) };
                cofactors[branch] = product;
            }
        }
    }
    let [lo, hi] = cofactors;
    let Some((message, _)) = dag.eval_bounded(key(Operation::Or, lo, hi), &mut memo, limit)
        else { return Ok(None) };
    if stats {
        eprintln!(
            "field={} incoming={count} boundary={} suppressed={suppressed} phase_rows={phase_rows:?} phase_rank={phase_rank:?} spectral_merges={} spectral_zeros={} spectral_pins={} requests={} reuse={} absorption={} new_nodes={} message_nodes={} arena_nodes={} us={}",
            v + 1, boundary.map_or_else(|| "-".to_owned(), |width| width.to_string()), spectral.merges, spectral.zeros, spectral.pins, dag.work.requests, dag.work.reused,
            dag.work.absorbed, dag.nodes.len() - before, dag.reachable(message), dag.nodes.len(),
            step.elapsed().as_micros(),
        );
    }
    Ok(Some((cofactors, message)))
}

fn forward(dag: &Dag, buckets: &mut [Vec<Id>], v: usize, message: Id) {
    if message > TRUE {
        let send = dag.top(message);
        debug_assert!(send > v);
        buckets[send].push(message);
    }
}

fn section([lo, hi]: [Id; 2], preferred: bool) -> Id {
    if preferred { hi } else { super::complement(lo) }
}

pub(super) fn reconstruct(
    clauses: &[Block<'_>], stats: bool, depth: usize, previous: &BTreeMap<String, bool>,
) -> Result<Answer, Error> {
    let start = std::time::Instant::now();
    let names = clauses.iter().flat_map(|ports| ports.iter().copied().flatten()).collect();
    let (names, width, candidate_pairs) = ordered_names(names, clauses);
    let mut dag = Dag::default();
    let Some(mut pending) = buckets(&names, clauses, &mut dag, depth) else { return Ok(Answer::Unsat) };
    if stats {
        eprintln!(
            "fields prepare bags={} width={} fill_candidates={} virtual_depth={depth} local_nodes={} us={}",
            names.len(), width.iter().copied().max().unwrap_or(0), candidate_pairs,
            dag.nodes.len(), start.elapsed().as_micros(),
        );
    }
    let mut sections = Vec::with_capacity(names.len());
    for (v, name) in names.iter().enumerate() {
        dag.work = Work::default();
        let (cofactors, message) = contract(&mut dag, v, &pending[v], names.len(), usize::MAX, Some(width[v]), stats)?
            .expect("evaluator request counter exhausted");
        if message == FALSE {
            return Ok(Answer::Unsat);
        }
        sections.push((v, section(cofactors, previous.get(*name).copied().unwrap_or(true))));
        forward(&dag, &mut pending, v, message);
    }
    let size = names.len();
    super::finish(names, vec![None; size], &sections, &dag, previous, stats)
}

struct Certificate {
    inputs: Vec<Id>,
    cofactors: [Id; 2],
    message: Id,
}

pub(crate) struct FieldStream {
    names: Vec<String>,
    dag: Dag,
    certificates: Vec<Option<Certificate>>,
    local_limit: usize,
    local_limits: BTreeMap<String, usize>,
    local_spent: BTreeMap<String, usize>,
    global_left: usize,
    previous: BTreeMap<String, bool>,
}

impl FieldStream {
    pub(crate) fn new(local_limit: usize, local_limits: BTreeMap<String, usize>, global_limit: usize) -> Self {
        Self {
            names: Vec::new(), dag: Dag::default(), certificates: Vec::new(),
            local_limit, local_limits, local_spent: BTreeMap::new(),
            global_left: global_limit, previous: BTreeMap::new(),
        }
    }

    fn set_order(&mut self, names: Vec<&str>) {
        if self.names.iter().map(String::as_str).eq(names.iter().copied()) {
            return;
        }
        self.names = names.into_iter().map(str::to_owned).collect();
        self.dag = Dag::default();
        self.certificates = (0..self.names.len()).map(|_| None).collect();
    }

    pub(crate) fn reconstruct(&mut self, clauses: &[[&str; 3]], stats: bool) -> Result<Answer, Error> {
        let start = std::time::Instant::now();
        let clauses_as_blocks: Vec<_> = clauses.iter().map(|ports| ports.map(Some)).collect();
        let scope: BTreeSet<_> = clauses.iter().flatten().copied().collect();
        let reset = scope.len() != self.names.len() ||
            self.names.iter().any(|name| !scope.contains(name.as_str()));
        if reset {
            let (names, _, _) = ordered_names(scope.into_iter().collect(), &clauses_as_blocks);
            self.set_order(names);
        }
        let names: Vec<_> = self.names.iter().map(String::as_str).collect();
        let Some(mut pending) = buckets(&names, &clauses_as_blocks, &mut self.dag, 0)
            else { return Ok(Answer::Unsat) };
        let mut sections = Vec::with_capacity(names.len());
        let mut hits = 0;
        let mut attempts = 0;
        let mut changed = 0;
        let initial_left = self.global_left;
        let mut terminal = None;
        for (v, &name) in names.iter().enumerate() {
            let mut signature = pending[v].clone();
            signature.sort_unstable();
            signature.dedup();
            let slot = &mut self.certificates[v];
            let hit = slot.as_ref().is_some_and(|cert| cert.inputs == signature);
            if hit {
                hits += 1;
            } else {
                attempts += 1;
                let local_limit = self.local_limits.get(name).copied().unwrap_or(self.local_limit);
                let spent = self.local_spent.entry(name.to_owned()).or_default();
                let allowance = (local_limit - *spent).min(self.global_left);
                self.dag.work = Work::default();
                let result = if allowance == 0 { None } else {
                    contract(&mut self.dag, v, &pending[v], names.len(), allowance, None, stats)?
                };
                let used = self.dag.work.requests;
                *spent += used;
                self.global_left -= used;
                if stats {
                    eprintln!("field_clock variable={name} used={used} total={spent} limit={local_limit} certified={}", result.is_some());
                }
                let Some((cofactors, message)) = result else {
                    terminal = Some(Answer::Unknown);
                    break;
                };
                changed += usize::from(slot.as_ref().is_some_and(|cert| cert.message != message));
                *slot = Some(Certificate { inputs: signature, cofactors, message });
            }
            let cert = slot.as_ref().unwrap();
            if cert.message == FALSE {
                terminal = Some(Answer::Unsat);
                break;
            }
            sections.push((v, section(cert.cofactors, self.previous.get(name).copied().unwrap_or(true))));
            forward(&self.dag, &mut pending, v, cert.message);
        }
        if stats {
            eprintln!("shielding reset={reset} shielded={hits} attempts={attempts} changed_outputs={changed} requests={} global_left={} arena_nodes={} us={}",
                initial_left - self.global_left, self.global_left, self.dag.nodes.len(), start.elapsed().as_micros());
        }
        if let Some(answer) = terminal {
            return Ok(answer);
        }
        let size = names.len();
        let answer = super::finish(names, vec![None; size], &sections, &self.dag, &self.previous, stats)?;
        if let Answer::Sat(witness) = &answer {
            if clauses.iter().any(|ports| !super::satisfies(ports, witness)) {
                return Err(Error::InvalidWitness);
            }
            self.previous.clone_from(witness);
        }
        Ok(answer)
    }
}

#[test]
fn shielding_retains_a_bad_order_after_edges_change() {
    fn check_witness(clauses: &[[&str; 3]], answer: Answer) {
        let Answer::Sat(witness) = answer else { panic!("expected SAT") };
        assert!(clauses.iter().all(|row| super::satisfies(row, &witness)));
    }

    println!("pairs stale_message stale_requests fresh_requests replay_requests");
    for pairs in [2, 4, 8, 12] {
        let x = "00x";
        let owned_pairs: Vec<_> = (0..pairs)
            .map(|i| [format!("a{i:02}"), format!("b{i:02}")])
            .collect();
        let helpers: Vec<_> = (0..2 * pairs + 1)
            .map(|i| [format!("s{i:02}a"), format!("s{i:02}b")])
            .collect();
        let mut clauses: Vec<_> = std::iter::once(x)
            .chain(owned_pairs.iter().flatten().map(String::as_str))
            .zip(&helpers)
            .map(|(name, [a, b])| [name, a.as_str(), b.as_str()])
            .collect();

        let mut stale = FieldStream::new(usize::MAX, BTreeMap::new(), usize::MAX);
        check_witness(&clauses, stale.reconstruct(&clauses, false).unwrap());
        assert_eq!(stale.names[0], x);
        clauses.extend(owned_pairs.iter().map(|[a, b]| [x, a.as_str(), b.as_str()]));

        let before = stale.global_left;
        check_witness(&clauses, stale.reconstruct(&clauses, false).unwrap());
        let stale_requests = before - stale.global_left;
        assert_eq!(stale.names[0], x);
        let message = stale.certificates[0].as_ref().unwrap().message;
        let message_nodes = stale.dag.reachable(message);
        assert!(message_nodes >= 1 << pairs);

        let mut fresh = FieldStream::new(usize::MAX, BTreeMap::new(), usize::MAX);
        check_witness(&clauses, fresh.reconstruct(&clauses, false).unwrap());
        let fresh_requests = usize::MAX - fresh.global_left;
        assert_ne!(fresh.names[0], x);
        let blocks: Vec<_> = clauses.iter().map(|row| row.map(Some)).collect();
        let (_, widths, _) = ordered_names(clauses.iter().flatten().copied().collect(), &blocks);
        assert_eq!(widths.into_iter().max(), Some(2));

        let before = stale.global_left;
        check_witness(&clauses, stale.reconstruct(&clauses, false).unwrap());
        let replay_requests = before - stale.global_left;
        assert_eq!(replay_requests, 0);
        println!("{pairs} {message_nodes} {stale_requests} {fresh_requests} {replay_requests}");

        if pairs == 12 {
            let budget = 1_024;
            let mut stale_limited = FieldStream::new(budget, BTreeMap::new(), budget);
            let initial = &clauses[..2 * pairs + 1];
            check_witness(initial, stale_limited.reconstruct(initial, false).unwrap());
            assert!(matches!(stale_limited.reconstruct(&clauses, false).unwrap(), Answer::Unknown));

            let mut fresh_limited = FieldStream::new(budget, BTreeMap::new(), budget);
            check_witness(&clauses, fresh_limited.reconstruct(&clauses, false).unwrap());
        }
    }
}
