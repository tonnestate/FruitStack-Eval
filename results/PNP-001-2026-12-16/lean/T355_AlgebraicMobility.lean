/-
PNP-001 T355 — algebraic mobility and invariant compression (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t316/src/bin/t355.rs (RustedDuck rev 3c6ae53 unmodified: gf2::dynamic::{BitVector, DynamicBasis}).
Colours are the nonzero elements of F₂².
§1 Kempe law: for a Kempe component C of colours a, b the map x' = x + 1_C ⊗ (a + b) preserves proper colourings
   and nonzero colours.
§2 duality: every affine relation L x = k valid on all colourings annihilates every solution-preserving direction
   (L D = 0); a relation holds on an affine hull p + span D iff L p = k and L D = 0.
§3 conditional compression: a relation valid on every case of a complete case split is valid on the family.
-/
import Mathlib

namespace T355

abbrev Col := ZMod 2 × ZMod 2

theorem swap_a : ∀ a b : Col, a + (a + b) = b := by decide
theorem swap_b : ∀ a b : Col, b + (a + b) = a := by decide
theorem third : ∀ a b : Col, a ≠ 0 → b ≠ 0 → a ≠ b → a + b ≠ 0 ∧ a + b ≠ a ∧ a + b ≠ b := by decide

/-! ## 1. Kempe law -/

theorem kempe {V : Type*} (adj : V → V → Prop) (hsymm : ∀ x y, adj x y → adj y x) (c : V → Col) (a b : Col)
    (C : Set V) [DecidablePred (· ∈ C)] (hc : ∀ x y, adj x y → c x ≠ c y)
    (hin : ∀ x ∈ C, c x = a ∨ c x = b)
    (hout : ∀ x ∈ C, ∀ y, y ∉ C → adj x y → c y ≠ a ∧ c y ≠ b) :
    ∀ x y, adj x y → (if x ∈ C then c x + (a + b) else c x) ≠ (if y ∈ C then c y + (a + b) else c y) := by
  intro x y hxy
  by_cases hx : x ∈ C <;> by_cases hy : y ∈ C <;> simp only [hx, hy, if_true, if_false]
  · exact fun h => hc x y hxy (add_right_cancel h)
  · rcases hin x hx with h | h
    · rw [h, swap_a]; exact (hout x hx y hy hxy).2.symm
    · rw [h, swap_b]; exact (hout x hx y hy hxy).1.symm
  · rcases hin y hy with h | h
    · rw [h, swap_a]; exact (hout y hy x hx (hsymm x y hxy)).2
    · rw [h, swap_b]; exact (hout y hy x hx (hsymm x y hxy)).1
  · exact hc x y hxy

theorem kempe_nonzero {V : Type*} (c : V → Col) (a b : Col) (C : Set V) [DecidablePred (· ∈ C)]
    (ha : a ≠ 0) (hb : b ≠ 0) (h0 : ∀ x, c x ≠ 0) (hin : ∀ x ∈ C, c x = a ∨ c x = b) :
    ∀ x, (if x ∈ C then c x + (a + b) else c x) ≠ 0 := by
  intro x
  by_cases hx : x ∈ C <;> simp only [hx, if_true, if_false]
  · rcases hin x hx with h | h
    · rw [h, swap_a]; exact hb
    · rw [h, swap_b]; exact ha
  · exact h0 x

/-- the move is an involution: applying it twice restores the colouring (inverse reconstruction) -/
theorem kempe_involution : ∀ x s : Col, x + s + s = x := by decide

/-! ## 2. Duality between invariants and mobility -/

theorem direction_annihilated {K V : Type*} [Field K] [AddCommGroup V] [Module K V] (L : V →ₗ[K] K) (k : K)
    (x d : V) (h1 : L x = k) (h2 : L (x + d) = k) : L d = 0 := by
  rw [map_add, h1] at h2; linear_combination h2

theorem hull_relation {K V : Type*} [Field K] [AddCommGroup V] [Module K V] (L : V →ₗ[K] K) (k : K)
    (p : V) (D : Set V) :
    (∀ y ∈ Submodule.span K D, L (p + y) = k) ↔ L p = k ∧ ∀ d ∈ D, L d = 0 := by
  constructor
  · intro h
    have h0 : L p = k := by simpa using h 0 (Submodule.zero_mem _)
    refine ⟨h0, fun d hd => ?_⟩
    have := h d (Submodule.subset_span hd)
    rw [map_add, h0] at this; linear_combination this
  · rintro ⟨hp, hD⟩ y hy
    have hle : Submodule.span K D ≤ LinearMap.ker L :=
      Submodule.span_le.mpr (fun d hd => LinearMap.mem_ker.mpr (hD d hd))
    rw [map_add, hp, LinearMap.mem_ker.mp (hle hy), add_zero]

/-! ## 3. Conditional compression -/

theorem case_union {X ι : Type*} (S : X → Prop) (A : ι → X → Prop) (P : X → Prop)
    (cover : ∀ x, S x → ∃ i, A i x) (each : ∀ i x, A i x → P x) : ∀ x, S x → P x :=
  fun x hx => let ⟨i, hi⟩ := cover x hx; each i x hi

end T355
