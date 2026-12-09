# T187 — Escalating graphs, unbounded time and finite decision stabilisation (2026-11-30)

Owner research order "Escalating Graphs, Unbounded Time and Finite Decision Stabilisation". Worked by Claude (Opus 5.5), fail-fast. Recorded separately; manuscript v0.92 is unchanged; 40A is not reopened.

Sources reviewed:
- `theory/oracle-elimination/EGC-001-SIMULATION.md`: escalating graph transducer model and simulation theorem. Director draft, CLAIMED; the argument is re-checked below.
- DragonFruitMe `src/dragonfruitme/extract.py` (installed copy, 575 lines). It is a field-extraction escalation recipe → structured → label → render → agent, with validation per stage and compilation of costly hits into recipes. It is a software cache/escalation pattern, not a computation model for D_U. Its mathematical content is guess → validate → compile → reuse, i.e. the Σ-type certificate pattern below.
- T155 B3 / Lemma C1, T163 (checkpoint certificates), T128 F13, T186 Lemma K.

Evidence: `checks/T187/subst.py`, output in `subst.out` (exact brute force).

## 1. Semantics (EGC-001 A, adopted)

- G_t is a bit string of length S_graph. It contains nodes, edges, labels, local memories, the event queue and the scheduler state.
- Global time t ∈ N is the event index.
- A component's lifetime [s_v, e_v) is the interval between its creation and freeze events.
- Frozen components are ordinary memory records: persistent, readable, never written again.
- Work W = Σ event costs, which is distinct from elapsed time and from S_graph. Σ_t |V_t| = Σ_v (e_v − s_v) (T186 (r)).
- Parallel cascades are sequentialised with O(W) events.

**Simulation (EGC-001 B, re-checked, PROVED elementary).** If each event touches O(1) records of O(log S_graph) bits, a deterministic RAM simulates the graph in O(W) word operations and O(S_graph) space. Honest accounting of aggregation events is required, as EGC-001 states.

**Consequence.** An escalating graph that decides D_U with W, S_graph = 2^{o(n²)} and explicit (uniform, deterministic) rules would give D_U ∈ DTIME(2^{o(n²)}). That is impossible unconditionally. Expansion, contraction, reordering, reconnection and reuse cannot change this, because they are memory operations inside the simulation.

## 2. Transformation laws (PROVED; exact check)

Three preservation levels for substituting a component X by Y at terminals ∂:
- (B) Boundary-preserving: equal projected relations R_X = R_Y on ∂. This is a **congruence**: the result is equal in every context, by the projection R_{ctx ∘ X} = R_ctx ∘ R_X.
- (S) Satisfiability-preserving: X and Y are both satisfiable. **Not a congruence.**
  - Counterexample (exact): the diamond K4−e, with relation I on its two degree-2 vertices, versus two isolated terminals, with relation J. Both are colourable.
  - With the context edge a–b, the first becomes UNSAT and the second SAT.
- (A) Acceptance-preserving only: this is relative to the whole context. Substitution is sound only together with a proof that the context cannot distinguish X from Y. In general that means (B) on the relevant boundary, or a global argument.

Further laws:
- Reconnection preserves semantics only when it is a (B)-substitution.
- Basis transformations preserve the value and transfer the coupling to the vertex tensors (T186 §1).
- Algebraic self-completion is exact elimination of reconstructible components (T138 (p.8): bridges and 2-edge cuts).
- Boundary relations for k terminals number 2^{(3^k+3)/6} (T185 (q)).

## 3. Decision stabilisation (PROVED)

- For deterministic D_U, the decision is fixed at clock T_2. The graph may keep growing afterwards; this is irrelevant to D.
- A finite certificate that D stays at d from stage τ onwards, which is non-circular, consists of:
  - (C0) the stage configuration z_τ = F^τ(z_0(x));
  - (C1) an inductive invariant Inv with Inv(z_τ);
  - (C2) ∀z: Inv(z) → Inv(F z);
  - (C3) ∀z: Inv(z) → (clock(z) ≥ T_2 → h(z) = d).
- Without (C0) the certificate is circular: it merely asserts the decision.
- (C0) costs τ steps, so τ must be 2^{o(n²)}. The rest of the computation (T_2 − τ steps) must then be covered by Inv alone.

**Theorem 187.1 (conditional route, PROVED).** Assume P = NP. Suppose for every x there are τ ≤ 2^{o(n²)} and Inv of size 2^{o(n²)} with (C1)–(C3), over configurations of size S = 2^{o(n²)}. Then D_U ∈ Σ_2 TIME(2^{o(n²)}):
- ∃ Inv;
- ∀z checking (C2) and (C3);
- (C0)/(C1) deterministic.

By padding, Σ_2 TIME(t) ⊆ DTIME(t^{c}), so D_U ∈ DTIME(2^{o(n²)}), a contradiction.
- The unknown exponent c is harmless here because (2^{o(n²)})^c = 2^{o(n²)}.
- T128 F13 applies only to fixed polynomial targets and to non-constant alternation depth.

**Remaining gap (precise).** Unconditional existence of such Inv, i.e. D_U ∈ Σ_2 TIME(2^{o(n²)}) via inductive certificates.
- This is T155 Lemma C1 (Σ_3: ∃u ∀j ∃v with |u| = 2^{O(n)}) in invariant form, i.e. OBL-Ω.
- The explicit checkpoint route reaches 2^{O(n)} per level only with depth n² = log T_2 (T155 B3). Constant depth k costs T_2^{1/k} = 2^{Θ(n²)} (T163).
- With non-constant depth the collapse exponents compound. This is the known barrier, not a new one.
- Status: OPEN. No contradiction.

## 4. Cost accounting (owner §9)

For every explicitly specified escalation cycle (expansion → validation → compilation → contraction → reorganisation → reuse), T_total = Θ(W + S_graph) up to polynomial factors (§1). This total is ≥ 2^{Ω(n²)} infinitely often on D_U, unconditionally.

Only the existential certificate of §3, found by search under P = NP, falls below that, and its existence is the open gap. Jumps over time segments are fast-forwarding (T186 (r)), which is covered by the same bound.

## 5. Three clocks

- The law depth = log_{T_1} T_3 = n² = log T_2 (T155 B3) is the derived relation between the clocks.
- Frozen-process reuse equals checkpoint reuse within that recursion.
- No further correspondence was derived.

## 6. Verdict

The central question has two answers:
- No, for every explicitly computable mechanism (unconditional, §1 and §4).
- Under P = NP: yes, if and only if small inductive certificates exist (Theorem 187.1). That is OBL-Ω / T155 C1, which remains OPEN.

No contradiction; P ≠ NP not claimed. **TERMINATE**, return to OBL-Ω.

> Review note (2026-11-30): see T189 §6 for the independent review and accepted corrections.
