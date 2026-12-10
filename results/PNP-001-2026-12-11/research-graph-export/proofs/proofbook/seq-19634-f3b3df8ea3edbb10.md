# Proofbook seq 19634 — CONNECTION

- key: `f3b3df8ea3edbb10`
- at: 1795923034.7198813
- mission: director/mechanism-reverify-full-content
- hash: `5d8885528cf77a5f56c4209d7cd60e831b71566f7d87723c3ffd1c365e20f948` (prev `12baac8bddae18c96f8f491be3d517622e808275f5868981e9adf1aae495cb69`)
- graph nodes: PB:5d8885528cf77a5f56c4209d7cd60e831b71566f7d87723c3ffd1c365e20f948
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19634,
 "at": 1795923034.7198813,
 "problem": "p_vs_np",
 "mission": "director/mechanism-reverify-full-content",
 "key": "f3b3df8ea3edbb10",
 "kind": "CONNECTION",
 "about": [
  "mech:x17256-sep-merge-lb-owner-derivation-2026-11-26-director-che"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x17256-sep-merge-lb-owner-derivation-2026-11-26-director-che",
  "name": "x17256 SEP-MERGE-LB (owner derivation 2026-11-26, director checked;",
  "preconditions": "no explicit assumption found in the source statement",
  "effect": "Any realisation F = OR_{sigma in {0,1}^w} AND_{j<=q} F_{j,sigma}(x_j) (arbitrary local F_{j,sigma}) needs w >= B/2 = Omega_beta(N^beta) for q = C_beta m.; Proof checked: B = Theta(a log a) a power of 2 with every B-bit table of circuit size <= a (Lupanov); the periodic tables y^{N/B} are 2^B YES instances (the circuit reads only the low log B index bits); blocks are dyadic of size >= B, so each block contains whole periods and distinct y give distinct block restrictions; a sigma accepting k patterns accepts their k^q block-wise mixtures (product of the A_{j,sigma}), none of which may be a NO instance, and at most 2^{O(b log b)} tables have CC <= b, so k <= 2^{O(b log b / q)} <= 2^{B/2} for q = C_beta m; hence 2^w >= 2^{B/2}.; SCOPE: (1) block-faithful: after fixing sigma no condition reads two blocks; the recursive elimination of SEP-ELIM-LB flattens by distributivity to this form with w <= (#leaves) W_path, so with leaves = blocks W_path >= Omega_beta(N^beta / log N).",
  "limitations": "Proof checked: B = Theta(a log a) a power of 2 with every B-bit table of circuit size <= a (Lupanov); the periodic tables y^{N/B} are 2^B YES instances (the circuit reads only the low log B index bits); blocks are dyadic of size >= B, so each block contains whole periods and distinct y give distinct block restrictions; a sigma accepting k patterns accepts their k^q block-wise mixtures (product of the A_{j,sigma}), none of which may be a NO instance, and at most 2^{O(b log b)} tables have CC <= b, so k <= 2^{O(b log b / q)} <= 2^{B/2} for q = C_beta m; hence 2^w >= 2^{B/2}.; Type: nondeterministic q-party number-in-hand cover / fooling-set bound; novelty not checked.; (2) NOT a formula lower bound: formula size corresponds to Karchmer-Wigderson games (seq 3616), not to rectangle covers; the owner's equality example (cover 2^B, formula O(qB)) shows the gap.; MECHANISM EXCLUDED (on confirmation): block-faithful separator / conditional-state enumeration, including a conditional S0290-style score convolution over shared variables in the OR_sigma AND_j form, as an exponent-gaining conversion for Gap-MCSP.",
  "correctness": "source status UNVERIFIED_STEP; PROOF_STEP seq 17256 (extraction preserves, never upgrades the status); verification_before_full_content_refresh=UNVERIFIED_STEP; recovered content added to effect, guarantees, limitations that the originally extracted text lacked",
  "representations": "product, elimination, restriction, convolution, period, circuit, formula",
  "interfaces": "product, elimination, restriction, convolution, period, circuit, formula, bound:N^beta, bound:AND_{j<=q}, bound:w >= B/2",
  "provenance": "PROOF_STEP seq 17256 key a6fc9a90b9ae87cd mission director/closure-exclusions; source completeness CONCLUSION_ONLY; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "REVERIFY_PENDING",
  "operations": [
   "product",
   "elimination",
   "restriction",
   "convolution",
   "period",
   "circuit",
   "formula"
  ],
  "guarantees": [
   "Any realisation F = OR_{sigma in {0,1}^w} AND_{j<=q} F_{j,sigma}(x_j) (arbitrary local F_{j,sigma}) needs w >= B/2 = Omega_beta(N^beta) for q = C_beta m.",
   "Proof checked: B = Theta(a log a) a power of 2 with every B-bit table of circuit size <= a (Lupanov); the periodic tables y^{N/B} are 2^B YES instances (the circuit reads only the low log B index bits); blocks are dyadic of size >= B, so each block contains whole periods and distinct y give distinct block restrictions; a sigma accepting k patterns accepts their k^q block-wise mixtures (product of the A_{j,sigma}), none of which may be a NO instance, and at most 2^{O(b log b)} tables have CC <= b, so k <= 2^{O(b log b / q)} <= 2^{B/2} for q = C_beta m; hence 2^w >= 2^{B/2}.",
   "SCOPE: (1) block-faithful: after fixing sigma no condition reads two blocks; the recursive elimination of SEP-ELIM-LB flattens by distributivity to this form with w <= (#leaves) W_path, so with leaves = blocks W_path >= Omega_beta(N^beta / log N)."
  ],
  "bounds": [
   "N^beta",
   "AND_{j<=q}",
   "w >= B/2",
   "Theta(a log a)",
   "size <= a",
   "y^{N/B}",
   "size >= B",
   "k^q",
   "O(b log b)",
   "CC <= b",
   "k <= 2^{O(b",
   "q)} <= 2^{B/2}",
   "2^w >= 2^{B/2}.",
   "w <= (",
   "W_path >= Omega_beta(N^beta",
   "O(qB)"
  ]
 },
 "connection": "MECHANISM mech:x17256-sep-merge-lb-owner-derivation-2026-11-26-director-che: Any realisation F = OR_{sigma in {0,1}^w} AND_{j<=q} F_{j,sigma}(x_j) (arbitrary local F_{j,sigma}) needs w >= B/2 = Omega_beta(N^beta) for q = C_beta m.; Proof checked: B = Theta(a log a) a power of 2 with every B-bit table of circuit size <= a (Lupanov); the periodic tables y^{N/B} are 2^B YES instances (the circuit reads only the low log B index bits); blocks are dyadic of size >= B, so each block contains whole periods and distinct y give distinct block restrictions; a sigma accepting k patterns accepts their k^q block-wise mixtures (product of the A_{j,sigma}), none of which may be a NO instance, and at most 2^{O(b log b)} tables have CC <= b, so k <= 2^{O(b log b / q)} <= 2^{B/2} for q = C_beta m; hence 2^w >= 2^{B/2}.; SCOPE: (1) block-faithful: after fixing sigma no condition reads two blocks; the recursive elimination of SEP-ELIM-LB flattens by distributivity to this form with w <= (#leaves) W_path, so with leaves = blocks W_path >= Omega_beta(N^beta / log N).",
 "origin": "director",
 "prev": "12baac8bddae18c96f8f491be3d517622e808275f5868981e9adf1aae495cb69",
 "hash": "5d8885528cf77a5f56c4209d7cd60e831b71566f7d87723c3ffd1c365e20f948"
}
```
