-- theory/T141-exact-projection-self-completion-limits-2026-11-29.md Z.14-18 (§1): "∃a ∀i q_i = 0 ⇔ (∀i u_i = 0) ∨ (∀i v_i = 0) ⇔ ∀i,j u_i v_j = 0, pointwise on {0,1}^d. Identity in the polynomial ring F₂[a,y] (q_i = u_i + a(u_i+v_i)): u_i v_j = (1+a) v_j q_i + a u_i q_j + (a²+a)(u_i u_j + v_i v_j)." und Z.26-31 (§2): "F(x,y)=∏(1+x_i+y_i)=[x=y]".
-- §1: Äquivalenz für beliebig viele i (Boolesch), Identität in jedem kommutativen Ring der Charakteristik 2 (also in F₂[a,u,v]).
-- §2: nur F = [x=y] punktweise (beliebiges n); OBDD-Breiten, Monomzahl 3ⁿ, Gatterzahl NICHT formalisiert.
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Fin

namespace C_T141

theorem projection {ι : Type} (u v : ι → Bool) :
    ((∃ a : Bool, ∀ i, (if a then v i else u i) = false) ↔ ((∀ i, u i = false) ∨ (∀ i, v i = false))) ∧
    (((∀ i, u i = false) ∨ (∀ i, v i = false)) ↔ ∀ i j, (u i && v j) = false) := by
  constructor
  · constructor
    · rintro ⟨a, h⟩; cases a
      · exact Or.inl (fun i => by simpa using h i)
      · exact Or.inr (fun i => by simpa using h i)
    · rintro (h | h)
      · exact ⟨false, fun i => by simpa using h i⟩
      · exact ⟨true, fun i => by simpa using h i⟩
  · constructor
    · rintro (h | h) i j <;> simp [h]
    · intro h
      by_contra hc; push_neg at hc; obtain ⟨⟨i, hi⟩, ⟨j, hj⟩⟩ := hc
      have := h i j; simp_all

theorem identity {R : Type} [CommRing R] (h2 : (2 : R) = 0) (a ui vi uj vj : R) :
    ui * vj = (1 + a) * vj * (ui + a * (ui + vi)) + a * ui * (uj + a * (uj + vj)) +
      (a ^ 2 + a) * (ui * uj + vi * vj) := by
  linear_combination (-(a + a ^ 2) * ui * vj - (a + a ^ 2) * (ui * uj + vi * vj)) * h2

theorem eq_indicator (n : ℕ) (x y : Fin n → ZMod 2) :
    ∏ i, (1 + x i + y i) = if x = y then 1 else 0 := by
  have h : ∀ i, (1 + x i + y i) = if x i = y i then 1 else 0 := by
    intro i; generalize x i = p; generalize y i = q; revert p q; decide
  simp only [h]
  split_ifs with hxy
  · subst hxy; exact Finset.prod_eq_one (fun i _ => if_pos rfl)
  · obtain ⟨i, hi⟩ : ∃ i, x i ≠ y i := by by_contra hc; push_neg at hc; exact hxy (funext hc)
    exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)

end C_T141

#print axioms C_T141.projection
#print axioms C_T141.identity
#print axioms C_T141.eq_indicator
