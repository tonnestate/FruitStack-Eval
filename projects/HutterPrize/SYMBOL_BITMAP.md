# Numeric symbol maps and bitmap representation — V0.1

Status: implemented, uncompiled and unbenchmarked. No assembler code; no private source.

A nibble has 16 values. It cannot represent all 26 English letters individually without additional context, but frequent symbols can occupy four bits and the remaining symbols can be encoded in separate streams. This experiment chooses a global frequency-ranked map of input bytes (not Unicode characters or words).

- nibble-escape: 15 common byte IDs and escape 15 followed by two raw nibbles. With common-byte coverage p, the ideal packed stream before metadata is 4p+12(1-p)=12-8p bits per input byte. It beats eight bits if p>0.5.
- nibble-bitmap: 16 common IDs packed two per byte, a bitmap of exception positions and an independent raw exception lane. With uncompressed bitmap, cost is 1+4p+8(1-p)=9-4p bits per input byte. It beats eight bits if p>0.25, before metadata. Adaptive bitmap modes can reduce mask cost further.
- rank-bitplanes: globally ranked IDs, ceil(log2 alphabet size) binary planes, stored in separate contiguous lanes. For each block of 65536 positions, choose the shortest of constant zero/one, dense, sparse minority positions with integer gaps, or run lengths. This is a local exact size comparison among the supported representations, not a global optimum after a downstream codec.

The inverse map is stored once. Header, map, bitmap records, packed nibbles and raw operands are counted. The layout exposes small integer operations and sequential memory accesses for future native decoders. Maps are dense arrays, not pointer-rich runtime dictionaries. The current implementation is Rust and operates on in-memory input. No claim is made about achieved text compression or enwik9 performance. The output cap is checked after constructing lanes, so it is not an allocation bound.

Run from chain-lab:
```sh
cargo run --release -- bitmap-ablation input.bin zoo-cmix-tiny,zoo-ppmd8,zoo-zpaq,zoo-bsc 100000000
cargo test --release -- symbol_bitmap --test-threads=1
```
The command reports observed top-15/top-16 coverage, theoretical unframed bit costs and measured framed archive sizes when executed. Existing codec inverse tests are experimental controls, not a definition of the wider research objective. A global multi-byte phrase/grammar map, adaptive alphabet partitions and native extraction remain open. No measurements have yet been run.
