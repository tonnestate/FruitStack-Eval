# T214 — Residual upper bound + orbit divisibility as a joint UNSAT witness (2026-12-01)

**Source.** Owner message of 2026-12-01, combining 18 Nov (CRT / value bound), 28 Nov (outer/existence join) and 29 Nov (factorised profiles).

**Worked by** Claude (Opus 5.5). Check: `checks/T214/residual_mod6.py`, `k6_order3.py` → `residual_mod6.out`.

## 1. Claims (PROVED / CONFIRMED)

**Residual bound.** #SAT ≤ R(c) = |A| − 2cᵀv + cᵀGc for every c. PROVED: each solution contributes exactly 1, every other point ≥ 0. The best value is min_c R = |A| − vᵀG⁺v (least squares).

**Divisibility.**
- For a graph with an edge, S₃ acts freely on proper 3-colourings: a non-identity permutation moves a used colour, and at least two colours are used.
- The T138 encoding is a bijection, since the slacks are determined. Hence #SAT ≡ 0 (mod 6). PROVED.
- **Joint witness:** R(c) < 6 ⇒ UNSAT, and more generally the value window W = [L, U] ∩ residue classes. PROVED, sound.

**Owner's numbers reproduced exactly:**

| | \|A\| | order 1 | order 2 | order 3 |
|---|---|---|---|---|
| K₄ | 256 | 768/13 ≈ 59.08 | **192/43** < 6 | — |
| K₅ | 1024 | 512/3 ≈ 170.67 | **1024/201** < 6 | — |
| K₆ | 4096 | 512 | 2179/280 ≈ 7.78 **> 6** | **0** (exact cover, 6692 regions) |

## 2. Assessment

- The combination works on K₄ and K₅: mod 6 saves one overlap order. It fails at order 2 on K₆, and at order 3 the cover is exact anyway. The gain is a constant factor (the orbit size 6) on the residual threshold, not a change of order. The order-2 residual grows with n: 4.47 → 5.09 → 7.78.
- **Source of the modular information.** It comes from the symmetry group of the encoding: orbit size |G| when G acts freely on solutions. General positive 1-in-3 instances have trivial symmetry. Computing #SAT mod p directly is ⊕P-/Mod_pP-hard (Valiant–Vazirani / Toda setting), so CRT data is not available for free.
- **K_n are trivial UNSAT instances** (clique, pigeonhole-like). The hard test is the same as in T213 §5: Lauria–Nordström colouring families, which have colour symmetry 6 and linear algebraic degree.
- **Classification.** This is an extended Cook–Reckhow witness system: sum-of-squares-type residual plus a congruence. Per-system statement only; P ≠ NP is not claimed.
