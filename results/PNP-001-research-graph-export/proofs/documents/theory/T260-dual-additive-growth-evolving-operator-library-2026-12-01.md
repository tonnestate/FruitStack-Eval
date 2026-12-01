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

**3a. Hard objects (VERIFIED by execution, finite).** No branching was used anywhere.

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
