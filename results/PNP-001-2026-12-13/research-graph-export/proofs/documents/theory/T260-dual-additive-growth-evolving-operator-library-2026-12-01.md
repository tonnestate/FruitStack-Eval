# T260 — Dual SAT/UNSAT additive growth and a self-evolving operator library (owner P0, 2026-12-01)

Labels as in T183. Continues T258/T259. Code: `checks/dual_growth.py`, `checks/evolving_library.py`.

## 1. Dual additive growth theorem

Setting: V = F₃^m, R_0 = {0}, U_0 = V \ {0}, and R_{i+1} = R_i ∪ (R_i + a_{i+1}).

**Theorem 260.1 (PROVED).** U_{i+1} = U_i ∩ (U_i + a_{i+1}), with U_i = V \ R_i for all i. Hence b ∈ R_n ⇔ SAT and b ∈ U_n ⇔ UNSAT.
- Proof: translation by a is a bijection of V, so V \ (R + a) = (V \ R) + a. Then V \ (R ∪ (R + a)) = U ∩ (U + a). The last part is Theorem 258.1.
- Check (VERIFIED, `checks/dual_growth.py`): 400 random instances (184 SAT). U_i = V \ R_i at every step, and the b-criterion agrees with the DPLL reference. 0 violations.

**Theorem 260.2 (the plain complement adds no coset or Fourier invariant; PROVED).**
- (a) H(U) = H(R). Proof: R + h = R ⇔ (V \ R) + h = V \ R, because translation is a bijection.
- (b) 1_U = 1_V − 1_R. So the Fourier coefficients over F₃^m agree up to sign everywhere except at the zero character.
- (c) Consequently every coset quotient (T258.5/258.6) and every Fourier-sparsity measure has the same size for U_n as for R_n.
- Check: H(U) = H(R) explicitly, on every instance with |V| ≤ 729 (0 violations).

**Where the dual becomes informative.** U_n is never needed as a whole set. A certificate for b ∈ U_n is a set W ⊇ R_n with b ∉ W that is cheap to describe:
- an affine hyperplane: this is the F₃ linear certificate (Gauss);
- a variety of degree-d polynomials: this is Nullstellensatz / Polynomial Calculus of degree d;
- an integer linear relation with 0/1 bounds: this is §3.

Symmetrically, a certificate for b ∈ R_n is a witness x. Joint growth of the two processes therefore means jointly growing **outer** descriptions of R_n (UNSAT side) and **inner** points (SAT side). §3 implements exactly this.

## 2. The evolving operator library, defined

- L_0 = the clause equations Σ_{u∈c} x_u = 1 over ℤ, with x ∈ {0,1}.
- Evolve(L_t) = all cancelling compositions e₁·c₂(u) − e₂·c₁(u) for u ∈ e₁ ∩ e₂. Each result is a new hyperedge over the variables of both parents, with u eliminated.
- Verified: each new member is an integer combination of valid equations, so it holds on every 0/1 solution. This is sound by construction and needs no separate check.
- L_{t+1} = L_t ∪ Verified(Evolve(L_t)). New members are parents in all later rounds, so the operator space grows with the discoveries.
- Evaluation cost, proved: each member costs O(support) per evaluation. It is no unit-cost oracle. The rules are:
  - gcd test;
  - 0/1 bound test (contradiction);
  - bound fixing (forces variables).
- Dual decision with no branching:
  - a contradiction yields UNSAT, and the derivation is the certificate;
  - if all variables are forced and the clauses hold, the forced values are the SAT witness.
- Parameter S is the maximum support of a new hyperedge.

## 3. Results

**3a. Hard objects (VERIFIED by execution, finite; RE-VERIFIED 2026-12-02).**
- The first run had a soundness bug: the fixing rule for negative coefficients was swapped, and a SAT instance was reported UNSAT.
- After the fix: a soundness check against the DPLL reference on 3000 random instances gives 0 wrong answers. The table below was reproduced identically.
- No branching was used anywhere.

| Instance | Earlier status | Library S=4 | Library S=6 |
|---|---|---|---|
| K4 | F₃ certificate at root | UNSAT, 3 rounds, 22 members | same |
| G10 | resists F₃ linear and NS₂ (T258) | **UNSAT, 3 rounds, 47 members** | UNSAT, 107 |
| F16 | resists F₃ linear, NS₂ and PC₂ (T258) | **UNSAT, 6 rounds, 1743 members** | UNSAT, 4 rounds, 2027 |
| blind cores n=9, 300 sampled | resist F₃ linear | **300/300 UNSAT** | 300/300 |

- The LP relaxation does not explain this. x ≡ 1/3 satisfies every clause with three distinct variables, so {Ax = 1, 0 ≤ x ≤ 1} is always feasible.
- The refutations use integrality: the gcd test, and bound fixing iterated with cancellation.
- This is the first operator class in the graph that closes G10 and F16 without branching.
- 3-SAT reductions (n = 10..30, with 194–574 auxiliary variables): the library hit the 20,000-member cap on every instance, deciding nothing. Unbounded composition on reduction gadgets blows up.

**3b. Scaling on native positive 1-in-3 near the threshold:** see the appended table.

**Proved scope remark (PROVED).**
- With support ≤ S and coefficients bounded by B, the library has at most (2B+1)^S·C(n,S) members. Every round is then polynomial.
- Such a fixed (S,B) system therefore runs in polynomial time.
- If it decided all instances, positive 1-in-3 would be in P. So for each fixed (S,B) it is either incomplete or a proof of P = NP.
- The measurement in 3b decides empirically which of the two is observed as n grows.

## 4. Status

- 260.1 and 260.2: PROVED and VERIFIED.
- The evolving library is sound by construction. Its asymptotic behaviour is measured, not proved, in §3.
- **P = NP is NOT established. P ≠ NP is NOT established.**

## 5. Restriction audit of T258/T259 for a recursively evolving hypergraph (owner P0, 2026-12-02)

Each limitation stated earlier, the model restriction it depends on, and whether it survives removing that restriction.

| Earlier conclusion | Depends on restriction | After removal |
|---|---|---|
| 258.5/258.6: ≥ 2^{r−dim H} classes | Exact representation of R_n by cosets of a subspace | **Does not transfer.** Hyperedges that are integer relations, polynomials or composed subgraphs describe R_n from outside (outer descriptions, 260.1 dual) and are not covered. Only the coset class is bounded. |
| 258.9: deletion rules remove no core | Rules that only delete clauses | **Does not transfer** to rules that add hyperedges. The §2 library adds derived relations; deletion is not used. |
| 259.4/259.5: self-connection = span (inexact) | Composition rule "u + v" over F₃ without multiplicity tags | **Removed in §2.** Composition over ℤ with scalar weights, cancellation and 0/1 bounds keeps integrality information that F₃ forgets. |
| 259 §3: only constant factors improve | Fixed library (already CORRECTED in T259) | Withdrawn as a general claim. |
| 259 §5: EF non-automatable | Conditional and EF-specific | Applies to the architecture only through a proved simulation. See below. |

**What still holds unconditionally (PROVED, model-independent):**
- (U1) For every **fixed** finite rule set with polynomial cost per step and a polynomial bound on the number of steps, completeness on positive 1-in-3 is equivalent to positive 1-in-3 ∈ P. This is not a boundary, only a target statement.
- (U2) Cost accounting: a hyperedge of support s with integer coefficients of bit length β costs Θ(s·β) to store and evaluate. A hyperedge that "encodes a whole subcomputation" costs at least the description length of what it encodes (counting). Unit-cost oracles are excluded.

**Combination of corpus laws in the §2 library (new object, named here: ℤ-cancellation hypergraph).**
- 258.1: the clause sum over ℤ lies in {0,1,2,3}, so the equality Σ = 1 is exact over ℤ, not only mod 3.
- T151 cross-characteristic coupling over {0,1} ⊂ ℤ: the gcd test checks **all primes at once** on each derived relation. Every F_p linear certificate is a special case: an integer combination with all coefficients ≡ 0 (mod p) and right-hand side ≢ 0.
- Kernel-direction elimination: cancelling composition is exactly the elimination of one direction per step.
- 258.7 cycle saturation: bound fixing removes satisfiable slack, as 258.8 did.
- Dual growth 260.1: contradictions grow the outer description (UNSAT); forced values grow the inner point (SAT). Both run in the same structure.

**Simulation statement (PROVED, elementary).**
- Each §2 step is a Cutting Planes step of size O(support): sum, scalar multiple, and division with rounding for bound fixing (x_u ≤ ⌊(k−lo)/c⌋ = 0).
- So the **current** §2 rule set is simulated by Cutting Planes. Known CP lower bounds apply to it **only** for formula families that have them.
- For positive 1-in-3 families no CP lower bound is known to me (NOT REVIEWED in literature). So no boundary is imported.
- Evolving the rule set beyond CP (new rule types, e.g. products of relations = degree growth, or substitution of derived definitions = extension variables) leaves this simulation. Each new rule type needs its own cost proof.

**Open constructive question, made precise.**
- Find a rule-generating process P together with a polynomial p.
- The derivation graph produced by P must decide every positive 1-in-3 instance of size N within p(N) total cost, with all hyperedge costs counted per (U2).
- The evolutionary search over rule types is the experimental approach. The §2 library is generation 1; products and extension definitions are generation 2.

## 6. Asymmetry of the dual growth (VERIFIED + PROVED, 2026-12-02)

- Measured: random positive 1-in-3 instances, n = 12, m/n = 0.62, S = 4. All 12 were SAT, and the library decided none of them (8 CAP at 200,000 members, 4 OPEN). Without a contradiction the library grows without limit.
- **Lemma 260.3 (PROVED).** If an instance has two solutions that differ in variable u, then no sound fixing rule forces u.
  - Proof: a sound rule forces only values common to all solutions.
  - So inner growth by forcing alone yields a witness only for uniquely satisfiable instances.
- Consequence: the SAT side needs choice, i.e. self-reduction.
  - Fix x_u = 1 and ask the UNSAT side. If it refutes, fix x_u = 0. This takes n calls.
  - So SAT witness construction is polynomial **if and only if** the UNSAT side is complete and polynomial.
  - The dual growth thereby reduces to a single object: the outer (UNSAT) description.
- Next measurement: UNSAT-side completeness as n grows (m/n = 0.9, `checks/evolving_library_scaling.py`).

## 7. UNSAT-side measurements (VERIFIED by execution, finite)

**Dense regime (m/n = 0.9, S = 4):** every UNSAT instance refuted for n = 12..36 (56/56). Median library size 200–540 members, roughly flat in n.

**Near the threshold (m/n = 0.65, S = 4, UNSAT instances only, `checks/evolving_library_threshold.py`):**

| n | UNSAT refuted | F₃-blind among them | DPLL proof size (median) | library size (median) | time (median) |
|---|---|---|---|---|---|
| 20 | 12/12 | 11 | 32 | 178 | 0.03 s |
| 30 | 12/12 | 12 | 45.5 | 245.5 | 0.02 s |
| 40 | 12/12 | 12 | 64.5 | 426 | 0.10 s |
| 50 | 11/12 (1 CAP at 60,000) | 11 | 74 | 378 | 0.09 s |
| 60 | 12/12 | 12 | 85.5 | 821.5 | 0.19 s |

**Reading:**
- The ℤ-cancellation library decides, without branching, almost all UNSAT instances that the F₃ certificate cannot see. This is a genuine capability gain over the F₃/NS₂ operators.
- At these sizes the DPLL proofs are also small. **No evidence of an asymptotic advantage over branching** has been obtained yet.
- The decisive test needs a family on which branching provably or measurably grows exponentially.

**Larger n (m/n = 0.65, S = 4, cap 100,000, 6 UNSAT instances per n):**

| n | refuted | DPLL proof size (median) | library size (median) |
|---|---|---|---|
| 80 | 5/6 | 161 | 685 |
| 100 | 3/6 (3 CAP) | 268 | 51,450 |
| 130 | 2/6 | 364.5 | 50,809 |
| 160 | 1/6 | 370.5 | 611 |

- **Generation 1 (fixed S = 4, cancellation + bounds) is incomplete, and its coverage falls with n.** This matches the proved (S,B) remark in §3.
- Larger S blows up the library (cap).
- On these instances generation 1 is weaker than branching, whose proofs remain a few hundred nodes.
- **REFUTED (finite):** "generation 1 alone decides UNSAT at scale".
- What survives: generation 1 closes F₃-blind and NS₂-blind small cores without branching.
- Next generation (gen 2): use the library **inside** branching (at nodes) and measure whether proof size shrinks asymptotically. The GA now carries the library as gene `zlib` (`checks/evolve_pipelines.py`, hard per-genome budget added).

**Correction to §7 (2026-12-02).**
- The "DPLL proof size" column counts forced literals as well.
- Branching nodes of plain DPLL on these random near-threshold instances are only 3–8 (n = 60..180, `checks/zlib_in_branching.py`). So these instances are easy for branching, and the §7 table says nothing about asymptotic advantage.
- Gen 2 (library at each node) reduced nodes from 3–8 to 1–6 but cost 0.1–2 s versus ≈ 0 s. No gain.
- The asymptotic test moves to 3-SAT(4.26) reductions, where branching grows (§8b).

## 8b. Gen 2 on 3-SAT(4.26) reductions (VERIFIED by execution, `checks/zlib_in_branching_hard.py`)

Library as node operator, S = 4, cap 2000 per node.

| n3 (nv) | plain DPLL nodes | with library | nodes closed by library | time plain / library |
|---|---|---|---|---|
| 20 (382) | 15 | 15 | 0 | 0.01 s / 1.3 s |
| 40 (762) | 48.5 | 48.5 | 0 | 0.03 s / 10.2 s |
| 60 (1146) | 95 | 95 | 0 | 0.08 s / 39.5 s |

- **REFUTED (finite):** bounded-support ℤ-cancellation closes no node on reduction gadgets.
- Cause (observed): each 3-SAT clause becomes several 1-in-3 clauses with fresh variables, so every useful cancellation chain passes through gadget variables, and its support exceeds 4. Larger S explodes (§3a).
- What survives: the operator closes small, dense, F₃-blind cores (G10, F16, n = 9 cores). It does not scale through gadget encodings.
- Next generation must change **what** is composed, not the support bound. Candidate rule: compose along gadgets as macro-hyperedges (one equation per original 3-SAT clause after eliminating the gadget variables). Its evaluation cost must be proved.

## 9. Evolutionary pipeline run (VERIFIED by execution, `checks/evolve_pipelines.py`, 2026-12-02)

- Genome space: preprocessing {twin, cycle, zlib}, node operators {F2, F3, NS2} with gate period, branching rule, value order.
- Hard per-genome budget: 30 s. 6 generations, 33 genomes evaluated, 0 incorrect genomes.
- Best genome: F3 certificate every 2nd node, max-degree branching. The `zlib` gene never entered the top 5: its cost exceeded its gain on the training set.

**Generalisation (unseen seeds and sizes; CPU seconds, best / classic):**

| n3 | blind cores n=9 | random | red3 | red3 + K4 |
|---|---|---|---|---|
| 20 | 0 / 0 | 0 / 0 | 0.05 / 0.02 | 0.00 / 0.13 |
| 40 | 0 / 0 | 0.01 / 0 | 0.32 / 0.14 | **0.01 / 237.8** |
| 50 | 0 / 0 | 0.01 / 0 | 0.80 / 0.32 | **0.01 / 1057.1** |

**Reading:**
- On red3 + K4 the evolved pipeline is flat while classic DPLL grows exponentially. The hidden K4 block is closed at the root by F₃.
- This separation is family-specific. It was already known for the adaptive F₃ operator (T258 context).
- On plain red3 the evolved pipeline is about 2.5× slower than classic: certificate overhead without hits.
- No genome changed the observed growth on red3.
