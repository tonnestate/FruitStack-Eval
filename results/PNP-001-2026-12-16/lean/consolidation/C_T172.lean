-- theory/T172-backward-algebraic-refutation-lfc-duality-2026-11-30.md Z.20-21: "Three-gate identity: r_e + c r_d + (a+1) r_c + b(a² + a) + (c² + c) = e, expanded term by term. Correct, in F_2[a, b, c, d, e] without Boolean quotient. Note: e = c(a + c) = ab·a + ab ≡ 0 is constant."
-- ACHTUNG: r_c, r_d, r_e sind im Bericht nicht definiert (Owner-Nachricht, nicht im Repo). Hier REKONSTRUIERT als
-- r_c = c + ab, r_d = d + a + c, r_e = e + cd (d = a XOR c, e = c·d). Unter dieser Rekonstruktion gilt die Identität
-- in jedem kommutativen Ring der Charakteristik 2, und e ≡ 0 auf Booleschen Eingaben.
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination

namespace C_T172

theorem three_gate {R : Type} [CommRing R] (h2 : (2 : R) = 0) (a b c d e : R) :
    (e + c * d) + c * (d + a + c) + (a + 1) * (c + a * b) + b * (a ^ 2 + a) + (c ^ 2 + c) = e := by
  linear_combination (c * d + a * c + c ^ 2 + c + a ^ 2 * b + a * b) * h2

theorem e_const : ∀ a b : Bool, let c := a && b; let d := xor a c; (c && d) = false := by decide

end C_T172

#print axioms C_T172.three_gate
#print axioms C_T172.e_const
