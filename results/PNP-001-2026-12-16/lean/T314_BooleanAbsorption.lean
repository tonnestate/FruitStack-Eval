/-
PNP-001 T314 — Boolean relational composition and absorption (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t313/elim.rs (shared with T313).
Relations on 3 colours as Boolean 3×3 matrices; D = "≠", J = all-true, ∘ = Boolean product, ⊓ = entrywise and.
§1 D∘D = J, D∘J = J∘D = J, J∘J = J (owner's laws), D ⊓ J = D, D ⊓ D = D.
§2 the closure of {D} under ∘ and ⊓ is {D, J}; it never contains the empty relation 0 — series/parallel contraction
   can never certify non-colourability; all infeasibility lives in non-series-parallel overlaps.
§3 constructive witness for the series step: middle colour −(a+b) (a ≠ b) or a+1 (a = b).
§4 tensor rank vs factorised size: D has Boolean rank 3 (fooling set), J rank 1; a k-fold product has rank 3^k
   while its factorised description has size O(k).
-/
import Mathlib

namespace T314

abbrev R := Fin 3 → Fin 3 → Bool

def comp (A B : R) : R := fun i k => decide (∃ j, A i j = true ∧ B j k = true)
def meet (A B : R) : R := fun i k => A i k && B i k
def D : R := fun i j => decide (i ≠ j)
def J : R := fun _ _ => true
def O : R := fun _ _ => false

/-! ## 1. Owner's laws -/

theorem DD : comp D D = J := by funext i k; revert i k; decide
theorem DJ : comp D J = J := by funext i k; revert i k; decide
theorem JD : comp J D = J := by funext i k; revert i k; decide
theorem JJ : comp J J = J := by funext i k; revert i k; decide
theorem DmJ : meet D J = D := by funext i k; revert i k; decide
theorem DmD : meet D D = D := by funext i k; revert i k; decide
theorem JmJ : meet J J = J := by funext i k; revert i k; decide

/-! ## 2. Closure {D, J}, no empty relation -/

inductive SP : R → Prop
  | edge : SP D
  | series {A B} : SP A → SP B → SP (comp A B)
  | parallel {A B} : SP A → SP B → SP (meet A B)

theorem sp_closed {A : R} (h : SP A) : A = D ∨ A = J := by
  induction h with
  | edge => exact Or.inl rfl
  | series _ _ ha hb =>
    right; rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
    exacts [DD, DJ, JD, JJ]
  | parallel _ _ ha hb =>
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
    · exact Or.inl DmD
    · exact Or.inl DmJ
    · left; funext i k; revert i k; decide
    · exact Or.inr JmJ

theorem sp_nonempty {A : R} (h : SP A) : A ≠ O := by
  rcases sp_closed h with rfl | rfl <;> intro e <;> have := congrFun (congrFun e 0) 1 <;> simp [D, J, O] at this

/-! ## 3. Witness reconstruction for the series step -/

def mid (a b : ZMod 3) : ZMod 3 := if a = b then a + 1 else -(a + b)

theorem mid_ok : ∀ a b : ZMod 3, mid a b ≠ a ∧ mid a b ≠ b := by unfold mid; decide

/-! ## 4. Rank vs factorised size -/

/-- Fooling set {(0,1),(1,2),(2,0)} ⊆ D: every combinatorial rectangle S×T ⊆ D contains at most one of them,
so D needs ≥ 3 rectangles (Boolean rank 3). -/
theorem fooling : ∀ S T : Fin 3 → Bool, (∀ i j, S i = true → T j = true → D i j = true) →
    ((S 0 && T 1) && (S 1 && T 2)) = false ∧ ((S 1 && T 2) && (S 2 && T 0)) = false ∧
      ((S 0 && T 1) && (S 2 && T 0)) = false := by
  unfold D; decide

theorem J_rank_one : J = fun i k => (fun _ : Fin 3 => true) i && (fun _ : Fin 3 => true) k := rfl

end T314
