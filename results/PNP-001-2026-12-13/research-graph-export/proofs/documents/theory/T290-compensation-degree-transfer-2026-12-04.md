# T290 — Does algebraic compensation extend to all Positive Exact-One instances? (Claude, 2026-12-04)

Owner directive "PNP-001 — Immediate Mathematical Priority". Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) unchanged.

Question: does every unsatisfiable instance admit an efficiently constructible identity
`1 = Σ_j h_j f_j + Σ_i k_i (x_i² + x_i)`
in the XOR/carry encoding `f = {L_c = 1+a+b+c, q_c = ab+ac+bc}` over GF(2)?

## 1. Recovered results (sources read directly)

All results below are in the XOR/carry encoding over GF(2). They are director/owner computations, not proofs.

| Instance | Result | Source |
|---|---|---|
| Every minimal GF(3)-blind core on ≤ 9 variables (848 isomorphism classes) | NS degree 2 | proofbook seq 3686, 3774, 3812 |
| G10 = {012,034,078,135,145,468,569} | NS degree 3, PC degree 2 | seq 3726 |
| Every core on ≤ 10 variables | PC degree ≤ 2 | seq 3849 |
| F16 (16 variables, 11 clauses) | PC = NS = 3; degree-2 closure rank 131/137; degree-3 NS certificate with 82 summands | seq 3778; files `lab/review-2026-11-19/F16/` |
| Any positive 1-in-3 formula | degree 1 never refutes (x = all-ones solves the XOR system) | seq 3726 |

The required degree grows with instance size: 2 → 3 (NS) and 2 → 3 (PC).

From V26 itself:
- **Lemma 6.5a** (factor selection) gives a lower bound on the number of solutions of a *satisfiable* residual system. It contains no refutation mechanism.
- **Proposition 8.2** states that a uniform polynomial decision procedure for Positive Exact-One is equivalent to P = NP. That is the open target.

## 2. New, kernel-checked (`lean/T290_FunctionalExactOneGadgets.lean`)

Build facts:
- source sha256 `b3fa2328…25782`;
- Lean 4.35 + Mathlib;
- 0 errors, no `sorry`;
- axioms ⊆ {propext, Classical.choice, Quot.sound}.

Results:
- **290.1 `eo_iff_xorcarry`.** A triple is exactly-one ⇔ `L = 0 ∧ q = 0` over GF(2).
- **290.2 `const_gadget`.** The clauses EO(p,q,r), EO(p,q,s), EO(p,r,s) have the unique solution p = 1, q = r = s = 0. This gives positive constants.
- **290.3 `split_iff` / `split_functional`.** An exactly-one constraint of width w+2 splits into width-3 clauses plus a width-(w+1) clause. The new variables are functions of the old ones: y = Σ rest, t = 1 − y.
- **290.4 `relation_iff` / `relation_functional`.** Every finite relation R ⊆ (Fin k → Fin 3) is defined by positive exactly-one constraints on one-hot variables a_{e,v} and selectors s_c (c ∈ R). In every solution, s_c = [a encodes c]: the selectors are functions of a.

So every CSP over domains of size ≤ 3 (CNF, Tseitin mod 2, Tseitin mod 3) has a linear-size Positive Exact-One (0x16) encoding. In it, every auxiliary variable is a constant-degree polynomial in the one-hot variables. Each selector is a product of k one-hot variables.

## 3. Consequence (paper proof, NOT kernel-checked; uses cited theorems)

**290.5 (degree transfer).** Let F′ be the 290.2–290.4 encoding of a constraint system Φ of constant arity, where each variable of Φ occurs in a constant number of constraints. Suppose F′ has a GF(2) polynomial-calculus refutation of degree d in the XOR/carry encoding with Boolean axioms. Then Φ, in its one-hot encoding, has a GF(2) PC refutation of degree O(d).

*Proof sketch:*
1. Substitute every auxiliary variable by its defining polynomial (290.3, 290.4). The degree grows by at most a constant factor.
2. Each axiom of F′ becomes a polynomial in the constant-size set of one-hot variables of a single constraint. That polynomial vanishes on all assignments satisfying the constraint's one-hot axioms.
3. By completeness on a constant number of variables, it is derivable from those axioms in constant degree. ∎

**Cited (recalled from memory, not re-read in this session; the owner excluded literature searches):**
- (a) Buss–Grigoriev–Impagliazzo–Pitassi (2001): Tseitin mod 3 on suitable constant-degree expanders needs PC degree Ω(n) over fields of characteristic ≠ 3.
- (b) Alekhnovich–Razborov (2001): random 3-CNF needs PC degree Ω(n) over every field.
- (c) Impagliazzo–Pudlák–Sgall (1999): PC degree d on N variables forces size 2^{Ω(d²/N)}.

**290.6 (consequence, conditional on correctly recalling (a)–(c) and on 290.5).**
- Via (a), the T290 encoding of Tseitin mod 3 is an explicit family of unsatisfiable Positive Exact-One instances. Its GF(2) PC degree in the XOR/carry encoding is Ω(n) on O(n) variables. Every such PC/NS certificate therefore has 2^{Ω(n)} monomials.
- Via (b), there are instances with the same property over every characteristic at once, including GF(3). Combining GF(2) and GF(3) compensation does not remove the obstruction.

> **Correction (owner directive "Constructive Global Field Compensation", 2026-12-04).** 290.5/290.6 concern
> *degree* and *monomial size* (NS/PC) only. They say nothing about *circuit size*. T291/T292 show that the
> T290 encoding of Tseitin mod 3 has refutations of **linear circuit size** over 𝔽₄ (telescoping product
> certificate). The family in 290.6 is therefore hard for NS/PC but easy for algebraic circuits (IPS).
> Statement 3 below holds only for explicit monomial expansions. No further work on restricted
> PC/NS lower bounds (owner).

## 4. Answer to the directive's question

1. **The identity always exists:** degree ≤ n + 2, by the Boolean Nullstellensatz.
2. **No universal degree bound:** the G10 → F16 hierarchy is the beginning of an unbounded one. By 290.6 the required degree is linear on explicit instances.
3. **No explicit expansion:** any compensation law that writes the h_j as monomial expansions (NS) or as PC lines needs exponential size on these instances. This covers every fixed-degree closure of ALG-BIT-001, G10 and F16. "Without explicit monomial expansion" is therefore necessary.
4. **What remains open:** certificates as algebraic circuits (the Ideal Proof System). No lower bound excludes them, and none is claimed here.
   - A deterministic polynomial-time algorithm that constructs such a certificate for every unsatisfiable instance would decide Positive Exact-One in polynomial time. By V26 Proposition 8.2 that is P = NP.
   - The compensation laws found so far supply no such construction.

**Status:**
- No algorithm A with A(F) = 1 ⇔ F satisfiable and T_A ≤ C|F|^k has been found.
- P = NP is not established.
- 290.5 and 290.6 are not kernel-checked. 290.6 depends on recalled literature.

## 5. Next proof obligations

1. Lean: formalize 290.5, the degree transfer under functional substitution.
2. Re-read and verify (a)–(c) from the primary sources before relying on 290.6. This needs owner permission for the reading.
3. Determine which compensation mechanism of the evolutionary hypergraph (V12–V14, V17 §9.35–9.37), if any, produces *circuit* certificates on the T290-encoded Tseitin-mod-3 instances.
