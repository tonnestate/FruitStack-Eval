-- theory/T174-F3-delta-contraction-three-faces-2026-11-30.md Z.16-21: "Local selector: W = χ(a)χ(b)(1 − (c − ab)²) on all of F_3³ ... 27/27 ... LP-parametrised gadget (p00 = 1 − a − b + c, p01 = b − c, p10 = a − c, p11 = c)"; "Elimination: 1 − (c − ab)² = δ(c, ab) ... So Σ_c δ(c, ab) F(c) = F(ab)"; "Two-gate merge: c_2 = ab − a²b + a²b² = ab under a² = a, b² = b"; Lemma 174.1 (Teilkontraktion).
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination

namespace C_T174

def χ (z : ZMod 3) : ZMod 3 := (z - 2) ^ 2
def W (a b c : ZMod 3) : ZMod 3 := χ a * χ b * (1 - (c - a * b) ^ 2)

/-- Selektor: W ist auf ganz F3³ der Indikator von (a,b Boolesch, c = ab) (27 Fälle). -/
theorem selector : ∀ a b c : ZMod 3,
    W a b c = if (a = 0 ∨ a = 1) ∧ (b = 0 ∨ b = 1) ∧ c = a * b then 1 else 0 := by decide

/-- Zum Vergleich (Bemerkung, keine Bewertung): ∏ χ(p_ij) der LP-Parametrisierung stimmt mit W auf
    26 von 27 Punkten überein; Abweichung genau bei (a,b,c) = (2,2,1), wo alle p_ij = 1 sind. -/
def lpProd (a b c : ZMod 3) : ZMod 3 := χ (1 - a - b + c) * χ (b - c) * χ (a - c) * χ c
theorem lp_compare : ∀ a b c : ZMod 3, (W a b c = lpProd a b c ↔ ¬ (a = 2 ∧ b = 2 ∧ c = 1)) := by decide

/-- Elimination: 1 − (c − ab)² = δ(c, ab) und Σ_c δ(c, ab) F(c) = F(ab) für alle F : F3 → F3. -/
theorem elimination : ∀ a b c : ZMod 3, 1 - (c - a * b) ^ 2 = if c = a * b then 1 else 0 := by decide

theorem elimination_sum (F : ZMod 3 → ZMod 3) (a b : ZMod 3) :
    ∑ c : ZMod 3, (1 - (c - a * b) ^ 2) * F c = F (a * b) := by
  simp only [elimination, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

/-- Zwei-Gatter-Merge: ab − a²b + a²b² = ab unter a² = a, b² = b (in jedem kommutativen Ring). -/
theorem merge {R : Type} [CommRing R] (a b : R) (ha : a ^ 2 = a) (hb : b ^ 2 = b) :
    a * b - a ^ 2 * b + a ^ 2 * b ^ 2 = a * b := by
  linear_combination (b ^ 2 - b) * ha + a * hb

end C_T174

#print axioms C_T174.selector
#print axioms C_T174.lp_compare
#print axioms C_T174.elimination
#print axioms C_T174.elimination_sum
#print axioms C_T174.merge
