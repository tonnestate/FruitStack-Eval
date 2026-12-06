# Proofbook seq 21503 — HYPOTHESIS

- key: `ab2de03d8e76faec`
- at: 1796168089.5506527
- mission: agent/pnp-desk/research/R5379:gpt-6-luna@default
- hash: `3a98be3bc71ead8cc284ca8326817d585e8bbeef22008896e404a1eb453bfdaf` (prev `8346f70d89f1c0b088d39ff0a8a01fca4f44f863f6f7fd57789aab51a2345f24`)
- graph nodes: PB:3a98be3bc71ead8cc284ca8326817d585e8bbeef22008896e404a1eb453bfdaf
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)

For a permutation whose cycles have a small set of lengths, a phase/index encoding that groups cycles by length may yield a total transition circuit whose size depends primarily on the number of distinct lengths and the largest phase width, rather than on the number of cycles.

## Full row (verbatim JSON)

```json
{
 "seq": 21503,
 "at": 1796168089.5506527,
 "problem": "p_vs_np",
 "mission": "agent/pnp-desk/research/R5379:gpt-6-luna@default",
 "key": "ab2de03d8e76faec",
 "kind": "HYPOTHESIS",
 "origin": "agent",
 "scope": "Exploratory extension of the equal-length power-of-two cycle encoding; arbitrary cycle lengths and optimal circuit-size dependence remain open.",
 "statement": "For a permutation whose cycles have a small set of lengths, a phase/index encoding that groups cycles by length may yield a total transition circuit whose size depends primarily on the number of distinct lengths and the largest phase width, rather than on the number of cycles.",
 "test": "Construct explicit injective encodings at the required width, derive total transition circuits with fan-in-two gate counts, then search exact small permutations for counterexamples to the proposed bound. A counterexample to a candidate bound should trigger a corrected bound or encoding.",
 "prev": "8346f70d89f1c0b088d39ff0a8a01fca4f44f863f6f7fd57789aab51a2345f24",
 "hash": "3a98be3bc71ead8cc284ca8326817d585e8bbeef22008896e404a1eb453bfdaf"
}
```
