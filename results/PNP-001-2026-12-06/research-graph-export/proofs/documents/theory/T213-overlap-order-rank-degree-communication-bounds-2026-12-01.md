# T213 — Minimal overlap order: rank criterion, degree port, communication bound (2026-12-01)

**Source.** Owner message of 2026-12-01: bounds on witness construction, size and checking from overlaps.

**Worked by** Claude (Opus 5.5). Check: `checks/T213/kmin.py` → `kmin.out` (k_min over ℚ and F₂, brute force, N ≤ 12).

## 1. Owner claims

| Claim | Status |
|---|---|
| Rank criterion: rank Ĝ_k = rank G_k ⟺ a rational overlap witness of order ≤ k exists | PROVED: a Gram matrix has the rank of the span, and 1_A ∈ span ⟺ the rank does not grow |
| Fano: k_min^ℚ = 2 (rank 7/8 at k=1, 8/8 at k=2); GF(3)-blind: k = 1 | CONFIRMED (kmin.out). Over F₂, Fano has k_min = 1 |
| T_k ≤ poly(N, M, L_k), L_k ≤ Σ_{j≤k} C(M,j) ≤ M^k; checking costs poly(N, M, s) | PROVED |
| k_min ≥ ⌈D_min/2⌉ | **PROVED over F₂ only**, see §2 |
| R_min = \|S_L∩S_R\|, D^cc ≥ log₂\|S_L∩S_R\| | PROVED: M is block-diagonal with one all-ones block per common key, and log-rank (Mehlhorn–Schmidt) applies |

## 2. Correction to the degree port

- **Over F₂.** An overlap witness ⊕_J c_J Π_{j∈J} q_j = 1 on A is a Nullstellensatz certificate of degree ≤ 2k with axioms q_j = x_ax_b relative to A. Equivalently, it is one over F₂ with the XOR axioms, up to +1. So k_min^{F₂} ≥ ⌈D_min^{F₂}/2⌉. PROVED.
- **Over ℚ: GAP.** As a ℚ-function, the parity space is not low-degree: an F₂-linear form has real degree up to dim A. A ℚ witness is therefore not an NS certificate of degree 2k in the x variables, and k_min^ℚ and D_min^{F₂} measure different things. Fano: k^ℚ = 2 > k^{F₂} = 1.
- The bound is not tight. A general F₂ witness 1 = ⊕p_iq_i (T212) has arbitrary multipliers p_i, so D_min can be much smaller than 2k_min.

## 3. Communication bound: range

- D^cc ≤ N + 1 always (trivial protocol), so log₂|S_L∩S_R| ≤ λ·log₂3 is at most linear.
- This bounds the information exchanged between two fixed halves, not time. It cannot become super-polynomial.

## 4. Measurement (evidence only)

- 2572 random UNSAT instances, N ≤ 12.
- k_min^{F₂} = 1 in **all** of them.
- k_min^ℚ = 1 in 2568 and = 2 in 4 (dim A ≥ 3).
- Small random instances are easy, so the data say nothing about hard families.

## 5. Opposing bounds for one method (PROVED as a combination; input NOT REVIEWED)

- **Method:** the order-k overlap search of §1. Upper bound poly(N, M, M^k) on its cost.
- **Lower bound:** suppose a family has D_min^{F₂} = Ω(n). Lauria–Nordström k-colouring graphs, via the local T138 reduction, are expected to; this is from memory and not checked. Then k_min^{F₂} = Ω(n), and the method must build ≥ C(M, Ω(n)) = M^{Ω(n)} overlaps.
- This is an upper and a lower bound on the **same resource** (the overlap order) of the **same method**: an exponential lower bound for this algorithm family.
- By Cook–Reckhow (T208 §6) it is not a bound against all algorithms, so P ≠ NP is not claimed.
- **Next step.** Build the T138 encoding of a Lauria–Nordström instance and measure k_min^{F₂} and D_min^{F₂} as n grows. This needs N far beyond 12, so rank computations on G_k are required instead of enumerating A.
