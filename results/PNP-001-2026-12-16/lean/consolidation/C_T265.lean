-- T265-owner-v13-verification-and-domination-branch-2026-12-02.md, Z. 9: „Prop 9.23 (K(b) = (3^b + 3)/6; orbit size (3)_j; identical to T264.1)“ — K(b) siehe C_T264.orbit_count; hier: Orbitgröße einer Färbung mit j benutzten Farben = (3)_j = 3!/(3−j)!
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Algebra.Group.Action.Pi
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Powerset
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.IntervalCases

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false
namespace C_T265

open MulAction

/-- Punktweise Fixierer einer Farbmenge S: (3 − |S|)! Permutationen. -/
theorem fixer_card : ∀ S : Finset (Fin 3),
    (Finset.univ.filter fun g : Equiv.Perm (Fin 3) => ∀ a ∈ S, g a = a).card = Nat.factorial (3 - S.card) := by
  decide

open Classical in
theorem orbit_size (n : ℕ) (c : Fin n → Fin 3) :
    Fintype.card (orbit (Equiv.Perm (Fin 3)) c) = Nat.descFactorial 3 (Finset.univ.image c).card := by
  have hos := card_orbit_mul_card_stabilizer_eq_card_group (Equiv.Perm (Fin 3)) c
  have h6 : Fintype.card (Equiv.Perm (Fin 3)) = 6 := by rw [Fintype.card_perm]; rfl
  have hst : Fintype.card (stabilizer (Equiv.Perm (Fin 3)) c) =
      Nat.factorial (3 - (Finset.univ.image c).card) := by
    rw [← fixer_card, ← Fintype.card_subtype]
    apply Fintype.card_congr
    refine Equiv.subtypeEquivRight ?_
    intro g
    simp only [mem_stabilizer_iff, Finset.mem_image, Finset.mem_univ, true_and]
    constructor
    · rintro h a ⟨i, rfl⟩; exact congrFun h i
    · intro h; funext i; exact h _ ⟨i, rfl⟩
  rw [hst, h6] at hos
  have hj : (Finset.univ.image c).card ≤ 3 := by
    calc (Finset.univ.image c).card ≤ Finset.univ.card := Finset.card_le_univ _
      _ = 3 := by simp
  generalize (Finset.univ.image c).card = j at *
  interval_cases j <;> simp [Nat.factorial, Nat.descFactorial] at hos ⊢ <;> omega

end C_T265
#print axioms C_T265.fixer_card
#print axioms C_T265.orbit_size
