-- T236-pointwise-vs-global-separation-brute-force-2026-12-01.md, Z. 11, 13: „256 maps on 2 bits, 4096 affine maps on 3 bits, 33 792 start cases (4^4, 2^{9+3}, 256·4 + 4096·8)“; „43.02 % → 70.64 % at budget 3 (14 096 / 32 768, 23 147 / 32 768)“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Card
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false

namespace C_T236

theorem maps2 : Fintype.card ((Fin 2 → Bool) → (Fin 2 → Bool)) = 256 := by simp [Fintype.card_fun]
/-- Affine Abbildungen x ↦ Ax + b auf F_2^3: Parameter (A,b) ∈ F_2^{3×3} × F_2^3, 2^{9+3} = 4096 … -/
theorem affine_params : Fintype.card ((Fin 3 → Fin 3 → ZMod 2) × (Fin 3 → ZMod 2)) = 2 ^ (9 + 3) := by
  simp [Matrix, Fintype.card_fun, Fintype.card_prod, ZMod.card]
/-- … und verschiedene Parameter geben verschiedene Abbildungen (also 4096 affine Abbildungen). -/
theorem affine_injective (A A' : Matrix (Fin 3) (Fin 3) (ZMod 2)) (b b' : Fin 3 → ZMod 2)
    (h : ∀ x, A.mulVec x + b = A'.mulVec x + b') : A = A' ∧ b = b' := by
  have hb : b = b' := by simpa using h 0
  subst hb
  refine ⟨?_, rfl⟩
  ext i j
  have := congrFun (h (Pi.single j 1)) i
  simpa [Matrix.mulVec_single] using this
theorem start_cases : 256 * 4 + 4096 * 8 = 33792 ∧ 4 ^ 4 = 256 ∧ 2 ^ (9 + 3) = 4096 := by norm_num

/-- Prozentwerte (gerundet auf 2 Stellen). -/
theorem pct_global : (0.43015 : ℚ) ≤ 14096 / 32768 ∧ (14096 / 32768 : ℚ) < 0.43025 := by norm_num
theorem pct_pointwise : (0.70635 : ℚ) ≤ 23147 / 32768 ∧ (23147 / 32768 : ℚ) < 0.70645 := by norm_num

end C_T236
#print axioms C_T236.maps2
#print axioms C_T236.affine_params
#print axioms C_T236.affine_injective
#print axioms C_T236.start_cases
#print axioms C_T236.pct_global
#print axioms C_T236.pct_pointwise
