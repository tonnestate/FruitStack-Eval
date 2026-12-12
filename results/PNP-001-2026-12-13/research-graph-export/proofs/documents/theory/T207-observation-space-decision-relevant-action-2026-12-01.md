# T207 — Minimal observation space instead of state space (owner construction, 2026-12-01)

**Worked by** Claude (Opus 5.5).

**Check.** checks/T207/observation_space.py → observation_space.out: 400 random maps over GF(2) and GF(3), N ≤ 7, absorbing acceptance.
- X^T mod p(X) evaluation = direct iteration: 0 deviations.
- Lemma 207.1: 0 violations.

## 1. Owner results checked (all PROVED)

- **d_min = r_Q = dim span{Q ∘ F^i}.**
  - Any representation (φ, K, w) gives Q ∘ F^i = ⟨(K^T)^i w, φ⟩, so V_Q ⊆ span(φ) and d ≥ r_Q.
  - V_Q is F-invariant, so a basis of V_Q is a representation of dimension r_Q.
- **Construction under P = NP.**
  - Use counterexample-guided Gaussian elimination on evaluation points.
  - Each check "∃x: q_r(x) ≠ Σ a_i q_i(x)" is an NP query on circuits of size O(r·s_F + s_Q).
  - At most r_Q + 1 counterexamples are needed per level.
  - So B_Q ≤ poly(N, s_F, s_Q, r_Q).
- **No matrix power.**
  - q_{t+r} = Σ a_i q_{t+i}, so Q(x_T) = Σ β_i Q(F^i x_0) with X^T ≡ Σ β_i X^i (mod p(X)).
  - Cost O(r² log T), plus r evaluations of F.
- **Consolidated formula** (P = NP, explicit circuits for F and Q): T_total ≤ poly(N, s_F, s_Q, r_Q) + O(r_Q² log T).
- **Correction to T204/T205 accepted.**
  - The space bound is sufficient, not necessary.
  - The relevant quantity is the observation dimension r_Q, not 2^S.
  - The dimension lower bound of Law 205.1 holds only for uniform, cheaply constructible representations, as stated there.

## 2. What r_Q is for the decision observable (PROVED)

**Lemma 207.1 (acceptance time ⇒ dimension).**
- Let Q be absorbing (Q(x) = 1 ⇒ Q(F x) = 1).
- Let H_max be the largest finite first-acceptance time over all states.
- Then **r_Q ≥ H_max + 1**.

Proof:
- Take states y_0, …, y_H with first acceptance at exactly j.
- Then q_i(y_j) = [i ≥ j], a triangular 0/1 matrix of full rank.

**Lemma 207.2 (any "first nonzero at T" sequence).**
- If some run has Q(x_t) = 0 for t < T and Q(x_T) ≠ 0, the run's linear complexity is ≥ T + 1. Hence r_Q ≥ T + 1.

Proof:
- A recurrence of order L ≤ T would force s_T = Σ a_i s_{T−L+i} = 0.

**Consequence for D_U (PROVED).**
- The step map of the universal simulator includes, among its start states, machines that accept at exactly step B + 1 (T191 §2.3: D_U must resolve the clock exactly).
- So **r_Q ≥ T_2** for the global observation space.
- The consolidated formula therefore costs ≥ T_2² log T_2: no gain over development, for every encoding in which the decision observable first becomes nonzero at the clock boundary on some run.

## 3. Global vs. one run (owner §5): exact location

- **On M_k's own diagonal run** (it rejects, 183.60), the observation "accepted" is ≡ 0. Its run-restricted linear complexity is 0, consistent with 183.67 (the decision is constant on the diagonal).
- **Using that requires restricting the domain** of the observation space to a set D with:
  - D ∋ x_0;
  - F(D) ⊆ D;
  - D excludes the late-accepting states.
- The counterexample search must then range over D: ∃x ∈ D: q_r(x) ≠ Σ a_i q_i(x). For this to stay an NP query, D needs a small membership circuit.
- A small F-closed D containing the run and avoiding acceptance is exactly an **inductive invariant** (T183 Lemma 183.64).
- By **Lemma 183.65**, under P = NP no inductive invariant of size ≤ B exists for M_k's own diagonal run (for all large n).
- So:
  - the run-restricted observation space is small (dimension 0–1);
  - certifying the restriction needs exactly the invariant that P = NP excludes there.

## 4. Verdict

- The owner's construction is correct and sharpens T205: observation dimension instead of state space, polynomial remainder instead of matrix power.
- For D_U:
  - globally r_Q ≥ T_2 (Lemmas 207.1/207.2);
  - run-locally r_Q ≤ 1, but only modulo an inductive invariant, excluded under P = NP by 183.65.
- The single remaining object is again a compact invariant/domain for M_k's own run, i.e. the OBL-Ω / (R*) object in its invariant form.
- OPEN; no contradiction; P ≠ NP not claimed.

## 5. Owner refinements (2026-12-01), checked

- **Exact law (PROVED).** For absorbing Q, q_t − q_{t−1} = 1_{τ=t} and q_0 = 1_{τ=0}. Every level τ = j ≤ H_max is nonempty, because successors count down. So **r_Q = H_max + 1** exactly (0 if no state accepts), over every field. Lemma 207.1 is thereby sharpened to an equality.
- **Countdown representation (PROVED).** φ = τ, with φ∘F = max(0, φ − 1) (∞ fixed), and Q(F^T x) = [τ(x) ≤ T]. This uses log-size state per observation class. The difficulty moves entirely to computing τ(x_0), or [τ(x_0) ≤ T].
- **Interval form (PROVED, trivial).** Q(x_e) − Q(x_s) = Σ_{t=s}^{e−1} Δ_t, with at most one nonzero term. Deciding whether it is nonzero on [s, e) is exactly the acceptance-within-interval question, i.e. D_U itself for the clock interval.
- **T207 §1 formula** is an upper bound on cost, not a lower bound (owner, accepted).
