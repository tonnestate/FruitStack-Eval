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

## 10. Compensated elimination (owner proposal, 2026-12-07 night): checked and tested

**Elimination law: BEWIESEN** (owner derivation, cross-checked by enumeration with 0 deviations over 3000 random systems). Write q_j = p·A_j + B_j. Then ∃p ⇔ (1+A_j)B_j = 0 for all j and A_iB_j + A_jB_i = 0 for all i, j. Reconstruction: p = OR_j B_j. The §4 example (a+ab = 0, ac = 0, p = bc) is correct.

**Lemma 364.10 (subsumption): BEWIESEN.** Every condition the procedure derives is a degree-3 F₂ PC consequence:
- (1+A_j)·q_j = (1+A_j)B_j, because p·A_j(1+A_j) = 0 multilinearly;
- A_i q_j + A_j q_i = A_iB_j + A_jB_i.

When the q_j are quadratic, the A_j are linear, so these are products of a span element of degree ≤ 2 with variables, and therefore have degree ≤ 3. Saturation y_i·q is the same rule. Repeating rounds in which "every residual returns to quadratic space" stays inside the closure W₃ = the closure of the axioms under (multiply a degree-≤2 span element by a variable). Consequence: if 1 ∉ W₃, no sequence of compensated eliminations with quadratic residuals reaches a contradiction.

**Test (prediction from the plan: degree 3 fails for larger m, because of the PC degree lower bound for PHP, EXTERN Razborov 1998):**

| Instance | sat3 (Rust, parity-eliminated) | Python cross-check (independent, without parity elimination) |
|---|---|---|
| PHP(4,3) | refuted | refuted |
| PHP(5,4) | refuted (d = 15, dim 499) | refuted |
| PHP(6,5) | **not refuted** (d = 24, dim 1855) | **not refuted** |
| PHP(7,6) | not refuted (d = 35) | — |

All SAT controls PHP(m,m) are not refuted (sound).

**Verdict (corrected 2026-12-07, owner; scope error by Claude):** ~~Universal Compensated Elimination Hypothesis as a complete decision procedure at degree 3 — WIDERLEGT on PHP(6,5)~~ — **withdrawn: quantifier error.** The hypothesis quantifies over *satisfiable, nonterminal* residuals R (∀R ∈ SAT: R nonterminal ⇒ ∃p: CompElim(R,p) succeeds). PHP(6,5) is UNSAT, so it does not satisfy the premise and cannot be a counterexample. Incompleteness of degree-3 PC does not imply incompleteness of a decider that certifies progress on every SAT residual and rejects stalled nonterminal residuals by contraposition of the SAT-progress theorem.

Classification:
- **Degree-3 refutation completeness (UNSAT proof system):** incomplete (PHP(6,5) not refuted). Empirical evidence from two independent implementations, subject to verification of the closure computation.
- **Universal SAT-progress hypothesis:** **OFFEN, not refuted.** A counterexample must be satisfiable and nonterminal, with every admissible compensated-elimination candidate failing. None has been presented.
- **Elimination law, reconstruction p = OR B_j, compensation, polynomial candidate check, costs of successful sequences:** retain their established scope (BEWIESEN, see above).
- Open definitional point: the precise predicate "CompElim(R,p) succeeds" (e.g. residual stays quadratic and of polynomial size) must be fixed before the hypothesis can be tested or proved.

No further UNSAT experiments on this question (owner order).


**Addendum 2026-12-07 (owner, from the primary source): 1 ∉ W₃(PHP(6,5)) is BEWIESEN.**
- Source: Impagliazzo–Pudlák–Sgall, ECCC TR97-042. Def. 1.2 includes the functional axioms x_ij x_ij′ = 0. Thm. 2.9 gives PC degree ≥ ⌈m/2⌉ + 1 over every field. Status EXTERN: checked against the primary source by the owner; Claude has not read it.
- Transfer to Exact-One:
  - s_j = 1 + Σ_i x_ij is affine;
  - x_ij s_j = Σ_{k≠i} x_ij x_kj (collision axioms);
  - s_j² + s_j = 0 holds automatically.
  - The parity-eliminated coordinates of `sat3` simulate degree-D derivations at degree ≤ D in the original variables.
- Consequence: 1 ∉ W_D(PHP(m+1,m)) for m ≥ 2D − 1. For D = 3 this is exactly m = 5.
- The measurement (refuted at m = 3, 4; not at m = 5) meets the threshold exactly.
- Scope: this is a statement about the degree-bounded proof system only, not about the runtime of the full graph.

Reproduce: `checks/t364adv`, `cargo build --release && ./target/release/pnp_t364adv sat3 6` (→ `sat3-2026-12-07.out`); `python3 checks/t364adv/crosscheck_sat3.py 5`.

## 11. Formal definition of universal SAT progress (owner order 2026-12-07)

**Definitions.**
- R = {q_1..q_m} is quadratic over F₂ in the free coordinates y_1..y_d (parity parametrisation from §1; pivots are Gauss pivots of A in ascending variable order).
- W\* = degree-3 saturation of R (§10). For a coordinate p, Q\*_p := W\* ∩ B_{≤2} ∩ F₂[y∖p] (**p-free**).
- With q_j = p·A_j + B_j, let C_p = {(1+A_j)B_j} ∪ {A_iB_j + A_jB_i}.
- SUCCESS(R,p) :⇔ C_p ⊆ span(Q\*_p ∪ ⋃_{i≠p} y_i Q\*_p). The new residual is R' := basis of Q\*_p (≤ 1+d'+C(d',2) equations).
- Terminal(R) :⇔ d = 0 or R ≡ 0 (every q_j is the zero polynomial). Both are polynomially decidable.

**Note on the reading (Claude):** the restriction "p-free" is mandatory. Without it the criterion is trivial: (1+A_j)B_j = q_j + A_j q_j ∈ span(Q ∪ yQ) always (Lemma 364.10), so every p would "succeed" and no projection would take place.

**Lemma 364.11 (exactness; necessary condition): BEWIESEN.** SUCCESS(R,p) ⇒ V(Q\*_p) = π_p(V(R)).
- ⊇: every element of Q\*_p is a PC consequence of R, so it vanishes on V(R). Being p-free, it vanishes on π_p(V(R)).
- ⊆: let z be a zero of Q\*_p. Then z is a zero of every y_i q (q ∈ Q\*_p), hence of the whole span, hence of C_p. By the elimination law (§10), p exists.

**Corollary.** SUCCESS(R,p) ⇒ π_p(V(R)) is the zero set of a quadratic system ("Q2-definable"). If π_p(V(R)) is not Q2-definable for every p, every p fails, independently of how the closure is computed.

**Hypothesis H364 (owner):** ∀R reachable (step 0 = parity residual of a Positive Exact-One instance, then successful steps), R ∈ SAT, ¬Terminal(R): ∃p SUCCESS(R,p).

**Prediction before measurement** (written down before the code existed):

| Outcome | Prior | Conclusion | Next action |
|---|---|---|---|
| A: SAT, nonterminal residual with every p failing, already at n ≤ 14 | 0.7 | H364 falsified as specified | minimise; check whether the semantic obstruction (corollary) holds |
| B: none in ≥ 20 000 SAT instances | 0.3 | evidence only, no proof | attempt a proof via the corollary |

Basis for the prior: the owner's own §7 example (abc = 0 is not Q2-definable) shows that projections of quadratic varieties are not Q2-definable in general. n = random positive 1-in-3 instances with n ∈ [6, 14], filtered SAT by brute force, each with all reachable residuals (DFS, cap 300 nodes).

**Result (outcome A, but rarer than predicted).** 20 000 SAT instances; controls OK (negative control abc = 0 is rejected, positive control ab = 0 is accepted, Lemma 364.11 asserted at every success with d ≤ 13); 2.2 M coordinate attempts, of which 11 869 failed. **1 counterexample to H364:**
- Instance: n = 13, clauses [5,2,11],[2,12,8],[2,0,9],[7,3,6],[6,5,11],[11,10,0],[1,8,3]; SAT, 20 solutions; free coordinates x4,x7,x9,x10,x11,x12 (d = 6).
- Reachable residual after two successful steps (local indices 0, 3): R = {1+y0+y2+y3+y1y2+y0y3 = 0}, d = 4, |V(R)| = 10. SAT, nonterminal.
- **Proposition 364.12 (BEWIESEN):** for every p, π_p(V(R)) = F₂³ minus one point (missing points (0,1,1), (0,0,0), (0,1,0), (1,0,1); checked independently in Python). F₂³ minus a point is not Q2-definable: for deg g ≤ 2, Σ_{z∈F₂³} g(z) = 0, so g vanishes on the eighth point as well. By the corollary to Lemma 364.11, **every p fails, independently of the closure**.
- **H364 (∀ reachable residuals) is therefore WIDERLEGT.** The counterexample satisfies every premise: SAT, nonterminal, reachable, and every coordinate p fails.

**Scope:** the same instance has 120 successful branches that reach Terminal and 2 that stall. The weaker variant **H364′ "there exists a successful path to Terminal" is not refuted (OFFEN)**. A decider must then choose the order of p, and stalling only implies UNSAT if H364′ holds and the choice is complete; branching over p is excluded by condition 5. Coverage: the DFS cap of 300 was hit in 5 231 instances, so further stalls are possible.

Reproduce: `checks/t364adv`, `cargo build --release && ./target/release/t364prog 20000 300` (→ `prog-2026-12-07.out`), `./target/release/t364prog show` (→ `prog-cex-2026-12-07.out`).

### 11.1 Quadratic terminal operator (owner, 2026-12-07)

**Previous terminal definition (unchanged, scope of H364 in §11):** Terminal₀(R) :⇔ d = 0 or R ≡ 0. Under Terminal₀ the counterexample in §11 remains valid. **H364 with Terminal₀: WIDERLEGT, scope unchanged.**

**Owner observation (checked):**
- The stall residual factors as q = (1+y1)y2 + (1+y0)(1+y3), affinely ≅ ab + cd. Equality was checked on all 16 points.
- Witness y = (1,0,0,0): q = 0 ✓.
- Prop. 364.12 stays valid as a **projection obstruction**. It is not an obstruction to constructive witness generation.

**Satz 364.13 (quadratic terminal theorem): BEWIESEN.** Let q = c + Σa_i y_i + Σb_ij y_i y_j ≠ 1. Then q has a zero of Hamming weight ≤ 2:
- c = 0 → 0;
- c = 1 and a_i = 1 → e_i (q = 1+a_i = 0);
- c = 1, a = 0, b_ij = 1 → e_i + e_j (q = 1+b_ij = 0).

q = 1 is UNSAT. Cost O(d²). No branching.
**Scope:** a *single* equation only (dim span(R) = 1). It says nothing about systems with ≥ 2 independent equations.

**Terminal₁(R) :⇔ Terminal₀(R) ∨ dim span(R) = 1.** The witness is constructed by Satz 364.13 and checked against the exact projected solution set (by exactness, Lemma 364.11, it lifts to a full solution).

**H364₁ :** H364 with Terminal₁ in place of Terminal₀ (a new hypothesis, not a reinterpretation of H364).

**Prediction before measurement (same 20 000 instances, same seed, DFS cap 300):**

| Outcome | Prior | Conclusion | Next action |
|---|---|---|---|
| A: stall remains with dim span(R) ≥ 2 | 0.5 | H364₁ falsified | analyse the system |
| B: none | 0.5 | evidence for H364₁ | coverage caveat: DFS cap |

**Result (outcome B):**
- With Terminal₀ the run reproduces §11 exactly (1 stall).
- With Terminal₁: **0 stalls** in 20 000 SAT instances.
- 615 679 terminations by Satz 364.13; every witness lies in the exact solution set (assert).
- Satz 364.13 yields y = (1,0,0,0) on the §11 residual.

Status: **H364₁ OFFEN.** This is empirical evidence, no proof.
- n ≤ 14, d ≤ 11.
- The DFS cap was hit in 3 339 instances, so not all reachable residuals were checked.
- The open core is systems with dim span(R) ≥ 2 in which every p fails semantically (Lemma 364.11). None was found up to d ≤ 11.

Reproduce: `./target/release/t364prog 20000 300 t1` (→ `prog-t1-2026-12-07.out`); `t0` = Terminal₀.

### 11.2 Terminal₂: rank-bounded counting and witness (owner, 2026-12-07)

**Derivation checked (Claude), step by step:**
1. **Weight bound.** For a nonzero multilinear f of degree ≤ k, take an inclusion-minimal monomial S of f. Then f(1_S) = 1, because no other monomial of f is a subset of S. So a zero of R exists with weight ≤ deg I_R ≤ 2r. ✓ (V(R) = V(span R), so reduction to a basis is allowed.)
2. **Character sum.** Z = 2^{-r} Σ_λ Σ_x (-1)^{Q_λ}. ✓
3. **Contraction.** For Q = uv + uL + vM + P:
   Σ_{u,v} (-1)^Q = (-1)^P Σ_u (-1)^{uL} · 2[u = M] = 2(-1)^{P+LM}. ✓
   Without a quadratic term, the sum is 0 if a linear term remains, and otherwise ±2^{#free}. ✓
4. **Witness.** Self-reduction via Z(R | x_i = 0) > 0. Restriction preserves degree ≤ 2 and rank ≤ r. ✓

**Satz 364.14 (Terminal₂): BEWIESEN** (pending implementation check): count and witness in O(2^r · poly(d)).
- Provenance: the single-equation case (counting zeros of an F₂ quadratic form) is classical (Dickson; Ehrenfeucht–Karpinski 1990; EXTERN, not re-read). The 2^r extension via character sums is presumably folklore. No search log, so the status is **ungesucht**.

**Note on scope (Claude):** Terminal₂ helps only if r ≪ d. For r ≥ d, 2^r ≥ 2^d is no better than enumeration.
- About the owner's remark "the criterion is only sufficient": correct in general. Prop. 364.12, however, is semantic (the projection is not Q2-definable at all), so for that residual every quadratic coordinate projection is impossible, not merely missed by the criterion.

**Prediction before measurement (rank r = dim span(R) vs d):**

| Outcome | Prior | Conclusion |
|---|---|---|
| A: at step 0, r ≥ d for most instances | 0.8 | Terminal₂ brings no gain at the start; it helps only on low-rank residuals |
| B: r ≪ d at step 0 | 0.2 | Terminal₂ is directly relevant |

Within the DFS, I expect r to grow after projections (Q\*_p contains up to 1+d'+C(d',2) equations), prior 0.6.

**Result §11.2:**
- **Implementation check:** 20 000 random systems (d ≤ 12, m ≤ 6) agree exactly with brute force. 15 963 witnesses are valid, and UNSAT is reported exactly when count = 0. → **Satz 364.14 confirmed by implementation.**
- **Rank of real step-0 residuals** (5 000 SAT 1-in-3 instances, n ≤ 22): r ≥ d in only 33 %, so **prediction A is wrong** (dated correction, the prior was 0.8). B ("r ≪ d") is not supported either:
  - mean r grows **linearly** with n, from 1.4 (n = 6) to 7.7 (n = 22), roughly 0.35n;
  - r/d ≈ 0.75 stays roughly constant.
  - No asymptotic conclusion from measurement (owner rule). In this sample r does not behave like O(log N).
- Consequence: Terminal₂ is proved polynomial on the class r = O(log N). It is **no evidence** that reachable residuals of Positive Exact-One lie in that class. Whether residuals fall into the class in the course of compensated elimination is open (not measured; Q\*_p can raise r).

Reproduce: `./target/release/t364count` (→ `count-2026-12-07.out`).

### 11.3 Effective rank via factorisation (owner, 2026-12-07)

**Checked:**
- (a) For disjoint components, Z(R) = Π Z(R_i), and the witness is assembled component by component. ✓
- (b) For shared variables s: Z = Σ_s Π_i Z(R_i | s), cost 2^b Σ 2^{r_i} poly. ✓ ρ_eff = b + max r_i.
- (c) Sample n ≤ 22: does not decide linear vs logarithmic. ✓ (Correction to §11.2: the wording "not O(log N)" refers only to the sample.)
- (d) Saturation can inflate the span rank without changing V. ✓ This is correct in general. The §11.2 measurement used the unsaturated step-0 residual (defect products), where it does not apply directly. A semantic measurement removes the objection anyway (below).

**Scope against the corpus:**
- Part (b) is exactly the T215 contraction law with interface width b.
- **T221** proves for the Ω blow-up instance: every width-based contraction costs ≥ 2^{Ω(tw)} for every basis; T215 has width Θ(N) on expander families.
- The 2^b term therefore falls under T221. Only the 2^{max r_i} part (Terminal₂, character cancellation) is non-width-based in the T221 sense.
- **Whether a decomposition with b + max r_i = O(log N) exists for all reachable residuals is OFFEN.** T221 constrains this only where b would have to be a contraction width.

**Measurement (semantic, independent of the basis):** if R splits into components with disjoint variables, V(R) is a product set over that partition. The finest product decomposition of V (after removing affinely determined coordinates) is a refinement of every such disjoint decomposition. If the largest factor spans all k coordinates, there is no decomposition with b = 0 and r_eff = r.

**Prediction before measurement (step-0 residuals, SAT, n ≤ 22):**

| Outcome | Prior | Conclusion |
|---|---|---|
| A: largest factor = all k coordinates in most instances | 0.7 | b = 0 decomposition does not help; the gain would have to come from b > 0 (T215/T221 scope) |
| B: factors substantially smaller than k | 0.3 | the effective rank is materially below r; measure max r_i |

**Result §11.3 (outcome B; prediction A wrong, dated correction):**
- Control passed.
- 3 000 SAT step-0 residuals: the largest product factor spans all coordinates in only 19 % of cases. Mean largest factor is 2.9 out of 5.5 core coordinates.
- With growing n the whole-share falls (45 % → 7 %), and the largest factor stays at about half of the core dimension (3.8 of 8.0 at n = 22).
- **Caveat:** the generator draws m ∈ [n/3, n] uniformly and so contains many sparse instances whose clause graph is disconnected. Decomposition there is the trivial component splitting.
- Not measured: dense / expander instances (the T215/T221-relevant class), and the residuals along elimination paths. Statements about growth are evidence on the sample only, not asymptotics.

### 11.4 Continuous transfer theorem (owner, 2026-12-08) — BEWIESEN, closed

Setting: Positive Exact-One-SAT, clauses of size ≤ 3, F(y) = (Ay − 1, y_i² − y_i), E = ½‖F‖₂².

- **Conditioning.** At binary solutions x*, J(x*)ᵀJ(x*) = I + AᵀA, hence σ_min(J(x*)) ≥ 1. BEWIESEN.
- **Rounding.** ‖F(y)‖_∞ ≤ ε ⇒ |y_i − x_i| ≤ 2ε for the rounded x; a clause of size s rounds exactly if ε < 1/(2s+1), i.e. ε < 1/7 for s = 3. BEWIESEN (probably standard; not checked against T291).
- **Transfer Satz 364.15.** F ∈ SAT ⇔ inf_y E_F(y) < 1/98, since E < 1/98 ⇒ ‖F‖_∞ ≤ ‖F‖₂ < 1/7. Both directions are O(n). BEWIESEN.
- **Consequence.** A constant termination threshold suffices: no exact continuous zeros and no unbounded precision are needed. Reaching E < 1/98 is equivalent to the original problem. Its polynomiality is part of MI-21′ and stays OFFEN.
- **Scope correction (owner).** Local minima with E ≥ 1/98 block procedures that decrease E monotonically (gradient-type descent). They are **not** an obstruction for algebraic compensation operators or the evolutionary graph control, which do not descend E. ~~"every local repair operator stalls there"~~ (Claude, 2026-12-08, overgeneralised).

### 11.5 Homotopy continuation and box barrier (owner, 2026-12-08)

Setting as §11.4; linear homotopy F_t = (1−t)F₀ + tF₁.

- **Corridor step size (owner).** ‖F_{t+h}(y)‖₂ ≤ ‖F_t(y)‖₂ + h‖F₁(y) − F₀(y)‖₂, so h < (1/7 − ‖F_t(y)‖₂)/‖F₁(y) − F₀(y)‖₂ keeps E_{t+h}(y) < 1/98. BEWIESEN. It is a witness certificate only at t = 1 (§11.4); for t < 1 it certifies corridor membership, not proximity to a zero of F_t.
- **Box barrier (owner; sharpened).** With the Boolean equations unchanged along the path, E < 1/98 forces |y_i² − y_i| < 1/7, i.e. y_i ∈ (−0.128, 0.173) ∪ (0.827, 1.128) (roots of y² − y = ±1/7). The sublevel set {E < 1/98} lies in 2ⁿ disjoint boxes, one per assignment; every connected sub-threshold path stays in one box, so the rounded assignment is invariant (owner: E ≥ 1/32 at y_i = 1/2). BEWIESEN; probably standard, not checked against the corpus.
- **Consequence 1.** With fixed Boolean equations, sub-threshold continuation can only verify the start assignment, not find a new one. Hence the Boolean part must be deformed (owner §3).
- **Consequence 2.** If the Boolean part is deformed, §11.4 rounding does not hold for t < 1. Genuine path tracking needs Smale α-theory / condition μ along the path; no μ bound exists for the structured Exact-One input. OFFEN.
- **Provenance (EXTERN, owner-checked).** Beltrán–Pardo (randomised average poly), Bürgisser–Cucker 2011 (condition-based, smoothed), Lairez 2017 (deterministic average poly, BSS), Lairez 2020 (rigid paths). All are for **square** systems with random input and find *some* zero. Exact-One is overdetermined (m + n equations, n unknowns); every square subsystem containing all witnesses generally has exponentially many zeros (the Boolean equations alone: 2ⁿ). The difficulty is selecting the right zero, not tracking one. This locates the problem; it is not an obstruction.
- **Location of the open work.** Algebraic compensation steps as discrete transitions between continuation segments = box changes. The number of box changes is the runtime question = MI-21′. OFFEN. LLL reconstruction is not needed (§11.4 rounding suffices).
- The threshold 1/98 is a sufficient rounding criterion, not equivalent to Smale's α criterion. A unique SAT solution does not imply exponential proximity to the discriminant (owner).

- **Status (owner, 2026-12-08, after targeted chat/corpus retrieval).** Homotopy is **not** reopened as a separate direction. Its functions map onto the evolutionary framework already studied: t ↔ evolutionary time; predictor ↔ adaptive operator choice; corrector ↔ algebraic compensation; region preservation ↔ certified state invariance; box change ↔ algebraic state transition; return to zero ↔ constructive reconstruction; condition-dependent step size ↔ cost-dependent transition control. Sources: T41, T76, T227–T230, T273–T275, T277–T279, T281–T283, T363, V17 Thm 11.5; chat "PvsNP Beweisrekonstruktion" 2026-12-06 (spectral projector P₀ = Π_{j=1}^{m}(I − H/j), blow-up compression A_t = (A₀+I)⊗J_{2^t} − I). This is a concept mapping, not a transfer theorem. The 1/98 threshold and the 2ⁿ-box separation were not found in older material; that retrieval was not exhaustive.

- **Algebraic bridging (owner, 2026-12-08).** The discrete transitions are realised by existing results: regions = cosets t₀+W of the common totally isotropic W from H-21 (T363 §21.6, `T363_H21.lean`: `h21`, `h21_gf`, no sorry), quadratics affine on each coset; transition R(z) = z + ℓ(z)d with exact identity q_j(R z) = q_j(z) + ℓ(z)(α_j k_j + β_j ℓ_j + α_jβ_j) (T363 §18.1–18.3, `T363_Select.lean`: `retract_identity`/`retract_safe`/`retract_commit`, no sorry); nonlinear x = y + q*(y)d (T363 §23.19). Derived (owner): π_W(R z) = π_W(z) + ℓ(z)π_W(d) — region change iff ℓ(z) = 1 and d ∉ W. BEWIESEN (one line: π_W linear). Number of regions 2^{codim W} ≤ 2^{2ks²}: polynomial if codim W = O(log N) (sufficient, not claimed necessary). No universal bound on the number of required transitions: MI-21′ OFFEN. Do not re-research M21 or the compensation identities.

- **State coverage (owner, 2026-12-08).** Complete algebraic state coverage is already part of the AND–OR–XOR hypergraph (V4; V9 §§9.6–9.7, Byte-to-System Lifting): E(a,b,c) = a⊕b⊕c⊕abc, 0x96 ⊕ 0x80 = 0x16 (= weight-1 indices 1,2,4), F(x) = Π_c E(ρ_c(x)). No separate coverage proof and no homotopy between assignments is needed. Representability is not evaluation: SAT ⇔ F ≢ 0 as a function ⇔ ML(F) ≠ 0 in B_n; the polynomial evaluation of that test is the open part (= MI-21′; cf. ABP width 2 / ML crux, D_L #P-hard). Do not re-research coverage, compensation identities or M21 as separate problems.

- **Target formulation (owner, 2026-12-08, final).** x* = x₀ ⊕ D(F, x₀), D = algebraically compensated total shift computed from the clauses via hypergraph + M21. Sufficient: (i) F ∈ SAT ⇒ x* ⊨ F; (ii) D polynomial-time computable. Then x* ⊨ F is checked in O(|F|), which gives decision + witness. D must be a function (fixed choice among witnesses); state dependence of single transitions does not matter. XOR evaluation, state coverage, reconstruction BEWIESEN. Universal polynomial computability of D = MI-21′, OFFEN; no additional obligation.

- **Direct XOR compensation (owner order, 2026-12-08).** Construction: x*_i := G_i(x*_{<i}, 1), G_i := ∃x_{>i} F, D_i := x₀_i ⊕ x*_i. (1) BEWIESEN (self-reduction invariant G_i(x*_{≤i}) = 1). (2) Cost: ~~pre-execution cancellation needs a ⊕-linear projection~~ (unfounded premise, owner correction 2026-12-08: the algebra contains AND and OR; ∃ need not be ⊕-linear). What is shown is only that a *purely ⊕-linear* projection fails: ∃z(A ⊕ B) = ∃zA ⊕ ∃zB. Counterexample A = z, B = 1⊕z: LHS = 1, RHS = 0. The correction term F₀F₁ in ∃z F = F₀⊕F₁⊕F₀F₁ is exactly the non-linear part. The ⊕-linear substitute Σ_z F = F₀⊕F₁ computes witness parity and fails on SAT inputs: F = {a,b,c} over {a,b,c,g} has 6 witnesses, Σ = 0. Repair by isolation (Valiant–Vazirani, EXTERN, randomised, success ≥ 1/(8n)) is not deterministic. No polynomial cost bound derived. F₀F₁ is neither a contradiction to M21 nor a lower bound. The construction approach is **not** refuted; MI-21′ OFFEN.

- **Nonlinear hypergraph compensation (owner order, withdrawn 2026-12-08).** Claude's answer (one-node rewrite ∃zF = 1⊕(1⊕F₀)(1⊕F₁); sharing bound |∃zF| ≤ |F| + |S_z(F)| + O(1), worst case 2^k|F|) duplicates existing results: T283 (D_n ≤ D_0 + n + Σ M_i), chat 2026-12-02 (H_{A∪B}(x,z) = ∨_y H_A(x,y) ∧ H_B(y,z), chain family O(r)), Integrated Paper Thm 11.10f (T_gen ≤ Σ G_i + O(n²δ); disjoint subinstances, reusable leaf certificates), T141, T269–T271, T277/T279, T287. No new content. A universal transfer of the premises of these cost theorems to all SAT instances was not found (owner retrieval, not exhaustive) — MI-21′ OFFEN. Do not re-derive.

- **Binding ranking of goals (owner, 2026-12-08).**
  1. Primary goal: proof of the class equality P = NP as posed by Clay (Cook, official problem statement).
  2. Mathematical requirement: proof of existence of a deterministic polynomial-time decider, constructive or nonconstructive (PNP-001_FINAL.md l. 4587; Thm 12.12 l. 4591).
  3. MI-21′: one possible constructive proof route, not a Clay requirement in its own right.
  4. Polynomiality of Φ: a procedure-specific obligation; it lapses if the class equality is proved otherwise.
  Logic: MI-21′ ⇒ P = NP; the converse is not proved for Φ (under P = NP, Φ could still be exponential). The missing proof of MI-21′ therefore says nothing about other routes. Withdrawn (Claude, 2026-12-08): every earlier statement in this file, the consolidation notes or memory that MI-21′ is the single/last obligation of the programme.
  MI-21′ must not be called the last open obligation of the whole programme, only the open obligation of this constructive route. Existence routes already investigated stay documented (memory pnp001_existence_routes_covered_2026-12-08); no new reconstruction loop.

### 11.6 Joint composition: saturation + factorisation + compensation + rounding (owner order, 2026-12-08)

- **C1 (BEWIESEN, cited).** Factorisation: SAT(F) ⇔ ∧_i SAT(B_i), witnesses compose (T271.3; UNIFIED §10). Work per block.
- **C2 (BEWIESEN, cited).** Additive saturation over ℤ: {y ∈ ℤⁿ : Ay = 1} = y₀ + Λ via HNF/SNF in poly time; empty ⇒ UNSAT, sound (T230, T232 SNF).
- **C3 (BEWIESEN, new, elementary).** On the saturated affine space V = y₀ + ker_ℝ A the clause residuals vanish exactly. With E_V(y) = ½Σ_i (y_i² − y_i)²: E_V(y) < 1/72 ⇒ max_i |y_i² − y_i| < 1/6 ⇒ |y_i − x_i| ≤ 2·max|r| (rounding lemma §11.4) ⇒ |Σ_{i∈c} x_i − 1| < 1 ⇒ x ⊨ F. General clause size s: threshold ε < 1/(2s), i.e. E_V < 1/(8s²). Improves 1/98 → 1/72 for s = 3.
- **C4 (BEWIESEN, cited).** Free coordinates: dim V = d = n − rank A ≤ ⌊n/2⌋ (T261.1, twin-free hypothesis). Polar contraction (T363 §23.19) reduces d bijectively where its criterion holds.
- **Composition (BEWIESEN).** C1–C4 give in poly time, per block: SAT ⇔ ∃z ∈ ℝ^d: max_i |Q_i(z)| < 1/6, Q_i(z) = y_i(z)² − y_i(z) quadratic in d ≤ n/2 unknowns (n equations). Rounding gives the witness in O(n).
- **Scope (exact).** The composition is a polynomial-time **equivalence** between Positive Exact-One and constant-accuracy feasibility of n real quadratic equations in ≤ n/2 unknowns. It is not a decision procedure. **Not established:** polynomial-time decidability of that feasibility question. This is the unproved inference of this composition only; it is not claimed necessary for Positive Exact-One ∈ P, and nothing is refuted. No nonconstructive existence argument arises from C1–C4.

- **Componentwise tolerance (owner, 2026-12-08; checked).** F ∈ SAT ⇔ ∃y ∈ ℝⁿ: |y_i² − y_i| ≤ 1/6 ∀i and |y_a + y_b + y_c − 1| ≤ 1/6 ∀ clauses. Proof of ⇐: |y² − y| ≤ ε < 1/4 gives |y − x| ≤ δ(ε) = (1 − √(1 − 4ε))/2 (exact root bound); δ(1/6) = (1 − 1/√3)/2 ≈ 0.2113. Then |Σ_c x − 1| ≤ 3δ + 1/6 ≈ 0.801 < 1, so Σ_c x = 1. BEWIESEN. (The cruder bound |y − x| ≤ 2ε of §11.4 would give 7/6 and does not suffice here.) Discrete–continuous equivalence and rounding: closed, not to be reinvestigated (owner).

### 11.7 Joint potential for continuous and algebraic evolution (owner, 2026-12-08; checked by Claude)

Gate residuals on the reduced T363 system: r_Bool = x² − x, r_AND = z − xy, r_XOR = z − x − y + 2xy, r_OR = z − x − y + xy, plus Exact-One clauses; E_H = ½ Σ_j r_j². S = variables + gates = poly(N).
- **Bit complexity (BEWIESEN).** Dyadic grid G_D ⊂ [0,1]^S, D = 2^{⌈log₂(16LS)⌉}; state length O(S log S). L = 1 + 5g: owner's bound, order O(S) plausible, constant not re-derived by Claude.
- **Grid descent (BEWIESEN).** y_{t+1} = Proj_{G_D}(y_t − ∇E/(2L)). Since y_t ∈ G_D: ⟨∇E, d⟩ + L‖d‖² ≤ 0, hence E(y_{t+1}) ≤ E(y_t) − (L/2)‖d‖² ≤ E(y_t) − L/(2D²) whenever y_{t+1} ≠ y_t (L-smoothness on the convex cube). Number of moves ≤ 4SD²/L = O(S⁴).
- **Joint potential (BEWIESEN).** 𝒫_t = (n − r_t)(B + 1) + E_{H_t}(y_t), B = 2S_max: a grid move lowers 𝒫 by ≥ L/(2D²); a productive T363 round lowers 𝒫 by ≥ 1 even if E rises by ≤ B. Total moves + rounds O(n·S_max⁴). E need not be monotone.
- **Rounding for gate residuals (BEWIESEN).** E_H < 1/98 ⇒ |r_j| < 1/7; |x_i − y_i| ≤ 2|y_i² − y_i| < 2/7; every r_j has support ≤ 3 and |∂_i r_j| ≤ 1 on [0,1]^S; so |r_j(x)| < 1/7 + 3·2/7 = 1, r_j(x) ∈ ℤ ⇒ r_j(x) = 0. Then the T363 back-reconstruction applies.
- **Not established.** The process stops at a stationary grid state (Proj returns y_t) or below threshold. A stationary grid state with E ≥ 1/98 at which no certified reduction operator applies is not excluded by this calculation. OFFEN, not WIDERLEGT; it is the open point of this route only (§11.5 ranking).
- **Closed within the parametrised route (owner, 2026-12-08).** Hybrid rule: E < 1/98 → round; numerical progress → continue; certified reduction → compensate/change representation; stationary and blocked → M21 factor evaluation (Satz 364.16) on the stored T363-reduced system R(F). T_total ≤ poly(N)(1 + 3^{ν₀(R(F))}); 𝓘(F) ≤ N^k ⇒ polynomial termination. Stationary grid states need not be excluded. BEWIESEN. No unconditional bound for all inputs follows.

### 11.8 Satz 364.16 — Parametrised polynomial time of the adaptive evolution (owner, 2026-12-08; checked by Claude)

For every Positive Exact-One instance F of length N, let R(F) be the T363-reduced system (At = b, ℓ_j k_j = 0) and ν₀ the size of a greedy maximal independent factor packing; 𝓘(F) := 3^{ν₀(R(F))}, computable in poly time (Gauss).
- **Linearisation.** Greedy maximality ⇒ every remaining pair has (λ,μ) ≠ (0,0) with λa_j + μb_j ∈ U; on each of ≤ 3^{ν₀} combinations ℓ_j, k_j or ℓ_j ⊕ k_j is constant, so ℓ_j k_j ∈ {c k_j, c ℓ_j, (1⊕c) ℓ_j} is affine.
- **Cost.** T_𝓔(F) ≤ O(N^{c+3}) + 3^{ν₀}·O(N³) + O(N²); 𝓘(F) ≤ N^k ⇒ T_𝓔(F) = O(N^{max(c,k)+3}).
- **Termination.** Φ_j = 3^{ν₀} − j decreases by 1 per evaluated combination. SAT: some combination is consistent and yields x*; UNSAT: all inconsistent.
- **Status.** BEWIESEN (content = T363 §21.9 P1, `T363_Pack.lean`; composed here as one parametrised theorem). This is Google's route 1 (conditional/parametrised proof), completed. Not claimed: 𝓘(F) ≤ poly on all inputs (§E/§F: ν₀ can be linear); convergence of a pure gradient method.
- **Binding status (owner, 2026-12-08).** Route 1 (parametrised) ABGESCHLOSSEN, not to be reopened. Universal bound ν₀(R(F)) = O(log N): OPTIONAL approach to extend 364.16, neither required for route 1 nor necessary for P = NP. Route 2 (general proof for all SAT inputs): open, independent of route 1.

### 11.9 Joint algebraic factor selection with SCC group consequences (owner, 2026-12-08; checked by Claude)

- **Construction.** Selection s_j ∈ {0,1} per factor pair (ℓ_j, k_j); consistency ⇔ ε ∉ span{r_{j,s_j}} (Rouché–Capelli over F₂). Unary exclusions and certified pair conflicts give a 2-SAT with O(m²) clauses; Tarjan SCC; for every SCC C the two orientation systems (including the current global rows At = b) give W_C^0, W_C^1; rows in W_C^0 ∩ W_C^1 are committed. Potential dim S + m, ≤ n + m productive rounds.
- **Soundness (BEWIESEN, Claude derivation, independent check pending).** Every witness t induces a total selection s(t) (any factor zero on t) that satisfies all conflict clauses; hence each SCC has a well-defined orientation on t and every row of W_C^0 ∩ W_C^1 holds on all witnesses, also when both factors vanish.
- **Limit.** 2-SAT certifies only pairwise consistency; higher conflicts (x = 0, y = 0, x⊕y = 1) remain. Then the hybrid M21 fallback (§11.7/364.16) keeps poly·(1 + 3^{ν₀}).
- **Provenance (corrected 2026-12-08).** 2-SAT over indicators with certified pair incompatibility (span test), Tarjan SCC, backbone and polynomial round bound already exist: T321–T324 step 4, T325–T330 steps 2–4 (`rank_chain`, `clause_chain`). Two-branch intersection for one literal: T363 §20.2 `split_commit`. ~~Not in corpus, probably new~~ (Claude, searched T363 only). Only the group form (row-space intersection W_C^0 ∩ W_C^1 per SCC instead of backbone forcing / depth-1 probing) was not found.
- **Status.** Sound polynomial closure operation; completeness not proved. OFFEN, nicht WIDERLEGT.

### 11.10 Affine interface absorption (owner, 2026-12-08; checked by Claude)

Blocks V_i interacting **only** through interface variables; B_i = P_i(V_i) = ∪_j (c_{i,j} + U_{i,j}) from the stratification ℓk = 0 ⇔ (ℓ = 0) ∨̇ (ℓ = 1 ∧ k = 0); hull H_i = c_{i,1} + Σ_j U_{i,j} + span{c_{i,j} ⊕ c_{i,1}}.
- **Certificate (BEWIESEN).** Distinct projected strata pairwise disjoint (c+U ∩ c′+U′ = ∅ ⇔ c⊕c′ ∉ U+U′, linear test) and Σ_j 2^{dim U_{i,j}} = 2^{dim U_i} ⇒ B_i = H_i (B_i ⊆ H_i, equal cardinality; poly-bit arithmetic). Sufficient only: partial overlaps are not covered.
- **Exact decision and reconstruction (BEWIESEN).** If every block absorbs: F ∈ SAT ⇔ the glued system P_ik z_i = P_ki z_k, z_i ∈ H_i (one system Mt = s, Gauss) is solvable. ⇒: P_i(witness) ∈ B_i ⊆ H_i. ⇐: z_i ∈ H_i = B_i lifts locally; blocks independent outside interfaces. Unsolvable ⇒ exactly UNSAT. Cost poly(N)·(1 + Σ_i S_i²) for explicit strata; S_i = 2^{q_i} for q_i product factors in block i (cost of this operator, not a necessary condition).
- **Controls.** Positive: interface dimension ≤ 1 always absorbs (every nonempty subset of F₂¹ is affine) → acyclic case recovered. Negative: two variables of one clause on an interface give {00, 10, 01}, 3 ≠ 4, certificate correctly rejects; the missing point is the abc term of E (0x16 vs 0x96). Non-linearity sits only in the gluing.
- **Provenance.** Global hull-exactness T363 §16.4 (here localised to interfaces, with certificate); bag-wise affine hulls as sound relaxation T306 F2 (`bagz`, no exactness, no reconstruction); interface cost 2^b Σ 2^{r_i} §11.3 l. 345 (factor 2^b removed under absorption); interface cancellation T52 (excess composition law, different notion); affine barrier T363 §23.2 (consequence operators only, no conflict). Counting certificate not found in `theory/` (grep for counting/disjoint-affine) → probably new as composition. **Correction 2026-12-08 (Claude):** gluing of exact affine boundary relations by one Gauss solve plus sections is already FINAL §10.6 Thm 10.7 (affine-section gluing, incl. the note that an outer affine hull is not an attainable family); only the disjoint-strata counting certificate for B_i = aff(B_i) remains not found.
- **Width (owner, binding).** Width parameters (treewidth, hypertree width, V26 Prop. 7.2, T282, 2^{O(w)} poly(N) of 2026-12-03) are OPTIONAL properties, never a premise of witness construction. Structural width ≠ computational cost: F_G = ∧_{uv∈E} E(z_u, z_v, s_uv) is satisfied by z ≡ 0, s ≡ 1 in O(|V|+|E|) for every G (FINAL Thm 11.11). No new hypertree-width hierarchy, no re-examination of bounded-consistency completeness (DO-NOT-RE-ATTACK, closed parametrised route).
- **DeepSeek correction (checked).** {x}, {y}, {x,y} is α-acyclic (GYO: both singletons are ears of {x,y}). BFMY needs relational pairwise consistency (equal projections on shared attributes); here π_x(R_xy) = {0,1} ≠ R_x = {0}, so BFMY does not apply — pairwise solvability ≠ relational consistency. Bounded hypertree width gives a poly algorithm under its representation conditions, not completeness of the 2-SAT closure of §11.9.
- **Status.** Exact under absorption; existence of an absorbing decomposition with poly many strata for every SAT instance (or its production by representation change) is one option, not an obligation. OFFEN, nicht WIDERLEGT.

### 11.11 Direct end-state reconstruction via Krylov recurrence (owner, 2026-12-08; checked by Claude)

- **Joint state.** Operator, hypergraph, reconstruction state and clock in one state s; s_{t+1} = G_F(s_t) (adaptivity unchanged); accepting states absorbing; readouts h_0 (accept), h_1..h_n (witness bits), optionally accumulated compensation D_T = ⊕ d_t.
- **Koopman identity (BEWIESEN, = T38 §1).** h_j(s_T) = (K_F^T h_j)(s_0), K_F h = h∘G_F.
- **Krylov recurrence (BEWIESEN, = owner chat 2026-11-28 13:56/13:58; T66 §10, T72 (b)).** If K_F^r h = Σ_{i<r} c_i K_F^i h, P(X) = X^r − Σ c_i X^i, Q_T = X^T mod P = Σ q_i X^i, then h(s_T) = Σ_{i<r} q_i h(s_i); cost O(r² log T) over F₂ for a known recurrence, plus r evolution steps for h(s_0..s_{r−1}). T = 2^{N^c} ⇒ O(r² N^c). Path length and reconstruction cost are separated.
- **Precision (Claude).** The recurrence must be known with a certified order (derived from the algebra of G_F). Learning it from a prefix (Berlekamp–Massey on 2r terms) is unsound: in the example below every prefix shorter than 2^{4k−1} is identically 0, so BM returns the zero recurrence and predicts "never accepts".
- **Order example (BEWIESEN).** F = E(a,b,c) ∧ E(a,b,d) ∧ E(a,c,d) ⇒ b = c = d, a + 2b = 1, unique witness (1,0,0,0). For k disjoint copies the direct construction is linear; lexicographic enumeration (a-bit MSB) accepts only after ≥ 2^{4k−1} steps, so h_0 = 0^L 1^∞ with L ≥ 2^{4k−1} has linear complexity L + 1: a homogeneous recurrence of order r with r leading zeros stays 0. Recurrence order of a specific procedure can be exponential although the instance is trivially solvable. Same phenomenon as T66 Thm 10.4 (rank 2^n − 1, cheap evaluation).
- **Consequence.** Complexity of the evolution path ≠ complexity of the direct solution; neither step count nor the recurrence order of a particular path is a necessary bound for the derived decider (no rank condition, owner rule). Bypassing the procedure-specific runtime obligation is admissible; the derived decider itself must still run in polynomial time for P = NP.
- **Status.** §11.11 identities and example BEWIESEN (largely corpus: T38, T66 §10, T72, chat 2026-11-28). No universal polynomial evaluation follows. P = NP OFFEN, nicht WIDERLEGT.

## Ledger

- 2026-12-08 T364 §11.11: direct end-state reconstruction h(s_T) = Σ q_i h(s_i), Q_T = X^T mod P, O(r² log T) (BEWIESEN, corpus T38/T66/T72 + chat 28.11.); recurrence must be certified, not learned from a prefix (BM counterexample); order example with exponential linear complexity on a trivially solvable instance (BEWIESEN). No universal poly evaluation. OFFEN.

- 2026-12-08 Owner focus (refines option 2): **direct end-state reconstruction** — derive a poly decider from properties of the evolution instead of proving the original evolution polynomial (no convergence study). Matrix-power identity A = UV ⇒ A^t = U(VU)^{t−1}V, O(log t) products: correct for a fixed operator. Provenance (Claude check): state-dependent coupled evolution (H,E) ↦ G(H,E) is a fixed LINEAR Koopman operator on F₂^X (T38 §1, exact, compatible with the coupled architecture); repeated squaring T38 Finding F; affine grammar-compressed sequences poly T83 P6; bounded-ANF-degree closures constructive T38 O6; ~~T38 §5 records that this mechanism is poly exactly when the observable space … has a poly-size, poly-evaluable basis~~ (withdrawn, Claude 2026-12-08: superseded by T66 §10 — Thm 10.4 separates Hankel/Koopman rank from cost (rank 2^n − 1, O(n) evaluation), Prop. 10.5 nonlinear output maps on linear observations cost independent of rank; the right invariant is the (Φ, G, Ψ) representation cost, rank is only one upper bound; no rank condition is necessary). Direction already worked out in T66 §10 (shear decoupling 10.1, towers 10.2, coboundary 10.3, representation cost 10.6), T72 (b), T83 P6 — **closed as a separate direction (owner 2026-12-08), not a new work site**. Decider from SAT-side witness construction with clock: FINAL Thm 12.12 (l. 4587). ~~Open: such a basis for the Exact-One evolution~~ (withdrawn with the rank condition). P = NP remains OFFEN, nicht WIDERLEGT.

- 2026-12-08 Owner decision (binding): further work **only** on option 2 — a direct algebraic closure for blocked residuals without exponential factor evaluation, built from affine stratification, syndrome compensation, ideal quotients, additive saturation, recursive hypergraph gluing, direct XOR shift and certified back-reconstruction. Not assumed: universal absorption, logarithmic packing width, bounded hypertree width, global convergence. No further parametrised theorem counts as the target. Precisions: (i) 2-SAT consistency alone does not give global solvability (§11.9); (ii) Satz 364.15 and the certified reduction phase hold for **all** inputs; only the polynomial complete closure is restricted to subclasses. Current state: no unconditional polynomial-time proof; P = NP OFFEN, nicht WIDERLEGT.

- 2026-12-08 T364 §11.10: affine interface absorption (owner) — disjoint-strata counting certificate ⇒ B_i = aff(B_i); all blocks absorb ⇒ exact SAT/UNSAT by one Gauss system + local lift, poly(N)(1+ΣS_i²) (BEWIESEN). Width only optional (owner, binding); DeepSeek α-acyclicity/BFMY claim corrected. Universal absorbing decomposition: OFFEN.

- 2026-12-08 T364 §11.9: SCC group consequences W_C^0 ∩ W_C^1 for joint factor selection (owner) — sound, polynomial (BEWIESEN); 2-SAT/SCC/pair incompatibility itself already T321–T330 (Claude provenance claim corrected). Completeness OFFEN.

- 2026-12-08 T364 §11.8: Satz 364.16, parametrised polynomial time 𝓘(F) = 3^{ν₀} ≤ N^k ⇒ T = O(N^{max(c,k)+3}) for T363 + M21 packing + Gauss; BEWIESEN. Universal bound on 𝓘 not claimed.

- 2026-12-08 T364 §11.7: joint potential 𝒫 = (n − r)(B+1) + E for grid descent + T363 rounds, O(n·S⁴) moves; rounding 1/98 extends to AND/OR/XOR gate residuals (BEWIESEN). Stationary grid states above threshold without applicable reduction not excluded: OFFEN.

- 2026-12-08 T364 §11.6: joint composition C1–C4 = poly-time equivalence Positive Exact-One ⇔ constant-accuracy (1/6) real quadratic feasibility in ≤ n/2 unknowns; threshold on saturated space 1/72 (BEWIESEN). Decidability of the target not established; OFFEN, not refuted.

- 2026-12-08 T364 §11.5: binding goal ranking (Clay P = NP > existence of poly decider > MI-21′ as one constructive route > polynomiality of Φ). MI-21′ is the open obligation of the constructive route only.

- 2026-12-08 Reconstruction T227–T234 ↔ V17 Thm 11.5: see consolidation/RECON-T227-T234-V17-2026-12-08.md. UB-4 discharged unconditionally only for the T363 reduction phase (O(N^{c+3})) and T263 branches 1–3; T227–T234/T101–T127 costs are "under P = NP" (NP search per step) and cannot discharge it. Gap = blocked residuals (UNIFIED §9). MI-21′ OFFEN.

- 2026-12-08 T364 §11.5 status: homotopy NOT reopened (owner); mapped onto T41/T76/T227–T230/T273–T283/T363/V17 11.5. **DO-NOT-RE-ATTACK** as a separate direction: homotopy, local convergence theorems, zero reconstruction.

- 2026-12-08 T364 §11.5: corridor step size and 2ⁿ-box barrier BEWIESEN; with fixed Boolean equations continuation only verifies; Smale/Lairez are square/random/any-zero, not transferable without a μ bound; box-change count = MI-21′ OFFEN.

- 2026-12-08 T364 §11.4: Satz 364.15 (continuous transfer F ∈ SAT ⇔ inf E < 1/98, O(n) both directions) BEWIESEN, closed; not a new work site. Local minima obstruct only E-monotone descent, not algebraic/evolutionary operators.

- 2026-12-07 T364 §10 addendum: 1 ∉ W₃(PHP(6,5)) BEWIESEN (IPS TR97-042 Thm 2.9 incl. functional axioms; checked by the owner against the primary source; Exact-One transfer derived). Previously evidence only.

- 2026-12-07 T364 §11.3: factorised effective rank (owner). Formulas BEWIESEN; the 2^b part is a T215 contraction width (T221 scope). Semantic product factors of step-0 residuals are about half the core dimension in the sample (whole-share 45 % → 7 %). Dense/expander class not yet measured.

- 2026-12-07 T364 §11.2: Satz 364.14 (Terminal₂: count and witness in O(2^r poly d) via character sums + uv-contraction) BEWIESEN and implementation-checked (20 000 systems vs brute force). Provenance probably classical/folklore (Dickson, Ehrenfeucht–Karpinski; ungesucht). Step-0 rank r ~ 0.35n in the sample (n ≤ 22), not O(log N). Polynomial only on low-rank residuals.

- 2026-12-07 T364 §11.1: Satz 364.13 (single quadratic equation → witness of weight ≤ 2, O(d²)) BEWIESEN. Terminal₁ closes the §11 stall. H364₁: 0 stalls / 20 000 (DFS cap 300, 3 339 instances capped) → OFFEN, evidence only. H364 with Terminal₀ stays WIDERLEGT.

- 2026-12-07 T364 §11: H364 (every reachable SAT nonterminal residual has a successful coordinate) WIDERLEGT by the n = 13 instance, stall residual 1+y0+y2+y3+y1y2+y0y3 (Prop. 364.12: every projection = F₂³ minus a point, not Q2-definable). H364′ (some successful path exists): OFFEN.

- 2026-12-07 T364 §10: compensated elimination (quadratic residuals) ⊆ degree-3 PC (Lemma 364.10). Degree-3 refutes PHP up to (5,4) and not PHP(6,5): degree-3 PC is incomplete **as an UNSAT proof system** (that is the only scope). ~~DO-NOT-RE-ATTACK: "constant-degree compensated elimination decides Exact-One"~~ withdrawn (owner correction, quantifier error: the hypothesis concerns SAT residuals). **Universal SAT-progress hypothesis: OPEN.**

- 2026-12-07 T364 §9: Ψ_Q (degree 2) fails on PHP(m+1,m) from m = 3 (n = 15); prediction confirmed. Do not claim completeness of Ψ_Q.

- [Algorithm 3 constructive extension](../checks/t364/ALGORITHM-3-CONSTRUCTIVE-ALGEBRAIC-ELIMINATION.md): shared-coordinate projection with lifting, the limits of scalar cancellation and one-coordinate probing, and the cumulative bit bound.

- 2026-12-07 T364 (evening): ~~O₉ smallest residual obstruction~~ withdrawn; refuted by the degree-2 certificate ⊕q_j = 1 (owner); Ψ + (Q) closes it.
- 2026-12-07 T364: Φ + Z (F₂ affine propagation + 2-SAT on 2-circuits + T291 lattice) is sound and polynomial, but incomplete. O₉ is the counterexample. **DO-NOT-RE-ATTACK:** "F₂-linear algebra + pairwise reasoning + abelian characters decides Positive Exact-One" — refuted by O₉.
