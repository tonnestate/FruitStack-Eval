# T152 — Temporal Algebraic Complexity Conservation Law (TACCL) (2026-11-30)

Register check: the ID T152 was free.

Status:
- **PROVED** (elementary, complete): §1–§5 — the extension-space characterization, M = D + J, the bounds, the reference case, the temporal balance, the restriction bound with its cap, the encoding shift, the MC/circuit equivalence, and the strengthening theorem.
- **BARRIER (PROVED):** §6 — the structural clock and every restriction/degree bound are capped at S+1 per transition, and they localize.
- **OPEN:** T127.B(b) / (40a) are not closed. The smallest remaining obligation is in §8.
- No novelty claim:
  - M = D + J and the temporal balance are bookkeeping identities.
  - MC ≥ codim (Schnorr-type) and the quadratic-form bound are classical. BPP 2000 and Boyar–Find were not re-read in this session; the proofs here are self-contained.
- MMW was checked in the original text this session (pdftotext of the PDF):
  - Thm 1.2: one-pass streaming with oracle Σ₃SAT^A, update time Õ(s²), space Õ(s), queries of length Õ(s).
  - Thm 4.1: oracle B_n : {0,1}^{t(n)} → {0,1}^{t(n)} with output bits in PH, t(n) = 200 s(n) log s(n), time O(2ⁿ), space O(t(n)).
  - Thm 1.3: A ∈ PH and search-MCSP^A[s] has no poly(s)-space, poly(s)-update streaming algorithm ⇒ P ≠ NP. Proof: P = NP turns the oracle queries into poly(s) computations.
  - Model note (MMW §1): the algorithm need not read a fresh bit every step. MMW's algorithm buffers t bits and merges once per block.
- CHOPRS (locality barrier) and OPS were not re-read in this session. §6 uses only the formulation already in T127.B(c).

## 0. Setting
- X ⊆ F₂^m: the care set (reachable (state, bit) pairs). A_X = F₂^X.
- V₀ = span{1, x₁, …, x_m}|_X. W ⊆ A_X: the space of target functions (e.g. the next-state bits).
- XOR-AND circuit (basis AND, XOR, 1): gates g_i = a_i·b_i with a_i, b_i ∈ V₀ + span{g_1, …, g_{i−1}}; outputs in V₀ + span{g}.
- M_X(W) = the minimal number of AND gates (multiplicative complexity on X).

## 1. Extension chains and extension spaces (PROVED)
**L1 (chain = circuit).** A chain V₀ ⊂ V₁ ⊂ … ⊂ V_k with V_{i+1} = V_i + span{ab}, a, b ∈ V_i, and W ⊆ V_k exists iff there is a circuit with k ANDs.
- Chain → circuit: gate i is the product that defines V_{i+1}.
- Circuit → chain: take V_i = V₀ + span{g_1..g_i}.
- In an optimal circuit dim V_{i+1} = dim V_i + 1. Otherwise g_{i+1} ∈ V_i, and the gate can be replaced by its affine expression.
- Hence M_X(W) = min{k : chain with W ⊆ V_k} and dim V_k = dim V₀ + k.

**L2 (extension space).** For E ⊇ V₀, define C_E(V) = V + span{ab : a, b ∈ V, ab ∈ E} (the product itself must lie in E) and C_E^∞ = the limit of the iteration from V₀. Then
  M_X(W) = min{dim E − dim V₀ : E ⊇ V₀ + W, W ⊆ C_E^∞(V₀)}.
- (≤) Let E' = C_E^∞(V₀) ⊆ E. Each closure step is a sum of single products, each in E' with factors in the current space. Taken one after another they form a chain to E' of length dim E' − dim V₀ ≤ dim E − dim V₀.
- (≥) For an optimal circuit, E = V_k is admissible (every g_i ∈ E, factors in V_{i−1}), and dim E − dim V₀ = k.
- The minimum is attained with C_E^∞(V₀) = E. Linear combinations of products outside E are not allowed; that is exactly the restriction "ab ∈ E".

**L3 (decomposition).** With D_X(W) = dim(V₀+W) − dim V₀ and J_X(W) = min over admissible E of dim E/(V₀+W):
  **M_X(W) = D_X(W) + J_X(W)**, because dim E − dim V₀ = dim E/(V₀+W) + D_X(W) for E ⊇ V₀+W.

**L4 (bounds).**
- D ≤ M (J ≥ 0).
- E = A_X is admissible: every function on X is a sum of restricted monomials, and every monomial arises through products of coordinates. Hence M ≤ |X| − dim V₀ and 0 ≤ J ≤ |X| − dim(V₀+W).

J is the minimal number of **auxiliary** products, i.e. intermediate results outside the target span, in an optimal XOR-AND circuit. It is not a count of graph nodes.

## 2. Restriction bound and reference case (PROVED)
**L5 (restriction bound).** For x* ∈ X let cod_X(W; x*) = the minimal k such that there are affine forms ℓ_1..ℓ_k on which every w ∈ W agrees with an affine function on X ∩ {ℓ_j = ℓ_j(x*)}. Let cod_X(W) = max over x* of this quantity. Then **M_X(W) ≥ cod_X(W)**, i.e. **J ≥ cod_X(W) − D**.

Proof:
- Take an optimal circuit and impose ℓ_1 := a_1 = a_1(x*). There g_1 = a_1(x*)·b_1 is affine, so a_2 is affine there. Impose a_2 = a_2(x*), and so on.
- After k conditions all gates are affine on X ∩ {…}. The set is nonempty because it contains x*. So all outputs are affine there.

**Reference case f_k = Σ a_i b_i on X = F₂^{2k}:**
- D = 1 (f is not affine), and M ≤ k (k ANDs).
- Lower bound:
  - The polar form B(u, v) = f(u+v) + f(u) + f(v) + f(0) is alternating of rank 2k.
  - For a quadratic f, f(v+u) = f(v) + f(u) + B(v, u) + f(0). So f is affine on v + U iff B|_U = 0, i.e. U is totally isotropic.
  - A maximal isotropic subspace of a nondegenerate alternating form on F₂^{2k} has dimension k, so cod ≥ 2k − k = k.
- Hence **M = k and J = k − 1** (consistent with the multiplicative complexity of quadratic forms, rank/2 [BPP 2000, not re-read]).

**L6 (cap, PROVED).** cod_X(W) ≤ m, since imposing all m coordinates leaves a single point. So **every restriction or degree bound is ≤ m = S+1 per transition**.
- The degree bound is a special case: restricting to a hyperplane lowers the F₂ degree by at most 1, so M ≥ deg − 1 ≤ m − 1.

## 3. Temporal balance (PROVED)
- V_t = span{1, state bits of q_t} as functions on the reachable input histories. Earlier functions embed canonically.
- U_t = V_{t−1} + span{b_t}; D_t = dim V_t − dim(V_t ∩ U_t); L_t = dim U_t − dim(V_t ∩ U_t).

Identities:
- **(T1)** D_t − L_t = dim V_t − dim U_t (both sides subtract dim(V_t ∩ U_t)).
- **(T2)** b_t ∉ V_{t−1} (it is a non-constant function of a later coordinate), so dim U_t = dim V_{t−1} + 1. Telescoping: **Σ_{t≤N} D_t = dim V_N − dim V_0 − N + Σ L_t.**
- **(T3)** On the care set X_t, the affine input space of δ_t pulls back injectively onto U_t: X_t is exactly the image of the histories. The target span pulls back onto V_t. So D_t = D_{X_t}(W_t) and M_t = D_t + J_t. Then **Σ M_t = dim V_N − dim V_0 − N + Σ (L_t + J_t).**

Three clocks:
1. Input clock N.
2. Structural clock Σ D_t ≤ N(S+1): dimension novelty, bounded by dim V_t ≤ S+1.
3. Work clock Σ M_t: actual multiplicative work.

The balance says: new structure must be paid for by linear loss L. Anything beyond that is hidden work J.

Two distinctions:
- L_t is **linear** dimension loss, not semantic information loss. A state can keep information about b_t nonlinearly (e.g. x·b_t) while L_t > 0.
- Σ M_t is the sum of locally optimal costs. A uniform overall algorithm may be more expensive, because optimal local circuits need not be uniformly constructible.

## 4. Encoding and circuit size (PROVED)
**L7 (shift).** For a bijective re-encoding φ of the reachable states at time t:
- M(φ ∘ δ_t) ≤ M(δ_t) + M(φ), and M(δ_{t+1} ∘ φ⁻¹) ≥ M(δ_{t+1}) − M(φ).
- Work can therefore be shifted between steps at the cost of the re-encoding.
- Example: φ = Toffoli (x, y, z) ↦ (x, y, z + xy) on F₂³ has M = 1. It is a non-affine bijection; note that every bijection of F₂² is affine (|AGL(2,2)| = 24 = 4!).
- V_t, D_t, L_t and J_t are **not** encoding-invariant. Only the state partition is. The encoding-invariant quantity is min over encoding sequences of Σ_t M_t, and it does not split into a per-step sum.

**L8 (MC versus size).**
- size ≥ M.
- A circuit with m inputs, k ANDs and ℓ outputs has size ≤ 2k(m+k) + ℓ(m+k+1) + k = O((m+k+1)(k+ℓ)), by realizing every affine combination explicitly with ≤ m+k XORs.
- So for poly(m, ℓ): MC poly ⇔ circuit size poly (non-uniform). This is existence, not uniform construction.

## 5. Strengthening theorem (PROVED, answer to §10 of the order)
**Theorem.** "For every poly-space state encoding of every correct one-pass algorithm for search-MCSP[n²], some transition has superpolynomial MC" ⇒ **NP ⊄ P/poly**.

Proof (contrapositive):
- Suppose NP ⊆ P/poly.
- Then Σ₃P ⊆ P/poly. By induction, Σ_{k+1} = NP^{Σ_k}; with a poly circuit for a Σ_k-complete set as advice, NP^{Σ_k} ⊆ NP/poly ⊆ P/poly.
- MMW Thm 1.2/4.1 (checked in the original): the transitions are poly(s)-size combinations of queries of length Õ(s) to Σ₃SAT, or to B_n whose output bits are in PH.
- Replace each query by a poly(s)-size circuit. Every transition then has a poly-size circuit, hence poly MC by L8. Contradiction.

So the stronger target is at least as hard as NP ⊄ P/poly. That is an **unintended strengthening** of B, whose consequence per MMW Thm 1.3 is only P ≠ NP.

**Uniformity is necessary:** B may only be attacked with a measure that is sensitive to the uniform constructibility of the δ_t. Pure circuit or MC lower bounds for transitions prove at least NP ⊄ P/poly.

## 6. Barriers for the hidden work J (PROVED)
**(a) Structural clock.** Σ D_t ≤ N(S+1), and per step D_t ≤ S+1. The structural clock can never force a superpolynomial update time. Only J can.

**(b) Restriction.** Every lower bound on J via L5/L6 (codimension, degree, affine restriction) is ≤ S+1 per transition, so it is polynomial. A superpolynomial J needs techniques beyond affine restriction. Those are exactly general circuit lower bounds, which currently reach only linear size.

**(c) Locality.**
- An oracle gate of fan-in ℓ with affine inputs becomes constant after ℓ restrictions. So L5 holds for circuits with oracle gates with cost k + ℓ·(#oracle gates).
- MMW Thm 4.1 transitions use oracle gates of fan-in t(n) = O(s log s).
- So every restriction-type J bound holds equally for the efficient MMW oracle transitions and therefore cannot separate them. It fails the binding stress test (Circuit-Min-Merge / Stream-Merge).

**(d) Information/state counting** is already refuted by T127 §3: 2^{poly} residual classes suffice unconditionally (MMW Thm 1.2).

## 7. Connection to the universal graph representation / T147–T151 (PROVED, classifying)
- The minimal intermediate spaces E of L2 are the "membership spaces" of the earlier rounds: a node is a product ab ∈ E, an edge is a factor relation, shared subcomputations are vectors used several times.
- An exponentially large unfolding (2^{|X|} monomials) contradicts no small E. A small E (poly) says nothing about uniform constructibility (L8).
- The only graph property that **forces** a necessary intermediate space is, in this framework, a high cod_X (L5). By L6 it is capped at S+1.
- The cross-characteristic transfers (T151) are integer equations on {0,1}. Over F₂ they are affine (support ≤ 2), so they do not change M or J.

## 8. Transfer to T127.B(b) and the smallest remaining obligation
T127.B(b) asks for an invariant μ with μ(uniform poly-time transitions) small and μ(every correct transition, all encodings) large. TACCL sharpens this to:

**OBL-152 (OPEN).** A measure μ on sequences (δ_t) of transitions satisfying all of:
- **(i)** μ ≥ Σ_t J_t is not required, but μ must be **uniformity-sensitive**. Otherwise §5 gives at least NP ⊄ P/poly.
- **(ii)** **Non-local**: μ does not hold for transitions with oracle gates of fan-in O(s log s) (§6c).
- **(iii)** **Not of restriction type**: μ is not bounded by S+1 (§6b).
- **(iv)** **Encoding-invariant** under re-encodings with poly MC (L7).
- **(v)** μ(every correct search-MCSP[n²] algorithm) is superpolynomial for some step.

Status:
- Properties (i)–(iv) are proved necessary.
- None of the quantities D, L, J, M or cod satisfies them; (i) fails for J and M, (ii)/(iii) fail for cod and degree.
- So TACCL does **not** close T127.B(b) or (40a). It proves that the algebraic bookkeeping quantities themselves are insufficient: hidden work J is the only clock that could carry a lower bound, and J lower bounds are general circuit lower bounds (nonuniform ⇒ NP ⊄ P/poly).
- The smallest remaining obligation is therefore a **uniformity-sensitive, non-local** property of the update sequence. It is the same break point as T127.B(b), now with the three proved exclusions (i)–(iii).
- No claim about P vs NP.
