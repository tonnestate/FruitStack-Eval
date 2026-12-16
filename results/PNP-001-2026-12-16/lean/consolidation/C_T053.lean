-- T53-formal-semantic-existential-qe-2026-11-27.md, Z. 52-55: "Φ(R)(x)=N_even(x)-N_odd(x) (mod 3), NICHT ±#fib mod 3 (Bsp.: ein freies Boolesches y: Σ_{y∈F3}(y-2)=0 trotz 2 Erweiterungen)"
/-
Formalisiert nur das Beispiel: Σ_{y∈F3}(y−2) = 0 in ZMod 3, während die Anzahl Boolescher Erweiterungen 2 ≢ 0 (mod 3) ist,
und die Gewichte (y−2) auf y ∈ {0,1} sind (−1)^y (Vorzeichen nach Parität). Die allgemeine Formel ist NICHT formalisiert.
-/
import Mathlib.Data.ZMod.Basic

namespace C_T053

theorem example_sum : (0 - 2 : ZMod 3) + (1 - 2) + (2 - 2) = 0 := by decide
theorem weights_are_signs : ((0 : ZMod 3) - 2 = 1) ∧ ((1 : ZMod 3) - 2 = -1) := by decide
theorem two_extensions_nonzero : (2 : ZMod 3) ≠ 0 := by decide
/-- N_even − N_odd = 1 − 1 = 0 für ein freies y -/
theorem neven_minus_nodd : (1 : ZMod 3) - 1 = 0 := by decide

end C_T053

#print axioms C_T053.example_sum
#print axioms C_T053.weights_are_signs
#print axioms C_T053.two_extensions_nonzero
#print axioms C_T053.neven_minus_nodd
