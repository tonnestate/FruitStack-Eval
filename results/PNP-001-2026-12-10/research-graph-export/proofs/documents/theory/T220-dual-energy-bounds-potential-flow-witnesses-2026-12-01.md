# T220 — Dual energy bounds: potential (upper) and flow (lower) witnesses for Q (2026-12-01)

**Source.** Owner message of 2026-12-01 (extension of T198/T218). The owner's run of 1404 exact cases is NOT REPRODUCED; the statements below are short proofs.

**Worked by** Claude (Opus 5.5).

## 1. Owner claims (PROVED)

- **Normalisation.** With conductance T on every edge of the run forest (t,x) → (t+1, F(x)), and boundary conditions u(x₀) = 0, accepting ends 1, rejecting ends 0, we get min_u E_T(u) = Q ∈ {0,1}. The x₀ path has resistance T·(1/T) = 1.
- **Edge inequality.** T δ² ≥ 2fδ − f²/T ⟺ (√T δ − f/√T)² ≥ 0.
- **Summation.** Σ f_ab(u_b − u_a) = Σ_{boundary v} u_v · inflow(v) = I_Q, by flow conservation at the free nodes. Hence 2I_Q − Σf²/T ≤ Q ≤ E_T(u).
- Both bounds are attained (Thomson/Dirichlet duality). So U < 1 ⇒ Q = 0, and L > 0 ⇒ Q = 1. These are sound witnesses.
- **Correction to T218 (accepted).** "Spectrum/energy do not help" was too broad. Approximate dual bounds suffice as witnesses; the exact value is not needed.

## 2. What the two witnesses are (PROVED)

- **Flow witness, accept side.** The optimal flow is f = 1 along the run path (2·1 − T·1/T = 1). Any flow with L > 0 must route inflow into an accepting end from x₀, so its support contains a path of the run from x₀ to an accepting end. A compact, locally checkable flow is a **succinct tableau** (∀t: x_{t+1} = F(x_t), ∃ local witness). That is T155 C1 / OBL-Ω, i.e. (B) on the accept side.
- **Potential witness, reject side.**
  - The optimal u is constant on components: u(t,x) = [the component of (t,x) ends in accept].
  - Any u with E_T(u) < 1 satisfies Σ_path δ² < 1/T on every path. By Cauchy–Schwarz its total variation along any path of length ≤ T is < 1, so u is almost constant on components.
  - A compact, locally checkable such u is an (approximate) **inductive invariant**: the apparent horizon of T219. That is (B) on the reject side, and under P = NP excluded at size ≤ B on M_k's diagonal (T183.65).
- **The duality pairs exactly the two certificate families** that T198 §3 said D_U needs, one per answer. Compact existence of both = (B) (T190). Unconditional proof: non-relativising (Cor 190.3).

## 3. Verdict

- The dual energy bounds are correct and turn Q into a two-sided witness problem with fixed gap 1.
- The compactness obligation becomes precise: a succinct flow (tableau) or a succinct potential (invariant) of size 2^{o(n²)} for D_U's instances. This is (B), now in potential/flow form.
- OPEN; P ≠ NP not claimed.
