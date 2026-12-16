-- T256-targeted-hard-function-route-f-star-2026-12-01.md, Z. 163, 332: „Q(λ) = λ₁λ₂λ₃ vanishes on all points of weight ≤ 2 but Q(1,1,1) = 1“; „D_v = ½(w² − Σ_u w_u²) one-pairs; with w = 8, (5,1,1,1) gives 18 and (3,3,2,0) gives 21“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option linter.all false
namespace C_T256

theorem Q_vanishes : ∀ l : Fin 3 → Bool,
    ((l 0).toNat + (l 1).toNat + (l 2).toNat ≤ 2) → (l 0).toNat * (l 1).toNat * (l 2).toNat = 0 := by decide
theorem Q_one : (1:ℕ) * 1 * 1 = 1 := rfl
def D (w : List ℚ) : ℚ := ((w.sum) ^ 2 - (w.map (· ^ 2)).sum) / 2
theorem D_5111 : D [5,1,1,1] = 18 := by norm_num [D]
theorem D_3320 : D [3,3,2,0] = 21 := by norm_num [D]
/-- D_v zählt genau die Einspaare in verschiedenen Fasern: Σ_{u<u'} w_u w_{u'}. -/
theorem D_pairs (a b c d : ℚ) : D [a,b,c,d] = a*b + a*c + a*d + b*c + b*d + c*d := by
  simp [D]; ring

end C_T256
#print axioms C_T256.Q_vanishes
#print axioms C_T256.D_5111
#print axioms C_T256.D_3320
#print axioms C_T256.D_pairs
