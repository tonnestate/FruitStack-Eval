# Algebraic Compression Graph (ACG) — V0.1

Status: Rust source integrated; compilation and benchmark execution pending. The design is a public generic implementation; private research sources are not published.

## Structure graph

The global-phrase-map stage discovers byte tokens and sequences of up to three consecutive tokens, bounded to 64 bytes per phrase. Discovery uses exact byte keys; the first 65,536 distinct eligible keys are retained and counted across the input. This is a bounded heuristic, not exhaustive phrase discovery. It selects at most 256 entries using an optimistic count/length score. Occurrence counts may include overlaps. The actual encoding uses longest exact matches and measures the final representation.

Definitions are sorted by length. An entry can refer to an earlier prefix and store only its suffix if the reference is shorter than the literal definition. All references are backwards; the dictionary is therefore a DAG. One-byte literal/reference IDs share a separate dense or adaptive bitmap tag stream. Map entries, tags, token bytes, header and format costs are included. A raw representation wins if the dictionary does not reduce the stage size. That local choice can miss a better downstream chain; it is not an exhaustive grammar optimizer.

This is a first global multi-byte map, not a custom native Brotli dictionary. Existing Brotli can encode its output as a subsequent stage. A shared dictionary API, full BTC-02 structural transfer, global algebraic operand sharing and an optimal phrase parser are still open.

## Algebraic representation graph

Existing GF2, QICE and QICE-GF3 tile formats supply exact bitmap, affine, spectral and tensor descriptions, and select among their local record costs. These are integrated as executable edges rather than duplicated. The grammar and global phrase stages are independent edges. The graph can also invoke imported statistical and conventional codecs.

## Compression graph and exact dominance

A node is the complete intermediate byte sequence. Hashes index possible matches, but identity is established by comparing bytes. Each directed edge applies an existing encoder, verifies its inverse and records the output length and elapsed encoding time. Cycles are allowed in the state graph because codecs may be repeated. The depth-expanded search graph is acyclic.

For a path of k stages with names n_i and terminal payload y, the existing HCL1 archive size is exactly

C = 5 + sum_i (17 + len(n_i)) + len(y).

At identical payload and depth, two prefixes have identical admissible suffixes because the adapters are stateless functions of input bytes and fixed configuration. The prefix with the lower header cost dominates; ties keep the first deterministic candidate. The same payload at a different depth is not pruned under this rule. This is valid for serialized archive size under the current interface, not for latency, stateful dictionaries or different reconstruction contracts.

The search proceeds in depth layers, ordered by current framed size and existing fingerprint heuristics. Intermediate expansion is allowed up to the configured per-stage size. The best archive includes the zero-stage (raw framed) candidate. Failed adapters are recorded. An attempt cap and retained unique payload-byte cap bound exploration; a nonretained edge can still improve the best terminal archive but is not expanded. Metadata, temporary allocations and codec working memory are NOT included in the retained payload cap. With no omitted transitions or errors, the search minimizes frame size over the specified finite codec set and depth, not over all possible compressors. Otherwise the result is best found only.

## Usage

```sh
cd projects/HutterPrize/chain-lab
cargo test --release -- compression_graph --test-threads=1
cargo test --release -- phrase_graph --test-threads=1
cargo run --release -- acg input.bin best.hcl global-phrase-map,recursive-grammar,rank-bitplanes,gf2-bitmap,qice,qice-gf3,brotli,zoo-ppmd8,zoo-cmix-tiny 3 100 100000000 300000000
cargo run --release -- decode best.hcl restored.bin 100000000
cargo run --release -- phrase-ablation input.bin brotli,zoo-ppmd8,zoo-cmix-tiny 100000000
```

The graph CLI writes the winning HCL1 archive and prints an edge table, errors, deduplication counts, limits and selected path. Tests cover exact identity even on forced hash collisions, bounded search against the earlier exhaustive implementation, DAG references and phrase roundtrips. They are authored tests, not executed results. This implementation preserves the project's unspecified overall reconstruction objective; exact inverse checks qualify individual codec stages.

## Next steps

Qualify local Rust build; measure realistic corpus samples; add global algebraic basis and tensor maps, shared native Brotli dictionary with cost accounting, structured optimizer beyond fixed codec paths, and executable decoder costs. The current implementation is a logical graph and a global phrase DAG, not yet a unified semantic algebraic IR or native compiler. No 95% compression result is asserted.
