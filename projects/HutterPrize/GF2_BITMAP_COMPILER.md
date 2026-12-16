# GF(2) Bitmap Compiler — V0.1

**Status:** Implemented in Rust; source-level audit only, compilation and benchmarks pending. Independent implementation of standard binary linear algebra; no private source or unpublished research theorem copied.

## Representation

A full tile contains 512 bytes. Split it into eight groups of 64 positions and transpose each group into eight bitplanes. The resulting 64 by 64 binary matrix has rows indexed by (group, bit position), columns indexed by position. The input may be arbitrary bytes or a previously constructed numeric ID stream. This stage does not itself construct a global phrase dictionary.

For a matrix B, binary Gaussian elimination constructs independent basis rows V and coordinate matrix U with B=UV over GF(2). Each insertion adds a distinct leading pivot; eliminating a pivot uses XOR. The factorization is checked against every original row before serialization. An affine candidate uses a common anchor a equal to the first row and factors B XOR a. These are exact codec identities, not a restriction on the project-wide reconstruction contract.

The decoder performs only bounded reads, bit indexing, XOR, and transposition. It does not repeat rank discovery. Coefficient columns are packed into 64-bit words. Each basis row is one 64-bit word.

## Actual encoded cost

| Tile mode | Serialized bytes |
|---|---:|
| Raw | 513 |
| Linear | 2 + 16r |
| Affine | 10 + 16r |
| Adaptive bitmap | 1 + sum of encoded row costs |

The header is 12 bytes for the whole stream; a partial final tile is raw without a mode byte. A linear tile with rank 31 costs 498 bytes; rank 32 costs 514 and cannot beat the raw tile. Rank 2 costs 34 bytes, i.e. 93.36% reduction versus 512 raw bytes before the shared header. Rank 1 costs 18 bytes, i.e. 96.48%. These are mathematical costs for hypothetical rank values, **not Wikipedia benchmarks**.

Choose the smallest actual representation per tile, with deterministic tie order raw, linear, affine, bitmap. The bitmap candidate uses the existing constant/dense/sparse/run-length encoder. Stop building a candidate once its cost cannot beat the incumbent. This minimizes only the available local record sizes, not the global downstream entropy-coded size. The complete archive includes mode bytes and the chain frame.

## Qualification

```sh
cd projects/HutterPrize/chain-lab
cargo test --release -- gf2_bitmap --test-threads=1
cargo run --release -- gf2-ablation input.bin 100000000
cargo run --release -- bitmap-ablation input.bin zoo-cmix-tiny,zoo-ppmd8,zoo-zpaq,zoo-bsc 100000000
```

The first ablation prints raw, GF2, nibble and grammar payload sizes, encoding times, mode counts, and both rank histograms. The second compares each transform followed by each selected full codec, including frame costs. Existing inverses are verified by the commands. Tests cover zero/full/low rank, affine reconstruction, mixed data, tails and invalid input. No own results are asserted until execution.

## Limitations and next work

64 by 64 is a bounded engineering choice. Larger and cross-tile bases, global phrase maps, adaptive tiling, Kronecker or hierarchical products, and compressed factors are separate open experiments. High rank does not exclude other compact representations. The raw option bounds expansion to one mode byte per full tile plus a fixed header, not decoder memory or runtime. No assembler is written. The current format is for trusted research data; it is not an authenticated or hardened archive format. Runtime at 1 GB is not established.
