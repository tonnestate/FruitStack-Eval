use super::{Dag, Id, TRUE};
use std::collections::BTreeMap;

pub(super) fn local_mask(dag: &Dag, root: Id) -> Option<([usize; 2], u8)> {
    let node = dag.node(root)?;
    let next = node.children.map(|id| dag.top(id)).into_iter().min().unwrap();
    let mut mask = 0;
    for (a, child) in node.children.into_iter().enumerate() {
        for (b, leaf) in dag.at(child, next).into_iter().enumerate() {
            if leaf > TRUE {
                return None;
            }
            mask |= (leaf as u8) << (a + 2 * b);
        }
    }
    Some(([node.variable, next], mask))
}

fn walsh([a, b, c, d]: [i32; 4]) -> [i32; 4] {
    [a + b + c + d, a - b + c - d, a + b - c - d, a - b - c + d]
}

fn spectrum(mask: u8) -> [i32; 4] {
    walsh(std::array::from_fn(|i| i32::from((mask >> i) & 1)))
}

fn multiply(a: [i32; 4], b: [i32; 4]) -> [i32; 4] {
    std::array::from_fn(|k| (0..4).map(|p| a[p] * b[p ^ k]).sum::<i32>() / 4)
}

#[derive(Default)]
pub(super) struct Work {
    pub(super) merges: usize,
    pub(super) zeros: usize,
    pub(super) pins: usize,
}

pub(super) fn fuse(dag: &mut Dag, factors: &mut [Id], work: &mut Work) -> bool {
    // shortcut: the Walsh contraction uses at most two observed bits per factor, until a wider exact operator is available.
    let mut groups = BTreeMap::<_, (usize, [i32; 4], bool)>::new();
    for (index, root) in factors.iter_mut().enumerate() {
        let Some((coordinates, mask)) = local_mask(dag, *root) else { continue };
        match groups.entry(coordinates) {
            std::collections::btree_map::Entry::Vacant(slot) => {
                slot.insert((index, spectrum(mask), false));
            }
            std::collections::btree_map::Entry::Occupied(mut slot) => {
                let (_, saved, merged) = slot.get_mut();
                *saved = multiply(*saved, spectrum(mask));
                work.merges += 1;
                if saved[0] == 0 {
                    work.zeros += 1;
                    return false;
                }
                *merged = true;
                *root = TRUE;
            }
        }
    }
    for ([first, second], (index, saved, merged)) in groups {
        if !merged {
            continue;
        }
        let bits = walsh(saved).map(|bit| {
            debug_assert!(matches!(bit, 0 | 4));
            (bit / 4) as Id
        });
        if saved[0] == 1 {
            work.pins += 1;
        }
        let low = dag.intern(second, [bits[0], bits[2]]);
        let high = dag.intern(second, [bits[1], bits[3]]);
        factors[index] = dag.intern(first, [low, high]);
    }
    true
}

#[test]
fn walsh_products_are_exact() {
    for a in 0..16 {
        for b in 0..16 {
            assert_eq!(multiply(spectrum(a), spectrum(b)), spectrum(a & b));
        }
    }
}
