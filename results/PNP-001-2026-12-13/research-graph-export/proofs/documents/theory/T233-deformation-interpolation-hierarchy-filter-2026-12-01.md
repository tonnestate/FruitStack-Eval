# T233 — Algebraic deformation + interpolation (external ETH claim): hierarchy filter and approximation condition (2026-12-01)

**Source.** Owner message of 2026-12-01: OpenAI paper "The Exponential Time Hypothesis is False" (2026-10-25, revised; deformation L_{e,v}(z,x), H(0) = #SAT, interpolation); Strassle–Subercaseaux (Nov 2026), NTIME(t) ⊆ DTIME(2^{O(t/√log t)}).

**Worked by** Claude (Opus 5.5). Analytic only.

## 1. External claims (NOT REVIEWED)

- Both papers: not read by me. Main statements as quoted by the owner. If true: ¬ETH (and #ETH false). No corpus statement depends on them.
- Logic (PROVED, standard): P = NP ⇒ ¬ETH; ¬ETH ⇏ P = NP (e.g. 2^{√N} is subexponential and superpolynomial). Owner, correct.
- Substitution T = 2^{n²}: 2^{O(T/√log T)} = 2^{O(2^{n²}/n)}, far above the diagonal bound. Owner, correct.

## 2. Hierarchy filter (PROVED)

- The deterministic time hierarchy is **unconditional**. Any method that decides D_U **without** using the hypothesis P = NP cannot run in time below D_U's clock bound, whatever deformation, field change or interpolation it uses. Such a method is refuted on D_U a priori.
- Therefore a new operation can contribute to the target "P = NP ⇒ D_U ∈ DTIME(2^{o(n²)})" only if the hypothesis P = NP is used essentially: every expensive step must become an NP/coNP/PH question (PH collapses to P under P = NP).
- Deformation + interpolation as in the external paper is a **counting** method: H(z_i) are exact #-values. Standing rule: P = NP is not assumed to give FP = #P. The block-wise brute force inside the evaluation does not use the NP oracle either. So, transferred as is, the method falls under the filter.

## 3. The one admissible variant: approximate evaluation (PROVED)

- Under P = NP, approximate counting to factor (1 ± ε), ε = 1/poly, is in FP (Stockmeyer: approximate counting in BPP^NP ⊆ Σ₂-type classes, collapsing to P; from memory, standard).
- Interpolation H(0) = Σ w_i H(z_i) with approximate values Ĥ_i has error ≤ ε·Σ_i |w_i|·|H(z_i)|. To decide H(0) = 0 vs ≥ 1 (≥ 6 for 3COL, T214) one needs
  **ε·Σ_i |w_i|·|H(z_i)| < ½**, i.e. Σ_i |w_i|·|H(z_i)| ≤ poly.
- This is the exact admissibility condition for a deformation route under P = NP: few points, small weights, and deformed counts that do not blow up. It is the same obstruction as for the moments in T228 (relative error vs exponential |A|).
- On D_U the instances are succinct (size 2^{Θ(n²)}); the deformed H(z_i) are succinct counting problems. No corpus law bounds Σ|w_i||H(z_i)|. OPEN; a bound of this kind for D_U would be a special case of (B).

## 4. Verdict

External results recorded as NOT REVIEWED. Deformation/interpolation is not usable unconditionally on D_U (hierarchy filter). Under P = NP it is usable only through approximate counting with Σ|w_i||H(z_i)| = poly; that condition is the measurable target. OPEN; P ≠ NP not claimed.
