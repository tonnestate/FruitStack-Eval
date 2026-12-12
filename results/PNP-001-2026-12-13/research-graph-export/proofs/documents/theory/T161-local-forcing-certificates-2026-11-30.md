# T161 - Local Algebraic Forcing Certificates (LFC): soundness, Σ2 form, and the sandwich NE[n³/2] ⊆ LFC ⊆ Σ2E (Opus 5.5, 2026-11-30)

Author: Claude (Opus 5.5), derived personally on the owner's proposal of 2026-11-30 ("Compress only what forces acceptance"). The LFC definition and soundness theorem are the owner's; their verification and the consequences below are Claude's. NOT independently reviewed. No experiments. No claim that P != NP is proved.
Base: T160 (E_x, Thm 160.2, Thm 160.4), T156 (C1′), T155 (B1, C2, D), T124.

## 0. Corrections to T160 (accepted from the owner's review)
- **Prop 160.5:** "any certificate satisfying OBL-160 must use cancellation" is WITHDRAWN.
  - What remains proved: the canonical static certificate has path-count multipliers.
  - A short certificate may instead restrict its support to a forcing subset (§1). No necessity of cancellation is proved.
- **Prop 160.6:** "the exact sum is the computation" is WITHDRAWN as a lower-bound claim.
  - The identity b^T y = Σ_c g_c z*_c − λσ shows only that the value is determined by z* on supp(g). It derives no necessity.
- **Prop 160.9:** "compact DAG-like proofs = OBL-155" is WITHDRAWN as too general.
  - DAG proof lines are true facts on a forcing-closed **subset** S of the light cone, not on the whole cone.
  - Compressing them compresses a partial labelling (§1). This is not shown equivalent to OBL-155.
- **LP exactness (Thm 160.2):** stands.

## 1. Definition and soundness (owner's theorem, verified)
- G_x is the gate-level computation graph of the deterministic machine M on x. It is built from the TEOSC `gadget` gates (AND/NOR) and complement wires (T160 §1).
  - Each gate has fan-in ≤ 2.
  - Each gate has an address of length O(n³).
  - pred(g) and the gate type are computed from (x, g) in time poly(m).
- A labelling is L: V(G_x) → {0, 1, *}, given by a circuit C_L.

**LocalForcing(C_L, x, g)** holds iff one of the following:
- L(g) = *; or
- g is an input/constant gate and L(g) equals its fixed value; or
- g is internal and, for every completion a ∈ {0,1}^{pred(g)} of L|pred(g) (labelled predecessors fixed, * predecessors free), f_g(a) = L(g).

**Theorem 161.1 (soundness; PROVED, owner's proof verified).**
- Statement: if LocalForcing holds at every g, then L(g) = val_x(g) at every labelled g.
- Proof: induction along the topological order of G_x.
  - The order is fixed by x, not by L, so there is no adversarial order.
  - The true predecessor values are a completion of L|pred(g), because labelled predecessors are correct by induction.
- Consequence: no Farkas coefficients, no multiplicities and no global sums are needed.
- Single-valuedness is automatic: L is a function, and every label is true.

**Theorem 161.2 (Σ2 form and resources; PROVED).**
- x ∈ D ⇔ ∃C_L ∀g [LocalForcing(C_L, x, g) ∧ (g = halt-accept ⇒ L(g) = 1)], provided accepted x have such C_L.
- Resources:
  - |C_L| ≤ 2^{O(n)};
  - |g| = O(n³);
  - per-g check: one evaluation of C_L at g and at ≤ 2 predecessors, plus ≤ 4 completions, i.e. time poly(m)·|C_L| = 2^{O(n)}.
- Soundness holds for every C_L, so rejected x have none.
- Pad to M = 2^n: Σ2^P. Under P = NP this gives D ∈ E, contradicting D ∉ DTIME(2^{n²}).
- **Obligation OBL-161:** some D ∈ DTIME(2^{n³}) \ DTIME(2^{n²}) has, for every accepted x, an LFC circuit of size 2^{O(n)}. Then OBL-161 ⇒ P ≠ NP.

## 2. What partiality buys: existential branching for free
**Theorem 161.3 (sandwich; PROVED in outline, full machine-level write-up outstanding).**
- Definitions:
  - LFC-class = {D : D is decided in time 2^{n³} by a deterministic M whose accepted inputs have LFC circuits of size 2^{O(n)}}.
  - NE[g] = {D : x ∈ D ⇔ ∃y, |y| ≤ g(n), V(x,y), with V ∈ DTIME(2^{O(n)})}.
- Statement: NE[n³/2] ⊆ LFC-class ⊆ Σ2E.
- Upper inclusion: Thm 161.2.
- Lower inclusion (construction):
  - M enumerates y in lexicographic order. Each iteration runs V(x,y), padded to an exact time P(n) = 2^{O(n)}.
  - M updates an accumulator acc := acc ∨ V(x,y), then halts at cell 0 with acc.
  - M is oblivious (Pippenger–Fischer), with input-independent head trajectory h(t). Its state is split into a **clock part** (a phase counter whose transitions read only clock bits) and a **data part**.
  - Total time 2^{n³/2} · 2^{O(n)} ≤ 2^{n³}.
  - Each cell's gate circuit is a multiplexer on the head bit:
    - new = (¬head_any ∧ c) ∨ (head_any ∧ update);
    - with head_any labelled 0, AND(head_any, ·) = 0 is forced by one input, so a non-head cell copies c without its neighbours' symbols.
  - For accepted x, take the least y* with V(x, y*) = 1. Label:
    - (i) head bits and clock bits at all times, by a uniform formula in t (oblivious, fixed period);
    - (ii) the input cells at all times (= x, persisting);
    - (iii) the counter cells at all times. The counter value is ⌊t/period⌋, uniform, and each increment gate is forced by labelled counter bits.
    - (iv) the full V(x, y*) block, explicitly, 2^{O(n)} cells;
    - (v) acc from iteration y* onward = 1:
      - at y*, OR = 1 is forced by V(x,y*) = 1 alone;
      - afterwards, OR = 1 is forced by acc = 1 alone, while V(x, y) for y ≠ y* stays *;
    - (vi) the final transition reading acc.
  - Everything else is *: all other V runs, and acc before y*.
  - The forcing check passes at every gate.
  - C_L = uniform formulas plus the explicit V(x, y*) table, so |C_L| = 2^{O(n)}.
- Mechanism: OR = 1 needs only one input, so a partial labelling turns a deterministic enumeration into an existential choice. **Partiality is nondeterminism.** Symmetrically, AND = 0 is forced by one input, which gives the co-side for rejection certificates.

**Corollary 161.4 (exact position of the route; PROVED).**
- OBL-161 ⇐ NE[n³/2] ⊄ DTIME(2^{n²}), and OBL-161 ⇒ Σ2E ⊄ DTIME(2^{n²}).
- Both endpoints imply P ≠ NP, since under P = NP, NE = E and Σ2E = E. Both are OPEN.
- **The two sources of evidence do not meet:**
  - Hardness is provable (time hierarchy) only for deterministic diagonal D. Their forcing sets admit no OR-shortcut, so an LFC is a compact partial tableau of a diagonal computation (P157-type, OPEN).
  - Compactness is provable (Thm 161.3) for existential D ∈ NE[n³/2]. Hardness of such D against DTIME(2^{n²}) is OPEN and implies NE ≠ E.
- The nondeterministic time hierarchy does not bridge this:
  - it yields D ∈ NTIME(2^{n³}) \ NTIME(2^{n²}) with witnesses of length up to 2^{n³}, and the LFC contains the witness branch;
  - NE ⊆ NTIME(2^{n²}), so the bounded-witness version is not separated.
- **Exact failing proposition:** there is no theorem giving a language that is simultaneously provably outside DTIME(2^{n²}) and existentially forced with 2^{O(n)}-size witness branches. Such a language would itself witness NE-type ⊄ DTIME(2^{n²}).

## 3. Relation to the other obligations (PROVED)
- P157 (total deterministic circuit) ⇒ OBL-161: label everything; forcing holds with all predecessors labelled.
- OBL-155 (witnessed single-valued access, Σ3) ⇒ witnessed LFC (labels via a single-valued witnessed relation, Σ3 form, as T160/T156 C1′ b). Deterministic OBL-161 is not shown to follow from OBL-155.
- OBL-160 (Farkas) and OBL-161: no implication in either direction is proved.
- **Relativisation:**
  - For an oracle gate, the forcing check needs all query bits labelled (otherwise 2^{|query|} completions) and then one oracle call. So Thm 161.1–161.2 relativize in that model.
  - OBL-161^{TQBF} is false (Σ2E^{TQBF} = E^{TQBF}). A proof must use a non-relativizing property of the chosen D, not of the certificate format.

## 4. Status
- Corrections §0: applied (T160 statements withdrawn as listed).
- Thm 161.1, 161.2, Cor 161.4, §3: PROVED.
- Thm 161.3: PROVED in outline (oblivious clocked enumerator). Full machine-level write-up outstanding.
- OBL-161: OPEN, located exactly between NE[n³/2] ⊄ DTIME(2^{n²}) and Σ2E ⊄ DTIME(2^{n²}).
- No complete chain to P != NP. P != NP is NOT claimed.

COMBINATIONS: owner-LFC+T160-E_x -> RESULT (Thm 161.1/161.2, Σ2); LFC+oblivious enumeration (Pippenger–Fischer) -> RESULT (Thm 161.3 NE[n³/2] ⊆ LFC); Thm161.3+Thm161.2+T124 -> RESULT (Cor 161.4 sandwich); NTIME-hierarchy+LFC -> FAILED_AT witness length 2^{n³} (NE ⊆ NTIME(2^{n²})); T157-P157+LFC -> RESULT (P157 ⇒ OBL-161)

## Corrections 2026-11-30 (owner review; T162 §0)
- Cor 161.4, parenthetical "no OR-shortcut" for diagonal D: WITHDRAWN as unproved. Hardness is available for diagonal D. Whether their certificates can be compact is not established either way.
- Thm 161.3 lower end improved to Σ2E[n³/3] ⊆ LFC-class (T162 Thm 162.5). Relational certificates: T162.
