# Proofbook seq 19701 — CONNECTION

- key: `6fbd6f2b3e9cefe1`
- at: 1795923056.860871
- mission: director/mechanism-reverify-full-content
- hash: `297c2ef230a42b3f7c6af53f78471719b293ed4f31f4babf87c2eae5530ee298` (prev `985fa3c71ea7a049fa32037443f7f4f1cd7fc573cf78529a423c3b1dd1cab92d`)
- graph nodes: PB:297c2ef230a42b3f7c6af53f78471719b293ed4f31f4babf87c2eae5530ee298
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19701,
 "at": 1795923056.860871,
 "problem": "p_vs_np",
 "mission": "director/mechanism-reverify-full-content",
 "key": "6fbd6f2b3e9cefe1",
 "kind": "CONNECTION",
 "about": [
  "mech:x18839-t67-sec-7-pi"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x18839-t67-sec-7-pi",
  "name": "x18839 T67 sec.7 (PI;",
  "preconditions": "no explicit assumption found in the source statement",
  "effect": "COMPRESS-J obstruction: a step function that can run counter-to-j programs inside its configuration space (every universal machine, hence the diagonal machine D) has global observable dimension >= 2^((N-1)/2) over every field and module length >= 2^m over Z/2^w: at the states x_j=(j,0,0), h_k(x_j)=[k>=j+1] is triangular (T66 Thm 9.3 transfers); checked m=2..5 (ranks 5,9,17,33).; So the class C_r of global dimension <= r(|F|) does not contain D for any polynomial r, before any complementation: the self-reference route is blocked in the global-module form.; Repair target: a poly-checkable F-invariant domain X_0 containing the trajectory of D on <D> on which the observable module is polynomial; equivalent in strength to the T68 sandwich invariant R <= C <= W.",
  "limitations": "COMPRESS-J obstruction: a step function that can run counter-to-j programs inside its configuration space (every universal machine, hence the diagonal machine D) has global observable dimension >= 2^((N-1)/2) over every field and module length >= 2^m over Z/2^w: at the states x_j=(j,0,0), h_k(x_j)=[k>=j+1] is triangular (T66 Thm 9.3 transfers); checked m=2..5 (ranks 5,9,17,33).; So the class C_r of global dimension <= r(|F|) does not contain D for any polynomial r, before any complementation: the self-reference route is blocked in the global-module form.",
  "correctness": "source status UNVERIFIED_STEP; PROOF_STEP seq 18839 (extraction preserves, never upgrades the status); verification_before_full_content_refresh=UNVERIFIED_STEP; recovered content added to effect, guarantees, limitations that the originally extracted text lacked",
  "representations": "rank, polynomial, diagonal, invariant",
  "interfaces": "rank, polynomial, diagonal, invariant, bound:dimension >= 2^((N-1)/2), bound:length >= 2^m, bound:k>=j+1",
  "provenance": "PROOF_STEP seq 18839 key bdb6b12e2702c88c mission director/pi-t67; source completeness FULL_STATEMENT; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "REVERIFY_PENDING",
  "operations": [
   "rank",
   "polynomial",
   "diagonal",
   "invariant"
  ],
  "invariants": [
   "Repair target: a poly-checkable F-invariant domain X_0 containing the trajectory of D on <D> on which the observable module is polynomial; equivalent in strength to the T68 sandwich invariant R <= C <= W."
  ],
  "guarantees": [
   "COMPRESS-J obstruction: a step function that can run counter-to-j programs inside its configuration space (every universal machine, hence the diagonal machine D) has global observable dimension >= 2^((N-1)/2) over every field and module length >= 2^m over Z/2^w: at the states x_j=(j,0,0), h_k(x_j)=[k>=j+1] is triangular (T66 Thm 9.3 transfers); checked m=2..5 (ranks 5,9,17,33).",
   "So the class C_r of global dimension <= r(|F|) does not contain D for any polynomial r, before any complementation: the self-reference route is blocked in the global-module form.",
   "Repair target: a poly-checkable F-invariant domain X_0 containing the trajectory of D on <D> on which the observable module is polynomial; equivalent in strength to the T68 sandwich invariant R <= C <= W."
  ],
  "bounds": [
   "dimension >= 2^((N-1)/2)",
   "length >= 2^m",
   "k>=j+1",
   "dimension <= r(|F|)",
   "R <= C"
  ]
 },
 "connection": "MECHANISM mech:x18839-t67-sec-7-pi: COMPRESS-J obstruction: a step function that can run counter-to-j programs inside its configuration space (every universal machine, hence the diagonal machine D) has global observable dimension >= 2^((N-1)/2) over every field and module length >= 2^m over Z/2^w: at the states x_j=(j,0,0), h_k(x_j)=[k>=j+1] is triangular (T66 Thm 9.3 transfers); checked m=2..5 (ranks 5,9,17,33).; So the class C_r of global dimension <= r(|F|) does not contain D for any polynomial r, before any complementation: the self-reference route is blocked in the global-module form.; Repair target: a poly-checkable F-invariant domain X_0 containing the trajectory of D on <D> on which the observable module is polynomial; equivalent in strength to the T68 sandwich invariant R <= C <= W.",
 "origin": "director",
 "prev": "985fa3c71ea7a049fa32037443f7f4f1cd7fc573cf78529a423c3b1dd1cab92d",
 "hash": "297c2ef230a42b3f7c6af53f78471719b293ed4f31f4babf87c2eae5530ee298"
}
```
