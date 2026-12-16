-- T17-prop73-audit-2026-11-17.md, Z. 19: "k=128: q=42, r=44, T=946, T−k=818 ≥ d=163; Bedingungen für 128 ≤ k ≤ 200 000 geprüft"
/-
Formalisiert nur die im Bericht stehenden Zahlen bei k = 128: T = C(q+2,2) (Bericht Z. 15, Prop 4.3) = 946,
T − k = 818 ≥ d = 163, r − 1 ≥ k/4, d − 1 ≥ k²/200 (letztere als ganzzahlige Ungleichungen 4(r−1) ≥ k, 200(d−1) ≥ k²).
Die Formeln für q(k), r(k), d(k) stehen nicht im Bericht; der Bereich 128 ≤ k ≤ 200 000 ist daher NICHT formalisiert.
-/
import Mathlib.Data.Nat.Choose.Basic

namespace C_T017

theorem params_k128 :
    let k := 128; let q := 42; let r := 44; let d := 163; let T := Nat.choose (q + 2) 2
    T = 946 ∧ T - k = 818 ∧ T - k ≥ d ∧ 4 * (r - 1) ≥ k ∧ 200 * (d - 1) ≥ k ^ 2 := by decide

end C_T017

#print axioms C_T017.params_k128
