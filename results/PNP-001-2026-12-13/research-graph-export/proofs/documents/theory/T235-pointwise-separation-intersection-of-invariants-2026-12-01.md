# T235 — Pointwise separation: intersection of per-target inductive relations, Π₃ form (2026-12-01)

**Source.** Owner message of 2026-12-01 (T233 + T230 + T232, counting-free deformation of the observation).

**Worked by** Claude (Opus 5.5). Analytic only.

## 0. Owner precisions on T233 (ACCEPTED)

- For the EXPTIME target the weighted error bound only needs Σ|w_i||H(z_i)| ≤ 2^{o(n²)} (with all other costs in the same budget), not poly. T233 §3 is to be read with this budget.
- Stockmeyer's approximate counting needs a short, poly-checkable witness space. For D_U the witness (tableau) has length 2^{Θ(n²)}; by padding, approximate counting then costs poly(2^{n²}) under P = NP, above the diagonal bound. So the approximate-counting variant of T233 is not available for D_U as stated. Owner, correct.

## 1. Owner claims

| Claim | Status |
|---|---|
| Parametrised observations φ_z, per-parameter closures I_z (T230, T229 profiles), v₀ ∈ I_z, Succ(I_z) ⊆ I_z | PROVED (T230) |
| ∀y ∈ B ∃z: y ∉ I_z ⇒ I_* = ∩_z I_z is inductive, contains v₀, misses B | PROVED (intersections of inductive relations are inductive) |
| No materialisation: ∀y ∈ B ∃(z, Λ, R) ∀v: 𝒞(y, z, Λ, R, v) is a Π₃ statement for bounded objects | PROVED |
| Under P = NP (PH collapses): C ≤ O(L(n)^c); L = 2^{o(n²)} ⇒ 2^{o(n²)} | PROVED (by padding; uniform 𝒞) |
| Passes the T233 filter (no counting; uses P = NP essentially) | PROVED |
| Invertible linear recodings add no separating power | AGREED |
| Single forbidden state: splitting gives nothing; address length must fit the budget | AGREED |

## 2. Classification (PROVED)

- **Shape.** "∀ target ∃ witness ∀ state" is (B) with k = 3, the same depth as T202 (Σ₃ joint contraction map) and T155 C1. Pointwise separation is the Π₃ special case.
- **Under P = NP the split gives nothing new.** The relation I_* is decidable in Π₃ with objects of size L, hence (P = NP) by circuits of size poly(L). So pointwise separability with size L ⇒ a global compact inductive invariant of size poly(L) (T225). Conversely trivial. The two notions coincide up to polynomial size in the P = NP world; the hierarchy then excludes both for L = 2^{o(n²)} on infinitely many rejected inputs of D_U.
- **Unconditionally** the pointwise class is larger (Π₃-definable invariants vs circuit invariants). Existence for D_U with L = 2^{o(n²)}: OPEN, non-relativising (Cor 190.3).
- **Where it can help in measurements.** B for D_U is the set of accepting configurations (many). Per-target lattice/profile closures can separate where one global closure leaks (T234 leak lemma applies per target, not per family). Measurable on small machines: number of distinct (z, Λ, R) needed vs |B|.

## 3. Verdict

Owner's intersection law and Π₃ cost bound CONFIRMED; both T233 precisions accepted. Under P = NP pointwise and global separation coincide up to poly size, so the open statement is unchanged: (B), k = 3. OPEN; P ≠ NP not claimed.
