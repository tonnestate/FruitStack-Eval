-- T253-sufficient-certificate-bounds-and-quotient-scopes-2026-12-01.md, Z. 27–28: „B_max = 2^{n²/(2α^k)}, α = a+δ. Then B_max^{α^k} = 2^{n²/2} < n·2^{n²}. … The example a = 2, δ = 0.1, k = 2 gives 1/(2·4.41) = 0.113379.“
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum

set_option linter.all false
namespace C_T253

theorem budget (n α : ℝ) (k : ℕ) (hα : 0 < α) :
    ((2 : ℝ) ^ (n ^ 2 / (2 * α ^ k))) ^ (α ^ k) = (2 : ℝ) ^ (n ^ 2 / 2) := by
  rw [← Real.rpow_natCast α k, ← Real.rpow_mul (by norm_num)]
  congr 1
  have : (0 : ℝ) < α ^ (k : ℝ) := Real.rpow_pos_of_pos hα _
  field_simp
theorem lt_clock (n : ℝ) (hn : 1 ≤ n) : (2 : ℝ) ^ (n ^ 2 / 2) < n * (2 : ℝ) ^ (n ^ 2) := by
  have h1 : (2 : ℝ) ^ (n ^ 2 / 2) < (2 : ℝ) ^ (n ^ 2) :=
    Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by nlinarith)
  have h2 : (0 : ℝ) < (2 : ℝ) ^ (n ^ 2) := Real.rpow_pos_of_pos (by norm_num) _
  nlinarith
theorem example_value : (1 : ℝ) / (2 * (2 + 0.1) ^ 2) = 1 / (2 * 4.41) ∧
    |(1 : ℝ) / (2 * 4.41) - 0.113379| < 5e-7 := by
  constructor
  · norm_num
  · rw [abs_lt]; constructor <;> norm_num

end C_T253
#print axioms C_T253.budget
#print axioms C_T253.lt_clock
#print axioms C_T253.example_value
