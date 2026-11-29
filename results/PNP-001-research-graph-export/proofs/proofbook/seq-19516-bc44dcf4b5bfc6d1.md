# Proofbook seq 19516 — CONNECTION

- key: `bc44dcf4b5bfc6d1`
- at: 1795922540.1655316
- mission: director/mechanism-refresh-full-content
- hash: `00e67733218b0788e526c3edb9786dab15aeeb9e0ae273357c369f84a5b75323` (prev `74f3a2e0a27e108b3286a67a8bb9f19ac4e2caa18e1f86737d22180f30f0924a`)
- graph nodes: PB:00e67733218b0788e526c3edb9786dab15aeeb9e0ae273357c369f84a5b75323
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19516,
 "at": 1795922540.1655316,
 "problem": "p_vs_np",
 "mission": "director/mechanism-refresh-full-content",
 "key": "bc44dcf4b5bfc6d1",
 "kind": "CONNECTION",
 "about": [
  "mech:x18856-theory-t69-masked-relational-invariants-2026-11-28-md"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x18856-theory-t69-masked-relational-invariants-2026-11-28-md",
  "name": "x18856 theory/T69-masked-relational-invariants-2026-11-28.md;",
  "preconditions": "Gate-level observation: XOR gates are affine, AND gates affine under a mask on one input, so the internal circuit of the hypothetical SAT solver is a linear-size conjunction of local masked-affine relations persistent across recursive blocks; oracle gates have none (non-relativizing ingredient, adequacy for the alternating computation of D unproved).",
  "effect": "Mask discovery: 3-cycle needs a mask (global hull contains the bad state); mod-L counter has an explicit dyadic partition with <= n+1 masks and C=[0,L) exactly (checked n=4..8: k=3,3,6,6,7), while greedy counterexample bisection found 23,36,49 masks for n=6,7,8: mask discovery is not a by-product of the hull algorithm.",
  "limitations": "Mask discovery: 3-cycle needs a mask (global hull contains the bad state); mod-L counter has an explicit dyadic partition with <= n+1 masks and C=[0,L) exactly (checked n=4..8: k=3,3,6,6,7), while greedy counterexample bisection found 23,36,49 masks for n=6,7,8: mask discovery is not a by-product of the hull algorithm.; Gate-level observation: XOR gates are affine, AND gates affine under a mask on one input, so the internal circuit of the hypothetical SAT solver is a linear-size conjunction of local masked-affine relations persistent across recursive blocks; oracle gates have none (non-relativizing ingredient, adequacy for the alternating computation of D unproved).",
  "correctness": "source status UNVERIFIED_STEP; PROOF_STEP seq 18856 (extraction preserves, never upgrades the status)",
  "representations": "product, oracle, circuit, gate, invariant",
  "interfaces": "product, oracle, circuit, gate, invariant, bound:with <= n+1, bound:exactly (checked n",
  "provenance": "PROOF_STEP seq 18856 key ba26b81142ad3efd mission director/pi-t69; source completeness FULL_STATEMENT; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "UNVERIFIED_STEP",
  "operations": [
   "product",
   "oracle",
   "circuit",
   "gate",
   "invariant"
  ],
  "guarantees": [
   "Mask discovery: 3-cycle needs a mask (global hull contains the bad state); mod-L counter has an explicit dyadic partition with <= n+1 masks and C=[0,L) exactly (checked n=4..8: k=3,3,6,6,7), while greedy counterexample bisection found 23,36,49 masks for n=6,7,8: mask discovery is not a by-product of the hull algorithm."
  ],
  "bounds": [
   "with <= n+1",
   "exactly (checked n"
  ],
  "assumptions": [
   "Gate-level observation: XOR gates are affine, AND gates affine under a mask on one input, so the internal circuit of the hypothetical SAT solver is a linear-size conjunction of local masked-affine relations persistent across recursive blocks; oracle gates have none (non-relativizing ingredient, adequacy for the alternating computation of D unproved)."
  ]
 },
 "connection": "MECHANISM mech:x18856-theory-t69-masked-relational-invariants-2026-11-28-md: Mask discovery: 3-cycle needs a mask (global hull contains the bad state); mod-L counter has an explicit dyadic partition with <= n+1 masks and C=[0,L) exactly (checked n=4..8: k=3,3,6,6,7), while greedy counterexample bisection found 23,36,49 masks for n=6,7,8: mask discovery is not a by-product of the hull algorithm.",
 "origin": "director",
 "prev": "74f3a2e0a27e108b3286a67a8bb9f19ac4e2caa18e1f86737d22180f30f0924a",
 "hash": "00e67733218b0788e526c3edb9786dab15aeeb9e0ae273357c369f84a5b75323"
}
```
