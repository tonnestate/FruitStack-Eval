# Proofbook seq 19439 — CONNECTION

- key: `d3fc4da24db3addb`
- at: 1795922514.839951
- mission: director/mechanism-refresh-full-content
- hash: `d64c73029a2bc402854ea023dc5cd68664ee431ea566b281de0a56ed4d569837` (prev `31ccb90704606874b5d4a0cec6f1e99f9399dc8858fa85c3454cb4e59c238a04`)
- graph nodes: PB:d64c73029a2bc402854ea023dc5cd68664ee431ea566b281de0a56ed4d569837
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19439,
 "at": 1795922514.839951,
 "problem": "p_vs_np",
 "mission": "director/mechanism-refresh-full-content",
 "key": "d3fc4da24db3addb",
 "kind": "CONNECTION",
 "about": [
  "mech:x17222-nonadapt-lb-owner-derivation-2026-11-26-director-chec"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x17222-nonadapt-lb-owner-derivation-2026-11-26-director-chec",
  "name": "x17222 NONADAPT-LB (owner derivation 2026-11-26, director check;",
  "preconditions": "no explicit assumption found in the source statement",
  "effect": "Counting gives y in {0,1}^B with CC(y) > b; x^(I) = y on block I, 0 elsewhere, has CC(x^(I)) >= CC(y) > b (restriction), so every x^(I) is a Gap-MCSP[a,b] NO instance.; If a sample J sees <= r = Theta(a/m) positions of I, one equality test of O(m) gates per observed one gives an a-circuit consistent with x^(I) on J, so the partial-consistency test accepts.; E_I|J n I| = tB/N, Markov: Pr_I[|J n I| > r] <= tB/(N r) = O(t m^3/N); for J random but independent of the input, averaging gives a fixed NO instance rejected with probability O(t m^3/N).; Hence t = Omega(N/(log N)^3) for constant rejection.; Director extensions: (i) the bound holds for EVERY non-adaptive tester with perfect completeness (any view consistent with a YES table must be accepted), not only for the consistency rule;; (ii) ADAPTIVE one-sided testers: on x^(I) the run equals the run on 0^N (a YES instance) until a query hits I, so t = Omega(N/B) = Omega(N^{1-beta}/log N).; Scope: excludes sublinear single-sample consistency for plain Gap-MCSP (consistent with the closed sampling route: tau = Theta(b/m) there needs t = Theta(N m)); does NOT constrain input-dependent anti-checkers or families of anti-checkers (an AND over a family needs total sample size >= N/polylog, below the trivial formula size N).",
  "limitations": "Director extensions: (i) the bound holds for EVERY non-adaptive tester with perfect completeness (any view consistent with a YES table must be accepted), not only for the consistency rule;; Scope: excludes sublinear single-sample consistency for plain Gap-MCSP (consistent with the closed sampling route: tau = Theta(b/m) there needs t = Theta(N m)); does NOT constrain input-dependent anti-checkers or families of anti-checkers (an AND over a family needs total sample size >= N/polylog, below the trivial formula size N).",
  "correctness": "source status UNVERIFIED_STEP; PROOF_STEP seq 17222 (extraction preserves, never upgrades the status)",
  "representations": "restriction, counting, sampling, circuit, formula, gate",
  "interfaces": "restriction, counting, sampling, circuit, formula, gate, bound:N^beta, bound:Theta(b m), bound:CC(x^(I)) >= CC(y)",
  "provenance": "PROOF_STEP seq 17222 key d09a13541fd385e7 mission director/closure-exclusions; source completeness CONCLUSION_ONLY; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "UNVERIFIED_STEP",
  "operations": [
   "restriction",
   "counting",
   "sampling",
   "circuit",
   "formula",
   "gate"
  ],
  "guarantees": [
   "Counting gives y in {0,1}^B with CC(y) > b; x^(I) = y on block I, 0 elsewhere, has CC(x^(I)) >= CC(y) > b (restriction), so every x^(I) is a Gap-MCSP[a,b] NO instance.",
   "If a sample J sees <= r = Theta(a/m) positions of I, one equality test of O(m) gates per observed one gives an a-circuit consistent with x^(I) on J, so the partial-consistency test accepts.",
   "E_I|J n I| = tB/N, Markov: Pr_I[|J n I| > r] <= tB/(N r) = O(t m^3/N); for J random but independent of the input, averaging gives a fixed NO instance rejected with probability O(t m^3/N).",
   "Hence t = Omega(N/(log N)^3) for constant rejection.",
   "Director extensions: (i) the bound holds for EVERY non-adaptive tester with perfect completeness (any view consistent with a YES table must be accepted), not only for the consistency rule;",
   "(ii) ADAPTIVE one-sided testers: on x^(I) the run equals the run on 0^N (a YES instance) until a query hits I, so t = Omega(N/B) = Omega(N^{1-beta}/log N).",
   "Scope: excludes sublinear single-sample consistency for plain Gap-MCSP (consistent with the closed sampling route: tau = Theta(b/m) there needs t = Theta(N m)); does NOT constrain input-dependent anti-checkers or families of anti-checkers (an AND over a family needs total sample size >= N/polylog, below the trivial formula size N)."
  ],
  "bounds": [
   "N^beta",
   "Theta(b m)",
   "CC(x^(I)) >= CC(y)",
   "sees <= r",
   "Theta(a/m)",
   "O(m)",
   "O(t m^3/N)",
   "Omega(N/(log N)",
   "Omega(N/B)",
   "Omega(N^{1-beta}/log N)",
   "Theta(b/m)",
   "Theta(N m)",
   "size >= N/polylog"
  ]
 },
 "connection": "MECHANISM mech:x17222-nonadapt-lb-owner-derivation-2026-11-26-director-chec: Counting gives y in {0,1}^B with CC(y) > b; x^(I) = y on block I, 0 elsewhere, has CC(x^(I)) >= CC(y) > b (restriction), so every x^(I) is a Gap-MCSP[a,b] NO instance.; If a sample J sees <= r = Theta(a/m) positions of I, one equality test of O(m) gates per observed one gives an a-circuit consistent with x^(I) on J, so the partial-consistency test accepts.; E_I|J n I| = tB/N, Markov: Pr_I[|J n I| > r] <= tB/(N r) = O(t m^3/N); for J random but independent of the input, averaging gives a fixed NO instance rejected with probability O(t m^3/N).; Hence t = Omega(N/(log N)^3) for constant rejection.; Director extensions: (i) the bound holds for EVERY non-adaptive tester with perfect completeness (any view consistent with a YES table must be accepted), not only for the consistency rule;; (ii) ADAPTIVE one-sided testers: on x^(I) the run equals the run on 0^N (a YES instance) until a query hits I, so t = Omega(N/B) = Omega(N^{1-beta}/log N).; Scope: excludes sublinear single-sample consistency for plain Gap-MCSP (consistent with the closed sampling route: tau = Theta(b/m) there needs t = Theta(N m)); does NOT constrain input-dependent anti-checkers or families of anti-checkers (an AND over a family needs total sample size >= N/polylog, below the trivial formula size N).",
 "origin": "director",
 "prev": "31ccb90704606874b5d4a0cec6f1e99f9399dc8858fa85c3454cb4e59c238a04",
 "hash": "d64c73029a2bc402854ea023dc5cd68664ee431ea566b281de0a56ed4d569837"
}
```
