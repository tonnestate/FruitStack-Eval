# Proofbook seq 19587 — CONNECTION

- key: `dafd53cf77c8b5fb`
- at: 1795923017.381451
- mission: director/mechanism-reverify-full-content
- hash: `372894b1d15958740c26d2c826ef85db61c2d1cd54896bc03e63a37c3f1da263` (prev `840eb88e4d4e4223d84e4ae6f944f33a79f52dc92531b794c749e9cc11a2ca3d`)
- graph nodes: PB:372894b1d15958740c26d2c826ef85db61c2d1cd54896bc03e63a37c3f1da263
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19587,
 "at": 1795923017.381451,
 "problem": "p_vs_np",
 "mission": "director/mechanism-reverify-full-content",
 "key": "dafd53cf77c8b5fb",
 "kind": "CONNECTION",
 "about": [
  "mech:x5192-theorem-16-invariance-cell-m9b-report-section-16-indep"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x5192-theorem-16-invariance-cell-m9b-report-section-16-indep",
  "name": "x5192 THEOREM 16 (invariance cell M9b; report section 16; independently revi",
  "preconditions": "no explicit assumption found in the source statement",
  "effect": "THEOREM 16 (invariance cell M9b; report section 16; independently reviewed 2026-11-20): Lemma M9b' (external repair: rank of P_F = prod(1 - Q_D) across a cut >= 2^K for K variable-disjoint crossing clauses when a substitution with transcendental parameters leaves only one-sided non-zero other factors) and a selector scheme for Psi_n (straddling non-M Phi1 selectors := 0, others generic) give rank(P_Psi) >= 2^{Omega(n)} at a prefix cut of EVERY order; hence every certificate 1 - prod(1 - y) + sum z_i h_i of Psi_n has width >= 2^{Omega(n)}/poly(n).; Assumptions: a clause of width >= 2, N >= 2k.",
  "limitations": "THEOREM 16 (invariance cell M9b; report section 16; independently reviewed 2026-11-20): Lemma M9b' (external repair: rank of P_F = prod(1 - Q_D) across a cut >= 2^K for K variable-disjoint crossing clauses when a substitution with transcendental parameters leaves only one-sided non-zero other factors) and a selector scheme for Psi_n (straddling non-M Phi1 selectors := 0, others generic) give rank(P_Psi) >= 2^{Omega(n)} at a prefix cut of EVERY order; hence every certificate 1 - prod(1 - y) + sum z_i h_i of Psi_n has width >= 2^{Omega(n)}/poly(n).; Meaning: structural (selector structure of the order lift, independent of the hardness of phi); excludes only the canonical product certificate; general full roABP-IPS (rest of M9) stays OPEN.; Optional open: rank of P_phi at the gadget cut with overlapping supports.",
  "correctness": "source status REVIEW_VERIFIED; VERIFICATION seq 5192 (extraction preserves, never upgrades the status); verification_before_full_content_refresh=REVIEW_VERIFIED; recovered content added to effect, guarantees, limitations that the originally extracted text lacked",
  "representations": "rank, product, certificate",
  "interfaces": "rank, product, certificate, bound:cut >= 2^K, bound:rank(P_Psi) >= 2^{Omega(n)}, bound:width >= 2^{Omega(n)}/poly(n).",
  "provenance": "VERIFICATION seq 5192 key 16ed7bfb3edb765c mission director/synthesis; source completeness FULL_STATEMENT; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "REVERIFY_PENDING",
  "operations": [
   "rank",
   "product",
   "certificate"
  ],
  "guarantees": [
   "THEOREM 16 (invariance cell M9b; report section 16; independently reviewed 2026-11-20): Lemma M9b' (external repair: rank of P_F = prod(1 - Q_D) across a cut >= 2^K for K variable-disjoint crossing clauses when a substitution with transcendental parameters leaves only one-sided non-zero other factors) and a selector scheme for Psi_n (straddling non-M Phi1 selectors := 0, others generic) give rank(P_Psi) >= 2^{Omega(n)} at a prefix cut of EVERY order; hence every certificate 1 - prod(1 - y) + sum z_i h_i of Psi_n has width >= 2^{Omega(n)}/poly(n).",
   "Assumptions: a clause of width >= 2, N >= 2k."
  ],
  "bounds": [
   "cut >= 2^K",
   "rank(P_Psi) >= 2^{Omega(n)}",
   "width >= 2^{Omega(n)}/poly(n).",
   "width >= 2",
   "N >= 2k."
  ]
 },
 "connection": "MECHANISM mech:x5192-theorem-16-invariance-cell-m9b-report-section-16-indep: THEOREM 16 (invariance cell M9b; report section 16; independently reviewed 2026-11-20): Lemma M9b' (external repair: rank of P_F = prod(1 - Q_D) across a cut >= 2^K for K variable-disjoint crossing clauses when a substitution with transcendental parameters leaves only one-sided non-zero other factors) and a selector scheme for Psi_n (straddling non-M Phi1 selectors := 0, others generic) give rank(P_Psi) >= 2^{Omega(n)} at a prefix cut of EVERY order; hence every certificate 1 - prod(1 - y) + sum z_i h_i of Psi_n has width >= 2^{Omega(n)}/poly(n).; Assumptions: a clause of width >= 2, N >= 2k.",
 "origin": "director",
 "prev": "840eb88e4d4e4223d84e4ae6f944f33a79f52dc92531b794c749e9cc11a2ca3d",
 "hash": "372894b1d15958740c26d2c826ef85db61c2d1cd54896bc03e63a37c3f1da263"
}
```
