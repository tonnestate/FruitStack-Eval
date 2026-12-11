# T230 — Integral Lattice Self-Completion and Index-Bounded Closure (2026-12-01)

**Source.** Owner message of 2026-12-01 (title proposed by owner). Extends T227/T229.

**Worked by** Claude (Opus 5.5). Check: `checks/T230/lattice_dual.py` → `lattice_dual.out` (exact integer echelon form, own implementation).

## 1. Owner claims

| Claim | Status |
|---|---|
| I_Λ(v) ⟺ φ(v) − φ(v₀) ∈ Λ, Λ ⊆ ℤ^d; anti-join extension Λ ← Λ + ℤ(φ(w) − φ(v₀)) | PROVED (definition; each step strict) |
| K ≤ d + ⌊d·log₂(√d·H)⌋ (H = max \|difference coordinate\|) | PROVED. Gap in the "augmentation" step closed: a same-rank step w ∈ ℚΛ_j stays strict after adding all later rank-increasing vectors u_k, because the u_k are linearly independent modulo ℚΛ_j, so w ∈ Λ_j + Σℤu_k forces w ∈ Λ_j. Index: det(Λ'_0) ≤ (√d·H)^R (Hadamard), det(final) ≥ 1 (integer Gram), each strict step ≥ factor 2 |
| Boolean observations: H = 1, K = O(d log d); bit length b: O(d(b + log d)) | PROVED |
| Combined with T229 profiles: + Σ(\|D_j\| − 1) | PROVED |
| Least fixed point in the lattice class | PROVED (same induction as T227) |
| T229 case via ℤ-lattice: 7 ext., 20 states | REPRODUCED (bound 16) |
| Mod-4 case: 6 states, det(J − I) = 4, F₂ hull 16, odd p hull 32, lattice exact | REPRODUCED for the lattice (5 ext., 6 states); field hulls follow from det = 4 (eigenvalues 4, −1⁴). Remark: 0 is a valid state here, so the case measures hull size, not exclusion |
| Rank-1 chain 8ℤ ⊊ 4ℤ ⊊ 2ℤ ⊊ ℤ | REPRODUCED |
| ‖z − ½·1‖² = N/4 + Σ z_i(z_i − 1); SAT ⟺ dist² = N/4; UNSAT with integer solutions ⇒ dist² ≥ N/4 + 2; relative gap √(1 + 8/N) | PROVED (z(z − 1) ∈ {0} ∪ [2, ∞) on ℤ) |
| Cost under P = NP: O(d(b + log d) + Σ\|D_j\|)·poly(L), membership via Hermite normal form | PROVED (each step one NP search; HNF membership poly) |

## 2. Classification

- **What is new against T229.** The ℤ-lattice domain captures prime powers (mod 4), which no combination of prime fields on the same coordinates captures. Prior art (from memory, NOT REVIEWED): Granger's linear congruence analysis; Müller-Olm–Seidl affine relations over ℤ_{2^w}. The index-based step bound is standard lattice-chain reasoning; the owner's assembly with fill-in profiles on Ω is new in the corpus.
- **CVP formulation.** Positive 1-in-3 = exact CVP with target ½·1 and gap factor √(1 + 8/N) → 1. Approximation algorithms with factors ≥ 1 + Ω(1) do not decide it (owner, correct). Standard CVP NP-hardness (van Emde Boas 1981, from memory) has the same shape; no new hardness or algorithm follows.
- **Completeness for D_U.** As T225/T229: existence of a compact separating lattice invariant is a special case of the compact inductive invariant; excluded on the diagonal under P = NP (183.65); unconditionally OPEN, non-relativising.

## 3. External claims (NOT REVIEWED)

- Four Anthropic papers of 2026-11-30 on lattice algorithms and reductions: owner could not fetch the PDFs; not checked here. Used only as methodological analogy; no corpus statement depends on them.
- OpenAI claim (2026-10-25): deterministic exact #k-CNF counting in 2^{O(N log log N / √log N)}·poly. If true it refutes ETH (and #ETH). Not checked. For D_U it changes nothing: the encoded instances have N = 2^{Θ(n²)} variables, so 2^{o(N)} is doubly exponential in n (owner's reference-size remark, correct).

## 4. Verdict

Owner theorem CONFIRMED (one gap in the augmentation argument closed). Lattice self-completion is index-bounded and strictly stronger than the field products of T229. No D_U transfer; OPEN.
