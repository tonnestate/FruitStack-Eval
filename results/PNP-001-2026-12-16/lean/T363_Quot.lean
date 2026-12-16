/-
T363 §21.2 (Claude, 2026-12-05): the rank-0 layer of the V26 phase sum is an exact quotient.
For a finite point set X, a subgroup A of phase functions X → ZMod 2 and χ(x) = (−1)^x:
  (sub_char)  Σ_{a∈A} χ(a t) = |A|·[∀ a ∈ A, a t = 0]
  (coset_sum) Σ_{a∈A} Σ_t χ(q t + a t) = |A| · Σ_{t ∈ Z(A)} χ(q t)
So summing V26 Thm 6.2 over the affine members A = Q₀ of Q is restriction to their common zero set (the hull of §16).
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Subgroup.Defs
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

open Finset

namespace T363Q

def χ (x : ZMod 2) : ℤ := if x = 0 then 1 else -1

lemma z2 : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
lemma chi_add : ∀ x y : ZMod 2, χ (x + y) = χ x * χ y := by decide
lemma chi_one : χ 1 = -1 := by decide
lemma chi_zero : χ 0 = 1 := by decide

variable {X : Type*} (A : AddSubgroup (X → ZMod 2)) [Fintype A]

theorem sub_char (t : X) :
    (∑ a : A, χ ((a : X → ZMod 2) t)) =
      if ∀ a : A, (a : X → ZMod 2) t = 0 then (Fintype.card A : ℤ) else 0 := by
  classical
  split_ifs with h
  · simp [h, chi_zero]
  · simp only [not_forall] at h
    obtain ⟨a₀, ha₀⟩ := h
    have h1 : (a₀ : X → ZMod 2) t = 1 := (z2 _).resolve_left ha₀
    set S := ∑ a : A, χ ((a : X → ZMod 2) t)
    have hS : S = -S := by
      calc S = ∑ a : A, χ (((a + a₀ : A) : X → ZMod 2) t) :=
            (Fintype.sum_equiv (Equiv.addRight a₀) _ _ (fun _ => rfl)).symm
        _ = ∑ a : A, -χ ((a : X → ZMod 2) t) := by
            refine Finset.sum_congr rfl (fun a _ => ?_)
            simp [chi_add, h1, chi_one]
        _ = -S := by simp [S]
    omega

theorem coset_sum [Fintype X] (q : X → ZMod 2) :
    (∑ a : A, ∑ t : X, χ (q t + (a : X → ZMod 2) t)) =
      (Fintype.card A : ℤ) * ∑ t ∈ univ.filter (fun t => ∀ a : A, (a : X → ZMod 2) t = 0), χ (q t) := by
  classical
  rw [Finset.sum_comm]
  simp_rw [chi_add, ← Finset.mul_sum, sub_char A]
  rw [Finset.sum_filter, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun t _ => ?_)
  split_ifs <;> ring

end T363Q
