# andpiv (U1–U4 + P10 + P11): pre-registered predictions — written 2026-12-05 before any run (INTERN)

Program: `checks/t316/src/bin/andpiv.rs`.
- U1/U2 Cl (Q₀ extraction + Gauss substitution);
- U3 pivot search §23.20(4);
- U4 polar contraction §23.19(D);
- P10 control set (owner, message 2026-12-05 #3);
- P11 syndrome correction (owner, message 2026-12-05 #4).

Every step is solution-bijective, so the selftest asserts #Sol(residual) = #Sol(F) by brute force.

Status of the input claims:
- U1–U4 BEWIESEN (T363, Lean).
- P10 and P11 are owner proofs. They are analytic, not yet independently checked. Claude checked P11 Satz D by hand (minimal correction = implication closure of ≤ h source components), no gap found.
- The selftest is the first empirical check of P10/P11 soundness.

Each prediction row gives the outcome, what follows, and the next action.

| # | Probe | n (runs) | Prediction (prior) | Outcome → conclusion → next action |
|---|---|---|---|---|
| A1 | `andpiv selftest` (same 600 instances as factorsel selftest, n 10–18) | 600, deterministic | counts equal 600/600, 0 unsound, P10/P11 never refute a SAT instance (0.70; first-run implementation bugs are the main risk) | assert failure → implementation bug unless traced to P10/P11 logic; then that theorem is FALSIFIED → ledger |
| A2 | A1 with `ANDCHK=1` | 600 | 0 contraction-identity failures (0.80) | failure → U4 relinearisation bug (code, not theorem; Lean covers the theorem) |
| A3 | A1 with `ANDEX=1` (exhaustive directions, d ≤ 14) | all find_pivot calls | exmiss = 0 (0.60; the C^⊥ restriction of D_C is the least checked part) | exmiss > 0 → either code bug or §23.20(4) candidate list incomplete → inspect a minimal case before any claim |
| A4 | `fam cex1` (§23.20(3)) | 1 | #Sol 9 → residual #Sol 9; ≥ 1 pivot (0.85) | no pivot → search bug (the pivot p+uv is known) |
| A5 | `fam cex2` (§23.21(1)) | 1 | pivot, then Cl extracts v = 0; #Sol preserved (0.80) | as A4 |
| B1 | `fam owner r` (owner F_G on the ladder C_r×K₂, r ∈ {4,6,8,10,12}) | 5 | extracted = 0 and pivots = 0, as the owner derived (0.70). P10 succeeds (0.60; my RREF basis need not be the owner's basis {z_u, h}). P11 over limit (h = 2r−1) (0.90) | pivots > 0 → owner claim "0 AND pivots" FALSIFIED for this family → register |
| B2 | `fam prism r`, r ∈ {4,…,12} | 9 | Cl adds nothing beyond parity (hull exact, register §B) (0.75). Residual m > 0 (0.80). P10 sat (0.70) | m = 0 → U alone solves the prism family |
| B3 | `fam sel r seed` (Q-S1 analogue), r ∈ {10, 20}, seeds 1–3 | 6 | U1–U4 do not fix s (0.70). P10 outcome: no prior direction (0.50) | outcome recorded only, no claim about COMMIT (Q-S1 concerns factorsel COMMIT; it is run separately, C1) |
| B4 | `fam tseitin r` (Q-T1), r ∈ {2,3,4,6} | 4 | Cl recovers the vertex parities as affine consequences in edge variables (0.40). Residual m = 0 (0.30) | m = 0 → Q-T1 answered positively for this gadget |
| C1 | factorsel V* with CSPLIT on `r13-n150-m97-2` (env PHASE FORCE2 RETRACT ALLV CSPLIT COMMIT) | 1 (deterministic) | Sat (0.55); stall otherwise | Sat closes the single known n150 stall (evidence only, no theorem) |
| C2 | `andpiv r13-n150-m97-2` | 1 | finishes in < 600 s (0.6); residual m > 0 (0.85); P10 over limit (0.6) | recorded |

No outcome of A–C is evidence for COV(U). A positive result on a family is evidence for that family only.

## Results (2026-12-05, after the table above was written; no prediction was edited)

Reproduce:
- Build: `cd checks/t316 && cargo build --release --bin andpiv`.
- Runs: each under `systemd-run --scope -p MemoryMax=6G -p MemorySwapMax=0`.
- The A-runs are deterministic (fixed RNG, same 600 instances as the factorsel selftest).

| # | Result | Verdict |
|---|---|---|
| A1 | `selftest`: 600/600 residual counts equal brute force; 0 unsound answers. SAT 442 = 104 solved by U1–U4 alone (m = 0) + 338 by P10. UNSAT 158, all refuted by Cl. P10/P11 never refuted a SAT instance; P11 solved 303 and was over the limit (h > 3) on 35. 31 pivots, 646 extracted equations | CONFIRMED |
| A2 | `ANDCHK=1 selftest`: 0 contraction-identity failures over the 31 contractions | CONFIRMED |
| A3 | `ANDEX=1 selftest`: exmiss 0/354. The candidate search of §23.20(4) found a pivot whenever the exhaustive search over all directions did (d ≤ 14) | CONFIRMED (evidence, n ≤ 18) |
| A4 | `fam cex1`: #Sol 9 → 9, 1 pivot, residual uw, vt (d = 4, m = 2) | CONFIRMED |
| A5 | `fam cex2`: 1 pivot, then Cl extracts v = 0; #Sol 2 → 2; residual m = 0 | CONFIRMED |
| B1 | `fam owner r`, r = 4…40: extracted 0 and pivots 0 for all r. P10 sat with \|C\| = 2 for all r. P11 over (h = 2r − 1) | CONFIRMED. The owner claims "no affine consequences, no AND pivot" hold for r ≤ 40 (evidence). P10 is polynomial on this family with my RREF basis |
| B2 | `fam prism r`, r = 4…40: odd r gives 1 extracted equation and h = 0, so P11 is sat. Even r gives \|C\| = r and h = r − 1, so P10 and P11 exceed their limits from r = 24; pivots 0 | Prediction "P10 sat" FALSIFIED for even r ≥ 24 with the RREF basis. P5 (matching on the input) still covers the family; P10 is basis-dependent and no better basis was searched |
| B3 | `fam sel r`, r = 10, 20, 40, 80: all SAT solved (P10 \|C\| ≤ 16, or m = 0 at r = 40); pivots 0 | recorded. Says nothing about COMMIT (Q-S1) |
| B4 | `fam tseitin r` (ladder, all charges 1), r = 3…20: Cl extracts only 1 equation. The residual has dimension d = 3r while log₂#Sol = r + 1 (r = 3: d = 9, #Sol = 16; r = 4: d = 12, #Sol = 32). So the vertex parities, which are valid affine consequences (`DX.sound_det`), are **not** recovered. pivots 0; P10 \|C\| = 3r (blocked from r = 8); P11 h = 8r | **Q-T1 answered negatively for Cl (§16 Q₀ extraction):** U1 does not recover the parity structure from the Exact-One gadget, and aff(Sol) ⊊ S. Not tested: factorsel propagate+FORCE2 |
| C1 | factorsel V* (PHASE FORCE2 RETRACT ALLV CSPLIT COMMIT) on `checks/instances/r13-n150-m97-2-unl.cnf` (sha256 prefix ac9ba34cdb1dd8ec): **RESULT Sat, 102.36 s**, witness asserted against the CNF, forcing2 = 47 | CONFIRMED. The only known n150 stall is closed by V* (one run, evidence) |
| C2 | `andpiv` on `m97-2`: Cl extracts 0, pivots 0, Blocked; d = 53, m = 97, P10 \|C\| = 30, P11 h = 61, b = 13 (unoptimised order) | recorded. andpiv lacks U5/U6 (FORCE2 alone fixes 47 equations in factorsel) |

Ledger:
- **DO-NOT-RE-ATTACK:** "Cl (Q₀) recovers Tseitin parities from the Exact-One gadget" (B4).
- **OFFEN:** whether a basis or order search makes \|C\| or b sublinear on prism-even and Tseitin-ladder. Neither was searched.

## Round D: absorption + P12 + P10 basis search — predictions written 2026-12-05 before any run

New in this round:
- P12 = syndrome tree composition with recursive affine absorption (owner §7–§10). The decomposition is a caterpillar in BFS order, so b_NL is an **upper bound for this order only**. minbal_NL is the smallest balanced-prefix cut value in that order; it is a hint, not a lower bound.
- P10 basis search: `BSEEDS` random independent subsets of the factor forms.
- New families:
  - `tseitx nv seed`: Tseitin, all charges 1, on a random connected cubic graph (pairing model), Exact-One gadget encoding.
  - `col3 nv seed`: owner 3-colouring product system on a random cubic graph. SAT by Brooks.

| # | Probe | n | Prediction (prior) | Outcome → conclusion |
|---|---|---|---|---|
| D1 | `selftest` (P12 always evaluated) | 600 | 0 unsound; P12 never refutes a SAT instance; every P12 witness checks (0.75) | failure → code bug or absorption/composition theorem falsified → minimal case |
| D2 | `fam tseitin r`, r = 4…20 | 5 | b_NL stays ≤ 8 for all r, and P12 sat (0.60) | linear b_NL → our order/absorption does not realise the ladder's small width |
| D3 | `fam prism r` even, r = 8…40; `BSEEDS=20` | 5 | P12 sat with constant b_NL (0.60). Basis search gives \|C\|min < r (0.40) | P10 failure at even r is basis-dependent iff \|C\|min drops |
| D4 | `fam tseitx nv s`, nv = 10, 20, 30, 40, seeds 1–2 | 8 | absorption does not absorb all groups (0.75); b_NL grows roughly linearly (0.70); minbal_NL grows (0.65) | b_NL small → the gadget encoding of expander Tseitin is covered by P12 (evidence) |
| D5 | `fam col3 nv s`, nv = 10, 20, 30, 40, seeds 1–2 | 8 | absorbed = 0 (owner derivation) (0.80); b_NL roughly linear (0.80); P12 over the cap for nv ≥ 30 (0.70) | absorbed > 0 → owner claim "absorption does not start" FALSIFIED |
| D6 | `andpiv` on `checks/instances/r13-n150-m97-2-unl.cnf` | 1 | P12 over the cap (0.60) | recorded |

## Round D results (2026-12-05, after the D table; no prediction edited)

Reproduce: as above; D-runs `systemd-run --scope -p MemoryMax=6G -p MemorySwapMax=0 timeout 900 target/release/andpiv fam <family> <r>`; P12CAP default 18.

| # | Result | Verdict |
|---|---|---|
| D1 | `selftest`: 600/600 counts equal, 0 unsound; P12 sat on all 338 blocked SAT instances, 0 refutations, every witness checked | CONFIRMED (evidence, n ≤ 18) |
| D2 | `tseitin r` = 4, 8, 12, 16, 20: absorbed 0; b_NL = 10, 18, 26, 34, 42 (≈ 2r+2) in the BFS caterpillar; P12 sat r ≤ 8, over cap from r = 12. Control `HALFCUT=1`: f at the natural half-ladder cut = 3 for all r | Prediction FALSIFIED for the BFS order. The linear b_NL is an artifact of the order: the structural cut value is constant (3). Absorption contributes nothing on this family |
| D3 | `BSEEDS=20 prism r` even, r = 8…40: P12 sat, b_NL = 5 (minbal 4) constant. Basis search: \|C\|min = 2 for r = 24, 32, 40 (RREF basis gave r) | CONFIRMED: P12 covers even prisms; the P10 failure of B2 was basis-dependent |
| D4, D5 | not run. Owner redirect 2026-12-05: expander Tseitin / 3-colouring are settled by T272 §4 + WStarLower (no repetition) | cancelled |
| D6 | not run (andpiv lacks U5/U6; uninformative for "blocked after all operators") | cancelled |

Ledger:
- **RETRACTION (Claude):** ~~"w*(F(G)) = 2tw(G)+1: only the lower bound is formalised; equality BEDINGT"~~. Checked 2026-12-05: `formal/wstar/WStarLower.lean` proves `PNP001.wstar_eq_iff` (∃ kernel basis over GF(3) with coefficient treewidth ≤ 2k+1 ⇔ tw(G) ≤ k), 0 sorry, no native_decide, axioms [propext, Classical.choice, Quot.sound] (compiled with Lean 4.35.0 + /opt/lean-mathlib). Status BEWIESEN, scope: colouring kernel F(G) only. The file is untracked in git (no commit hash). T272 Thm 4.3(iii) relies on R–S bw/tw from memory and stays BEDINGT; the Lean equality does not need it.
- DO-NOT-RE-ATTACK: expander separation / width invariance for the colouring encoding (T272 §4, WStarLower).
- OFFEN: a better-than-BFS decomposition for P12 (D2 shows the order dominates b_NL).
