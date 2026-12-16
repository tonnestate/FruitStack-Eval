use super::{graph_stream, reconstruct, Answer, Ledger, Policy};
use std::error::Error;
use std::time::{Duration, Instant};

const POLICIES: [(&str, Policy); 5] = [
    ("ternary", Policy::Baseline),
    ("adaptive", Policy::Adaptive),
    ("dual-first", Policy::DualFirst),
    ("binary", Policy::Binary),
    ("affine-probe", Policy::Probe),
];
const NAMES: [&str; 10] = ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j"];
type Row = [usize; 3];
type Result<T> = std::result::Result<T, Box<dyn Error>>;

#[derive(Default)]
struct Totals {
    time: Duration,
    demands: u128,
    forks: u128,
    absorptions: u128,
    probes: u128,
    rejections: u128,
    trellis_edges: u128,
    fourier_butterflies: u128,
    fewer: usize,
    equal: usize,
    more: usize,
}

fn exhaustive(rows: &[Row]) -> bool {
    let variables = rows.iter().flatten().max().map_or(0, |v| v + 1);
    (0..1_usize << variables).any(|mask| {
        rows.iter()
            .all(|row| row.iter().filter(|&&v| mask & (1 << v) != 0).count() == 1)
    })
}

fn verify(clauses: &[[&str; 3]], answer: Answer, expected: bool, bounded: bool) -> Result<&'static str> {
    match answer {
        Answer::Sat(witness)
            if expected && clauses.iter().all(|row| {
                row.iter().all(|&var| witness.contains_key(var))
                    && row.iter().filter(|&&var| witness[var]).count() == 1
            }) => Ok("SAT"),
        Answer::Unsat if !expected => Ok("UNSAT"),
        Answer::Unknown if bounded => Ok("UNKNOWN"),
        answer => Err(format!("expected SAT={expected}, received {answer:?}").into()),
    }
}

fn compare(rows: &[Row], totals: &mut [Totals; POLICIES.len()]) -> Result<(bool, bool)> {
    let expected = exhaustive(rows);
    let clauses: Vec<_> = rows.iter().map(|row| row.map(|v| NAMES[v])).collect();
    for order in [graph_stream::Order::Name, graph_stream::Order::Arrival, graph_stream::Order::Fields] {
        let answer = graph_stream::reconstruct(&clauses, order, false, 0, &Default::default())?;
        verify(&clauses, answer, expected, false)
            .map_err(|error| format!("{order:?} on {rows:?}: {error}"))?;
    }
    let mut baseline = 0;
    let mut rejected = false;
    for (i, ((name, policy), totals)) in POLICIES.iter().zip(totals).enumerate() {
        let start = Instant::now();
        let (answer, ledger) = reconstruct(&clauses, *policy, None)?;
        totals.time += start.elapsed();
        verify(&clauses, answer, expected, false)
            .map_err(|error| format!("{name} on {rows:?}: {error}"))?;
        if i == 0 {
            baseline = ledger.demands;
        }
        totals.demands += ledger.demands;
        totals.forks += ledger.forks;
        totals.absorptions += ledger.absorption;
        totals.probes += ledger.probes;
        totals.rejections += ledger.probe_rejections;
        totals.trellis_edges += ledger.trellis_edges;
        totals.fourier_butterflies += ledger.fourier_butterflies;
        match ledger.demands.cmp(&baseline) {
            std::cmp::Ordering::Less => totals.fewer += 1,
            std::cmp::Ordering::Equal => totals.equal += 1,
            std::cmp::Ordering::Greater => totals.more += 1,
        }
        rejected |= ledger.probe_rejections > 0;
    }
    Ok((expected, rejected))
}

fn draw(seed: &mut u64, bound: usize) -> usize {
    *seed ^= *seed << 13;
    *seed ^= *seed >> 7;
    *seed ^= *seed << 17;
    (*seed % bound as u64) as usize
}

fn sample(seed: &mut u64, index: usize) -> Vec<Row> {
    let n = 6 + draw(seed, 5);
    let m = 2 + draw(seed, 15);
    (0..m)
        .map(|_| {
            let (mut row, pool) = match index % 4 {
                0 => ([draw(seed, n / 3), 0, 0], n / 3..n),
                1 => {
                    let start = draw(seed, n);
                    return [start, (start + 1) % n, (start + 2) % n];
                }
                2 => return std::array::from_fn(|_| draw(seed, n)),
                _ => ([draw(seed, n), 0, 0], 0..n),
            };
            for j in 1..3 {
                loop {
                    let value = pool.start + draw(seed, pool.len());
                    if !row[..j].contains(&value) {
                        row[j] = value;
                        break;
                    }
                }
            }
            row
        })
        .collect()
}

fn historical() -> Result<()> {
    let path = concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/../export/pnp001-sac-counterexamples-34-2026-12-05.json"
    );
    let data: serde_json::Value = serde_json::from_reader(std::fs::File::open(path)?)?;
    let instances = data["instances"].as_array().ok_or("missing historical instances")?;
    const LIMIT: usize = 32;
    let mut checked = 0;
    for instance in instances {
        if instance["unsat_evidence"]["mus_core_treecheck_certified"].as_bool() != Some(true) {
            continue;
        }
        let id = instance["id"].as_str().ok_or("missing historical ID")?;
        let rows: Vec<Row> = serde_json::from_value(instance["mus_core_clauses"].clone())?;
        let names: Vec<_> = (0..=rows.iter().flatten().max().copied().ok_or("empty core")?)
            .map(|i| i.to_string())
            .collect();
        let clauses: Vec<_> = rows.iter().map(|row| row.map(|v| names[v].as_str())).collect();
        for (variant, input, expected) in [
            ("core", clauses.as_slice(), false),
            ("first-clause-deleted", &clauses[1..], true),
        ] {
            for (name, policy) in POLICIES {
                let start = Instant::now();
                let (answer, Ledger { demands, forks, probes, probe_rejections, .. }) =
                    reconstruct(input, policy, Some(LIMIT))?;
                let time = start.elapsed().as_micros();
                let status = verify(input, answer, expected, true)
                    .map_err(|error| format!("{id} {variant} {name}: {error}"))?;
                println!("core={id} variant={variant} clauses={} policy={name} status={status} demands={demands} forks={forks} probes={probes} rejections={probe_rejections} us={time}", input.len());
            }
        }
        checked += 1;
    }
    if checked != 3 {
        return Err(format!("expected 3 certified historical cores, found {checked}").into());
    }
    Ok(())
}

pub(super) fn attack(samples: usize) -> Result<()> {
    let mut totals: [Totals; POLICIES.len()] = Default::default();
    let mut seed = 20_261_206;
    let mut sat = 0;
    let mut first_rejection = None;
    for index in 0..samples {
        let rows = sample(&mut seed, index);
        let (expected, rejected) = compare(&rows, &mut totals)?;
        sat += usize::from(expected);
        if rejected && first_rejection.is_none() {
            first_rejection = Some((index, rows));
        }
    }
    println!("seed=20261206 samples={samples} SAT={sat} UNSAT={}", samples - sat);
    for ((name, _), t) in POLICIES.iter().zip(totals) {
        println!("{name}: demands={} forks={} absorption={} probes={} rejections={} trellis_edges={} fourier_butterflies={} fewer/equal/more={}/{}/{} us={}",
            t.demands, t.forks, t.absorptions, t.probes, t.rejections, t.trellis_edges,
            t.fourier_butterflies, t.fewer, t.equal, t.more, t.time.as_micros());
    }
    if let Some((index, rows)) = first_rejection {
        println!("first_affine_rejection={index} clauses={rows:?}");
    }
    historical()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn all_three_variable_clause_sets_agree_with_exhaustive_search() {
        let mut clauses = Vec::new();
        for a in 0..3 {
            for b in a..3 {
                for c in b..3 {
                    clauses.push([a, b, c]);
                }
            }
        }
        let mut totals = Default::default();
        for mask in 0..1_usize << clauses.len() {
            let rows: Vec<_> = clauses.iter().copied().enumerate()
                .filter_map(|(i, row)| (mask & (1 << i) != 0).then_some(row))
                .collect();
            compare(&rows, &mut totals).unwrap();
        }
    }

    #[test]
    fn zero_clock_is_unknown_for_every_policy() {
        for (_, policy) in POLICIES {
            let (answer, ledger) = reconstruct(&[["a", "b", "c"]], policy, Some(0)).unwrap();
            assert!(matches!(answer, Answer::Unknown));
            assert_eq!(ledger.demands, 0);
        }
    }
}
