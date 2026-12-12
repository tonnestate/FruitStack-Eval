# Proofbook seq 21392 — HYPOTHESIS

- key: `427b5aca50fedaeb`
- at: 1796153232.1477056
- mission: agent/pnp-desk/research/R5348:gpt-6-luna@default
- hash: `67913b396a57a403025833c71afa569c46292284368f804b3ae9b7b1f63820d0` (prev `af5cf62f48053cc332df9fa7c2583cda98b52732efad9e30a2a418cd202b932f`)
- graph nodes: PB:67913b396a57a403025833c71afa569c46292284368f804b3ae9b7b1f63820d0
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)

For fixed fan-in-two basis, n, s and fixed truth-table order, the explicit-family EXT automaton transition can be implemented with O(M(s+n)) gates per stream bit, where M is the number of listed size-at-most-s circuits; the exact candidate-match invariant holds after every prefix.

## Full row (verbatim JSON)

```json
{
 "seq": 21392,
 "at": 1796153232.1477056,
 "problem": "p_vs_np",
 "mission": "agent/pnp-desk/research/R5348:gpt-6-luna@default",
 "key": "427b5aca50fedaeb",
 "kind": "HYPOTHESIS",
 "origin": "agent",
 "scope": "All finite n>=1,s>=0 for the explicit syntactic circuit list model; the claimed asymptotic circuit-description count has basis-dependent constants.",
 "statement": "For fixed fan-in-two basis, n, s and fixed truth-table order, the explicit-family EXT automaton transition can be implemented with O(M(s+n)) gates per stream bit, where M is the number of listed size-at-most-s circuits; the exact candidate-match invariant holds after every prefix.",
 "test": "Construct candidate lists and transition circuits at small n,s and independently compare every automaton state with direct prefix matching; the general proof is the invariant induction in the recorded lemma.",
 "prev": "af5cf62f48053cc332df9fa7c2583cda98b52732efad9e30a2a418cd202b932f",
 "hash": "67913b396a57a403025833c71afa569c46292284368f804b3ae9b7b1f63820d0"
}
```
