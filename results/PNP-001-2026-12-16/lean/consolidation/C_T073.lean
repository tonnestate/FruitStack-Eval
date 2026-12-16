-- T73-constructive-merge-level-elimination-2026-11-28.md, Z. 20, 74-75: "d'=2^{⌈(n-k)/h⌉}<=d_max mit d'^h=N/b exakt" — WIDERLEGT (d' kann d_max überschreiten); Reparatur nichtuniforme Arität
/-
Gegenbeispiel (ganzzahlig): d_max = 3, n−k = 3 (N/b = 8): h = ⌈log_3 8⌉ = 2 (3^1 < 8 ≤ 3^2), d' = 2^{⌈3/2⌉} = 4 > 3 und d'^h = 16 ≠ 8.
Reparatur (Beispiel): ⌊log₂ 3⌋ = 1 (2^1 ≤ 3 < 2^2), h = ⌈3/1⌉ = 3, e_i = 1, d_i = 2 ≤ 3, Π d_i = 8 = N/b.
-/
import Mathlib.Data.Nat.Basic

namespace C_T073

theorem refutation :
    (3 ^ 1 < 2 ^ 3 ∧ 2 ^ 3 ≤ 3 ^ 2) ∧ (3 + 2 - 1) / 2 = 2 ∧ 2 ^ 2 = 4 ∧ 4 > 3 ∧ 4 ^ 2 ≠ 2 ^ 3 := by decide
theorem repair_example : (2 ^ 1 ≤ 3 ∧ 3 < 2 ^ 2) ∧ (3 + 1 - 1) / 1 = 3 ∧ 2 ≤ 3 ∧ 2 * 2 * 2 = 2 ^ 3 := by decide

end C_T073

#print axioms C_T073.refutation
#print axioms C_T073.repair_example
