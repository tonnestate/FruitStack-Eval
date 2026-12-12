# Proofbook seq 19801 — CONNECTION

- key: `fba3cc6a2cd1ddb5`
- at: 1795924134.5527494
- mission: director/mechanism-manual-mark
- hash: `4483ddf88827a7db826baf4b4934bea6edf3bde2f95eb7fe76a0fee1787a082f` (prev `822bbf51ded8307a408bf396f8fa6d012d70f90cf83e535f6a70efc855e20347`)
- graph nodes: PB:4483ddf88827a7db826baf4b4934bea6edf3bde2f95eb7fe76a0fee1787a082f
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19801,
 "at": 1795924134.5527494,
 "problem": "p_vs_np",
 "mission": "director/mechanism-manual-mark",
 "key": "fba3cc6a2cd1ddb5",
 "kind": "CONNECTION",
 "about": [
  "mech:reachable-relative-compatibility-and-minimal-observation-spa"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:reachable-relative-compatibility-and-minimal-observation-spa",
  "name": "Reachable-relative compatibility and minimal observation space (KMW/GRS composition)",
  "preconditions": "finite-dimensional multilinear transitions over a field; reachable space R by forward closure, observable space B by stabilising backward closure (<= n steps)",
  "effect": "minimal compressed dimension = rank(F.B) = Hankel rank; a bilinear step is compatible iff B(O_X^perp,<R_Y>) in O_Z^perp (relative to reachable factors), not all factors; polynomial column reachable spaces have dimension independent of the row count",
  "limitations": "fields only; unit-cost arithmetic; bit model PIT-hard; semirings/MIN/MAX excluded; coefficient growth needs modular evaluation",
  "correctness": "verify-T75 sections A,B,B2,C (exact); sources KMW17 Lemma 3.3, Thm 2.4; GRS 2000; NO_SOURCE_SEQ: manually written mechanism without a proofbook source statement; verification_before=None; a check for typical cut lengths is not a mathematical verification",
  "representations": "reachable/observable spaces, Hankel matrix",
  "interfaces": "T38 Koopman closure, T74 OFA, RustedDuck observation expansion",
  "provenance": "T75, KMW17, GRS00",
  "basis": "CLAIMED",
  "verification": "MANUAL_UNVERIFIED",
  "operations": [
   "elimination",
   "composition",
   "duality",
   "hankel",
   "reduction",
   "tensor"
  ],
  "guarantees": [
   "exact minimal compressed dimension for multilinear compositions"
  ],
  "bounds": [
   "<= n closure steps",
   "dim=rank(F.B)"
  ]
 },
 "connection": "MECHANISM mech:reachable-relative-compatibility-and-minimal-observation-spa: minimal compressed dimension = rank(F.B) = Hankel rank; a bilinear step is compatible iff B(O_X^perp,<R_Y>) in O_Z^perp (relative to reachable factors), not all factors; polynomial column reachable spaces have dimension independent of the row count",
 "origin": "director",
 "prev": "822bbf51ded8307a408bf396f8fa6d012d70f90cf83e535f6a70efc855e20347",
 "hash": "4483ddf88827a7db826baf4b4934bea6edf3bde2f95eb7fe76a0fee1787a082f"
}
```
