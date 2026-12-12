# T244 — Time compression by sparse nonlinear residuals (2026-12-01)

**Source.** Owner message + script `T243_sparse_nonlinear_residual.py` (owner numbering T243; stored as T244 because T243 = symbol-set certificates). Combines T183 residual cancellation, T238 cell addressing and temporal composition.

**Worked by** Claude (Opus 5.5).
- Owner script unchanged: `checks/T244/owner/T243_sparse_nonlinear_residual.py`, run isolated (`python3 -I`) → `checks/T244/owner/owner_run.out`, rc 0.
- Own check: `checks/T244/growth.py` → `growth.out` (residual growth vs T; dependence on the initial row).

## 1. Owner claims

| Claim | Status |
|---|---|
| x_{t+1} = A x_t + E_t ⇒ x_T = A^T x_0 + Σ_t A^{T−1−t} E_t over F₂ | PROVED (variation of constants; E_t only affects times > t) |
| A(z)^{2^j} = A(z^{2^j}); single coefficient of A(z)^T by a carry DP over the bits of T, O(log T) steps | PROVED; 34 840 coefficient checks, 0 deviations; T = 2^1000 spot checks pass. Known (Lucas; additive CA, Martin–Odlyzko–Wolfram 1984 — from memory, NOT REVIEWED) |
| 128 rules with F(0)=0, 8 linear bases, 64 steps; 2 560 addressed reconstructions | REPRODUCED, 0 deviations; histogram identical (0:75, 1:8, 6:1, …) |
| Table (18, 30, 90, 110, 126, 150, 254) | REPRODUCED exactly |
| Rule 126, base l+r (rule 90): E = (l+c)(c+r); events at t_j = 2^j − 2, p = 0 | REPRODUCED for t < 1024 (10 events); closed form 4 355 cells, 0 deviations; t = 2^100 − 1 spot checks pass |
| General proof of the event law | Sketch; key step checked: (1+z)(z+z^{-1})^s = z^{-s}(1+z)(1+z²)^s gives ones in aligned pairs, so E = 0 inside each half-evolution. The meeting time 2^{m+1} − 2 is supported by the computation, not written out. Status: PROVED for t < 1024, general SKETCH |
| q(T) = ⌊log₂(T+1)⌋ events before T; T = 2^{n²} ⇒ q = n²; addressed cell in O(log² T) carry steps | CONFIRMED (follows from the law) |
| Under P=NP, residuals found chronologically by prefix queries, C ≤ (q+1)·poly(q+n+log T) | PROVED: each "∃ violating cell" query has witness poly(n, log T) and input the current list; later events do not change earlier rows |

## 2. Corrections / precisions

- **"75 rules need no residual" is a property of the single-seed input**, not of the rule. Rule 18 is nonlinear, q = 0 from one seed up to T = 256, but q = 114/152/212 at T = 32/64/128 from a random 41-cell row (`growth.out`). Rule 126 from the same random row: 42/52/66. Only the 8 linear rules have q = 0 for every input. For D_U the input is arbitrary.
- **Universal/chaotic rules do not compress.** Best base, single seed: rule 30 q = 1 039/4 131/16 548 and rule 110 q = 335/1 278/5 093 at T = 64/128/256 — factor ≈ 4 per doubling, i.e. q = Θ(T²) = a constant fraction of the tableau. Rule 110 is Turing-universal (Cook 2004, from memory).
- Rule 126 ↔ rule 90 replication is known (owner says so; not claimed as new).

## 3. Classification (PROVED)

- The residual list is a succinct, addressable description of the tableau with size s = q·poly(log T). Compression = the computation is nearly linear relative to a fixed composable base.
- **For D_U:** a residual list with q(n) = 2^{o(n²)} for all inputs gives
  - unconditionally: D_U ∈ Σ₂TIME(2^{o(n²)}) (guess list, ∀ cell check), i.e. DTIME ⊆ Σ_k-time = (B) (T171);
  - under P=NP: D_U ∈ DTIME(2^{o(n²)}), contradicting the hierarchy theorem.
  So q(n) = 2^{o(n²)} for D_U is (B) with s = q. Under P=NP it is false infinitely often (T183.65); unconditionally OPEN. Proving it would prove P ≠ NP, so the route is not circular but is exactly the known gap.
- The search procedure relativizes and is only as fast as q is small (passes the T233 filter as a method, not as a bound). Rule 110 shows q = Θ(T²) already for a universal rule on a trivial input.
- Difference from T242: here compression is real (q ≪ reachable states) — but only for computations that are almost linear. The open quantity moves from "number of states" to "number of nonlinear corrections"; for universal computation both are Θ(tableau) in the measured cases.

## 4. Verdict

- Owner computation REPRODUCED in full; algebra PROVED; rule-126 event law verified to t < 1024 with a correct key step.
- Corrections: q = 0 is input-specific; universal rules give q = Θ(T²).
- Constant/method-level; for D_U the requirement q = 2^{o(n²)} is (B). P ≠ NP not claimed.
