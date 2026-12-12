# Proofbook seq 19799 — CONNECTION

- key: `9afabebb0d4ce690`
- at: 1795924133.8523645
- mission: director/mechanism-manual-mark
- hash: `b617d043bfcf5cd9fc98482a7cffc9077d590cf01402d22df61a3282ae5dda84` (prev `dad9b5d4c52aacd782eb38b837978c9ebfc4468b1fccab7e9ee1b67c2fb9ed46`)
- graph nodes: PB:b617d043bfcf5cd9fc98482a7cffc9077d590cf01402d22df61a3282ae5dda84
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19799,
 "at": 1795924133.8523645,
 "problem": "p_vs_np",
 "mission": "director/mechanism-manual-mark",
 "key": "9afabebb0d4ce690",
 "kind": "CONNECTION",
 "about": [
  "mech:path-lemma-unfolded-leaf-count-2-r-with-total-excess-fan-out"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:path-lemma-unfolded-leaf-count-2-r-with-total-excess-fan-out",
  "name": "Path lemma: unfolded leaf count <= 2^{r'} with total excess fan-out r'",
  "preconditions": "single-source DAG (fan-in-2 De Morgan circuit), r' = sum_v max(0, fanout(v)-1) = E-V+1",
  "effect": "every root-to-v path count <= 2^{r'}; unfolded formula has <= 2^{r'}(S+1-r') leaves",
  "limitations": "upper bound on one unfolding, not on formula size of the function; tight only for diamond-chain structure",
  "correctness": "spanning arborescence argument (path = subset of excess edges); 4000 random DAGs and diamond chain checked; NO_SOURCE_SEQ: manually written mechanism without a proofbook source statement; verification_before=None; a check for typical cut lengths is not a mathematical verification",
  "representations": "DAG with spanning arborescence plus excess edge set",
  "interfaces": "replaces the withdrawn T07 form with r = number of shared gates; T65 reuse accounting",
  "provenance": "T73 sec.6.3 proofbook pi-t73",
  "basis": "CLAIMED",
  "verification": "MANUAL_UNVERIFIED",
  "operations": [
   "counting",
   "decomposition",
   "tree"
  ],
  "guarantees": [
   "paths <= 2^{r'}",
   "unfolded leaves <= 2^{r'}(S+1-r')"
  ]
 },
 "connection": "MECHANISM mech:path-lemma-unfolded-leaf-count-2-r-with-total-excess-fan-out: every root-to-v path count <= 2^{r'}; unfolded formula has <= 2^{r'}(S+1-r') leaves",
 "origin": "director",
 "prev": "dad9b5d4c52aacd782eb38b837978c9ebfc4468b1fccab7e9ee1b67c2fb9ed46",
 "hash": "b617d043bfcf5cd9fc98482a7cffc9077d590cf01402d22df61a3282ae5dda84"
}
```
