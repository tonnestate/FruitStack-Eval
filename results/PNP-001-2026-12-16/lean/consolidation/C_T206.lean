-- T206-scaled-machine-run-joint-elimination-owner-experiment-2026-12-01.md, Z. 38–41: „(b) Residual / variables: 0.8% (T = 8), 2.2% (16), 3.3% (32), 3.8% (64). Residual growth per doubling of T: ×7, ×3.7, ×2.8. Variable growth: ×2.7, ×2.5, ×2.4. … the residual is about T^{1.5} over the measured range.“ (Tabelle Z. 17–23: Variablen 1 547 / 4 197 / 10 695 / 26 137 / 61 963; SAT-Rest 0 / 23–44 / 210–257 / 810–897 / 2 364–2 523)
-- OFFENE ANNAHME: Bezugsgröße des Rests (Spanne in Tabelle) ist im Bericht nicht definiert; Lesarten U/O/M/R getrennt formalisiert, R reproduziert alle Zahlen. „≈“ hat keine Toleranz im Bericht.
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

set_option linter.all false
namespace C_T206

/-- Interpretation M (Spannenmitte bei jedem T): 0.80 %, 2.18 %, 3.27 % stimmen; bei T = 64 ergibt sich 3.94 % (≠ 3.8 %). -/
theorem mid_ratios :
    (0.0075 : ℚ) ≤ (67/2) / 4197 ∧ (67/2) / 4197 < (0.0085 : ℚ) ∧
    (0.0215 : ℚ) ≤ (467/2) / 10695 ∧ (467/2) / 10695 < (0.0225 : ℚ) ∧
    (0.0325 : ℚ) ≤ (1707/2) / 26137 ∧ (1707/2) / 26137 < (0.0335 : ℚ) ∧
    (0.0385 : ℚ) ≤ (4887/2) / 61963 := by norm_num
/-- Interpretation R (T = 64 mit dem Rest 2 364 der Reduktionskette Z. 25): 3.8 % und ×2.8 stimmen. -/
theorem chain_ratio : (0.0375 : ℚ) ≤ 2364 / 61963 ∧ (2364 : ℚ) / 61963 < 0.0385 ∧
    (2.75 : ℚ) ≤ 2364 / (1707/2) ∧ (2364 : ℚ) / (1707/2) < 2.85 := by norm_num
/-- Restwachstum mit Spannenmitten: ×6.97, ×3.66, ×2.86 (letzter Wert rundet auf 2.9, nicht 2.8). -/
theorem mid_growth : (6.95 : ℚ) ≤ (467/2) / (67/2) ∧ (467/2 : ℚ) / (67/2) < 7.05 ∧
    (3.65 : ℚ) ≤ (1707/2) / (467/2) ∧ (1707/2 : ℚ) / (467/2) < 3.75 ∧
    (2.85 : ℚ) ≤ (4887/2) / (1707/2) := by norm_num
/-- Variablenwachstum ×2.7, ×2.5, ×2.4 entspricht den Fenstern 4→8, 8→16, 16→32 (32→64: ×2.37). -/
theorem var_growth : (2.65 : ℚ) ≤ 4197 / 1547 ∧ (4197 : ℚ) / 1547 < 2.75 ∧
    (2.45 : ℚ) ≤ 10695 / 4197 ∧ (10695 : ℚ) / 4197 < 2.55 ∧
    (2.35 : ℚ) ≤ 26137 / 10695 ∧ (26137 : ℚ) / 10695 < 2.45 ∧
    (2.35 : ℚ) ≤ 61963 / 26137 ∧ (61963 : ℚ) / 26137 < 2.45 := by norm_num

/-! ### Auflösung der Bezugsgröße (Owner-Auftrag 2026-12-05)
Der Bericht (Z. 38–41) nennt „Residual / variables“, die Tabelle (Z. 21–25) gibt den SAT-Rest aber als
Spanne (23–44, 210–257, 810–897, 2 364–2 523). Eine Definition des Rest-Repräsentanten fehlt im Bericht
→ OFFENE ANNAHME. Lesarten: U = untere Grenze, O = obere Grenze, M = Spannenmitte,
R = Mitte für T = 8, 16, 32 und 2 364 (Reduktionskette Z. 25) für T = 64.
Ergebnis: nur R reproduziert alle Zahlen des Berichts; U und O scheitern schon bei T = 8. -/

/-- Lesart U: 23/4197 = 0.55 % ≠ 0.8 %. -/
theorem lower_fails : (23 : ℚ) / 4197 < 0.0075 := by norm_num
/-- Lesart O: 44/4197 = 1.05 % ≠ 0.8 %. -/
theorem upper_fails : (0.0085 : ℚ) ≤ 44 / 4197 := by norm_num
/-- Lesart R reproduziert 0.8/2.2/3.3/3.8 % und ×7, ×3.7, ×2.8 (Rundung auf die angegebene Stelle). -/
theorem reading_R :
    ((0.0075 : ℚ) ≤ (67/2) / 4197 ∧ (67/2) / 4197 < (0.0085 : ℚ)) ∧
    ((0.0215 : ℚ) ≤ (467/2) / 10695 ∧ (467/2) / 10695 < (0.0225 : ℚ)) ∧
    ((0.0325 : ℚ) ≤ (1707/2) / 26137 ∧ (1707/2) / 26137 < (0.0335 : ℚ)) ∧
    ((0.0375 : ℚ) ≤ 2364 / 61963 ∧ (2364 : ℚ) / 61963 < 0.0385) ∧
    ((6.95 : ℚ) ≤ (467/2) / (67/2) ∧ (467/2 : ℚ) / (67/2) < 7.05) ∧
    ((3.65 : ℚ) ≤ (1707/2) / (467/2) ∧ (1707/2 : ℚ) / (467/2) < 3.75) ∧
    ((2.75 : ℚ) ≤ 2364 / (1707/2) ∧ (2364 : ℚ) / (1707/2) < 2.85) := by norm_num

/-! „≈ T^1.5“: Exponent e einer Verdopplung mit Faktor f ist e = log₂ f.
e ∈ [1.4, 1.6] ⇔ 2^7 ≤ f^5 ≤ 2^8. -/
/-- Lesart R: Verdopplung 8→16 (e ≈ 2.80) und 16→32 (e ≈ 1.87) liegen über 1.6; nur 32→64 (e ≈ 1.47) in [1.4, 1.6]. -/
theorem doublings_R :
    (2 : ℚ) ^ 8 < ((467/2) / (67/2)) ^ 5 ∧ (2 : ℚ) ^ 8 < ((1707/2) / (467/2)) ^ 5 ∧
    (2 : ℚ) ^ 7 ≤ (2364 / (1707/2)) ^ 5 ∧ (2364 / (1707/2) : ℚ) ^ 5 ≤ 2 ^ 8 := by norm_num
/-- Lesart M, letzte Verdopplung ebenfalls in [1.4, 1.6] (e ≈ 1.52). -/
theorem last_doubling_M : (2 : ℚ) ^ 7 ≤ ((4887/2) / (1707/2)) ^ 5 ∧ ((4887/2) / (1707/2) : ℚ) ^ 5 ≤ 2 ^ 8 := by
  norm_num
/-- Gesamter Messbereich T = 8 → 64 (drei Verdopplungen, Faktor r): mittlerer Exponent e = log₂ r / 3 > 1.9
    in JEDER Lesart (U, M, O, R), d. h. r^10 > 2^57. -/
theorem whole_range_exponent :
    (2 : ℚ) ^ 57 < (2364 / 23) ^ 10 ∧ (2 : ℚ) ^ 57 < ((4887/2) / (67/2)) ^ 10 ∧
    (2 : ℚ) ^ 57 < (2523 / 44) ^ 10 ∧ (2 : ℚ) ^ 57 < (2364 / (67/2)) ^ 10 := by norm_num

end C_T206
#print axioms C_T206.mid_ratios
#print axioms C_T206.chain_ratio
#print axioms C_T206.mid_growth
#print axioms C_T206.var_growth
#print axioms C_T206.lower_fails
#print axioms C_T206.upper_fails
#print axioms C_T206.reading_R
#print axioms C_T206.doublings_R
#print axioms C_T206.last_doubling_M
#print axioms C_T206.whole_range_exponent
