# T231 — Hybrid moment/overlap bound V_k and MacWilliams truncation of moments (2026-12-01)

**Source.** Owner message of 2026-12-01: combinations T228 + T214, T228 + T217, T228 + T227.

**Worked by** Claude (Opus 5.5). Checks: `checks/T230/hybrid.py` → `hybrid.out`; `checks/T230/lattice_dual.py` → `lattice_dual.out` (part 2).

## 1. Owner claims

| Claim | Status |
|---|---|
| V_k = span_ℚ{h^ℓ e_J : 1 ≤ \|J\| ≤ 2, \|J\| + ℓ ≤ k}; #SAT ≤ min Σ(1 − f)² | PROVED (all generators vanish on solutions) |
| R_k ≤ V_k ≤ U_k | PROVED (h^ℓ e_J has overlap order ≤ k; h^i = h^{i−1}Σe_j ∈ V_i) |
| K₆/K₇/K₈: order-2 overlap 7.782141 / 14.317507 / 29.893264; V₃ = 1.295596 / 2.513836 / 5.236626 < 6 | REPRODUCED exactly (symmetry-reduced: 2 single classes, 8 pair classes, 22 orbit features, rank 14; owner used 21, one is redundant). Orbit averaging is exact because the objective is convex and S_n × S_3-invariant |
| Moments from Z(z) via the T217 Fourier formula, m_j = Z^{(j)}(0) | PROVED |
| Dual codewords of weight > k contribute nothing to m_0..m_k | PROVED: each coordinate with c_i = 1 gives a factor 1 − e^{d_i z/2} = O(z) (or 0 if d_i = 0). Check: 300 random instances, 0 deviations |
| m_j(A₀ ∪̇ A₁) = m_j(A₀) + m_j(A₁) | PROVED |
| Under P = NP the low-weight codeword list is produced with poly cost per codeword | CORRECTED: not needed. Codewords of weight ≤ k can be listed unconditionally by enumerating supports of size ≤ k and testing membership in the row space: L_k ≤ Σ_{w≤k} C(N,w) = O(N^k), poly(N) per support |

## 2. Classification (PROVED)

- **Cost.** m_0..m_k cost poly(N, M)·min(2^{min(r, N−r)}, N^k), unconditionally. This matches the intersection route (M^k) up to replacing M by N; no change of the asymptotic picture of T228: a degree k = O(√M·N) (Chebyshev guarantee) is exponential, a fixed k is polynomial.
- **Hybrid.** V_k is a per-system witness between the symmetric moment form (T228) and the full overlap cover (T214). On K₆–K₈ order 3 suffices; R₃(K₆) = 0 (T214) is still stronger.
- **D_U.** Low-weight codeword counts L_k and the required order k on D_U encodings: no bound known. OPEN.

## 3. Verdict

Owner computations REPRODUCED exactly; MacWilliams truncation PROVED and checked; P = NP is not needed for the codeword list. No subdiagonal bound for D_U; OPEN.
