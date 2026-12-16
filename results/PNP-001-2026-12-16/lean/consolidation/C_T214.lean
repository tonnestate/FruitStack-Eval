-- T214-residual-bound-plus-orbit-divisibility-witness-2026-12-01.md, Tabelle Z. ~17–21: „K₄: |A|=256, Ord1 768/13≈59.08, Ord2 192/43<6; K₅: 1024, 512/3≈170.67, 1024/201<6; K₆: 4096, 512, 2179/280≈7.78>6, Ord3 0“ — nur die arithmetischen Vergleiche; die Residualwerte selbst (Pseudoinverse über T138-Kodierung) sind nicht formalisiert
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

set_option linter.all false
namespace C_T214

theorem comparisons :
    (59.075 : ℚ) ≤ 768/13 ∧ (768/13 : ℚ) < 59.085 ∧ (192/43 : ℚ) < 6 ∧
    (170.665 : ℚ) ≤ 512/3 ∧ (512/3 : ℚ) < 170.675 ∧ (1024/201 : ℚ) < 6 ∧
    (7.775 : ℚ) ≤ 2179/280 ∧ (2179/280 : ℚ) < 7.785 ∧ (6 : ℚ) < 2179/280 ∧
    (256 : ℕ) = 4^4 ∧ (1024 : ℕ) = 4^5 ∧ (4096 : ℕ) = 4^6 := by norm_num
/-- Ordnung-2-Residuen 4.47 → 5.09 → 7.78 (Z. 25). -/
theorem order2_growth : (4.465 : ℚ) ≤ 192/43 ∧ (192/43 : ℚ) < 4.475 ∧ (5.085 : ℚ) ≤ 1024/201 ∧ (1024/201 : ℚ) < 5.095 := by
  norm_num

end C_T214
#print axioms C_T214.comparisons
#print axioms C_T214.order2_growth
