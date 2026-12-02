# Parity Residuals, Symbolic Contraction and Positive 1-in-3-SAT

**V10 (2026-12-02). Status: P = NP is NOT established. P ≠ NP is NOT established. The exact unresolved inference is stated in §7.4.**
V10 adds §7 (universal rank bound, acyclic composition, asymptotic boundary); full proofs in `theory/T261-universal-rank-bound-and-asymptotic-boundary-2026-12-02.md`, check `checks/rank_bound.py`.
Reproducibility: `checks/integration_contract.py` (all computations below); reference solver `checks/exact_one_proof_dpll.py`.

## Introduction

We integrate the operators of the PNP-001 programme into one exact decision procedure for positive 1-in-3-SAT: byte algebra over GF(2), the EQ₃ gadget, twin merging, GF(2) parity elimination, and matching contraction.
The procedure is correct on all instances and runs in time 2^d·poly(N), where d is the residual parity dimension after structural reduction.
We prove that d is linear on the standard reduction from 3-SAT, and we isolate the single inference that would turn the procedure into a proof of P = NP.

## 1. Setting

- An instance F is a list of m clauses, each a triple of distinct variables from {x_1,…,x_n}. F is satisfiable iff some x ∈ {0,1}^n has exactly one true variable in every clause.
- N denotes the input size.
- A is the m×n clause-incidence matrix over GF(2).

## 2. Algebraic operators

**Proposition 2.1 (byte algebra).** Encode a Boolean function of (x,y,z) by its truth table as a byte, with bit index x + 2y + 4z. With A = 0xAA, B = 0xCC, C = 0xF0:
- E = A ⊕ B ⊕ C ⊕ ABC = 0x16, which is Exact-One;
- EQ₃ = (1 ⊕ A ⊕ B)(1 ⊕ B ⊕ C) = 0x81.

*Proof.* The true bits of 0x16 are indices 1, 2 and 4: exactly one coordinate is 1. The true bits of 0x81 are indices 0 and 7. Both were checked by direct evaluation. ∎

**Proposition 2.2 (EQ₃ gadget).** EQ₃(x,y,z) = ∃a,b: E(x,a,b) ∧ E(y,a,b) ∧ E(z,a,b).

*Proof.*
- If x = y = z = 0, take (a,b) = (1,0).
- If x = y = z = 1, take a = b = 0.
- If two of x, y, z differ, say x = 0 and y = 1: E(y,a,b) forces a = b = 0, and then E(x,0,0) = 0.
- Checked on all 8 inputs. ∎

**Proposition 2.3 (Möbius involution).**
- M = [[1,0],[1,1]] satisfies M² = I over GF(2), hence (M^{⊗n})² = I.
- M^{⊗n} maps a truth table to its algebraic normal form (ANF).
- Checked on all 256 three-variable functions and on random tables for n ≤ 6.

*Proof.* M² = [[1,0],[2,1]] ≡ I (mod 2). Then (M^{⊗n})² = (M²)^{⊗n}. ∎

**Proposition 2.4 (the involution does not contract products).** F is satisfiable iff P_F = ∏_c E_c ≠ 0 in the Boolean ring B_n = GF(2)[x]/(x_i² − x_i). If F consists of k clauses on disjoint variables, the ANF of P_F has exactly 4^k monomials.

*Proof.*
- The first claim holds because P_F is the indicator of the satisfying set.
- E(x,y,z) has the four ANF monomials x, y, z, xyz. Products of polynomials in disjoint variables multiply their monomial sets bijectively.

*Consequence.* M^{⊗n} converts between two representations of size 2^n; it does not shrink either. A procedure that decides P_F ≠ 0 through the ANF must handle representations of size 4^k on a family that is trivially satisfiable. The cancellation (M^{⊗n})² = I is exact, but deciding satisfiability uses one application to a product, never two. ∎

## 3. Structural reductions

**Theorem 3.1 (twin merge).**
- Setting: let u and v have identical nonempty clause sets. Let F′ be obtained by deleting v from every clause, so that u stands for s = x_u + x_v.
- Conclusion: F is satisfiable iff F′ is.
- Witness reconstruction: (x_u, x_v) = (s, 0).
- More generally, a group of s equivalent variables becomes one occupancy variable u = Σ x_i ∈ {0,1}.

*Proof.*
- In every clause containing them, Exact-One forces x_u + x_v ≤ 1, so s ∈ {0,1}. Each clause count is unchanged under the substitution.
- Conversely, s = 1 lifts to (1,0) and s = 0 lifts to (0,0).
- Checked on 3000 random instances (T258 §6). ∎

**Theorem 3.2 (degree ≤ 2 is a matching problem).** If every variable occurs in at most two clauses, satisfiability is decided in polynomial time.

*Proof.*
- Construction: take the clauses as vertices. A variable of degree 2 becomes an edge, and a variable of degree 1 becomes a pendant edge to its own dummy vertex.
- Join all dummies into a clique, and add one extra dummy if the total vertex count is odd.
- Exact-One means every clause vertex is covered exactly once by chosen edges. That is a matching covering all clause vertices.
- Uncovered dummies pair up inside the clique, so such a matching exists iff the graph has a perfect matching. Edmonds' algorithm decides this (FROM MEMORY, standard).
- Checked against the reference solver on 3000 instances with 0 mismatches. ∎

**Remark 3.3 (where EQ₃ enters).**
- Positive 1-in-3-SAT is Holant(ExactOne₃ | EQ_k), where a variable of degree k is an equality signature EQ_k. Theorem 3.2 is the case k ≤ 2.
- Proposition 2.2 shows that every EQ₃ is realised with Exact-One gadgets, and in those gadgets a and b have degree 3.
- Positive 1-in-3-SAT with variable degree ≤ 3 is NP-complete (FROM MEMORY; NOT REVIEWED here).
- So EQ₃ is exactly the point at which the matching contraction RC-1/RC-2 stops being polynomial for known representations.

## 4. The parity residual procedure

**Theorem 4.1 (exact procedure).** Apply Theorem 3.1 until no twins remain, obtaining n′ variables. Solve Ax ≡ 1 (mod 2):
- if it is inconsistent, answer UNSAT;
- otherwise enumerate the 2^d points of the affine solution space, d = n′ − rank_{GF(2)} A, and answer SAT iff one of them satisfies every clause exactly once.

The procedure is correct, and its running time is 2^d · poly(N).

*Proof.*
- An Exact-One solution has clause sums equal to 1, so it satisfies Ax ≡ 1. Hence the solution set is contained in the affine space.
- Enumeration with an exact check is complete. Gaussian elimination is polynomial.
- Checked against the reference solver on 2000 random instances. ∎

**Proposition 4.2 (the structured family).** For F_k = {E(a_i, b_i, c_{i+j}) : i < k, j ∈ {0,1,2}} (indices mod k), Theorem 3.1 merges a_i with b_i, and the residual dimension is d = 1 for k = 10, 20, 40, 80 (computed).

- This reproduces the qualitative report of "≤ 4 residual states": for this family 2^d = 2.
- The 999-variable experiments and the matching-component parity matrix of V5–V7 were not available locally. They are not reproduced, and the two matrices are not identified with each other here.

**Theorem 4.3 (linear residual on the 3-SAT reduction).**
- Setting: let R map a 3-CNF G with n variables and M clauses to the positive 1-in-3 instance of `reduce3`. R has 2n + 2 + 4M variables and 1 + n + 3M clauses, uses every variable, and has no twins.
- Conclusion: every positive 1-in-3 instance satisfies d ≥ n′ − m. For R(G) this gives d(R(G)) ≥ n + 1 + M.
- Consequence: on unsatisfiable G the procedure of Theorem 4.1 enumerates at least 2^{n+1+M} points. That exceeds the 2^n brute force on G.

*Proof.*
- rank A ≤ m, so d = n′ − rank A ≥ n′ − m = (2n + 2 + 4M) − (1 + n + 3M) = n + 1 + M.
- On unsatisfiable inputs no point passes the check, so the enumeration is exhaustive.
- Computed: for M = 4.26n and n ∈ {10, 20, 40, 80}, A has full row rank and d = n + 1 + M exactly (54, 106, 211, 422; median of 10 instances each). ∎

**Measurements (finite, diagnostic).**

| Family | d / n′ (median) |
|---|---|
| random, m/n = 0.65 | 0.20 to 0.21, constant for n = 30..240 |
| random, m/n = 1.0 | 0 |
| blind cores, n = 9 (28,400) | 0.125, i.e. d = 1 |

- Random instances with m/n = 0.65 therefore also have linear residual dimension.
- The evolved operators of T260 §8b and §9 (F₃ gates, ℤ-cancellation library) closed no node on the reduction family. They did not lower the observed cost there.

## 5. The EXPTIME distinction

**Proposition 5.1.**
- (a) For every N there is a finite table D_N deciding all instances of size ≤ N. This gives ∀N ∃D_N and is not a uniform algorithm.
- (b) P ⊊ EXPTIME unconditionally, by the time hierarchy theorem. So a proof of P = NP via polynomial-size reductions to positive 1-in-3-SAT is consistent with P = NP ⊊ EXPTIME.
- (c) Any uniform procedure must count the cost of building its symbolic representation inside poly(N). Theorem 4.3 is an instance of this accounting: the representation (the affine space) is polynomial to build, but deciding over it costs 2^d.

*Proof.* (a) is a finite enumeration. (b) is the hierarchy theorem (FROM MEMORY, standard). (c) follows from Theorem 4.1. ∎

## 6. What is established and the missing inference

**Established.**
- Propositions 2.1–2.4 and Theorems 3.1, 3.2, 4.1 and 4.3 are proved, with computational checks.
- Theorem 4.1 gives an exact uniform procedure with cost 2^{d(F)}·poly(N).

**Missing inference.** P = NP would follow from Theorem 4.1 together with

> **(★)** There is a uniform polynomial-time map Φ on positive 1-in-3 instances that preserves satisfiability and satisfies d(Φ(F)) ≤ c·log N.

- Theorem 4.3 shows that Φ = twin merge fails (★) on the reduction family: d is linear.
- No operator in the PNP-001 corpus (byte algebra, EQ₃, Möbius involution, ℤ-cancellation, cycle saturation, matching contraction, evolved pipelines) has been shown to satisfy (★). The evolved operators were measured not to reduce cost on that family.
- (★) is equivalent to P = NP:
  - ⇒ by Theorem 4.1;
  - ⇐ under P = NP, map F to a fixed satisfiable or unsatisfiable instance with d = 0.
- So the integration reduces the programme to (★) but does not establish it.

**Conclusion.** The strongest justified result is Theorems 4.1 and 4.3: an exact procedure whose exponent is the residual parity dimension, and an explicit family on which that dimension is linear. **P = NP is not established. P ≠ NP is not established.** Lean formalisation of 3.1, 4.1 and 4.3 was not carried out in this step.

## 7. Universal rank bound and the asymptotic boundary (V10)

**Acceptance criterion.** One fixed deterministic D, correct and terminating, with ∃k: limsup_{N→∞} T_D(N)/N^k < ∞ (Cook, Prop. 1(c)). A decider for SAT decides UNSAT by negation; no second procedure is required.

**Theorem 7.1 (rank bound).** After removing unconstrained variables and merging twins, r = rank_{GF(2)} A ≥ ⌈n/2⌉, so d ≤ ⌊n/2⌋.

*Proof.*
- Choose r independent rows R. Every row is a combination of R, so columns that are equal or zero on R are equal or zero everywhere. Those were removed, so the restricted columns are distinct and nonzero.
- At most r of them are unit vectors, so ≥ n − r columns have weight ≥ 2.
- Counting the ones of A_R by rows (≤ 3r) and by columns (≥ 2n − r) gives 4r ≥ 2n.
- Verified on all 6195 families of ≤ 4 triples on 6 variables, 3000 random instances and 3-SAT reductions, with 0 violations. ∎

**Corollary 7.2.** Theorem 4.1 runs in time 2^{⌊n/2⌋}·poly(N). The bound is tight exactly on degree-2 cycle families (d = n/2), which Theorem 3.2 decides in polynomial time. The candidate-space size is therefore not the execution cost.

**Theorem 7.3 (acyclic composition).**
- Setting: a polynomial-time Φ produces a join tree of bags such that every clause lies in a bag and each variable's bags are connected. d_H is the residual nullity of bag H.
- Conclusion: T(F) ≤ T_Φ + Σ_H 2^{d_H}·poly(N), via local Theorem 4.1 plus semijoin passes (Yannakakis, FROM MEMORY).
- For cyclic bag hypergraphs, consistency of the shared interfaces is again a CSP and NP-complete in general.

**7.4 Boundary and the unresolved inference.**
- Proved: T ≤ 2^{⌊n/2⌋}·poly(N) for all F, and the composition bound of 7.3.
- Theorem 4.3 makes global nullity linear on the 3-SAT reduction (about 0.276 n′; measured ≤ 0.281).
- No mechanism of this paper yields logarithmic bag nullity there.
- Under ETH (FROM MEMORY; linear reduction plus sparsification) no D runs in time 2^{o(N)}. This is conditional.
- P = NP would follow from 7.3 together with

> **(U)** A uniform polynomial-time Φ maps every instance to a satisfiability-equivalent one with a join tree of bag nullity ≤ c·log₂N.

- (U) is sufficient, not necessary. It is equivalent to P = NP (⇐: map to a fixed instance), and it generalises (★) of §6 from one bag to a tree of bags.
- **P = NP is not established. P ≠ NP is not established.**

## 8. UB-4 by structural induction, and resource protection (V10)

Full proofs: `theory/T262-ub4-derived-by-structural-induction-2026-12-02.md`. Check: `checks/ub4_identities.py` (bounded: 120 s, 1 GB).

**Theorem 8.1 (correctness by structural induction).**
- Generators:
  - base clause B;
  - join J (RC-1, internal variables private);
  - projection P;
  - occupancy quotient Q (including universal blow-up);
  - parity filter X;
  - matching contraction M.
- Every derivation keeps the invariant R_H = Sol(H), and its internal variables are private.
- F is satisfiable iff R_root = {()}.

**Theorem 8.2 (UB-4, derived).**
- For explicit relations: T(F) ≤ T_construct + poly(N)·Σ_H q̂_H, with q̂_H ≤ 2^{min(|S_H|, d_H)}.
- Conversely, T(F) ≥ max_H q_H.
- So this method class is polynomial iff a uniform derivation keeps every realised interface-context count polynomial.
- Explicit relations do not simulate M: the degree-2 cycle family attains 2^{n/2} contexts while M decides it in polynomial time.
- For a symbolic representation class the same induction applies, with cost governed by closure, size and emptiness.
- The existence of such a class is equivalent to Positive 1-in-3 ∈ P. It is not established.

**8.3 Resource protection.**
- The mathematical system is unbounded; every computation is bounded.
- Worst-case resources are computed before a run (e.g. 2^{min(|S|, d)} tuples per relation).
- Each run carries hard time, RAM, disk and output limits and stops when they are exhausted.
- Brute force serves only local identity checks and counterexample detection.
- Instance sizes never grow without a stated hypothesis.
- Verified results and Proofbook entries are kept and reused, not enumeration histories.
