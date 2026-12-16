import Mathlib

/-!
# PNP-001 · T285 — Compensation rules for affine-factor products

Provenance: V26 (https://zenodo.org/records/24747741, unchanged). The elimination identity,
normalisation and witness of the T284 addendum are T277.1/277.3/277.4 (already verified,
pointwise, hence for factors of any degree). NEW here (Claude, 2026-12-03):
* 285.1 a product of Boolean factors vanishes iff some factor vanishes, i.e. the
  constraint `∏ fᵢ = 0` says `t ∉ Flat(C) := {t | ∀ i, fᵢ(t) = 1}` (flat avoidance);
* 285.2 subsumption: if `Flat(C₂) ⊆ Flat(C₁)` then `C₁ ⇒ C₂`; dropping `C₂` is exact;
* 285.3 shared guard: `g·g·(v+w) = g·(v+w)` (degree reduction);
  equal values: `gᵢgⱼ(v+v) = 0` (conflict vanishes);
* 285.4 3-SAT clauses are flat-avoidance constraints of three affine (literal) factors.
-/

namespace PNP001.T285

abbrev Pt := ℕ → ZMod 2

/-- A constraint is a list of Boolean-valued factor functions; it holds iff the product is 0. -/
def holds (C : List (Pt → ZMod 2)) (t : Pt) : Prop := (C.map (· t)).prod = 0

def inFlat (C : List (Pt → ZMod 2)) (t : Pt) : Prop := ∀ f ∈ C, f t = 1

theorem z01 : ∀ v : ZMod 2, v = 0 ∨ v = 1 := by decide

/-- 285.1 -/
theorem holds_iff (C : List (Pt → ZMod 2)) (t : Pt) : holds C t ↔ ¬ inFlat C t := by
  unfold holds inFlat
  rw [List.prod_eq_zero_iff]
  simp only [List.mem_map, not_forall]
  constructor
  · rintro ⟨f, hf, h⟩; exact ⟨f, hf, by rw [h]; decide⟩
  · rintro ⟨f, hf, h⟩
    exact ⟨f, hf, (z01 (f t)).resolve_right h⟩

/-- 285.2 -/
theorem subsumption (C₁ C₂ : List (Pt → ZMod 2))
    (hsub : ∀ t, inFlat C₂ t → inFlat C₁ t) (t : Pt) : holds C₁ t → holds C₂ t := by
  rw [holds_iff, holds_iff]; exact fun h h2 => h (hsub t h2)

/-- 285.3 -/
theorem shared_guard : ∀ g v w : ZMod 2, (g = 0 ∨ g = 1) → g * g * (v + w) = g * (v + w) := by
  decide
theorem equal_values : ∀ g h v : ZMod 2, g * h * (v + v) = 0 := by decide

/-- 285.4 A 3-clause (l₁ ∨ l₂ ∨ l₃) with literals `lᵢ = xᵢ + cᵢ` is the flat avoidance
`(1+l₁)(1+l₂)(1+l₃) = 0` with affine factors. -/
theorem clause_as_flat : ∀ l₁ l₂ l₃ : ZMod 2,
    (l₁ = 1 ∨ l₂ = 1 ∨ l₃ = 1) ↔ (1 + l₁) * (1 + l₂) * (1 + l₃) = 0 := by decide

end PNP001.T285

#print axioms PNP001.T285.holds_iff
#print axioms PNP001.T285.subsumption
#print axioms PNP001.T285.clause_as_flat
