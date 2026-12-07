# T179 - Bidirectional invariants and boundary block checks (owner derivation; Claude verification) (2026-11-30)

Author of the derivation: owner (2026-11-30, "Bidirectional Algebraic Invariant Completion"). Verification and Props 179.1–179.3: Claude (Opus 5.5). NOT independently reviewed. P != NP is NOT claimed.
Numbering note: the owner proposed "T178". T178 is already taken (temporal activation, same day), so this note is T179.
Base: T165 (interval interfaces), T175 Lemma 175.2 with the T177 §0 correction, T177 Lemma 177.2, T178 Remark 178.3, T163 §0(b) and Cor 163.3(ii).

## 0. Owner content (recorded)
- Backward recursion: Q_T = Acc, Q_t = U_t^{-1}(Q_{t+1}), and D_U(x) = 1 ⇔ z_0 ∈ Q_0.
- Forward/backward coupling via P_m ⊆ Q_m, with over-approximations P and under-approximations Q.
- δ back-propagation of predicates: q_t(z) = Σ_{z'} q_{t+1}(z')∏(1−(z'_i−U_i(z))²) = q_{t+1}(U(z)).
- Implication identity: q̂(1 − q∘U) ≡ 0.
- Boundary block check:
  - E_H(b) = ∏_ℓ p_ℓ(b)·(1 − q(H(b)));
  - (p_1 ∧ … ∧ p_s ⊨ q∘H) ⇔ ∀b E_H(b) = 0;
  - cost 2^k·poly(n)·(M + T_pred).
- Owner's caveat: this is a sufficient construction for OBL-Ω, not a necessary one.

## 1. Verification (PROVED; checked)
- All formulas in §1–§5 of the owner's text are correct.
- Script `T179/block_check.py` covers:
  - E_H versus semantic entailment on random blocks with k ≤ 5;
  - δ back-propagation on Boolean states with d ≤ 4;
  - P/Q coupling on random transition systems.
  - Output: "block/bidirectional checks 2752 bad 0".
- The block check needs no knowledge of c*. It is universal over the boundary and does not fall under Lemma 175.2, consistent with the owner's correction in T177 §0(a).

## 2. Proposition 179.1 (bidirectional = one forward invariant with a seam; PROVED)
- Suppose the forward and backward conditions hold with seam P_m ⊆ Q̂_m, where Q̂ is the under-approximation satisfying U_t(Q̂_t) ⊆ Q̂_{t+1}.
- Then I_t = P_t for t ≤ m and I_t = Q̂_t for t > m is a forward inductive invariant in the sense of T177 Lemma 177.2:
  - z_0 ∈ I_0;
  - U_t(I_t) ⊆ I_{t+1};
  - I_T ⊆ Acc.
- Conversely, every forward inductive invariant is such a pair, with m = T.
- The verifier's checks are the same local checks in both cases. The order in which the certificate was *constructed* (backward from Acc) does not enter verification.
- Consequence: for set-valued backward statements, the NOT_EXAMINED case of T178 Remark 178.3 is closed. Backward construction adds no verification power beyond forward invariants. It may still be the better way to *find* a coarse invariant within the τ3 construction budget.
- Not covered: backward derivations of single *values* (e.g. "AND output 1 ⇒ inputs 1") inside a set of statements that are true at c*. These remain NOT_EXAMINED.

## 3. Proposition 179.2 (the boundary factor 2^k can move into the ∀ block; PROVED)
- In the Σ3 format the ∀ block may have length 2^{O(n)}; after padding to N = 2^n it is still Σ3^P (T163 §0(b)).
- So the check "∀b E_H(b) = 0" can be split: b goes into the ∀ block, and R checks one b at a time in time M + T_pred.
- Consequence:
  - The owner's row "boundary O(n²) gives 2^{O(n²)}" improves to 2^{O(n)} whenever |∂H| ≤ 2^{O(n)} and M + T_pred ≤ 2^{O(n)}.
  - The binding parameters are the *internal* evaluation cost M + T_pred ≤ τ1 and the boundary *bit length* ≤ 2^{O(n)}. The count 2^k is not binding.
- Under the owner's tighter |j| = O(n³) convention the 2^k factor stays inside R, and the owner's table applies unchanged.

## 4. Proposition 179.3 (what time cuts cost for the universal diagonaliser; PROVED)
- Let blocks be time slabs [t, t+τ1) of the universal computation. A slab boundary is a configuration, of bit length s(n), the space used.
- By Prop 179.2 the slab checks fit τ1 if s(n) ≤ 2^{O(n)}.
- This matches the known necessary consequence T163 Cor 163.3(ii): OBL-Ω already forces the tally form of DTIME(2^{n²}) ⊆ DSPACE(2^{O(n)}). So no new restriction appears.
- What remains is exactly the predicate sequence (I_{kτ1})_k at the slab cuts. It must be coarse, because the exact predicate {z*_t} costs t steps to decide, and its membership must be decidable in τ1. This is T177 Cor 177.3 at slab granularity, i.e. T165 interval interfaces with semantic predicates in place of values.
- Open question, in the owner's form: do the EO elimination rules (forcing, relations, δ-contraction) shrink the semantic content of the cut predicates enough? Concretely: is there, for every accepted x, a sequence of cut predicates with τ1-time membership satisfying Prop 179.1's conditions?

## 5. Status
- Owner §1–§5: PROVED (2752/2752).
- Props 179.1–179.3: PROVED.
- Translation of block checks into EO proof syntax: the block check is a semantic entailment checked by evaluation. It is sound by itself and needs no EO translation for soundness. EO syntax matters only if the verifier is restricted to EO rules (owner §6, to be checked).
- OBL-Ω: OPEN, in the slab form of Prop 179.3. P != NP is NOT claimed.

COMBINATIONS: owner-backward recursion+T177-Lemma177.2 -> RESULT (Prop 179.1 bidirectional = forward invariant with seam; closes set-valued backward case); owner-block check+T163-§0(b) padding -> RESULT (Prop 179.2 2^k into ∀); slab cuts+T163-Cor163.3(ii) -> RESULT (Prop 179.3 space condition already necessary); cut predicates+T165 interfaces -> OPEN (coarse succinct cut predicates = OBL-Ω); value-level backward derivations -> NOT_EXAMINED

## 6. Addendum: owner's "Universal Boundary Certification" (owner message 2026-11-30; proposed as "T179")
- The owner's main point is Prop 179.2 above: boundary assignments b go into the ∀ block, and the form stays Σ3.
  - The owner states it under the |j| = O(n³) address budget, which allows |∂H| = O(n³).
  - Prop 179.2 states it under padding, which allows |∂H| ≤ 2^{O(n)}.
  - Both are correct. It is recorded here as an addendum rather than as a new note, per the owner's rule that no further equivalent formulations should be opened.
- **Verified (PROVED; checked).**
  - On the Boolean boundary cube, the selectors Δ_b(z) = ∏(1−(z_i−b_i)²) are complete (Σ_b Δ_b = 1), orthogonal and idempotent, and Δ_b(z) = 1 ⇔ z = b.
  - On non-Boolean z every Δ_b vanishes, so the partition covers exactly the Boolean cube. This is as the owner states, and it matters for any F_3 extension.
  - Script `T179/partition.py`, output: "partition checks 12207 bad 0".
- **Owner soundness theorem §5 (PROVED).**
  - Induction on ρ_u. The true boundary assignment b* is covered by ∀b, so the case-b* derivation applies, and its premises are true by induction.
  - The verifier never learns b*.
  - Cases b that are inconsistent with the premises need a valid derivation from an inconsistent hypothesis set. This is a syntactic requirement on R_EO, not a soundness issue.
- **Owner consistency condition §7 (PROVED necessary).**
  - ∂H_j must be a function of (x, u, j) and fixed before b is chosen.
  - If v could choose the boundary after seeing b, the ∀ would no longer cover b*.
  - Premises P_{j,b}, rules and multipliers may depend on b, as in T171.
- **Remark 179.4 (PROVED): case splitting adds no verification power.**
  - Case-wise derivations under ∀b are equivalent to the semantic block entailment of §0 checked one case at a time.
  - Their power equals that of block checks with internal cost per case ≤ τ1.
  - The gain is format flexibility: different, smaller derivations per case.
  - It does not bear on the existence question, which is unchanged: coarse cut predicates or invariants with membership decidable in 2^{O(n)} (Prop 179.3, T177 Cor 177.3).
- Embedding the case split into the restricted EO syntax is still to be checked. It is needed only if R is restricted to EO rules.
- OBL-Ω: OPEN. P != NP is NOT claimed.

COMBINATIONS (addendum): owner-∀ boundary+Prop179.2 -> RESULT (same statement; O(n³) or 2^{O(n)} boundary); Δ_b partition -> RESULT (Boolean cube only); ∀b soundness+T171 freedom -> RESULT; boundary fixed by (x,u,j) -> RESULT (necessary); case split vs block check -> RESULT (no extra power, Remark 179.4); compact invariants for D_U -> OPEN

## Corrections 2026-11-30 (owner review; T180 §2)
- Prop 179.3, "no new restriction appears": holds only for a diagonaliser chosen to be space-efficient. T163 Cor 163.3(ii) bounds the space of the language, not of the concrete machine.
- Prop 179.3, "the exact predicate {z*_t} costs t steps to decide": WITHDRAWN. Simulation gives an upper bound only, not a lower bound.
