# Context quotient experiment — V0.1

**Status:** Implemented, uncompiled and unbenchmarked. Generic public mathematical model; does not publish private research.

For a preceding byte suffix h=(h_0,...,h_(k-1)), newest first, define the relative context Q(h)=(h_1 XOR h_0,...,h_(k-1) XOR h_0). The current residual is e=x XOR h_0. For every fixed offset a, Q(h XOR a)=Q(h); conversely Q(h)=Q(g) implies g=h XOR a for a=h_0 XOR g_0. Thus Q exactly identifies the orbits of simultaneous XOR translation. This is an elementary identity, not a proof of equality of real conditional text distributions. The statistical pooling hypothesis is tested separately.

Two online prefix models use suffix orders 3 and 8. They store counts conditioned on Q(h) and the already decoded residual-bit prefix. Each table uses 65536 bounded slots and checks its complete packed key before using a count. Collisions evict a state; they never merge unequal states. Missing high-order estimates back off to the short-order estimate, then to the existing residual-CMIX model. A context-dependent gate mixes the three predictions with separate posterior weights for 8 prior-byte classes and 8 bit positions. The class partition, table size, and reset frequency are initial engineering choices. The model learns only from the decoded history and needs no separately transmitted training corpus.

The old codec IDs retain their old prediction paths; new IDs select the context extension. Use cmix-ablation with the same profile to compare original CMIX, residual CMIX and context CMIX. Test payload and complete framed sizes, not just model-state counts. A useful result is improved measured coding length, not merely fewer stored states. The floating-point baseline may impose platform determinism requirements; cross-platform compatibility is not established.

```sh
cargo run --release -- cmix-ablation input.bin tiny 100000000
cargo test --release -- cmix_residual --test-threads=1
```

Open: calibrated posterior weights, exact model-state equivalence under future updates, stronger contexts, measured state eviction rate, and measured coding gain. The grammar experiment and internal model experiment can also be combined, but their interaction must be measured, not assumed.
