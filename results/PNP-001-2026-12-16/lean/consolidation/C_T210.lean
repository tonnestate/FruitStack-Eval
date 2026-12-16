-- T210-relational-existence-positive-1in3-2026-12-01.md, Z. 12: „Fano: 3Σx_i = 7 ⇒ 0 ≡ 1 (mod 3); semi-join / arc consistency reaches a fixpoint without refuting“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false

namespace C_T210

def fano : List (Fin 7 × Fin 7 × Fin 7) := [(0,1,2),(0,3,4),(0,5,6),(1,3,5),(1,4,6),(2,3,6),(2,4,5)]
/-- Summe aller 7 Klauseln = 3 Σ x_i = 0 über F_3 (jede Variable in genau 3 Geraden). -/
theorem sum_lines : ∀ x : Fin 7 → ZMod 3,
    (fano.map fun l => x l.1 + x l.2.1 + x l.2.2).sum = 3 * (x 0 + x 1 + x 2 + x 3 + x 4 + x 5 + x 6) := by
  intro x; simp [fano]; ring
theorem occurrences : ∀ v : Fin 7, (fano.filter fun l => l.1 = v ∨ l.2.1 = v ∨ l.2.2 = v).length = 3 := by decide
/-- Daher hat Ax = 1 keine Lösung über F_3 (7 ≡ 1 ≠ 0): Widerlegung. -/
theorem fano_no_F3_solution : ∀ x : Fin 7 → ZMod 3, ¬ fano.all (fun l => x l.1 + x l.2.1 + x l.2.2 == 1) := by
  decide +kernel
/-- Arc-Konsistenz: volle Domänen {0,1} sind ein Fixpunkt (jeder Wert jeder Variablen jeder Klausel hat
    einen Träger in R = {100, 010, 001}); keine Domäne wird geleert. -/
def R : List (Bool × Bool × Bool) := [(true,false,false),(false,true,false),(false,false,true)]
theorem arc_consistent : ∀ b : Bool, (R.any fun t => t.1 == b) ∧ (R.any fun t => t.2.1 == b) ∧ (R.any fun t => t.2.2 == b) := by
  decide

end C_T210
#print axioms C_T210.sum_lines
#print axioms C_T210.occurrences
#print axioms C_T210.fano_no_F3_solution
#print axioms C_T210.arc_consistent
