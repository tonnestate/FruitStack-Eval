/-
PNP-001 T317 — constructive degree-list colouring steps and exact Gallai block-tree contraction
(owner directive 2026-12-04; formalised by Claude). Implementation: checks/t316/src/bin/t317.rs.
§1 Boolean 3×3 relations (T314 conventions); composition is associative, so blocks contract in any order.
§2 path/odd-cycle transfer: a path z, v₁ … v_k, z' with masks m_i is colourable ⇔ (D·diag m₁·D ⋯ diag m_k·D)[z][z'];
   an odd-cycle block hanging at z gives the interface mask c ↦ T[c][c]; a K₂ block gives c ↦ ∃c' ≠ c, m(c').
§3 constructive steps used by the degree-list colouring (Rule 1 slack transfer, Lovász/Brooks step).
§4 conditional degree-4 absorption: a degree-4 vertex keeps ≥ deg_S colours iff its outside neighbours use at most
   out − 1 colours (two outside neighbours share a colour).
-/
import Mathlib

namespace T317

abbrev R := Fin 3 → Fin 3 → Prop

def comp (A B : R) : R := fun i k => ∃ j, A i j ∧ B j k
def D : R := fun i j => i ≠ j
def diag (m : Fin 3 → Prop) : R := fun i j => i = j ∧ m i

/-! ## 1. Associativity -/

theorem comp_assoc (A B C : R) : comp (comp A B) C = comp A (comp B C) := by
  funext i k; apply propext; simp only [comp]
  constructor
  · rintro ⟨j, ⟨l, h1, h2⟩, h3⟩; exact ⟨l, h1, j, h2, h3⟩
  · rintro ⟨l, h1, j, h2, h3⟩; exact ⟨j, ⟨l, h1, h2⟩, h3⟩

/-! ## 2. Path and odd-cycle transfer -/

/-- Transfer matrix of a path whose interior vertices carry masks ms. -/
def trans : List (Fin 3 → Prop) → R
  | [] => D
  | m :: ms => comp D (comp (diag m) (trans ms))

/-- Existence of a proper colouring of the path a, c₁ … c_k, b with c_i ∈ m_i. -/
def pathOK : Fin 3 → List (Fin 3 → Prop) → Fin 3 → Prop
  | a, [], b => a ≠ b
  | a, m :: ms, b => ∃ c, a ≠ c ∧ m c ∧ pathOK c ms b

theorem trans_iff (ms : List (Fin 3 → Prop)) : ∀ a b, trans ms a b ↔ pathOK a ms b := by
  induction ms with
  | nil => intro a b; rfl
  | cons m ms ih =>
    intro a b; simp only [trans, pathOK, comp, diag, D]
    constructor
    · rintro ⟨j, hj, l, ⟨rfl, hm⟩, ht⟩; exact ⟨j, hj, hm, (ih j b).mp ht⟩
    · rintro ⟨c, hc, hm, hp⟩; exact ⟨c, hc, c, ⟨rfl, hm⟩, (ih c b).mpr hp⟩

/-- Odd-cycle (any cycle) block at articulation z: interface mask = diagonal of the transfer matrix. -/
theorem cycle_mask (ms : List (Fin 3 → Prop)) (c : Fin 3) : trans ms c c ↔ pathOK c ms c := trans_iff ms c c

/-- K₂ block: interface mask c ↦ ∃ c' ≠ c with m c' = (D · diag m · J)[c]. -/
theorem edge_mask (m : Fin 3 → Prop) (c : Fin 3) : (∃ c', c ≠ c' ∧ m c') ↔ ∃ k, comp D (diag m) c k := by
  simp only [comp, D, diag]
  constructor
  · rintro ⟨c', h1, h2⟩; exact ⟨c', c', h1, rfl, h2⟩
  · rintro ⟨k, j, h1, rfl, h2⟩; exact ⟨j, h1, h2⟩

/-- A K₄ block (subcubic Gallai trees contain no larger complete block) admits no colour at its articulation. -/
theorem k4_mask : ∀ c : Fin 3, ¬ ∃ a b d : Fin 3, a ≠ c ∧ b ≠ c ∧ d ≠ c ∧ a ≠ b ∧ a ≠ d ∧ b ≠ d := by decide

/-- A triangle with full masks always extends (odd cycles of length 3 need all three colours). -/
theorem triangle_full (c : Fin 3) : pathOK c [fun _ => True, fun _ => True] c := by
  simp only [pathOK]
  fin_cases c
  · exact ⟨1, by decide, trivial, 2, by decide, trivial, by decide⟩
  · exact ⟨0, by decide, trivial, 2, by decide, trivial, by decide⟩
  · exact ⟨0, by decide, trivial, 1, by decide, trivial, by decide⟩

/-! ## 3. Constructive steps -/

/-- Rule 1: colouring u with a colour outside L(v) leaves |L(v)| > deg_{G−u}(v): slack. -/
theorem rule1_slack (lv degv : ℕ) (h : degv ≤ lv) (hpos : 0 < degv) : degv - 1 < lv := by omega

/-- Lovász/Brooks step: neighbours x, y of v coloured alike leave a free colour at v (degree 3). -/
theorem lovasz_step : ∀ a b : Fin 3, ∃ c : Fin 3, c ≠ a ∧ c ≠ b := by decide

/-! ## 4. Conditional degree-4 absorption -/

theorem deg4_condition (U : Finset (Fin 3)) (degS out : ℕ) (hdeg : degS + out = 4) (h : U.card + 1 ≤ out) :
    degS ≤ (Finset.univ \ U).card := by
  rw [Finset.card_sdiff, Finset.inter_univ, Finset.card_univ, Fintype.card_fin]; omega

/-- Without the condition the bound fails: four outside-free neighbours inside S, three colours. -/
theorem deg4_unconditional_fails : ¬ (4 ≤ (Finset.univ \ (∅ : Finset (Fin 3))).card) := by decide

end T317
