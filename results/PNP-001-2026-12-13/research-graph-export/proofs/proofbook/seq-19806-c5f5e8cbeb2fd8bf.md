# Proofbook seq 19806 — CONNECTION

- key: `c5f5e8cbeb2fd8bf`
- at: 1795924136.228925
- mission: director/mechanism-manual-mark
- hash: `341b2a04e86c6886a6749ee99d52c3971311318bb40fb97a2809d5d0eb32b213` (prev `b18bf5492952fcce09d1c279d48a52a3e5d397aaa9f055230c8f3a7c38bcc700`)
- graph nodes: PB:341b2a04e86c6886a6749ee99d52c3971311318bb40fb97a2809d5d0eb32b213
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19806,
 "at": 1795924136.228925,
 "problem": "p_vs_np",
 "mission": "director/mechanism-manual-mark",
 "key": "c5f5e8cbeb2fd8bf",
 "kind": "CONNECTION",
 "about": [
  "mech:admission-boundaries-of-ofa-rsc-atrc-compositions-failed-app"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:admission-boundaries-of-ofa-rsc-atrc-compositions-failed-app",
  "name": "Admission boundaries of OFA/RSC/ATRC compositions (failed applications)",
  "preconditions": "attempt to apply compression/unitriangular bound to the MMW19 merge interface",
  "effect": "negative knowledge: (b1) one-hot merge operators collapsing or non-unipotent; (b2) interface dimension >=2^(Omega(s log s)); (b3) low tensor rank does not imply simultaneous triangularisability (swap+transvection, S3); (b4) Hadamard rank growth 2^k+1 unbounded under kappa; (b5) diagonal !=1 gives exponent >2; (b6) success bit is an AND/threshold outside any chain",
  "limitations": "applies to the straightforward linearisation; promise-restricted merges untested",
  "correctness": "T76 sec.3,6; V9,V10, chain.py; NO_SOURCE_SEQ: manually written mechanism without a proofbook source statement; verification_before=None; a check for typical cut lengths is not a mathematical verification",
  "representations": "admission conditions",
  "interfaces": "OFA-001, RSC-001, ATRC-001",
  "provenance": "T76 2026-11-28; owner mandates OFA-001, RSC-001, ATRC-001; self-verified only, independent verification pending",
  "basis": "CLAIMED",
  "verification": "MANUAL_UNVERIFIED",
  "operations": [
   "rank",
   "composition",
   "decomposition"
  ],
  "guarantees": [
   "exact failure points recorded"
  ]
 },
 "connection": "MECHANISM mech:admission-boundaries-of-ofa-rsc-atrc-compositions-failed-app: negative knowledge: (b1) one-hot merge operators collapsing or non-unipotent; (b2) interface dimension >=2^(Omega(s log s)); (b3) low tensor rank does not imply simultaneous triangularisability (swap+transvection, S3); (b4) Hadamard rank growth 2^k+1 unbounded under kappa; (b5) diagonal !=1 gives exponent >2; (b6) success bit is an AND/threshold outside any chain",
 "origin": "director",
 "prev": "b18bf5492952fcce09d1c279d48a52a3e5d397aaa9f055230c8f3a7c38bcc700",
 "hash": "341b2a04e86c6886a6749ee99d52c3971311318bb40fb97a2809d5d0eb32b213"
}
```
