/-
Register row 8 (Claude, 2026-12-05): existential (Davis–Putnam) elimination of p over F₂ without
functional dependence.  For constraints p·x_i = 0 and (1+p)·y_j = 0:
  (∃ p, ∀ i, p x_i = 0 ∧ ∀ j, (1+p) y_j = 0)  ⇔  ∀ i j, x_i y_j = 0.
Degree stays ≤ 2 for affine x, y; the number of constraints becomes |I|·|J| (quadratic growth);
the solution COUNT is not preserved (x = y = 0 admits both p), only the projection.
-/
import Mathlib.Data.ZMod.Basic

namespace REG8

lemma z2cases : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide

theorem exists_elim {I J : Type*} (x : I → ZMod 2) (y : J → ZMod 2) :
    (∃ p : ZMod 2, (∀ i, p * x i = 0) ∧ (∀ j, (1 + p) * y j = 0)) ↔ ∀ i j, x i * y j = 0 := by
  constructor
  · rintro ⟨p, hx, hy⟩ i j
    rcases z2cases p with rfl | rfl
    · have := hy j; simp at this; simp [this]
    · have := hx i; simp at this; simp [this]
  · intro h
    by_cases hx : ∀ i, x i = 0
    · exact ⟨1, fun i => by simp [hx i], fun j => by
        rw [show (1 : ZMod 2) + 1 = 0 from rfl, zero_mul]⟩
    · push Not at hx
      obtain ⟨i, hi⟩ := hx
      have hi1 : x i = 1 := (z2cases _).resolve_left hi
      exact ⟨0, fun _ => zero_mul _, fun j => by
        have := h i j; rw [hi1, one_mul] at this; simp [this]⟩

/-- the owner's instance: ∃p (p x = 0 ∧ (1+p) y = 0) ⇔ x y = 0; at x = y = 0 both p work -/
theorem instance2 : ∀ x y : ZMod 2,
    (∃ p : ZMod 2, p * x = 0 ∧ (1 + p) * y = 0) ↔ x * y = 0 := by decide

theorem not_functional : (0 : ZMod 2) * 0 = 0 ∧ (1 + 0 : ZMod 2) * 0 = 0 ∧
    (1 : ZMod 2) * 0 = 0 ∧ (1 + 1 : ZMod 2) * 0 = 0 := by decide

end REG8

#print axioms REG8.exists_elim
#print axioms REG8.instance2
