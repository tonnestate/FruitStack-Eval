# T361 — Pessimistic-estimator witness decoder (T269 Prop 269.4), proven and measured (Claude, 2026-12-04)

Owner directive 2026-12-04 ("Zertifikatsrekonstruktion nach Cook"): start at T269 Proposition 269.4,
combine with T271 / Lemma 6.5a / T344; prove `F erfüllbar ⟹ Φ*(F) > 0` plus an efficiently computable,
reconstruction-capable continuation — which "darf nicht lediglich die Lösungsanzahl oder ein SAT-Orakel
unter einem anderen Namen enthalten." The owner explicitly acknowledged the general Φ positivity claim is
P=NP-equivalent. This cycle builds the decoder, proves it, gives its exact cost, and pins the gap.

Artefacts: `lean/T361_PessimisticWitnessDecoder.lean` (5 theorems, rc=0, no sorry — only a `push_neg`
deprecation warning); `checks/t316/src/bin/t361.rs` + `checks/t316/t361-2026-12-04.out`. Rust only,
local/synthetic data only. RustedDuck/V26 untouched; no compression work.

## The object (from T269, verified there on 119 instances)

Exact-One-3SAT over F₂. Variables x₀…x_{n−1}; per clause {a,b,c}:
- `A   = {x : x_a ⊕ x_b ⊕ x_c = 1 ∀ clause}` — the parity space (odd weight: 1 or 3 true), affine.
- `B_j = A ∩ {x_a = x_b = x_c = 1}` — weight-3 (all three true), affine.
- `Sol = A ∖ ⋃_j B_j` — weight exactly 1 per clause = exact-one solutions (T269 Prop 269.1).
- `φ(A_fix) = |A_fix| − Σ_j |A_fix ∩ B_j|` — first-Bonferroni / Boole lower bound (Prop 269.4).

Each cardinality is `2^dim`, `dim = n − rank` over F₂ by Gaussian elimination — polynomial, no oracle.

## What is NEW vs existing

Existing (not re-proved, credited): the **method of conditional expectations / pessimistic estimators**
is classical (Erdős–Spencer; Raghavan 1988). T269 Prop 269.4 already states this decoder for the
Exact-One residual and reports it verified empirically on 119 instances. T359 established search≡decision;
T360 the affine-propagation core.

NEW in T361:
1. **Machine-checked proof that the decoder is sound, additive, witness-free and oracle-free.**
   - `boole`: `φ(A) ≤ |Sol|` (Boole/union bound via `Finset.card_biUnion_le` + `cast_card_sdiff`).
   - `sound`: `φ(A) > 0 ⇒ Sol ≠ ∅` — a preimage **exists**, certified with no oracle and no presupposed bits.
   - `phi_additive`: `φ(A₀ ⊎ A₁) = φ(A₀) + φ(A₁)` under fixing one coordinate (partition additivity of |·|).
   - `descent`: `φ > 0 ⇒ φ(child₀) > 0 ∨ φ(child₁) > 0` — a positive child always exists; iterate n times
     ⟹ reconstruct a witness bit-by-bit, each step one rank computation. This is Cook's `y = S_R(w)`
     restricted to the subclass `{φ_root > 0}`, built by mathematical computation, not enumeration.
2. **The exact gap, CONSTRUCTED and proven** (`phi_not_necessary`): a satisfiable instance over F₂² with
   `Sol` nonempty yet `φ ≤ 0`. So `φ > 0` is **sufficient, not necessary** — the precise point where the
   decoder falls silent. The Rust layer reproduces the same gap on Exact-One instances.

## Measured (t361.rs; local/synthetic only)

| instance | n | m | φ_root | Σ 2^{−c_j} | SAT | outcome |
|---|---|---|---|---|---|---|
| sparse:n8 | 8 | 2 | +32 | 0.500 | yes | **DECODED + VERIFIED** (poly, n steps) |
| sparse:n12 | 12 | 4 | 0 | 1.000 | yes | GAP: SAT but φ≤0, decoder silent |
| dense-overlap:n8 | 8 | 10 | −8 | 5.000 | yes | GAP: SAT but φ≤0, decoder silent |
| scale m=3 | 9/21/42/60 | 3 | 2^{n−5} | <1 | — | DECODED + VERIFIED at every n (poly in n) |

Random Exact-One-3SAT, n=16, 40 seeds per density:

| m | φ>0 & decoded | φ>0 & SAT | **GAP (SAT, φ≤0)** | UNSAT (φ≤0) |
|---|---|---|---|---|
| 6 | 0 | 0 | **40** | 0 |
| 10 | 0 | 0 | **39** | 1 |
| 14 | 0 | 0 | **18** | 22 |
| 18–32 | 0 | 0 | 0 | 40 |

## Reading — advance and the exact wall

**Advance (proven + measured).** Where `φ_root > 0`, the decoder is a sound, polynomial, witness-free,
oracle-free certificate reconstructor: it reconstructs and **verifies** an exact-one witness in exactly n
Gaussian-elimination steps (measured to n=60, φ_root = 2^55, each step poly in n). The positivity test
`φ_root > 0` is itself poly. This answers Cook's search problem **exactly on the union-bound slice**
`Σ_j 2^{−c_j} < 1` (c_j = codim of B_j in A), and no further — matching T269's sufficient condition.

**The wall, quantified (not relocated).** `φ_root > 0 ⇔ Σ_j 2^{−c_j} < 1` is an O(1)-clause / low-overlap
regime: since every clause has codim c_j ≤ 3, Σ ≥ m·2^{−3}, so φ_root ≤ 0 as soon as m ≳ 8 — and the
measurement confirms random satisfiable instances live almost entirely in the **GAP** (SAT yet φ≤0,
decoder silent), never in the positive region. The decoder scales in n but not in clause count.
Closing the gap = making the estimator tight for **all** satisfiable F, i.e. the full inclusion–exclusion
correction `Σ_{k≥2}(−1)^{k+1}S_k` (T269 Prop 269.5, Möbius support NOT bounded by m^k). That continuation
is exactly what the owner flagged as P=NP-equivalent: any poly, additive estimator positive on every
satisfiable F would decide SAT in poly time. T361 does not supply it. **No P=NP claim.**

The continuation is therefore not "the solution count or a SAT oracle under another name" — φ is a genuine
Boole lower bound computed by rank, strictly below |Sol|; its failure is explicit (φ ≤ 0 on a measured,
proven-nonempty gap), not hidden in an unanalysed operator.
