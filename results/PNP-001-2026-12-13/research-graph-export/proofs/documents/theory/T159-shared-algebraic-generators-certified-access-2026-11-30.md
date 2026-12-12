# T159 - Shared algebraic generators, rank versus count, and certified temporal access (Opus 5.5, 2026-11-30)

Author: Claude (Opus 5.5), derived personally (owner order "Final Temporal Closure: General Algebraic Representation and Certified Access", 2026-11-30). Not delegated. NOT independently reviewed.
Base: T155 (OBL-155, Lemma C1, swap failure A), T156 (Lemma C1′ a/b, Corr. A–C, Thm 156.1, OBL-156-alg), T157 (operator E, Thm 157.1, Lemma 157.2, P157), T158 (Thm 158.3), T153 §10 (USCCL/UGR/UAF/TACCL validity conditions, Thm 7).
Exact computation: `T159/anf_degree.py` (exact F2 ANF of CA iterates; no benchmark series). No claim that P != NP is proved.

Source retrieval note:
- "Observational Rank Quotients", "Recursive Observational Tensor Reduction", "Mixed Factor Compression", "Structural Segment Compression", "Piecewise Algebraic Compression", "Affine/Polynomial Weight Compression", "Recursive Symbolic Execution" and "algebraic membership spaces" do not occur under these names in `PNP-001/theory/*.md` or in `research_graph.duckdb` (graph_nodes label/statement, read-only query, 0 hits).
  - "ORQ" occurs only in T140 (coNP-completeness of the global identity test).
  - UGR/UAF/UBG/USCCL/TACCL are used with the validity conditions of T153 §10.
- /root/RustedDuck was not touched.
- The mechanisms above enter below only through the general forms they share: rank/tensor factorisation, quotients, polynomial representation and characteristic change.

## 0. Setting (fixed, from T124/T155)
- D ∈ DTIME(2^{n^3}) \ DTIME(2^{n^2}).
- Clocks tau1 = 2^n, tau2 = 2^{n^2}, tau3 = 2^{n^3}; C4 = uniform construction.
- Target: x ∈ D ⇔ ∃u ∀(t,p) ∃v R(x,u,t,p,v), with |u|,|v| ≤ 2^{O(n)}, |(t,p)| = O(n^3), T_R ≤ 2^{O(n)}.
  - Compact u is required only for accepted x.
  - Soundness is required for every u.
- Machine: one-tape M with absorbing halt at cell (T',0) (T156 Lemma C1′).
  - T' = 2^m ≥ O(2^{2n^3}), so m ≤ 2n^3 + O(1).
  - Tab_x is a radius-1 CA diagram over Γ.
- **No space assumption is made.** Space s(x) ≤ T' appears only as a measured quantity.

## 1. Verification of T158 Theorem 158.3 (PROVED, with one correction)
Checks requested by the owner:
1. **Memo keys are occurring segments.**
   - By induction on the call tree, adv(b,L,C,R) returns the true row segment at time t0 + 2^b, provided (L,C,R) is the true time-t0 triple. The top call is on the true time-0 triple.
   - Every child call is made on true rows: a, β, γ, δ are true rows by induction.
   - Hence every memo key is an occurring aligned triple at a time divisible by 2^b. ✓
2. **Identification and dictionary cost.**
   - Ids are hash-consed: id(segment) = intern(id(left), id(right)).
   - By induction on the level, two segments are equal iff their ids are equal. Semantic identification is therefore exact and costs one dictionary operation.
   - Use a deterministic balanced search tree on keys of O(log N) bits: O(log N) per operation, N = total entries. ✓
3. **Initial configuration.**
   - Row 0 = wall | x padded with blanks | blank.
   - The number of distinct level-b segments in row 0 is at most ⌈n/2^b⌉ + 3.
   - Construction costs O((n + m) log N). ✓
4. **Output recovery.**
   - The top call returns the id of row T' over [0,T').
   - Cell 0 (the absorbing halt cell) is reached by m left-descents. Cost O(m log N). ✓
5. **Uniform exponent.**
   - N ≤ Σ_{b≤m} N3_b ≤ (m+1)(K+3)^3, where K = max_b K_b counts the C-region squares.
     - The world region adds only the wall block and the blank block. Cells ≥ T' are never reached before time T', since the head starts at 0.
   - RAM time O(N log N + n + m).
   - A log-cost RAM running in time R is simulated by a multitape TM in time O(R^3) (Cook–Reckhow). The algorithm is fixed, so
     - **T_A(x) ≤ C (n+m)^a (K(x)+1)^b with a = 3, b = 10** (crude; any fixed b suffices).
   - K(x) = max_i K_i(x) for the interleaved OBDD dominates the square counts, because the even levels are exactly the aligned squares (T157 Lemma 157.5). ✓
6. **Simulation, boundary, padding.**
   - Multitape → one-tape costs O(T^2). The time bound T' and m = O(n^3) absorb this.
   - The left wall is a fixed symbol # with F(#,#,·) = #.
   - Blank is quiescent.
   - Rounding T' up to a power of two keeps the absorbing halt. ✓
7. **Correction to T158 §3 / Cor 158.5 remark "Theorem 158.3 relativizes".**
   - This is **withdrawn**. Lemma 158.2 (triple determination) uses finite-radius dependency.
   - For an oracle machine, the answer cell depends on the entire query string, which can be far outside the light-cone triple. So Lemma 158.2 and the Hashlife recursion are not established relative to oracles.
   - Theorem 158.3 is a **locality theorem**: it holds for ordinary machines and is not claimed in relativized form.

**Theorem 159.1 (accepting-input strengthening; PROVED).**
- Statement: let ε = 1/(2b) = 1/20. Then for infinitely many n there is an **accepted** x of length n with K(x) > 2^{εn^2}.
- Proof.
  - Suppose not: K(x) ≤ 2^{εn^2} for all accepted x with |x| ≥ n_0.
  - Algorithm B: run A with time limit L(n) = C (n + 2n^3 + O(1))^3 (2^{εn^2} + 1)^b.
    - If A halts, output its answer. On timeout, reject. Inputs with |x| < n_0 are answered from a finite table.
    - L(n) ≤ 2^{n^2/2 + O(log n)} is time-constructible.
  - Correctness:
    - Accepted x: A halts within L, by Thm 158.3 and the assumption, and accepts.
    - Rejected x: either A halts and rejects, or B times out and rejects.
  - So D ∈ DTIME(2^{n^2/2 + O(log n)}) ⊆ DTIME(2^{n^2}). Contradiction.
- The same holds for rejected inputs, by the same argument applied to the complement.
- Scope: aligned semantic kernels only (squares/interleaved OBDD). **Not** generalised to other representations.

## 2. The temporal generator space (definitions)
**Definition 159.2 (temporal generator system at level b over a field F).**
- GS = (𝔅, Φ, Θ).
- Generators 𝔅 = (B_1,…,B_r): functions [2^b]^2 → F (one-hot coordinates for Γ, so a block is a vector in F^{d_b} with d_b = |Γ| 4^b). Each B_ℓ is given explicitly or by a circuit.
- Reconstruction Φ: block(a,c) = Φ(𝔅; θ(a,c)).
  - Linear case: θ(a,c) = (c_{1}(a,c),…,c_r(a,c)) ∈ F^r and block(a,c) = Σ_ℓ c_ℓ(a,c) B_ℓ.
  - Structured case: Φ is a fixed arithmetic circuit over F, or a deterministic algorithm, or a witnessed relation (certified case).
- Parameter map Θ: (a,c) ∈ [2^{m-b}]^2 ↦ θ(a,c), given by a circuit. **It is part of u and is never free.**
- Size S(GS) = Σ|B_ℓ| + |Φ| + |Θ| (bit size; field elements of F_p cost ⌈log p⌉).
- Access time E(GS) = the time to output Tab(t,p) from (u,(t,p)): evaluate Θ at the high bits, then Φ, then read the low-bit coordinate.

**Theorem 159.3 (generator equivalence; PROVED).**
- (i) A deterministic GS with size S and access time E yields a Boolean circuit for Tab of size O((S+E) log(S+E)) (Pippenger–Fischer, with u hard-wired). Conversely, a circuit C gives a GS with r = 1, Φ = C, Θ = const.
- (ii) A witnessed GS (Φ given by a relation with witness w) whose reconstruction is single-valued yields exactly the single-valued nondeterministic access of T155 C1 / T156 C1′. Conversely.
- (iii) Over F_p with log p ≤ 2^{O(n)}, field operations cost poly(log p) (T157 Lemma 157.2). So the characteristic changes nothing up to 2^{O(n)}.
  - Over Z/Q, coefficient bit-length must be counted inside S and E. Unbounded growth is excluded by the accounting, not by assumption.
- Consequence:
  - **Shared algebraic generators define no representation class beyond circuits (deterministic Φ) or single-valued nondeterministic circuits (witnessed Φ).**
  - OBL-155 is **equivalent** to "a witnessed GS of size and access 2^{O(n)} exists for every accepted x". It is not replaced by a stronger requirement.
  - The distinction "number of distinct functions vs. size of the shared representation" is real (§3). It lies **inside** circuit complexity, not beyond it.

## 3. Algebraic dependency versus identification: rank versus count
**Proposition 159.4 (linear generators, exact accounting; PROVED).** Fix a level b. Let r_b = rank_F of the K_b distinct aligned blocks. Then r_b ≤ min(K_b, d_b).
- (a) Small blocks (d_b ≤ 2^{O(n)}).
  - The generators cost r_b d_b ≤ 2^{O(n)}: the standard basis is always available, and the rank is automatically small.
  - Then C(Tab) ≤ C(Θ) + O(r_b d_b), since Tab = Σ c_ℓ B_ℓ is computed by a selection circuit.
  - And C(Θ) ≤ d_b C(Tab) + O(r_b d_b): the coefficients are a fixed linear function of the block content, and the content is obtained by d_b evaluations of Tab.
  - **Hence at small levels linear generators are equivalent to P157. All complexity sits in Θ.**
- (b) Large blocks (d_b > 2^{ω(n)}).
  - Explicit generators exceed the horizon. Each B_ℓ must itself be a compact function of 2b address bits.
  - Recursion over levels gives a hierarchical tensor (quadtree tensor-train, interleaved order).

**Definition (interleaved TT-rank).**
- Unfold Tab at the cut after the top 2(m-b) interleaved bits. Rows are indexed by block addresses (a,c); columns by in-block coordinates and one-hot symbol.
- r_b^{TT} = rank_F of that unfolding = r_b.
- A quadtree TT with ranks r_b has cores G_b ∈ F^{r_b × 4 × r_{b-1}}, size Σ_b 4 r_b r_{b-1}. Each cell is a product of m matrices.
- So the TT gives an arithmetic circuit of size O(m · max_b r_b^2).

**Proposition 159.5 (rank can be exponentially below count, and the coefficient map is then the computation; PROVED).** Take the t-first cut (after all t bits). The residuals are the rows Row_t ∈ F^{T'|Γ|} (one-hot).
- (a) Count versus rank.
  - The count is distinct rows = running time + 1, because a decider repeats no configuration before its absorbing halt.
  - But rank_F{Row_t} ≤ 1 + |Γ|(s(x) + 2), where s(x) is the number of visited cells.
  - Proof: Row_t − Row_{t-1} is supported on the head cell and its neighbour, all inside V′ = visited cells ∪ boundary. Hence Row_t ∈ Row_0 + span{e_{p,γ} : p ∈ V′, γ ∈ Γ}.
  - Rank sees space; count sees time. For every D ∈ Σ3E, D ∈ ESPACE (T155 B1). So for the target D the rank at this cut is 2^{O(n)}, while the count exceeds 2^{n^2} infinitely often (T158 Cor 158.5 ii).
  - This shows algebraic dependency can beat identification exponentially. Nothing was assumed: the ESPACE property is a consequence of the target form.
- (b) No access gain.
  - In the basis {Row_0} ∪ {e_{p,γ}}, the coefficient vector c(t) is literally the configuration at time t restricted to V′.
  - A representation of Θ: t ↦ c(t) with access time E is therefore a representation of the configuration sequence with access time E. That is the original problem on the t-axis.
  - **Exact failing line:** a single-cut rank decomposition Tab = C·B moves the entire computation into the coefficient matrix C. The warning "the coefficient matrix is not free information" holds as an identity.
- (c) Only all-cuts rank smallness gives a gain.
  - If r_b^{TT} ≤ 2^{O(n)} for **every** interleaved cut, Tab has an arithmetic circuit of size O(m 2^{O(n)}) = 2^{O(n)}.
  - That gives P157 (deterministic) ⇒ OBL-156 ⇒ OBL-155 ⇒ (T124) P ≠ NP.

**Obligation P159-TT (OPEN; strictly weaker in measure than the refuted P157-Q).**
- Statement: some D ∈ DTIME(2^{n^3}) \ DTIME(2^{n^2}) has, for every accepted x, quadtree-TT ranks max_b r_b^{TT}(x) ≤ 2^{O(n)} over some fixed field F.
- Relation to K:
  - r_b ≤ K_b.
  - Over F_q, K_b ≤ q^{r_b} (distinct vectors in an r-dimensional space with entries from a finite set).
  - Thm 159.1 forces only r_b ≥ εn^2 / log q. This is compatible with 2^{O(n)}, so **P159-TT is not refuted by T158**.
- Chain: P159-TT ⇒ P157 ⇒ OBL-156 ⇒ OBL-155 ⇒ P ≠ NP.

## 4. Why the Hashlife collapse does not transfer to rank (the exact obstruction)
**Proposition 159.6 (exact failing line of a rank-Hashlife; PROVED as stated).**
- A constructive collapse for P159-TT would need to compute a basis of V_{b+1} = span(level-(b+1) blocks) from data of size poly(r_b, r_{b-1}).
- Every level-(b+1) block is adv-image data of a base triple (Lemma 158.2). The map triple ↦ block is **not linear** in the one-hot coordinates of the triple.
- It is linear only on the indicator space of whole triples, which has dimension |Γ|^{3·2^b}.
- So V_{b+1} is not a function of V_b. The only general way to obtain V_{b+1} is to enumerate the occurring blocks, which costs ≥ K_{b+1} ≥ 2^{εn^2} at some level (Thm 159.1).
- Exact computation (T159/anf_degree.py, exact ANF over F_2 of the centre cell after k steps, inputs 2k+1 cells), given as (degree, #monomials):

| k | rule 90 | rule 30 | rule 110 |
|---|---|---|---|
| 1 | (1,2) | (2,4) | (3,4) |
| 4 | (1,2) | (7,122) | (8,72) |
| 7 | (1,8) | (13,4852) | (12,1724) |
| 10 | (1,4) | (19,324572) | (18,47872) |

- Rule 30: deg = 2k − 1 for k = 2..10. Rule 110: degree ≈ 1.8k.
- The monomial count grows ≈ 4^k (rule 30) and ≈ 3^k (rule 110) over these k. This is a numerical observation, not an asymptotic claim.
- Consequences:
  - (1) Polynomial (ANF) generators of the k-step map have size 2^{Θ(k)} on these rules. Within the access budget 2^{O(n)} they bridge only k = O(n) steps, worse than direct simulation (k^2). **Polynomial-in-the-input generators do not compress time.**
  - (2) This is consistent with T155 D1 / T157: bounded-degree (affine, automatic) closure ⇒ uniform squaring ⇒ D ∈ E. Rule 90 (degree 1) is exactly that case.
  - (3) For linear rules the span propagates (adv is linear) and a rank-Hashlife works. This is the automatic case of Prop 158.1.

## 5. Dependency-driven extension operator E_dep (definition, semantics, cost)
**Rules, fixed before execution.** The state G_r = (objects as circuits/ids, generator set 𝔅_r, coefficient table, dependency DAG). One round E_dep:
1. **Discover:** collect the current level's objects as vectors (exact field arithmetic).
2. **Verify:** test an exact linear relation by Gaussian elimination; a polynomial relation of bounded degree d by linear algebra on monomials up to degree d.
3. **Introduce:** add a pivot as a new generator.
4. **Parameters:** store the coefficient vector of each non-pivot.
5. **Propagate:** compose cores G_{b+1} from (G_b, 4-way split).
6. **Canonical:** reduced row-echelon form, which is unique, so canonical identification is exact.
7. **Eliminate:** drop generators with zero coefficient column.
8. **Reconstruct:** multiply the core chain.

**Semantics (PROVED).** Every rule is an exact identity over F. Hence the reconstructed object equals the original. Global consistency holds because one DAG is evaluated (T157 §6, syntactically single-valued).

**Cost (PROVED).**
- A round on N objects of dimension d costs O(N d r) field operations.
- Its input is the occurring objects, so N ≥ K_b, and the cumulative cost is ≥ max_b K_b ≥ 2^{εn^2} (Thm 159.1).
- **Existence ≠ discovery:** E_dep can reach a small retained size (if P159-TT holds) only after paying for enumeration.

**Theorem 159.7 (constructive collapse for polynomial-rule operators; PROVED).**
- Hypotheses:
  - E is a deterministic operator in which round r costs ≤ poly(|G_r|);
  - after m rounds G_m answers the halt cell in time poly(|G_m|);
  - log|G_0| + Σ_r log(1+ε_r) = O(n), i.e. retained size ≤ 2^{O(n)} for all rounds.
- Then D ∈ DTIME(m · 2^{O(n)}) ⊆ E.
- Proof: the cumulative cost is ≤ Σ_r poly(|G_r|) ≤ m · 2^{O(n)}.
- **Hence for hierarchy-hard D:** if the retained size is ≤ 2^{O(n)}, some round must cost super-polynomially in its retained size, and the total is ≥ 2^{n^2} infinitely often.
- The conflicting assumption is precisely "polynomial rule cost". So a compact route must contain a rule of search/certification type, for example:
  - "find a low-rank generator set";
  - "certify equivalence of implicit objects" (coNP-type, T140 ORQ; T157 Thm 157.1).
- Under P = NP such rules become polynomial and C4 collapses to tau1. This is exactly the closing contradiction, so it is consistent, not circular.
- Retained-size bounds and cumulative cost are kept separate here: retained bound + polynomial rules ⇒ cumulative bound. Retained bound alone does not.

## 6. Certified temporal access W (PROVED form; existence OPEN)
**Theorem 159.8.** Let u be a witnessed GS (§2) of size 2^{O(n)} whose reconstruction relation Rec(u,(a,c),θ,w_θ) and Φ-evaluation run in time 2^{O(n)}. Define:
- W(u,(t,p),σ,w) :⇔ w = (θ, w_θ, w_Φ) ∧ Rec(u,(t_hi,p_hi),θ,w_θ) ∧ Φ(𝔅;θ)[t_lo,p_lo] = σ (with Φ-witness w_Φ).

Then:
- (i) **Deterministic Φ, Θ:** W is functional (single-valued by construction). The Σ2 form follows (T155 C2).
- (ii) **Witnessed case:** single-valuedness is enforced inside the existing ∀ block (T156 Lemma C1′ case b):
  - ∃u ∀((t,p), σ′, w′) ∃v = (σ_{t,p-1}, σ_{t,p}, σ_{t,p+1}, σ_{t+1,p}, witnesses):
    - [W-checks for the four cells] ∧ [δ-window] ∧ [t = 0 ⇒ input row and wall] ∧ [halt cell ⇒ accept] ∧ [¬W(u,(t,p),σ′,w′) ∨ σ′ = σ_{t,p}].
  - Since |σ′|, |w′| ≤ 2^{O(n)}, this is still Σ3 with T_R ≤ 2^{O(n)}. The alternation depth is not increased.
- (iii) **Soundness for every u:** the ∀-SV clause makes F_u(t,p) := the unique σ a total function wherever some witness exists. The ∃v clause forces existence at every (t,p).
  - The window checks for all (t,p), the initial row and the wall force F_u = Tab_x by induction on t.
  - Consistency is forced by u (one function F_u), not by v. **The T155 quantifier swap is avoided:** v never chooses values that are not tied to u.
- (iv) Completeness for accepted x holds iff a compact witnessed GS exists for Tab_x. **This existence is OBL-155 (OPEN).**

## 7. Non-relativising mechanism: exact location
- The TQBF test on the exact model: relative to A = TQBF, OBL-155^A is false (T155 D). Hence P159-TT^A and P157^A are false for oracle machines.
- Exact failing step under relativisation:
  - the tableau of an oracle machine contains answer cells that depend on the entire query string;
  - Lemma 158.2 (finite-radius dependence) fails, the quadtree cores cannot be local, and the TT unfolding of the answer column inherits the full rank of the oracle's truth table.
- The property of ordinary computation that the mechanism must use is **finite-radius locality of the transition law** (Lemma 158.2). It is used by Thm 158.3, which is a locality theorem (correction §1.7).
- Locality alone gives lower bounds on counts (Thm 159.1) and Σ-form verification (C1′). It gives **no upper bound** on content size: Prop 159.6 shows that the nonlinearity of the local law destroys span propagation.
- **The missing theorem has the exact form:** finite-radius locality + [concrete algebraic property X of F_D, for a chosen D] ⇒ all-cuts rank (or witnessed GS size) ≤ 2^{O(n)} on accepted inputs, while X does not imply bounded-degree closure (otherwise D ∈ E by T155 D1).
  - No candidate X is established. Uniform generators (adv_b, Hashlife) relativise in their use of F as a black box. Algebraic notation alone gives nothing (Thm 159.3).

## 8. Status
- §1 checks 1–6: PROVED. §1.7: correction of T158 (relativisation remark withdrawn).
- Thm 159.1: PROVED (scope: aligned kernels).
- Def 159.2, Thm 159.3, Prop 159.4, Prop 159.5, Prop 159.6 (failing line), Thm 159.7, Thm 159.8 (form): PROVED.
- Computation §4: exact for k ≤ 10. The growth rates are observations.
- P159-TT: OPEN (sufficient for OBL-155). OBL-155: OPEN (equivalent to witnessed GS existence).
- No complete chain to P != NP. P != NP is NOT claimed.

COMBINATIONS: T158-Thm158.3+T157-L157.5 -> RESULT (Thm 159.1 accepting-input bound); T155-C2+T156-C1'(b)+Thm159.3 -> RESULT (OBL-155 ⇔ witnessed GS); T155-B1+Prop159.5 -> RESULT (rank ≤ space at t-cut, coefficient map = computation); T155-D1+T159-anf -> RESULT (polynomial generators do not compress time); T157-Thm157.1+T140-ORQ+Thm159.7 -> RESULT (compact route needs a super-polynomial certification rule; consistent with closing contradiction); T158-L158.2+T155-D(TQBF) -> RESULT (non-relativising ingredient = locality; T158 relativisation remark corrected); P159-TT -> NOT_EXAMINED beyond failing line Prop 159.6
