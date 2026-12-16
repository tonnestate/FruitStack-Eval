# CMIX residual-model experiment V0.1

**Status:** Implemented experimental codec and controlled baseline comparison. No measured improvement asserted. No private source code, unpublished theorems, or proprietary numerical results included.

## Motivation

Improve a strong compressor internally, not by wrapping its final archive in another compressor. The public CMIX Rust port already provides a predictor trait and binary arithmetic coder. A generic extra predictor can model regularities that its baseline may not have learned efficiently.

## Model

Given already decoded bytes x_(t-2), x_(t-1), two causal byte predictions are used:

- Copy: a_t = x_(t-1).
- Modular linear extrapolation: b_t = 2*x_(t-1)-x_(t-2) mod 256.

At the start of the stream, absent history is zero; extrapolation uses copy until two bytes have been seen. For each expert, define e_t = x_t XOR predicted_byte. The expert learns a binary prefix tree of residuals (255 internal nodes), using one common set of counters across different predicted byte values. For a known predicted bit p and residual-bit probability r, the probability of actual bit 1 is r for p=0 and 1-r for p=1. The probability follows directly from the XOR identity. This coordinate transformation is exact; pooling statistical states is a modeling hypothesis, not proof that their true conditional distributions are equal.

Binary counters use the half-count estimate (n_1+1/2)/(n_0+n_1+1), rescaled when bounded counters grow large. The resulting probabilities are combined with the baseline CMIX prediction. The initial weights are (1/2,1/4,1/4). For an ideal Bayesian mixture, w_i' = w_i p_i(observed) / sum_j w_j p_j(observed). The implementation uses bounded integer posterior weights, a minimum weight of one, quantized probabilities and a 4096-bit weight reset; these are initial engineering choices, not claimed optimal.

For ideal exact Bayesian mixing over a block, L_mix = -log2(sum_i prior_i P_i(block)) <= min_i(L_i-log2 prior_i). For the baseline prior 1/2 the ideal mixture bound is baseline log-loss + 1 bit per block. This bound does not apply literally to the finite-precision, floored implementation; the actual coded size must be measured.

## Controlled comparison

The existing CMIX tiny or medium profile is unchanged. The augmented variant calls the same public baseline predictor and arithmetic coder with two additional experts. Both use a 40-byte length/vocabulary header and no pretraining. The experimental stage identifier selects the profile and format. The existing chain frame adds different name lengths, which are reported separately from payload sizes.

```sh
cd projects/HutterPrize/chain-lab
cargo run --release -- cmix-ablation input.bin tiny 100000000
cargo run --release -- cmix-ablation input.bin medium 100000000
cargo test --release -- cmix_residual --test-threads=1
```

Record actual payload and framed sizes, encoding and decoding time, inverse test results, and input identity. These tests qualify reversible codec adapters, not the overarching research objective. Start with synthetic repeats, modular arithmetic progressions, pseudorandom bytes and representative Wikipedia subsets; measure each on identical inputs. No test of a small subset establishes a whole-dataset gain. The extra residual experts are intentionally simple and may worsen output on natural language. The first experiment is not a claim of a PNP breakthrough.

## Self-extracting decoder

A self-extractor has separate costs: executable/container header, decoder instructions, constants/tables, any dictionary or model, and coded payload. An assembler startup stub cannot remove costs inherent in the model or recover omitted information. First measure codec payload and standalone decoder size separately; only then compare Rust and a target-specific assembly decoder/stub with identical output behavior. The compact executable target architecture and operating system are not yet selected. No assembly binary is implemented here. Existing archive decoder is for trusted research data only, not a hardened file parser. Upstream CMIX licensing remains applicable.

## References

Public upstream CMIX Rust port (pinned revision): https://github.com/AlexMelanFromRingo/compression-zoo/tree/dcd6a9f2e30b225cb6fb7afb9c137f5a413576af/rust/cmix-rs

See COMPRESSION_ALGORITHMS.md and COMPRESSION_FINGERPRINT.md for the wider experiment.
