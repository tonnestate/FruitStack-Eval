# T224 — Periodic linear family: zero-energy potential, real degree n vs F₂ degree 1 (2026-12-01)

**Source.** Owner message of 2026-12-01 (degree test proposed in T222/T223 KOMBINATIONEN).

**Worked by** Claude (Opus 5.5). Check: `checks/T224/periodic.py` → `periodic.out` (24564 edge checks, 0 violations; count = 3·Σ_{n=2}^{12} 2^n, matches owner).

## 1. Owner claims

| Claim | Status |
|---|---|
| A^3 = I (direct composition) | PROVED (A²: (x₂⊕s, x₁⊕x₂); A³ = I); check n = 2..12 |
| F = A (n even), F = A² (n odd) ⇒ F^T = A for T = 2^{n²} | PROVED (2^{n²} ≡ 1 mod 3 iff n even) |
| Q(F^T x) = parity of x | PROVED |
| u(t,x) = Q(F^{T−t}x): δ ≡ 0, E_T(u) = 0, T222 boundary conditions hold for x₀ = 0 | PROVED |
| Real multilinear degree n, 2^n − 1 monomials; F₂ degree 1 | PROVED (Walsh coefficient −1/2 at [n]) |
| Every real potential of degree < n in layer T − r: U ≥ (T/r)·2^{n−2} | PROVED (Cauchy–Schwarz along disjoint orbits + Parseval), needs F^r = A at the chosen r |
| U ≥ 2^{n²+n−3} | CORRECTED: r = 1 works only for n even; n odd needs r = 2 (F² = A⁴ = A), giving 2^{n²+n−4} |
| C_Potential = O(n²) | PROVED (t mod 3 from n² bits + ≤ 2 linear maps) |

## 2. Classification (PROVED)

- **Control instance, not a transfer.** The family is in P (the answer is the parity of x). A compact exact invariant exists trivially. It is the T47 pattern (T221): a representation-specific lower bound (real degree, width) limits a **method**, not the problem.
- **Consequence for the T222/T223 measurement (correction of my own proposal).** "Smallest degree of a potential with U < 1" is not a cost measure unless field and representation are fixed. Real degree n coexists with an O(n)-size product formula ½(1 − Π(1 − 2x_i)) and F₂ degree 1. The only representation-free cost measure is circuit size. (Corrected 2026-12-01, owner, T227: a circuit lower bound is not the same statement as (B); (B) concerns existence of compact certificates under P = NP.) Degree measurements remain per-system results (T213, T223: k_min^ℚ ≤ |S|).
- **What T151/T66 contribute.** Field change and coordinate change are exactly the moves under which degree is not invariant. A lower bound that survives them must be stated for circuits, i.e. it is not a degree bound.
- **Transfer to D_U.** D_U is not linear-periodic; its compact potential exists iff a compact exact invariant exists (T222 §4), which under P = NP is excluded on the diagonal (183.65). Unconditionally OPEN, non-relativising (Cor 190.3). Owner states the same.

## 3. Verdict

Owner construction CONFIRMED (one constant corrected for odd n). It shows that degree-based lower bounds do not bound cost. It does not touch D_U. OPEN; P ≠ NP not claimed.
