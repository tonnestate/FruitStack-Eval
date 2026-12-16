/// Virtual lexicographic blow-up of a local primal clique. A fibre shares
/// the signal of its representative by the explicit equality lift.
pub(super) struct BlowUp<'a> {
    representatives: &'a [usize],
    depth: usize,
}

impl<'a> BlowUp<'a> {
    pub(super) fn new(representatives: &'a [usize], depth: usize) -> Self {
        Self { representatives, depth }
    }

    pub(super) fn representatives(&self) -> &'a [usize] {
        self.representatives
    }

    pub(super) fn depth(&self) -> usize {
        self.depth
    }
}

pub(crate) fn valid_address(depth: usize, address: &str) -> bool {
    address.len() == depth && address.bytes().all(|bit| matches!(bit, b'0' | b'1'))
}
