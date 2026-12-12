# T228 — Moment bound without spectrum knowledge: U_k, mod-6 decision, Chebyshev degree (2026-12-01)

**Source.** Owner message of 2026-12-01: combination T223 + T214 + T212; Razborov 1992 Thm 2 checked by owner (submodular measures ≤ O(n); natural proofs need a cryptographic assumption) — T226 classification stands, no new general lower-bound mission.

**Worked by** Claude (Opus 5.5). Check: `checks/T228/moments.py` (reuses `encode` from `checks/T214/residual_mod6.py`) → `moments.out`.

## 1. Owner claims

| Claim | Status |
|---|---|
| #SAT ≤ Σ_{x∈A} p_k(h(x))² for every p_k with p_k(0) = 1 | PROVED |
| Optimum U_k = m₀ − vᵀG⁺v, G_ij = m_{i+j}, v_i = m_i; #SAT ≤ U_{k+1} ≤ U_k | PROVED (least squares; v ∈ range G) |
| 3COL encoding with ≥ 1 edge: U_k < 6 ⇒ UNSAT | PROVED (#colourings ≡ 0 mod 6, T214) |
| Table K₄…K₈ (\|A\|, \|S\|, degree, U) | REPRODUCED exactly: K₄ 256/11/5/3.2797, K₅ 1024/14/6/2.0223, K₆ 4096/19/7/1.3790, K₇ 16384/25/8/0.9813, K₈ 65536/35/8/4.3795. Fano: exact (U₂ = 0) |
| K₉, K₁₀ rows | NOT REPRODUCED (time); no reason to doubt |
| Chebyshev: positive values in [a,b] ⇒ U_k ≤ \|A\| / cosh²(k·arcosh((a+b)/(b−a))); k = O(√(b/a)·log\|A\|) suffices | PROVED (normalised C_k, p(0) = 1, \|p\| ≤ 1/C_k(·) on [a,b]) |

## 2. Additions (PROVED)

- **Relation to T214.** h^i lies in the span of intersection indicators of order ≤ i, so the T214 order-k residual satisfies R_k ≤ U_k. The moment bound is the one-dimensional (symmetric) restriction of the overlap cover: fewer unknowns (k), higher degree. Data: K₄ R₂ = 4.47 vs U needs k = 5; K₆ R₃ = 0 vs U needs k = 7.
- **The unconditional guarantee is always available.** On A, every UNSAT point has h ∈ [1, M]. So a = 1, b = M gives U_k < 6 at k = O(√M·log|A|) = O(√M·N) for **every** UNSAT instance, without any spectrum knowledge.
- **Its cost.** m_j for j ≤ 2k via intersections costs Σ_{s≤2k} C(M,s) ≈ M^{2k} = 2^{O(√M·N·log M)}, worse than enumerating A (2^N). Fixed j: poly(M^j). So the route is polynomial only if a degree k = O(1) (or O(log)) suffices, i.e. b/a = O(1) on the relevant points, or moments are computed by another route (symmetry, as for K_n).
- **Observation (evidence only).** K_n has M = n + 3·C(n,2) ≈ 1.5n², and the measured degree is ≈ n ≈ √(M/1.5), the √(b/a) scaling with a = 1, b ≈ M. Not a proof of necessity.

## 3. Classification

- Sound, complete, poly-verifiable given the moments: a per-system witness (Cook–Reckhow), the symmetric subfamily of T214.
- The hard part is moved to the moments m_j, j ≤ 2k, i.e. to #-counting of degree-2k statistics on A. For D_U encodings no compact moment computation is known; under P = NP counting is not assumed easy (standing rule: no P = NP ⇒ FP = #P). OPEN.

## 4. Verdict

Owner law CONFIRMED and reproduced for K₄–K₈. Spectrum knowledge is replaced by the guaranteed interval [1, M]; cost moves to the moments. No subdiagonal bound for D_U; OPEN.
