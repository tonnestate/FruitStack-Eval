# T133 — CTOC / certified Krylov closure, RustedDuck reverse transfer (Paket F) (2026-11-29)

Status: **CONDITIONAL / checked; Lean for Krylov invariance not yet written (OPEN).** Known theory (Kalman, Ho–Kalman, Berlekamp–Massey): KNOWN.

- Reference: RustedDuck `src/observable.rs` @9498f90 (identical at 7a758d1): exact ℚ elimination, first Krylov dependence, X^t mod p by square-and-multiply, answer = ⟨q, l·M^j b⟩. Caps MAX_RANK = 8, MAX_WORK = 65536; otherwise falls back.
- Finding 1: it uses the full Krylov rank r, not r_obs. With Berlekamp–Massey and certified bound r the order drops to r_obs (example "unobservable subspace": r = 7, r_obs = 2). Improvement proposal only; no change to the integration branch.
- Finding 2: native build fails at both mission commits: `src/database/conflict.rs:289` E0308 (`?` incompatible types); lib test also fails. Native RustedDuck numbers therefore unavailable; Python values below are NOT native benchmarks.
- checks/T133_krylov_ctoc_check.py (re-implementation, exact fractions, no caps): 14 families, all equal direct powering; Hankel rank = r_obs = BM linear complexity in every family; 0 counterexamples.
- Cost: arithmetic O(r² log t) ≠ bit complexity (Fibonacci t = 2^16: 17 polynomial multiplications, result 45498 bits). 5-cycle at t = 2^60: 61 multiplications.
- Field dependence: Krylov rank over ℚ ≠ over F₂ (M = [[0,1,0],[1,1,1],[1,0,0]], b = e0: 3 vs 2).
- Finite agreement is no certificate: shift on d = 10 gives 9 zeros, then 1; a d×d Hankel window suffices only given state dimension d.
Open: Krylov.lean (invariance, X^t mod p, unobservable quotient, Hankel = r_obs minimality).
