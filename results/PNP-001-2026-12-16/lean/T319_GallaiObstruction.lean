/-
PNP-001 T319 — symbolic Gallai obstruction over F₂² (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t316/src/bin/t319.rs.
Colours = nonzero vectors of F₂². A tight Gallai region is non-extendable iff its lists are "bad": every list is the
disjoint union of the palettes of its blocks (K₂: one colour p; odd cycle: two colours = complement of a missing
colour z; K₄: all three). This bad-list characterisation (Gallai / Erdős–Rubin–Taylor / Borodin) is a literature
result and is NOT formalised. Formalised here: the local propagation rules that turn it into a linear system
x + y + z = 0, x₁ = ⋯ = x_k plus nonzero conditions.
-/
import Mathlib

namespace T319

set_option synthInstance.maxHeartbeats 0
set_option maxHeartbeats 0
set_option synthInstance.maxSize 100000
set_option maxRecDepth 200000

/-- F₂² with Fin 2 components (Fin 2 addition is addition mod 2), so every statement is decidable. -/
abbrev V := Fin 2 × Fin 2

/-- Three nonzero vectors partition the colour set ⇔ their sum is zero. -/
theorem three_partition : ∀ x y z : V, x ≠ 0 → y ≠ 0 → z ≠ 0 →
    ((x ≠ y ∧ y ≠ z ∧ x ≠ z) ↔ x + y + z = 0) := by decide

/-- The unique colour different from two distinct colours a, b is a + b (K₂ palette from two outside colours). -/
theorem third_colour : ∀ a b c : V, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ b → ((c ≠ a ∧ c ≠ b) ↔ c = a + b) := by decide

/-- a + b is a colour (nonzero) iff a ≠ b: the nonzero conditions of derived palettes. -/
theorem sum_nonzero : ∀ a b : V, a + b ≠ 0 ↔ a ≠ b := by decide

/-- Single colour a plus an odd-cycle palette (complement of z) partition the colours ⇔ a = z. -/
theorem single_pair : ∀ a z : V, a ≠ 0 → z ≠ 0 →
    ((∀ c : V, c ≠ 0 → (c = a ∨ c ≠ z) ∧ ¬(c = a ∧ c ≠ z)) ↔ a = z) := by decide

/-- Odd-cycle block, all lists = complement of the same z: not colourable (C₃ and C₅). -/
theorem c3_bad : ∀ z c0 c1 c2 : V, z ≠ 0 → c0 ≠ 0 → c1 ≠ 0 → c2 ≠ 0 → c0 ≠ z → c1 ≠ z → c2 ≠ z →
    ¬ (c0 ≠ c1 ∧ c1 ≠ c2 ∧ c2 ≠ c0) := by decide

theorem c5_bad : ∀ z c0 c1 c2 c3 c4 : V, z ≠ 0 → c0 ≠ 0 → c1 ≠ 0 → c2 ≠ 0 → c3 ≠ 0 → c4 ≠ 0 →
    c0 ≠ z → c1 ≠ z → c2 ≠ z → c3 ≠ z → c4 ≠ z →
    ¬ (c0 ≠ c1 ∧ c1 ≠ c2 ∧ c2 ≠ c3 ∧ c3 ≠ c4 ∧ c4 ≠ c0) := by decide

/-- Different missing colours on the cycle (x₁ ≠ x₂) make C₃ colourable: equality x₁ = ⋯ = x_k is necessary. -/
theorem c3_unequal_ok : ∀ z w : V, z ≠ 0 → w ≠ 0 → z ≠ w → ∃ c0 c1 c2 : V,
    (c0 ≠ 0 ∧ c0 ≠ z) ∧ (c1 ≠ 0 ∧ c1 ≠ z) ∧ (c2 ≠ 0 ∧ c2 ≠ w) ∧ c0 ≠ c1 ∧ c1 ≠ c2 ∧ c2 ≠ c0 := by decide

/-- Colour symmetry is linear: GL(2, F₂) permutes the nonzero vectors, so every obstruction family is closed under
all colour permutations automatically. -/
theorem gl_perm (M : Matrix (Fin 2) (Fin 2) (ZMod 2)) (h : M.det ≠ 0) (v : Fin 2 → ZMod 2) (hv : v ≠ 0) :
    M.mulVec v ≠ 0 := by
  intro h0; apply hv
  have := congrArg (M⁻¹.mulVec) h0
  rwa [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr h), Matrix.one_mulVec,
    Matrix.mulVec_zero] at this

end T319
