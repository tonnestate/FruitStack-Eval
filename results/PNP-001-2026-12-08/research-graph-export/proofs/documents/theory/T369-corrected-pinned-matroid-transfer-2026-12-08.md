# T369 — Corrected pinned matroid transfer (owner / ChatGPT construction, 2026-12-08; checked by Claude by derivation)

Corrects the scope of T368 §2. The T368 counterexample concerned linear parts only. In the corrected construction below,
xy = 0, x = y = 1 is correctly UNSAT, so T368 §2 does not refute this construction. No experiments, no agents.

## 1. Rainbow circuit equivalence — BEWIESEN
Homogenise with t = 1: ℓ_j = L_j·(t, z) and k_j = K_j·(t, z). Put A = [[L, I, 0], [K, 0, I]]. The kernel is
{(t, z, u, v) : u = L(t, z), v = K(t, z)}. Colours: {u_j, v_j} share a colour; every other column has its own colour. Pin t.

**Claim.** Residual system solvable ⇔ ∃ rainbow circuit C ∋ t.
- (⇐) The matroid is binary, so 1_C ∈ ker A. Hence 1_C = (1, z, L(1,z), K(1,z)). Rainbow means u_j v_j = 0 for every j, i.e.
  ℓ_j k_j = 0.
- (⇒) A witness z gives x = (1, z, u, v) ∈ ker A with rainbow support. In a binary matroid every cycle is a disjoint union of
  circuits, so some circuit C ∋ t lies in supp x. Subsets of rainbow sets are rainbow.
- Check: for xy = 0, x = y = 1, the only circuit through t is {t, u, v}, which is not rainbow. UNSAT, as required.

## 2. Parity embedding with dummies — BEWIESEN
Use lines p_e = (a_e, 0, 0) and q_e = (0, e_{c(e)}, 0) for e ≠ t. For each colour c add a dummy line (0, 0, f_c), (0, e_c, 0)
with a fresh f_c.
- Parity families are exactly rainbow independent sets plus dummies: the p's are independent iff the columns are, and the q's
  iff the colours are distinct.
- Every rainbow independent set extends to a maximum packing of size k = #colours.
- span J = span{a_e} ⊕ span{e_c} ⊕ span{f_c}. Hence â_t ∈ span J ⇔ a_t ∈ span{a_e : e ∈ J real}.
- Together with §1: F ∈ SAT ⇔ ∃ maximum packing J with â_t ∈ span J. (A circuit C ∋ t gives J = C∖t plus dummies. Conversely,
  I ∪ {t} contains a circuit through t, and it is rainbow because t has its own colour.)

## 3. Bordered Pfaffian criterion — BEWIESEN
p_i and q_i have disjoint supports, so T_J = Σ(p_i q_iᵀ + q_i p_iᵀ) is alternating, with column space span J and
rank 2k (Thm 9.13, first half). Over F₂ put B_J = [[T_J, â], [âᵀ, 0]].
- If â = T_J y, then âᵀy = yᵀT_J y = 0 (alternating), so rank B_J = 2k.
- Otherwise rank B_J = 2k + 2.

Hence **â_t ∈ span J ⇔ rank B_J = 2k**, so D(J) := rank B_J − 2k ∈ {0, 2}.

## 4. Polynomial construction — not obtained; exact obstruction
- **(O1) Equivalence, not reduction.** §1–§3 hold for every residual system, including every Positive Exact-One instance via
  Lemma 10.6q. So "find a maximum packing with D(J) = 0" is equivalent to SAT. A deterministic polynomial algorithm for it is
  exactly P = NP. The construction is a correct, witness-preserving reformulation, not progress on the obligation.
- **(O2) Wrong extremum.** Parity algorithms (Lovász; Gabow–Stallmann; Orlin; IK22; HI26), the generic rank max_λ rank B(λ)
  and Thm 9.13 all compute **maximum** ranks. On maximum packings, max_J rank B_J = 2k + 2 unless â_t ∈ span J for *every*
  maximum packing, which is the easy case. The repair needs the **minimum** of rank B_J over maximum packings: an existential
  zero of all (2k+2)-Pfaffian minors. This is the filter (1 + f) of Thm 10.6x again, here as a bordered Pfaffian.
- **(O3) No potential.** D takes only the values {0, 2}.
  - The exchange-distance bound 2k (with dummies) bounds the length of some successful exchange sequence, not its discovery.
  - Each exchange step has polynomially many candidates, but there is no monotone quantity between D = 2 and D = 0 to select
    among them. The search tree has depth ≤ 2k and branching poly(N).
- **(O4) Existing mechanisms need a start.**
  - Rectangular pivot and compression (10.6y–10.6z) and PPT (10.6v) transform a *given* repair.
  - Witness recovery (10.6zb(2)) needs a decider.
  - The symmetric case (10.6u) does not apply: A is generally asymmetric in the sense of §10.5d.
  - The continuous construction 𝓔_t yields no finite step bound for reaching D = 0 here; none is claimed.

**Precise remaining obstruction.** Make polynomial the existence decision for a maximum common independent set (linear matroid of
A minus t, plus the partition into colour pairs) with a_t ∈ span — equivalently the minimum of the bordered Pfaffian rank. For
the special matrices A = [[L, I, 0], [K, 0, I]] this is identical to the single-pin query of Thm 10.6zb with k affine
conditions. OFFEN. The construction itself is **not** refuted.

## 5. Status
- §1–§3 BEWIESEN, as a reformulation equivalent to SAT.
- The polynomial transfer is not obtained, so nothing is integrated into FINAL.
- Obstruction: O2 (minimum vs. maximum rank) together with O3 (two-valued D).
- P = NP OFFEN, nicht WIDERLEGT.

## Ledger
- 2026-12-08 T369: rainbow circuit equivalence, dummy parity embedding and bordered criterion
  (â ∈ span J ⇔ rank B_J = 2k) BEWIESEN. All are equivalent to SAT. The constructive transfer fails at "min instead of max
  Pfaffian rank" and at the two-valued D; OFFEN, not refuted.
- 2026-12-08 Lean: `lean/T369_Certification.lean` compiles (Lean 4.35, Mathlib). §1 (`solvable_iff_rainbow_circuit`) and §3
  (`bord_rank_eq_iff`, `TJ_bord_iff`) are machine-checked; axioms: propext, Classical.choice, Quot.sound only.
  §2 parity embedding and the P/NP transfer are paper-only. Integrated into FINAL as §10.5g (10.6zc–10.6zf).
