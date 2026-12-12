# T268 — The general composition law for CSP({0x16}) and its exact algebraic boundary (Final Algebraic Composition Contract, 2026-12-02)

Labels as in T183. FROM MEMORY marks recalled literature. Builds on:
- V15: Def 1.2, Prop 1.3, Thms 9.24, 9.29–9.38, Prop 11.8;
- T262 (structural induction);
- T263–T267.

Checks:
- `checks/polymorphisms_0x16.py` (60 s, 512 MB, finite);
- no scaling experiment.

## 1. The composition law (base case, invariant, recursive step)

**Objects.** A hyperedge H = (V_H, S_H, R_H) carries a representation R_H in some class 𝒞, with semantics Sol(H) ⊆ {0,1}^{S_H}.

**Operator.** Contract(H₁, H₂; Y) := ∃Y (H₁ ∧ H₂). Here Y consists of variables that occur in no constraint outside H₁ ∪ H₂. This is J followed by P of T262. Q, X and M of T262 are admissible pre-steps.

**Theorem 268.1 (exactness; PROVED).** The three steps of the structural induction:
- **Base case.** E with mask 0x16 is a constant-size representation; Sol(E) = {100, 010, 001} is evaluated in O(1).
- **Invariant.** If R_{H_i} denotes Sol(H_i), then the contracted representation denotes Sol(Contract(H₁, H₂; Y)) exactly. Shared variables stay in the interface until all their constraints have been joined.
- **Recursive step.** This is T262.1 (join = natural join on S₁ ∩ S₂ under private internals; ∃ commutes with restriction), and it is independent of 𝒞.

Every F is the root of a composition tree with ≤ m leaves. F is SAT iff Sol(root) = {()}. ∎

## 2. Where the cost lives: the conservation theorem

**Definition.** A representation class 𝒞 is **admissible** if it satisfies:
- (i) E ∈ 𝒞 with size O(1);
- (ii) Contract maps 𝒞 × 𝒞 → 𝒞 with size(output) ≤ size(H₁) + size(H₂) + O(1), computable in polynomial time;
- (iii) a decision procedure Empty_𝒞(R) decides Sol = ∅.

**Lemma 268.2 (the syntactic class is admissible with linear size; PROVED).** Let 𝒞_syn be the set of finite expressions of 𝒰_E (Def 1.2), i.e. leaves E, binary ∧ and ∃-nodes. Then:
- Contract adds one ∧-node and |Y| ∃-nodes;
- the root of F has size O(m + n), by Prop 1.3.

So (i) and (ii) hold with linear size. ∎

**Theorem 268.3 (conservation; PROVED).** For every admissible 𝒞 and every F, the decider "build the composition tree, then test the root" satisfies

T_D(F) ≤ T_construct(F) + T_{Empty_𝒞}(root(F)) + T_output.

Moreover, the following are equivalent:
- (a) CSP({0x16}) ∈ P;
- (b) some admissible 𝒞 has Empty_𝒞 ∈ P on roots of polynomial size;
- (c) Empty_{𝒞_syn} ∈ P.

*Proof.*
- (b)⇒(a): by the displayed bound with polynomial size.
- (a)⇒(c): Empty_{𝒞_syn}(root(F)) is the decision of F, and a 𝒞_syn root of polynomial size is converted back to F in linear time.
- (c)⇒(b): take 𝒞 = 𝒞_syn. ∎

**Consequence.** A size-preserving symbolic composition law exists trivially: the syntactic one, i.e. the time-zero layer. The whole difficulty is concentrated in a single step, the **evaluation of the root**. Every nontrivial representation trades size for evaluation cost:

| Representation | Composition size | Root evaluation |
|---|---|---|
| explicit relations | can be 2^{Ω(N)} (T262.5, Thm 9.38) | O(1) |
| syntactic | linear | equals the original problem |
| exact rational tensor trains | polynomial for all F would give FP = #P (Prop 9.35) | — |

Statement (c) is (a) restated. **The composition law is a reformulation of the target, not a reduction of it.** No admissible-class argument can prove (a) without proving (c).

## 3. Exponential compensation identities, applied jointly (owner item 5)

> **CORRECTED by T270 (owner corrective contract, 2026-12-02).**
> - 268.4 conflated the clique blow-up G[K_{2^t}] with variable twins. It is withdrawn; see T270 §1.
> - 268.5 preserves the value and the formal term count only. The effective support can collapse (2^t → 1), so the work must be charged to the transform; see T270 §2–4.

**Proposition 268.4 (blow-up is compensated by occupancy; PROVED).** The universal blow-up G_t = G₀[K_{2^t}] replaces each variable by 2^t twins: they have identical clause sets (T134). The occupancy quotient Q (Thm 3.1 / Prop 9.16) maps the instance of G_t back to that of G₀ in time poly(|G_t|), preserving satisfiability, with witness lifting.

So exponential growth by blow-up is compensated **exactly**. It returns G₀ unchanged and does not reduce the difficulty of G₀. ∎

**Proposition 268.5 (involutive basis changes conserve interface sums; PROVED).** Let M be invertible with (M^{⊗t})² = I. Then for f, g on {0,1}^Y:

Σ_y f(y) g(y) = Σ_s (M^{⊗|Y|} f)(s) · ((M^{⊗|Y|})^{−T} g)(s).

The interface contraction has the same number of terms, 2^{|Y|}, in every basis. A gain requires the transformed signatures to be sparse or factorisable, which is the holographic matchgate condition. The decision analogue (support of RC-1) has no basis change at all.

*Proof.* Insert M^{−1}M and use multilinearity. ∎

For counting, #CSP(Exact-One) is #P-complete (Creignou–Hermann, FROM MEMORY). So no basis makes every composition polynomial for counting unless FP = #P.

**Proposition 268.6 (interpolation; PROVED from MI-3, MI-4).** D(F) = 1[F̃(½,…,½) > 0]. Across a shared interface Y, MI-4 is a sum over 2^{|Y|} conditional terms. Decision by the centre value needs exactness at resolution 2^{−n−1}, which is the counting problem again (Prop 268.5).

**Joint application.**
- Blow-up is removed by Q (268.4).
- Basis changes preserve the interface sum (268.5).
- The centre value is that sum (268.6).

None of the three removes the interface sum of an overlap. Each moves it, or removes only growth that Q already removes.

## 4. Polymorphisms (owner correction 2026-12-02)

**Proposition 268.7 (PROVED by finite additivity; no search).** Every polymorphism of R_E is a projection.

*Proof.*
- A partition [k] = A ⊔ B ⊔ C gives f(1_A) + f(1_B) + f(1_C) = 1.
- Hence μ(A) := f(1_A) is a finitely additive {0,1}-measure with μ([k]) = 1.
- So μ = δ_i, and f(x) = x_i. ∎

Scope:
- This is the algebraic content of the known NP-completeness classification. It is not a lower bound, and Bulatov–Zhuk does not exclude P = NP.
- Polymorphisms act coordinatewise on the Boolean relation. They say nothing about transformations of global symbolic representations.
- So 268.7 does not constrain (EVAL).

The earlier exhaustive check script was deleted on the owner's order, as redundant.

## 5. Result

- The general symbolic composition law is **PROVED** exact (268.1), and **polynomial-size composition is free** (268.2).
- The total-work bound reduces **exactly** to the cost of root evaluation (268.3).
- The compensation identities (268.4–268.6) do not remove interface sums.

**The precise unresolved algebraic implication:**

> **(EVAL)** There is an admissible representation class 𝒞 ⊇ {0x16}, closed under Contract (and Q, X, M) at polynomial size, whose emptiness test runs in polynomial time on every root.

- By 268.3, (EVAL) is equivalent to CSP({0x16}) ∈ P.
- (EVAL) is not implied by any proved result in V15 or T262–T267.
- Each concrete candidate fails at a named point:
  - explicit relations: size (Thm 9.38);
  - syntactic class: the evaluation is the problem itself;
  - rational TT: would give FP = #P (Prop 9.35);
  - basis change: interface sums are preserved (268.5).

**P = NP is NOT established. P ≠ NP is NOT established.** The conclusion P = NP = coNP is not drawn.
