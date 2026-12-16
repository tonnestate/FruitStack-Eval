/-
T363 §21.4 AND-Definition elimination (owner derivation 2026-12-05, Claude formalisation).
System over F₂, pointwise values: q* = u·v + p = 0, q_j = b_j + p·c_j = 0 (b_j, c_j, u, v free of p).
(E) exact elimination: (∃ p, q* = 0 ∧ ∀ j, q_j = 0) ↔ ∀ j, b_j + u·v·c_j = 0, witness p = u·v (bijective on solutions).
(D) degree control: if c_j = α + β·u + γ·v (as Boolean values) then u·v·c_j = (α+β+γ)·u·v.
Special case of §19 `elim_exact` with coefficient c* = 1.
-/
import Mathlib.Data.ZMod.Basic

namespace T363AD

lemma add_eq_zero_iff' : ∀ x y : ZMod 2, x + y = 0 ↔ y = x := by decide

theorem elim_and {ι : Type*} (u v : ZMod 2) (b c : ι → ZMod 2) :
    (∃ p : ZMod 2, u * v + p = 0 ∧ ∀ j, b j + p * c j = 0) ↔ ∀ j, b j + u * v * c j = 0 := by
  constructor
  · rintro ⟨p, hp, h⟩ j
    rw [add_eq_zero_iff'] at hp
    simpa [hp, mul_assoc] using h j
  · intro h
    exact ⟨u * v, (add_eq_zero_iff' _ _).2 rfl, fun j => by simpa [mul_assoc] using h j⟩

theorem deg_control : ∀ u v α β γ : ZMod 2,
    u * v * (α + β * u + γ * v) = (α + β + γ) * u * v := by decide

end T363AD
#print axioms T363AD.elim_and
#print axioms T363AD.deg_control
