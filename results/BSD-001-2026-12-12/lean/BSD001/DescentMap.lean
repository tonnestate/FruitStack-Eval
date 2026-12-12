/-
BSD-001 · route to BSD-MW, step DESCENT-3: the 2-descent map is a group homomorphism.

W : y² = x³ + a₂x² + a₄x + a₆ over a field F (a₁ = a₃ = 0), e ∈ F a root of the cubic.
  δ_e : W.Point → Fˣ/(Fˣ)²,  O ↦ 1,  (x,y) ↦ [x - e] (x ≠ e),  (e,0) ↦ [3e² + 2a₂e + a₄].
Theorem `deltaHom`: δ_e is an additive-to-multiplicative group homomorphism.
Classical (Silverman AEC X.1.4 / Prop. X.1.4 for the full-2-torsion case). Status target: BEWIESEN.
Target group = Mathlib's `K / n` (with n = 2), the ambient group of `selmerGroup` K(S,2).
-/
import Mathlib
import BSD001.Descent

open Polynomial WeierstrassCurve WeierstrassCurve.Affine

namespace BSD001

variable {F : Type*} [Field F] [DecidableEq F]

/-- `Fˣ / (Fˣ)²`. -/
abbrev SqClass (F : Type*) [Field F] := Fˣ ⧸ (powMonoidHom 2 : Fˣ →* Fˣ).range

/-- Square class of an element (junk value `1` at `0`). -/
noncomputable def cls (a : F) : SqClass F :=
  if h : a = 0 then 1 else QuotientGroup.mk (Units.mk0 a h)

lemma cls_mul {a b : F} (ha : a ≠ 0) (hb : b ≠ 0) : cls (a * b) = cls a * cls b := by
  simp only [cls, mul_ne_zero ha hb, ha, hb, dite_false, ← QuotientGroup.mk_mul]
  congr 1; ext; simp

lemma cls_sq {c : F} (hc : c ≠ 0) : cls (c ^ 2) = 1 := by
  simp only [cls, pow_ne_zero 2 hc, dite_false]
  rw [QuotientGroup.eq_one_iff]
  exact ⟨Units.mk0 c hc, by ext; simp⟩

lemma cls_mul_self (a : F) : cls a * cls a = 1 := by
  by_cases ha : a = 0
  · simp only [cls, ha, dite_true]; exact mul_one (1 : SqClass F)
  · rw [← cls_mul ha ha, ← sq, cls_sq ha]

lemma cls_eq_of_mul {a b c : F} (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (h : cls (a * b * c) = 1) : cls c = cls a * cls b := by
  rw [cls_mul (mul_ne_zero ha hb) hc, cls_mul ha hb] at h
  calc cls c = (cls a * cls b)⁻¹ := eq_inv_of_mul_eq_one_right h
    _ = cls a * cls b := inv_eq_of_mul_eq_one_right
        ((mul_mul_mul_comm (cls a) (cls b) (cls a) (cls b)).trans (by
          rw [cls_mul_self, cls_mul_self]; exact mul_one (1 : SqClass F)))

variable (W : WeierstrassCurve.Affine F)

/-- `c'(e) = 3e² + 2a₂e + a₄`, the descent value of the 2-torsion point `(e,0)`. -/
def gE (e : F) : F := 3 * e ^ 2 + 2 * W.a₂ * e + W.a₄

/-- Coordinate value of δ. -/
def dval (e x : F) : F := if x = e then gE W e else x - e

/-- The 2-descent map attached to the root `e`. -/
noncomputable def delta (e : F) : W.Point → SqClass F
  | .zero => 1
  | .some x _ _ => cls (dval W e x)

section hyps

variable {W} (ha₁ : W.a₁ = 0) (ha₃ : W.a₃ = 0) {e : F}
  (he : e ^ 3 + W.a₂ * e ^ 2 + W.a₄ * e + W.a₆ = 0)
include ha₁ ha₃ he

lemma eqn_iff' {x y : F} : W.Equation x y ↔ y ^ 2 = x ^ 3 + W.a₂ * x ^ 2 + W.a₄ * x + W.a₆ := by
  rw [equation_iff, ha₁, ha₃]; constructor <;> intro h <;> linear_combination h

lemma y_eq_zero_of_x_eq {x y : F} (h : W.Equation x y) (hx : x = e) : y = 0 := by
  rw [eqn_iff' ha₁ ha₃ he] at h
  subst hx
  exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp (by rw [h, he])

lemma gE_ne_zero {y : F} (h : W.Nonsingular e y) : gE W e ≠ 0 := by
  have hy := y_eq_zero_of_x_eq ha₁ ha₃ he h.1 rfl
  rw [nonsingular_iff, ha₁, ha₃] at h
  subst hy
  rcases h.2 with h2 | h2
  · intro hg; apply h2; simp only [gE] at hg; linear_combination -hg
  · exact absurd (by ring) h2

lemma dval_ne_zero {x y : F} (h : W.Nonsingular x y) : dval W e x ≠ 0 := by
  unfold dval
  split_ifs with hx
  · subst hx; exact gE_ne_zero ha₁ ha₃ he h
  · exact sub_ne_zero.mpr hx

/-- Translation by the 2-torsion point: `(x(P+T) - e)(x₂ - e) = c'(e)`. -/
lemma addX_torsion {x₂ y₂ : F} (h₂ : W.Equation x₂ y₂) (hx : e ≠ x₂) :
    (W.addX e x₂ (W.slope e x₂ 0 y₂) - e) * (x₂ - e) = gE W e := by
  rw [slope_of_X_ne hx, eqn_iff' ha₁ ha₃ he] at *
  have hx' : e - x₂ ≠ 0 := sub_ne_zero.mpr hx
  simp only [addX, gE, ha₁, zero_mul, add_zero]
  field_simp
  linear_combination (-(e - x₂)) * h₂ + (x₂ - e) * he

/-- If the sum lands on `(e,0)`, then `c'(e) = (x₁ - e)(x₂ - e)` (derivative of the chord cubic). -/
lemma gE_of_addX_eq {x₁ x₂ y₁ y₂ : F} (h₁ : W.Equation x₁ y₁) (h₂ : W.Equation x₂ y₂)
    (hxy : ¬(x₁ = x₂ ∧ y₁ = W.negY x₂ y₂)) (h3 : W.addX x₁ x₂ (W.slope x₁ x₂ y₁ y₂) = e) :
    gE W e = (x₁ - e) * (x₂ - e) := by
  have hprod := descent_product_sq W ha₁ ha₃ he h₁ h₂ hxy
  rw [h3, sub_self, mul_zero] at hprod
  have hline : W.slope x₁ x₂ y₁ y₂ * (e - x₁) + y₁ = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hprod.symm
  have hd := congrArg (eval e) (W.derivative_addPolynomial_slope h₁ h₂ hxy)
  rw [addPolynomial_eq] at hd
  simp only [Cubic.toPoly, derivative_neg, derivative_add, derivative_mul, derivative_C,
    derivative_X_pow, derivative_X, zero_mul, zero_add, eval_neg, eval_add, eval_mul, eval_C,
    eval_X, eval_pow, eval_sub, eval_zero, mul_one] at hd
  rw [ha₁, ha₃] at hd
  simp only [gE]
  linear_combination (-1 : F) * hd + 2 * W.slope x₁ x₂ y₁ y₂ * hline - (2 * e - x₁ - x₂) * h3

/-- **DESCENT-3.** δ_e(P + Q) = δ_e(P) · δ_e(Q). -/
theorem delta_add (P Q : W.Point) : delta W e (P + Q) = delta W e P * delta W e Q := by
  rcases P with _ | ⟨x₁, y₁, h₁⟩ <;> rcases Q with _ | ⟨x₂, y₂, h₂⟩
  · simp [delta, ← Point.zero_def]; exact (mul_one (1 : SqClass F)).symm
  · simp [delta, ← Point.zero_def]; exact (one_mul (cls (dval W e x₂))).symm
  · simp [delta, ← Point.zero_def]; exact (mul_one (cls (dval W e x₁))).symm
  by_cases hxy : x₁ = x₂ ∧ y₁ = W.negY x₂ y₂
  · rw [Point.add_of_Y_eq hxy.1 hxy.2]
    simp only [delta, hxy.1]
    exact (cls_mul_self _).symm
  rw [Point.add_some hxy]
  simp only [delta]
  set x₃ := W.addX x₁ x₂ (W.slope x₁ x₂ y₁ y₂)
  have hd₁ := dval_ne_zero ha₁ ha₃ he h₁
  have hd₂ := dval_ne_zero ha₁ ha₃ he h₂
  by_cases hx₁ : x₁ = e
  · -- P = (e,0)
    subst hx₁
    have hy₁ := y_eq_zero_of_x_eq ha₁ ha₃ he h₁.1 rfl
    subst hy₁
    have hx₂ : x₂ ≠ x₁ := by
      intro h; apply hxy; refine ⟨h.symm, ?_⟩
      have := y_eq_zero_of_x_eq ha₁ ha₃ he h₂.1 h
      subst this; simp [negY, ha₁, ha₃]
    have ht : (x₃ - x₁) * (x₂ - x₁) = gE W x₁ := addX_torsion ha₁ ha₃ he h₂.1 (Ne.symm hx₂)
    have hg := gE_ne_zero ha₁ ha₃ he h₁
    have hx₃ : x₃ ≠ x₁ := by
      intro h3; apply hg; rw [← ht, h3]; ring
    simp only [dval, hx₂, hx₃, ite_true, ite_false]
    have hx₂' : x₂ - x₁ ≠ 0 := sub_ne_zero.mpr hx₂
    have hx₃' : x₃ - x₁ ≠ 0 := sub_ne_zero.mpr hx₃
    -- cls(x₃ - e) = cls(gE) * cls(x₂ - e)  from  (x₃ - e)(x₂ - e) = gE
    apply cls_eq_of_mul hg hx₂' hx₃'
    rw [show gE W x₁ * (x₂ - x₁) * (x₃ - x₁) = (gE W x₁) ^ 2 by rw [← ht]; ring]
    exact cls_sq hg
  by_cases hx₂ : x₂ = e
  · -- Q = (e,0): symmetric
    subst hx₂
    have hy₂ := y_eq_zero_of_x_eq ha₁ ha₃ he h₂.1 rfl
    subst hy₂
    have hneq : ¬(x₂ = x₁ ∧ (0 : F) = W.negY x₁ y₁) := fun h => hx₁ h.1.symm
    have hx₁' : x₁ - x₂ ≠ 0 := sub_ne_zero.mpr hx₁
    have hx₁'' : x₂ - x₁ ≠ 0 := sub_ne_zero.mpr (Ne.symm hx₁)
    have hsl : W.slope x₁ x₂ y₁ 0 = W.slope x₂ x₁ 0 y₁ := by
      rw [slope_of_X_ne hx₁, slope_of_X_ne (Ne.symm hx₁)]; field_simp; ring
    have hsym : x₃ = W.addX x₂ x₁ (W.slope x₂ x₁ 0 y₁) := by
      show W.addX x₁ x₂ (W.slope x₁ x₂ y₁ 0) = _
      rw [hsl]; simp only [addX]; ring
    have ht : (x₃ - x₂) * (x₁ - x₂) = gE W x₂ := by
      rw [hsym]; exact addX_torsion ha₁ ha₃ he h₁.1 (Ne.symm hx₁)
    have hg := gE_ne_zero ha₁ ha₃ he h₂
    have hx₃ : x₃ ≠ x₂ := by
      intro h3; apply hg; rw [← ht, h3]; ring
    simp only [dval, hx₁, hx₃, ite_true, ite_false]
    have hx₃' : x₃ - x₂ ≠ 0 := sub_ne_zero.mpr hx₃
    apply cls_eq_of_mul hx₁' hg hx₃'
    rw [show (x₁ - x₂) * gE W x₂ * (x₃ - x₂) = (gE W x₂) ^ 2 by rw [← ht]; ring]
    exact cls_sq hg
  have hx₁' : x₁ - e ≠ 0 := sub_ne_zero.mpr hx₁
  have hx₂' : x₂ - e ≠ 0 := sub_ne_zero.mpr hx₂
  by_cases hx₃ : x₃ = e
  · -- P + Q = (e,0)
    have hg := gE_of_addX_eq ha₁ ha₃ he h₁.1 h₂.1 hxy hx₃
    simp only [dval, hx₁, hx₂, hx₃, ite_true, ite_false]
    rw [hg, cls_mul hx₁' hx₂']
  · -- generic case
    have hx₃' : x₃ - e ≠ 0 := sub_ne_zero.mpr hx₃
    simp only [dval, hx₁, hx₂, hx₃, ite_false]
    apply cls_eq_of_mul hx₁' hx₂' hx₃'
    have hp := descent_product_sq W ha₁ ha₃ he h₁.1 h₂.1 hxy
    rw [hp]
    apply cls_sq
    intro h0
    rw [h0, zero_pow two_ne_zero] at hp
    exact mul_ne_zero (mul_ne_zero hx₁' hx₂') hx₃' hp

/-- δ_e as a monoid hom `Multiplicative W.Point →* Fˣ/(Fˣ)²`. -/
noncomputable def deltaHom : Multiplicative W.Point →* SqClass F where
  toFun P := delta W e P.toAdd
  map_one' := rfl
  map_mul' P Q := delta_add ha₁ ha₃ he P.toAdd Q.toAdd

end hyps

end BSD001

#print axioms BSD001.delta_add
