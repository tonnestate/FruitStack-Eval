-- T241-minimal-causal-cell-witnesses-enumeration-2026-12-01.md, Z. 13–15: „36 one-state + 10 000 two-state machines; 1 528 accepting (6 + 1 522)“; „Two-state table (time: count, cone, …): 1: 1000, 4 · 2: 400, 9 · 3: 80, 16 · 4: 28, 25 · 5: 4, 36 · 6: 10, 49“; „Total 10 214 cone cells → 5 000 witness cells (−51.05 %) | CORRECTED: the run gives 4 966 witness cells (sum of the per-time sums 2000+1672+576+350+82+286), i.e. −51.38 %. Cone total 10 214 confirmed“
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

set_option linter.all false
namespace C_T241

theorem accepting : 6 + 1522 = 1528 ∧ 1000 + 400 + 80 + 28 + 4 + 10 = 1522 := by decide
/-- Kegelsumme aus der Tabelle (Anzahl · Kegelgröße; Kegel (t+1)²). -/
theorem cone_total : 1000*4 + 400*9 + 80*16 + 28*25 + 4*36 + 10*49 = 10214 ∧
    (List.range 6).map (fun t => (t + 2) ^ 2) = [4, 9, 16, 25, 36, 49] := by decide
/-- Korrektur bestätigt: Zeugensumme 4 966 (nicht 5 000); −51.38 % bzw. Eigentümerwert −51.05 % gehört zu 5 000. -/
theorem witness_total : 2000 + 1672 + 576 + 350 + 82 + 286 = 4966 ∧ (4966 : ℕ) ≠ 5000 := by decide
theorem percentages : (0.51375 : ℚ) ≤ 1 - 4966/10214 ∧ 1 - (4966 : ℚ)/10214 < 0.51385 ∧
    (0.51045 : ℚ) ≤ 1 - 5000/10214 ∧ 1 - (5000 : ℚ)/10214 < 0.51055 := by norm_num
/-- Minimalzeugen je t mit Anzahl verträglich (min·Anzahl ≤ Summe ≤ max·Anzahl). -/
theorem per_time_bounds : 2*1000 ≤ 2000 ∧ 2000 ≤ 2*1000 ∧ 4*400 ≤ 1672 ∧ 1672 ≤ 5*400 ∧ 6*80 ≤ 576 ∧ 576 ≤ 9*80 ∧
    11*28 ≤ 350 ∧ 350 ≤ 14*28 ∧ 18*4 ≤ 82 ∧ 82 ≤ 23*4 ∧ 25*10 ≤ 286 ∧ 286 ≤ 33*10 := by decide

end C_T241
#print axioms C_T241.accepting
#print axioms C_T241.cone_total
#print axioms C_T241.witness_total
#print axioms C_T241.percentages
#print axioms C_T241.per_time_bounds
