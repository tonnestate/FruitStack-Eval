# GF(3) extension of QICE — V0.1

Status: implemented, not compiled or benchmarked. Standard ternary algebra implemented independently. RustedDuck's private GF3 reachability solver was inspected; it was not copied and solves a different problem. No assembler.

A ternary digit has three states, with information capacity log2(3) bits. Five trits fit in one byte (243 possible states); 64 trits fit in 13 bytes. Re-encoding arbitrary bytes as six trits alone does not save storage.

## Combined candidate family

The QIC3 stage retains all QIC1 candidates (GF2, adaptive bitmap, Walsh phase/residual, Kronecker) and adds six modes:
- 9/10: binary bitmap matrix interpreted over GF3, direct/affine rank factorization.
- 11/12: base-three byte representation with 48 active trit rows, direct/affine rank factorization.
- 13/14: Kronecker-reshuffled binary matrix over GF3, direct/affine rank factorization.

Trit words use two disjoint u64 masks in memory. All 64 coordinates are added in parallel using Boolean register operations; negation interchanges the masks. Gaussian elimination normalizes each nonzero pivot to one and retains the exact coefficients. Each candidate's reconstruction identity is verified. Serialized factors use constants, 5-trit packing or adaptive bitmap planes, whichever is smallest. QIC3 chooses the smallest complete record, including the original QIC1 record; a full decode verifies the selected record. The original QIC1 format remains unchanged.

GF2 and GF3 ranks are not interchangeable. For example J-I of order 4 is invertible over GF2 (rank 4) and has rank 3 over GF3 (its all-ones vector is in the kernel). Conversely, other matrices favor GF2. With general packed 64-trit vectors a rank-r record costs at most 2+28r bytes (affine anchor extra); specialized bitmap and constant operands may reduce this. GF3 rank savings must exceed its representation cost to win. QIC3 is never larger than QIC1 as a stage payload on successful encoding; downstream compressed archive and decoder costs are separate.

## Qualification

```sh
cargo test --release -- gf3_bitmap --test-threads=1
cargo run --release -- gf3-ablation input.bin 100000000
cargo run --release -- qice-ablation input.bin zoo-cmix-tiny,zoo-ppmd8,zoo-zpaq,zoo-bsc 100000000
```

Tests cover field laws, the differing field ranks, every byte value, explicit reconstruction in all six new modes, malformed trit packing and selection against QIC1. These are authored tests, not executed results. Mode histograms record actual selections. Full enwik9 throughput and compression are unknown; the bounded tile discovery can still be expensive. Global maps and native generation remain open. No project-wide reconstruction contract is imposed.
