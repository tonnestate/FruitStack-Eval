# Proofbook seq 18943 — CONNECTION

- key: `ebbae5bf54c95ec0`
- at: 1795882454.318377
- mission: director/ofa-literature
- hash: `15ee86b92f9ece7bce9146a9b77f94e24f9235bbf0b6ba1a8a7f860f3abc0358` (prev `21713dee78fb39c4d105af26e539a6288f1432a048cbc1eb8d9b805a9f925497`)
- graph nodes: PB:15ee86b92f9ece7bce9146a9b77f94e24f9235bbf0b6ba1a8a7f860f3abc0358
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 18943,
 "at": 1795882454.318377,
 "problem": "p_vs_np",
 "mission": "director/ofa-literature",
 "key": "ebbae5bf54c95ec0",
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
  "correctness": "verify-T75 sections A,B,B2,C (exact); sources KMW17 Lemma 3.3, Thm 2.4; GRS 2000",
  "representations": "reachable/observable spaces, Hankel matrix",
  "interfaces": "T38 Koopman closure, T74 OFA, RustedDuck observation expansion",
  "provenance": "T75, KMW17, GRS00",
  "basis": "CLAIMED",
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
 "prev": "21713dee78fb39c4d105af26e539a6288f1432a048cbc1eb8d9b805a9f925497",
 "hash": "15ee86b92f9ece7bce9146a9b77f94e24f9235bbf0b6ba1a8a7f860f3abc0358"
}
```
