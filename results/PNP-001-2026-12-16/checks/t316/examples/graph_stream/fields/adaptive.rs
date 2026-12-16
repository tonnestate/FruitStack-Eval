use super::{ordered_names, Answer, Error, FieldStream};
use std::collections::{BTreeMap, BTreeSet};

#[derive(Default)]
struct Work {
    planned: usize,
    retained: usize,
    requests: usize,
    width: usize,
}

struct Component {
    clauses: Vec<[String; 3]>,
    edges: Vec<[String; 2]>,
    width: usize,
    field: FieldStream,
    answer: Answer,
}

pub(in crate::graph_stream) struct AdaptiveFields {
    limit: usize,
    components: BTreeMap<String, Component>,
    work: Work,
}

impl AdaptiveFields {
    pub(in crate::graph_stream) fn new(limit: usize) -> Self {
        Self { limit, components: BTreeMap::new(), work: Work::default() }
    }

    pub(in crate::graph_stream) fn reconstruct(&mut self, input: &[[&str; 3]], stats: bool) -> Result<Answer, Error> {
        let mut clauses = input.to_vec();
        for row in &mut clauses {
            row.sort_unstable();
        }
        clauses.sort_unstable();
        clauses.dedup();

        let mut incidence = BTreeMap::<_, Vec<_>>::new();
        for (i, row) in clauses.iter().enumerate() {
            for &v in row {
                incidence.entry(v).or_default().push(i);
            }
        }
        self.work = Work::default();
        let mut old = std::mem::take(&mut self.components);
        let mut visited = vec![false; clauses.len()];
        let mut witness = BTreeMap::new();
        let (mut unsat, mut unknown) = (false, false);

        // shortcut: scan each snapshot for component changes, until the input supplies edge deltas.
        while let Some((key, incident)) = incidence.pop_first() {
            let mut rows = Vec::new();
            let mut names = vec![key];
            let mut pending = incident;
            while let Some(i) = pending.pop() {
                if std::mem::replace(&mut visited[i], true) {
                    continue;
                }
                rows.push(clauses[i]);
                for v in clauses[i] {
                    if let Some(mut links) = incidence.remove(v) {
                        names.push(v);
                        pending.append(&mut links);
                    }
                }
            }
            rows.sort_unstable();
            let mut component = old.remove(key).unwrap_or_else(|| Component {
                clauses: Vec::new(),
                edges: Vec::new(),
                width: 0,
                field: FieldStream::new(usize::MAX, BTreeMap::new(), usize::MAX),
                answer: Answer::Unknown,
            });
            if component.clauses.iter().map(|row| row.each_ref().map(String::as_str)).eq(rows.iter().copied()) {
                self.work.retained += 1;
            } else {
                let edges: BTreeSet<_> = rows.iter().flat_map(|&[a, b, c]| [[a, b], [a, c], [b, c]])
                    .filter(|[a, b]| a != b).collect();
                // A connected component's vertices are determined by its edges and its key.
                let same_graph = names.len() == component.field.names.len()
                    && component.edges.iter().map(|edge| edge.each_ref().map(String::as_str)).eq(edges.iter().copied());
                if !same_graph {
                    let blocks: Vec<_> = rows.iter().map(|row| row.map(Some)).collect();
                    let (order, widths, _) = ordered_names(names, &blocks);
                    component.width = widths.into_iter().max().unwrap_or(0);
                    component.edges = edges.into_iter().map(|edge| edge.map(str::to_owned)).collect();
                    component.field.set_order(order);
                    self.work.planned += 1;
                }
                component.clauses = rows.iter().map(|row| row.map(str::to_owned)).collect();
                component.answer = if component.width > self.limit {
                    Answer::Unknown
                } else {
                    component.field.local_spent.clear();
                    component.field.global_left = usize::MAX;
                    let answer = component.field.reconstruct(&rows, stats)?;
                    self.work.requests += usize::MAX - component.field.global_left;
                    answer
                };
            }
            self.work.width = self.work.width.max(component.width);
            match &component.answer {
                Answer::Sat(local) => witness.extend(local.iter().map(|(name, &value)| (name.clone(), value))),
                Answer::Unsat => unsat = true,
                Answer::Unknown => unknown = true,
            }
            self.components.insert(key.to_owned(), component);
        }

        if stats {
            eprintln!("adaptive planned={} retained={} max_width={} requests={}",
                self.work.planned, self.work.retained, self.work.width, self.work.requests);
        }
        if unsat {
            Ok(Answer::Unsat)
        } else if unknown {
            Ok(Answer::Unknown)
        } else if input.iter().all(|row| super::super::satisfies(row, &witness)) {
            Ok(Answer::Sat(witness))
        } else {
            Err(Error::InvalidWitness)
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn single_clause_updates_match_exhaustive_truth() {
        let names = ["a", "b", "c", "d"];
        let candidates = [
            [0, 1, 2], [0, 1, 3], [0, 2, 3], [1, 2, 3],
            [0, 0, 1], [1, 1, 0], [2, 2, 3], [3, 3, 2],
        ];
        let mut stream = AdaptiveFields::new(3);
        for step in 0..(1 << candidates.len()) {
            let mask = step ^ (step >> 1);
            let active: Vec<_> = candidates.iter().enumerate()
                .filter_map(|(i, row)| (mask & (1 << i) != 0).then_some(*row)).collect();
            let rows: Vec<_> = active.iter().map(|row| row.map(|i| names[i])).collect();
            let has_witness = (0..16).any(|bits| active.iter().all(|row| {
                row.iter().map(|&i| (bits >> i) & 1).sum::<usize>() == 1
            }));
            match stream.reconstruct(&rows, false).unwrap() {
                Answer::Sat(witness) => {
                    assert!(has_witness, "mask {mask}");
                    assert!(active.iter().all(|row| {
                        row.iter().filter(|&&i| witness[names[i]]).count() == 1
                    }));
                }
                Answer::Unsat => assert!(!has_witness, "mask {mask}"),
                Answer::Unknown => panic!("width-three search failed for mask {mask}"),
            }
        }
    }

    #[test]
    fn late_edges_reorder_only_the_joined_components() {
        for k in [2, 4, 8, 12, 32, 64, 128] {
            let leaves: Vec<_> = (0..k).map(|i| [format!("a{i:03}"), format!("b{i:03}")]).collect();
            let helpers: Vec<_> = (0..2 * k + 1)
                .map(|i| [format!("s{i:03}a"), format!("s{i:03}b")]).collect();
            let witness = std::iter::once("00x").chain(leaves.iter().flatten().map(String::as_str));
            let mut rows: Vec<_> = witness.zip(&helpers)
                .map(|(v, [a, b])| [v, a.as_str(), b.as_str()]).collect();
            rows.push(["unchanged_a", "unchanged_b", "unchanged_c"]);
            let mut stream = AdaptiveFields::new(2);
            assert!(matches!(stream.reconstruct(&rows, false).unwrap(), Answer::Sat(_)));
            rows.extend(leaves.iter().map(|[a, b]| ["00x", a.as_str(), b.as_str()]));
            assert!(matches!(stream.reconstruct(&rows, false).unwrap(), Answer::Sat(_)));
            assert_eq!(stream.work.planned, 1);
            assert_eq!(stream.work.retained, 1);
            assert_eq!(stream.work.width, 2);
            assert!(stream.work.requests <= 64 * k);
            println!("pairs={k} adaptive_requests={}", stream.work.requests);
            rows.reverse();
            rows[0].swap(0, 1);
            rows.push(rows[0]);
            assert!(matches!(stream.reconstruct(&rows, false).unwrap(), Answer::Sat(_)));
            assert_eq!(stream.work.planned, 0);
            assert_eq!(stream.work.requests, 0);
            assert_eq!(stream.work.retained, 2);
            rows.retain(|row| row.iter().any(|name| name.starts_with('s') || name.starts_with("unchanged")));
            assert!(matches!(stream.reconstruct(&rows, false).unwrap(), Answer::Sat(_)));
            assert_eq!(stream.work.planned, 2 * k + 1);
            assert_eq!(stream.work.retained, 1);
        }
    }

    #[test]
    fn one_changed_clause_can_force_all_witness_bits_to_change() {
        let names: Vec<_> = (0..34).map(|i| format!("x{i:02}")).collect();
        let zeros: Vec<_> = (0..33).map(|i| [format!("z{i:02}"), format!("h{i:02}")]).collect();
        let mut rows = vec![[names[0].as_str(), names[0].as_str(), "pin"]];
        for (pair, [z, helper]) in names.windows(2).zip(&zeros) {
            rows.push([pair[0].as_str(), pair[1].as_str(), z.as_str()]);
            rows.push([z.as_str(), z.as_str(), helper.as_str()]);
        }
        let mut stream = AdaptiveFields::new(2);
        let Answer::Sat(before) = stream.reconstruct(&rows, false).unwrap() else { panic!("expected SAT") };
        rows[0] = ["pin", "pin", names[0].as_str()];
        let Answer::Sat(after) = stream.reconstruct(&rows, false).unwrap() else { panic!("expected SAT") };
        assert_eq!(stream.work.planned, 0);
        assert!(stream.work.requests > 0);
        assert!(names.iter().all(|v| before[v] != after[v]));
        rows.push([names[0].as_str(), names[0].as_str(), "pin"]);
        assert!(matches!(stream.reconstruct(&rows, false).unwrap(), Answer::Unsat));
    }

    #[test]
    fn width_limit_distinguishes_planning_obstruction_from_unsat() {
        for n in [4, 8, 16, 32] {
            let variables: Vec<_> = (0..n).map(|i| format!("p{i:02}")).collect();
            let edges: Vec<_> = (0..n).flat_map(|i| (i + 1..n).map(move |j| (i, j, format!("z{i:02}{j:02}")))).collect();
            let mut rows: Vec<_> = edges.iter()
                .map(|(i, j, z)| [variables[*i].as_str(), variables[*j].as_str(), z.as_str()]).collect();
            let mut stream = AdaptiveFields::new(2);
            assert!(matches!(stream.reconstruct(&rows, false).unwrap(), Answer::Unknown));
            assert_eq!(stream.work.width, n - 1);
            assert_eq!(stream.work.requests, 0);
            let witness = rows.iter().flatten().map(|&v| (v.to_owned(), v.starts_with('z'))).collect();
            assert!(rows.iter().all(|row| super::super::super::satisfies(row, &witness)));
            rows.push(["q", "q", "q"]);
            assert!(matches!(stream.reconstruct(&rows, false).unwrap(), Answer::Unsat));
            assert!(matches!(stream.reconstruct(&[], false).unwrap(), Answer::Sat(_)));
        }
    }
}
