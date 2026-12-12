/-
BSD-001 · KERNEL: for y² = (x-e₁)(x-e₂)(x-e₃) (distinct eᵢ, char ≠ 2),
    δ_{e₁}(P) = 1 ∧ δ_{e₂}(P) = 1  ⟹  P ∈ 2E(F).
With DESCENT-3 (2E ⊆ ker) this gives ker(δ_{e₁} × δ_{e₂}) = 2E(F). Status target: BEWIESEN.
-/
import BSD001.DescentMap
import BSD001.Halving

open WeierstrassCurve WeierstrassCurve.Affine

namespace BSD001

variable {F : Type*} [Field F] [DecidableEq F]

lemma sq_of_cls_eq_one {a : F} (ha : a ≠ 0) (h : cls a = 1) : ∃ s : F, a = s ^ 2 := by
  simp only [cls, ha, dite_false] at h
  rw [QuotientGroup.eq_one_iff] at h
  obtain ⟨u, hu⟩ := h
  refine ⟨u, ?_⟩
  have := congrArg Units.val hu
  simp only [powMonoidHom_apply, Units.val_pow_eq_pow_val, Units.val_mk0] at this
  exact this.symm

/-- 2E ⊆ ker δ_e (from DESCENT-3). -/
lemma delta_two_nsmul (W : WeierstrassCurve.Affine F) (ha₁ : W.a₁ = 0) (ha₃ : W.a₃ = 0) {e : F}
    (he : e ^ 3 + W.a₂ * e ^ 2 + W.a₄ * e + W.a₆ = 0) (Q : W.Point) :
    delta W e (2 • Q) = 1 := by
  rw [two_nsmul, delta_add ha₁ ha₃ he]
  rcases Q with _ | ⟨x, y, h⟩
  · exact mul_one (1 : SqClass F)
  · exact cls_mul_self _

theorem kernel_sub_two (W : WeierstrassCurve.Affine F) (h2 : (2 : F) ≠ 0)
    {e₁ e₂ e₃ : F} (h12 : e₁ ≠ e₂) (h13 : e₁ ≠ e₃) (h23 : e₂ ≠ e₃)
    (ha₁ : W.a₁ = 0) (ha₃ : W.a₃ = 0) (ha₂ : W.a₂ = -(e₁ + e₂ + e₃))
    (ha₄ : W.a₄ = e₁ * e₂ + e₁ * e₃ + e₂ * e₃) (ha₆ : W.a₆ = -(e₁ * e₂ * e₃))
    (P : W.Point) (hδ₁ : delta W e₁ P = 1) (hδ₂ : delta W e₂ P = 1) :
    ∃ Q : W.Point, 2 • Q = P := by
  rcases P with _ | ⟨x, y, hP⟩
  · exact ⟨0, by rw [smul_zero]; rfl⟩
  have he₁ : e₁ ^ 3 + W.a₂ * e₁ ^ 2 + W.a₄ * e₁ + W.a₆ = 0 := by rw [ha₂, ha₄, ha₆]; ring
  have he₂ : e₂ ^ 3 + W.a₂ * e₂ ^ 2 + W.a₄ * e₂ + W.a₆ = 0 := by rw [ha₂, ha₄, ha₆]; ring
  have he₃ : e₃ ^ 3 + W.a₂ * e₃ ^ 2 + W.a₄ * e₃ + W.a₆ = 0 := by rw [ha₂, ha₄, ha₆]; ring
  have hcurve : y ^ 2 = (x - e₁) * (x - e₂) * (x - e₃) := by
    have := (eqn_iff' ha₁ ha₃ he₁).mp hP.1
    rw [this, ha₂, ha₄, ha₆]; ring
  have hgE₁ : gE W e₁ = (e₁ - e₂) * (e₁ - e₃) := by simp only [gE, ha₂, ha₄]; ring
  have hgE₂ : gE W e₂ = (e₂ - e₁) * (e₂ - e₃) := by simp only [gE, ha₂, ha₄]; ring
  have hd₁ := dval_ne_zero ha₁ ha₃ he₁ hP
  have hd₂ := dval_ne_zero ha₁ ha₃ he₂ hP
  obtain ⟨t₁, ht₁⟩ := sq_of_cls_eq_one hd₁ hδ₁
  obtain ⟨t₂, ht₂⟩ := sq_of_cls_eq_one hd₂ hδ₂
  have s12 : e₁ - e₂ ≠ 0 := sub_ne_zero.mpr h12
  have s13 : e₁ - e₃ ≠ 0 := sub_ne_zero.mpr h13
  have s23 : e₂ - e₃ ≠ 0 := sub_ne_zero.mpr h23
  by_cases hx₁ : x = e₁
  · -- P = (e₁, 0)
    subst hx₁
    have hy : y = 0 := y_eq_zero_of_x_eq ha₁ ha₃ he₁ hP.1 rfl
    simp only [dval, ↓reduceIte, hgE₁] at ht₁
    simp only [dval, if_neg h12] at ht₂
    have ht₂0 : t₂ ≠ 0 := by rintro rfl; apply s12; linear_combination ht₂
    have hq : (t₁ / t₂) ^ 2 = x - e₃ := by
      rw [div_pow, div_eq_iff (pow_ne_zero 2 ht₂0)]
      linear_combination (-1 : F) * ht₁ + (x - e₃) * ht₂
    exact halving W h2 h12 h13 h23 ha₁ ha₃ ha₂ ha₄ ha₆ hP (s₁ := 0) (s₂ := t₂) (s₃ := t₁ / t₂)
      (by ring) (by linear_combination (-1 : F) * ht₂) (by rw [hq]; ring) (by rw [hy]; ring)
  by_cases hx₂ : x = e₂
  · -- P = (e₂, 0)
    subst hx₂
    have hy : y = 0 := y_eq_zero_of_x_eq ha₁ ha₃ he₂ hP.1 rfl
    simp only [dval, if_neg (Ne.symm h12)] at ht₁
    simp only [dval, ↓reduceIte, hgE₂] at ht₂
    have ht₁0 : t₁ ≠ 0 := by rintro rfl; apply s12; linear_combination (-1 : F) * ht₁
    have hq : (t₂ / t₁) ^ 2 = x - e₃ := by
      rw [div_pow, div_eq_iff (pow_ne_zero 2 ht₁0)]
      linear_combination (-1 : F) * ht₂ + (x - e₃) * ht₁
    exact halving W h2 h12 h13 h23 ha₁ ha₃ ha₂ ha₄ ha₆ hP (s₁ := t₁) (s₂ := 0) (s₃ := t₂ / t₁)
      (by linear_combination (-1 : F) * ht₁) (by ring) (by rw [hq]; ring) (by rw [hy]; ring)
  simp only [dval, if_neg hx₁] at ht₁
  simp only [dval, if_neg hx₂] at ht₂
  have ht₁0 : t₁ ≠ 0 := by rintro rfl; apply hx₁; linear_combination ht₁
  have ht₂0 : t₂ ≠ 0 := by rintro rfl; apply hx₂; linear_combination ht₂
  -- s₃ := y / (t₁ t₂); then s₃² = x - e₃ from the curve equation
  have hq : (y / (t₁ * t₂)) ^ 2 = x - e₃ := by
    rw [div_pow, div_eq_iff (pow_ne_zero 2 (mul_ne_zero ht₁0 ht₂0))]
    linear_combination hcurve + (x - e₃) * (x - e₂) * ht₁ + (x - e₃) * t₁ ^ 2 * ht₂
  have hs₃ : e₃ = x - (y / (t₁ * t₂)) ^ 2 := by rw [hq]; ring
  exact halving W h2 h12 h13 h23 ha₁ ha₃ ha₂ ha₄ ha₆ hP (s₁ := t₁) (s₂ := t₂)
    (s₃ := y / (t₁ * t₂)) (by linear_combination (-1 : F) * ht₁) (by linear_combination (-1 : F) * ht₂) hs₃
    (by field_simp)

end BSD001

#print axioms BSD001.kernel_sub_two
