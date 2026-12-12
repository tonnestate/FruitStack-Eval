# T164 - Event representation with last-access links (owner computation) and its exact position (Opus 5.5, 2026-11-30)

Origin:
- §1–§5 of the owner's message of 2026-11-30 are the **owner's own derivation and computation**: diagonal language D with budget B(n) = 2^{2n²}; U = H·A; the F_2 elimination of tape variables; last-access links; the binary-counter check (owner script, not in this repository).
- Verification and §2–§4 below: Claude (Opus 5.5). NOT independently reviewed.
- No claim that P != NP is proved.

## 1. Verification of the owner's derivation
- **D:** D(x) = 1 iff M_e(x) does not accept within B(n) = 2^{2n²}.
  - D ∈ DTIME(2^{n³}) (universal simulation, polynomial overhead).
  - D ∉ DTIME(2^{n²}) (standard diagonal argument; the slack 2^{2n²} absorbs the simulation constant).
  - Status: PROVED (standard). This is the T163 D_sp scheme with a different budget.
- **Σ_{p,q,a} U_{t,p,q,a} = 1:** correct (one head, one read symbol).
- **F_2 tape recursion and closed form:** correct.
  - At the head cell, A_b changes by −[a=b] + [w=b], which equals + over F_2 on {0,1}. The case a = b = w gives 1+1+1 = 1.
  - Telescoping gives the owner's closed form.
  - The identity holds on Boolean computation values, not as a polynomial identity for arbitrary U.
- **Last-access formula:** correct.
  - a_t = A_0(p_t) if ℓ(t) = −1, and a_t = w(q_{ℓ(t)}, a_{ℓ(t)}) otherwise, together with q_{t+1} = δ_Q, p_{t+1} = p_t + δ_P.
  - Consistency: p_{ℓ(t)} = p_t and ∀s ∈ (ℓ(t), t): p_s ≠ p_t; for ℓ(t) = −1, ∀s < t: p_s ≠ p_t.
  - Soundness by induction on t: each read symbol is the true tape content, because the last write to p_t is at ℓ(t).
- **Counter formulas:**
  - s(v) = 4v − 2·popcount(v) is consistent with an increment cost of 2(c+1) for c trailing ones, via Legendre's identity Σ_{u≤v} ν_2(u) = v − popcount(v).
  - T(r) = 2^{r+2} − r − 3 and N_j(v) depend on the owner's overflow and visit convention. They were not re-derived here because the machine specification is not in the repository. The owner reports 32,646 events and links checked with 0 deviations.
- **Prior art (cited from memory, not re-read this session):**
  - The event/transcript representation with last-access (sorting-by-position) consistency is the classical device behind quasi-linear Cook–Levin reductions (Cook 1988; Gurevich–Shelah 1989; Robson 1991; Schnorr).
  - The owner's F_2 elimination and the counter's closed-form addressing are the owner's own calculations.

## 2. Exact position of the event representation (PROVED)
**Proposition 164.1 (Σ2 form).**
- Statement: suppose for every accepted x there are circuits E_x: t ↦ (p_t, q_t, a_t) and Λ_x: t ↦ ℓ(t) of size S. Then x ∈ D ⇔ ∃(E, Λ) ∀(t, s) [local transition check ∧ link check ∧ final state accepts].
- Resources: |t|, |s| = O(n²); check time poly(n)·S. So S = 2^{O(n)} gives Σ2E, and the T124 contradiction under P = NP follows.

**Proposition 164.2 (equivalence with witnessed tableau access).**
- (⇒) From (E, Λ) one gets single-valued witnessed access to Tab(t,p): σ = w(q_s, a_s) with witness s = the last visit to p before t. The check ∀s′ ∈ (s, t): p_{s′} ≠ p goes into the ∀ block (T156 C1′ b).
- (⇐) From witnessed tableau access of size S one gets witnessed access to (p_t, q_t, a_t) (witness: the head cell at time t) and to ℓ(t) (witness: s, with the same ∀ check).
- Hence event compactness and OBL-155 are equivalent up to poly(n) factors and one quantifier. The explicit size drops from T² to T, but the compactness question is unchanged: both need 2^{O(n)} against τ3.

**Proposition 164.3 (transfer of T163 to the event form).**
- Statement: if D has compact event circuits for all accepted x, then tally-DTIME(2^{k²}) ⊆ Σ2TIME(2^{O(k)}).
- Reason: D's transcript contains, by universality (T163 Lemma 163.1, verbatim for events), the transcript of M_e on x for every e.
- This conclusion implies P ≠ NP by itself (T163 Cor 163.3 iii), and requires tally time 2^{k²} ⊆ space 2^{O(k)}.
- So the owner's open calculation, "derive this compression for the full diagonalising computation", is **equivalent to deriving it for every deterministic machine** running in time 2^{2n²}. The diagonaliser adds nothing to eliminate.

**Theorem 164.4 (no uniform derivation procedure; PROVED).**
- Statement: there is no algorithm that, given x, outputs compact event circuits (E_x, Λ_x) for D in time 2^{εn²}, for any ε < 1 and all large n.
- Proof: E_x evaluated at t = T gives the final state, so D would be decided in time 2^{εn²} + poly(n)·|E_x| < 2^{n²}. Contradiction.
- Consequence for the method:
  - The counter's closed forms come from solving that machine's specific recurrences, in time polynomial in r. For D, no such derivation can be a uniform procedure.
  - Compact event circuits for D can exist only **non-constructively**: their existence would have to be proved without any 2^{εn²}-time way of producing them. This is the fourth clock (C4 ≥ τ2^{1−o(1)}) in event form, and it is consistent with the closing argument, where P = NP would supply the search.

## 3. What the counter example does and does not show
- It shows that a computation with 2^{Θ(r)} events can have poly(r)-size, exactly verified event addressing. This is the regime of automatic/structured computations (T157 Prop 157.6, T158 Prop 158.1).
- It does not bear on hierarchy-hard D. Thm 164.4 forbids exactly this kind of derivation there, and Prop 164.3 reduces existence to the universal statement.

## 4. Status
- Owner derivation §1–§4: VERIFIED by Claude (paper check). §5 counter numbers: reported by the owner; formula s(v) verified; T(r) and N_j not re-derived.
- Props 164.1–164.3 and Thm 164.4: PROVED.
- Open obligation unchanged in substance: OBL-163 in event form (existence of compact event circuits for D, necessarily non-constructive).
- No complete chain to P != NP. P != NP is NOT claimed.

COMBINATIONS: owner-event-form+T156-C1'(b) -> RESULT (Prop 164.2 equivalence with OBL-155); owner-event-form+T163-Lemma163.1 -> RESULT (Prop 164.3); owner-event-form+T159-Thm159.7 -> RESULT (Thm 164.4, no uniform derivation); owner-counter -> RESULT (structured regime, as T157/T158)
