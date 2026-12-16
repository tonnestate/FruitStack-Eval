-- T29-annealing-mechanism-falsification-2026-11-17.md, Z. 62: "y′=cos(2π·2^n t), y(0)=0: analytisch, Lipschitz-Konstante 0, ∫|y′| ≤ 1, y(1)=0; explizites Euler mit 2^k gleichen Schritten liefert exakt 1 für alle k ≤ n" (und: „0 erst ab k = n+1“)
/-
Formalisiert: Euler-Endwert Σ_{j<2^k} 2^{-k}·cos(2π·2^n·j/2^k); exakte Lösung y(t) = sin(2π2^n t)/(2π2^n).
Nicht formalisiert: „analytisch“ (trivial, ausgelassen).
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Algebra.Ring.GeomSum

namespace C_T029
open Real

/-- rechte Seite f(t, y) = cos(2π·2^n·t) (unabhängig von y) -/
noncomputable def f (n : ℕ) (t : ℝ) : ℝ := cos (2 * π * 2 ^ n * t)

/-- Endwert des expliziten Euler-Verfahrens mit 2^k gleichen Schritten, y_0 = 0 -/
noncomputable def euler (n k : ℕ) : ℝ := ∑ j ∈ Finset.range (2 ^ k), (1 / 2 ^ k : ℝ) * f n (j / 2 ^ k)

/-- exakte Lösung -/
noncomputable def y (n : ℕ) (t : ℝ) : ℝ := sin (2 * π * 2 ^ n * t) / (2 * π * 2 ^ n)

theorem euler_eq_one (n k : ℕ) (hk : k ≤ n) : euler n k = 1 := by
  unfold euler f
  have h2k : (2 : ℝ) ^ k ≠ 0 := by positivity
  have hterm : ∀ j : ℕ, cos (2 * π * 2 ^ n * ((j : ℝ) / 2 ^ k)) = 1 := by
    intro j
    have : 2 * π * 2 ^ n * ((j : ℝ) / 2 ^ k) = ((j * 2 ^ (n - k) : ℕ) : ℝ) * (2 * π) := by
      have hn : (2 : ℝ) ^ n = 2 ^ (n - k) * 2 ^ k := by
        rw [← pow_add, Nat.sub_add_cancel hk]
      rw [hn]; push_cast; field_simp
    rw [this, cos_nat_mul_two_pi]
  simp only [hterm, mul_one, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  push_cast; field_simp

theorem euler_succ_eq_zero (n : ℕ) : euler n (n + 1) = 0 := by
  unfold euler f
  have hterm : ∀ j : ℕ, cos (2 * π * 2 ^ n * ((j : ℝ) / 2 ^ (n + 1))) = (-1) ^ j := by
    intro j
    have : 2 * π * 2 ^ n * ((j : ℝ) / 2 ^ (n + 1)) = (j : ℝ) * π := by
      rw [pow_succ]; field_simp
    rw [this, cos_nat_mul_pi]
  simp only [hterm]
  rw [← Finset.mul_sum]
  have hg : ∑ i ∈ Finset.range (2 ^ (n + 1)), (-1 : ℝ) ^ i = 0 := by
    rw [geom_sum_eq (by norm_num : (-1 : ℝ) ≠ 1)]
    have : ((-1 : ℝ)) ^ (2 ^ (n + 1)) = 1 := by
      exact Even.neg_one_pow ⟨2 ^ n, by rw [pow_succ]; ring⟩
    rw [this]; simp
  rw [hg, mul_zero]

theorem y_zero (n : ℕ) : y n 0 = 0 := by simp [y]

theorem y_one (n : ℕ) : y n 1 = 0 := by
  unfold y
  have : 2 * π * 2 ^ n * (1 : ℝ) = ((2 ^ (n + 1) : ℕ) : ℝ) * π := by push_cast; ring
  rw [this, sin_nat_mul_pi, zero_div]

theorem y_deriv (n : ℕ) (t : ℝ) : HasDerivAt (y n) (f n t) t := by
  unfold y f
  have hc : (2 * π * 2 ^ n : ℝ) ≠ 0 := by positivity
  have h1 : HasDerivAt (fun t : ℝ => 2 * π * 2 ^ n * t) (2 * π * 2 ^ n) t := by
    simpa using (hasDerivAt_id t).const_mul (2 * π * 2 ^ n : ℝ)
  have h2 := (h1.sin).div_const (2 * π * 2 ^ n)
  convert h2 using 1
  field_simp

/-- Lipschitz-Konstante 0 in y: die rechte Seite hängt nicht von y ab. -/
theorem lipschitz_zero (n : ℕ) (t : ℝ) : LipschitzWith 0 (fun _ : ℝ => f n t) :=
  LipschitzWith.const _

theorem int_abs_deriv_le_one (n : ℕ) : ∫ t in (0 : ℝ)..1, |f n t| ≤ 1 := by
  have hc : Continuous fun t => |f n t| := by unfold f; fun_prop
  calc ∫ t in (0 : ℝ)..1, |f n t| ≤ ∫ _ in (0 : ℝ)..1, (1 : ℝ) := by
        apply intervalIntegral.integral_mono_on (by norm_num) (hc.intervalIntegrable _ _)
          (continuous_const.intervalIntegrable _ _)
        intro x _; unfold f; exact abs_cos_le_one _
    _ = 1 := by simp

end C_T029

#print axioms C_T029.euler_eq_one
#print axioms C_T029.euler_succ_eq_zero
#print axioms C_T029.y_zero
#print axioms C_T029.y_one
#print axioms C_T029.y_deriv
#print axioms C_T029.lipschitz_zero
#print axioms C_T029.int_abs_deriv_le_one
