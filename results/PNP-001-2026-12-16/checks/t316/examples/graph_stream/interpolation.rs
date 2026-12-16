#[derive(Clone, Copy)]
pub(super) struct RgbExtension {
    inputs: [usize; 2],
    output: usize,
}

pub(super) fn extend(a: bool, b: bool) -> Option<bool> {
    if a && b {
        None
    } else {
        Some(!(a || b))
    }
}

impl RgbExtension {
    pub(super) fn new(ports: [usize; 3], output_port: usize) -> Self {
        Self {
            inputs: [ports[(output_port + 1) % 3], ports[(output_port + 2) % 3]],
            output: ports[output_port],
        }
    }

    pub(super) fn allows(self, bits: usize) -> bool {
        let bit = |p| bits & (1usize << p) != 0;
        let [a, b] = self.inputs.map(bit);
        extend(a, b) == Some(bit(self.output))
    }
}
