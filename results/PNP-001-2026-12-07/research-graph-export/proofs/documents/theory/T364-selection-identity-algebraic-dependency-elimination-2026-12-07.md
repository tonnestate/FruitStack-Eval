# T364 — Selection identity and algebraic dependency elimination beyond contraction width (owner contract, 2026-12-07)

**Worked by** Claude (Opus 5.5). **Contract:** "Algebraic Dependency Elimination Beyond Contraction Width". It builds on T189, T215, T221, T268–T271, T291–T292 and T363 and does not reopen T25, T65 or T221.
**Code:** `checks/t364/src/main.rs` (Rust, std only).
**Status overview:** Identity 364.1 is BEWIESEN. Operator Φ is BEWIESEN sound, satisfiability-preserving and witness-reconstructing. Its cost is BEWIESEN polynomial. Completeness is WIDERLEGT by an explicit obstruction (§5). P = NP is NOT established. P ≠ NP is NOT established.

## 1. Representation: parity and carry over F₂

Positive Exact-One means Σ_{i∈C_j} x_i = 1 for all j. Over F₂ this is equivalent to:

- (parity) A x = 1;
- (carry) x_a x_b = 0 for every pair a < b in the same clause.

*Proof.* Parity 1 means an odd number of ones in C_j. Pairwise products 0 mean at most one. Together they mean exactly one. Conversely, exactly one gives parity 1 and no pair. □

Let 𝒲 be the affine span of the parity forms (bit vectors with a constant term). Every carry defect is then a pair (f, g) of affine forms with the constraint f·g = 0 on Sol(𝒲). In T271's terms these are exactly the codimension-≤2 residual defects. The forms are not assumed to be independent.

## 2. Identity 364.1 (selection identity) — BEWIESEN

Let D = {(f_j, g_j)} be the defects, and σ ∈ {0,1}^D a selection, with h_j(σ) = f_j if σ_j = 0 and h_j(σ) = g_j if σ_j = 1. Then:

  **F is satisfiable ⇔ ∃σ: 1 ∉ span(𝒲 ∪ {h_j(σ)}_j).**

A witness is every solution of the linear system 𝒲 ∪ {h_j(σ) = 0}.

*Proof.*
- (⇐) The linear system is consistent, so it has a solution x. Then x satisfies parity, and each defect has a factor h_j(σ)(x) = 0, so f_j g_j(x) = 0. By §1, x is an Exact-One solution.
- (⇒) Let x be a solution. Put σ_j = 0 if f_j(x) = 0, else σ_j = 1. In the second case g_j(x) = 0 because f_j g_j(x) = 0. So x solves 𝒲 ∪ {h_j(σ) = 0}, and 1 is not in the span. □

This turns the problem into a pure question about linear dependencies: **choose one form per defect so that no chosen subset, together with 𝒲, sums to the constant 1.** Call a set of chosen forms whose sum is ≡ 1 mod 𝒲 a *1-circuit*. The identity is not width-based. It contains no graph separator, so T221 does not apply to it.

## 3. Operator Φ (derived from T270/T271/T291)

State: the affine span 𝒲 (echelon form) and the live defects. Repeat until fixpoint.

(P) **Affine propagation** per live defect, after reduction modulo 𝒲. Write r(·) for the reduction.

| Case | Action | Justification |
|---|---|---|
| r(f) = 0 or r(g) = 0 | defect removed | f·g = 0 on all of Sol(𝒲) |
| r(f) + r(g) = 1 | defect removed | f·g = f(1+f) = 0 over F₂ |
| r(f) = 1, r(g) = 1 | UNSAT | f·g = 1 everywhere |
| r(f) = 1 | add g = 0 to 𝒲 | f·g = 0 ⇒ g = 0 |
| r(f) = r(g) | add f = 0 to 𝒲 | f² = f = 0 |

(T) **2-SAT on 2-element 1-circuits.** Use literals σ_j = s. For two literals from distinct defects with r(h) + r(h') = 1, add the clause ¬(σ_j = s ∧ σ_k = s'). If the 2-SAT system is unsatisfiable, F is UNSAT. A literal forced in every 2-SAT solution adds its form to 𝒲.

(Z) **T291 lattice check.** If A x = 1 has no integer solution (Hermite/Smith form), F is UNSAT.

**Theorem 364.2 (soundness, satisfiability preservation, witness reconstruction) — BEWIESEN.**

- (a) Every step preserves Sol(F). Removed defects hold on all of Sol(𝒲). Added equations hold on every solution:
  - In (P), by the case table.
  - In (T): every solution x induces, via 364.1(⇒), a consistent selection. A consistent selection contains no 1-circuit, so it satisfies every 2-SAT clause. Suppose the literal (j,s) is forced in all 2-SAT solutions, and some solution x had h_j(s)(x) = 1. Then h_j(1−s)(x) = 0. The selection with σ_j = 1−s, and for every other defect a factor vanishing at x, is consistent because x solves it. It therefore satisfies the 2-SAT system, contradicting the forcing. So h_j(s) vanishes on every solution.
  - (Z) concerns only real Boolean solutions, which are also integer solutions.
- (b) Every UNSAT output is correct.
- (c) If all defects are removed, every solution of 𝒲 is an Exact-One solution, and back substitution gives the witness.
- (d) The code checks every witness against the original clauses (`check`). The exhaustive and random runs (§6) found no soundness violation. A violation would panic.

**Theorem 364.3 (cost) — BEWIESEN.** Let n be the number of variables, m the number of clauses, P = 3m the number of defects, and w the word length.
- One reduction modulo 𝒲 costs O(n²/w) bit operations.
- (P) to fixpoint: at most n+1 changing passes, so O(n · P · n²/w).
- (T): 2P literals, at most (2P)² edges. Forced literals by reachability cost O(P · P²) per round. At most n rounds, because each round raises rank 𝒲.
- Total for Φ: **O(n·(P·n² + P³))** bit operations. Everything is over F₂, so there is no coefficient growth.
- (Z): Smith/Hermite form in polynomial bit complexity [Kannan–Bachem 1979, EXTERN, from memory]. The implementation uses i128 and is meant only for the small test sizes.

So Φ + Z is a polynomial, non-width-based operator.

## 4. What Φ eliminates and what remains

**Eliminated exactly:**
- defects with a constant factor modulo 𝒲;
- equal or complementary factor pairs;
- all 2-element 1-circuits, including their transitive consequences via 2-SAT;
- integer-linear infeasibility (mod-d characters, T291).

**Remaining (precise):** the selection problem of 364.1, restricted to 1-circuits of size ≥ 3. A selection is forbidden exactly when it contains a minimal 1-circuit with ≥ 3 elements from distinct defects. That is a hitting/transversal problem with hyperedges of size ≥ 3. The number of such circuits can be exponential (1386 already in the obstruction below). Materialising them is the analogue of the separator states of T271. This is the precise place where (CANCEL)/(PD) recur in the selection representation.

## 5. Smallest found residual obstruction — WIDERLEGT: completeness of Φ + Z

**O₉ = {3,4,6}, {0,3,5}, {3,7,9}, {5,6,7}, {0,6,9}, {1,8,9}, {0,7,8}** (9 variables, 7 clauses; variable 2 is unused).

- **Structure.** This is the Fano plane on {0,3,5,6,7,8,9}, with lines {3,6,8} and {5,8,9}. Each of these two lines has one incidence replaced by a new pendant variable: 8 → 4, and 5 → 1.
- **Why the pendants defeat (Z).** The pure Fano plane is refuted only by the mod-3 count 3·|S| = 7 (Z-check positive, `selftest`). The pendants absorb the count, and O₉ is Z-feasible.
- **Unsatisfiability.** UNSAT by enumeration of all 2⁹ assignments.
- **Φ state.** 21 live defects, rank 𝒲 = 6, no 2-element 1-circuit (2-SAT adds nothing), 1386 three-element 1-circuits.
- **Minimality status.**
  - n ≤ 6: exhaustive over all clause sets (n = 6: 2²⁰ sets) — no obstruction.
  - n = 7: all sets with ≤ 7 clauses (8.7 M) — no obstruction.
  - n = 7 with ≤ 9 clauses and n = 8 with ≤ 7 clauses: see §6.
  - Smaller obstructions with 8 variables and more clauses are not ruled out.
- The same pattern recurs in random runs with 9–13 variables and 7–9 clauses. All minimal obstructions found have exactly 3m defects alive and rank 𝒲 ∈ {m−1, m}. In other words, Φ eliminates no defect at all on them.

## 6. Evidence (empirical — supports, proves nothing about asymptotics)

| Run | Result |
|---|---|
| exh n=4,5,6 (all clause sets) | 0 obstructions; n=6: 988 837 UNSAT all refuted by (P) |
| exhm n=7, ≤7 clauses, Φ+Z | 0 obstructions (4 738 242 UNSAT refuted) |
| exhm n=7 ≤9 / n=8 ≤7 | see `checks/t364/exhm7m9-2026-12-07.out`, `exhm8m7-2026-12-07.out` |
| rand n=8…16, m≈0.6n…1.3n, 3000 each, Φ and Φ+Z | obstructions at n ≥ 10 near m ≈ 0.7–0.9n; none in the sampled over- or under-constrained regimes |

The prediction before measurement was that obstructions exist (prior > 0.95 for n ≤ 16). It was confirmed. These measurements say nothing about the cost of a *complete* procedure.

## 7. Result and remaining obligation

- **Explicit identity:** 364.1.
- **Applicability conditions:** all Positive Exact-One instances (with clauses of size > 3, all pairs are carry defects).
- **Cost:** 364.3.
- **Remaining obstruction:** minimal 1-circuits of size ≥ 3 in the selection matroid. O₉ is the smallest explicit instance found.

Next obligation, not done here: a constructive, polynomial operator that refutes O₉-type 3-circuit hitting structures in a way that uses the Boolean constraint. Abelian characters (T291 Item 5) cannot do this, and neither can pure F₂-linear algebra (364.1–364.3). Candidates are non-abelian or nonlinear cancellations (T291 "not yet investigated") and degree-3 lifts (T363 §23.19 polar contractions). Before any such operator is accepted, it must refute O₉ and be checked against the same sweeps.

**Provenance.** F₂ parity plus pairwise carry and Gauss–Jordan elimination combined with propagation is known from SAT solvers [Soos et al. 2009 CryptoMiniSat; Han–Jiang 2012 Gauss–Jordan in CDCL — EXTERN, from memory, not read]. The selection identity in this form and O₉: no prior work found (no search done, *unsearched*).

## Reproduce

```
cd /root/fruits/research/PNP-001/checks/t364
/root/.cargo/bin/cargo build --release        # rustc 1.100.1 (20ddd0171 2026-11-25)
./target/release/pnp_t364 selftest
for n in 4 5 6; do ./target/release/pnp_t364 exh $n; done
T364_Z=1 ./target/release/pnp_t364 exhm 7 7
T364_Z=1 ./target/release/pnp_t364 rand 10 8 3000 10008   # finds O₉
```

Repo base commit /root: 544c9aa. sha256 of `src/main.rs`: see `checks/t364/SHA256SUMS`. Date 2026-12-07.


## 8. Correction 2026-12-07 (evening): O₉ is refuted by a degree-2 certificate; Ψ had a gap

**Owner finding, verified.**
- Parameterise Sol(parity) of O₉ by a = x₀, b = x₃, c = x₆. The seven clause defects are q_j = x_a x_b (all three pair products of a clause coincide on Sol(parity)).
- As multilinear polynomials they are q₁ = bc, q₂ = ab, q₃ = ab+b+bc, q₄ = c+ac+bc, q₅ = ac, q₆ = 1+a+b+c+ab+ac+bc, q₇ = a+ab+ac.
- **⊕ q_j ≡ 1.** Independently checked on all 8 parity solutions, together with the identity q_j = defect of the parametrisation.
- So O₉ has an F₂ certificate with constant multipliers (degree 2). The number of violated clauses is odd on every parity solution.

**Why Ψ missed it (precise).** (P) only looks at single factors f and g modulo 𝒲. (T) only looks at pairs of factors. No step forms F₂ linear combinations of the **products** f·g as polynomials. §4 ("only 1-circuits of size ≥ 3 remain") was therefore an obstruction for Ψ, not for the selection representation. The statement "O₉ is a residual obstruction" is withdrawn: ~~O₉ is the smallest residual obstruction~~ → O₉ is an obstruction **only for Φ + Z without (Q)**.

**Step (Q) (BEWIESEN sound).**
- Reduce every live defect to f·g over the free parameters of 𝒲 as a multilinear polynomial (t² = t).
- Run Gaussian elimination over F₂ with quadratic monomials as leading terms.
- If 1 is in the span → UNSAT: every solution makes all q_j = 0, so every span element is 0 there.
- Linear span elements are added to 𝒲 (same argument), and the loop restarts.
- Cost: O(d²) monomials (d = number of free parameters ≤ n), elimination O(P · d² · min(P, d²)) bit operations per round, ≤ n rounds. Polynomial.

**Measured (Ψ_Q = Φ + Z + Q; empirical, no asymptotics).**

| Run | Result |
|---|---|
| selftest | O₉ → Unsat(qspan); pure Fano → Unsat(qspan) |
| exh n = 4, 5, 6 and exhm n = 7, ≤ 7 clauses | 0 soundness violations, 0 obstructions |
| rand n = 10…20, m ≈ 0.7n…n, 3000 each (72 000 instances) | **0 obstructions** |

- The prediction before measurement ("obstructions for Ψ_Q exist at n ≤ 20", prior 0.85) was **refuted** in these samples.
- Random instances of this size are weak tests. Next are adversarial families with UNSAT known by construction: PHP(m+1, m) as Exact-One (degree lower bounds for polynomial calculus, Razborov 1998, EXTERN, from memory) and PG(2, q) with pendant variables (the generalisation of O₉).
- Possible a priori limit: (Q) is a fragment of degree-2 polynomial calculus over F₂ (constant multipliers, iterated with linear propagation). Known PC degree lower bounds would then give hard families, provided they carry over to the Exact-One encoding. Not checked.

**Reproducibility caveat.** The Ψ_Q runs (`exhQ-2026-12-07.out`, `randQ-2026-12-07.out`) used the build from 19:02. At 19:07 Codex changed `src/main.rs` in parallel (`phi_on`, `add_quadratic_consequences`). The exact source of these runs is therefore not frozen. **Rerun on a frozen source required** before these numbers count as reproduced. `SHA256SUMS` describes the state before (Q).


## 9. Adversarial test: pigeonhole principle (2026-12-07, late)

Code: `checks/t364adv` is an independent re-implementation of Ψ_Q (P + Q + 2-SAT, without Z) with arbitrary clause sizes and multiword forms. Cross-checks: O₉ → Unsat(qspan); brute-force comparison on random 1-in-3 instances with n = 12/16/20 (905 UNSAT) gives 0 wrong answers and 0 unrefuted. A pivot bug (constant bit taken as pivot) was found by exactly this check and fixed before the PHP run.

PHP(m+1, m) as Exact-One: pigeon "exactly one hole", hole "exactly one of (pigeons, slack)". It is UNSAT by construction.

**Prediction:** Ψ_Q fails from small m on (0.85; reason: degree lower bounds for polynomial calculus on PHP, EXTERN, from memory). **Confirmed:**

| Instance | n | Ψ_Q |
|---|---|---|
| PHP(2,1) | 3 | Unsat(propagation) |
| PHP(3,2) | 8 | Unsat(qspan) |
| PHP(4,3) … PHP(9,8) | 15 … 80 | **Unknown**: no defect eliminated, rank = number of clauses |
| SAT control PHP(m,m), m ≤ 6 | | never refuted (correct) |

- **Classification.** PHP(4,3) (15 variables) is an obstruction **for Ψ_Q** (degree-2 constant-multiplier certificates + linear propagation + 2-SAT).
- **Z-check (T291).** It does not help. There is an integer solution: 4 pigeons on 3 holes with slack s_h = −1 on the doubly occupied hole.
- **Not yet run against PHP** (rule "portfolio before obstruction"): higher degrees (products with variables, degree 3+), T363 operators, T325–T330.
- **Important for the classification.** An LP step (s ≥ 0 rationally) refutes PHP immediately: summing the equations gives Σs = −1. PHP is therefore hard only for algebraic systems, not for counting/cutting-planes systems. Genuine adversaries must be hard for both. Candidates are random k-CNF reduced to Exact-One. No polynomial method is known for these; this is the P-vs-NP question itself.

## Ledger

- 2026-12-07 T364 §9: Ψ_Q (degree 2) fails on PHP(m+1,m) from m = 3 (n = 15); prediction confirmed. Do not claim completeness of Ψ_Q.

- [Algorithm 3 constructive extension](../checks/t364/ALGORITHM-3-CONSTRUCTIVE-ALGEBRAIC-ELIMINATION.md): shared-coordinate projection with lifting, the limits of scalar cancellation and one-coordinate probing, and the cumulative bit bound.

- 2026-12-07 T364 (evening): ~~O₉ smallest residual obstruction~~ withdrawn; refuted by the degree-2 certificate ⊕q_j = 1 (owner); Ψ + (Q) closes it.
- 2026-12-07 T364: Φ + Z (F₂ affine propagation + 2-SAT on 2-circuits + T291 lattice) is sound and polynomial, but incomplete. O₉ is the counterexample. **DO-NOT-RE-ATTACK:** "F₂-linear algebra + pairwise reasoning + abelian characters decides Positive Exact-One" — refuted by O₉.
