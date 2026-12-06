# Proofbook seq 19714 — CONNECTION

- key: `f7ed1ccb6eb1bf36`
- at: 1795923061.390131
- mission: director/mechanism-reverify-full-content
- hash: `850f6c373b86c46549bee329ef9ce42d2cc3c657f20eecc96b86b37d7b51e3f6` (prev `d56cc1d457e17887cef4c1b1e2d27520b7d5c2128fcc2a462cbb123a1c5db634`)
- graph nodes: PB:850f6c373b86c46549bee329ef9ce42d2cc3c657f20eecc96b86b37d7b51e3f6
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19714,
 "at": 1795923061.390131,
 "problem": "p_vs_np",
 "mission": "director/mechanism-reverify-full-content",
 "key": "f7ed1ccb6eb1bf36",
 "kind": "CONNECTION",
 "about": [
  "mech:x18921-theory-t73-constructive-merge-level-elimination-2026-"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x18921-theory-t73-constructive-merge-level-elimination-2026-",
  "name": "x18921 theory/T73-constructive-merge-level-elimination-2026-11-28.md;",
  "preconditions": "no explicit assumption found in the source statement",
  "effect": "Provenance: direct-block idea and the three register corrections by the owner. sec.6 Proof register: (1) parity: Khrapchenko gives >= n^2 for all n; equality for powers of two; exhaustive DP gives XOR_3 = 10 > 9, greedy unit-weight values 1,4,10,16,28,40,52,64, valid range n^2 <= L <= min(2n^2, 4^ceil(log2 n)).; (3) T07: with r = number of shared gates the unfolding-level bound is false (AND_j(z or y_j), z m-leaf cone, f=m: unfolded m^2+m leaves > 2(2S+1) for m>=50); function-level statement unproved, withdrawn; corrected parameter r' = sum max(0,fanout-1)=E-V+1.; Path lemma: root-to-v paths <= 2^{r'} (spanning arborescence, path determined by the subset of excess edges), unfolded leaves <= 2^{r'}(S+1-r'), tight on diamond chains; 4000 random DAGs.",
  "limitations": "PI-verified only, novelty unchecked (stock grep: no earlier direct block construction), relativizes.; (2) N^{log_d F_m} is the cost of one specific gate-by-gate unfolding: sufficient, not necessary; the 'iff' wording of T72 Prop 7.2 withdrawn.; (3) T07: with r = number of shared gates the unfolding-level bound is false (AND_j(z or y_j), z m-leaf cone, f=m: unfolded m^2+m leaves > 2(2S+1) for m>=50); function-level statement unproved, withdrawn; corrected parameter r' = sum max(0,fanout-1)=E-V+1.",
  "correctness": "source status UNVERIFIED_STEP; PROOF_STEP seq 18921 (extraction preserves, never upgrades the status); verification_before_full_content_refresh=UNVERIFIED_STEP; recovered content added to effect, guarantees, limitations that the originally extracted text lacked",
  "representations": "elimination, parity, gate",
  "interfaces": "elimination, parity, gate, bound:gives >= n^2, bound:n^2 <= L, bound:N^{log_d",
  "provenance": "PROOF_STEP seq 18921 key d4bc623e351963aa mission director/pi-t73; source completeness FULL_STATEMENT; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "REVERIFY_PENDING",
  "operations": [
   "elimination",
   "parity",
   "gate"
  ],
  "guarantees": [
   "Provenance: direct-block idea and the three register corrections by the owner. sec.6 Proof register: (1) parity: Khrapchenko gives >= n^2 for all n; equality for powers of two; exhaustive DP gives XOR_3 = 10 > 9, greedy unit-weight values 1,4,10,16,28,40,52,64, valid range n^2 <= L <= min(2n^2, 4^ceil(log2 n)).",
   "(3) T07: with r = number of shared gates the unfolding-level bound is false (AND_j(z or y_j), z m-leaf cone, f=m: unfolded m^2+m leaves > 2(2S+1) for m>=50); function-level statement unproved, withdrawn; corrected parameter r' = sum max(0,fanout-1)=E-V+1.",
   "Path lemma: root-to-v paths <= 2^{r'} (spanning arborescence, path determined by the subset of excess edges), unfolded leaves <= 2^{r'}(S+1-r'), tight on diamond chains; 4000 random DAGs."
  ],
  "bounds": [
   "gives >= n^2",
   "n^2 <= L",
   "N^{log_d",
   "m^2+m",
   "m>=50)",
   "paths <= 2^{r",
   "leaves <= 2^{r"
  ]
 },
 "connection": "MECHANISM mech:x18921-theory-t73-constructive-merge-level-elimination-2026-: Provenance: direct-block idea and the three register corrections by the owner. sec.6 Proof register: (1) parity: Khrapchenko gives >= n^2 for all n; equality for powers of two; exhaustive DP gives XOR_3 = 10 > 9, greedy unit-weight values 1,4,10,16,28,40,52,64, valid range n^2 <= L <= min(2n^2, 4^ceil(log2 n)).; (3) T07: with r = number of shared gates the unfolding-level bound is false (AND_j(z or y_j), z m-leaf cone, f=m: unfolded m^2+m leaves > 2(2S+1) for m>=50); function-level statement unproved, withdrawn; corrected parameter r' = sum max(0,fanout-1)=E-V+1.; Path lemma: root-to-v paths <= 2^{r'} (spanning arborescence, path determined by the subset of excess edges), unfolded leaves <= 2^{r'}(S+1-r'), tight on diamond chains; 4000 random DAGs.",
 "origin": "director",
 "prev": "d56cc1d457e17887cef4c1b1e2d27520b7d5c2128fcc2a462cbb123a1c5db634",
 "hash": "850f6c373b86c46549bee329ef9ce42d2cc3c657f20eecc96b86b37d7b51e3f6"
}
```
