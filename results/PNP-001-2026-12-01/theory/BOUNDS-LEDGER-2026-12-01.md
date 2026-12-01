# PNP-001 Bounds ledger (owner proposal 2026-12-01: exclusions → quantitative bounds)

For each entry the ledger records five things: (1) the quantity, (2) the lower bound, (3) the premises and scope, (4) operators that could give an upper bound, (5) the collision condition. Only entries re-read in this session are listed. "Same object" means the same quantity, on the same inputs, under the same premises.

| # | Quantity | Lower bound (status) | Premises / scope | Upper-bound operators (candidates) | Collision ⇒ |
|---|---|---|---|---|---|
| L1 | time of any deterministic decider of D_U | > n·2^{n²} for infinitely many n (PROVED, diagonal) | unconditional; multitape TM, clock in own steps | Σ_k collapse of any sound certificate format under P = NP: c·B^{c_k} | B^{c_k} < 2^{n²} on the diagonal ⇒ P ≠ NP |
| L2 | budget B_V(x) = min size + verification of a certificate in a uniform sound format V with k blocks | B_V(x_{k_V,n}) > 2^{εn²} for every ε < 1/c_k, on infinitely many diagonal inputs x_{k_V,n} of V's own solver (PROVED under P = NP; T183 183.60, T254 §4) | P = NP; every uniform sound V with fixed k; c₂ = (a+δ)² (T254 §3) | implicit Ω refutations (T254 §2), Ω algebra as extension definitions (T254 §5c) | P = NP ⇒ B_V(x_{k_V,n}) ≤ 2^{εn²} **on the same x_{k_V,n}** ⇒ P ≠ NP |
| L3 | linear complexity L(x) of a_t = h(F^t z_0(x)) over a finite field; dimension d of every observation congruence (type Q1) | L(x) > 2^{n²/2 − O(log n)} for infinitely many n (PROVED, unconditional). Berlekamp–Massey time O(L² + L·poly(n) + M(L) log τ) must exceed the diagonal clock. [Exponent derived here from T186 §3's running time; check.] | unconditional; Q1 only (T253 §1) | congruence quotients, Koopman/finite-linear realisations | P = NP ⇒ L(x) ≤ 2^{n²/2 − ω(log n)} on the same inputs |
| L4 | local complexity K_lok of the diagonal history H_{k,n} (trace decoders) | K_lok(H_{k,n}) > B (PROVED under P = NP; T183 183.59) | P = NP; trace-type certificates | succinct space-time decoder (183.58) | as L2, restricted to trace formats |
| L5 | circuit size of functions in E | some f ∈ E needs > 2^n/(2n) (PROVED under P = NP; T183 183.75) | P = NP | — | P = NP ⇒ E ⊆ SIZE(2^n/(2n)) |
| L6 | time of space-s computations | SPACE[s] ⊄ TIME[s^{2−ε}] (Williams 2025; abstract-level) | unconditional, multitape | — | — |
| L7 | global F₂-ANF degree of tableau address functions | ≈ b (measured, analogues only; T253 §3) | measurement, not a theorem | circuit size (correct measure) | not an exclusion of C |

Quantifier-order rule (binding): in L2 the diagonal inputs x_{k_V,n} depend on V and hence on B. An upper bound must be proved for exactly these inputs, for the same V, with the same ε and the same k. A bound "for some inputs" or "for another format" gives no collision.
