use super::{Answer, Order, defects, fields, reconstruct, satisfies, stream};

type Result<T> = std::result::Result<T, Box<dyn std::error::Error>>;

#[derive(Debug)]
struct Boundary {
    name_nodes: usize,
    arrival_nodes: usize,
    interleaved_nodes: usize,
    field_width: usize,
}

fn star_with_tails(pairs: usize, interleaved: bool) -> Vec<[String; 3]> {
    let pairs: Vec<_> = (0..pairs)
        .map(|i| {
            if interleaved {
                [format!("p{i:02}a"), format!("p{i:02}b")]
            } else {
                [format!("a{i:02}"), format!("b{i:02}")]
            }
        })
        .collect();
    let tail = |name: &str, tag: &str| {
        [name.to_owned(), format!("s{tag}{name}0"), format!("s{tag}{name}1")]
    };
    let mut clauses = Vec::new();
    clauses.extend(pairs.iter().map(|[a, _]| tail(a, "pre")));
    clauses.extend(pairs.iter().map(|[a, b]| ["x".to_owned(), a.clone(), b.clone()]));
    clauses.extend(pairs.iter().flatten().map(|name| tail(name, "post")));
    clauses.push(tail("x", "post"));
    // The XOR seed sets g4, g5 and g6 to 1, so it cannot bypass the stream.
    clauses.extend(
        [
            ["g0", "g1", "g4"],
            ["g2", "g3", "g5"],
            ["g4", "g5", "g6"],
            ["x", "g0", "zz"],
        ]
        .map(|row| row.map(str::to_owned)),
    );
    clauses
}

fn verify(clauses: &[[&str; 3]], answer: Answer) -> Result<()> {
    match answer {
        Answer::Sat(witness) if clauses.iter().all(|row| satisfies(row, &witness)) => Ok(()),
        _ => Err("expected a verified SAT witness for star with tails".into()),
    }
}

fn measure(pairs: usize) -> Result<Boundary> {
    let mut groups = Vec::new();
    for (interleaved, orders) in [
        (false, [Order::Name, Order::Arrival].as_slice()),
        (true, [Order::Name].as_slice()),
    ] {
        let owned = star_with_tails(pairs, interleaved);
        let clauses: Vec<_> = owned.iter().map(|row| row.each_ref().map(String::as_str)).collect();
        let (blocks, fixed) = defects::absorb(&clauses, false).ok_or("absorption returned UNSAT")?;
        if !fixed.is_empty()
            || blocks.len() != clauses.len()
            || defects::affine(&blocks, &Default::default(), false)?.is_some()
        {
            return Err("preprocessing bypassed the measured stream".into());
        }
        for &order in orders {
            let mut nodes = 0;
            let answer = stream(&blocks, order, false, 0, &Default::default(), |step, dag, root| {
                if step == 2 * pairs {
                    nodes = dag.reachable(root);
                }
            })?;
            verify(&clauses, answer)?;
            groups.push(nodes);
        }
        if !interleaved {
            let names = blocks.iter().flatten().copied().flatten().collect();
            let (_, widths, _) = fields::ordered_names(names, &blocks);
            groups.push(widths.into_iter().max().unwrap_or(0));
            verify(&clauses, reconstruct(&clauses, Order::Fields, false, 0, &Default::default())?)?;
        }
    }
    Ok(Boundary {
        name_nodes: groups[0],
        arrival_nodes: groups[1],
        field_width: groups[2],
        interleaved_nodes: groups[3],
    })
}

impl Boundary {
    fn check(&self, pairs: usize) -> Result<()> {
        let lower_bound = 1 << pairs;
        if self.name_nodes < lower_bound || self.arrival_nodes < lower_bound
            || self.interleaved_nodes > 5 * pairs - 1 || self.field_width != 2
        {
            return Err(format!("boundary prediction failed for {pairs} pairs: {self:?}").into());
        }
        Ok(())
    }
}

pub(crate) fn run() -> Result<()> {
    println!("pairs clauses variables name_nodes arrival_nodes interleaved_nodes field_width");
    for pairs in [2, 4, 8, 12] {
        let row = measure(pairs)?;
        row.check(pairs)?;
        println!(
            "{pairs} {} {} {} {} {} {}",
            4 * pairs + 5, 8 * pairs + 11, row.name_nodes, row.arrival_nodes,
            row.interleaved_nodes, row.field_width,
        );
    }
    let owned = star_with_tails(12, false);
    let clauses: Vec<_> = owned.iter().map(|row| row.each_ref().map(String::as_str)).collect();
    let initial: Vec<_> = clauses.iter().copied().filter(|row| {
        !(row[0] == "x" && row[1].starts_with('a') && row[2].starts_with('b'))
    }).collect();
    let mut adaptive = fields::AdaptiveFields::new(2);
    verify(&initial, adaptive.reconstruct(&initial, false)?)?;
    verify(&clauses, adaptive.reconstruct(&clauses, false)?)?;
    println!("adaptive snapshot audit: verified SAT before and after the late edges");
    Ok(())
}

#[test]
fn fixed_orders_expand_while_field_width_stays_two() {
    measure(6).unwrap().check(6).unwrap();
}
