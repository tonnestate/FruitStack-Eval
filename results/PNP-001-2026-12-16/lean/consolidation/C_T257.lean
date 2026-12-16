-- T257-synthesis-conditional-diagonal-theorem-open-statement-W-2026-12-01.md, §9 Z. ~159: „Single clause. 3 of 8 assignments satisfy it. One Grover iteration raises the success probability from 3/8 to 27/32 = 84.375% (marked 0.84375, unmarked 0.15625).“
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option linter.all false
namespace C_T257

theorem three_of_eight : (Finset.univ.filter fun x : Fin 3 → Bool =>
    (x 0).toNat + (x 1).toNat + (x 2).toNat = 1).card = 3 := by decide
/-- Grover-Iteration als Drehung um 2θ: nach einer Iteration Erfolg sin²(3θ), mit sin²θ = 3/8. -/
theorem grover (θ : ℝ) (h : Real.sin θ ^ 2 = 3 / 8) : Real.sin (3 * θ) ^ 2 = 27 / 32 := by
  rw [Real.sin_three_mul]
  have : (3 * Real.sin θ - 4 * Real.sin θ ^ 3) ^ 2 = Real.sin θ ^ 2 * (3 - 4 * Real.sin θ ^ 2) ^ 2 := by ring
  rw [this, h]; norm_num
theorem values : (27 / 32 : ℝ) = 0.84375 ∧ 1 - (27 / 32 : ℝ) = 0.15625 := by norm_num

end C_T257
#print axioms C_T257.three_of_eight
#print axioms C_T257.grover
#print axioms C_T257.values
