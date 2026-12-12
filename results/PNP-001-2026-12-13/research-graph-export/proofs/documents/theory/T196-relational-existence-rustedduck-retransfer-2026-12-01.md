# T196 — Relational existence and computational independence: transfer back from RustedDuck (2026-12-01)

**Naming.** The owner asked for "T195", but T195 was already taken: T195 (access problems / witness classes, reviewed) is closed as it stands. This synthesis is therefore T196.

**Scope.** D_U, Ω and the three clocks are unchanged. There is no certificate obligation, no OBL-Ω requirement, no lower-bound campaign and no treewidth or tensor-rank restriction. 40A is untouched; manuscript v0.92 is unchanged.

**Source base (read-only).**
- RustedDuck: commit 97dbda35467c7eff4f5ce959c8409338acf2766d, shallow-cloned into the scratchpad; /root/RustedDuck was not touched. 55 .rs files, 23.5k lines. Module headers and the code of the relevant kernels were read.
- pgrust: cloned (6950 .rs files) but only checked for presence. Its mathematical content is not reviewed here (NOT REVIEWED).

Worked by Claude (Opus 5.5).

Status labels:
- **ID** = proved identity;
- **IMPL** = implemented in RustedDuck (file given);
- **REF** = reference check in code (exact, bounded);
- **OPEN**.

## 1. What from PNP-001 is implemented in RustedDuck (IMPL)

Common principle: Q(D) = Q̂(V(D)). Every kernel computes a COUNT / existence value over a factor graph (an FAQ over the semiring N, with a Boolean channel) from a smaller exact representation V. Every kernel is exact, bounded by a work budget, and declines (returns None, with the general planner as fallback) when it fails.

| Mechanism (owner's term) | File | Mathematical core | PNP origin (CONCEPT.md) |
|---|---|---|---|
| Algebraic variable elimination / private marginalisation | reduce.rs | Σ over private variables before join (InsideOut) | T38, 17584 |
| Acyclic message passing | forest.rs | Yannakakis/FAQ on forest incidence graphs | T25 |
| Bounded-width bucket DP | bounded_width.rs | elimination bag as a sufficient certificate | 17584 |
| Separator conditioning | separator.rs | cutset conditioning to an acyclic residual graph | T25 |
| Functional substitution | substitution.rs, prism.rs | D→v certified from the support; restrict to v = f(D) | 18289 |
| Structure/segment compression (incidence blocks) | normalize.rs | equal incident-factor sets become a compound coordinate; the cycle rank decreases | 17924 |
| Exact semantic quotient / primitive-ray contraction | quotient.rs | GCD-normalised profiles; proportional ⇒ one ray | 18353, T38 |
| Observational rank quotient | basis.rs, multiway.rs | sparse exact A = UV; rank factorisation | T38 |
| Recursive observational tensor reduction | tensor.rs | exact integer tensor train, only if it is smaller | 17584 |
| Reachable group support projection / residual fibres | multiway.rs (ReachablePlan, l. 133–226) | certified linear relation on the reachable observation vectors M_s of a batch | T38 |
| Affine compression | affine.rs, CONCEPT l. 261/288 | exact affine hull; closure under affine index maps; fibrewise SUM | 17919 |
| Composition algebra | composition.rs | M^t via squaring: O(d³ log t) on an explicit d×d operator | T183/T186 |
| Krylov reduction | observable.rs | first exact dependence M^r b = Σ c_j M^j b, then polynomial powering mod the recurrence | T186 (Lemma K) |
| Reuse of equivalent states | memo.rs | canonical normal form ⇒ weight-preserving bijection | — |
| Boolean existence projection | join.rs l. 227–261, sql.rs l. 85 | SEMI/ANTI: duplicates collapse to count = 1; existence channel separate from the N channel | 18311, 18315 |
| Adaptive selection | representation.rs, transform.rs, optimizer.rs | choose an exact representation by encoded bytes / admissible plan | T38/T66 cost distinction |
| IVM / versioning | storage/incremental.rs, journal.rs | delta checkpoints without recompression | — |

All kernels are **oracle-free algorithms with costs polynomial in explicit sizes** (number of rows, domain d, rank r, bag width). The decisive cost parameter is always the size of the **explicit** representation.

## 2. New combinations, stated exactly

**2.1 Composition algebra + Krylov + Lemma K = closed explicit observation route (ID; both worlds).**
- composition.rs reaches poly(log B) in time, but only at d³ in the domain. observable.rs reduces d to the Krylov rank r. These are exactly the two halves of the poly(B,S) / poly(log B,S) gap: RustedDuck pays log B for time and d (or r) for the state.
- For D_U: every exact linear or Boolean-functional observation representation (quotient, rank quotient, ray contraction, memo classes, incidence blocks, tensor train, affine hull) yields a sequence a_t = ⟨ℓ, M^t b⟩ whose linear complexity is ≤ its dimension.
- T186 Lemma K, corrected in T189 §6.1, gives: for every time-constructible ℓ = 2^{o(n²)}, the dimension exceeds ℓ infinitely often.
- So **every combination of the IMPL kernels that produces an explicit finite linear or functional quotient for D_U's acceptance observable has dimension > 2^{o(n²)} infinitely often.** This is world-independent; P = NP does not change dimensions.
- The new part is only the formulation for the whole kernel family. Lemma K itself is not new.

**2.2 Boolean/N channel separation and provenance semirings (ID).**
- N[X] → N → B (n ↦ [n ≠ 0]) and N → F_3 are homomorphisms. Query evaluation commutes with semiring homomorphisms (Green–Karvounarakis–Tannen).
- F_3 → B is not a homomorphism (T195 §6.1). RustedDuck's separation of the Boolean support channel from the numerical channel is therefore mathematically necessary, not just an implementation choice (owner, correct).
- For D_U the run is deterministic, so #accepting runs ∈ {0,1}. All channels (B, N, F_3 for counts < 3) coincide. A count channel gives no extra information about D_U.

**2.3 View determinacy and the cost of availability (ID).**
- V determines Q iff V(D) = V(D') ⇒ Q(D) = Q(D'). For D(x) the trivial view V = Q already determines; information-theoretically 1 bit suffices.
- Determinacy is an **information** property. Its **availability** costs cost(x ↦ V(D(x))) + cost(Q̂).
- If both are oracle-free, their sum is ≥ 2^{n²}/polylog infinitely often (hierarchy, T191 4/6), whatever V is. If both are fixed-level Σ_k procedures of size 2^{o(n²)}, that is (B) (T190 Thm 190.2).
- So Information ≠ Representation ≠ Availability is confirmed: the difficulty of D_U sits entirely in availability, none of it in information or representation.

**2.4 Certain answers / query completeness for partially available states (ID).**
- A partial tableau up to time t < B, together with the transition constraints as tgds, has exactly one completion, since the run is deterministic. The certain answer is the actual answer.
- Computing it is chasing the tgds, which takes B − t chase steps. Under P = NP, certain answers for fixed constraints are polynomial in the **chased instance**, whose size is ≥ B − t.
- Without the constraints, the partial state is not Q-complete. By T191 item 3 there are machines that accept at exactly step B.
- So "incomplete but already decision-relevant" holds only once the run has halted (absorbing state, T195 §6.1).

**2.5 Temporal relations, coalescing and the three runners (ID).**
- Lemma: a deterministic run that halts at time T passes through T pairwise distinct configurations; a repetition would give a cycle and the run would not halt.
- So every change-based (coalesced, valid-time) representation of the run has ≥ T change events. Interval coalescing compresses S·T down to Θ(T), not below.
- Bitemporal versions (MVCC, journal) store the same events.
- Under the three runners, any process with its own interval [s_i, e_i) that follows the run must cover its ≥ B events, or skip them with a jump operator. Such a jump operator is the composition of 2.1 (explicit, closed) or of 2.6 (implicit).

**2.6 Symbolic execution + exact minimisation (T192 W4) (ID under P = NP).**
- "Recursive symbolic execution" over the step circuit with C_{i+1} = Min(C_i ∘ C_i) is the only combination that works on the **rules** (poly(n) size) rather than on the data.
- Under P = NP, MinCircuit is in P. By T192 §5(b), max(s_max, S) exceeds every bound 2^{o(n²)} infinitely often. So this is closed in the P = NP world. Unconditionally it is (B) with k = 2.

**2.7 IVM (ID).**
- Each tableau delta (one step) costs ≥ 1, and higher-order IVM still needs ≥ 1 per update. There are B updates.
- Batched updates of exponentially many steps are 2.1 or 2.6.

**2.8 Descriptive complexity (Fagin, Immerman–Vardi, Datalog) (ID).**
- D_U(x) ⟺ A_x ⊨ Φ for a fixed ∃SO sentence Φ (or one with a fixed SO alternation prefix) and a structure A_x of size 2^{o(n²)}, constructible uniformly from x. By padded Fagin this is equivalent to D_U ∈ Σ_kTIME(2^{o(n²)}), which is (B).
- Under P = NP, ∃SO = FO(LFP) on ordered structures. This changes the logic, not the size of A_x.
- Pre^* is a Datalog program; its fixpoint needs B stages on Ω.

**2.9 Chandra–Merlin / CQ minimisation (ID).**
- The Cook–Levin tableau of D_U is a Boolean CQ of size 2^{Θ(n²)} (with constants from x).
- Core minimisation (NP-hard, in P under P = NP) costs poly(explicit CQ size) ≥ 2^{Θ(n²)}. The succinct CQ (poly(n) generator) would require succinct minimisation; P = NP does not supply that (succinct problems lie a level higher).

**2.10 Adaptive selection (ID).**
- Choosing between closed routes per n could in principle combine failure sets that do not overlap. But the adaptive planner is itself one oracle-free algorithm, so the hierarchy applies to it directly: it fails infinitely often.
- With A as a black-box subroutine it is a black-box route, equivalent to (B).

## 3. Consequences under P = NP (integrating T190–T194)

| P = NP operation | Input needed | Combined with RustedDuck | Result for D_U |
|---|---|---|---|
| Search-to-decision, preimages (T194 R1, R9) | explicit predicate | finds witnesses for kernel certificates (separators, bags, functional dependencies) in poly | plan optimisation is free in poly(explicit size); size ≥ 2^{Θ(n²)} remains |
| MinCircuit / MCSP (R7) | explicit circuit | 2.6 | closed in the P = NP world (T192 §5b) |
| CQ minimisation (Chandra–Merlin) | explicit CQ | 2.9 | no gain |
| Fixed PH predicates (T190 L190.1) | instance of size t | any kernel combination with constant nesting | = (B) (T190 Thm 190.2, T195 §6.4 with uniform bounds) |
| Minimal equivalent representations (R5/R6) | explicit component | quotient.rs/basis.rs/memo.rs become *optimal* rather than heuristic | optimal explicit quotient dimension still > 2^{o(n²)} infinitely often (2.1) |

**Which consequences come from the SAT algorithm itself and which are additional assumptions:**
- Everything in this table follows from P = NP alone (T194 R1–R12 after the review corrections in T194 §5).
- Additional, unproven assumptions would be: succinct minimisation, efficient succinct reachability, FP = #P (exact counts in the N channel), P = PSPACE (unbounded alternation, T195 W3). None of these is assumed.

## 4. Which computations can be dropped (ID / IMPL)

**Can be dropped exactly** (cost then charged in explicit sizes):
- materialising joins (reduce, forest, bounded_width);
- private dimensions (reduce);
- duplicates in the existence channel (join.rs);
- proportional profiles (quotient);
- linearly dependent observations (basis, Krylov);
- powering a known explicit operator, down to log t (composition);
- redundant histories: (B)-substitution and memo classes.

**Cannot be dropped for D_U:**
- the ≥ B distinct configurations (2.5);
- explicit quotient dimension > 2^{o(n²)} infinitely often (2.1);
- availability cost of the view (2.3).

## 5. Effect on D_U and the three clocks

- T1 = 2^{Cn} (kernel work budgets, explicit d at polynomial scale) is irrelevant to the decision.
- T2 = B: all explicit RustedDuck routes pay either B (events, IVM, chase, Datalog stages) or the explicit quotient dimension > 2^{o(n²)} infinitely often (composition / Krylov). P = NP leaves both unchanged.
- T3 = 2^{n³} is unaffected.
- **Subdiagonal decision through a combination of the IMPL kernels: NOT POSSIBLE without an oracle (hierarchy). With A as a black box it is (B).**

## 6. Open assumptions that actually remain

- **(B):** D_U ∈ Σ_kTIME(2^{o(n²)}), proved non-relativisingly (T190).
- The T195 condition D_U ∈ DSPACE(2^{o(n²)}), for unbounded alternation (no campaign; recorded only).
- Whether syntactic algebraic manipulation of the step circuit (symbolic.rs-style, arithmetisation) goes beyond black box: it relativises in no obvious sense, but it presumably algebrises. NOT PROVED. The claim that combining relativising methods yields a non-relativising one is **not** made.

## 7. Approaches that demonstrably do not work (fail fast)

- Every explicit linear or functional quotient or observation route (2.1, Lemma K, in both worlds).
- Temporal coalescing / IVM / chase below B (2.5, 2.7, 2.4).
- CQ core minimisation on the explicit tableau (2.9).
- Symbolic squaring + MinCircuit in the P = NP world (2.6, T192).
- Count channel instead of existence channel (2.2).
- Adaptive selection between closed routes (2.10).

**Verdict:** the transfer back is documented (§1) and the combinations are examined (§2). No combination yields a subdiagonal decision. All of them reduce to Lemma K, to the hierarchy or to (B). OPEN; no contradiction; P ≠ NP not claimed.

## 8. Owner questions (2026-12-01): budget overrun, relational coarsening, necessary information

**8.1 Where OBL-Ω first exceeds the subdiagonal budget.**
- In T155 Lemma C1 / OBL-155, every operation costs 2^{O(n)} (T155 cost table), *given* the existence of u_x. No operation of the certificate itself exceeds the budget.
- The overrun happens when u_x is obtained by the only known route, coordinate coarsening of the exact invariant (T180 Remark 180.2): P̂_t(z) = [z|_{S_t} = z*_t|_{S_t}]. Then u_x consists of the trace values on ⋃_t {t}×S_t. Their number is Σ_t k*_t with k*_t = τ(H_t), and that is ≥ 2^{n²}/poly sensitive wires (T183 Lemma 183.10).
- This overrun is a property of the method (explicit coordinate supports), not a necessity (T190 §2 classification).
- Necessary is only: (i) without an oracle, ≥ 2^{n²}/polylog operations (hierarchy, T191 4/6); (ii) in the P = NP world, no fixed-level procedure of size 2^{o(n²)} exists (T190 Thm 190.2). Neither statement singles out a particular equation.

**8.2 Relational coarsening (gap in T180, "Not covered").**
- Reason for the gap: T180 verified the owner's coordinate derivation and recorded the relational case only as a limitation. No later T took it up.
- What existing results give:
  - (a) *Congruence coarsenings* (functional quotients, boundary-relation classes, Myhill–Nerode type). These are exactly quotient.rs, basis.rs, memo.rs, normalize.rs and (B)-substitution. They are covered by T196 §2.1: Lemma K forces dimension > 2^{o(n²)} infinitely often. They also reduce nothing on the tableau (T188 (6)).
  - (b) *General relational over-approximations* (inductive superset P̂_t ⊇ P_t, abstract transitions nondeterministic). Lemma K does not apply, because the Boolean semiring is not a field. Instead: an explicit sound abstraction with d abstract states decides through Boolean matrix powering in poly(d)·log B. If its construction costs poly(d) without an oracle, or poly(d) with fixed-level Σ_k search under P = NP, then d ≥ 2^{Ω(n²)} infinitely often (hierarchy). This is derived from existing results; no new proof obligation is introduced.
  - (c) Existence of a small relational coarsening *without* cheap construction is an inductive invariant (T189), i.e. (B) in black-box form. OPEN. It is not set up as a new obligation.

**8.3 Necessary vs representation-dependent information.**
- **Necessary:**
  - (i, x), the essential input bits; the pad is irrelevant.
  - B to full precision, n² bits (T191 item 3).
  - D_U's fixed rule.
  - The output: 1 bit (view determinacy, §2.3).
  - In total O(n²) bits of information. On top of that comes necessary *availability cost*: the hierarchy bound for oracle-free procedures, and the failure of every fixed-level route under P = NP.
- **Representation- and history-dependent:**
  - the tableau / trace;
  - time layers;
  - interface tuples (T188 (1b));
  - explicit boundary tables (T185 (q));
  - supports S_t and transversals (T180, 183.10);
  - 1 bit of entropy per block (T190 §6);
  - ≥ B change events (T196 §2.5);
  - quotient dimensions (T196 §2.1);
  - the escalation history and materialisation of Ω (T191).
  
  These bounds bind only explicit methods.

## 9. Independent review (Codex, 2026-12-01) and corrections

Source: scratchpad `codex-review-T196.out`. §8 was not part of that review; a separate review was requested.

**CONFIRMED:**
- §1 (source mapping; multiway.rs is src/database/factorized_join/symbolic/multiway.rs);
- §2.2, §2.3;
- §2.8 (with uniform construction and bounds);
- §2.10 (scope: uniform oracle-free planner; the black-box equivalence needs T190's fixed oracle and uniform bounds).

**§2.1, REFUTED as worded, corrected.**
- The term "Boolean-functional quotient" was too broad.
- Valid statement (elementary, PROVED): let the quotient be a **congruence**, i.e. classes c with an induced *deterministic* map f on classes and an observation h that is constant on classes. Then a_t = e_{[z0]}ᵀ P_f^t h with the 0/1 matrix P_f, a linear realisation of dimension d over every field. Hence L(x) ≤ d.
- Corrected Lemma K (T189 §6.1) bounds L(x) itself: L(x) > ℓ infinitely often, without any construction condition. Therefore d > ℓ infinitely often for **every** congruence quotient, however it is constructed.
- Non-congruences (nondeterministic abstractions) are not covered by Lemma K; for them see §8.2(b), hierarchy plus construction cost.

**Further corrections:**
- **§2.4 REFUTED, accepted.** Open-world TGDs do not enforce a unique completion. The certain-answer statement needs a closed-world finite tableau or functionality constraints (egds).
- **§2.5 GAP, accepted.** The bound of ≥ T events applies only to representations that record every configuration event.
- **§2.6, §2.7, §2.9 GAP, accepted:**
  - "only rules-level combination" is withdrawn;
  - "every batched variant reduces to 2.1/2.6" is withdrawn;
  - for 2.9, minimisation costs poly(explicit size), but no lower bound on that size for this query is proved.
- **§3–§5, §7 downgraded.** The conclusion "no oracle-free subdiagonal decider" follows directly from the hierarchy; that is the valid core. The mechanism-specific reasons hold only within the scopes given above. The dichotomy "B events or Lemma K dimension" is withdrawn.

## 10. Review of §8 and of the §2.1 correction (Codex, 2026-12-01)

Source: scratchpad `codex-review-T196b.out`.

**CONFIRMED:**
- 8.1: verifier cost in C1; the overrun located at the coordinate supports; the hierarchy statement and the P = NP statement;
- 8.2(a): the congruence core;
- 8.2(b), conditional as stated;
- 8.3: the O(n²) information accounting;
- the §9 correction of §2.1.

**Corrections accepted:**
- **8.1 GAP.** Replace "the only known route" by "the coordinate route of T180". The overrun is specific to that method.
- **8.2(a) GAP.** Replace "exactly these RustedDuck mechanisms" by "these mechanisms, insofar as they produce congruence quotients". "Reduce nothing on the tableau" applies only to the laws listed in T188 (6).
- **8.2(c) GAP.** Existence of a small inductive invariant does not by itself give fixed-level Σ_k membership. Equivalence to (B) additionally needs uniform size and bounded verification cost (T189).
- **8.3 REFUTED as a blanket statement.** The bound "congruence-quotient dimension > 2^{o(n²)} infinitely often" (§2.1/§9) is **not** representation-dependent. It holds for every congruence quotient, however it is constructed, and therefore belongs to the necessary side. Remove it from the representation-dependent list. The event bound (§2.5) holds only for representations that record every event.
