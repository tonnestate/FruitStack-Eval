//! Fibre contraction and Gram evaluation of affine-quadratic components (§5.12).
use rustedduck::gf2::dynamic::{left_kernel, BitVector, DynamicBasis};
use rustedduck::gf2::mobius::AffineSpace;
use rustedduck::gf2::phase::{gauss_sum, GaussSum, QuadraticPhase};
use rustedduck::gf2::Gf2Error;
use std::collections::BTreeMap;

#[path = "proof_evidence/mod.rs"]
mod proof_evidence;
mod graph_stream;

#[derive(Debug)]
enum Error {
    Kernel(Gf2Error),
    Overflow,
    InvalidWitness,
}

impl From<Gf2Error> for Error {
    fn from(error: Gf2Error) -> Self {
        Self::Kernel(error)
    }
}

impl std::fmt::Display for Error {
    fn fmt(&self, out: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            Self::Kernel(error) => write!(out, "GF(2) kernel: {error:?}"),
            Self::InvalidWitness => out.write_str("Morpher lift failed original-clause verification"),
            Self::Overflow => out.write_str("exact numerator exceeds the reference integer range"),
        }
    }
}

#[derive(Clone)]
struct Component {
    support: AffineSpace,
    phase: QuadraticPhase,
    // All coefficients share a nonzero denominator, which can be omitted for a zero test.
    numerator: i128,
}

impl Component {
    fn common_atom(&self, other: &Self) -> Result<Option<(AffineSpace, QuadraticPhase)>, Error> {
        let Some(support) = self.support.intersect(&other.support)? else {
            return Ok(None);
        };
        let mut phase = self.phase.clone();
        phase.xor_assign(&other.phase)?;
        Ok(Some((support, phase)))
    }

    fn product(&self, other: &Self) -> Result<Option<Self>, Error> {
        let Some((support, phase)) = self.common_atom(other)? else {
            return Ok(None);
        };
        let numerator = self
            .numerator
            .checked_mul(other.numerator)
            .ok_or(Error::Overflow)?;
        Ok(Some(Self { support, phase, numerator }))
    }

    /// Sum over trailing coordinates. The leading coordinates keep their order and bit positions.
    fn sum_internal(&self, boundary_width: usize) -> Result<Option<Self>, Error> {
        let width = self.support.width();
        if boundary_width > width || self.phase.width() != width {
            return Err(Gf2Error::InvalidShape.into());
        }

        let mut pivot_mask = 0u128;
        let mut origin = 0u128;
        let mut equations = Vec::new();
        for &(row, rhs) in self.support.equations() {
            let pivot = 127 - row.leading_zeros();
            pivot_mask |= 1u128 << pivot;
            if rhs {
                origin |= 1u128 << pivot;
            }
            if (pivot as usize) < boundary_width {
                equations.push((row, rhs));
            }
        }

        let mut boundary = Vec::new();
        let mut internal = Vec::new();
        for coordinate in 0..width {
            let bit = 1u128 << coordinate;
            if pivot_mask & bit != 0 {
                continue;
            }
            let mut direction = bit;
            for &(row, _) in self.support.equations() {
                if row & bit != 0 {
                    direction |= 1u128 << (127 - row.leading_zeros());
                }
            }
            if coordinate < boundary_width {
                boundary.push((bit, direction));
            } else {
                internal.push(direction);
            }
        }

        let constant = self.phase.evaluate(origin)?;
        let difference = |v| Ok::<_, Gf2Error>(self.phase.evaluate(origin ^ v)? ^ constant);
        let polar = |a, b| Ok::<_, Gf2Error>(difference(a ^ b)? ^ difference(a)? ^ difference(b)?);
        let boundary_difference = |v| -> Result<(u128, bool), Gf2Error> {
            let mut form = 0u128;
            for &(bit, direction) in &boundary {
                if polar(v, direction)? {
                    form |= bit;
                }
            }
            Ok((form, difference(v)?))
        };

        let mut phase = QuadraticPhase::new(boundary_width)?;
        if constant {
            phase.toggle_constant();
        }
        for (i, &(bit, direction)) in boundary.iter().enumerate() {
            if difference(direction)? {
                phase.add_linear(bit, false)?;
            }
            for &(other_bit, other_direction) in &boundary[..i] {
                if polar(direction, other_direction)? {
                    phase.add_product(bit, false, other_bit, false)?;
                }
            }
        }

        let mut exponent = internal.len();
        while let Some(a) = internal.pop() {
            let mut partner = None;
            for (i, &b) in internal.iter().enumerate() {
                if polar(a, b)? {
                    partner = Some(i);
                    break;
                }
            }
            let (alpha, alpha_offset) = boundary_difference(a)?;
            if let Some(i) = partner {
                let b = internal.swap_remove(i);
                let (beta, beta_offset) = boundary_difference(b)?;
                phase.add_product(alpha, alpha_offset, beta, beta_offset)?;
                exponent -= 1;
                for direction in &mut internal {
                    let with_a = polar(*direction, a)?;
                    let with_b = polar(*direction, b)?;
                    if with_a {
                        *direction ^= b;
                    }
                    if with_b {
                        *direction ^= a;
                    }
                }
            } else {
                equations.push((alpha, alpha_offset));
            }
        }

        let Some(support) = AffineSpace::from_equations(boundary_width, &equations)? else {
            return Ok(None);
        };
        let mut numerator = self.numerator;
        for _ in 0..exponent {
            numerator = numerator.checked_mul(2).ok_or(Error::Overflow)?;
        }
        Ok(Some(Self { support, phase, numerator }))
    }
}

type Atom = (AffineSpace, QuadraticPhase);

fn add_atom(atoms: &mut BTreeMap<Atom, i128>, mut component: Component) -> Result<(), Error> {
    if component.phase.evaluate(0)? {
        component.phase.toggle_constant();
        component.numerator = component.numerator.checked_neg().ok_or(Error::Overflow)?;
    }
    let entry = atoms.entry((component.support, component.phase)).or_default();
    *entry = entry.checked_add(component.numerator).ok_or(Error::Overflow)?;
    Ok(())
}

fn nonzero_atoms(atoms: BTreeMap<Atom, i128>) -> Vec<Component> {
    atoms.into_iter().filter(|(_, c)| *c != 0)
        .map(|((support, phase), numerator)| Component { support, phase, numerator }).collect()
}

fn merge(components: &[Component]) -> Result<Vec<Component>, Error> {
    let mut atoms = BTreeMap::new();
    for component in components {
        add_atom(&mut atoms, component.clone())?;
    }
    Ok(nonzero_atoms(atoms))
}

fn contract(
    left: &[Component],
    right: &[Component],
    boundary_width: usize,
) -> Result<Vec<Component>, Error> {
    let left = merge(left)?;
    let right = merge(right)?;
    let mut atoms = BTreeMap::new();
    for a in &left {
        for b in &right {
            if let Some(product) = a.product(b)? {
                if let Some(component) = product.sum_internal(boundary_width)? {
                    add_atom(&mut atoms, component)?;
                }
            }
        }
    }
    Ok(nonzero_atoms(atoms))
}

// shortcut: i128 bounds the running numerator, use exact big integers for larger coefficients.
fn gram_norm(components: &[Component]) -> Result<i128, Error> {
    let components = merge(components)?;
    let mut entries = BTreeMap::new();
    let mut total = 0i128;
    for (i, left) in components.iter().enumerate() {
        for (j, right) in components.iter().enumerate().take(i + 1) {
            let Some(atom) = left.common_atom(right)? else {
                continue;
            };
            let value = match entries.get(&atom) {
                Some(&value) => value,
                None => {
                    let (support, phase) = &atom;
                    let value = gauss_sum(phase, support)?;
                    // Bound the memo independently of the number of Gram pairs.
                    if entries.len() < components.len() {
                        entries.insert(atom, value);
                    }
                    value
                }
            };
            let GaussSum::Power { negative, exponent } = value else {
                continue;
            };
            let magnitude = 1i128
                .checked_shl(exponent as u32)
                .filter(|&value| value > 0)
                .ok_or(Error::Overflow)?;
            let gram = if negative { -magnitude } else { magnitude };
            let term = left.numerator.checked_mul(right.numerator)
                .and_then(|value| value.checked_mul(gram))
                .and_then(|value| value.checked_mul(if i == j { 1 } else { 2 }))
                .ok_or(Error::Overflow)?;
            total = total.checked_add(term).ok_or(Error::Overflow)?;
        }
    }
    Ok(total)
}

fn pin(components: &[Component], window: &AffineSpace) -> Result<Vec<Component>, Error> {
    let mut pinned = Vec::new();
    for component in components {
        if let Some(support) = component.support.intersect(window)? {
            pinned.push(Component { support, ..component.clone() });
        }
    }
    Ok(pinned)
}

/// Coordinates are compared in order x_0, x_1, ..., with x_0 stored in the low bit.
fn first_witness(mut components: Vec<Component>) -> Result<Option<u128>, Error> {
    let Some(first) = components.first() else {
        return Ok(None);
    };
    let width = first.support.width();
    if components.iter().any(|component| {
        component.support.width() != width || component.phase.width() != width
    }) {
        return Err(Gf2Error::InvalidShape.into());
    }
    if gram_norm(&components)? == 0 {
        return Ok(None);
    }

    let mut witness = 0u128;
    for coordinate in 0..width {
        let bit = 1u128 << coordinate;
        let zero = AffineSpace::from_equations(width, &[(bit, false)])?
            .expect("a single coordinate equation is consistent");
        let restricted = pin(&components, &zero)?;
        if gram_norm(&restricted)? > 0 {
            components = restricted;
        } else {
            let one = AffineSpace::from_equations(width, &[(bit, true)])?
                .expect("a single coordinate equation is consistent");
            components = pin(&components, &one)?;
            witness |= bit;
        }
    }
    Ok(Some(witness))
}

/// An explicit GF(2) syndrome, with no fixed-width limit on the input.
#[derive(Clone, Debug, Eq, Ord, PartialEq, PartialOrd)]
struct Syndrome(BitVector);

impl Syndrome {
    fn zero(width: usize) -> Self {
        Self(BitVector::zero(width))
    }

    fn set(&mut self, bit: usize) {
        self.0.set(bit, true).expect("bit is in the current coordinate space");
    }

    fn has(&self, bit: usize) -> bool {
        self.0.get(bit).expect("bit is in the current coordinate space")
    }

    fn is_zero(&self) -> bool {
        self.0.is_zero()
    }

    fn add(&mut self, rhs: &Self) {
        self.0.xor_assign(&rhs.0).expect("same coordinate space");
    }

    fn sum(&self, rhs: &Self) -> Self {
        let mut result = self.clone();
        result.add(rhs);
        result
    }

    fn pivot(&self) -> Option<usize> {
        self.0.highest()
    }
}

#[derive(Clone)]
struct Span(Vec<Option<Syndrome>>);

impl Span {
    fn new(width: usize) -> Self {
        Self(vec![None; width])
    }

    fn reduce(&self, mut value: Syndrome) -> Syndrome {
        for (bit, row) in self.0.iter().enumerate().rev() {
            if let Some(row) = row {
                if value.has(bit) {
                    value.add(row);
                }
            }
        }
        value
    }

    fn insert(&mut self, value: Syndrome) {
        let value = self.reduce(value);
        if let Some(bit) = value.pivot() {
            self.0[bit] = Some(value);
        }
    }
}

type Choice = (usize, usize); // (clause, selected port)
type Witness = Vec<Choice>;
type Options = Vec<(Syndrome, usize)>; // syndrome and its original port label

#[derive(Clone, Debug, Eq, Ord, PartialEq, PartialOrd)]
struct Block {
    clause: usize,
    options: Options,
}

impl Block {
    fn offset(&self) -> &Syndrome {
        &self.options[0].0
    }

    fn directions(&self) -> impl Iterator<Item = Syndrome> + '_ {
        self.options[1..].iter().map(|(value, _)| value.sum(self.offset()))
    }

    fn add_span(&self, span: &mut DynamicBasis) {
        for direction in self.directions() {
            span.insert(direction.0).expect("same syndrome coordinates");
        }
    }
}

type State = (Vec<Block>, Syndrome);

struct Lift {
    span: Span,
    offset: Syndrome,
    options: Vec<(Syndrome, Witness)>,
}

/// Rank-additive split by the fundamental dependencies of all local directions.
fn rank_groups(blocks: &[Block], target: &Syndrome, width: usize) -> Option<Vec<State>> {
    let columns: Vec<_> = blocks.iter().enumerate()
        .flat_map(|(i, block)| block.directions().map(move |d| (i, d))).collect();
    let mut parent: Vec<_> = (0..blocks.len()).collect();
    fn root(parent: &mut [usize], mut i: usize) -> usize {
        while parent[i] != i {
            parent[i] = parent[parent[i]];
            i = parent[i];
        }
        i
    }

    let mut shifted = target.clone();
    for block in blocks {
        shifted.add(block.offset());
    }
    let mut generators: Vec<_> = columns.iter().map(|(_, d)| d.0.clone()).collect();
    generators.push(shifted.0);
    let mut target_relation = None;
    for relation in left_kernel(width, &generators).expect("same syndrome coordinates") {
        let column = relation.highest().unwrap();
        if column == columns.len() {
            target_relation = Some(relation);
        } else {
            for (j, (other, _)) in columns[..column].iter().enumerate() {
                if relation.get(j) == Some(true) {
                    let a = root(&mut parent, *other);
                    let b = root(&mut parent, columns[column].0);
                    parent[a] = b;
                }
            }
        }
    }
    let target_relation = target_relation?;

    let mut groups = BTreeMap::<usize, State>::new();
    for (i, block) in blocks.iter().enumerate() {
        let group = groups.entry(root(&mut parent, i))
            .or_insert_with(|| (Vec::new(), Syndrome::zero(width)));
        group.0.push(block.clone());
        group.1.add(block.offset());
    }
    for (j, (owner, direction)) in columns.iter().enumerate() {
        if target_relation.get(j) == Some(true) {
            groups.get_mut(&root(&mut parent, *owner)).unwrap().1.add(direction);
        }
    }
    Some(groups.into_values().collect())
}

/// Prune a conflict if the target has no preimage even in the affine hull of the other blocks.
fn prune(blocks: &mut [Block], target: &Syndrome, width: usize) -> bool {
    let mut shifted = target.clone();
    let mut prefix = Vec::with_capacity(blocks.len());
    let mut span = DynamicBasis::new(width);
    for block in &*blocks {
        prefix.push(span.clone());
        block.add_span(&mut span);
        shifted.add(block.offset());
    }
    let mut suffix = DynamicBasis::new(width);
    for (block, mut other) in blocks.iter_mut().zip(prefix).rev() {
        for row in suffix.vectors() {
            other.insert(row.clone()).expect("same syndrome coordinates");
        }
        block.add_span(&mut suffix);
        let offset = block.offset().clone();
        block.options.retain(|(value, _)| {
            other.contains(shifted.sum(&offset).sum(value).0).expect("same syndrome coordinates")
        });
        if block.options.is_empty() {
            return false;
        }
    }
    true
}

/// Contract the affine part of the quadratic phase span in the current port coordinates.
// shortcut: use affine consequences, upgrade when nonlinear pivots have compatible factor lifts.
fn phase_xor(
    blocks: &mut [Block], target: &Syndrome, width: usize, pair_probes: Option<&mut Ledger>,
) -> Option<Option<Witness>> {
    let n = 2 * blocks.len();
    let mut shifted = target.clone();
    let mut columns = Vec::with_capacity(n);
    for block in &*blocks {
        shifted.add(block.offset());
        columns.extend(block.directions());
    }

    // Column zero is the constant; the largest set variable is the pivot.
    let mut equations = Span::new(n + 1);
    for i in 0..width {
        let mut row = Syndrome::zero(n + 1);
        if shifted.has(i) {
            row.set(0);
        }
        for (j, column) in columns.iter().enumerate() {
            if column.has(i) {
                row.set(j + 1);
            }
        }
        equations.insert(row);
    }

    let forms = loop {
        if equations.0[0].is_some() {
            return None;
        }
        let mut constant = Syndrome::zero(n + 1);
        constant.set(0);
        let mut forms = vec![constant];
        for i in 1..=n {
            let mut form = Syndrome::zero(n + 1);
            if let Some(row) = &equations.0[i] {
                for (j, previous) in forms.iter().enumerate() {
                    if row.has(j) {
                        form.add(previous);
                    }
                }
            } else {
                form.set(i);
            }
            forms.push(form);
        }

        let degree_two_len = 1 + n + n * (n - 1) / 2;
        let mut phases = Span::new(degree_two_len);
        let mut changed = false;
        for pair in forms[1..].chunks_exact(2) {
            let (left, right) = (&pair[0], &pair[1]);
            let mut row = Syndrome::zero(degree_two_len);
            if left.has(0) && right.has(0) {
                row.set(0);
            }
            let mut next = n + 1;
            for i in 1..=n {
                if (left.has(i) && right.has(i))
                    ^ (left.has(0) && right.has(i))
                    ^ (right.has(0) && left.has(i))
                {
                    row.set(i);
                }
                for j in 1..i {
                    if (left.has(i) && right.has(j)) ^ (right.has(i) && left.has(j)) {
                        row.set(next);
                    }
                    next += 1;
                }
            }
            let row = phases.reduce(row);
            if let Some(pivot) = row.pivot() {
                if pivot > n {
                    phases.0[pivot] = Some(row);
                } else {
                    let mut affine = Syndrome::zero(n + 1);
                    for i in 0..=n {
                        if row.has(i) {
                            affine.set(i);
                        }
                    }
                    let affine = equations.reduce(affine);
                    changed |= !affine.is_zero();
                    equations.insert(affine);
                }
            }
        }
        if !changed {
            break forms;
        }
    };

    let pairs = forms[1..].chunks_exact(2);
    let symbol = |pair: &[Syndrome], column| {
        usize::from(pair[0].has(column)) + 2 * usize::from(pair[1].has(column))
    };
    let mut selected: Vec<_> = pairs.clone().map(|pair| symbol(pair, 0)).collect();
    let directions: Vec<Vec<_>> = (1..=n).filter(|&j| equations.0[j].is_none())
        .map(|j| pairs.clone().map(|pair| symbol(pair, j)).collect())
        .collect();
    let mut defects = selected.iter().filter(|&&s| s == 3).count();
    // A strict descent is optional. Every tested flip lies in the affine kernel.
    while defects > 0 {
        let repair = directions.iter().find_map(|direction| {
            let after = selected.iter().zip(direction).filter(|&(&s, &d)| s ^ d == 3).count();
            (after < defects).then_some((after, direction))
        });
        let Some((after, direction)) = repair else { break };
        for (s, d) in selected.iter_mut().zip(direction) {
            *s ^= d;
        }
        defects = after;
    }
    if defects == 0 {
        return Some(Some(blocks.iter().zip(selected)
            .map(|(b, symbol)| (b.clause, b.options[symbol].1)).collect()));
    }

    let mut reduced = false;
    for (block, pair) in blocks.iter_mut().zip(pairs) {
        let mut image = 1u8 << symbol(pair, 0);
        for j in 1..=n {
            let d = symbol(pair, j);
            let translated = (0..4).filter(|&s| image & (1 << s) != 0)
                .fold(0, |mask, s| mask | (1 << (s ^ d)));
            image |= translated;
        }
        let before = block.options.len();
        let mut index = 0;
        block.options.retain(|_| {
            let keep = image & (1 << index) != 0;
            index += 1;
            keep
        });
        if block.options.is_empty() {
            return None;
        }
        reduced |= block.options.len() < before;
    }
    if let Some(ledger) = pair_probes.filter(|_| !reduced) {
        reject_one_port(blocks, &selected, &directions, ledger);
    }
    Some(None)
}

#[derive(Clone, Copy, Debug, Default)]
enum Policy {
    #[default]
    Adaptive,
    Baseline,
    DualFirst,
    Binary,
    Probe,
}

#[derive(Debug, Default)]
struct Ledger {
    demands: u128,
    hits: u128,
    absorption: u128,
    hull_passes: u128,
    rank_splits: u128,
    phase_passes: u128,
    phase_plateaus: u128,
    probes: u128,
    probe_rejections: u128,
    forks: u128,
    branch_children: u128,
    lifts: u128,
    trellis_attempts: u128,
    trellis_edges: u128,
    trellis_peak: usize,
    trellis_declines: u128,
    fourier_attempts: u128,
    fourier_cells: u128,
    fourier_butterflies: u128,
    verification_clauses: usize,
}

/// Project the shared affine solution space onto two ports, keeping at most 16 symbols.
fn reject_one_port(
    blocks: &mut [Block], offset: &[usize], directions: &[Vec<usize>], ledger: &mut Ledger,
) {
    const ALLOWED_PAIRS: u16 = 0x0777;
    for i in 0..blocks.len() {
        for j in i + 1..blocks.len() {
            ledger.probes += 1;
            let mut image = 1u16 << (offset[i] + 4 * offset[j]);
            for direction in directions {
                let delta = direction[i] + 4 * direction[j];
                let translated = (0..16).filter(|&s| image & (1 << s) != 0)
                    .fold(0, |mask, s| mask | (1 << (s ^ delta)));
                image |= translated;
                if image == u16::MAX {
                    break;
                }
            }
            let compatible = image & ALLOWED_PAIRS;
            for port in 0..3 {
                let excluded_block = if compatible & (0x1111 << port) == 0 {
                    i
                } else if compatible & (0x000f << (4 * port)) == 0 {
                    j
                } else {
                    continue;
                };
                blocks[excluded_block].options.remove(port);
                ledger.probe_rejections += 1;
                return;
            }
        }
    }
}

enum Terminal {
    Exact(Option<Witness>),
    Decline,
}

/// Keep one constructive section per feasible suffix demand at every cut.
fn trellis(
    blocks: &[Block], target: &Syndrome, width: usize, cap: usize, ledger: &mut Ledger,
) -> Terminal {
    ledger.trellis_attempts += 1;
    let m = blocks.len();
    let mut suffix = vec![(Syndrome::zero(width), DynamicBasis::new(width)); m + 1];
    for (i, block) in blocks.iter().enumerate().rev() {
        let (offset, basis) = &suffix[i + 1];
        let mut basis = basis.clone();
        block.add_span(&mut basis);
        suffix[i] = (offset.sum(block.offset()), basis);
    }

    let mut layers = vec![BTreeMap::from([(target.clone(), (target.clone(), 0))])];
    for (i, block) in blocks.iter().enumerate() {
        let (offset, basis) = &suffix[i + 1];
        let mut next = BTreeMap::new();
        for residual in layers[i].keys() {
            for (option, port) in &block.options {
                ledger.trellis_edges += 1;
                let demand = residual.sum(option);
                if basis.contains(demand.sum(offset).0).expect("same syndrome coordinates") {
                    next.entry(demand).or_insert_with(|| (residual.clone(), *port));
                    ledger.trellis_peak = ledger.trellis_peak.max(next.len());
                    if next.len() > cap {
                        ledger.trellis_declines += 1;
                        return Terminal::Decline;
                    }
                }
            }
        }
        if next.is_empty() {
            return Terminal::Exact(None);
        }
        layers.push(next);
    }
    let mut demand = Syndrome::zero(width);
    if !layers[m].contains_key(&demand) {
        return Terminal::Exact(None);
    }
    let mut witness = Vec::with_capacity(m);
    for (block, layer) in blocks.iter().zip(&layers[1..]).rev() {
        let (previous, port) = &layer[&demand];
        witness.push((block.clause, *port));
        demand = previous.clone();
    }
    debug_assert_eq!(&demand, target);
    Terminal::Exact(Some(witness))
}

fn walsh(values: &mut [i128], ledger: &mut Ledger) {
    let mut half = 1;
    while half < values.len() {
        for pair in values.chunks_exact_mut(2 * half) {
            let (left, right) = pair.split_at_mut(half);
            for (a, b) in left.iter_mut().zip(right) {
                (*a, *b) = (*a + *b, *a - *b);
                ledger.fourier_butterflies += 1;
            }
        }
        half *= 2;
    }
}

/// Exact local character contraction with Booleanisation between factors.
fn fourier_support(
    blocks: &[Block], target: &Syndrome, width: usize, cap: usize, ledger: &mut Ledger,
) -> Terminal {
    ledger.fourier_attempts += 1;
    let mut span = Span::new(width);
    let mut shifted = target.clone();
    for block in blocks {
        shifted.add(block.offset());
        for direction in block.directions() {
            span.insert(direction);
        }
    }
    let basis: Vec<_> = span.0.iter().enumerate().rev()
        .filter_map(|(pivot, row)| row.as_ref().map(|row| (pivot, row))).collect();
    let rank = basis.len();
    if rank >= usize::BITS as usize || rank > 62 || 1usize << rank > cap {
        return Terminal::Decline;
    }
    let size = 1usize << rank;
    let encode = |mut vector: Syndrome| {
        let mut code = 0;
        for (i, &(pivot, row)) in basis.iter().enumerate() {
            if vector.has(pivot) {
                vector.add(row);
                code |= 1usize << i;
            }
        }
        vector.is_zero().then_some(code)
    };
    let Some(mut demand) = encode(shifted) else { return Terminal::Exact(None) };
    let options: Vec<Vec<_>> = blocks.iter().map(|block| {
        block.options.iter().map(|(value, port)| {
            (encode(value.sum(block.offset())).expect("option is in the direction span"), *port)
        }).collect()
    }).collect();
    let mut layers = Vec::with_capacity(blocks.len() + 1);
    let mut base = vec![false; size];
    base[0] = true;
    layers.push(base);
    for ports in options.iter().rev() {
        let mut values: Vec<_> = layers.last().unwrap().iter().map(|&bit| i128::from(bit)).collect();
        walsh(&mut values, ledger);
        for (character, value) in values.iter_mut().enumerate() {
            let sum: i128 = ports.iter().map(|&(option, _)| {
                if (character & option).count_ones() % 2 == 0 { 1 } else { -1 }
            }).sum();
            *value *= sum;
            ledger.fourier_cells += 1;
        }
        walsh(&mut values, ledger);
        layers.push(values.into_iter().map(|value| {
            debug_assert!(value >= 0 && value <= 3 * size as i128 && value % size as i128 == 0);
            value != 0
        }).collect());
    }
    if !layers[blocks.len()][demand] {
        return Terminal::Exact(None);
    }
    let mut witness = Vec::with_capacity(blocks.len());
    for (i, (block, ports)) in blocks.iter().zip(options).enumerate() {
        let (option, port) = ports.into_iter().find(|&(option, _)| {
            layers[blocks.len() - i - 1][demand ^ option]
        }).expect("nonzero convolution has an original port lift");
        witness.push((block.clause, port));
        demand ^= option;
    }
    debug_assert_eq!(demand, 0);
    Terminal::Exact(Some(witness))
}

enum Work {
    Ready(Witness),
    Product { children: std::vec::IntoIter<State>, combined: Witness },
    Binary(std::array::IntoIter<State, 2>),
    Branch { blocks: Vec<Block>, target: Syndrome, clause: usize,
        choices: std::vec::IntoIter<(Syndrome, usize)>, previous_port: usize },
}

impl Work {
    fn advance(&mut self, answer: Option<Option<Witness>>) -> std::ops::ControlFlow<Option<Witness>, State> {
        use std::ops::ControlFlow::{Break, Continue};
        match self {
            Self::Ready(witness) => Break(Some(std::mem::take(witness))),
            Self::Product { children, combined } => {
                match answer {
                    Some(None) => return Break(None),
                    Some(Some(witness)) => combined.extend(witness),
                    None => {}
                }
                match children.next() {
                    Some(state) => Continue(state),
                    None => Break(Some(std::mem::take(combined))),
                }
            }
            Self::Binary(children) => {
                if let Some(Some(witness)) = answer {
                    return Break(Some(witness));
                }
                match children.next() {
                    Some(state) => Continue(state),
                    None => Break(None),
                }
            }
            Self::Branch { blocks, target, clause, choices, previous_port } => {
                if let Some(Some(mut witness)) = answer {
                    witness.push((*clause, *previous_port));
                    return Break(Some(witness));
                }
                match choices.next() {
                    Some((value, port)) => {
                        *previous_port = port;
                        Continue((blocks.clone(), target.sum(&value)))
                    }
                    None => Break(None),
                }
            }
        }
    }
}

struct Frame {
    state: State,
    lifts: Vec<Lift>,
    work: Work,
}

struct MorpherStream {
    width: usize,
    cache_capacity: usize,
    cache: BTreeMap<State, Option<Witness>>,
    policy: Policy,
    calls_left: Option<usize>,
    ledger: Ledger,
}

#[derive(Debug)]
struct ClockExpired;

impl MorpherStream {
    fn new(width: usize, clauses: usize, policy: Policy, calls_left: Option<usize>) -> Self {
        Self { width, cache_capacity: clauses + 1, cache: BTreeMap::new(),
            policy, calls_left, ledger: Ledger::default() }
    }

    fn solve(&mut self, state: State) -> Result<Option<Witness>, ClockExpired> {
        let mut frames: Vec<Frame> = Vec::new();
        let mut child = Some(state);
        let mut answer = None;
        loop {
            if let Some(state) = child.take() {
                if let Some(left) = &mut self.calls_left {
                    *left = left.checked_sub(1).ok_or(ClockExpired)?;
                }
                self.ledger.demands += 1;
                if let Some(cached) = self.cache.get(&state) {
                    self.ledger.hits += 1;
                    answer = Some(cached.clone());
                } else if let Some((lifts, work)) = self.compensate(&state) {
                    frames.push(Frame { state, lifts, work });
                } else {
                    self.remember(state, None);
                    answer = Some(None);
                }
            }
            let Some(frame) = frames.last_mut() else {
                return Ok(answer.expect("a completed root call has an outcome"));
            };
            match frame.work.advance(answer.take()) {
                std::ops::ControlFlow::Continue(state) => {
                    self.ledger.branch_children +=
                        u128::from(matches!(frame.work, Work::Branch { .. } | Work::Binary(_)));
                    child = Some(state);
                }
                std::ops::ControlFlow::Break(witness) => {
                    let frame = frames.pop().unwrap();
                    if witness.is_some() {
                        self.ledger.lifts += frame.lifts.len() as u128;
                    }
                    let result = witness.map(|witness| restore(&frame.state, frame.lifts, witness));
                    self.remember(frame.state, result.clone());
                    answer = Some(result);
                }
            }
        }
    }

    fn remember(&mut self, state: State, result: Option<Witness>) {
        if self.cache.len() == self.cache_capacity {
            self.cache.pop_first();
        }
        self.cache.insert(state, result);
    }

    fn compensate(&mut self, (original, target): &State) -> Option<(Vec<Lift>, Work)> {
        let mut blocks = original.clone();
        let mut remaining = target.clone();
        let mut offset = Syndrome::zero(self.width);
        let mut span = Span::new(self.width);
        let mut lifts = Vec::new();
        let originals: BTreeMap<_, _> = original.iter().map(|b| (b.clause, b)).collect();
        let raw = |clause, port| -> &Syndrome {
            &originals[&clause].options.iter().find(|(_, id)| *id == port).unwrap().0
        };

        let work = loop {
            let mut singleton_or_line = None;
            let mut planes = BTreeMap::new();
            let mut pair = None;
            for (i, block) in blocks.iter().enumerate() {
                if block.options.len() < 3 {
                    singleton_or_line = Some(i);
                    break;
                }
                // A binary plane has precisely these three nonzero directions.
                let mut directions: Vec<_> = block.directions().collect();
                directions.push(directions[0].sum(&directions[1]));
                directions.sort_unstable();
                if let Some(j) = planes.insert(directions, i) {
                    pair = Some((j, i));
                    break;
                }
            }
            if singleton_or_line.is_some() || pair.is_some() {
                self.ledger.absorption += 1;
                let absorbed = if let Some(i) = singleton_or_line {
                    vec![blocks.remove(i)]
                } else {
                    let (i, j) = pair.unwrap();
                    let right = blocks.remove(j);
                    vec![blocks.remove(i), right]
                };
                let head = &absorbed[0];
                let mut choices = Vec::new();
                for &(_, left) in &head.options {
                    let left_value = raw(head.clause, left);
                    if let Some(right) = absorbed.get(1) {
                        for &(_, port) in &right.options {
                            choices.push((left_value.sum(raw(right.clause, port)),
                                vec![(head.clause, left), (right.clause, port)]));
                        }
                    } else {
                        choices.push((left_value.clone(), vec![(head.clause, left)]));
                    }
                }
                let base = choices[0].0.clone();
                lifts.push(Lift { span: span.clone(), offset: offset.clone(), options: choices });
                offset.add(&base);
                for block in &absorbed {
                    remaining.add(block.offset());
                }

                let mut step = Span::new(self.width);
                for direction in head.directions() {
                    step.insert(direction.clone());
                    span.insert(direction);
                }
                remaining = step.reduce(remaining);
                for block in &mut blocks {
                    for (value, _) in &mut block.options {
                        *value = step.reduce(std::mem::replace(value, Syndrome::zero(0)));
                    }
                    block.options.sort_unstable();
                    block.options.dedup_by(|a, b| a.0 == b.0);
                }
                continue;
            }

            if blocks.is_empty() {
                break remaining.is_zero().then(|| Work::Ready(Vec::new()))?;
            }

            let before = blocks.iter().map(|b| b.options.len()).sum::<usize>();
            self.ledger.hull_passes += 1;
            if !prune(&mut blocks, &remaining, self.width) {
                return None;
            }
            if blocks.iter().map(|b| b.options.len()).sum::<usize>() < before {
                continue;
            }
            let groups = rank_groups(&blocks, &remaining, self.width)?;
            if groups.len() > 1 {
                self.ledger.rank_splits += 1;
                break Work::Product { children: groups.into_iter(), combined: Vec::new() };
            }
            self.ledger.phase_passes += 1;
            let pair_probes = matches!(self.policy, Policy::Probe).then_some(&mut self.ledger);
            if let Some(repaired) = phase_xor(&mut blocks, &remaining, self.width, pair_probes)? {
                break Work::Ready(repaired);
            }
            if blocks.iter().map(|b| b.options.len()).sum::<usize>() < before {
                continue;
            }
            self.ledger.phase_plateaus += 1;
            if matches!(self.policy, Policy::Binary | Policy::Probe) {
                self.ledger.forks += 1;
                let mut singleton = blocks.clone();
                singleton[0].options.truncate(1);
                blocks[0].options.remove(0);
                break Work::Binary([(singleton, remaining.clone()), (blocks, remaining)].into_iter());
            }
            let cap = (blocks.len() + 1).saturating_pow(2);
            if matches!(self.policy, Policy::DualFirst) {
                if let Terminal::Exact(answer) =
                    fourier_support(&blocks, &remaining, self.width, cap.saturating_mul(4), &mut self.ledger)
                {
                    break Work::Ready(answer?);
                }
            }
            if !matches!(self.policy, Policy::Baseline) {
                if let Terminal::Exact(answer) =
                    trellis(&blocks, &remaining, self.width, cap, &mut self.ledger)
                {
                    break Work::Ready(answer?);
                }
                if matches!(self.policy, Policy::Adaptive) {
                    if let Terminal::Exact(answer) =
                        fourier_support(&blocks, &remaining, self.width, cap.saturating_mul(4), &mut self.ledger)
                    {
                        break Work::Ready(answer?);
                    }
                }
                blocks.reverse();
                if let Terminal::Exact(answer) =
                    trellis(&blocks, &remaining, self.width, cap, &mut self.ledger)
                {
                    break Work::Ready(answer?);
                }
                blocks.reverse();
            }
            self.ledger.forks += 1;
            let pivot = blocks.remove(0);
            break Work::Branch { blocks, target: remaining, clause: pivot.clause,
                choices: pivot.options.into_iter(), previous_port: 0 };
        };
        Some((lifts, work))
    }
}

fn restore((original, target): &State, lifts: Vec<Lift>, mut witness: Witness) -> Witness {
    let originals: BTreeMap<_, _> = original.iter().map(|block| (block.clause, block)).collect();
    let mut missing = target.clone();
    for &(clause, port) in &witness {
        let (value, _) = originals[&clause].options.iter().find(|(_, id)| *id == port).unwrap();
        missing.add(value);
    }
    for lift in lifts.into_iter().rev() {
        let (value, choices) = lift.options.into_iter().find(|(value, _)| {
            lift.span.reduce(missing.sum(value).sum(&lift.offset)).is_zero()
        }).expect("a full affine image supplies a reverse lift");
        missing.add(&value);
        witness.extend(choices);
    }
    debug_assert!(missing.is_zero());
    witness
}

/// Compile the local affine-quadratic 0x16 indicator through the implicit Gram kernel once.
fn exact_one_ports() -> Result<Vec<usize>, Error> {
    let support = AffineSpace::from_equations(3, &[(7, true)])?.unwrap();
    let plain = Component { support, phase: QuadraticPhase::new(3)?, numerator: 1 };
    let mut negative_phase = plain.clone();
    negative_phase.phase.add_product(1, false, 2, false)?;
    let indicator = [plain, negative_phase];
    let mut ports = Vec::new();
    for point in 0u128..8 {
        let equations: Vec<_> = (0..3).map(|i| (1 << i, point & (1 << i) != 0)).collect();
        let window = AffineSpace::from_equations(3, &equations)?.unwrap();
        if gram_norm(&pin(&indicator, &window)?)? > 0 {
            ports.push(point.trailing_zeros() as usize);
        }
    }
    Ok(ports)
}

#[derive(Debug)]
enum Answer {
    Sat(BTreeMap<String, bool>),
    Unsat,
    Unknown,
}

/// Variables are named by the input strings, so identifiers need not fit in a machine word.
fn reconstruct(
    clauses: &[[&str; 3]], policy: Policy, limit: Option<usize>,
) -> Result<(Answer, Ledger), Error> {
    let ports = exact_one_ports()?;
    let occurrences = 3 * clauses.len();
    let mut first = BTreeMap::new();
    let mut equalities = Vec::new();
    for (i, variable) in clauses.iter().flatten().enumerate() {
        let j = *first.entry(*variable).or_insert(i);
        if j != i {
            equalities.push((i, j));
        }
    }
    let width = equalities.len();
    let mut columns = vec![Syndrome::zero(width); occurrences];
    for (row, (i, j)) in equalities.into_iter().enumerate() {
        columns[i].set(row);
        columns[j].set(row);
    }
    let blocks = columns.chunks_exact(3).enumerate().map(|(clause, port_columns)| {
        let mut options = ports.iter().map(|&port| (port_columns[port].clone(), port)).collect::<Options>();
        options.sort_unstable();
        options.dedup_by(|a, b| a.0 == b.0);
        Block { clause, options }
    }).collect();
    let mut stream = MorpherStream::new(width, clauses.len(), policy, limit);
    let witness = match stream.solve((blocks, Syndrome::zero(width))) {
        Err(ClockExpired) => return Ok((Answer::Unknown, stream.ledger)),
        Ok(None) => return Ok((Answer::Unsat, stream.ledger)),
        Ok(Some(witness)) => witness,
    };
    let mut values = vec![false; occurrences];
    for (clause, port) in witness {
        values[3 * clause + port] = true;
    }
    let result: BTreeMap<_, _> = first.into_iter().map(|(name, i)| (name.to_owned(), values[i])).collect();
    for clause in clauses {
        stream.ledger.verification_clauses += 1;
        if clause.iter().filter(|&&name| result[name]).count() != 1 {
            return Err(Error::InvalidWitness);
        }
    }
    Ok((Answer::Sat(result), stream.ledger))
}

fn demonstrate() -> Result<(), Error> {
    // The numerator 1 - (-1)^(x_0 x_1) has support only at (1, 1).
    let plain = Component {
        support: AffineSpace::full(2)?,
        phase: QuadraticPhase::new(2)?,
        numerator: 1,
    };
    let mut quadratic = plain.clone();
    quadratic.phase.add_product(1, false, 2, false)?;
    quadratic.numerator = -1;
    assert_eq!(gram_norm(&[plain.clone(), quadratic.clone()])?, 4);
    assert_eq!(first_witness(vec![plain.clone(), quadratic.clone()])?, Some(3));

    let negative = Component { numerator: -1, ..plain.clone() };
    assert_eq!(first_witness(vec![plain.clone(), negative])?, None);
    let square = quadratic.product(&quadratic)?.expect("same nonempty support");
    assert_eq!(gram_norm(&[square])?, 4);

    // Summing (-1)^(xy) over y gives 2 at x = 0 and zero at x = 1.
    let marginal = quadratic.sum_internal(1)?.expect("nonzero marginal");
    assert_eq!(marginal.support.equations(), &[(1, false)]);
    assert_eq!(marginal.numerator, -2);

    // A shifted fibre x + z = 1 leaves the phase (-1)^(1 + x) after summing out z.
    let mut shifted = plain.clone();
    shifted.support = AffineSpace::from_equations(2, &[(3, true)])?.unwrap();
    shifted.phase.add_linear(2, false)?;
    let marginal = shifted.sum_internal(1)?.expect("one point per fibre");
    assert_eq!(marginal.numerator, 1);
    assert!(marginal.phase.evaluate(0)?);
    assert!(!marginal.phase.evaluate(1)?);

    let scalar = quadratic.sum_internal(0)?.expect("nonzero Gauss sum");
    assert_eq!(scalar.numerator, -2);
    assert!(!scalar.phase.evaluate(0)?);

    let mut paired = Component {
        support: AffineSpace::full(3)?,
        phase: QuadraticPhase::new(3)?,
        numerator: 1,
    };
    paired.phase.add_product(2, false, 4, false)?;
    paired.phase.add_product(1, false, 2, false)?;
    paired.phase.add_product(1, false, 4, false)?;
    let constant = Component { phase: QuadraticPhase::new(3)?, ..paired.clone() };
    let marginal = contract(&[constant], &[paired], 1)?;
    assert_eq!(marginal.len(), 1);
    assert_eq!(marginal[0].numerator, 2);
    assert!(!marginal[0].phase.evaluate(0)?);
    assert!(marginal[0].phase.evaluate(1)?);

    // The local 0x16 indicator has three witnesses, with 001 first in coordinate order.
    let mut exact_one = Vec::new();
    for coordinate in 0..3 {
        let equations: Vec<_> = (0..3).map(|i| (1u128 << i, i == coordinate)).collect();
        exact_one.push(Component {
            support: AffineSpace::from_equations(3, &equations)?.unwrap(),
            phase: QuadraticPhase::new(3)?,
            numerator: 1,
        });
    }
    assert_eq!(gram_norm(&exact_one)?, 3);
    assert_eq!(first_witness(exact_one)?, Some(4));
    Ok(())
}

fn run() -> Result<(), Box<dyn std::error::Error>> {
    let mut args = std::env::args().skip(1);
    match args.next().as_deref() {
        None => demonstrate()?,
        Some("--hypergraph-audit") => {
            if args.next().is_some() {
                return Err("usage: quantum_morpher --hypergraph-audit".into());
            }
            graph_stream::audit_boundaries()?;
        }
        Some("--attack") => {
            let samples = args.next().map(|value| value.parse()).transpose()?.unwrap_or(1024);
            if args.next().is_some() {
                return Err("usage: quantum_morpher --attack [samples]".into());
            }
            proof_evidence::attack(samples)?;
        }
        Some(mode @ ("--exact-one" | "--graph-stream")) => {
            let mut policy = Policy::Adaptive;
            let mut limit = None;
            let mut stats = false;
            let mut order = graph_stream::Order::default();
            let mut depth = 0;
            let mut copy = None;
            let mut previous = BTreeMap::new();
            while let Some(flag) = args.next() {
                if mode == "--graph-stream" && !matches!(flag.as_str(), "--stats" | "--arrival-order" | "--fields" | "--refine" | "--copy" | "--repair-from") {
                    return Err(format!("unknown graph-stream option {flag}").into());
                }
                match flag.as_str() {
                    "--baseline" => policy = Policy::Baseline,
                    "--dual-first" => policy = Policy::DualFirst,
                    "--binary" => policy = Policy::Binary,
                    "--probe" => policy = Policy::Probe,
                    "--stats" => stats = true,
                    "--arrival-order" if mode == "--graph-stream" => order = graph_stream::Order::Arrival,
                    "--fields" if mode == "--graph-stream" => order = graph_stream::Order::Fields,
                    "--refine" if mode == "--graph-stream" => depth = args.next().ok_or("missing depth")?.parse()?,
                    "--copy" if mode == "--graph-stream" => {
                        copy = Some((args.next().ok_or("missing copy variable")?, args.next().ok_or("missing copy address")?));
                    }
                    "--repair-from" if mode == "--graph-stream" => {
                        let source = std::fs::read_to_string(args.next().ok_or("missing witness path")?)?;
                        let mut lines = source.lines();
                        if lines.next() != Some("SAT") {
                            return Err("witness must begin with SAT".into());
                        }
                        for line in lines {
                            let fields: Vec<_> = line.split_whitespace().collect();
                            let (name, bit) = match fields.as_slice() {
                                [name, "0"] => (*name, false),
                                [name, "1"] => (*name, true),
                                _ => return Err("expected witness variable and bit".into()),
                            };
                            if previous.insert(name.to_owned(), bit).is_some() {
                                return Err("duplicate witness variable".into());
                            }
                        }
                    }
                    "--demands" => limit = Some(args.next().ok_or("missing demand limit")?.parse()?),
                    _ => return Err(format!("unknown option {flag}").into()),
                }
            }
            use std::io::Read;
            let mut input = String::new();
            std::io::stdin().read_to_string(&mut input)?;
            let clauses = input.lines().filter(|line| !line.trim().is_empty())
                .map(|line| {
                    let variables: Vec<_> = line.split_whitespace().collect();
                    <[&str; 3]>::try_from(variables).map_err(|_| "expected three variable names per line")
                }).collect::<Result<Vec<_>, _>>()?;
            if let Some((name, address)) = &copy {
                if !graph_stream::valid_address(depth, address)
                    || !clauses.iter().any(|ports| ports.contains(&name.as_str()))
                {
                    return Err("copy requires a known variable and a binary address of refinement depth".into());
                }
            }
            let answer = if mode == "--graph-stream" {
                graph_stream::repair(&clauses, order, stats, depth, &previous)?
            } else {
                let (answer, ledger) = reconstruct(&clauses, policy, limit)?;
                if stats {
                    eprintln!("{ledger:?}");
                }
                answer
            };
            match answer {
                Answer::Sat(witness) => {
                    if let Some((name, address)) = copy {
                        eprintln!("copy {name} {address} {}", u8::from(witness[&name]));
                    }
                    println!("SAT");
                    for (variable, bit) in witness {
                        println!("{variable} {}", u8::from(bit));
                    }
                }
                Answer::Unsat => println!("UNSAT"),
                Answer::Unknown => println!("UNKNOWN"),
            }
        }
        _ => return Err("usage: quantum_morpher [--graph-stream [--stats] [--arrival-order|--fields] [--refine N] [--copy VARIABLE ADDRESS] [--repair-from WITNESS] | --exact-one [--stats] [--baseline|--dual-first|--binary|--probe] [--demands N] | --attack [samples] | --hypergraph-audit]".into()),
    }
    Ok(())
}

impl std::error::Error for Error {}

fn main() {
    if let Err(error) = run() {
        eprintln!("{error}");
        std::process::exit(1);
    }
}

#[cfg(test)]
mod stream_tests {
    use super::*;

    #[test]
    fn shared_affine_basis_rejects_an_incompatible_port() {
        let mut blocks: Vec<_> = (0..2).map(|clause| Block {
            clause,
            options: (0..3).map(|port| (Syndrome::zero(0), port)).collect(),
        }).collect();
        let mut ledger = Ledger::default();
        // The second symbol equals the first XOR 3. Port 0 needs the forbidden symbol 3.
        reject_one_port(&mut blocks, &[0, 3], &[vec![1, 1], vec![2, 2]], &mut ledger);
        assert_eq!(ledger.probe_rejections, 1);
        assert_eq!(blocks[0].options.iter().map(|(_, port)| *port).collect::<Vec<_>>(), [1, 2]);
    }

    #[test]
    fn terminal_operators_keep_a_section_and_expire_safely() {
        let bits = |value| Syndrome(BitVector::from_words(4, vec![value]).unwrap());
        let block = |clause, base| Block {
            clause,
            options: [(0, 0), (base, 1), (base * 2, 2)]
                .into_iter().map(|(value, port)| (bits(value), port)).collect(),
        };
        let blocks = vec![block(0, 1), block(1, 4), block(2, 1), block(3, 4)];
        let target = bits(15);
        let mut ledger = Ledger::default();
        assert!(matches!(trellis(&blocks, &target, 4, 2, &mut ledger), Terminal::Decline));
        for result in [trellis(&blocks, &target, 4, 16, &mut ledger),
                       fourier_support(&blocks, &target, 4, 16, &mut ledger)] {
            let Terminal::Exact(Some(witness)) = result else { panic!("expected a witness") };
            assert_eq!(witness.len(), 4);
            assert_eq!(witness.iter().fold(bits(0), |sum, &(clause, port)| {
                sum.sum(&blocks[clause].options[port].0)
            }), target);
        }
        let state = (blocks, target);
        let mut stream = MorpherStream::new(4, 4, Policy::Adaptive, Some(0));
        assert!(stream.solve(state).is_err());
    }

    #[test]
    fn quotient_lifts_match_explicit_small_syndrome() {
        let cases: &[&[&[u64]]] = &[
            &[&[1, 2, 3], &[4, 5, 6], &[2, 6], &[7, 9, 15]],
            &[&[0, 1, 2], &[0, 4, 8], &[3, 5, 10], &[1, 7, 12]],
            &[&[0, 1, 2], &[0, 4, 8]],
        ];
        for tables in cases {
            let blocks = tables.iter().enumerate().map(|(clause, table)| Block {
                clause,
                options: table.iter().enumerate()
                    .map(|(port, &value)| (Syndrome(BitVector::from_words(4, vec![value]).unwrap()), port)).collect(),
            }).collect::<Vec<_>>();
            let sums = tables.iter().fold(vec![0], |sums, table| {
                sums.into_iter().flat_map(|sum| table.iter().map(move |value| sum ^ value)).collect()
            });
            for policy in [Policy::Adaptive, Policy::Binary, Policy::Probe] {
                let mut stream = MorpherStream::new(4, blocks.len(), policy, None);
                for target in 0..16 {
                    let state = (blocks.clone(), Syndrome(BitVector::from_words(4, vec![target]).unwrap()));
                    let witness = stream.solve(state.clone()).unwrap();
                    assert_eq!(stream.solve(state).unwrap(), witness);
                    assert_eq!(witness.is_some(), sums.contains(&target));
                    if let Some(mut selection) = witness {
                        selection.sort_unstable();
                        assert_eq!(selection.iter().map(|&(i, _)| i).collect::<Vec<_>>(),
                            (0..tables.len()).collect::<Vec<_>>());
                        assert_eq!(selection.iter().fold(0, |sum, &(clause, port)| sum ^ tables[clause][port]), target);
                    }
                }
            }
        }
    }

    #[test]
    fn original_witness_across_machine_words() {
        let names: Vec<_> = (0..140).map(|i| format!("v{i}")).collect();
        let clauses: Vec<_> = names.iter().map(|name| ["shared", name.as_str(), name.as_str()]).collect();
        let (Answer::Sat(witness), _) = reconstruct(&clauses, Policy::Adaptive, None).unwrap()
        else { panic!("expected SAT") };
        assert!(witness["shared"]);
        assert!(names.iter().all(|name| !witness[name]));
        assert!(matches!(reconstruct(&[["x", "x", "x"]], Policy::Adaptive, None).unwrap().0, Answer::Unsat));
        assert!(matches!(reconstruct(&[], Policy::Adaptive, None).unwrap().0,
            Answer::Sat(witness) if witness.is_empty()));
    }
}
