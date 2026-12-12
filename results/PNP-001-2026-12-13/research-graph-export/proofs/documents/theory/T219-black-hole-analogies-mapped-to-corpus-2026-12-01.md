# T219 — Black-hole / gravity analogies mapped onto existing corpus objects (2026-12-01)

**Source.** Owner message of 2026-12-01: holography, Penrose inequality, apparent horizon, no-hair theorem, surface gravity. Physics statements are the owner's, with cited sources; NOT REVIEWED here.

**Worked by** Claude (Opus 5.5). Classification only; no new theorem.

| Physics | Exact mathematical counterpart | Corpus status |
|---|---|---|
| Apparent horizon (trapped surface, checkable on one slice, implies the global horizon) | **Inductive invariant** I: x₀ ∈ I, I(x) ⇒ I(F(x)), I ∩ Accept = ∅. A locally checkable boundary that certifies the whole run without unfolding it | T183.65: under P = NP, no invariant of size ≤ B exists on the diagonal of M_k. Unconditional existence = (B) |
| Penrose inequality (global mass ≥ bound from boundary area; equality for Schwarzschild) | Cut bound #SAT ≤ Σ_k U_L(k)U_R(k) from interface profiles (T215 §1); equality when the profiles are exact | PROVED (T215). Equality case = product structure (T215 §2), the analogue of the unique extremal geometry |
| Holography (boundary encodes the bulk) | Interface separator h(k) (T216): the decision through the interface only | Exists always; size is the question; monotone size exponential, general size small (Tardos) |
| No-hair (exterior fixed by (M, J, Q)) | Observation quotient V_Q / OFA: many runs, one decision-relevant class (T207, r_Q) | r_Q = H_max + 1; it carries the decision bit, so it is as hard as the decision |
| Event horizon defined by the future evolution | Acceptance defined by the full run: D_U(x) = Q(F^T(x₀)) (T218) | Computing it is computing D_U |
| Surface gravity κ (rate of exponential approach) | Spectral gap λ₁ ~ π²·2^{−2n²} of the time path (T218) | Encodes the length T only, not the content |

**Verdict.**
- The physics model asks for exactly the object already isolated: a **locally checkable invariant** (apparent horizon) that bounds the global run.
- On D_U's diagonal its compact existence is (B)/(W). Under P = NP it is excluded (183.65), and deriving it unconditionally is a non-relativising step (Cor 190.3).
- The analogies give no new bound. OPEN; P ≠ NP not claimed.
