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
| 4 | **Soundness forces non-full gates.** The affine hull of the graph of AND, {(a,b,ab)}, is all of F₂³ (dimension 3, computed). Any leaf relation that is affine and contains a **full** AND step says nothing about its output. So R is informative only where certified exclusions (§9) make the gate non-full. The whole content of the construction is in the exclusions (owner §6). | PROVED |
| 5 | **The two extremes are existing results.** (a) The run is deterministic from one start, so the exact relation on reachable configurations is a single point pair per interval. It is trivially affine, but the decoder is then a circuit for the configuration at time t, i.e. **Meyer's tableau-circuit argument (EXCLUSION-LEDGER, after H)**. (b) On all configurations, u ↦ M^{b−a}(u) is nonlinear, and by (4) its affine hull is trivial. | PROVED; (a) maps to an EXISTING result, not new |
| 6 | **The only new intermediate object** is a family of certified affine subspaces V_t ∋ conf_t such that the step map restricted to V_t is affine into V_{t+1}, with dim V_t ≤ d and a decoder of size s. This is an **affine invariant of the run** (Karr-type), certified by §9 exclusions. P = NP can at most help **find** it (search; 256.16 applies). The existence of a small V_t on the diagonal is the open part. | OPEN |

- **Universality, precisely located.** Under P = NP, the predicate "there is a decoder of size s whose affine family passes the universal local check" is Σ₂ in poly(s, d, n). Under P = NP it is in P, so it is decidable in time poly(s, d, n)^a. That is a uniform **search** for V_t, not existence. By 256.16, a contradiction must come from the existence side, i.e. from D_U's diagonal against the machine that performs this search (T254 §4, 183.60). OPEN.
- **P ≠ NP is NOT established.**

COMBINATIONS (§10):
- (3) × (6): require dim V_t ≤ 2^{o(n²)} and space S unbounded. A Karr invariant can be much smaller than the configuration: it fixes all but d coordinates by certified exclusions. Test this on M_k = the search machine of the universality paragraph. Its own run is the diagonal instance.
- (1) × (6): sharing = the same V_t for many t. Periodicity of the clock counter (bit i flips every 2^i steps) gives affine counter updates with full carry gates only at the carry boundary. Measure how many full gates the counter needs per 2^i block. This is a first concrete computation of B_Definitions on the clock part of D_U.
