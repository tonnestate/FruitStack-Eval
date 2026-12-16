-- T64-audit-register-and-verification-gate-2026-11-28.md, Z. 10, 19: "T38 O4 Attainability WIDERLEGT (4 Klassen, Fasern {1,2,3},{4}: Schranke 1 Bit, nötig 2)" / "SYN-cc1f…: {e}∪r_S abhängig ⇔ e∈span(r_S) (Gegenbsp. r1=(1,0,0), r2=(0,1,0), r3=(1,1,0), e=(0,0,1))"
/-
(1) 4 Klassen, 2 Fasern {1,2,3},{4}: Durchschnittsschranke ⌈log₂(4/2)⌉ = 1 Bit; drei Klassen in einer Faser brauchen ⌈log₂3⌉ = 2 Bit:
    keine injektive Abbildung von 3 Klassen auf 1-Bit-Tags, wohl aber auf 2-Bit-Tags.
(2) Über ℚ: {e, r1, r2, r3} linear abhängig (r1 + r2 − r3 = 0), aber e ∉ span{r1,r2,r3} (dritte Koordinate).
-/
import Mathlib.Algebra.Module.Pi
import Mathlib.Data.Fin.VecNotation
import Mathlib.LinearAlgebra.Span.Basic

import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Data.Fintype.Card

namespace C_T064

theorem avg_bound_one_bit : 4 / 2 ≤ 2 ^ 1 ∧ ¬ (4 / 2 ≤ 2 ^ 0) := by decide
theorem fibre_needs_two_bits : 3 ≤ 2 ^ 2 ∧ ¬ (3 ≤ 2 ^ 1) := by decide
theorem no_injective_one_bit : ¬ ∃ τ : Fin 3 → Fin 2, Function.Injective τ := by
  rintro ⟨τ, hτ⟩; have := Fintype.card_le_of_injective τ hτ; simp at this
theorem injective_two_bits : ∃ τ : Fin 3 → Fin 4, Function.Injective τ := ⟨Fin.castLE (by decide), Fin.castLE_injective _⟩

def r1 : Fin 3 → ℚ := ![1, 0, 0]
def r2 : Fin 3 → ℚ := ![0, 1, 0]
def r3 : Fin 3 → ℚ := ![1, 1, 0]
def e : Fin 3 → ℚ := ![0, 0, 1]
/-- nichttriviale Relation 0·e + 1·r1 + 1·r2 − 1·r3 = 0 -/
theorem dependent : (0 : ℚ) • e + (1 : ℚ) • r1 + (1 : ℚ) • r2 + (-1 : ℚ) • r3 = 0 := by
  ext i; fin_cases i <;> simp [e, r1, r2, r3]
theorem e_not_in_span : e ∉ Submodule.span ℚ ({r1, r2, r3} : Set (Fin 3 → ℚ)) := by
  intro h
  have key : ∀ v ∈ Submodule.span ℚ ({r1, r2, r3} : Set (Fin 3 → ℚ)), v 2 = 0 := by
    intro v hv
    induction hv using Submodule.span_induction with
    | mem x hx =>
      rcases hx with rfl | rfl | rfl <;> simp [r1, r2, r3]
    | zero => simp
    | add x y _ _ hx hy => simp [hx, hy]
    | smul a x _ hx => simp [hx]
  have := key e h
  simp [e] at this

end C_T064

#print axioms C_T064.avg_bound_one_bit
#print axioms C_T064.fibre_needs_two_bits
#print axioms C_T064.no_injective_one_bit
#print axioms C_T064.injective_two_bits
#print axioms C_T064.dependent
#print axioms C_T064.e_not_in_span
