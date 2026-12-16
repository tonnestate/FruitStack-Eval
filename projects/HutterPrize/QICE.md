# Quantum-Inspired Compression Engine (QICE) V0.1

Status: Rust implementation, not compiled or benchmarked in this environment. No quantum hardware, GPU, private source or assembler code.

## Combined operators

The existing GF2 compiler is reused as an exact candidate. QICE adds five tile modes: adaptive phase rows, linear factors with encoded operands, affine factors with encoded operands, reshuffled tensor factors and their affine form. Each 512-byte tile chooses the smallest actual serialized record across these candidates, with the old format as a tie-breaking incumbent. All selected records are decoded and compared to their input before committing them to the output.

### Walsh character and residual representation

For a 64-bit bitmap b(x), x in {0,...,63}, define f(x)=(-1)^b(x). Its Walsh coefficients are W(k)=sum_x f(x)(-1)^popcount(k AND x). The fast integer transform uses additions and subtractions, and its square is 64 times the identity. A signed character is stored in two bytes (row mode and six-bit index plus sign). Near-character rows store the character plus a separately coded XOR residual. The strongest character is chosen by exact Hamming distance (XOR and POPCNT), equivalent to maximum absolute Walsh correlation. Sparse exact spectra store index and signed coefficient and are accepted only if their full encoding is shorter. The inverse rejects coefficients not reconstructing a Boolean sign vector exactly. A preceding row can also serve as an exact or residual reference. Ordinary adaptive bitmaps remain candidates.

### Tensor rearrangement

For B indexed by pairs (a,b),(c,d), each index 0..7, define R[(a,c),(b,d)]=B[(a,b),(c,d)]. This is an involutory permutation. If B=A ⊗ C with binary 8x8 factors, then R=vec(A) vec(C)^T has binary rank at most one. For a sum (XOR) of Kronecker products, R has rank at most the number of terms. Gaussian elimination on R thus discovers an exact sum of Kronecker products, even when B has large ordinary rank. The basis vectors and coefficient columns are themselves encoded using the phase/residual/bitmap representation. Direct and affine GF2 factorizations use the same operand encoding. No arbitrary dense quantum state is stored or simulated.

### Format and costs

QIC1 uses the same 12-byte header size and raw partial tail as GBF1. Tile codes 0..3 retain the old GF2 record syntax; codes 4..8 select the new modes. The old GBF1 encoder and decoder remain compatible. Consequently QIC1's encoded payload is never larger than GBF1 for identical input and successful encoding, because the old record is always a candidate and the shared framing size is equal. This does not imply a downstream CMIX improvement or a gain versus original data. It also excludes the decoder executable cost.

For a rank-one reshuffled matrix, a candidate needs 2 bytes for mode/rank and at most 18 bytes for two adaptive encoded 64-bit operands (each at most 9 bytes). Thus the tensor candidate costs at most 20 bytes per 512-byte tile, before header, for this special structure; 96.09% reduction. No claim is made that Wikipedia data have this structure.

## Integration and qualification

```sh
cd projects/HutterPrize/chain-lab
cargo test --release -- qice --test-threads=1
cargo run --release -- qice-ablation input.bin zoo-cmix-tiny,zoo-ppmd8,zoo-zpaq,zoo-bsc 100000000
```

The command compares each baseline to GF2+codec, QICE+codec, global byte-rank bitplanes+QICE+codec, and recursive grammar+QICE+codec. All archive comparisons include chain framing. Mode histograms identify the selected tile representations. Negative results must be retained.

The chosen 64x64 tiling and eight-by-eight Kronecker partition are engineering choices, not optimal for all data. Discovery is CPU-intensive and has not been measured at 1 GB. Global cross-tile basis sharing, global phrase dictionaries, richer tensor partitions and native executable generation remain open. No new reconstruction requirement is imposed on the wider research project; exact inverses qualify these experimental codec components only. No private PNP source has been disclosed.
