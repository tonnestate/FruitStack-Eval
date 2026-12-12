/-
BSD-001 · route to BSD-MW, step HALVE (kernel of the full 2-descent map lies in 2E).

W : y² = (x-e₁)(x-e₂)(x-e₃), eᵢ distinct, char K ≠ 2.
If x - eᵢ = sᵢ² (i = 1,2,3) and y = s₁s₂s₃, then P = (x,y) = 2Q with
    x(Q) = x + s₁s₂ + s₁s₃ + s₂s₃,  y(Q) = (s₁+s₂)(s₁+s₃)(s₂+s₃),  tangent slope s₁+s₂+s₃.
(Classical: Knapp, Elliptic Curves Thm 4.2; Washington Thm 8.14.) Status target: BEWIESEN.
-/
import Mathlib

open WeierstrassCurve WeierstrassCurve.Affine

namespace BSD001

variable {K : Type*} [Field K] [DecidableEq K]

theorem halving (W : WeierstrassCurve.Affine K) (h2 : (2 : K) ≠ 0)
    {e₁ e₂ e₃ : K} (h12 : e₁ ≠ e₂) (h13 : e₁ ≠ e₃) (h23 : e₂ ≠ e₃)
    (ha₁ : W.a₁ = 0) (ha₃ : W.a₃ = 0) (ha₂ : W.a₂ = -(e₁ + e₂ + e₃))
    (ha₄ : W.a₄ = e₁ * e₂ + e₁ * e₃ + e₂ * e₃) (ha₆ : W.a₆ = -(e₁ * e₂ * e₃))
    {x y : K} (hP : W.Nonsingular x y) {s₁ s₂ s₃ : K}
    (hs₁ : e₁ = x - s₁ ^ 2) (hs₂ : e₂ = x - s₂ ^ 2) (hs₃ : e₃ = x - s₃ ^ 2)
    (hy : y = s₁ * s₂ * s₃) :
    ∃ Q : W.Point, 2 • Q = Point.some x y hP := by
  subst hs₁ hs₂ hs₃ hy
  -- pairwise sums are nonzero because the roots are distinct
  have p12 : s₁ + s₂ ≠ 0 := fun h => h12 (by rw [show s₁ = -s₂ by linear_combination h]; ring)
  have p13 : s₁ + s₃ ≠ 0 := fun h => h13 (by rw [show s₁ = -s₃ by linear_combination h]; ring)
  have p23 : s₂ + s₃ ≠ 0 := fun h => h23 (by rw [show s₂ = -s₃ by linear_combination h]; ring)
  set xQ := x + s₁ * s₂ + s₁ * s₃ + s₂ * s₃ with hxQ
  set yQ := (s₁ + s₂) * (s₁ + s₃) * (s₂ + s₃) with hyQ
  have hyQ0 : yQ ≠ 0 := mul_ne_zero (mul_ne_zero p12 p13) p23
  have hEq : W.Equation xQ yQ := by
    rw [equation_iff, ha₁, ha₃, ha₂, ha₄, ha₆]; simp only [hxQ, hyQ]; ring
  have hNS : W.Nonsingular xQ yQ := by
    rw [nonsingular_iff]; refine ⟨hEq, Or.inr ?_⟩
    rw [ha₁, ha₃]; intro h; exact mul_ne_zero h2 hyQ0 (by linear_combination h)
  have hneg : yQ ≠ W.negY xQ yQ := by
    rw [negY, ha₁, ha₃]; intro h
    exact mul_ne_zero h2 hyQ0 (by linear_combination h)
  refine ⟨Point.some xQ yQ hNS, ?_⟩
  rw [two_nsmul, Point.add_self_of_Y_ne hneg]
  have hsl : W.slope xQ xQ yQ yQ = s₁ + s₂ + s₃ := by
    rw [slope_of_Y_ne rfl hneg, negY, ha₁, ha₃, ha₂, ha₄]
    have h2y : yQ - (-yQ - 0 * xQ - 0) ≠ 0 := by
      simpa [two_mul] using mul_ne_zero h2 hyQ0
    rw [div_eq_iff h2y]; simp only [hxQ, hyQ]; ring
  simp only [Point.some.injEq]
  constructor
  · rw [addX, hsl, ha₁, ha₂]; simp only [hxQ]; ring
  · rw [addY, negAddY, negY, addX, hsl, ha₁, ha₃, ha₂]; simp only [hxQ, hyQ]; ring

end BSD001

#print axioms BSD001.halving
