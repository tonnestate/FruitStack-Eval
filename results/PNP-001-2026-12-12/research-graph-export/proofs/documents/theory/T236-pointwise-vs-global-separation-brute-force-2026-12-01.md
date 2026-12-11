# T236 — Pointwise vs global separation: exhaustive count, Θ(n) gap family, k_min for D_U (2026-12-01)

**Source.** Owner message of 2026-12-01 (brute-force test of T235).

**Worked by** Claude (Opus 5.5). Check: `checks/T236/pointwise.py` → `pointwise.out` (own implementation; conventions: inputs, constants 0/1, XOR/AND gates on earlier wires, predicate = any wire; cases without unreachable targets count as success).

## 1. Owner claims

| Claim | Status |
|---|---|
| 256 maps on 2 bits, 4096 affine maps on 3 bits, 33 792 start cases | PROVED (4^4, 2^{9+3}, 256·4 + 4096·8) |
| 3-bit table: budget 0/1/2/3 global 576 / 2496 / 6512 / 14 096, pointwise 776 / 4510 / 11 700 / 23 147 | REPRODUCED exactly; 3-bit unreachable pairs 153 664 (owner's 155 488 includes the 2-bit systems) |
| 43.02 % → 70.64 % at budget 3 | PROVED (14 096 / 32 768, 23 147 / 32 768) |
| F = flip x₁, v₀ = 0: global invariant ∧_{j≥2} ¬x_j needs Θ(n) gates, each target separated by one literal ¬x_j (1 gate) | PROVED |
| S_x(k) is ∀∃∀; k_min(x), k_min(n) = max over rejected x | PROVED (definition) |

## 2. Classification (PROVED)

- **The gap is bounded by address length in the P = NP world.** Evaluating S_x(k) costs poly(k + a) under P = NP, where a is the state-address length (the ∀v and y range over a-bit states). By T235 the intersection I_* then has circuits of size poly(k + a). In the flip family k = 1, a = n, global = Θ(n) = poly(k + a): consistent. Pointwise separation can be much smaller than global separation, but only by a factor polynomial in (k + a) when P = NP.
- **What closes the chain.** An unconditional, uniform proof of k_min(n) + a(n) = 2^{o(n²)} for D_U gives, with P = NP, D_U ∈ DTIME(2^{o(n²)}), contradicting the hierarchy, hence P ≠ NP (owner, correct). This is (B) with k = 3. Under P = NP the bound is false infinitely often; unconditionally it is OPEN, and a proof must be non-relativising (Cor 190.3: false relative to some oracle).
- **Unconditional meaning.** k_min small would say that rejected inputs of D_U have Π₃-type certificates of size 2^{o(n²)} that are checkable in that time. No unconditional hierarchy theorem excludes this (D_U diagonalises against deterministic clocks, not against Σ₃-time); that is exactly why it is not refuted outright.
- **Measurement status.** The 3-bit systems are affine controls, not D_U (owner, correct). A finite series does not give an asymptotic law.

## 3. Verdict

Owner brute force REPRODUCED exactly; the Θ(n) vs 1 family is correct; pointwise separation is strictly more expressive per budget. In the P = NP world the gain is polynomial in (k + a). The target k_min(n) + a(n) = 2^{o(n²)} for D_U is (B), k = 3. OPEN.
