-- T266-owner-v14-verification-and-tt-counting-2026-12-02.md, Z. 10: „Prop 9.27 (MI-1): The three one-hot products sum to a+b+c−2(ab+ac+bc)+3abc; reduced mod 2 this is a⊕b⊕c⊕abc.“
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring

set_option linter.all false
namespace C_T266

theorem one_hot_sum {R : Type} [CommRing R] (a b c : R) :
    a * (1 - b) * (1 - c) + (1 - a) * b * (1 - c) + (1 - a) * (1 - b) * c
      = a + b + c - 2 * (a * b + a * c + b * c) + 3 * a * b * c := by ring
theorem mod2 : ∀ a b c : ZMod 2,
    a + b + c - 2 * (a * b + a * c + b * c) + 3 * a * b * c = a + b + c + a * b * c := by decide

end C_T266
#print axioms C_T266.one_hot_sum
#print axioms C_T266.mod2
