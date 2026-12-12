# Proofbook seq 19623 — CONNECTION

- key: `86bebdf3aae1cdd1`
- at: 1795923030.9227927
- mission: director/mechanism-reverify-full-content
- hash: `d8842afd5b1604d9ed484c7bea23d72691602262e2e6f148fde0d5b1cb9ee9d1` (prev `e8cde0e4d93609f9fbb1c04a9750a2ea84cc305b3c79212ee8b2d6b21086ec25`)
- graph nodes: PB:d8842afd5b1604d9ed484c7bea23d72691602262e2e6f148fde0d5b1cb9ee9d1
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19623,
 "at": 1795923030.9227927,
 "problem": "p_vs_np",
 "mission": "director/mechanism-reverify-full-content",
 "key": "86bebdf3aae1cdd1",
 "kind": "CONNECTION",
 "about": [
  "mech:x17197-a-strength-director-2026-11-26"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x17197-a-strength-director-2026-11-26",
  "name": "x17197 A*-STRENGTH (director, 2026-11-26;",
  "preconditions": "(ii) L_R is hard for DTIME(m^{sqrt(log m)/2}) under polynomial-time reductions: for M deciding L' in that time, encode w in the m-bit number n_w and take the fixed program Q='decode w from n, run M(w)' of constant rank j0; (iii) Corrections to the 2026-11-26 review note: 'P=NP gives only polynomial, not polylogarithmic time' is wrong, since poly(m) = polylog(n); the refuter need not simulate A* over the stream (A*-REFUTER).",
  "effect": "(i) The open step 'L_R in PH' implies P != NP at once (L_R in PH minus P gives PH != P);; More generally any refuter R* of A* (infinitely often) whose bit function is in PH gives a PH language outside P: the route is at least as strong as P != NP, not a reduction of it.; w in L' iff <n_w,j0> not in L_R.; Hence L_R in PH iff (up to the constant in the exponent) DTIME(m^{Theta(sqrt log m)}) is contained in PH - a superpolynomial-time inclusion strictly stronger than P != NP.",
  "limitations": "(i) The open step 'L_R in PH' implies P != NP at once (L_R in PH minus P gives PH != P);; A* is only the device certifying L_R not in P.; More generally any refuter R* of A* (infinitely often) whose bit function is in PH gives a PH language outside P: the route is at least as strong as P != NP, not a reduction of it.; (ii) L_R is hard for DTIME(m^{sqrt(log m)/2}) under polynomial-time reductions: for M deciding L' in that time, encode w in the m-bit number n_w and take the fixed program Q='decode w from n, run M(w)' of constant rank j0; then w in L' iff <n_w,j0> not in L_R.; Relative to a PSPACE-complete oracle A, PH^A = P^A while the relativized time hierarchy keeps DTIME^A(m^{sqrt log m}) outside P^A, so the open step is false relative to A: any proof must be non-relativizing.; (iii) Corrections to the 2026-11-26 review note: 'P=NP gives only polynomial, not polylogarithmic time' is wrong, since poly(m) = polylog(n); the refuter need not simulate A* over the stream (A*-REFUTER).",
  "correctness": "source status UNVERIFIED_STEP; PROOF_STEP seq 17197 (extraction preserves, never upgrades the status); verification_before_full_content_refresh=UNVERIFIED_STEP; recovered content added to effect, guarantees, limitations that the originally extracted text lacked",
  "representations": "rank, reduction, polynomial, oracle, hierarchy",
  "interfaces": "rank, reduction, polynomial, oracle, hierarchy, bound:m^{sqrt, bound:m^{Theta, bound:P^A",
  "provenance": "PROOF_STEP seq 17197 key d5e1c2dee2f6f2d1 mission director/closure-exclusions; source completeness CONCLUSION_ONLY; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "REVERIFY_PENDING",
  "operations": [
   "rank",
   "reduction",
   "polynomial",
   "oracle",
   "hierarchy"
  ],
  "guarantees": [
   "(i) The open step 'L_R in PH' implies P != NP at once (L_R in PH minus P gives PH != P);",
   "More generally any refuter R* of A* (infinitely often) whose bit function is in PH gives a PH language outside P: the route is at least as strong as P != NP, not a reduction of it.",
   "w in L' iff <n_w,j0> not in L_R.",
   "Hence L_R in PH iff (up to the constant in the exponent) DTIME(m^{Theta(sqrt log m)}) is contained in PH - a superpolynomial-time inclusion strictly stronger than P != NP."
  ],
  "bounds": [
   "m^{sqrt",
   "m^{Theta",
   "P^A"
  ],
  "compatibility": [
   "(iii) Corrections to the 2026-11-26 review note: 'P=NP gives only polynomial, not polylogarithmic time' is wrong, since poly(m) = polylog(n); the refuter need not simulate A* over the stream (A*-REFUTER)."
  ],
  "assumptions": [
   "(ii) L_R is hard for DTIME(m^{sqrt(log m)/2}) under polynomial-time reductions: for M deciding L' in that time, encode w in the m-bit number n_w and take the fixed program Q='decode w from n, run M(w)' of constant rank j0"
  ]
 },
 "connection": "MECHANISM mech:x17197-a-strength-director-2026-11-26: (i) The open step 'L_R in PH' implies P != NP at once (L_R in PH minus P gives PH != P);; More generally any refuter R* of A* (infinitely often) whose bit function is in PH gives a PH language outside P: the route is at least as strong as P != NP, not a reduction of it.; w in L' iff <n_w,j0> not in L_R.; Hence L_R in PH iff (up to the constant in the exponent) DTIME(m^{Theta(sqrt log m)}) is contained in PH - a superpolynomial-time inclusion strictly stronger than P != NP.",
 "origin": "director",
 "prev": "e8cde0e4d93609f9fbb1c04a9750a2ea84cc305b3c79212ee8b2d6b21086ec25",
 "hash": "d8842afd5b1604d9ed484c7bea23d72691602262e2e6f148fde0d5b1cb9ee9d1"
}
```
