# Proofbook seq 19580 — CONNECTION

- key: `aa5bcbc4ee12e7ec`
- at: 1795923014.76603
- mission: director/mechanism-reverify-full-content
- hash: `5268b215b47b7d950e2d77ca9cd41de9f4f76c7effc0706a27c0282982f99723` (prev `ad60b91e8cab1392d9070fe0c9fc5721f1179dc519324609b28fae80b99ee1ba`)
- graph nodes: PB:5268b215b47b7d950e2d77ca9cd41de9f4f76c7effc0706a27c0282982f99723
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19580,
 "at": 1795923014.76603,
 "problem": "p_vs_np",
 "mission": "director/mechanism-reverify-full-content",
 "key": "aa5bcbc4ee12e7ec",
 "kind": "CONNECTION",
 "about": [
  "mech:x3355-for-every-positive-1-in-3-formula-f-with-n-variables-a"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x3355-for-every-positive-1-in-3-formula-f-with-n-variables-a",
  "name": "x3355 For every positive 1-in-3 formula F with n variables and at least one ",
  "preconditions": "(<=) if x takes values {a,b}, set y=(x-a)/(b-a) in {0,1}",
  "effect": "For every positive 1-in-3 formula F with n variables and at least one clause (each clause a 3-subset of {0..n-1}), with A the clause incidence matrix over GF(3) and b = all-ones: F is 1-in-3 satisfiable iff the affine system A x = b over GF(3) has a solution x in GF(3)^n that takes exactly two distinct values.; Proof sketch: (=>) a 1-in-3 solution is a 0/1 vector with both values present, since each clause has one 1 and two 0s.; sum over a clause of x = (b-a)*sum(y) mod 3 = 1, so sum(y) = b-a mod 3, which forces sum(y)=1 if b-a=1 and sum(y)=2 if b-a=2; in the second case z=1-y has sum 1 on every clause.",
  "limitations": "none stated in the source; validity beyond its stated scope unverified",
  "correctness": "source status REVIEW_VERIFIED; VERIFICATION seq 3355 (extraction preserves, never upgrades the status); verification_before_full_content_refresh=REVIEW_VERIFIED; recovered content added to effect, guarantees that the originally extracted text lacked",
  "representations": "matrix, formula",
  "interfaces": "matrix, formula, bound:exactly two distinct values. Proof ske",
  "provenance": "VERIFICATION seq 3355 key 0c9dab14d4129e17 mission agent/pnp-desk/formal/G0089:desk; source completeness FULL_STATEMENT; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "REVERIFY_PENDING",
  "operations": [
   "matrix",
   "formula"
  ],
  "guarantees": [
   "For every positive 1-in-3 formula F with n variables and at least one clause (each clause a 3-subset of {0..n-1}), with A the clause incidence matrix over GF(3) and b = all-ones: F is 1-in-3 satisfiable iff the affine system A x = b over GF(3) has a solution x in GF(3)^n that takes exactly two distinct values.",
   "Proof sketch: (=>) a 1-in-3 solution is a 0/1 vector with both values present, since each clause has one 1 and two 0s.",
   "sum over a clause of x = (b-a)*sum(y) mod 3 = 1, so sum(y) = b-a mod 3, which forces sum(y)=1 if b-a=1 and sum(y)=2 if b-a=2; in the second case z=1-y has sum 1 on every clause."
  ],
  "bounds": [
   "exactly two distinct values. Proof ske"
  ],
  "assumptions": [
   "(<=) if x takes values {a,b}, set y=(x-a)/(b-a) in {0,1}"
  ]
 },
 "connection": "MECHANISM mech:x3355-for-every-positive-1-in-3-formula-f-with-n-variables-a: For every positive 1-in-3 formula F with n variables and at least one clause (each clause a 3-subset of {0..n-1}), with A the clause incidence matrix over GF(3) and b = all-ones: F is 1-in-3 satisfiable iff the affine system A x = b over GF(3) has a solution x in GF(3)^n that takes exactly two distinct values.; Proof sketch: (=>) a 1-in-3 solution is a 0/1 vector with both values present, since each clause has one 1 and two 0s.; sum over a clause of x = (b-a)*sum(y) mod 3 = 1, so sum(y) = b-a mod 3, which forces sum(y)=1 if b-a=1 and sum(y)=2 if b-a=2; in the second case z=1-y has sum 1 on every clause.",
 "origin": "director",
 "prev": "ad60b91e8cab1392d9070fe0c9fc5721f1179dc519324609b28fae80b99ee1ba",
 "hash": "5268b215b47b7d950e2d77ca9cd41de9f4f76c7effc0706a27c0282982f99723"
}
```
