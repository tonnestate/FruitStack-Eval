# Proofbook seq 19422 — CONNECTION

- key: `2ecd49f4dee2bcd4`
- at: 1795922509.3882134
- mission: director/mechanism-refresh-full-content
- hash: `2aaba56aa49c3f08c1fe4643ff72b53c889a0162ae397f36042bd45c666d6ada` (prev `dd391fdd0cc30067055187841836d0e952e622740b44e3ee80d67d48aa3d1880`)
- graph nodes: PB:2aaba56aa49c3f08c1fe4643ff72b53c889a0162ae397f36042bd45c666d6ada
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19422,
 "at": 1795922509.3882134,
 "problem": "p_vs_np",
 "mission": "director/mechanism-refresh-full-content",
 "key": "2ecd49f4dee2bcd4",
 "kind": "CONNECTION",
 "about": [
  "mech:x17150-seed-floor-proof-of-the-d5-claim-seq-16768-if-a-distr"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x17150-seed-floor-proof-of-the-d5-claim-seq-16768-if-a-distr",
  "name": "x17150 SEED-FLOOR (proof of the D5 claim, seq 16768): if a distribution G on ",
  "preconditions": "SEED-FLOOR (proof of the D5 claim, seq 16768): if a distribution G on {0,1}^k has support size <= M (e.g. seed length l, M = 2^l)",
  "effect": "some AND of t = floor(log2 M) + 1 <= k literals has |Pr_G - Pr_U| >= 2^{-t}: of the 2^t patterns on the first t coordinates at most M < 2^t are hit, a missed pattern has Pr_G = 0 and Pr_U = 2^{-t}.; Hence fooling De Morgan formulas of size >= t with error delta forces log2 M >= log2(1/delta) - 1.; In the D4/AF mechanism (error 2^{-r-2} for r surviving reused gates): seed >= r + 1, and since YES outputs G(z) o rho have circuit size <= N^beta, the support on the star coordinates is <= 2^{O(N^beta log N)}, so r <= O(N^beta log N).; Consequence: every PRG instantiation of AF has polylog(1/delta)-exponent a >= 1 and covers at most N^{beta+o(1)} surviving reused gates; circuits with more surviving reuse must first be reduced by D6'/NORM.",
  "limitations": "none stated in the source; validity beyond its stated scope unverified",
  "correctness": "source status UNVERIFIED_STEP; PROOF_STEP seq 17150 (extraction preserves, never upgrades the status)",
  "representations": "circuit, formula, gate",
  "interfaces": "circuit, formula, gate, bound:size <= M, bound:1 <= k, bound:Pr_U| >= 2^{-t}",
  "provenance": "PROOF_STEP seq 17150 key 1e476880e7f488c1 mission director/closure-exclusions; source completeness CONCLUSION_ONLY; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "UNVERIFIED_STEP",
  "operations": [
   "circuit",
   "formula",
   "gate"
  ],
  "guarantees": [
   "some AND of t = floor(log2 M) + 1 <= k literals has |Pr_G - Pr_U| >= 2^{-t}: of the 2^t patterns on the first t coordinates at most M < 2^t are hit, a missed pattern has Pr_G = 0 and Pr_U = 2^{-t}.",
   "Hence fooling De Morgan formulas of size >= t with error delta forces log2 M >= log2(1/delta) - 1.",
   "In the D4/AF mechanism (error 2^{-r-2} for r surviving reused gates): seed >= r + 1, and since YES outputs G(z) o rho have circuit size <= N^beta, the support on the star coordinates is <= 2^{O(N^beta log N)}, so r <= O(N^beta log N).",
   "Consequence: every PRG instantiation of AF has polylog(1/delta)-exponent a >= 1 and covers at most N^{beta+o(1)} surviving reused gates; circuits with more surviving reuse must first be reduced by D6'/NORM."
  ],
  "bounds": [
   "size <= M",
   "1 <= k",
   "Pr_U| >= 2^{-t}",
   "size >= t",
   "M >= log2(1/delta)",
   "seed >= r",
   "size <= N^beta",
   "is <= 2^{O(N^beta",
   "r <= O(N^beta",
   "a >= 1",
   "N^{beta+o"
  ],
  "assumptions": [
   "SEED-FLOOR (proof of the D5 claim, seq 16768): if a distribution G on {0,1}^k has support size <= M (e.g. seed length l, M = 2^l)"
  ]
 },
 "connection": "MECHANISM mech:x17150-seed-floor-proof-of-the-d5-claim-seq-16768-if-a-distr: some AND of t = floor(log2 M) + 1 <= k literals has |Pr_G - Pr_U| >= 2^{-t}: of the 2^t patterns on the first t coordinates at most M < 2^t are hit, a missed pattern has Pr_G = 0 and Pr_U = 2^{-t}.; Hence fooling De Morgan formulas of size >= t with error delta forces log2 M >= log2(1/delta) - 1.; In the D4/AF mechanism (error 2^{-r-2} for r surviving reused gates): seed >= r + 1, and since YES outputs G(z) o rho have circuit size <= N^beta, the support on the star coordinates is <= 2^{O(N^beta log N)}, so r <= O(N^beta log N).; Consequence: every PRG instantiation of AF has polylog(1/delta)-exponent a >= 1 and covers at most N^{beta+o(1)} surviving reused gates; circuits with more surviving reuse must first be reduced by D6'/NORM.",
 "origin": "director",
 "prev": "dd391fdd0cc30067055187841836d0e952e622740b44e3ee80d67d48aa3d1880",
 "hash": "2aaba56aa49c3f08c1fe4643ff72b53c889a0162ae397f36042bd45c666d6ada"
}
```
