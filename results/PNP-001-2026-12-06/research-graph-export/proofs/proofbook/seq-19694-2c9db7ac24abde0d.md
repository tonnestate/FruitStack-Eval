# Proofbook seq 19694 — CONNECTION

- key: `2c9db7ac24abde0d`
- at: 1795923054.2413182
- mission: director/mechanism-reverify-full-content
- hash: `b6670ecaeb7d551e29d9c8614f15a9eaa17a8351612349eed0a228adadfd899b` (prev `8179e6d42fa4f1306654624ade695f6c544d89f27d04bfb640f4f78dac816ea9`)
- graph nodes: PB:b6670ecaeb7d551e29d9c8614f15a9eaa17a8351612349eed0a228adadfd899b
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19694,
 "at": 1795923054.2413182,
 "problem": "p_vs_np",
 "mission": "director/mechanism-reverify-full-content",
 "key": "2c9db7ac24abde0d",
 "kind": "CONNECTION",
 "about": [
  "mech:x18339-t52-s2-s5-rewritten-t59-new-1-re-derived-with-e-m-2d-"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x18339-t52-s2-s5-rewritten-t59-new-1-re-derived-with-e-m-2d-",
  "name": "x18339 T52 s2-s5 rewritten, T59 NEW-1 re-derived with e*=m-2d+2r: e* is subad",
  "preconditions": "T62 Lemma W1 split: identity (5) needs only deg P<m;; Boolean agreement only for node correctness; char only for restoration.",
  "effect": "T52 s2-s5 rewritten, T59 NEW-1 re-derived with e*=m-2d+2r: e* is subadditive (c cancels), wdeg_3<=e*<=m+2N, size inference m>=wdeg only for r=0;",
  "limitations": "T52 s2-s5 rewritten, T59 NEW-1 re-derived with e*=m-2d+2r: e* is subadditive (c cancels), wdeg_3<=e*<=m+2N, size inference m>=wdeg only for r=0;; T38 CLOSE total corrected to (1+|A|M_D)(M_D D s M_rD + M_D^2) (exported total drops a factor M_D; earlier 'not confirmed' note was wrong).; T62 Lemma W1 split: identity (5) needs only deg P<m;; Boolean agreement only for node correctness; char only for restoration.",
  "correctness": "source status UNVERIFIED_STEP; PROOF_STEP seq 18339 (extraction preserves, never upgrades the status); verification_before_full_content_refresh=UNVERIFIED_STEP; recovered content added to compatibility, limitations, preconditions that the originally extracted text lacked",
  "representations": "statement-level",
  "interfaces": "bound:wdeg_3<=e*, bound:m>=wdeg",
  "provenance": "PROOF_STEP seq 18339 key 29d913c56b5522fd mission PNP-001-T60-gate-ideal-saturation-2026-11-28; source completeness CONCLUSION_ONLY; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "REVERIFY_PENDING",
  "invariants": [
   "T62 Lemma W1 split: identity (5) needs only deg P<m;"
  ],
  "guarantees": [
   "T52 s2-s5 rewritten, T59 NEW-1 re-derived with e*=m-2d+2r: e* is subadditive (c cancels), wdeg_3<=e*<=m+2N, size inference m>=wdeg only for r=0;"
  ],
  "bounds": [
   "wdeg_3<=e*",
   "m>=wdeg"
  ],
  "compatibility": [
   "T62 Lemma W1 split: identity (5) needs only deg P<m;",
   "Boolean agreement only for node correctness; char only for restoration."
  ]
 },
 "connection": "MECHANISM mech:x18339-t52-s2-s5-rewritten-t59-new-1-re-derived-with-e-m-2d-: T52 s2-s5 rewritten, T59 NEW-1 re-derived with e*=m-2d+2r: e* is subadditive (c cancels), wdeg_3<=e*<=m+2N, size inference m>=wdeg only for r=0;",
 "origin": "director",
 "prev": "8179e6d42fa4f1306654624ade695f6c544d89f27d04bfb640f4f78dac816ea9",
 "hash": "b6670ecaeb7d551e29d9c8614f15a9eaa17a8351612349eed0a228adadfd899b"
}
```
