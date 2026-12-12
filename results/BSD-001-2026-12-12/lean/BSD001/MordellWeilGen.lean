import BSD001.WeakMWNF

/-!
# MW-Q: Mordell–Weil over ℚ for every elliptic curve `y² = x³ + a₂x² + a₄x + a₆`

Base change to the splitting field `M` of the cubic gives full 2-torsion over a number field,
where MW-NF-2T applies; `E(ℚ) → E(M)` is injective, and a subgroup of a finitely generated
abelian group is finitely generated.
-/

open Polynomial WeierstrassCurve WeierstrassCurve.Affine

namespace BSD001

/-- The monic cubic `X³ + aX² + bX + c`. -/
noncomputable def cubic {R : Type*} [CommRing R] (a b c : R) : R[X] :=
  X ^ 3 + C a * X ^ 2 + C b * X + C c

lemma cubic_inj {R : Type*} [CommRing R] [Nontrivial R] {a b c a' b' c' : R}
    (h : cubic a b c = cubic a' b' c') : a = a' ∧ b = b' ∧ c = c' := by
  have h2 := congrArg (coeff · 2) h
  have h1 := congrArg (coeff · 1) h
  have h0 := congrArg (coeff · 0) h
  simp [cubic, coeff_X_pow, coeff_X, coeff_C] at h2 h1 h0
  exact ⟨h2, h1, h0⟩

lemma prod_eq_cubic {R : Type*} [CommRing R] (e₁ e₂ e₃ : R) :
    (X - C e₁) * ((X - C e₂) * (X - C e₃)) =
      cubic (-(e₁ + e₂ + e₃)) (e₁ * e₂ + e₁ * e₃ + e₂ * e₃) (-(e₁ * e₂ * e₃)) := by
  simp only [cubic, map_neg, map_add, map_mul]; ring

lemma cubic_map {R A : Type*} [CommRing R] [CommRing A] (φ : R →+* A) (a b c : R) :
    (cubic a b c).map φ = cubic (φ a) (φ b) (φ c) := by
  simp [cubic, Polynomial.map_add, Polynomial.map_mul, Polynomial.map_pow]

lemma cubic_monic {R : Type*} [CommRing R] [Nontrivial R] (a b c : R) : (cubic a b c).Monic := by
  unfold cubic; monicity!

lemma cubic_natDegree {R : Type*} [CommRing R] [Nontrivial R] (a b c : R) :
    (cubic a b c).natDegree = 3 := by
  unfold cubic; compute_degree!

lemma delta_of_roots {F : Type*} [Field F] (W : WeierstrassCurve F) {e₁ e₂ e₃ : F}
    (ha₁ : W.a₁ = 0) (ha₃ : W.a₃ = 0) (ha₂ : W.a₂ = -(e₁ + e₂ + e₃))
    (ha₄ : W.a₄ = e₁ * e₂ + e₁ * e₃ + e₂ * e₃) (ha₆ : W.a₆ = -(e₁ * e₂ * e₃)) :
    W.Δ = 16 * ((e₁ - e₂) * (e₁ - e₃) * (e₂ - e₃)) ^ 2 := by
  simp only [Δ, b₂, b₄, b₆, b₈, ha₁, ha₂, ha₃, ha₄, ha₆]; ring

/-- A group admitting an injective homomorphism into a finitely generated abelian group is
finitely generated. -/
lemma fg_of_injective {G H : Type*} [AddCommGroup G] [AddCommGroup H] [AddGroup.FG H]
    (φ : G →+ H) (hφ : Function.Injective φ) : AddGroup.FG G := by
  have : Module.Finite ℤ H := Module.Finite.iff_addGroup_fg.mpr inferInstance
  have : IsNoetherian ℤ H := inferInstance
  exact Module.Finite.iff_addGroup_fg.mp (Module.Finite.of_injective φ.toIntLinearMap hφ)

/-- **MW-Q (a₁ = a₃ = 0).** Mordell–Weil over ℚ: for every elliptic curve
`y² = x³ + a₂x² + a₄x + a₆` over ℚ, `E(ℚ)` is finitely generated. -/
theorem mordellWeil_Q (W : WeierstrassCurve ℚ) [W.IsElliptic] (ha₁ : W.a₁ = 0)
    (ha₃ : W.a₃ = 0) : AddGroup.FG W.toAffine.Point := by
  classical
  set f := cubic W.a₂ W.a₄ W.a₆ with hf
  let M := f.SplittingField
  have : CharZero M := charZero_of_injective_algebraMap (algebraMap ℚ M).injective
  have : NumberField M := ⟨⟩
  let φ := algebraMap ℚ M
  have hs : Splits (f.map φ) := SplittingField.splits f
  have hmon : (f.map φ).Monic := (cubic_monic _ _ _).map φ
  have hfm : f.map φ = cubic (φ W.a₂) (φ W.a₄) (φ W.a₆) := cubic_map φ _ _ _
  have hdeg : (f.map φ).roots.card = 3 := by
    rw [← hs.natDegree_eq_card_roots, hfm, cubic_natDegree]
  obtain ⟨e₁, e₂, e₃, hr⟩ := Multiset.card_eq_three.mp hdeg
  have hprod := hs.eq_prod_roots_of_monic hmon
  rw [hr] at hprod
  simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.prod_cons,
    Multiset.map_singleton, Multiset.prod_singleton] at hprod
  rw [prod_eq_cubic, hfm] at hprod
  obtain ⟨c₂, c₄, c₆⟩ := cubic_inj hprod
  -- the base-changed curve
  let WM := W.baseChange M
  have ha₁' : WM.a₁ = 0 := by simp [WM, WeierstrassCurve.baseChange, ha₁]
  have ha₃' : WM.a₃ = 0 := by simp [WM, WeierstrassCurve.baseChange, ha₃]
  have ha₂' : WM.a₂ = -(e₁ + e₂ + e₃) := by simp [WM, WeierstrassCurve.baseChange, φ] at c₂ ⊢; exact c₂
  have ha₄' : WM.a₄ = e₁ * e₂ + e₁ * e₃ + e₂ * e₃ := by
    simp [WM, WeierstrassCurve.baseChange, φ] at c₄ ⊢; exact c₄
  have ha₆' : WM.a₆ = -(e₁ * e₂ * e₃) := by simp [WM, WeierstrassCurve.baseChange, φ] at c₆ ⊢; exact c₆
  have hΔ : WM.Δ ≠ 0 := by
    simp only [WM, WeierstrassCurve.baseChange, map_Δ]
    exact (_root_.map_ne_zero _).mpr W.isUnit_Δ.ne_zero
  rw [delta_of_roots WM ha₁' ha₃' ha₂' ha₄' ha₆'] at hΔ
  have h12 : e₁ ≠ e₂ := fun h => hΔ (by rw [h]; ring)
  have h13 : e₁ ≠ e₃ := fun h => hΔ (by rw [h]; ring)
  have h23 : e₂ ≠ e₃ := fun h => hΔ (by rw [h]; ring)
  have hFG : AddGroup.FG WM.toAffine.Point :=
    mordellWeil_nf WM.toAffine h12 h13 h23 ha₁' ha₃' ha₂' ha₄' ha₆'
  have hFQ : AddGroup.FG (W.baseChange ℚ).toAffine.Point :=
    fg_of_injective (Point.map (W' := W) (S := ℚ) (Algebra.ofId ℚ M)) (Point.map_injective _)
  have hW : W.baseChange ℚ = W := by
    rw [WeierstrassCurve.baseChange, Algebra.algebraMap_self, WeierstrassCurve.map_id]
  rw [hW] at hFQ
  exact hFQ

section shift

variable {F : Type*} [Field F] [DecidableEq F] (W : WeierstrassCurve F) (s t : F)

/-- The curve obtained from `W` by `y = y' + s x + t`. -/
def Wst : WeierstrassCurve F :=
  ⟨W.a₁ + 2 * s, W.a₂ - s * W.a₁ - s ^ 2, W.a₃ + 2 * t, W.a₄ - s * W.a₃ - t * W.a₁ - 2 * s * t,
    W.a₆ - t * W.a₃ - t ^ 2⟩

variable {W s t}

omit [DecidableEq F] in
lemma Wst_equation {x y : F} :
    (Wst W s t).toAffine.Equation x (y - s * x - t) ↔ W.toAffine.Equation x y := by
  rw [Affine.equation_iff, Affine.equation_iff]
  simp only [Wst]
  constructor <;> intro h <;> linear_combination h

lemma Wst_nonsingular {x y : F} :
    (Wst W s t).toAffine.Nonsingular x (y - s * x - t) ↔ W.toAffine.Nonsingular x y := by
  rw [Affine.nonsingular_iff', Affine.nonsingular_iff', Wst_equation]
  simp only [Wst]
  have e1 : 2 * (y - s * x - t) + (W.a₁ + 2 * s) * x + (W.a₃ + 2 * t) =
      2 * y + W.a₁ * x + W.a₃ := by ring
  have e2 : (W.a₁ + 2 * s) * (y - s * x - t) - (3 * x ^ 2 + 2 * (W.a₂ - s * W.a₁ - s ^ 2) * x +
      (W.a₄ - s * W.a₃ - t * W.a₁ - 2 * s * t)) =
      (W.a₁ * y - (3 * x ^ 2 + 2 * W.a₂ * x + W.a₄)) + s * (2 * y + W.a₁ * x + W.a₃) := by ring
  rw [e1, e2]
  constructor
  · rintro ⟨h, h'⟩; refine ⟨h, ?_⟩
    by_contra hc; push Not at hc; apply h'.elim <;> intro h'' <;> apply h'' <;> simp [hc]
  · rintro ⟨h, h'⟩; refine ⟨h, ?_⟩
    by_contra hc; push Not at hc
    have hy := hc.2; rw [hy, mul_zero, add_zero] at hc
    exact h'.elim (fun h'' => h'' hc.1) (fun h'' => h'' hy)

omit [DecidableEq F] in
lemma Wst_negY {x y : F} :
    (Wst W s t).toAffine.negY x (y - s * x - t) = W.toAffine.negY x y - s * x - t := by
  simp only [Affine.negY, Wst]; ring

lemma Wst_slope {x₁ x₂ y₁ y₂ : F} (h₁ : W.toAffine.Equation x₁ y₁) (h₂ : W.toAffine.Equation x₂ y₂)
    (hxy : ¬(x₁ = x₂ ∧ y₁ = W.toAffine.negY x₂ y₂)) :
    (Wst W s t).toAffine.slope x₁ x₂ (y₁ - s * x₁ - t) (y₂ - s * x₂ - t) =
      W.toAffine.slope x₁ x₂ y₁ y₂ - s := by
  by_cases hx : x₁ = x₂
  · subst hx
    have hy : y₁ ≠ W.toAffine.negY x₁ y₂ := fun h => hxy ⟨rfl, h⟩
    have hy' : y₁ - s * x₁ - t ≠ (Wst W s t).toAffine.negY x₁ (y₂ - s * x₁ - t) := by
      rw [Wst_negY]; intro h; exact hy (by linear_combination h)
    have h12 : y₁ = y₂ := Affine.Y_eq_of_Y_ne h₁ h₂ rfl hy
    subst h12
    have hD : y₁ - W.toAffine.negY x₁ y₁ ≠ 0 := sub_ne_zero.mpr hy
    rw [Affine.slope_of_Y_ne rfl hy, Affine.slope_of_Y_ne rfl hy', Wst_negY]
    have hD' : y₁ - s * x₁ - t - (W.toAffine.negY x₁ y₁ - s * x₁ - t) =
      y₁ - W.toAffine.negY x₁ y₁ := by ring
    rw [hD']
    field_simp
    simp only [Wst, Affine.negY]; ring
  · rw [Affine.slope_of_X_ne hx, Affine.slope_of_X_ne hx]
    have : x₁ - x₂ ≠ 0 := sub_ne_zero.mpr hx
    field_simp; ring

omit [DecidableEq F] in
lemma Wst_addX {x₁ x₂ ℓ : F} :
    (Wst W s t).toAffine.addX x₁ x₂ (ℓ - s) = W.toAffine.addX x₁ x₂ ℓ := by
  simp only [Affine.addX, Wst]; ring

omit [DecidableEq F] in
lemma Wst_addY {x₁ x₂ y₁ ℓ : F} :
    (Wst W s t).toAffine.addY x₁ x₂ (y₁ - s * x₁ - t) (ℓ - s) =
      W.toAffine.addY x₁ x₂ y₁ ℓ - s * W.toAffine.addX x₁ x₂ ℓ - t := by
  simp only [Affine.addY, Affine.negY, Affine.negAddY, Affine.addX, Wst]; ring

variable (W s t) in
/-- The point map of the coordinate change `y' = y - s x - t`. -/
noncomputable def shiftPt : W.toAffine.Point → (Wst W s t).toAffine.Point
  | .zero => .zero
  | .some x y h => .some x (y - s * x - t) (Wst_nonsingular.mpr h)

variable (W s t) in
noncomputable def shiftHom : W.toAffine.Point →+ (Wst W s t).toAffine.Point where
  toFun := shiftPt W s t
  map_zero' := rfl
  map_add' := by
    rintro (_ | ⟨x₁, y₁, h₁⟩) (_ | ⟨x₂, y₂, h₂⟩)
    any_goals rfl
    by_cases hxy : x₁ = x₂ ∧ y₁ = W.toAffine.negY x₂ y₂
    · rw [Affine.Point.add_of_Y_eq hxy.1 hxy.2]
      exact (Affine.Point.add_of_Y_eq hxy.1 (by rw [Wst_negY, ← hxy.2, hxy.1])).symm
    · have hxy' : ¬(x₁ = x₂ ∧ y₁ - s * x₁ - t =
          (Wst W s t).toAffine.negY x₂ (y₂ - s * x₂ - t)) := by
        rintro ⟨rfl, hy⟩; apply hxy; refine ⟨rfl, ?_⟩
        rw [Wst_negY] at hy; linear_combination hy
      rw [Affine.Point.add_some hxy]
      change _ = Affine.Point.some _ _ _ + Affine.Point.some _ _ _
      rw [Affine.Point.add_some hxy']
      simp only [shiftPt, Wst_slope h₁.1 h₂.1 hxy, Wst_addX, Wst_addY]

lemma shiftHom_injective : Function.Injective (shiftHom W s t) := by
  rintro (_ | ⟨x₁, y₁, h₁⟩) (_ | ⟨x₂, y₂, h₂⟩) h
  · rfl
  · cases h
  · cases h
  · change Affine.Point.some x₁ _ _ = Affine.Point.some x₂ _ _ at h
    injection h with hx hy
    subst hx
    have : y₁ = y₂ := by linear_combination hy
    subst this; rfl

end shift

/-- **MW-Q.** Mordell–Weil over ℚ: for every elliptic curve `E/ℚ` (any Weierstrass model),
`E(ℚ)` is finitely generated. -/
theorem mordellWeil_rat (W : WeierstrassCurve ℚ) [W.IsElliptic] :
    AddGroup.FG W.toAffine.Point := by
  set W' := Wst W (-W.a₁ / 2) (-W.a₃ / 2)
  have ha₁ : W'.a₁ = 0 := by simp only [W', Wst]; ring
  have ha₃ : W'.a₃ = 0 := by simp only [W', Wst]; ring
  have hΔ : W'.Δ = W.Δ := by simp only [W', Wst, Δ, b₂, b₄, b₆, b₈]; ring
  have : W'.IsElliptic := by rw [isElliptic_iff, hΔ]; exact W.isUnit_Δ
  have := mordellWeil_Q W' ha₁ ha₃
  exact fg_of_injective (shiftHom W (-W.a₁ / 2) (-W.a₃ / 2)) shiftHom_injective

end BSD001
