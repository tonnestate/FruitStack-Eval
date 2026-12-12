/-
BSD-001 · route to BSD-MW (weak Mordell–Weil via 2-descent), step DESCENT-1.

Curve  y² = x³ + a₂x² + a₄x + a₆  (a₁ = a₃ = 0), e a root of the cubic.
For P₁ = (x₁,y₁), P₂ = (x₂,y₂) on W with P₁ ≠ -P₂ and x₃ := x(P₁+P₂):
    (x₁ - e)(x₂ - e)(x₃ - e) = (ℓ(e - x₁) + y₁)²     (ℓ = slope of the chord/tangent).
Classical (Silverman AEC X.1); this is the identity that makes P ↦ x(P) - e mod squares a
homomorphism E(K) → K*/K*² (on points with x(P) ≠ e). Status target: BEWIESEN (Lean).
-/
import Mathlib

open Polynomial WeierstrassCurve WeierstrassCurve.Affine

namespace BSD001

variable {F : Type*} [Field F] [DecidableEq F] (W : WeierstrassCurve.Affine F)

theorem descent_product_sq (ha₁ : W.a₁ = 0) (ha₃ : W.a₃ = 0) {e : F}
    (he : e ^ 3 + W.a₂ * e ^ 2 + W.a₄ * e + W.a₆ = 0)
    {x₁ x₂ y₁ y₂ : F} (h₁ : W.Equation x₁ y₁) (h₂ : W.Equation x₂ y₂)
    (hxy : ¬(x₁ = x₂ ∧ y₁ = W.negY x₂ y₂)) :
    (x₁ - e) * (x₂ - e) * (W.addX x₁ x₂ (W.slope x₁ x₂ y₁ y₂) - e) =
      (W.slope x₁ x₂ y₁ y₂ * (e - x₁) + y₁) ^ 2 := by
  have h := congrArg (eval e) (W.addPolynomial_slope h₁ h₂ hxy)
  rw [addPolynomial_eq] at h
  simp only [Cubic.toPoly, eval_neg, eval_add, eval_mul, eval_pow, eval_C, eval_X,
    eval_sub] at h
  rw [ha₁, ha₃] at h
  linear_combination (-1 : F) * h - he

/-- DESCENT-2 (doubling): `(x₁ - e)² (x(2P) - e)` is a square, hence `x(2P) - e` is a square
whenever `x₁ ≠ e`. Tangent case of DESCENT-1. -/
theorem descent_double_sq (ha₁ : W.a₁ = 0) (ha₃ : W.a₃ = 0) {e : F}
    (he : e ^ 3 + W.a₂ * e ^ 2 + W.a₄ * e + W.a₆ = 0)
    {x₁ y₁ : F} (h₁ : W.Equation x₁ y₁) (hy : y₁ ≠ W.negY x₁ y₁) (hx : x₁ ≠ e) :
    ∃ c : F, W.addX x₁ x₁ (W.slope x₁ x₁ y₁ y₁) - e = c ^ 2 := by
  have h := descent_product_sq W ha₁ ha₃ he h₁ h₁ (fun h => hy h.2)
  have hx' : x₁ - e ≠ 0 := sub_ne_zero.mpr hx
  refine ⟨(W.slope x₁ x₁ y₁ y₁ * (e - x₁) + y₁) / (x₁ - e), ?_⟩
  rw [div_pow, ← h]
  field_simp

end BSD001

#print axioms BSD001.descent_product_sq
#print axioms BSD001.descent_double_sq
