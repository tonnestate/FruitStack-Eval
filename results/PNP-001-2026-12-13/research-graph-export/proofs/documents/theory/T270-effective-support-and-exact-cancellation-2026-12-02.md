# T270 — Exact algebraic cancellation of interface sums: the effective-support law (Corrective Contract T268, 2026-12-02)

Labels as in T183. FROM MEMORY marks recalled literature.

This file corrects V15 Prop 9.42, T268 Props 268.4–268.5 and the first sentence of T269 §1. Composition theorem 268.1/9.39 and the conservation theorem 268.3/9.40 are not reopened.

Check: `checks/effective_support.py` (one-off, 120 s, 1 GB, finite identities only). FruitStack independent verification: iter33, `req-pnp-iter33.json`.

## 1. Blow-up distinction (correction of Prop 9.42.1 / 268.4)

| | G[K_s] (clique substitution) | G[K̄_s] (independent substitution) |
|---|---|---|
| Role | Universal Blow-Up Theorem (§2.2, §2.5): the support-overlap graph H_{B_nat} ≅ G[K_2], recursively G^{(t)} ≅ G[K_{2^t}] | Prop 9.31 (independent-fibre blow-up) |
| Copies of v | closed twins (pairwise adjacent) | false twins (pairwise non-adjacent) |
| Colouring | not preserved: for s ≥ 2 and E(G) ≠ ∅ it contains K_{2s}, so χ ≥ 4 | χ(G[K̄_s]) = χ(G) |
| Occupancy quotient (Thm 3.1 / Prop 9.16) | does not apply: G[K_s] is a graph built from kernel basis vectors, not an Exact-One formula whose variables have identical incidence columns | does not apply directly: in the §2.1 encoding, the copies (v,a) have distinct vertex clauses, so their variables are not occupancy twins. The exact reduction to G goes through Prop 9.31 when the input is given by its generator (G, s). |

**Correction (PROVED, VERIFIED for s = 2 on the triangle).** The statement "G₀[K_{2^t}] replaces every variable by 2^t twins, and the occupancy quotient returns G₀" is **withdrawn**. It conflated:
- the clique blow-up of the support-overlap graph, which is a structural invariant of the colouring kernel;
- variable twins of an Exact-One formula;
- the independent-fibre blow-up.

The three facts that remain valid, each for its own object, are:
- (a) the Universal Blow-Up Theorem for G[K_{2^t}] as a structural invariant (§2.2);
- (b) Prop 9.31 for G[K̄_{2^t}];
- (c) the occupancy quotient for Exact-One variables with identical incidence columns.

No property transfers between them without its own proof. Consequences:
- T269 §1 and V15 §9.35 must read: "apply the occupancy quotient first; it removes variable twins exactly (Thm 3.1)." The clause "the universal blow-up only creates twins" is deleted.
- The XOR-defect identity itself never used it.

## 2. Formal cardinality versus effective support (correction of Prop 9.42.2 / 268.5)

Let Z = Σ_y f(y)g(y) over an interface Y. For any invertible H, Z = (Hf)ᵀ(H^{−ᵀ}g). This identity preserves **the value of Z and the formal index set**. It does **not** preserve the number of nonzero products, nor the work.

**Example 270.1 (owner; PROVED, VERIFIED t ≤ 6).** Take H = [[1,1],[1,−1]] and f = g = (1,1). Then:
- Hf = (2,0) and H^{−ᵀ}g = (1,0);
- for the t-fold tensor powers, Ĥf^{⊗t} = 2^t e_0 and the dual vector is e_0.

So the intersection support goes from 2^t to 1, and Z = 2^t is kept exactly. This is exact cancellation, not approximation.

**Definition.** f̂ := Hf, ĝ := H^{−ᵀ}g, and the effective support is S := supp f̂ ∩ supp ĝ, with s := |S|.

**Corrected Proposition 9.42.2 (PROVED).** The formal sum has 2^{|Y|} index terms in every basis. The effective support s is basis-dependent and can be exponentially smaller. Statements about "interface sums being conserved" refer to the value only.

## 3. The effective-support law (work accounting)

**Theorem 270.2 (effective-support law; PROVED).** Let Y be an interface and H = ⊗_{y∈Y} H_y, with 2×2 rational invertible H_y of bit size O(1). Suppose a procedure delivers:
- (i) f̂ as an explicit sorted sparse list of length L_f, in time T_f;
- (ii) point evaluation ĝ(z) in time τ_g, or ĝ as a sparse list of length L_g in time T_g.

Then Z is computed exactly in time

W = T_f + min( L_f·τ_g , T_g + O((L_f+L_g) log(L_f+L_g)) ) · poly(b),

where b is the coefficient bit length. Moreover b ≤ b₀ + O(|Y|), where b₀ is the bit length of f and g: each local transform at most doubles magnitudes and introduces denominators of at most 2^{O(1)} per coordinate. The decision bit D = 1[Z > 0] is read off exactly, because Z = #F (or Z_w, §5) is an integer or rational given exactly.

*Proof.* Merge the lists or evaluate pointwise, using exact rational arithmetic on b-bit numbers. ∎

**Symbolic-support extension (PROVED).** The support need not be small. It suffices that S is described by a polynomial-size symbolic object with a polynomial summation rule. The precedent is the affine case: for an affine A ⊆ GF(2)^n of codimension c, the Walsh–Hadamard support of 1_A is a coset of A^⊥, of size exactly 2^c, with |1̂_A| = |A| on it. VERIFIED: 200 random instances, together with the uncertainty bound |supp f|·|supp f̂| ≥ 2^n. Contractions of affine indicators are evaluated by Gaussian elimination in poly(n) whatever c is. **Effective work is governed by the cost of a symbolic summation over S, not by |S|.**

## 4. Cancellation is always available; its cost is the problem

**Theorem 270.3 (adapted basis; PROVED, VERIFIED 100 instances).** For every nonzero f ∈ ℚ^k there is an invertible H with Hf = e₁: take H^{−1} with first column f, completed by unit vectors. For every g:
- s ≤ 1;
- the only surviving coefficient is (H^{−ᵀ}g)₁ = (H^{−1}e₁)ᵀg = fᵀg = Z.

*Consequence.* The minimum effective support over all bases is ≤ 1 for every contraction. So s by itself measures nothing: the minimisation moves all work into constructing H and applying H^{−ᵀ} to g. Only a law that charges the transformation cost (Thm 270.2) is meaningful. This is the representation-level analogue of conservation Thm 9.40. Cancellation is free to **exist**, and its **construction** carries the work.

## 5. Where cancellation can live: semiring rigidity and ring lifts

**Theorem 270.4 (Boolean rigidity; PROVED, VERIFIED k = 3).** Over the Boolean semiring 𝔹 = ({0,1}, ∨, ∧), every invertible matrix is a permutation matrix. Moreover, 𝔹 and ℝ_{≥0} are zero-sum-free (a + b = 0 ⇒ a = b = 0). So under any linear map with entries in them, supp(Hf) is determined by supp f, and nothing cancels.

*Proof.* Let AB = BA = I and suppose row i of A has ones in columns k ≠ k′. Since (AB)_{ij} = 0 for j ≠ i, rows k and k′ of B are ⊆ {i}. They are nonzero, because (BA)_{kk} = 1. Hence both equal e_i. Then (BA)_{kk′} = A_{ik′} = 1, contradicting k ≠ k′. So every row of A has exactly one 1, and by symmetry every column too. ∎

*Consequence.* The decision semiring, in which RC-1 relations compose (Thm 9.39), has no exact cancellation. Cancellation requires a **ring lift** of the decision: a signature f_E^w with support exactly R_E = {100, 010, 001} and weights in ℤ, ℚ or GF(p), so that Z_w = Σ_{x∈Sol} Π w(x).

**Proposition 270.5 (exact ring lifts; CONDITIONAL on cited completeness results, FROM MEMORY).**
- (a) **Over ℚ with positive weights.** D = 1[Z_w > 0] is exact. A uniform polynomial evaluator of Z_w for all F would give FP = #P:
  - for equal weights, Z_w = w^m #F, and #Positive-1-in-3-SAT is #P-complete (Creignou–Hermann; the Boolean #CSP dichotomy: #P-complete unless affine);
  - for general nonnegative weights, the weighted Boolean #CSP dichotomy (Dyer–Goldberg–Jerrum; Cai–Lu–Xia) applies, since R_E is neither affine (|R_E| = 3 is not a power of 2) nor of product type.

  Any holographic or local-basis evaluator computes the same Z_w and inherits this. So a P = NP proof through exact positive-weight cancellation would prove the strictly stronger-looking FP = #P.
- (b) **Over GF(p).** Z_w mod p can vanish on satisfiable F, so the decision is not recovered unless the weights are isolating. Computing ⊕Exact-One is ⊕P-complete (Faben's mod-2 dichotomy: non-affine). Isolation (Valiant–Vazirani) is randomised.

So the decision is recovered from a ring lift only by:
- an exact positive lift (counting-hard, (a)); or
- a deterministic, instance-adapted non-vanishing weighting together with a polynomial modular evaluator. Neither is known.

## 6. Recursive compensation along hyperedge evolution

**Lemma 270.6 (internal transforms cancel; PROVED).** Put H_e on one port and H_e^{−ᵀ} on the other of every contracted edge e. Then the network value is unchanged, and the transformed signature of every composed hyperedge depends only on the transforms on its **boundary** edges.

*Proof.* On each internal edge, H_e^{−1}H_e = I appears inside the contraction (insert and multilinearity, as in V14 §9.18). ∎

So the recursive basis-change freedom of the contract is exactly a choice of boundary transforms per live interface. Changing the basis of a live interface between composition steps costs one local transform per boundary coordinate per stored entry. **Local recursive basis changes are therefore free in value and cost only O(2^{arity}) per local signature, but the support of an intermediate hyperedge is supp((⊗_{y∈∂H}H_y) Sol_H), fixed by its boundary alone.**

**Proposition 270.7 (the Exact-One spectrum and the mixed basis; PROVED, VERIFIED).**
- The unnormalised WHT of E = 1[|x| = 1] is Ê(z) = 3 − 2|z|, which is nonzero everywhere (support 8/8). So no single tensor-product basis built from H₂ sparsifies E itself.
- E = P_odd − δ₁₁₁ exactly. P_odd has WHT support {000, 111}, and δ₁₁₁ has primal support 1.

Composing m such signatures in the mixed basis gives:
- the parity parts, which form an affine object A and are summed symbolically by Gaussian elimination (§3);
- the δ-parts, which pin coordinates;
- a cross expansion, which is exactly the Möbius expansion #F = Σ_U c_U |A ∩ {x_U = 1}| of Prop 9.46.

The effective support of the composed root in the best mixed basis is therefore {U : c_U ≠ 0}, computed via T269. Thms 9.44–9.46 are the effective-support law applied to the Exact-One decomposition, with each surviving term evaluated symbolically in poly(N).

**Theorem 270.8 (strongest justified bound; PROVED).** For every F, the mixed-basis evaluator computes D(F) exactly in time

W(F) ≤ poly(N) · ( |{U : c_U ≠ 0}| + T_supp(F) ),

where T_supp is the cost of producing the nonzero Möbius coefficients. Any of the following routes T_supp:
- Bonferroni truncation (Prop 9.45);
- union-lattice enumeration;
- a recursive boundary-local version.

W is polynomial on every class where the Möbius support and its construction are polynomial. The proved polynomial classes include:
- parity-inconsistent instances (A = ∅);
- Δ = 0 (Thm 9.21);
- instances with Σ_j 2^{−c_j} < 1 (Prop 9.45);
- instances whose non-parity part is a bounded number of triples.

No proved result bounds |{U : c_U ≠ 0}| on all F. Moreover, the count-valued route of Prop 270.5(a) cannot be uniformly polynomial unless FP = #P.

## 7. Result: the precise unresolved composition step

**PROVED:**
- the blow-up distinction (§1);
- the effective-support law with complete work accounting (270.2);
- the adapted-basis collapse s ≤ 1 with conservation of work (270.3);
- Boolean rigidity (270.4);
- internal-transform cancellation (270.6);
- the Exact-One spectrum and mixed basis (270.7);
- the bound 270.8.

**Unresolved (precise):**

> **(CANCEL)** There is a polynomial-time computable family of boundary transforms, or a decision-preserving ring lift, such that every composed hyperedge of every Exact-One system has a polynomial-size symbolic effective support with a polynomial summation rule, **and** the decision bit is recovered exactly. By 270.5(a), any route that recovers D through an exact positive-weight value must also establish FP = #P. A route avoiding this must use a deterministic non-vanishing modular lift or an exact non-count decision functional; none is constructed.

(CANCEL) is the form that (EVAL) (Thm 9.41) takes for cancellation-based representations. It is not implied by any proved result.

**P = NP is NOT established. P ≠ NP is NOT established.** The conclusion P = NP = coNP is not drawn.
