/-
PNP-001 T318 — constructive Rubin absorption, Boolean-DAG Gallai contraction, symbolic boundary masks
(owner directive 2026-12-04; formalised by Claude). Implementation: checks/t316/src/bin/t318.rs.
§1 one-pass successive deletion yields a minimal induced non-Gallai subgraph: non-Gallai is upward monotone, so a
   vertex that was essential stays essential after further deletions. Rubin's lemma (literature, NOT formalised):
   a minimal one is an even cycle with at most one chord.
§2 the two smallest Rubin cores are colourable from their degree lists for EVERY list assignment (decide).
§3 symbolic boundary condition of a core vertex: with deg_K(v) = 2, |avail(v)| ≥ 2 ⇔ its outside colours use ≤ 1
   colour; with deg_K(v) = 3 ⇔ no outside colour. Hence the conditional-absorption region is an affine subspace
   (conjunction of equalities y_a = y_b), of codimension 2·Σ(out(v) − 1).
-/
import Mathlib

namespace T318

/-! ## 1. One-pass minimality -/

theorem essential_stays {V : Type*} (NG : Set V → Prop) (mono : ∀ A B, A ⊆ B → NG A → NG B)
    {S T : Set V} (hT : T ⊆ S) (v : V) (h : ¬ NG (S \ {v})) : ¬ NG (T \ {v}) :=
  fun ht => h (mono _ _ (Set.diff_subset_diff_left hT) ht)

/-! ## 2. Smallest Rubin cores are degree-choosable -/

/-- C₄ (0-1-2-3-0), each vertex with a 2-list {all colours} \ {m i}. -/
theorem c4_choosable : ∀ m : Fin 4 → Fin 3, ∃ c : Fin 4 → Fin 3,
    (∀ i, c i ≠ m i) ∧ c 0 ≠ c 1 ∧ c 1 ≠ c 2 ∧ c 2 ≠ c 3 ∧ c 3 ≠ c 0 := by decide

/-- Diamond = C₄ plus chord 0–2: vertices 0, 2 have degree 3 (full lists), 1, 3 have 2-lists. -/
theorem diamond_choosable : ∀ m1 m3 : Fin 3, ∃ c : Fin 4 → Fin 3,
    c 1 ≠ m1 ∧ c 3 ≠ m3 ∧ c 0 ≠ c 1 ∧ c 1 ≠ c 2 ∧ c 2 ≠ c 3 ∧ c 3 ≠ c 0 ∧ c 0 ≠ c 2 := by decide

/-- An odd cycle is not degree-choosable (constant 2-lists): it is NOT a Rubin core. -/
theorem c3_not_choosable : ¬ ∃ c : Fin 3 → Fin 3, (∀ i, c i ≠ 2) ∧ c 0 ≠ c 1 ∧ c 1 ≠ c 2 ∧ c 2 ≠ c 0 := by decide

/-! ## 3. Symbolic boundary masks -/

theorem deg2_mask : ∀ U : Finset (Fin 3), 2 ≤ (Finset.univ \ U).card ↔ U.card ≤ 1 := by decide
theorem deg3_mask : ∀ U : Finset (Fin 3), 3 ≤ (Finset.univ \ U).card ↔ U = ∅ := by decide

/-- "All outside colours equal" is the conjunction of equalities with one fixed outside neighbour: affine. -/
theorem equal_all {ι : Type*} (y : ι → Fin 3) (i₀ : ι) : (∀ i j, y i = y j) ↔ ∀ i, y i = y i₀ :=
  ⟨fun h i => h i i₀, fun h i j => (h i).trans (h j).symm⟩

end T318
