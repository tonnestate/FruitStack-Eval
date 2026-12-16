/-
T363 §20 (Claude, 2026-12-05): repair directions and conditional (case-split) retractions.

(K)  Owner's ker(H) repair, clause level: flipping exactly two variables a, b of an exact-one clause keeps
     it exact-one  ⇔  the third variable c is 0.  (For d ∈ ker H every clause meets supp d in 0 or 2 variables.)
(S)  Case-split commitment: if on each side of a split γ some map sends solutions into solutions with ℓ = 0,
     then committing ℓ = 0 preserves satisfiability.  (Conditional autarky, Bonacina–Bonet–Kolokolova–Lauria
     SAT 2026, Def. 2.3, in affine form: each branch carries its own repair direction.)
-/
import Mathlib.Data.ZMod.Basic

namespace T363R

/-- exactly one of three Booleans -/
def one3 (a b c : Bool) : Bool := (a && !b && !c) || (!a && b && !c) || (!a && !b && c)

/-- (K) -/
theorem flip_two : ∀ a b c : Bool, one3 a b c = true → (one3 (!a) (!b) c = true ↔ c = false) := by decide

/-- (S) -/
theorem split_commit {X : Type*} (Sol : Set X) (γ : X → Prop) (ℓ : X → ZMod 2) (R₁ R₂ : X → X)
    (h₁ : ∀ x ∈ Sol, γ x → R₁ x ∈ Sol ∧ ℓ (R₁ x) = 0)
    (h₂ : ∀ x ∈ Sol, ¬ γ x → R₂ x ∈ Sol ∧ ℓ (R₂ x) = 0)
    (hsat : ∃ x, x ∈ Sol) : ∃ y ∈ Sol, ℓ y = 0 := by
  classical
  obtain ⟨x, hx⟩ := hsat
  by_cases hg : γ x
  · exact ⟨R₁ x, (h₁ x hx hg).1, (h₁ x hx hg).2⟩
  · exact ⟨R₂ x, (h₂ x hx hg).1, (h₂ x hx hg).2⟩

end T363R
