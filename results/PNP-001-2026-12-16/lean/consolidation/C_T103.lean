-- theory/T103-hrubes-thm7-and-EGLT-translation-2026-11-29.md Z.7 (A.1): "(z-2)^2 over F_3 is the indicator [z in {0,1}] on F_3 (= UBIT_0+UBIT_1); Q_B is the indicator of 'all z_i Boolean' on F_3^k, and on the cube {0,1}^k it is identically 1" und Z.15 (C/P5): "over F_3, UBIT_2(x) = 2x(x-1) = -x(x-1) = 1-(x-2)^2 and UBIT_0+UBIT_1 = (x-2)^2 = indicator[x in {0,1}]".
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Fin

namespace C_T103

/-- Lagrange-Selektoren über F3 (Nenner invertiert: 1/2 = 2, 1/(-1) = -1). -/
def ubit0 (x : ZMod 3) : ZMod 3 := 2 * (x - 1) * (x - 2)
def ubit1 (x : ZMod 3) : ZMod 3 := -(x * (x - 2))
def ubit2 (x : ZMod 3) : ZMod 3 := 2 * x * (x - 1)

theorem ubit_is_indicator : ∀ x j : ZMod 3,
    (if j = 0 then ubit0 x else if j = 1 then ubit1 x else ubit2 x) = if x = j then 1 else 0 := by decide

/-- C (P5): UBIT_2 = 2x(x-1) = -x(x-1) = 1-(x-2)², UBIT_0+UBIT_1 = (x-2)² = [x ∈ {0,1}]. -/
theorem p5 : ∀ x : ZMod 3, ubit2 x = -x * (x - 1) ∧ ubit2 x = 1 - (x - 2) ^ 2 ∧
    ubit0 x + ubit1 x = (x - 2) ^ 2 ∧ (x - 2) ^ 2 = if x = 0 ∨ x = 1 then 1 else 0 := by decide

/-- A.1: Q_B(z) = ∏ (z_i - 2)² ist der Indikator "alle z_i Boolesch" auf F3^k (jedes k). -/
theorem qb_indicator (k : ℕ) (z : Fin k → ZMod 3) :
    ∏ i, (z i - 2) ^ 2 = if ∀ i, z i = 0 ∨ z i = 1 then 1 else 0 := by
  have h : ∀ i, (z i - 2) ^ 2 = if z i = 0 ∨ z i = 1 then 1 else 0 := fun i => (p5 (z i)).2.2.2
  simp only [h]
  split_ifs with hall
  · exact Finset.prod_eq_one (fun i _ => if_pos (hall i))
  · push_neg at hall; obtain ⟨i, hi⟩ := hall
    exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg (by tauto))

/-- A.1: auf dem Würfel {0,1}^k ist Q_B identisch 1. -/
theorem qb_cube (k : ℕ) (b : Fin k → Bool) : ∏ i, ((if b i then 1 else 0 : ZMod 3) - 2) ^ 2 = 1 := by
  rw [qb_indicator]; rw [if_pos]; intro i; cases b i <;> simp

end C_T103

#print axioms C_T103.ubit_is_indicator
#print axioms C_T103.p5
#print axioms C_T103.qb_indicator
#print axioms C_T103.qb_cube
