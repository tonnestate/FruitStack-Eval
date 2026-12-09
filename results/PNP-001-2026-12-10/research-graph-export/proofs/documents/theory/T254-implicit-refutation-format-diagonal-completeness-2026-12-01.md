# T254 — Implicit refutation format for D_U: soundness with extension, exact Σ₂ collapse exponent, diagonal completeness, construction attempts (2026-12-01)

**Source.** Owner mission "Final Proof Construction through Decision-Preserving Graph Transformation and Implicit Algebraic Proofs" (2026-12-01).
**Worked by** Claude (Opus 5.5).
**Files re-read for this note:** T183 §31–§32 (l.568–606), §37 (l.716–742), §43 (l.859–885); T117 (grep of statements); T128 (grep of statements); T186 §3–§6; T196 §8–§10.
**Literature at abstract level only (full texts NOT REVIEWED):** Krajíček, "Implicit proofs", JSL 69(2) 2004; Wang, "Implicit Resolution", arXiv 1308.5608.

## 1. Setting

- D_U(⟨i,y⟩) = 1 iff M_i does not accept ⟨i,y⟩ within τ(n) = n·2^{n²} of its own steps.
- Φ_x is the succinct CNF "M_i accepts x within τ". It has variables for the cells (t, p, symbol/state) and address length b = O(n²).
- A_x(r, ℓ) is a poly(n)-size circuit: "literal ℓ occurs in axiom clause r of Φ_x". The axioms have constant width.
- D_U(x) = 1 ⇔ Φ_x is unsatisfiable. This follows from the definitions.

## 2. Format and soundness (PROVED)

**Certificate.** Circuits C(i, ℓ) (clause membership) and R(i) = (rule, p, q, z, r, u, v). Addresses i ∈ {0,1}^{b'}, ordered as integers.

**Extension variables.** Extension variables are named e_i ("ext:i") in a namespace disjoint from Φ_x's variables. A definition at address i introduces e_i ↔ (u ∧ v), where u and v are literals over original variables or over e_{i'} with i' < i.

**Universal check V(x, C, R, i, j, ℓ).** The ∀ block is over (i, j, ℓ):
- (A) Axiom: C(i, ℓ) = A_x(r, ℓ).
- (Res) Resolution:
  - C(i, ℓ) = (C(p, ℓ) ∧ ℓ ≠ z) ∨ (C(q, ℓ) ∧ ℓ ≠ ¬z);
  - C(p, z) = C(q, ¬z) = 1;
  - p, q < i.
- (Def) Definition: i is one of the three defining clauses (¬e_i ∨ u), (¬e_i ∨ v), (e_i ∨ ¬u ∨ ¬v), with C(i, ·) equal to exactly that clause. u and v refer only to variables of rank < i.
- (Fresh) If ℓ ∈ {e_i, ¬e_i} and j < i, then C(j, ℓ) = 0. This is a purely local check on the pair (j, ℓ).
- (End) C(i_f, ℓ) = 0 for all ℓ.

**Theorem 254.1 (soundness).** If ∃(C,R) ∀(i,j,ℓ) V = 1, then Φ_x is unsatisfiable.
- *Proof.* Suppose α satisfies Φ_x. Extend α to all e_i by well-founded recursion on i: α(e_i) := α(u) ∧ α(v). This is well defined because u and v have rank < i.
- Then every (Def) clause is true under the extended α.
- By induction on i, every clause is true:
  - (A) by assumption;
  - (Res) because a resolvent of true clauses is true;
  - (Def) by construction.
  - (Fresh) guarantees that e_i occurs in no clause before its definition, so the recursion never needs a value it has not yet defined.
- So the empty clause (End) would be true, which is a contradiction. ∎

**Cost.** V evaluates C and R O(1) times. The matrix time is Õ(|C| + |R| + n²) on a multitape TM (circuit evaluation in quasi-linear time). The format is ∃∀, i.e. Σ₂.

**Completeness (PROVED, trivial bound).** Every unsatisfiable Φ_x has an explicit resolution refutation (the forward unit propagation of the tableau, O(τ²·poly) clauses). Every explicit refutation is an implicit one. So S_Ω(x) ≤ 2^{O(n²)}.

## 3. Exact collapse exponent c₂(a) (PROVED; one ingredient FROM MEMORY)

- Assume P = NP with SAT ∈ DTIME(m^a).
- Use the quasi-linear Cook–Levin reduction for multitape TMs (Schnorr; Pippenger–Fischer oblivious simulation; FROM MEMORY, NOT REVIEWED). Then NTIME(t) ⊆ DTIME(c·t^{a+δ}) for every δ > 0.
- **Inner ∀:** its complement is NTIME(t), so it is decided in time c·t^{a+δ}.
- **Outer ∃:** the matrix now runs in time c·t^{a+δ}, so the predicate is decided in time c'·t^{(a+δ)²}.
- **c₂(a) = (a+δ)², for any δ > 0.** Without the quasi-linear reduction (reduction size t^r): c₂ = (r·a + δ)².
- **Conclusion.** With B(n) = 2^{εn²} as the complete budget (certificate, addresses, verification), P = NP gives D_U ∈ DTIME(c'·2^{ε·c₂(a)·n²}).
  - The diagonal (clock counted in M's own steps) contradicts this iff ε·c₂(a) < 1 (strict), for large n.

## 4. Weakest completeness condition (derived; matches T183 §32, Lemma 183.45)

- The contradiction needs completeness only at the index k of the collapsed solver M_k, on infinitely many n (T183 §32, PROVED).
- On x_{k,n}, the machine M_i is M_k. M_k halts after L ≤ c'·B^{c₂} steps.
- **Diagonal completeness is therefore exactly this:** the rejecting run of M_k on x_{k,n}, of length L, has an implicit refutation of "M_k accepts" of size ≤ B = L^{1/c₂}.
- **Self-reference (PROVED under P = NP; T183 Lemmas 183.59 and 183.60, re-read).**
  - Take M_k as the search version: it finds (C,R) and checks V before accepting.
  - Then M_k accepts x_{k,n} ⇔ ∃(C,R) of size ≤ B passing V.
  - Soundness forces that no such (C,R) exists.
  - So under P = NP this format, like every uniform sound format with budget 2^{o(n²)} and fixed quantifier depth, is **incomplete on its own diagonal** (183.60 applies verbatim to the implicit-resolution format).
- **Correct reading (T183 §43, corrected owner wording).** Deriving diagonal completeness from P = NP is equivalent to deriving ⊥ from P = NP. The route is **not excluded**; the derivation carries the full difficulty.

## 5. Construction attempts for Step 2, with exact failure points

**(a) Trace refutation.**
- *Construction:* forward unit propagation, with unit clauses [cell(t,p) = σ].
- *Result:* C contains the run of M_k, so |C| ≥ K_lok(run).
- Under P = NP, K_lok(H_{k,n}) > B (183.59, PROVED under P = NP). **This construction provably fails under P = NP.**
- *Scope:* refutations whose clauses determine cell values.

**(b) Semantic refutation through A's correctness.**
- *Step 1:* with A in search-and-check form, "M_k accepts ⇒ some (C,R) passes V" has a short derivation, of size O(1) in A's code plus addressing.
- *Step 2:* the remaining obligation is an implicit refutation of ∃(C,R)∀V(x_{k,n}). That is the self-referential statement G ⇔ ¬Prov_B(G) at the same budget B.
- *Failure point:* a proof of G of size ≤ B would make Prov_B(G) true, which contradicts G. So this decomposition returns the identical obligation. It is not a smaller object.
- *Scope:* refutations that go through A's correctness.

**(c) Ω algebra as shared extension definitions** (Exact-One, F₂/F₃ selectors, affine elimination, forcing, tying, product cancellation, syzygies, inherited equality, recursive substitution).
- Each identity becomes a block of (Def)/(Res) steps with uniform addresses. It can shrink |C| relative to the explicit form.
- Any resulting format is again uniform, sound and of fixed depth. So 183.60 applies, and under P = NP it is incomplete on its own diagonal.
- *Scope:* all format-level compressions.
- They are useful only as part of a derivation that also produces a contradiction with a fact holding under P = NP.

**Status of Step 2: OPEN. Not constructed.** The three failure points are proved within their stated scopes. None of them is an impossibility proof for Step 2 (owner rules 1 and 3).

## 6. Exclusions as counterproof components (mission end clause)

| Exclusion E | Status of E | Needed for P ≠ NP | Status |
|---|---|---|---|
| Lemma K: the linear complexity L(x) of a_t exceeds ℓ infinitely often (T186 §3, T196 §9) | unconditional | P = NP ⇒ L(x) ≤ ℓ on the same inputs | OPEN; no mechanism, since L is a property of F_U and h |
| Diagonal incompleteness of every format (183.60) | under P = NP | some fixed format complete on its diagonal, from P = NP | OPEN (= Step 2) |
| E ⊄ SIZE(2^n/(2n)) (183.75) | under P = NP | P = NP ⇒ E ⊆ SIZE(2^{n}/(2n) − 1) | OPEN |
| Full ANF degree of trace address functions (T253, DEG001) | measured on analogues | — | not an exclusion of C |

Each row needs one implication that is not derived. Existence and non-existence are treated symmetrically here: every row is a candidate contradiction component, none is closed.

## 7. Barrier position (precise)

- **The format relativises.** Oracle queries enter as axiom clauses whose truth V checks by querying the oracle. The Σ₂ collapse relativises too.
- Relative to TQBF, P = NP holds, so diagonal incompleteness holds there as well. **Any proof of Step 2 must use a fact about the unrelativised Φ_x that is false relative to TQBF.**
- Concrete candidates:
  - (i) constant width of all axiom clauses (oracle axioms have width ≥ query length);
  - (ii) local checkability of the tableau through constant-size windows (Arora–Impagliazzo–Vazirani). Whether this relativises depends on the oracle access model (Fortnow, Thm 5.5; research notes).
- Whether a Step-2 argument can use (i) or (ii) essentially is OPEN. Constant arity alone does not escape the barrier; the argument must use it in a step that fails for wide oracle axioms.

## 8. Status (mission §11)

1. Soundness of the implicit transformation: **PROVED** (Thm 254.1, with extension variables).
2. Small description circuits on the diagonal: **OPEN** (§5).
3. Uniform verification in budget: **PROVED** (§2 cost).
4. Conditional deterministic evaluation: **PROVED**, with c₂(a) = (a+δ)² (§3).
5. Contradiction given step 2: **PROVED** (T183 §32).

**P ≠ NP is NOT established.** Step 2 has not been constructed.

COMBINATIONS:
- §7(i) × §5(c): use constant axiom width inside the (Def) blocks. Example: a definition whose correctness proof uses that every axiom touches ≤ w₀ cells. Then test whether the resulting compression on M_k's run contradicts a P = NP consequence such as 183.75.
- Lemma K row × search-version M_k: compute L(x) for x_{k,n} under P = NP. M_k's acceptance sequence is constant after halting, so L is small there. Check whether this low L on the diagonal combines with Lemma K's i.o. lower bound into a contradiction. That needs Lemma K's inputs to include the diagonal inputs.

## 9. Certified affine contraction of (Def) blocks (owner note 2026-12-01; T256 used as a tool)

**Rule (PROVED, all 4 cases checked by truth table).** Take a block e ↔ (a ∧ b). Suppose the proof prefix derives the clause that excludes (α,β). Then the block may be replaced by an affine definition:

| excluded (a,b) | required clause | replacement |
|---|---|---|
| (0,0) | a ∨ b | e ↔ a ⊕ b ⊕ 1 |
| (0,1) | a ∨ ¬b | e ↔ b |
| (1,0) | ¬a ∨ b | e ↔ a |
| (1,1) | ¬a ∨ ¬b | e ↔ 0 |

The three original clauses (¬e∨a, ¬e∨b, ¬a∨¬b∨e) follow from the replacement plus the clause in O(1) resolution/weakening steps. The exclusion must be **derived from the prefix**. Being absent from the computed trace is not enough (owner).

| # | Consequence | Status |
|---|---|---|
| 1 | **Size-neutral per block.** In an ER-type format an AND definition and an affine definition both cost O(1) clauses, so replacing one block saves nothing. A gain can only come from **composition**: affine blocks compose to one affine map over F₂ (T174 column contraction). Its explicit size is ≤ (inputs+1)·outputs, independent of depth. Budget reductions must therefore be measured on composed affine regions, not on block counts. | PROVED (elementary) |
| 2 | **The verification cost depends on the format.** Composed XOR regions are exponentially hard for resolution (Tseitin/Urquhart 1987; Ben-Sasson–Wigderson 2001; FROM MEMORY). They are polynomial in ER/Frege (FROM MEMORY). So B_Verifikation forces a format with parity reasoning, at least ER. Otherwise contraction raises B_total. | Candidate bound (literature from memory) |
| 3 | **For unsatisfiable F every combination is logically excluded** (F ⊨ every clause). So "consequence of the formula" cannot be the criterion either. The criterion is derivability from the **prefix within the budget**. The trivial strategy (refute F, then weaken) makes every block contractible only after the refutation is complete, and gains nothing. So contraction lowers B_total only if the exclusion proofs are cheaper than the refutation and shared. | PROVED (trivial); sharpens the owner's point 1 |
| 4 | **Exclusions are restricted refutations.** P ⊢ (exclusion of (α,β) at v) is equivalent to refuting P ∧ a_v=α ∧ b_v=β. For the run formula of M_k, fixing a cell gives again a run instance with one cell fixed. The joint encoding the owner asks for is therefore a **recursive refutation over restrictions** (a decision-tree shape). Its size depends on the number of distinct restricted sub-instances up to the format's symmetries, not on the number of blocks. | Equivalence: PROVED for resolution; for ER, closure under restriction of input variables (FROM MEMORY). Size: OPEN |
| 5 | **Control test 256.16.** The contraction is a proof transformation and exists without P = NP. P = NP enters only through the **existence of short exclusion proofs**. NP = coNP gives a p-bounded proof system (Cook–Reckhow), but **not necessarily in the T254 format**. This is the same quantifier gap as §4 (diagonal completeness). | PROVED (position) |

- **Status.** The local rule is PROVED. Global compression is OPEN. No budget reduction derived from P = NP exists yet.
- **P ≠ NP is NOT established.**

COMBINATIONS (§9):
- ~~(4) × Q4 × clock~~ **WITHDRAWN (owner, §10.1):** depth ≤ n² does not bound size. Q4 maps a run instance with one cell fixed to a run instance of the same format. If the restricted instance at depth d has a description shorter than the parent's, the recursion has depth ≤ n² and total size Σ_d 2^{o(n²)} = 2^{o(n²)}. That is inside B. Test: does fixing a cell shorten the succinct description (address plus clock), or only the explicit one?
- (4) × T255 row 2: explicit recovery of a segment costs Ω(L). So restrictions must be addressed succinctly, as (t,p) and value, never as a written-out segment.
- (1) × (2): the composed affine regions of a run tableau are the cells whose transition is linear in the neighbours. Measure what fraction of the M_k transition table is affine after the certified exclusions. That gives a concrete bound on B_Definitions.

## 10. Hierarchical affine boundary relations (owner note 2026-12-01; checked)

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | Recursion depth is not recursion size. Two distinct sub-instances per level over n² levels give 2^{n²+1} − 1 nodes. | Correct. My §9 combination ("depth ≤ n², so size 2^{o(n²)}") silently assumed one instance per level. Withdrawn. Sharing of sub-instances is the necessary mechanism. | PROVED; §9 corrected |
| 2 | Affine relations R_{a,b}(u,v): A u + B v = c are closed under composition ∃v. Eliminating inner coordinates is Gaussian elimination. The size is O(d²) bits for d boundary coordinates, the composition costs O(d³) field operations, independent of the interval length. | Correct (projection of an affine subspace is affine). Classical; cf. Karr 1976 (affine relations between program variables; FROM MEMORY). | PROVED; not new |
| 3 | ⌈log₂ T⌉ = O(n²) levels for T = n·2^{n²}. A decoder gives R by interval address. The verifier checks ∀ address: R_left ∘ R_right ⊆ R_parent, leaves ⊇ local steps, root excludes (start, accept). Cost poly(s + d + n) per check, fixed quantifier depth. | Soundness by induction: each R contains the true interval relation, so the root does. Correct. **Condition on d:** with configurations as boundary, d = space S of the simulated run. The check needs poly(d) ≤ B = 2^{o(n²)}, i.e. **S = 2^{o(n²)}**. For D_U with clock n·2^{n²}, the space may reach the time bound. So the time-dyadic decomposition is admissible only for runs of space 2^{o(n²)}. Otherwise one needs 2-D blocks, whose perimeter is ≥ the block side. | PROVED with the space condition; the condition is new here |
| 4 | **Soundness forces non-full gates.** The affine hull of the graph of AND, {(a,b,ab)}, is all of F₂³ (dimension 3, computed). Any leaf relation that is affine and contains a **full** AND step says nothing about its output. ~~So R is informative only where certified exclusions (§9) make the gate non-full.~~ **REFUTED for several gates (owner, §14):** c = ab and d = (1⊕a)b are both full, yet c ⊕ d ⊕ b = 0. Only the single-gate statement holds. | single gate PROVED; joint claim REFUTED |
| 5 | **The two extremes are existing results.** (a) The run is deterministic from one start, so the exact relation on reachable configurations is a single point pair per interval. It is trivially affine, but the decoder is then a circuit for the configuration at time t, i.e. **Meyer's tableau-circuit argument (EXCLUSION-LEDGER, after H)**. (b) On all configurations, u ↦ M^{b−a}(u) is nonlinear, and by (4) its affine hull is trivial. | PROVED; (a) maps to an EXISTING result, not new |
| 6 | **The only new intermediate object** is a family of certified affine subspaces V_t ∋ conf_t such that the step map restricted to V_t is affine into V_{t+1}, with dim V_t ≤ d and a decoder of size s. This is an **affine invariant of the run** (Karr-type), certified by §9 exclusions. P = NP can at most help **find** it (search; 256.16 applies). The existence of a small V_t on the diagonal is the open part. | OPEN |

- **Universality, precisely located.** Under P = NP, the predicate "there is a decoder of size s whose affine family passes the universal local check" is Σ₂ in poly(s, d, n). Under P = NP it is in P, so it is decidable in time poly(s, d, n)^a. That is a uniform **search** for V_t, not existence. By 256.16, a contradiction must come from the existence side, i.e. from D_U's diagonal against the machine that performs this search (T254 §4, 183.60). OPEN.
- **P ≠ NP is NOT established.**

COMBINATIONS (§10):
- (3) × (6): require dim V_t ≤ 2^{o(n²)} and space S unbounded. A Karr invariant can be much smaller than the configuration: it fixes all but d coordinates by certified exclusions. Test this on M_k = the search machine of the universality paragraph. Its own run is the diagonal instance.
- (1) × (6): sharing = the same V_t for many t. Periodicity of the clock counter (bit i flips every 2^i steps) gives affine counter updates with full carry gates only at the carry boundary. Measure how many full gates the counter needs per 2^i block. This is a first concrete computation of B_Definitions on the clock part of D_U.

## 11. Guarded affine blocks with shared definitions (owner note 2026-12-01; checked)

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | A restriction ρ = (t,p,σ) costs O(n²) bits, so L_k = L_0 + O(k n²). Constant propagation shrinks the explicit formula, not the succinct description; the clock is unchanged. So "restriction shortens the clock" is not generally valid. | log T = n² + log n, log p ≤ log T. Correct. Confirms the withdrawal in §10.1. | PROVED |
| 2 | Guarded block R_i: G_i u = h_i, v = A_i u + b_i. Composition: A₂₁ = A₂A₁, b₂₁ = A₂b₁ + b₂, G₂₁ = (G₁; G₂A₁), h₂₁ = (h₁; h₂ − G₂b₁). After elimination, rank ≤ d. | Substitute v into G₂v = h₂. Exact. Soundness needs guard ⊆ the set where the §9 exclusions are certified. | PROVED |
| 3 | k shared definitions (leaf or composition of two earlier ones): storage O(k(d² + n² + log k)), composition O(k d³) field operations; the represented length may be exponential in k. | This is a straight-line program (SLP, grammar compression) over the monoid of guarded affine maps. Correct. Evaluation of matrix products given by SLPs is classical (compressed word problems, Lohrey; FROM MEMORY). | PROVED; mechanism not new as algebra |
| 4 | **Trace barrier, quantitatively (answers the owner's caution).** If u ranges over the **full configuration** (d = configuration size), then the SLP gives the configuration at any time t by O(depth) compositions along one root-leaf path. With an SLP balanced to depth O(log T) and size O(k) (Ganardi–Jeż–Lohrey 2019; FROM MEMORY), this is a **trace decoder** of size and time poly(k, d, n). By **L4 / 183.59** under P = NP: poly(k, d, n) > B on the diagonal, so **k·d ≥ 2^{Ω(n^{3/2})}** (183.59 fixes B = 2^{⌈n^{3/2}⌉}; corrected by the owner in §14; was "2^{Ω(n²)}"). The functional form v = A u + b on all coordinates therefore falls exactly under the trace barrier. | Reduction is direct. The balancing step is from memory; without it, depth ≤ k and the decoder has size poly(k, d, n) anyway (one composition per level), so the conclusion holds. | PROVED (under P = NP, via L4) |
| 5 | **Lower bound on k by factor complexity.** Let w be the run as a word over its elementary guarded blocks, with two blocks identified iff they are the same guarded affine map. An SLP with k rules has at most k·(m − 1) + O(k) distinct factors of length m, since each such factor crosses the split point of some rule. So **k ≥ F_m(w)/m** for every m, where F_m is the number of distinct length-m factors. **Scope (owner, 2026-12-01; see T257 §8):** this bounds only the SLP for the **exact block word**. An SLP over boundary **relations** may identify different factors and different composites that force the same boundary equation. For the number of distinct boundary relations, F_m gives **no** lower bound. | Standard SLP factor counting (Rytter 2003; Charikar et al. 2005; FROM MEMORY), elementary to reprove. | PROVED; bound component |
| 6 | The only escape from (4) is **relational, not functional**: inner coordinates eliminated existentially (§10.2) and never reconstructed. Then the decoder does not output the configuration and L4 does not apply. ~~But by §10.4, a relational leaf containing a full gate is uninformative.~~ (Refuted for joint leaves, §14.) The open object is unchanged: a shared description of certified non-full regions (§10.6) whose boundary dimension is a strict projection of the configuration. | — | OPEN |

- **Transition table of M_k (owner §4):** agreed. The number of distinct rules is constant, their applications number about T. The number of distinct composed regions is the k of (5), and (5) bounds it from below by the run's factor complexity, not by the machine size.
- **L3 relation (owner restriction, §14):** only for a Q1-type linear observation representation with its evaluation premises; not automatically for every repeated map. For k = 1 (one map repeated), the observation sequence is an LRS of order ≤ d + 1, so L3 gives d > 2^{n²/2 − O(log n)} unconditionally on the diagonal. For k ≥ 2, products of several maps are not LRS in general, and L3 does not transfer.
- **P ≠ NP is NOT established.**

COMBINATIONS (§11):
- ~~(4) × (6) × universality~~ **WITHDRAWN (§14):** its "full-gate leaf" branch relied on the refuted §10.4. The search machine of §10 (universality paragraph) must output **relational** certificates. Test whether D_U's diagonal against it forces either full-configuration boundaries (then L4 applies) or a full-gate leaf (then §10.4 applies). If both are forced, the relational route is closed on the diagonal. That would be a new exclusion, so an L-row.
- (5) × clock: the clock counter's run word is the ruler sequence. It has an SLP of size O(log T) = O(n²), via R_{i+1} = R_i · (i+1) · R_i. So the clock part is compressible, and the cost sits entirely in the simulated M_k. Compute F_m for the universal simulation loop: head movements and the alphabet of the simulated machine.

## 12. Addressable affine invariant; final check of the §11 combinations (owner note 2026-12-01)

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | Small dimension ≠ small space: the basis and shift of a d-dimensional subspace of an exponential state space need an addressable description (decoders of size s). | Correct. The cost is s, not d. | PROVED (owner correction) |
| 2 | Clock: b_i(t) = ⌊t/2^i⌋ mod 2; carries total Σ⌊T/2^i⌋ < 2T. The clock part is decoded from the address bits; no unrolling. | Correct. Independent of P = NP. | PROVED; clock closed |
| 3 | Addressable invariant z_p(t,λ) = u(t,p) ⊕ Σ_j v(t,p,j)λ_j, λ′ = H_tλ + b_t. Check F(z_{p−1}, z_p, z_{p+1}) = z_p(t+1, λ′) as a polynomial identity in λ of degree ≤ deg F = O(1), i.e. O(d^{deg F}) coefficients, poly(s,d) per (t,p). | Correct. The identity forces all coefficients of degree ≥ 2 to vanish. So on the invariant every nonlinear rule must be affine (consistent with §10.4). Start: conf_0 ∈ Z_0. End: ∀p, the affine system "cell p is accepting" has no solution λ, solved by elimination. Soundness by induction over t. | PROVED |
| 4 | **Combination §11(4)×(6) — closed in both cases.** (a) If the sequence H_t has a shared description (SLP) of size k, then λ_t, and hence cell(t,p), is decodable in poly(s,k,d,n). That is a trace decoder, so **L4 (183.59)**: poly(s,k,d,n) > B on the diagonal under P = NP. (b) Otherwise the certificate is an inductive invariant, not a trace. The format ∃(decoders) ∀(t,p) [local check] is uniform, sound and has a fixed number of quantifier blocks. So **L2 (183.60, §4) applies directly**: under P = NP its budget exceeds 2^{εn²} on infinitely many diagonal inputs x_{k_V,n} of its own solver. | Both are direct instances of existing bounds. **No new exclusion and no new L-row.** Scope: the diagonal inputs of this format's own solver. A barrier, not an impossibility of T254. | PROVED (under P = NP; instances of L2/L4) |
| 5 | **Combination §11(5) × clock.** Clock closed by (2). Computing F_m for the simulation loop is superseded: by (4b), every fixed addressable-invariant format is incomplete on its own diagonal, whatever F_m is. | — | Closed (superseded) |

**Final state of the T254 main line (owner decision §4).**
- Constructed: the verification architecture (clock, local algebraic check, implicit addressing, affine composition, no space unrolling).
- Open, and the only remaining obligation: under P = NP, the **existence** of a compact decision-preserving certificate on the diagonal machine.
- Every fixed format tried so far (trace, doubling, Ω refutation, addressable affine invariant) meets L2 on its own diagonal. That is T254 §4 / 183.45 again, not a new measure.
- No further missions that restate this obligation.
- **P ≠ NP is NOT established.**

## 13. Pivot parametrisation: nonlinear steps between affine spaces (owner note 2026-12-01; checked)

- **Claim.** Let V_t = u_t + B_tλ with pivot set P_t, (B_t)_{P_t} = I_d. Set λ′ = F(u_t + B_tλ)_{P_{t+1}} ⊕ (u_{t+1})_{P_{t+1}}. Then invariance is ∀t,p,λ: F(u_t + B_tλ)_p = u_{t+1,p} ⊕ B_{t+1,p}λ′. No affine step matrix H_t is needed.
- **Check.** On V_{t+1}, the pivot coordinates determine λ′ uniquely, so λ′ is well defined. Each pivot coordinate is a local function of O(1) cells, each affine in λ. So λ′ is a polynomial map of degree ≤ deg F, and the identity has degree ≤ deg F. The coefficient check costs O(d^{deg F}) per (t,p), plus decoding d pivot addresses. **PROVED.** It strictly generalises §12(3).
- **Position.** The §12(4) dichotomy carries over unchanged.
  - (a) If the polynomial parameter dynamics λ_t has a shared description, the result is a trace decoder, and L4 applies.
  - (b) Otherwise the format ∃(decoders, pivots) ∀(t,p,·) is uniform, sound and of fixed quantifier depth, and L2 (183.60) applies on its own diagonal.
- The existence step remains the only open obligation (T183 §43: not excluded, not derived).
- **P ≠ NP is NOT established.**

## 14. Joint and time-shifted cancellation; affine hull of quadratic blocks (owner note 2026-12-01; checked)

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | c = ab and d = (1⊕a)b are full AND gates with c ⊕ d ⊕ b = 0. Full gates do not force loss of all affine information when several gates are taken together. | Truth table checked. Refutes §10.4 beyond a single gate, and with it the "full-gate leaf" branch of the §11 combination. No L-row had been added (§12). | PROVED; §10.4/§11 corrected |
| 2 | For F(z) = c + Lz + Q·M₂(z) (M₂ = square-free quadratic monomials), aff(graph F) = {(z, c + Lz + Qw)}. Hence ℓᵀQ = 0 ⇔ ℓᵀF is affine (ℓᵀF = ℓᵀ(c + Lz)). | Points 0, e_i and e_i + e_j give M₂-values 0, 0 and e_{ij}, so the hull of (z, M₂(z)) is all of F₂^{n+C(n,2)}. Rank checked for n = 4 (dim 10). Converse from the hull. Information loss is measured by rank Q, not by the number of full gates. This is the T181 §2 cancellation, linear-algebra standard. | PROVED; not new in substance |
| 3 | Time-shifted cancellation: F(a,b) = (a,b,ab), G(a,b,c) = c ⊕ ab, G∘F = 0. aff(graph(G∘F)) ⊆ aff(graph G) ∘ aff(graph F), strictly here: the composed hulls leave the output free. | Checked. The inclusion holds because graph(G∘F) ⊆ graph G ∘ graph F and affine relations are closed under composition. | PROVED |
| 4 | The loss space of separate affine approximation is U = im(L₂Q₁) + im(Q₂), with r_loss = rank(L₂Q₁ \| Q₂). Exact symbolic composition can only lower it. | Substitution. Example: r_loss = 1, exact composite 0. | PROVED |
| 5 | Ledger corrections. L4 gives k·d ≥ B^{1/O(1)} with B = 2^{⌈n^{3/2}⌉} (183.59), i.e. 2^{Ω(n^{3/2})}, not 2^{Ω(n²)}. L3 needs a Q1 linear observation representation. | Applied in §11. | corrected |

- **Rule for the architecture.** Compose symbolically, eliminate, and only then project to affine relations. Premature projection loses the rank-(4) information.
- **What still holds.** §12(4) does not use full gates. Any symbolic-composition format with a fixed number of quantifier blocks is still subject to 183.60 on its own diagonal. That is the known half of the contradiction, not an exclusion of the route.
- **Open.** The degree and representation size of symbolic compositions grow (degree multiplies per level). No P = NP-derived bound places them under the diagonal budget.
- **P ≠ NP is NOT established.**

## 15. Lemma K × search-version diagonal: quantifier alignment (owner note 2026-12-01; checked)

Owner question: is there a proved statement that puts Lemma K's inputs and observation window on the searcher's own diagonal input and gives an upper bound there? Answer: the upper bound exists and is trivial; the lower bound provably does not live there. The §6 row and the §8 combination are closed as a contradiction source (scope below).

**Convention.** a_t = h(F_U^t(z_0(x))) with h the acceptance flag of D_U's run, t ≤ τ₂. Once the simulated M_x halts on x, h is constant (the flag no longer changes, whether or not the clock keeps counting).

**Lemma 254.2 (tail bound; PROVED, unconditional, any field).** If M_x halts on x after t_h steps of D_U, then L(x) ≤ t_h + 1.
- Proof: a_{t+1} = a_t for all t ≥ t_h. So the recurrence a_{s+L} = a_{s+L−1} with L = t_h + 1 holds for every s ≥ 0.
- This corrects the §8 wording "a constant rest does not bound the prefix". The prefix length bounds L, and the prefix length is the halting time.

**Lemma 254.3 (where Lemma K's lower bound lives; PROVED, unconditional).**
- Lemma K's i.o. bound comes from one fixed machine A_g. A_g assumes L ≤ g, simulates 2g steps, runs Berlekamp–Massey and evaluates a_τ.
- A_g is correct on every x with L(x) ≤ g. It runs in time r(g) = O(g² + g·poly(n) + M(g) log τ). For g = 2^{o(n²)} it errs on its own diagonal inputs x*_{A_g}.
- So Lemma K's witness set at level g is contained in {x : A_g(x) ≠ D_U(x)} ⊆ {x : L(x) > g}, realised on x*_{A_g}.
- On those inputs Lemma 254.2 gives g < L(x*_{A_g}) ≤ r(g) + 1. That is compatible: the gap is the Berlekamp–Massey overhead. This is the time hierarchy, as T186 §3 already says.

**Corollary 254.4 (disjointness on the searcher's diagonal; PROVED under P = NP).**
- Let S_V halt within s(n) D_U-steps, s = 2^{o(n²)}. Lemma 254.2 gives L(x*_{S_V}) ≤ s + 1.
- For every g ≥ s + 1, A_g is correct on x*_{S_V}. So x*_{S_V} is outside the Lemma K witness set at every level that could collide with this upper bound.
- More strongly: no correct lower bound L > s + 1 holds on x*_{S_V}, since Lemma 254.2 is a theorem there.
- Status: the row "Lemma K × search-version M_k" is REFUTED as a contradiction component. Scope: the quantity L (any finite field, also Q) on the inputs x*_{S_V}. Other quantities on the same inputs are not affected.

**Pair-alignment rule (derived; applies to every bounds-ledger row).**
- A lower bound obtained from the hierarchy argument through a machine A lives on x*_A.
- An upper bound on the searcher's diagonal lives on x*_{S_V}. A collision needs the two sets to meet at the same level.
- L1 and L3 live on x*_A for the machines in their own proofs: no collision with S_V at matching levels.
- L2 and L4 are stated on x*_{S_V} itself. They are the only ledger rows whose lower bounds share the searcher's inputs, and their missing upper bound is (W) (T257 §3).
- Filter for any further search of the graph: keep only lower bounds proved on x*_{S_V} (or on inputs reducible to it for the same V, ε and k), and record for each which machine's diagonal it lives on.
- **Refinement (owner, 2026-12-01): applicability test, not a name filter.** A result qualifies when its premises provably hold on x*_{S_V} for the same V, budget and ε; a general theorem over a class of machines or inputs qualifies even if it never names S_V. The hierarchy argument alone guarantees witnesses on x*_{A_g}; it does not by itself give transfer or global disjointness of all witness sets. For the relevant threshold g ≥ s+1, Lemma 254.2 decides the question.
- **L2 ≠ L4.** L2 measures a certificate in the fixed format V; L4 measures local decoding of the whole run history. An upper bound on K_lok can give a certificate through the trace checker when format, budget and diagonal match. The converse is OPEN: a short refutation of acceptance need not reconstruct any cell of the history. A search for (W) witnesses must therefore not filter for compressed traces only; derivations that certify non-acceptance directly remain in scope.

**P ≠ NP is NOT established.** (W) is unchanged.
