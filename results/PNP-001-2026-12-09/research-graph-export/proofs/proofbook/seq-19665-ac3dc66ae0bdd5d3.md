# Proofbook seq 19665 — CONNECTION

- key: `ac3dc66ae0bdd5d3`
- at: 1795923044.7438748
- mission: director/mechanism-reverify-full-content
- hash: `c01a766881b6496dc0acfeb66999b606ad2a6325502ec54033918194c3b1869e` (prev `424a50acb1864632eabae76465dbaf68ccab4741b533e754f32ea22dbc602d50`)
- graph nodes: PB:c01a766881b6496dc0acfeb66999b606ad2a6325502ec54033918194c3b1869e
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19665,
 "at": 1795923044.7438748,
 "problem": "p_vs_np",
 "mission": "director/mechanism-reverify-full-content",
 "key": "ac3dc66ae0bdd5d3",
 "kind": "CONNECTION",
 "about": [
  "mech:x17964-defect-propagation-owner-verified-o-s-ips-type-certif"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x17964-defect-propagation-owner-verified-o-s-ips-type-certif",
  "name": "x17964 Defect propagation (owner) verified: O(s) IPS-type certificate for D^2",
  "preconditions": "Thm8.1 (owner, checked): for a circuit D with s gates over F2, D^2-D = sum_i Q_i (x_i^2-x_i) formally, with all Q_i computed by one circuit of size O(s).",
  "effect": "Second proof: IKW (NEXP in P/poly => NEXP=MA) and P=NP => MA in Sigma2 = P, which contradicts the hierarchy.; The table holds only in char 2 and differs in char 3.; The A2 counterexample of Thm4 is no barrier for A2 + formal identity + defect certificates; the Thm4 barrier still holds for A2.; A uniform barrier for pieces+IPS would be an IPS lower bound, which implies VP != VNP; so for the extended class neither a saving proof nor an attainable barrier exists without algebraic circuit lower bounds.; A saving needs polynomial-size certificates for the zero pieces on <= 2^n/n^{omega(1)} pieces, and an efficient way to find them (a search problem); this is open.",
  "limitations": "NOT: e(a);; The table holds only in char 2 and differs in char 3.; Cor8.2: C_n = E AND NOT E = E^2-E gets an O(s) certificate, checked by one formal identity test (coRP).; The A2 counterexample of Thm4 is no barrier for A2 + formal identity + defect certificates; the Thm4 barrier still holds for A2.; Classification (search; full texts not read yet): certificates sum g_j f_j + sum h_i(x_i^2-x_i) measured by circuit size are the Grochow-Pitassi Ideal Proof System (FOCS 2014/JACM).; Thm8.1 is a linear-size IPS certificate for the Boolean defect; novelty is not claimed.; Prop8.3: Cor8.2 uses only the syntactic form E(1+E).; For C' = E AND E~ (E~ a structurally different circuit for NOT E), a compact certificate of E+E~+1 in I (circuit equivalence) is needed.; A uniform barrier for pieces+IPS would be an IPS lower bound, which implies VP != VNP; so for the extended class neither a saving proof nor an attainable barrier exists without algebraic circuit lower bounds.; This is a classification, not a premise.; A saving needs polynomial-size certificates for the zero pieces on <= 2^n/n^{omega(1)} pieces, and an efficient way to find them (a search problem); this is open.",
  "correctness": "source status UNVERIFIED_STEP; PROOF_STEP seq 17964 (extraction preserves, never upgrades the status); verification_before_full_content_refresh=UNVERIFIED_STEP; recovered content added to compatibility, effect, guarantees, limitations, preconditions that the originally extracted text lacked",
  "representations": "polynomial, parity, circuit, gate, certificate, hierarchy",
  "interfaces": "polynomial, parity, circuit, gate, certificate, hierarchy, bound:D^2-D, bound:O(s), bound:a^2-a",
  "provenance": "PROOF_STEP seq 17964 key d936e25c9737d9d8 mission director/closure-exclusions; source completeness FULL_STATEMENT; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "REVERIFY_PENDING",
  "operations": [
   "polynomial",
   "parity",
   "circuit",
   "gate",
   "certificate",
   "hierarchy"
  ],
  "invariants": [
   "Cor8.2: C_n = E AND NOT E = E^2-E gets an O(s) certificate, checked by one formal identity test (coRP).",
   "The A2 counterexample of Thm4 is no barrier for A2 + formal identity + defect certificates; the Thm4 barrier still holds for A2."
  ],
  "guarantees": [
   "Second proof: IKW (NEXP in P/poly => NEXP=MA) and P=NP => MA in Sigma2 = P, which contradicts the hierarchy.",
   "The table holds only in char 2 and differs in char 3.",
   "The A2 counterexample of Thm4 is no barrier for A2 + formal identity + defect certificates; the Thm4 barrier still holds for A2.",
   "A uniform barrier for pieces+IPS would be an IPS lower bound, which implies VP != VNP; so for the extended class neither a saving proof nor an attainable barrier exists without algebraic circuit lower bounds.",
   "A saving needs polynomial-size certificates for the zero pieces on <= 2^n/n^{omega(1)} pieces, and an efficient way to find them (a search problem); this is open."
  ],
  "bounds": [
   "D^2-D",
   "O(s)",
   "a^2-a",
   "b^2",
   "O(1)",
   "E^2-E",
   "on <= 2^n/n^{omega(1)}"
  ],
  "compatibility": [
   "Thm8.1 (owner, checked): for a circuit D with s gates over F2, D^2-D = sum_i Q_i (x_i^2-x_i) formally, with all Q_i computed by one circuit of size O(s)."
  ]
 },
 "connection": "MECHANISM mech:x17964-defect-propagation-owner-verified-o-s-ips-type-certif: Second proof: IKW (NEXP in P/poly => NEXP=MA) and P=NP => MA in Sigma2 = P, which contradicts the hierarchy.; The table holds only in char 2 and differs in char 3.; The A2 counterexample of Thm4 is no barrier for A2 + formal identity + defect certificates; the Thm4 barrier still holds for A2.; A uniform barrier for pieces+IPS would be an IPS lower bound, which implies VP != VNP; so for the extended class neither a saving proof nor an attainable barrier exists without algebraic circuit lower bounds.; A saving needs polynomial-size certificates for the zero pieces on <= 2^n/n^{omega(1)} pieces, and an efficient way to find them (a search problem); this is open.",
 "origin": "director",
 "prev": "424a50acb1864632eabae76465dbaf68ccab4741b533e754f32ea22dbc602d50",
 "hash": "c01a766881b6496dc0acfeb66999b606ad2a6325502ec54033918194c3b1869e"
}
```
