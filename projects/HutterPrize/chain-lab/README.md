# Chain Lab

Standalone Rust experimental integration under HutterPrize. The project's eventual research objective is not defined by this module. The current imported codecs are existing reversible algorithms; their inverse is exercised to validate the adapters.

## Upstream reuse
Pinned Cargo source dependencies, not a physical copy of every upstream file. No GPU crate or GPU feature is selected.
- compression-zoo commit dcd6a9f2e30b225cb6fb7afb9c137f5a413576af (cmix-rs-orchestrator): CMIX tiny and medium, libbsc (BWT/LZP/QLFC), ZPAQ, PPMd8 from sevenz-rs. The selected CMIX profile is encoded by its stage name. ZPAQ uses method 1; PPMd8 uses order 6 and 1 MiB memory.
- compcol commit 4c6d887b1b59bfa33ed1f5c4ccddad6094cddbee: standalone BWT, MTF, RLE, delta, Huffman, range coding, LZ-family and other paired codecs. Runtime names are obtained from its factory. Decoder-only algorithms are not deliberately enabled as candidates.
- The other previously identified repositories (RePair/MR-RePair/RLZ-RePair, constriction, OxiArc, etc.) are not integrated in this first commit.

Upstream licenses remain applicable. compcol MIT; bsc Apache-2.0; ZPAQ upstream public domain with wrapper notices; sevenz has mixed LGPL/public-domain source despite its Cargo manifest; CMIX GPL-3.0-or-later. Review exact component notices and satisfy redistribution obligations before distributing linked binaries. No RustedDuck proprietary source included.

## Use
```sh
cargo run --release -- list
cargo run --release -- encode input.bin output.hcl bwt,mtf,rle,huffman 100000000
cargo run --release -- decode output.hcl restored.bin 100000000
cargo run --release -- search input.bin bwt,mtf,rle,huffman 4 340 100000000
cargo test --release -- --test-threads=1
```

A chain can repeat algorithms. Decode reverses their order. The frame carries codec identifiers and each stage's lengths; the reported candidate size includes this frame, but not executable bytes. All intermediate stages, including expansions, remain eligible up to the caller's explicit stage cap. Search is deterministic depth-first with a caller-provided attempt budget; budget-limited results are not a global optimum. Individual inverse failures are recorded, not silently counted as valid. No claim of optimal compression, Hutter eligibility, or performance is made.

Local research inputs and archives only: the stage cap bounds output in several adapters but does not bound every upstream internal allocation or CPU cost, and the frame has no cryptographic integrity check. Do not feed untrusted archives. All inputs and intermediate buffers are in memory. The dependency revisions and APIs were inspected remotely; compilation and tests have not been run in the current environment (Rust toolchain and network unavailable). No CI added.

## Fingerprint-driven pair experiments
See [COMPRESSION_FINGERPRINT.md](../COMPRESSION_FINGERPRINT.md). The CLI provides `fingerprint INPUT` and `probe-pairs INPUT FIRST COMMA_CANDIDATES BUDGET CAP`. Scores only prioritize experiments; no algorithm is eliminated. Compilation and own measurements remain pending.

## CMIX internal predictor experiment
See [CMIX_RESIDUAL_EXPERIMENT.md](../CMIX_RESIDUAL_EXPERIMENT.md). The new stages `zoo-cmix-residual-tiny` and `zoo-cmix-residual-medium` use two generic adaptive residual experts in addition to CMIX. Run `cargo run --release -- cmix-ablation input.bin tiny 100000000` for direct comparison. Not yet compiled or benchmarked.

## Recursive grammar experiment
See [RECURSIVE_GRAMMAR.md](../RECURSIVE_GRAMMAR.md). Run `cargo run --release -- grammar-ablation input.bin zoo-cmix-tiny,zoo-ppmd8,zoo-zpaq,zoo-bsc 100000000` to compare each codec alone against a separated-lane grammar followed by that codec. Not compiled or benchmarked yet.

## Context quotient experiment
See [CMIX_CONTEXT_QUOTIENT.md](../CMIX_CONTEXT_QUOTIENT.md). The new context variants use exact XOR-normalized suffix keys, bounded context tables and per-class gates. The CMIX ablation now compares three predictors under the same profile.

## Half-byte and bitmap representation
See [SYMBOL_BITMAP.md](../SYMBOL_BITMAP.md). New stages: nibble-escape, nibble-bitmap, rank-bitplanes. The bitmap-ablation command compares these representations with existing codecs. Not yet compiled or benchmarked.

## GF(2) bitmap compiler
See [GF2_BITMAP_COMPILER.md](../GF2_BITMAP_COMPILER.md). The `gf2-bitmap` stage chooses exact linear/affine factors, adaptive bitmap rows, or raw data per tile. The `gf2-ablation INPUT CAP` command reports rank distributions and representation sizes. `bitmap-ablation` includes GF2. No compilation or measurements yet.

## QICE combined bitmap compiler
See [QICE.md](../QICE.md). The qice stage combines existing GF2, Walsh phase/residual, previous-row prediction and Kronecker factors. Run `cargo run --release -- qice-ablation input.bin zoo-cmix-tiny,zoo-ppmd8,zoo-zpaq,zoo-bsc 100000000`. Not yet compiled or benchmarked.

## GF3 extension
See [GF3_QICE.md](../GF3_QICE.md). `qice-gf3` adds six ternary factor candidates while preserving QICE as incumbent. `gf3-ablation INPUT CAP` compares the stage payloads. Not yet compiled or benchmarked.

## Algebraic Compression Graph
See [ALGEBRAIC_COMPRESSION_GRAPH.md](../ALGEBRAIC_COMPRESSION_GRAPH.md). `global-phrase-map` implements a global prefix DAG dictionary; `acg` performs bounded, exact-state-deduplicated path search across all registered codecs and writes the best HCL1 archive. `phrase-ablation` compares dictionary combinations. Build and benchmarks pending.
