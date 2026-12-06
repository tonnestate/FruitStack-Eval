# T199 — Joint matrix reduction for Exact-One over F_3: row reduction, column contraction, dimension projection (2026-12-01)

**Sources.** Owner messages of 2026-12-01: equilibrated residuals + Exact-One + syzygies; the F_3 contraction; consolidation.

**Worked by** Claude (Opus 5.5). Independent re-implementation: `checks/T199/contraction.py` → `contraction.out`. The owner withdrew their own 1500-instance claim as undocumented; this run replaces it.

**Not reviewed:** Bedert–Nakajima–Okrasa–Živný (FOCS 2025) and the binary-IP kernel literature.

**Scope:** D_U, Ω and the clocks are unchanged; no new branch; no new obligation; 40A is untouched.

## 1. Owner results checked (PROVED; check run)

| Claim | Status | Evidence |
|---|---|---|
| Linear F_3 cancellation: A^T w = 0, w^T 1 ≠ 0 ⇒ Ax ≡ 1 (mod 3) has no solution at all, giving the constant Nullstellensatz identity 1 = Σ λ_j r_j with λ = −w/(w^T 1) | PROVED (degree-0 multipliers over F_3) | — |
| Fano: parity-feasible assignments have 1 violated clause (7 assignments) or 7 violated clauses (1 assignment); min E = 4 on the parity space | CONFIRMED | contraction.out |
| Counterexample a+e+f = … : integer solution (−1,0,0,0,1,1), no Boolean solution. No linear certificate over any field exists, so Booleanity x² − x is needed: 1 = Σλr + Σμ(x² − x) (T138/T183 form) | CONFIRMED | contraction.out |
| Exact-One ⟺ Ax ≡ 1 (mod 3) on {0,1}^N | PROVED (sums 0..3) | — |
| z = x + 1: Positive 1-in-3 ⟺ ∃ z ∈ {±1}^N: Az = 1 over F_3 (A1 = 0, three occurrences per row) | PROVED | — |
| Contraction: v_j = ±v_i ⇒ {z_i v_i + z_j v_j} = span(v_i); exact quotient by W; recursive | PROVED | 1500 instances (with repeated variables): 0 deviations; SAT 458, UNSAT 1042, contraction active in 368, ≤ 3 rounds |
| Row basis: every variable that occurs in some clause occurs in a basis row ⇒ N_eff ≤ 3r; the basis instance is equivalent | PROVED (support of a linear combination ⊆ union of supports; dependent rows follow mod 3 and are Exact-One on Booleans) | 500 instances, 0 violations |
| 3COL / Exact-One matrix (vertex and edge equations with individual slacks) has no proportional columns when the graph has no isolated vertices | CONFIRMED (slacks = distinct unit vectors; colour columns have distinct supports) | — |

## 2. Joint relations of the three operations (PROVED)

- **(R1) Row bound from below.** r ≥ N_used / 3. For an explicit instance with N variables, row reduction never shrinks below N/3. Row reduction alone therefore needs N itself to be small.
- **(R2) Residual rank** ≤ min(s + 1, M − dim W). The owner's bound r_rest ≤ s + 1 is correct.
- **(R3) Contraction is inert on twin-free matrices.** If round 0 finds no proportional columns, then W = 0 and the recursion never starts. On the 3COL encoding the contraction does **nothing**, in every round, not just "not directly".
  - It becomes active only after a transformation that creates twins, i.e. columns with identical support.
  - RustedDuck normalize.rs (identical incident-factor sets become a compound coordinate) is exactly the round-0 twin detection, over N instead of the F_3 quotient (T196 §1).
- **(R4) Uniform access.** For tableau encodings L = poly(n) (Cook–Levin locality), so L is not the bottleneck. Everything lies in K and s.

## 3. Total cost T ≤ K + poly(n, s, L): classification (PROVED)

- The residual problem (∃ z ∈ {±1}^s with Σ z_j u_j ≡ b mod W) is an NP question of size poly(s, M − dim W).
- If K is computed without an oracle, then max(K, s, L) = 2^{o(n²)} (uniform) implies **D_U ∈ NTIME(2^{o(n²)})**. This is T190 (B) with k = 1.
  - Under P = NP this would contradict the hierarchy. So in the P = NP world, max(K, s) > 2^{o(n²)} infinitely often, given L = poly(n).
  - Unconditionally (B) with k = 1 is OPEN, and relative to TQBF it is false (Cor 190.3), so any proof must be non-relativising.
- **Weak unconditional joint bound.** Brute force over the residual costs 2^s·poly. If K and L are small and oracle-free, the hierarchy forces s ≥ n² − O(log n) infinitely often. This is consistent with everything above and is not an obstacle.
- **K is the critical size.** It is determined by the number of rounds ρ and by the representation of W. For explicit W, K ≥ dim W. For implicit W, K requires succinct linear algebra over F_3, whose cost is not determined by any of our laws. OPEN.

## 4. Verdict

- The owner's algebraic statements are CONFIRMED and documented by a run.
- The three operations combine into one architecture. Its cost condition max(K, s, L) = 2^{o(n²)} with K oracle-free is exactly (B) with k = 1 (D_U ∈ NTIME(2^{o(n²)})).
- On the original 3COL encoding the contraction is inert (R3). The decisive open quantity is K, the construction of W, on Ω's instances after twin-creating transformations.
- No contradiction; P ≠ NP not claimed.

## 5. Independent review (Codex, 2026-12-01) and corrections

**CONFIRMED:**
- F_3 cancellation, the Fano counts, the counterexample, Exact-One mod 3, the z = x + 1 map;
- contraction (proof; the run is evidence only);
- the row-basis claim (mathematically);
- R2, R3;
- the classification (conditional on the cost model);
- the weak bound;
- K as the bottleneck.

**Corrections accepted:**
- **Row-basis test.** The script's support check counts syntactic occurrences, not nonzero matrix coordinates mod 3. So R1 reads r ≥ N_eff/3, where N_eff counts only variables with a nonzero coefficient mod 3 (a triple occurrence (x, x, x) gives coefficient 0).
- **3COL GAP.** Encoding definition:
  - columns x_{v,c} have entries 1 in row "vertex v" and in rows "(uv, c)" for every neighbour u;
  - s_{uv,c} is the unit vector of row (uv, c).
  
  With no isolated vertices, two colour columns of the same vertex differ on the edge rows (c ≠ c'), and columns of different vertices differ on the vertex row. Slacks are distinct unit vectors and differ from every colour column, which has weight ≥ 2. So no two columns are proportional (the scalar 2 = −1 is excluded because all entries are in {0,1}).
- **R4 GAP accepted, made precise.** L is the cost of accessing **one** matrix entry by its index, in the succinct model. The index has O(n²) bits (time, position, symbol), the local Cook–Levin rule gives the entry, so L = poly(n). The explicit tableau size remains 2^{Θ(n²)}. §3 is to be read with this definition.
