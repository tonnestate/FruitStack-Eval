# T218 — Stream index witnesses, time graph, cut rank, spectral and Dirichlet forms (2026-12-01)

**Source.** Owner message of 2026-12-01, forwarding several agent answers: stream jump, EXPTIME anchor, time graph, ray cut rank, spectral Laplacian, Dirichlet energy.

**Worked by** Claude (Opus 5.5). Check: `checks/T218/stream_jump.py` → `stream_jump.out` (400 instances, 0 violations).

## 1. Confirmed (PROVED)

- **Stream witnesses.**
  - A SAT witness is one address t.
  - An UNSAT interval witness (s, e, j) states q_j ≡ 1 on [s, e).
  - R_j = |E_j| − #{t : t, t+1 ∈ E_j} counts maximal runs.
  - For a fixed carry length the map t ↦ t+1 is affine, so the adjacent pairs are affine sets and their sizes are rank counts.
  - The jump t ← max_{j : q_j(t)=1} J_j(t) is sound, and #jumps ≤ Σ R_j (check: 0 violations).
- **Time graph.**
  - S_{k+1} = I₂⊗S_k + E₀₁⊗B_k;
  - L_{k+1} = I₂⊗L_k + E₀₁⊗J;
  - (S⊗A)^h = S^h⊗A^h (mixed product).
  - Every cut of the ray has reachability rank 1. For the joint graph, rank H = rank A, since H = L·A·R and A is a block of H.
- **Spectral.** For the path Laplacian, λ_k = 2 − 2cos(πk/T) and λ₁ ~ π²·2^{−2n²}; qᵀL_Tq counts the changes of q.
- **Dirichlet.** With x₀ fixed at 0 and the end layer at Q, the minimal energy is Q(F^T(x₀))/T: a path of resistance T, side branches constant. The owner's example (T = 4) is consistent.

## 2. Corrections

- **"P = NP ⇒ EXPTIME = E".** E ⊊ EXP is unconditional (hierarchy), so this implication, if proved, is itself P ≠ NP. The correct target is the corpus's: P = NP ⇒ D_U ∈ DTIME(2^{O(n)}), which is (B)/(W) of T183/T190. It is false relative to oracles with P = NP and the hierarchy intact (Cor 190.3), so a proof must be non-relativising.
- **rank H = rank A gives no compression.** For a deterministic run, rank A is the size of F's image on the state space, which is exponential in the space bound. The time ray adds nothing; the state dimension stays (T205/T207: r_Q).
- **Spectral and Dirichlet scalars are reformulations.**
  - qᵀL_Tq and T·E_min both equal Q(F^T(x₀)) = D_U(x) itself, as in T207 §5 (interval sum).
  - Computing them on the succinct graph is computing D_U.
  - Succinct reachability and Laplacian solving are PSPACE-hard in general.
  - This is the T183 §43 pattern: deriving the cheap evaluation from P = NP is equivalent to deriving ⊥.
- **Stream jumps are fixed-order backtracking.**
  - In the lex order of the parity basis, an affine E_j forms runs of length 2^{ℓ_j}, where ℓ_j is the number of lowest basis directions contained in E_j's direction space. So Σ R_j ≥ max_j |E_j|/2^{ℓ_j}, up to merges at carry boundaries.
  - Few runs need a basis order whose low coordinates lie inside every E_j's direction space at once, which is an ordered-decision-diagram width question. Per-method again (T208).
  - Small random instances are trivial (stream_jump.out), so there is no asymptotic data.

## 3. Verdict

- All identities are correct. None changes the single missing step, P = NP ⇒ D_U ∈ E, which is (W), non-relativising and equivalent to the goal.
- The time ray, spectrum and energy encode the decision bit exactly. That is why they are as hard as the decision.
- P ≠ NP not claimed.
