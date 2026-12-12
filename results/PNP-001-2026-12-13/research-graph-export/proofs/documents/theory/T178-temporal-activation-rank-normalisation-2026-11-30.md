# T178 - Temporal activation and rank normalisation (owner derivation; Claude verification) (2026-11-30)

Author of the derivation: owner (2026-11-30, "Temporal Activation and Algebraic Rank Elimination"). Verification and Remarks 178.1–178.3: Claude (Opus 5.5). NOT independently reviewed. P != NP is NOT claimed.
Numbering note: the owner proposed "T177". T177 is already taken (closure, rank, inductive invariants, same day), so this note is T178.
Base: T162 Thm 162.1, T175 §7, T176 (closed: aggregation gives no compression), T177 (Prop 177.1, Lemma 177.2, Cor 177.3).

## 0. Owner content (recorded)
- Joint time-indexed membership: B_u(j,t) = [j ∈ S_u]·[ρ_u(j) ≤ t].
- Activation: A_u(j,t) = B_u(j,t) − B_u(j,t−1).
- Local condition: activation at t requires an EO derivation R_EO from premises available at t−1.
- Closed local formula: V = (1 − B(j,t−1)(1−B(j,t)))·[1 − A + A·R_EO·∏_{p∈P} B(p,t−1)].
- Boundary conditions: B(j,0) = 1 ⇒ Axiom_x(j), and B(j_acc,H) = 1.
- Certificate form: ∃u ∀(j,t) ∃(P,v) V = 1.
- Rank reconstruction by binary search.

## 1. Verification (PROVED; checked)
- **V is exact over F_3.**
  - On a monotonicity violation (B(t−1) = 1, B(t) = 0), A = −1 = 2, but the first factor is 0, so V = 0.
  - Otherwise V = 1 exactly when the activation condition holds.
  - V always takes values in {0,1}. Script `T178/activation.py` checks all 16 cases exhaustively.
- **Soundness** holds by induction on t, as in the owner's §5 (T162 Thm 162.1). It is unconditional and deterministic.
- **Quantifier form.** t adds O(n³) bits to the ∀ block, with no new alternation, so the form stays Σ3. |P|·T_B ≤ 2^{O(n)} is needed so that ∏_{p∈P} B is evaluable within τ1. For EO rules |P| = O(1).
- **Binary search.** After a passing check, B is monotone at every (j,t) because the ∀ ranges over all pairs. So binary search over [0,H] finds ρ_u(j) with O(log H) = O(n³) evaluations of B. The script checks 946 random monotone instances. Output: "activation checks 962 bad 0".

## 2. Remarks (PROVED)
- **178.1 (format equivalence).**
  - (S_u, ρ_u) with costs (T_S, T_ρ) gives B_u with T_B ≤ T_S + T_ρ + O(n³).
  - Conversely, B_u gives S_u(j) = B_u(j,H) and ρ_u by binary search, with costs T_B and O(n³)·T_B.
  - The two formats are therefore polynomially equivalent at τ1. This is a normalisation, as the owner states in §9, not a compression.
- **178.2 (combination with T177 Prop 177.1).**
  - In the time-compatible regime one may take ρ_u(j) = B_nτ(j) + σ(j), read from the address.
  - Then B_u(j,t) = S_u(j)·[B_nτ(j) + σ(j) ≤ t], and OBL-Ω reduces exactly to the membership function S_u.
  - By T177 Lemma 177.2, S_u is a coarse inductive invariant of the universal computation (Cor 177.3).
- **178.3 (scope).**
  - Derivation time t may differ from machine time. Backward-in-time derivations are allowed in the owner's format. Then B_u must encode a genuine schedule, and Remark 178.2 does not apply.
  - T177 left this case NOT_EXAMINED. It is the only case in which the rank part of B_u carries information beyond S_u.

## 3. Status
- Owner §1–§6: PROVED (exhaustive F_3 check and induction).
- Remarks 178.1–178.3: PROVED.
- Remaining obligation (owner §8): B_u with T_B ≤ 2^{Cn}. By Remark 178.2 this is the same as compact membership S_u in the time-compatible regime. OPEN.
- OBL-Ω: OPEN. P != NP is NOT claimed.

COMBINATIONS: owner-activation+F3 case check -> RESULT (V exact, Σ3 preserved); B_u <-> (S_u,ρ_u) -> RESULT (Remark 178.1 polynomial equivalence); B_u+T177-Prop177.1 -> RESULT (time-compatible: only S_u remains); S_u+T177-Lemma177.2 -> OPEN (coarse succinct inductive invariant = OBL-Ω); backward derivations -> NOT_EXAMINED
