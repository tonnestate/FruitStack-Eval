# Recursive grammar representation — V0.1

**Status:** Implemented, not compiled or benchmarked in the current environment. Generic pair-grammar experiment; no private research result or private implementation published.

The first internal CMIX extension models short residuals. This experiment targets repetition at multiple scales before the statistical model. It is an independent bounded RePair-like implementation, not a port of an upstream RePair repository.

## Representation and invariant

For each 65536-byte block, start with literal IDs 0..255. Count disjoint occurrences of adjacent symbol pairs, including overlapping runs of equal symbols. Choose the most frequent pair (lexicographically smallest on ties), replace disjoint occurrences by one new ID and append a binary production. A rule may contain earlier nonterminals. Limit rules to 256 and charge each pair-counting pass against 32 times the original block length. These are engineering limits, not optimal settings. Every new rule references only smaller IDs, so the grammar is a DAG and expansion terminates. The invariant is that expansion of the current start sequence is the original block: each replacement has identical expansion by definition. This is a property of the codec, not a requirement imposed on the wider research project.

## Separate lanes

The format uses a length header, per-block rule/token counts, all binary productions, all packed nonterminal tags, and all low-byte token values (including raw block bytes). The tag determines whether the token is a literal or a grammar ID. Definitions and tokens are separated to expose statistically different streams to the subsequent codec. Each block uses raw representation when the locally serialized grammar is not smaller. This limits expansion, but is a heuristic that can miss beneficial downstream representations. All metadata and lane sizes count toward archive size.

## Qualification

The decoder checks lengths and rule ordering, calculates each rule's expansion length before expansion, bounds block output, rejects missing/trailing lane bytes and invalid references. It is a research decoder, not hardened against arbitrary hostile input. Tests cover overlapping pairs, recursive grammar, multiblock data, empty input and truncation.

Run:
```sh
cargo run --release -- grammar-ablation input.bin zoo-cmix-tiny,zoo-ppmd8,zoo-zpaq,zoo-bsc 100000000
cargo test --release -- recursive_grammar --test-threads=1
```

The comparison reports framed sizes, gain in bytes, encode times, and verifies the current codec inverses. A negative result is retained. The grammar-only size is separately reported. This experiment measures an explicit structural representation plus a full statistical codec, not just another compression of an opaque bitstream.

## Limits

Block-local grammar misses cross-block repetition; the current repeated pair selection is greedy. Counting cost is bounded in passes but actual full enwik9 runtime and memory are unknown. No reduction in arithmetic coding loss is assumed. A global shared grammar, exact model-state quotient and a compact executable decoder remain separate open experiments.
