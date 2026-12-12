import BSD001.RegulatorPos
import Mathlib.NumberTheory.Padics.PadicNumbers

/-!
# NONTORS-2: points with a pole at a place above 2 have infinite order

Let `W : y² = x³ + a₄x + a₆` over a field `F` and `v` a valuation with `v a₄ ≤ 1`, `v a₆ ≤ 1`,
`v 3 = 1` and `0 < v 2 < 1` (a place above 2 where the model is integral). If `v x(Q) > 1`
then `v x(2Q) = v x(Q) / v(2)²`, strictly larger; so `v x(2ᵏQ)` is strictly increasing,
the points `2ᵏQ` are pairwise distinct, and `Q` has infinite order.

Application (non-vacuity of `regulator_pos`): on `y² = x³ − 2` over `ℚ` the point
`(129/100, 383/1000)` (= −2·(3,5)) has infinite order, so its regulator is positive.
-/

open WeierstrassCurve WeierstrassCurve.Affine

namespace BSD001

section Generic

variable {F : Type*} [Field F] [DecidableEq F] {Γ : Type*} [LinearOrderedCommGroupWithZero Γ]
  (v : Valuation F Γ) {W : WeierstrassCurve.Affine F}

/-- x-coordinate of an affine point (0 at infinity). -/
def ptX : W.Point → F
  | .zero => 0
  | .some x _ _ => x

lemma dbl_pole (h1 : W.a₁ = 0) (h2 : W.a₂ = 0) (h3 : W.a₃ = 0) (h4 : v W.a₄ ≤ 1)
    (h6 : v W.a₆ ≤ 1) (hv3 : v 3 = 1) (hv2 : 0 < v 2) (hv2' : v 2 < 1)
    {x y : F} (h : W.Nonsingular x y) (hx : 1 < v x) :
    ∃ x' y' h', (Affine.Point.some x y h + .some x y h : W.Point) = .some x' y' h' ∧
      v x < v x' := by
  have hx0 : v x ≠ 0 := ne_of_gt (lt_trans zero_lt_one hx)
  have hxpos : 0 < v x := lt_trans zero_lt_one hx
  have hsq : 1 < v x ^ 2 := one_lt_pow₀ hx two_ne_zero
  have hcub : 1 < v x ^ 3 := one_lt_pow₀ hx three_ne_zero
  have hlt23 : v x ^ 2 < v x ^ 3 := pow_lt_pow_right₀ hx (by norm_num)
  have hlt13 : v x < v x ^ 3 := by simpa using pow_lt_pow_right₀ hx (show 1 < 3 by norm_num)
  -- the curve equation
  have heq := (equation_iff x y).mp h.1
  simp only [h1, h2, h3, zero_mul, add_zero] at heq
  have hy : v y ^ 2 = v x ^ 3 := by
    rw [← map_pow, heq, add_assoc]
    rw [Valuation.map_add_eq_of_lt_left, map_pow]
    rw [map_pow]
    calc v (W.a₄ * x + W.a₆) ≤ max (v (W.a₄ * x)) (v W.a₆) := v.map_add _ _
      _ < v x ^ 3 := by
        refine max_lt ?_ (lt_of_le_of_lt h6 hcub)
        rw [map_mul]
        exact lt_of_le_of_lt (mul_le_of_le_one_left zero_le h4) hlt13
  have hy0 : y ≠ 0 := by
    rintro rfl; simp at hy; exact hx0 (pow_eq_zero_iff three_ne_zero |>.mp hy.symm)
  have h20 : (2 : F) ≠ 0 := fun h => by simp [h] at hv2
  have hneg : W.negY x y = -y := by simp [negY, h1, h3]
  have hyne : y ≠ W.negY x y := by
    rw [hneg]; intro hh
    exact hy0 (by
      have : (2 : F) * y = 0 := by linear_combination hh
      simpa [h20] using this)
  rw [Point.add_self_of_Y_ne hyne]
  refine ⟨_, _, _, rfl, ?_⟩
  -- the new x-coordinate is ℓ² - 2x with ℓ = (3x² + a₄)/(2y)
  set ℓ := W.slope x x y y with hℓdef
  have hℓ : ℓ * (2 * y) = 3 * x ^ 2 + W.a₄ := by
    rw [hℓdef, slope_of_Y_ne rfl hyne, hneg, h1, h2, show y - -y = 2 * y by ring,
      div_mul_cancel₀ _ (mul_ne_zero h20 hy0)]
    ring
  have hnum : v (3 * x ^ 2 + W.a₄) = v x ^ 2 := by
    rw [Valuation.map_add_eq_of_lt_left, map_mul, hv3, one_mul, map_pow]
    rw [map_mul, hv3, one_mul, map_pow]; exact lt_of_le_of_lt h4 hsq
  have hvl : v ℓ * (v 2 * v y) = v x ^ 2 := by
    rw [← map_mul, ← map_mul, hℓ, hnum]
  -- v(ℓ)² · v(2)² = v x
  have hkey : v ℓ ^ 2 * v 2 ^ 2 * v x ^ 3 = v x * v x ^ 3 := by
    calc v ℓ ^ 2 * v 2 ^ 2 * v x ^ 3 = (v ℓ * (v 2 * v y)) ^ 2 := by rw [← hy, mul_pow, mul_pow, ← mul_assoc]
      _ = v x * v x ^ 3 := by rw [hvl, ← pow_mul, ← pow_succ']
  have hkey' : v ℓ ^ 2 * v 2 ^ 2 = v x :=
    mul_right_cancel₀ (pow_ne_zero 3 hx0) hkey
  have hv22 : v 2 ^ 2 < 1 := pow_lt_one₀ zero_le hv2' two_ne_zero
  have hbig : v x < v ℓ ^ 2 := by
    by_contra hc; push Not at hc
    have : v x ≤ v x * v 2 ^ 2 := by
      calc v x = v ℓ ^ 2 * v 2 ^ 2 := hkey'.symm
        _ ≤ v x * v 2 ^ 2 := by gcongr
    have h' : v x * v 2 ^ 2 < v x * 1 := mul_lt_mul_of_pos_left hv22 hxpos
    rw [mul_one] at h'
    exact absurd (lt_of_le_of_lt this h') (lt_irrefl _)
  have hsmall : v (2 * x) < v ℓ ^ 2 := by
    rw [map_mul]
    calc v 2 * v x < 1 * v x := mul_lt_mul_of_pos_right hv2' hxpos
      _ = v x := one_mul _
      _ < v ℓ ^ 2 := hbig
  have hX : W.addX x x ℓ = ℓ ^ 2 - 2 * x := by simp [addX, h1, h2]; ring
  rw [hX, Valuation.map_sub_eq_of_lt_left _ (by rwa [map_pow]), map_pow]
  exact hbig

theorem not_isOfFinAddOrder_of_pole (h1 : W.a₁ = 0) (h2 : W.a₂ = 0) (h3 : W.a₃ = 0)
    (h4 : v W.a₄ ≤ 1) (h6 : v W.a₆ ≤ 1) (hv3 : v 3 = 1) (hv2 : 0 < v 2) (hv2' : v 2 < 1)
    {x y : F} (h : W.Nonsingular x y) (hx : 1 < v x) :
    ¬ IsOfFinAddOrder (Affine.Point.some x y h : W.Point) := by
  set Q : W.Point := .some x y h
  -- invariant: 2ᵏQ is affine with 1 < v x, and v x strictly grows under doubling
  have inv : ∀ k : ℕ, ∃ x y h, (2 ^ k • Q : W.Point) = .some x y h ∧ 1 < v x := by
    intro k; induction k with
    | zero => exact ⟨x, y, h, by simp [Q], hx⟩
    | succ k ih =>
      obtain ⟨a, b, hab, hk, ha⟩ := ih
      obtain ⟨a', b', hab', hd, hlt⟩ := dbl_pole v h1 h2 h3 h4 h6 hv3 hv2 hv2' hab ha
      refine ⟨a', b', hab', ?_, lt_trans ha hlt⟩
      rw [pow_succ, mul_nsmul, hk, two_nsmul, hd]
  have step : ∀ k, v (ptX (2 ^ k • Q)) < v (ptX (2 ^ (k + 1) • Q)) := by
    intro k
    obtain ⟨a, b, hab, hk, ha⟩ := inv k
    obtain ⟨a', b', hab', hd, hlt⟩ := dbl_pole v h1 h2 h3 h4 h6 hv3 hv2 hv2' hab ha
    have : (2 ^ (k + 1) • Q : W.Point) = .some a' b' hab' := by
      rw [pow_succ, mul_nsmul, hk, two_nsmul, hd]
    rw [hk, this]; exact hlt
  have hmono : StrictMono fun k => v (ptX (2 ^ k • Q)) := strictMono_nat_of_lt_succ step
  have hinj : Function.Injective fun k : ℕ => (2 ^ k • Q : W.Point) := by
    intro a b hab; exact hmono.injective (by simp only at hab ⊢; rw [hab])
  intro hfin
  have hfinite := hfin.finite_multiples
  refine Set.infinite_range_of_injective hinj (hfinite.subset ?_)
  rintro _ ⟨k, rfl⟩
  exact ⟨2 ^ k, rfl⟩

end Generic

section Example

/-- `y² = x³ − 2`. -/
def Wm2 : WeierstrassCurve ℚ := ⟨0, 0, 0, 0, -2⟩

instance : Wm2.IsElliptic := ⟨by
  rw [isUnit_iff_ne_zero]; simp [Wm2, WeierstrassCurve.Δ, WeierstrassCurve.b₂,
    WeierstrassCurve.b₄, WeierstrassCurve.b₆, WeierstrassCurve.b₈]⟩

lemma ns_pt : Wm2.toAffine.Nonsingular (129 / 100) (383 / 1000) := by
  rw [nonsingular_iff']
  refine ⟨by rw [equation_iff]; norm_num [Wm2], Or.inr ?_⟩
  simp [Wm2]

/-- `Q = (129/100, 383/1000) = −2·(3,5)` on `y² = x³ − 2`. -/
def Qm2 : Wm2.toAffine.Point := .some _ _ ns_pt

instance : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩

theorem Qm2_not_torsion : ¬ IsOfFinAddOrder Qm2 := by
  have hv2 : Rat.padicValuation 2 (2 : ℚ) = WithZero.exp (-1) := by
    simpa using Rat.padicValuation_self 2
  refine not_isOfFinAddOrder_of_pole (Rat.padicValuation 2) rfl rfl rfl
    (by simp [Wm2]) ?_ ?_ ?_ ?_ ns_pt ?_
  · simp [Wm2, hv2]
  · have : padicValRat 2 (3 : ℚ) = 0 := by
      rw [show (3 : ℚ) = ((3 : ℕ) : ℚ) by norm_num, padicValRat.of_nat]
      simp [padicValNat.eq_zero_of_not_dvd (show ¬ 2 ∣ 3 by norm_num)]
    simp [Rat.padicValuation, this]
  · simp [hv2]
  · simp [hv2]
  · have a : padicValRat 2 (129 : ℚ) = 0 := by
      rw [show (129 : ℚ) = ((129 : ℕ) : ℚ) by norm_num, padicValRat.of_nat,
        padicValNat.eq_zero_of_not_dvd (show ¬ 2 ∣ 129 by norm_num)]; rfl
    have b : padicValRat 2 (100 : ℚ) = 2 := by
      rw [show (100 : ℚ) = ((2 ^ 2 * 25 : ℕ) : ℚ) by norm_num, padicValRat.of_nat,
        padicValNat.mul (by norm_num) (by norm_num), padicValNat.prime_pow,
        padicValNat.eq_zero_of_not_dvd (show ¬ 2 ∣ 25 by norm_num)]; rfl
    simp [Rat.padicValuation, a, b]

theorem regulator_Qm2_pos : 0 < regulator ![Qm2] := by
  refine regulator_pos _ ?_
  rw [linearIndependent_iff]
  intro l hl
  refine Finsupp.ext fun i => ?_
  fin_cases i
  simp only [Finsupp.linearCombination_unique, Matrix.cons_val_fin_one] at hl
  by_contra hne
  exact Qm2_not_torsion (isOfFinAddOrder_iff_zsmul_eq_zero.mpr ⟨_, hne, hl⟩)

end Example

end BSD001
