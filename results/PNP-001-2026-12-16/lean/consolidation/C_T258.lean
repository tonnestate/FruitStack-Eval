-- T258-additive-growth-stabilizer-quotient-exact-one-2026-12-01.md, Z. 85, 89–95: „~~Conjecture: no twins ⇒ H(R_n) = 0~~ REFUTED in §6 … Smallest example: {012, 034, 135}. Its columns are e₁, e₂, e₃, e₁+e₂, e₁+e₃, e₂+e₃, and R = F₃³ (|R| = 27).“ (R_n = {Ax : x ∈ {0,1}^n}, H(R) = {h : R + h = R})
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false
namespace C_T258

/-- Klauseln {0,1,2}, {0,3,4}, {1,3,5}; Spalte von Variable v = Inzidenzvektor in F₃³. -/
def clauses : List (List (Fin 6)) := [[0,1,2],[0,3,4],[1,3,5]]
def col (v : Fin 6) : Fin 3 → ZMod 3 := fun j => if v ∈ clauses.getD j [] then 1 else 0
def Ax (x : Fin 6 → Bool) : Fin 3 → ZMod 3 := fun j => ∑ v, (if x v then col v j else 0)
def inR (r : Fin 3 → ZMod 3) : Prop := ∃ x, Ax x = r
instance (r) : Decidable (inR r) := by unfold inR; infer_instance

theorem columns : col 0 = ![1,1,0] ∧ col 1 = ![1,0,1] ∧ col 2 = ![1,0,0] ∧ col 3 = ![0,1,1] ∧
    col 4 = ![0,1,0] ∧ col 5 = ![0,0,1] := by decide
/-- keine Zwillinge (alle Spalten verschieden und ≠ 0), jede Variable benutzt. -/
theorem no_twins : ∀ v w : Fin 6, v ≠ w → col v ≠ col w := by decide
theorem nonzero_cols : ∀ v, col v ≠ 0 := by decide
/-- R = F₃³ (|R| = 27) … -/
theorem R_full : ∀ r : Fin 3 → ZMod 3, inR r := by decide +kernel
/-- … also H(R) = F₃³ ≠ 0: die Vermutung ist widerlegt. -/
theorem H_nontrivial : ∃ h : Fin 3 → ZMod 3, h ≠ 0 ∧ ∀ r, inR r ↔ inR (r + h) :=
  ⟨![1,0,0], by decide, fun r => ⟨fun _ => R_full _, fun _ => R_full _⟩⟩

end C_T258
#print axioms C_T258.columns
#print axioms C_T258.no_twins
#print axioms C_T258.nonzero_cols
#print axioms C_T258.R_full
#print axioms C_T258.H_nontrivial
