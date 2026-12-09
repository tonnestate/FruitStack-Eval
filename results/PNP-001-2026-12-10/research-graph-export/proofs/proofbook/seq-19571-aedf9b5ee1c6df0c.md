# Proofbook seq 19571 — CONNECTION

- key: `aedf9b5ee1c6df0c`
- at: 1795923011.7319448
- mission: director/mechanism-reverify-full-content
- hash: `ff1e9927531743a58e10d50f5156fafcfc4c2854a33a03754d1265e0f4466165` (prev `75ce60d74a074a34ddc633407b836b219fa28256e1096375d00ec2837bb3f93d`)
- graph nodes: PB:ff1e9927531743a58e10d50f5156fafcfc4c2854a33a03754d1265e0f4466165
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19571,
 "at": 1795923011.7319448,
 "problem": "p_vs_np",
 "mission": "director/mechanism-reverify-full-content",
 "key": "aedf9b5ee1c6df0c",
 "kind": "CONNECTION",
 "about": [
  "mech:x199-d-min-4-5-the-determinant-4-orbit-closure-ideal-i-d-4-h"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x199-d-min-4-5-the-determinant-4-orbit-closure-ideal-i-d-4-h",
  "name": "x199 d_min(4) >= 5: the determinant_4 orbit-closure ideal I(D_4) has NO non",
  "preconditions": "no explicit assumption found in the source statement",
  "effect": "d_min(n):=min{d>=1 : I(D_n)_d != 0}; established d_min(4)>=5.; The first geometric separating equation (any P in I(D_4) with P(z perm_3)!=0) can only live at degree >= d_min(4), i.e. the first d with some delta_lambda(det) < p_lambda.",
  "limitations": "The first geometric separating equation (any P in I(D_4) with P(z perm_3)!=0) can only live at degree >= d_min(4), i.e. the first d with some delta_lambda(det) < p_lambda.",
  "correctness": "source status UNVERIFIED_STEP; PROOF_STEP seq 199 (extraction preserves, never upgrades the status); verification_before_full_content_refresh=UNVERIFIED_STEP; recovered content added to effect, guarantees, limitations that the originally extracted text lacked",
  "representations": "degree",
  "interfaces": "degree, bound:min{d>=1, bound:d_min(4)>=5., bound:degree >= d_min(4)",
  "provenance": "PROOF_STEP seq 199 key f2e3943729caa7d4 mission pi-research-2026-11-17-dmin4; source completeness FULL_STATEMENT; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "REVERIFY_PENDING",
  "operations": [
   "degree"
  ],
  "guarantees": [
   "d_min(n):=min{d>=1 : I(D_n)_d != 0}; established d_min(4)>=5.",
   "The first geometric separating equation (any P in I(D_4) with P(z perm_3)!=0) can only live at degree >= d_min(4), i.e. the first d with some delta_lambda(det) < p_lambda."
  ],
  "bounds": [
   "min{d>=1",
   "d_min(4)>=5.",
   "degree >= d_min(4)"
  ]
 },
 "connection": "MECHANISM mech:x199-d-min-4-5-the-determinant-4-orbit-closure-ideal-i-d-4-h: d_min(n):=min{d>=1 : I(D_n)_d != 0}; established d_min(4)>=5.; The first geometric separating equation (any P in I(D_4) with P(z perm_3)!=0) can only live at degree >= d_min(4), i.e. the first d with some delta_lambda(det) < p_lambda.",
 "origin": "director",
 "prev": "75ce60d74a074a34ddc633407b836b219fa28256e1096375d00ec2837bb3f93d",
 "hash": "ff1e9927531743a58e10d50f5156fafcfc4c2854a33a03754d1265e0f4466165"
}
```
