-- T243-symbol-set-cell-certificates-2026-12-01.md, Z. 16–27: Tabelle „t = 1..6: 1000/2000/2000/0; 400/1672/1672/0; 80/576/538/24; 28/350/279/28; 4/82/64/4; 10/286/205/10; Σ 1522/4966/4758/66“; „Saving: 4.2 % overall; per t ≥ 3: 6.6 %, 20.3 %, 22.0 %, 28.3 %“ — Konsistenz der Summenzeile und Ableitung der Prozentwerte aus der Tabelle
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

set_option linter.all false
namespace C_T243

theorem sigma_row : 1000+400+80+28+4+10 = 1522 ∧ 2000+1672+576+350+82+286 = 4966 ∧
    2000+1672+538+279+64+205 = 4758 ∧ 0+0+24+28+4+10 = 66 := by decide
theorem savings :
    (0.0415 : ℚ) ≤ 1 - 4758/4966 ∧ 1 - (4758 : ℚ)/4966 < 0.0425 ∧
    (0.0655 : ℚ) ≤ 1 - 538/576 ∧ 1 - (538 : ℚ)/576 < 0.0665 ∧
    (0.2025 : ℚ) ≤ 1 - 279/350 ∧ 1 - (279 : ℚ)/350 < 0.2035 ∧
    (0.2195 : ℚ) ≤ 1 - 64/82 ∧ 1 - (64 : ℚ)/82 < 0.2205 ∧
    (0.2825 : ℚ) ≤ 1 - 205/286 ∧ 1 - (205 : ℚ)/286 < 0.2835 := by norm_num

end C_T243
#print axioms C_T243.sigma_row
#print axioms C_T243.savings
