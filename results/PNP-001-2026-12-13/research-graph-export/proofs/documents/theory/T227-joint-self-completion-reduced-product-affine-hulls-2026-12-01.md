# T227 — Joint self-completion over several fields: reduced product of affine hulls (2026-12-01)

**Source.** Owner message of 2026-12-01: observations φ_i: V(Ω) → F_{p_i}^{d_i}, spaces W_i, I_W(v) = ∧_i (1, φ_i(v)) ∈ W_i, anti-join completion, step bound Σd_i, control case 4 bits.

**Worked by** Claude (Opus 5.5). Check: `checks/T227/reduced_product.py` → `reduced_product.out`.

## 1. Owner claims

| Claim | Status |
|---|---|
| Completion step: w ∈ Succ(I_W) \ I_W ⇒ some W_i grows in rank | PROVED |
| K ≤ Σ d_i extension steps, independent of \|V(Ω)\| and T | PROVED (dim W_i ≤ d_i + 1, starts at 1) |
| Result is the least inductive relation of the form I_W containing v₀ | PROVED (induction: every added point lies in any inductive I_{W'} ∋ v₀) |
| Control case: F₂ alone (4 ext., 16 states, 0000 admitted), F₃ alone (4, 16, admitted), F₂+F₃ (3, 4, excluded) | REPRODUCED exactly |
| Cost under P = NP: (2 + Σd_i)·O(L^c), each step one NP search for a violating edge (Positive 1-in-3 via T208) | PROVED (given uniform circuits for φ_i, F, addressing of size ≤ L) |
| Bijective recoding of A does not change S (T223) | ACCEPTED: h is permuted, its value set is unchanged. My T223/T224 KOMBINATIONEN proposal withdrawn |
| A general circuit lower bound is not (B) | ACCEPTED; T224 §2 wording corrected |

## 2. Additions (PROVED unless marked)

- **The control case does not need the combination.** ℚ alone, F₅ alone and F₇ alone also give (3, 4, excluded) (check). Mechanism: on {0,1}^4 the weight is ≤ 4, so Σx ≡ 1 mod q forces Σx = 1 for every modulus q > 4. F₂ + F₃ acts as modulus 6 by CRT. In general a product of F_{p_i} with Π p_i > n emulates the integer affine hull on Boolean points of this type. This is the T151 coupling ({0,1} ⊂ ℤ) and the T199 Exact-One mod 3 + parity pattern, not new power beyond characteristic 0.
- **Prior art (from memory, NOT REVIEWED).** Affine-hull fixed points with dimension-bounded termination are Karr's affine relation analysis (1976); modular versions Müller-Olm–Seidl (affine relations over ℤ_{2^w}); congruence domains (Granger); combination = reduced product (Cousot–Cousot 1979). The owner's law is this construction on Ω.
- **Completeness is the open part.** The fixed point is sound (accepting runs are always included). It excludes the forbidden ends only if the class {I_W} contains a separating inductive relation. For D_U: existence of observations φ_i of size 2^{o(n²)} with Σd_i = 2^{o(n²)} and exclusion is a special case of a compact inductive invariant (T225). Under P = NP it is excluded on the diagonal infinitely often (183.65), since the procedure would put D_U's reject side into subdiagonal time. Unconditionally OPEN, non-relativising (Cor 190.3).
- **u = 1 − I_W gives E^+ = 0** (T225). PROVED.

## 3. Verdict

Owner law CONFIRMED: a dimension-bounded joint self-completion = reduced product of affine-hull domains with least-fixed-point property. Correction: the control case is also solved by a single field of characteristic > 4 (or ℚ); the F₂+F₃ effect is CRT. No D_U transfer; OPEN.
