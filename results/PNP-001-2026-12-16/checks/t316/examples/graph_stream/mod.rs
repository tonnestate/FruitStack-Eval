use super::{Answer, Error};
use std::collections::{BTreeMap, BTreeSet};
use std::time::Instant;

mod blowup;
mod boundary_audit;
mod defects;
mod fields;
mod interpolation;
mod spectral_reconstruction;

pub(super) use blowup::valid_address;
pub(super) use fields::FieldStream;
pub(super) use boundary_audit::run as audit_boundaries;
use blowup::BlowUp;
use interpolation::RgbExtension;

type Id = usize;
const FALSE: Id = 0;
const TRUE: Id = 1;
const SAT_PORTS: u8 = 0x16;
const UNSAT_PORTS: u8 = !SAT_PORTS;

fn complement(id: Id) -> Id {
    id ^ 1
}

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
struct Node {
    variable: usize,
    children: [Id; 2],
}

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
enum Operation {
    And,
    Or,
    Project(usize, bool),
}

// For Project(x, preferred), return (existential projection, selected bit).
type ResultPair = (Id, Id);
type Key = (Operation, Id, Id);

fn key(op: Operation, left: Id, right: Id) -> Key {
    (op, left.min(right), left.max(right))
}

#[derive(Default)]
struct Work {
    requests: usize,
    expanded: usize,
    reused: usize,
    absorbed: usize,
    equal_children: usize,
    intern_hits: usize,
}

#[derive(Default)]
struct Dag {
    nodes: Vec<Node>,
    unique: BTreeMap<Node, Id>,
    work: Work,
}

enum Frame {
    Visit(Key),
    Finish(Key, usize, [Key; 2]),
}

impl Dag {
    fn node(&self, id: Id) -> Option<Node> {
        (id > TRUE).then(|| {
            let mut node = self.nodes[(id >> 1) - 1];
            if id & 1 != 0 {
                node.children = node.children.map(complement);
            }
            node
        })
    }

    fn intern(&mut self, variable: usize, children: [Id; 2]) -> Id {
        if children[0] == children[1] {
            self.work.equal_children += 1;
            return children[0];
        }
        // A root polarity carries the SAT/UNSAT dual without storing a second graph.
        let polarity = children[0] & 1;
        let node = Node { variable, children: children.map(|id| id ^ polarity) };
        let next = (self.nodes.len() + 1) << 1;
        let id = self.unique.entry(node).or_insert(next);
        if *id == next {
            self.nodes.push(node);
        } else {
            self.work.intern_hits += 1;
        }
        *id ^ polarity
    }

    fn top(&self, id: Id) -> usize {
        self.node(id).map_or(usize::MAX, |node| node.variable)
    }

    fn at(&self, id: Id, variable: usize) -> [Id; 2] {
        self.node(id).filter(|node| node.variable == variable)
            .map_or([id; 2], |node| node.children)
    }

    fn eval(&mut self, root: Key, cache: &mut BTreeMap<Key, ResultPair>) -> ResultPair {
        self.eval_bounded(root, cache, usize::MAX).expect("evaluator request counter exhausted")
    }

    fn eval_bounded(&mut self, root: Key, cache: &mut BTreeMap<Key, ResultPair>, limit: usize) -> Option<ResultPair> {
        let mut pending = vec![Frame::Visit(root)];
        while let Some(frame) = pending.pop() {
            match frame {
                Frame::Visit(task @ (op, left, right)) => {
                    if self.work.requests == limit {
                        return None;
                    }
                    self.work.requests += 1;
                    if cache.contains_key(&task) {
                        self.work.reused += 1;
                        continue;
                    }
                    let simple = match op {
                        Operation::And if left == FALSE || left == right => Some(left),
                        Operation::And | Operation::Project(..) if complement(left) == right => Some(FALSE),
                        Operation::And if left == TRUE => Some(right),
                        Operation::Or if left == FALSE || left == right => Some(right),
                        Operation::Or if left == TRUE || complement(left) == right => Some(TRUE),
                        Operation::Project(..) if left == FALSE => Some(FALSE),
                        _ => None,
                    };
                    if let Some(value) = simple {
                        self.work.absorbed += 1;
                        cache.insert(task, (value, FALSE));
                        continue;
                    }
                    let variable = self.top(left).min(self.top(right));
                    self.work.expanded += 1;
                    if let Operation::Project(retire, _) = op {
                        if variable > retire {
                            let apply = key(Operation::And, left, right);
                            // No dependency on retire here. Either bit works.
                            pending.push(Frame::Finish(task, usize::MAX, [apply; 2]));
                            pending.push(Frame::Visit(apply));
                            continue;
                        }
                    }
                    let a = self.at(left, variable);
                    let b = self.at(right, variable);
                    let child_op = if matches!(op, Operation::Project(retire, _) if retire == variable) {
                        Operation::And
                    } else {
                        op
                    };
                    let children = [key(child_op, a[0], b[0]), key(child_op, a[1], b[1])];
                    pending.push(Frame::Finish(task, variable, children));
                    pending.push(Frame::Visit(children[1]));
                    pending.push(Frame::Visit(children[0]));
                }
                Frame::Finish(task @ (op, _, _), variable, [low, high]) => {
                    let (lo, choose_lo) = cache[&low];
                    let (hi, choose_hi) = cache[&high];
                    let answer = match op {
                        Operation::Project(_, preferred) if variable == usize::MAX => (lo, Id::from(preferred)),
                        Operation::Project(retire, preferred) if retire == variable => {
                            // Resolve the OR using the same evaluator and memo, without cloning
                            // either branch or constructing the pre-projection conjunction.
                            let union = key(Operation::Or, lo, hi);
                            if let Some(&(exists, _)) = cache.get(&union) {
                                self.work.reused += 1;
                                let selector = if preferred { hi } else { complement(lo) };
                                (exists, selector)
                            } else {
                                pending.push(Frame::Finish(task, variable, [low, high]));
                                pending.push(Frame::Visit(union));
                                continue;
                            }
                        }
                        Operation::Project(..) => (
                            self.intern(variable, [lo, hi]),
                            self.intern(variable, [choose_lo, choose_hi]),
                        ),
                        _ => (self.intern(variable, [lo, hi]), FALSE),
                    };
                    cache.insert(task, answer);
                }
            }
        }
        Some(cache[&root])
    }

    fn local(&mut self, rule: RgbExtension, variables: &[usize], pins: &[Option<bool>], position: usize, bits: usize) -> Id {
        let Some((&variable, rest)) = variables.split_first() else {
            return Id::from(rule.allows(bits));
        };
        if let Some(bit) = pins[variable] {
            let bits = bits | (usize::from(bit) << position);
            return self.local(rule, rest, pins, position + 1, bits);
        }
        let children = [
            self.local(rule, rest, pins, position + 1, bits),
            self.local(rule, rest, pins, position + 1, bits | (1 << position)),
        ];
        self.intern(variable, children)
    }

    fn extract_pins(&self, mut root: Id, pins: &mut [Option<bool>]) -> (Id, usize) {
        let mut count = 0;
        while let Some(node) = self.node(root) {
            let bit = match node.children {
                [FALSE, _] => true,
                [_, FALSE] => false,
                _ => break,
            };
            debug_assert!(pins[node.variable].is_none());
            pins[node.variable] = Some(bit);
            root = node.children[usize::from(bit)];
            count += 1;
        }
        (root, count)
    }

    fn select(
        &self, mut root: Id, values: &[Option<bool>], memo: &mut BTreeMap<Id, bool>,
        visited: &mut usize, reused: &mut usize,
    ) -> Result<bool, Error> {
        let mut path = Vec::new();
        let value = loop {
            if let Some(&value) = memo.get(&(root >> 1)) {
                *reused += 1;
                break value ^ (root & 1 != 0);
            }
            let Some(node) = self.node(root) else { break root == TRUE };
            path.push(root);
            *visited += 1;
            let bit = values[node.variable].ok_or(Error::InvalidWitness)?;
            root = node.children[usize::from(bit)];
        };
        for id in path {
            memo.insert(id >> 1, value ^ (id & 1 != 0));
        }
        Ok(value)
    }

    fn reachable(&self, root: Id) -> usize {
        let mut seen = BTreeSet::new();
        let mut pending = vec![root];
        while let Some(id) = pending.pop() {
            if let Some(node) = self.node(id) {
                if seen.insert(id >> 1) {
                    pending.extend(node.children);
                }
            }
        }
        seen.len()
    }

    fn collect(&mut self, roots: &mut [Id]) {
        let mut live = vec![false; self.nodes.len() + 1];
        let mut pending = roots.to_vec();
        while let Some(id) = pending.pop() {
            if id > TRUE && !live[id >> 1] {
                live[id >> 1] = true;
                pending.extend(self.nodes[(id >> 1) - 1].children);
            }
        }
        let mut moved = vec![FALSE; live.len()];
        let remap = |id: Id, moved: &[Id]| moved[id >> 1] | (id & 1);
        self.unique.clear();
        let mut write = 0;
        // A node's children were interned before their parent.
        for read in 0..self.nodes.len() {
            if live[read + 1] {
                let mut node = self.nodes[read];
                node.children = node.children.map(|id| remap(id, &moved));
                self.nodes[write] = node;
                write += 1;
                moved[read + 1] = write << 1;
                self.unique.insert(node, write << 1);
            }
        }
        self.nodes.truncate(write);
        self.nodes.shrink_to_fit();
        for root in roots {
            *root = remap(*root, &moved);
        }
    }
}

struct Factor {
    root: Id,
    scope: Vec<usize>,
    reachable: usize,
}

#[derive(Clone, Copy, Debug, Default)]
pub(super) enum Order {
    #[default]
    Name,
    Arrival,
    Fields,
}

pub(super) fn repair(
    clauses: &[[&str; 3]], order: Order, stats: bool, depth: usize,
    previous: &BTreeMap<String, bool>,
) -> Result<Answer, Error> {
    if previous.is_empty() {
        return reconstruct(clauses, order, stats, depth, previous);
    }
    let start = Instant::now();
    let mut incidence: BTreeMap<&str, Vec<usize>> = BTreeMap::new();
    let mut pending = Vec::new();
    for (i, ports) in clauses.iter().enumerate() {
        for &name in ports {
            incidence.entry(name).or_default().push(i);
        }
        if !satisfies(ports, previous) {
            pending.push(i);
        }
    }
    let seeds = pending.len();
    let mut active = vec![false; clauses.len()];
    let mut active_variables = BTreeSet::new();
    while let Some(i) = pending.pop() {
        if std::mem::replace(&mut active[i], true) {
            continue;
        }
        for &name in &clauses[i] {
            if active_variables.insert(name) {
                pending.extend(&incidence[name]);
            }
        }
    }
    let affected: Vec<_> = clauses.iter().zip(active).filter_map(|(&clause, active)| active.then_some(clause)).collect();
    if stats {
        eprintln!("repair seeds={seeds} affected_clauses={} reused_clauses={} us={}",
            affected.len(), clauses.len() - affected.len(), start.elapsed().as_micros());
    }
    let mut witness = match reconstruct(&affected, order, stats, depth, previous)? {
        Answer::Sat(witness) => witness,
        other => return Ok(other),
    };
    let stitch = Instant::now();
    for name in incidence.into_keys().filter(|name| !active_variables.contains(name)) {
        witness.insert(name.to_owned(), previous[name]);
    }
    if clauses.iter().any(|ports| !satisfies(ports, &witness)) {
        return Err(Error::InvalidWitness);
    }
    if stats {
        eprintln!("repair_verify ports={} us={}", clauses.len() * 3, stitch.elapsed().as_micros());
    }
    Ok(Answer::Sat(witness))
}

fn satisfies(ports: &[&str; 3], witness: &BTreeMap<String, bool>) -> bool {
    let mut ones = 0;
    for &name in ports {
        let Some(&value) = witness.get(name) else { return false };
        ones += usize::from(value);
    }
    ones == 1
}

pub(super) fn reconstruct(
    clauses: &[[&str; 3]], order: Order, stats: bool, depth: usize,
    previous: &BTreeMap<String, bool>,
) -> Result<Answer, Error> {
    let Some((blocks, mut fixed)) = defects::absorb(clauses, stats) else {
        return Ok(Answer::Unsat);
    };
    let answer = if let Some(answer) = defects::affine(&blocks, previous, stats)? {
        answer
    } else {
        match order {
            Order::Fields => fields::reconstruct(&blocks, stats, depth, previous),
            _ => stream(&blocks, order, stats, depth, previous, |_, _, _| {}),
        }?
    };
    let Answer::Sat(witness) = answer else { return Ok(answer) };
    fixed.extend(witness);
    let verify_start = Instant::now();
    if clauses.iter().any(|ports| !satisfies(ports, &fixed)) {
        return Err(Error::InvalidWitness);
    }
    if stats {
        eprintln!("verify ports={} us={}", clauses.len() * 3, verify_start.elapsed().as_micros());
    }
    Ok(Answer::Sat(fixed))
}

fn stream(
    clauses: &[defects::Block<'_>], order: Order, stats: bool, depth: usize,
    previous: &BTreeMap<String, bool>,
    mut observe: impl FnMut(usize, &Dag, Id),
) -> Result<Answer, Error> {
    let start = Instant::now();
    let mut occurrences = BTreeMap::new();
    for (i, clause) in clauses.iter().enumerate() {
        for (port, &name) in clause.iter().enumerate() {
            if let Some(name) = name {
                occurrences.entry(name).or_insert(((i, port), i)).1 = i;
            }
        }
    }
    let mut variables: Vec<_> = occurrences.into_iter().collect();
    if matches!(order, Order::Arrival) {
        variables.sort_unstable_by_key(|(_, (first, _))| *first);
    }
    let names: Vec<_> = variables.iter().map(|&(name, _)| name).collect();
    let starts: Vec<_> = variables.iter().map(|&(_, ((start, _), _))| start).collect();
    let ends: Vec<_> = variables.iter().map(|&(_, (_, end))| end).collect();
    let index: BTreeMap<_, _> = names.iter().enumerate().map(|(i, &name)| (name, i)).collect();
    let blocks: Vec<_> = clauses.iter().map(|clause| {
        clause.map(|name| name.map(|name| index[name]))
    }).collect();
    if stats {
        eprintln!("prepare blocks={} variables={} sat_mask={SAT_PORTS:#04x} unsat_mask={UNSAT_PORTS:#04x} us={}",
            blocks.len(), names.len(), start.elapsed().as_micros());
    }
    let mut dag = Dag::default();
    let mut owner = vec![None; names.len()];
    let mut pins = vec![None; names.len()];
    let mut factors: BTreeMap<usize, Factor> = BTreeMap::new();
    let mut sections = Vec::new();
    let mut frontier = 0;
    let mut frontier_nodes = 0;
    let mut next_collection = 1 << 18;
    for (i, ports) in blocks.iter().copied().enumerate() {
        let step = Instant::now();
        dag.work = Work::default();
        let before = dag.nodes.len();
        let mut distinct: Vec<_> = ports.into_iter().flatten().collect();
        distinct.sort_unstable();
        distinct.dedup();
        let ends_here: Vec<_> = distinct.iter().copied().filter(|&v| ends[v] == i).collect();
        let pieces: BTreeSet<_> = distinct.iter().filter_map(|&v| owner[v]).collect();
        let mut scope: Vec<_> = distinct.iter().copied()
            .filter(|&v| owner[v].is_none() && pins[v].is_none()).collect();
        let new_variables = distinct.iter().filter(|&&v| starts[v] == i).count();
        let known_ports = ports.iter().filter(|&&v| v.is_none_or(|v| pins[v].is_some())).count();
        let mut roots = BTreeMap::new();
        for &piece in &pieces {
            let factor = factors.remove(&piece).expect("live factor");
            frontier_nodes -= factor.reachable;
            scope.extend(factor.scope);
            roots.insert(piece, factor.root);
        }
        let local_start = Instant::now();
        let graph = BlowUp::new(&distinct, depth);
        let output_port = (0..3).min_by_key(|&port| ports[port].map(|v| ends[v]).unwrap_or(usize::MAX)).unwrap();
        let rule = RgbExtension::new(ports.map(|v| v.map_or(distinct.len(), |v| distinct.binary_search(&v).unwrap())), output_port);
        let root = dag.local(rule, graph.representatives(), &pins, 0, 0);
        let local_us = local_start.elapsed().as_micros();
        let join_start = Instant::now();
        let mut cache = BTreeMap::new();
        let mut state = root;
        for &variable in &ends_here {
            if pins[variable].is_some() {
                continue;
            }
            // Only the local state and this old factor can depend on variable.
            let other = owner[variable].and_then(|piece| roots.remove(&piece)).unwrap_or(TRUE);
            let preferred = previous.get(names[variable]).copied().unwrap_or(true);
            let (exists, selector) = dag.eval(key(Operation::Project(variable, preferred), state, other), &mut cache);
            sections.push((variable, selector));
            state = exists;
        }
        for other in roots.into_values() {
            state = dag.eval(key(Operation::And, state, other), &mut cache).0;
        }
        drop(cache);
        let (state, forward_pins) = dag.extract_pins(state, &mut pins);
        observe(i + 1, &dag, state);
        let join_us = join_start.elapsed().as_micros();
        let incoming = frontier;
        frontier += new_variables;
        frontier -= ends_here.len();
        let changed_scope = scope.len();
        scope.retain(|&v| {
            owner[v] = (ends[v] > i && pins[v].is_none()).then_some(i);
            owner[v].is_some()
        });
        let graph_nodes = if stats { dag.reachable(root) } else { 0 };
        let reachable = if stats { dag.reachable(state) } else { 0 };
        frontier_nodes += reachable;
        if !scope.is_empty() {
            factors.insert(i, Factor { root: state, scope, reachable });
        }
        let allocated = dag.nodes.len();
        let mut scanned = 0;
        let mut collection_us = 0;
        if allocated >= next_collection && state != FALSE {
            let collection_start = Instant::now();
            scanned = allocated + factors.len() + sections.len();
            let mut retained = factors.values().map(|factor| factor.root)
                .chain(sections.iter().map(|(_, root)| *root)).collect::<Vec<_>>();
            dag.collect(&mut retained);
            for (root, new) in factors.values_mut().map(|factor| &mut factor.root)
                .chain(sections.iter_mut().map(|(_, root)| root)).zip(retained)
            {
                *root = new;
            }
            next_collection = dag.nodes.len().saturating_mul(2).max(1 << 18);
            collection_us = collection_start.elapsed().as_micros();
        }
        if stats {
            let work = &dag.work;
            eprintln!(
                "block={} ports={} virtual_depth={} known_ports={} forward_pins={} graph_nodes={} factors_in={} scope_updates={} boundary_in={} boundary_out={} retired={} affected_nodes={} frontier_nodes={} new_nodes={} arena_nodes={} collection_scan={} reclaimed={} requests={} expanded={} reuse={} absorption={} equal_children={} intern_hits={} graph_us={} compose_morph_us={} collection_us={} step_us={}",
                i + 1, distinct.len(), graph.depth(), known_ports, forward_pins, graph_nodes, pieces.len(), changed_scope,
                incoming, frontier, ends_here.len(), reachable, frontier_nodes, allocated - before,
                dag.nodes.len(), scanned, allocated - dag.nodes.len(), work.requests, work.expanded,
                work.reused, work.absorbed, work.equal_children, work.intern_hits, local_us, join_us,
                collection_us, step.elapsed().as_micros(),
            );
        }
        if state == FALSE {
            return Ok(Answer::Unsat);
        }
    }

    finish(names, pins, &sections, &dag, previous, stats)
}

fn finish(
    names: Vec<&str>, mut values: Vec<Option<bool>>,
    sections: &[(usize, Id)], dag: &Dag, previous: &BTreeMap<String, bool>, stats: bool,
) -> Result<Answer, Error> {
    let lift_start = Instant::now();
    let pin_count = values.iter().flatten().count();
    debug_assert_eq!(pin_count + sections.len(), names.len());
    let mut lift_nodes = 0;
    let mut lift_reuse = 0;
    let mut lift_cache = BTreeMap::new();
    for &(variable, selector) in sections.iter().rev() {
        values[variable] = Some(dag.select(selector, &values, &mut lift_cache, &mut lift_nodes, &mut lift_reuse)?);
    }
    let witness = names.into_iter().zip(values).map(|(name, bit)| {
        Ok((name.to_owned(), bit.ok_or(Error::InvalidWitness)?))
    }).collect::<Result<BTreeMap<_, _>, Error>>()?;
    let lift_us = lift_start.elapsed().as_micros();
    if stats {
        let compared = previous.keys().filter(|name| witness.contains_key(*name)).count();
        let changed = previous.iter().filter(|(name, bit)| witness.get(*name).is_some_and(|new| new != *bit)).count();
        eprintln!("lift sections={} pins={} nodes={} reuse={} compared={} changed={} us={}",
            sections.len(), pin_count, lift_nodes, lift_reuse, compared, changed, lift_us);
    }
    Ok(Answer::Sat(witness))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn complementary_graphs_share_nodes_and_projection_dualises() {
        let mut dag = Dag::default();
        let v = dag.intern(0, [FALSE, TRUE]);
        assert_eq!(dag.intern(0, [TRUE, FALSE]), complement(v));
        assert_eq!(dag.nodes.len(), 1);
        assert_eq!(UNSAT_PORTS, 0xe9);
        let mut cache = BTreeMap::new();
        assert_eq!(dag.eval(key(Operation::And, v, complement(v)), &mut cache).0, FALSE);
        assert_eq!(dag.eval(key(Operation::Or, v, complement(v)), &mut cache).0, TRUE);
        let (sat, selector) = dag.eval(key(Operation::Project(0, true), v, TRUE), &mut cache);
        assert_eq!(sat, TRUE);
        assert_eq!(selector, TRUE);
        let [lo, hi] = dag.at(complement(v), 0);
        assert_eq!(dag.eval(key(Operation::And, lo, hi), &mut cache).0, complement(sat));
    }

    #[test]
    fn collection_preserves_complemented_sections() {
        let mut dag = Dag::default();
        dag.intern(3, [FALSE, TRUE]);
        let v = dag.intern(1, [FALSE, TRUE]);
        let both = dag.intern(0, [FALSE, v]);
        let mut roots = [TRUE, complement(both), v];
        dag.collect(&mut roots);
        assert_eq!(dag.nodes.len(), 2);
        assert_eq!(dag.at(roots[1], 0), [TRUE, complement(roots[2])]);
        assert_eq!(dag.at(roots[2], 1), [FALSE, TRUE]);
    }

    #[test]
    fn ordered_graph_stream_agrees_with_exhaustive_truth() {
        let names = ["a", "b", "c", "d"];
        let clauses: Vec<_> = (0..4).flat_map(|i| (i..4).flat_map(move |j| {
            (j..4).map(move |k| [names[i], names[j], names[k]])
        })).collect();
        let expected = |input: &[[&str; 3]]| (0..16).any(|bits| input.iter().all(|ports| {
            ports.iter().filter(|name| (bits >> names.binary_search(name).unwrap()) & 1 == 1).count() == 1
        }));
        let previous = BTreeMap::from([("a".to_owned(), false), ("d".to_owned(), true)]);
        assert!(matches!(reconstruct(&[], Order::Name, false, 0, &previous).unwrap(), Answer::Sat(witness) if witness.is_empty()));
        for i in 0..clauses.len() {
            for j in 0..clauses.len() {
                for k in 0..clauses.len() {
                    let input = [clauses[i], clauses[j], clauses[k]];
                    for order in [Order::Name, Order::Arrival, Order::Fields] {
                        assert_eq!(matches!(reconstruct(&input, order, false, 0, &previous).unwrap(), Answer::Sat(_)), expected(&input), "{input:?}");
                    }
                }
            }
        }
    }

    #[test]
    fn multiple_incident_factors_and_selectors_survive_early_projection() {
        let input = [
            ["a", "b", "c"], ["d", "e", "f"], ["a", "d", "g"],
            ["b", "b", "h"], ["e", "e", "i"],
        ];
        let Answer::Sat(witness) = reconstruct(&input, Order::Name, false, 0, &BTreeMap::new()).unwrap() else { panic!("expected SAT") };
        assert_eq!(witness.len(), 9);
        assert!(!witness["b"] && !witness["e"] && witness["h"] && witness["i"]);
    }

    #[test]
    fn interpolation_matches_both_masks_in_every_orientation() {
        for output in 0..3 {
            let extension = RgbExtension::new([2, 1, 0], output);
            for pattern in 0..8 {
                assert_eq!(extension.allows(pattern), SAT_PORTS & (1 << pattern) != 0);
                assert_eq!(!extension.allows(pattern), UNSAT_PORTS & (1 << pattern) != 0);
            }
        }
    }

    #[test]
    fn forced_values_feed_later_blocks_at_virtual_depth() {
        let input = [["a", "b", "b"], ["a", "c", "d"], ["c", "c", "z"]];
        let Answer::Sat(witness) = reconstruct(&input, Order::Name, false, 1000, &BTreeMap::new()).unwrap() else { panic!("expected SAT") };
        assert!(witness["a"] && witness["z"] && !witness["b"] && !witness["c"] && !witness["d"]);
        assert!(valid_address(1000, &"1".repeat(1000)));
        assert!(!valid_address(1000, "0"));
    }

    #[test]
    fn defect_queue_and_affine_operator_have_exact_fallback() {
        let triangle = [["z", "z", "w"], ["a", "b", "z"], ["b", "c", "z"], ["a", "c", "z"]];
        let (blocks, pins) = defects::absorb(&triangle, false).unwrap();
        assert_eq!(pins.len(), 2);
        assert!(matches!(defects::affine(&blocks, &BTreeMap::new(), false).unwrap(), Some(Answer::Unsat)));
        let mixed = [["z", "z", "w"], ["a", "b", "z"], ["c", "d", "e"], ["e", "c", "d"]];
        let old = BTreeMap::from([("c".to_owned(), true), ("d".to_owned(), true)]);
        let (blocks, _) = defects::absorb(&mixed, false).unwrap();
        assert_eq!(blocks.len(), 2);
        assert!(defects::affine(&blocks, &old, false).unwrap().is_none());
        assert!(matches!(reconstruct(&mixed, Order::Fields, false, 0, &old).unwrap(), Answer::Sat(_)));
    }

    #[test]
    fn affine_defect_circulation_recovers_clique_without_field_products() {
        let clauses = [["c", "a", "b"], ["c", "a", "d"], ["c", "b", "d"]];
        let (blocks, pins) = defects::absorb(&clauses, false).unwrap();
        assert!(pins.is_empty());
        let previous = ["a", "b", "d"].map(|name| (name.to_owned(), true)).into();
        let Some(Answer::Sat(witness)) = defects::affine(&blocks, &previous, false).unwrap()
        else { panic!("expected a closed affine support") };
        assert!(witness["c"] && !witness["a"] && !witness["b"] && !witness["d"]);
    }

    #[test]
    fn backward_repair_keeps_feasible_bits_of_an_earlier_witness() {
        let prefix = [["a", "b", "c"], ["x", "y", "z"]];
        let old = BTreeMap::from([
            ("a".into(), false), ("b".into(), true), ("c".into(), false),
            ("x".into(), false), ("y".into(), true), ("z".into(), false),
        ]);
        let Answer::Sat(same) = reconstruct(&prefix, Order::Name, false, 0, &old).unwrap() else { panic!("expected SAT") };
        assert_eq!(same, old);
        let input = [prefix[0], prefix[1], ["b", "b", "q"]];
        let Answer::Sat(repaired) = repair(&input, Order::Fields, false, 0, &old).unwrap() else { panic!("expected SAT") };
        assert!(!repaired["b"] && repaired["q"]);
        for name in ["x", "y", "z"] {
            assert_eq!(repaired[name], old[name]);
        }
    }
}
