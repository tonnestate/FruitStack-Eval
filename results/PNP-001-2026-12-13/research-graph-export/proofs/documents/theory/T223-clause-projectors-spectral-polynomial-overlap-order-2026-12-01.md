# T223 — Clause projectors, spectral polynomial and overlap order (2026-12-01)

**Source.** Owner message of 2026-12-01: commuting clause projectors P_j, P_Ω = ΠP_j, error operator H_Ω = Σ(I − P_j), spectral product over occurring eigenvalues, moment formula, matrix-unit remark.

**Worked by** Claude (Opus 5.5). Check: `checks/T223/spectral.py` → `spectral.out`.

**Scope.** Positive 1-in-3 only. No new obligation; 40A untouched.

## 1. Owner claims

| Claim | Status |
|---|---|
| P_j diagonal, idempotent, commuting, symmetric; P_Ω = ΠP_j; #SAT = rank P_Ω = tr P_Ω | PROVED (diagonal indicator matrices; this is the indicator function of T211 written as a matrix) |
| rank of one clause projector = 3·2^{N−3} (48 for N = 7) | PROVED |
| σ(H_Ω) ⊆ {0..M}; P_Ω = Π_{k=1}^{M}(I − H/k) | PROVED (polynomial equal to 1 at 0, 0 at 1..M) |
| Only occurring values S = σ(H) \ {0} needed: P_Ω = Π_{λ∈S}(I − H/λ) | PROVED (minimal polynomial) |
| Fano on A: S = {1, 7}, rank 0; comparison instance S = {7}, rank 3 | Fano CONFIRMED (check; matches T199 counts). Comparison instance NOT REPRODUCED (not supplied) |
| #SAT = Σ a_k tr(H^k), tr(H^k) = Σ_{j_1..j_k} \|E_{j_1}∩…∩E_{j_k}\| on A | PROVED; computed as Σ_{s≤k} surj(k,s)·Σ_{\|J\|=s} \|∩E_J\|. Check: 0 failures |
| C ≤ C_Spektrum + poly(N,M)·M^r | PROVED as stated. C_Spektrum is undefined (see §2) |
| D_a X_{a⊕b} D_b = \|a⟩⟨b\|; 340 matrix units for 1–4 bits; diagonal + shifts generate the full matrix algebra | PROVED (one line); the count 4+16+64+256 = 340 is correct |

## 2. What the formula is (PROVED)

- **Overlap-order identification.** On A, p(h(x)) = [h(x) = 0] pointwise, with p(z) = Π_{λ∈S}(1 − z/λ), a_0 = 1. If the instance is UNSAT, 1 = −Σ_{k=1}^{r} a_k h^k on A, and h^k is a ℚ-combination of indicators of intersections of order ≤ k. Hence
  **k_min^ℚ ≤ |S_Ω|** (T213 Gram criterion). The spectral method is the degree-|S| case of the T213 overlap-order witness over ℚ.
  Check: 1500 random instances, k_Q > |S| in 0 cases; Fano |S| = 2 = k_Q (T213).
- **Contrapositive (the useful direction).** Every lower bound on k_min^ℚ is a lower bound on |S_Ω|, and the moment route costs ≥ M^{k_min^ℚ}.
- **What C_Spektrum hides.** The identity Σ a_k tr(H^k) = #SAT is true only if supp(h) ⊆ S ∪ {0}. Certifying that is the ∀-statement "∀x ∈ A: h(x) ∈ S ∪ {0}" (Π_1; poly under P = NP). A wrong S gives a wrong count. The safe superset S = {1..M} gives degree M, i.e. full inclusion–exclusion over 2^M subsets = the Möbius sum of T211 §2.
- **Size of |S|.** On A, h is a degree-2 polynomial taking values in {0..M}. Symmetric designs (Fano) give |S| = 2. Random small instances (check): UNSAT |S| = 1: 847 (mostly one E_j = A, trivial), 2: 105, 3: 4, 4: 6. There is no law in the corpus that keeps |S| = O(1) on D_U encodings. How large |S| is on hard families has not been measured.

## 3. Classification

- The projector algebra is a reformulation of the indicator calculus (T211) and of the overlap-order witnesses (T213/T214), not a new computation route. It adds the clean bound k_min^ℚ ≤ |S_Ω| and the Π_1 support check.
- As a proof system: witness (S, Π_1 support check, degree-|S| moment identity). Sound, complete (S ⊆ {1..M}), size M^{|S|}. Per-system (Cook–Reckhow, T208 §6). Under P = NP the search is Σ_2; on the diagonal a compact S is excluded like every compact certificate (T190, 183.65).
- Unconditional asymptotic bound on |S| for D_U: OPEN; it is (B). Non-relativising required (Cor 190.3).
- Matrix-unit remark (owner, correct): static clause projectors and dynamic step operators must be separated; the full algebra has no common block structure. This matches T218 (time graph) and T221 (Ω).

## 4. Verdict

Owner algebra CONFIRMED. New: k_min^ℚ ≤ |S_Ω| (spectral degree = overlap order over ℚ). The asymptotic gap closure for D_U is not proved (owner, correct).
