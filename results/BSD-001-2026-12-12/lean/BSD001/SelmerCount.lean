/-
BSD-001 · O-SEL-1: the finite-group kernel/cokernel count behind
  r = dim Sel_p − dim Ш[p] − dim E(ℚ)[p]
(For finite T: |T/fT| = |ker f|; applied to f = p• on the finite group E(ℚ)_tors; finiteness of Ш is not used.)
Pure group theory; does NOT use or prove Mordell–Weil or finiteness of Ш.
-/
import Mathlib

namespace BSD001

/-- For an endomorphism `f` of a finite abelian group, `|coker f| = |ker f|`. -/
theorem card_coker_eq_card_ker {T : Type*} [AddCommGroup T] [Finite T] (f : T →+ T) :
    Nat.card (T ⧸ f.range) = Nat.card f.ker := by
  have h1 := AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup f.range
  have h2 := AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup f.ker
  rw [Nat.card_congr (QuotientAddGroup.quotientKerEquivRange f).toEquiv] at h2
  have hpos : 0 < Nat.card f.range := Nat.card_pos
  have : Nat.card (T ⧸ f.range) * Nat.card f.range = Nat.card f.ker * Nat.card f.range := by
    rw [← h1, h2, mul_comm]
  exact Nat.eq_of_mul_eq_mul_right hpos this

end BSD001

#print axioms BSD001.card_coker_eq_card_ker
