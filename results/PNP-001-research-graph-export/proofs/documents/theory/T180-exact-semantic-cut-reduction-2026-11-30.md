# T180 - Exact semantic cut reduction: projection safety and hypergraph transversals (owner derivation; Claude verification) (2026-11-30)

Author of the derivation: owner (2026-11-30, "Exact Semantic Cut Reduction"). Verification, accepted corrections, and Remarks 180.1–180.3: Claude (Opus 5.5). NOT independently reviewed. P != NP is NOT claimed.
Base: T165, T174 (support S), T177 Lemma 177.2, T179 Props 179.2–179.3.

## 0. Owner content (recorded)
- Projected cut predicate: P̂_t(a) = ∃b P_t(a,b) = 1 − ∏_b(1 − P_t(a,b)).
- Safety criterion: P̂_t admissible ⇔ π_S(P_t) ∩ π_S(B_t) = ∅, where B_t = {z : P_{t+1}(U_t(z)) = 0}.
- Hypergraph H_t with edges D(p,b) = {i : p_i ≠ b_i}:
  - safety ⇔ S is a transversal (hitting set) of H_t;
  - minimal cut width k*_t = τ(H_t), the transversal number.
- F_3 form: J_s(p,b) = ∏_i [1 − s_i(p_i−b_i)²], and the safety identity P_t(p)[1 − P_{t+1}(U_t(b))]J_s(p,b) ≡ 0.
- Example P = {00}, B = {11}: each coordinate can be dropped alone, but not both. Joint elimination has genuine content here.
- Certification: ∀(t,p,b) in the ∀ block (T179 Prop 179.2).

## 1. Verification (PROVED; checked)
- The F_3 existential projection is correct for 0/1 values.
- Safety criterion:
  - The lift Ẑ = π_S^{-1}(π_S(P_t)) avoids B_t ⇔ the projections are disjoint.
  - Incoming steps stay valid because Ẑ ⊇ P_t.
- Transversal characterisation: π_S(p) = π_S(b) ⇔ S ∩ D(p,b) = ∅.
- J_s is the projected equality selector.
- Script `T180/projection.py` reproduces the owner's count exactly: all 3^8 disjoint ordered pairs (P,B) on {0,1}^3 × 8 coordinate sets = 52488 checks, 0 deviations. Disjointness, transversal and F_3 identity agree in every case.
- The owner's example is correct. It does **not** contradict T175 Remark 175.5, which concerns the independence of one *fixed* function. Here an invariant is *coarsened*, and the bad set fixes which coordinates must jointly stay.

## 2. Owner corrections to T179 (accepted)
- **(a) The space bound is for the language, not the machine.** T163 Cor 163.3(ii) gives a space bound for *some* computation of the (tally) language. It does not force the concrete universal diagonaliser to run in that space. Prop 179.3's sentence "no new restriction appears" holds only for a diagonaliser chosen to be space-efficient. This is now stated as a choice of D_U, not a consequence.
- **(b) "Costs t steps" is withdrawn.** Prop 179.3's "the exact predicate {z*_t} costs t steps to decide" is an upper bound via simulation, not a proved lower bound. The wording is withdrawn.

## 3. Remarks (PROVED)
- **180.1 (what the verifier must evaluate).**
  - The safety identity of owner §6 evaluates the *fine* predicate P_t(p). If P_t is the exact invariant {z*_t}, this reintroduces the trace.
  - The verifier does not need it. By T177 Lemma 177.2 it suffices to check inductiveness of the *coarse* predicate directly: ∀(t,z): P̂_t(z)[1 − P̂_{t+1}(U_t(z))] = 0, plus start and acceptance.
  - Projection safety is therefore a *construction* tool (third clock): it guarantees that this check passes. The verifier needs only T_{P̂}. The owner already flagged that compact evaluation of P̂ does not follow from safety.
- **180.2 (coordinate projections of the exact invariant are the LFC support).**
  - Coarsen the exact invariant P_t = {z*_t} to coordinates S_t. Then P̂_t(z) = [z|_{S_t} = z*_t|_{S_t}].
  - So the certificate consists of the trace values on ⋃_t {t}×S_t, which is the support S of T174.
  - New relative to T174: the minimal admissible S_t at each cut is a minimum transversal of H_t, whose edges are D(z*_t, b) for bad b. Its size k*_t is an exact lower bound for coordinate certificates at that cut, given P̂_{t+1}.
  - The OBL-Ω question in this regime is: is the map (t, i ∈ S_t) ↦ z*_t(i) decidable in 2^{O(n)}?
- **180.3 (layers interact).**
  - B_t depends on P̂_{t+1}. Coarsening t+1 first enlarges P̂_{t+1}, shrinks B_t and so may shrink k*_t.
  - The natural construction is backward from acceptance: P̂_T, then P̂_{T−1}, and so on. This is T179's backward completion at the level of coordinates.
  - The minimal widths are not independent per cut.
- **Not covered:** relational coarsenings, i.e. predicates that are not coordinate projections. The owner states this limitation explicitly.

## 4. Status
- Owner §1–§7: PROVED (52488/52488 reproduced).
- Owner corrections (a), (b) to T179: accepted.
- Remarks 180.1–180.3: PROVED.
- Compact cut predicates for D_U: OPEN. In the coordinate regime this is the compact evaluation of (t,i) ↦ z*_t(i) on minimal transversal supports.
- OBL-Ω: OPEN. P != NP is NOT claimed.

COMBINATIONS: T165 interfaces + T177 invariants -> RESULT (safe semantic projection); projection + hypergraph -> RESULT (min transversal = minimal coordinate cut width); F3 selectors + transversal -> RESULT (52488/52488); T179.2 + coarse inductiveness -> RESULT (verifier needs only P̂, Remark 180.1); coordinate projection of exact invariant + T174 support -> RESULT (Remark 180.2, LFC support with transversal optimality); relational coarsening -> NOT_EXAMINED; compact (t,i)↦z*_t(i) on S_t -> OPEN (OBL-Ω)

## 5. Addendum: witnessed cut predicates (owner message 2026-11-30)
- **Owner content.**
  - Invariant I_t(z) = ∃w A_t(z,w), with A_t deterministic.
  - Certificate ∃(u,w_0) ∀(t,z,w) ∃w' R, where R checks:
    - initialisation A_0(z_0,w_0);
    - the step V_t = 1 − A_t(z,w) + A_t(z,w)A_{t+1}(U_t(z),w');
    - acceptance A_T(z,w) ⇒ Acc(z).
  - Soundness by induction along z*_t.
- **Verified (PROVED; checked).**
  - V_t is the F_3 implication selector. The format stays Σ3, and soundness holds by induction, unconditionally.
  - Script `T180/witnessed.py` reproduces the owner's enumeration exactly. The space is states {0,1}, witnesses {0,1}, T = 2, all U_0, U_1, z_0, Acc and A_0..A_2.
  - Output: "systems 524288 valid certificates 52272 false accepts 0". This equals the owner's figures.
- **Remark 180.4 (PROVED): what witnessing buys.**
  - Only A_t must be cheap; I_t = ∃w A_t need not be decidable in τ1.
  - The successor witness w' is chosen per (t,z,w) by the inner ∃. No global successor-witness function is needed. This is the local witnessing of T155 C1, applied to cut predicates.
  - Deterministic invariants (T177) are the special case of an empty w. Remark 180.1 carries over: the verifier checks A_t, never a fine predicate.
- **Remark 180.5 (PROVED): limit with respect to Remark 180.2.**
  - Witnessing the eliminated coordinates b of a projection removes the cost of ∃b, but not the cost of the fine predicate.
  - If A_t(a,b) = P_t(a,b) with P_t the exact invariant {z*_t}, checking A_t is again a trace query.
  - The gain is real only where A_t itself is cheap while ∃w A_t is not. For example, the witnessed chain can be inductive through adaptive w' even where no cheap deterministic chain is.
  - The checkpoint certificate (T155 B3) is an instance: A_t(z,w) = [z = U^{t−t_0}(u[t_0])], with check cost Δ and |u| = Ts/Δ. So witnessed invariants subsume the known construction without improving it.
- **Resource condition.** |z| ≤ 2^{O(n)} requires a diagonaliser *chosen* to be space-efficient (correction (a) in §2).
- Embedding into the address-fixed EO system: still to be checked. Existence of compact witnessed cut predicates for D_U: OPEN.

COMBINATIONS (addendum): owner-witnessed invariant + inner ∃ -> RESULT (Σ3 soundness; 524288/52272/0 reproduced); witnessing + T155-C1 -> RESULT (Remark 180.4); witnessing + exact invariant -> RESULT (Remark 180.5: fine predicate remains the cost; checkpoint certificates are an instance); compact witnessed cut predicates for D_U -> OPEN
