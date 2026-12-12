# T261 — Universal rank bound and the asymptotic boundary for Positive 1-in-3-SAT (owner P0, 2026-12-02)

Labels as in T183. FROM MEMORY marks established results recalled, not re-read here. Check: `checks/rank_bound.py`.
Reuses without recomputation: Theorems 3.1 (twin merge), 3.2 (degree ≤ 2 = matching), 4.1 (parity residual procedure), 4.3 (linear residual on the 3-SAT reduction) of the integration manuscript; T258.5–258.8; T259.4–259.5; T260 §5–§9; the RC-1 measurement in `checks/recursive_contraction.py`.

## 0. Acceptance criterion (owner correction 6, recorded)

- Target (Cook, Clay problem description Prop. 1(c)): one fixed deterministic D, correct on every instance, terminating, with ∃k: limsup_{N→∞} T_D(N)/N^k < ∞.
- A decider answers both SAT and UNSAT. UNSAT ∈ coNP is the complement of the same decision; no second algorithm is required.
- T259.2 and Lemma 260.3 concern **finding** such a D by search (Levin search certifies only witnesses). They are not acceptance conditions. Nothing in this file imposes them.

## 1. The rank bound

Setting:
- F is a positive 1-in-3 instance.
- Remove the variables that occur in no clause. Merge variables with identical clause sets into one occupancy variable (Theorem 3.1; this preserves satisfiability, and the witness is reconstructed).
- A is the m × n clause-incidence matrix over GF(2) of the result. Every row has at most 3 nonzero entries.
- r = rank A, d = n − r.

**Theorem 261.1 (PROVED; owner derivation, verified independently).** r ≥ ⌈n/2⌉, hence d ≤ ⌊n/2⌋.

Proof.
- (L1) Choose r independent rows R. Every row of A is a GF(2) combination of the rows in R. So two columns that agree on R agree on every row, which makes them twins; and a column that is zero on R is zero everywhere. After the quotient there are neither twins nor zero columns. Hence the n restricted columns A_R are distinct and nonzero.
- (L2) The weight-one vectors of GF(2)^r are the r unit vectors. Since the columns are distinct, at most r of them have weight one, and the remaining ≥ n − r have weight ≥ 2.
- (Count) The ones in A_R are at most 3r, counted by rows. Counted by columns, they are at least r·1 + 2(n − r), with the worst case at exactly r weight-one columns. So 3r ≥ 2n − r, i.e. 4r ≥ 2n.

Check (VERIFIED, `checks/rank_bound.py`, finite):
- Exhaustive over all 6195 families of ≤ 4 distinct triples on 6 variables: max d/n = 0.500.
- 3000 random instances (n ≤ 60): max d/n = 0.500.
- 3-SAT reductions (n₃ ≤ 40): max d/n = 0.281.
- (L1) and (L2) were asserted on every instance. 0 violations.

**Corollary 261.2 (PROVED).** The procedure of Theorem 4.1 runs in time 2^{⌊n/2⌋}·poly(N) ≤ 2^{N/2}·poly(N) on every instance.
- This is an unconditional exponential upper bound with base √2 ≈ 1.414 per residual variable.
- It is not competitive with known exact algorithms for 1-in-3-SAT, e.g. Wahlström's O(1.0984^n) (FROM MEMORY). No novelty is claimed.

**Proposition 261.3 (tightness; PROVED).**
- The cycle family c_i = {p_i, e_i, e_{i−1}} (i ∈ ℤ_k) has n = 2k and r = k, so d = n/2 exactly. Computed for k = 3, 10, 101.
- Every variable of this family has degree ≤ 2, so Theorem 3.2 decides it in polynomial time.
- Hence the instances on which Theorem 261.1 is tight are polynomial. The candidate-space size 2^d is not the execution cost; this is the owner's point 3, made exact.

Reading: Theorem 261.1 halves the exponent bound of the global parity route; it does not change its type.
- Theorem 4.3 shows d ≥ n′ − m on every instance. On the reduction family that is d ≥ (n+1+M)/(2n+2+4M) · n′, about 0.276 n′ at M = 4.26n.
- Both bounds are linear. For this route, the global nullity is Θ(n′) on the reduction family.

## 2. Composition: the work inequality UB-4 made concrete

UB-4 is read as the recursive work bound of the supplementary contract: T(F) ≤ T_construction + Σ_H q_H · 2^{d_H} · p_H.

**Theorem 261.4 (acyclic composition; PROVED from Yannakakis 1981, FROM MEMORY).**
- Setting:
  - A polynomial-time map Φ produces a join tree J of bags B_1..B_t, with t ≤ poly(N).
  - Every clause lies inside some bag.
  - For each variable, the bags containing it form a connected subtree (running intersection).
  - d_H is the residual nullity of the bag's own clause system after twin merge (applied per bag; Theorem 261.1 gives d_H ≤ ⌊n_H/2⌋).
- Conclusion: Positive 1-in-3-SAT on F is decided in time T_Φ + Σ_H 2^{d_H}·poly(N).
- Proof:
  - Per bag, enumerate the ≤ 2^{d_H} points of the bag's affine parity space and keep those that satisfy the bag's clauses exactly once (Theorem 4.1 locally). This gives an explicit relation R_H with |R_H| ≤ 2^{d_H}.
  - F is satisfiable iff the natural join of all R_H is nonempty. Each clause is checked in a bag containing it, and running intersection makes local agreement on shared variables global agreement.
  - On a join tree, emptiness of the join is decided by one bottom-up semijoin pass in time Σ_H |R_H|·poly (Yannakakis, FROM MEMORY).
  - Witness: the top-down pass. ∎
- Consequence (sufficient condition, not necessary): if max_H d_H ≤ c·log₂N for every F, then T_D(N) ≤ poly(N) and P = NP.

**Proposition 261.5 (shared-interface consistency is where hardness returns; PROVED).**
- If the bag hypergraph is cyclic, deciding nonemptiness of the join of explicit relations is a CSP. It is NP-complete in general: the relations of a positive 1-in-3 instance are themselves such a cyclic family.
- So a decomposition helps only when it is acyclic or of bounded cyclicity. The cyclic part of every decomposition must be absorbed into the bags, which raises d_H.
- Measured instance of this effect (`checks/recursive_contraction.py`, one greedy order): explicit-relation contraction on 3-SAT reductions peaked near 2^{0.72 n₃}.
- This is one order on finitely many sizes, not a lower bound for all orders.

**Proposition 261.6 (conditional lower bound; standard, FROM MEMORY).**
- The reduction R of Theorem 4.3 maps a 3-CNF with n variables and M clauses to 2n + 2 + 4M variables. With the sparsification lemma (Impagliazzo–Paturi–Zane) M = O(n), so the instance size stays linear.
- Under the Exponential Time Hypothesis, no algorithm decides Positive 1-in-3-SAT in time 2^{o(N)} on instances of size N. This holds for every method, including symbolic, recursive and evolved ones.
- Consequently, under ETH no decomposition satisfies the hypothesis of 261.4: for some family, max_H d_H = Ω(N).
- This is conditional. ETH is a stronger assumption than P ≠ NP, and it is not proved.

## 3. The boundary

The decisive condition is ∃k: limsup_{N→∞} T_D(N)/N^k < ∞ for one uniform D.

| Statement | Status |
|---|---|
| T_{4.1}(N) ≤ 2^{⌊n/2⌋}·poly(N) for all F | PROVED (261.1, 261.2) |
| 2^d is not the execution cost: tight instances are polynomial | PROVED (261.3) |
| T ≤ T_Φ + Σ_H 2^{d_H} poly(N) for every acyclic decomposition Φ | PROVED (261.4) |
| polynomial T_D from the listed mechanisms (twin/occupancy quotient, global XOR, matching, EQ₃ branching, incidence compression, affine quotients, ℤ-cancellation, RC-1 contraction, evolved pipelines) | NOT ESTABLISHED. None of them yields an acyclic decomposition with logarithmic bag nullity on the reduction family. Global nullity is linear there (4.3), and the evolved and ℤ-cancellation operators closed no reduction node (T260 §8b). |
| polynomial T_D for any D | ⇔ P = NP. OPEN |
| no D with T_D(N) = 2^{o(N)} | ⇐ ETH (261.6). CONDITIONAL |

**The precise unresolved inference.** P = NP follows from Theorem 261.4 together with

> **(U)** There is a uniform polynomial-time Φ that maps every positive 1-in-3 instance to a satisfiability-equivalent instance together with a join tree whose bags have residual parity nullity d_H ≤ c·log₂N.

- (U) is sufficient. It is not claimed necessary, and recursive symbolic evaluation with non-explicit relations is not excluded by anything proved here.
- (U) ⇐ P = NP: map F to a fixed satisfiable or unsatisfiable instance with one bag of nullity 0. So (U) is equivalent to P = NP, exactly as (★) of the V9 manuscript. (U) is the decomposition form of (★): (★) asks for one global bag, while (U) allows a tree of bags.
- What would be new: a construction of Φ, or a proof that every acyclic decomposition of the reduction family has a bag of nullity ω(log N). The latter would be a lower bound for the bounded-nullity-width method class only, not for P vs NP.

**P = NP is NOT established. P ≠ NP is NOT established.**
