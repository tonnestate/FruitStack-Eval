-- T234-bidirectional-integral-self-completion-2026-12-01.md, Z. 13, 30: „Leak lemma: if every component of φ depends on a proper subset of the n bits, φ(0) = Σ_{x≠0}(−1)^{|x|+1}φ(x), coefficients summing to 1“; „H_± = ((1+z)^m ± (1−z)^m)/2: H_+ − H_− = (1−z)^m, all derivatives at z = 1 up to order m−1 agree, H_+(0) = 1, H_−(0) = 0“
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

set_option linter.all false
namespace C_T234

open Finset

/-- Vorzeichen (−1)^{|x|} als Produkt. -/
def sgn {n : ℕ} (x : Fin n → Bool) : ℤ := ∏ j, (if x j then -1 else 1)
theorem sgn_eq {n : ℕ} (x : Fin n → Bool) : sgn x = (-1) ^ (univ.filter fun j => x j = true).card := by
  unfold sgn; rw [Finset.prod_ite]; simp

def flip {n : ℕ} (i : Fin n) (x : Fin n → Bool) : Fin n → Bool := Function.update x i (!x i)
theorem flip_invol {n : ℕ} (i : Fin n) : Function.Involutive (flip i) := by
  intro x; funext j; by_cases h : j = i
  · subst h; simp [flip]
  · simp [flip, Function.update_of_ne h]
theorem sgn_flip {n : ℕ} (i : Fin n) (x : Fin n → Bool) : sgn (flip i x) = - sgn x := by
  unfold sgn
  rw [← Finset.mul_prod_erase univ _ (mem_univ i), ← Finset.mul_prod_erase univ _ (mem_univ i)]
  have : ∏ j ∈ univ.erase i, (if flip i x j then (-1:ℤ) else 1) = ∏ j ∈ univ.erase i, (if x j then -1 else 1) := by
    apply Finset.prod_congr rfl; intro j hj
    simp [flip, Function.update_of_ne (Finset.ne_of_mem_erase hj)]
  rw [this]; cases h : x i <;> simp [flip, h]

/-- Kern des Leck-Lemmas: hängt φ nicht von Bit i ab, so ist Σ_x (−1)^{|x|} φ(x) = 0. -/
theorem alt_sum_zero {n : ℕ} (i : Fin n) (φ : (Fin n → Bool) → ℤ) (hφ : ∀ x, φ (flip i x) = φ x) :
    ∑ x, sgn x * φ x = 0 := by
  let e : (Fin n → Bool) ≃ (Fin n → Bool) := (flip_invol i).toPerm _
  have h := (Equiv.sum_comp e (fun x => sgn x * φ x)).symm
  have h2 : ∑ x, sgn (e x) * φ (e x) = - ∑ x, sgn x * φ x := by
    rw [← Finset.sum_neg_distrib]; apply Finset.sum_congr rfl; intro x _
    show sgn (flip i x) * φ (flip i x) = _
    rw [sgn_flip, hφ]; ring
  linarith

/-- Leck-Lemma: φ(0) = Σ_{x≠0} (−1)^{|x|+1} φ(x) (komponentenweise; jede Komponente darf von einer
    anderen echten Teilmenge abhängen). -/
theorem leak {n : ℕ} (i : Fin n) (φ : (Fin n → Bool) → ℤ) (hφ : ∀ x, φ (flip i x) = φ x) :
    φ (fun _ => false) = ∑ x ∈ univ.erase (fun _ => false), (- sgn x) * φ x := by
  have h := alt_sum_zero i φ hφ
  rw [← Finset.add_sum_erase univ _ (mem_univ (fun _ => false))] at h
  have h0 : sgn (fun _ : Fin n => false) = 1 := by simp [sgn]
  rw [h0] at h
  simp only [neg_mul, Finset.sum_neg_distrib]
  linarith
/-- Koeffizientensumme 1 (n ≥ 1). -/
theorem coeff_sum {n : ℕ} (i : Fin n) : ∑ x ∈ (univ : Finset (Fin n → Bool)).erase (fun _ => false), (- sgn x) = 1 := by
  have := leak i (fun _ => 1) (fun _ => rfl)
  simpa using this.symm

/-! ### H_± -/
open Polynomial
noncomputable def Hp (m : ℕ) : ℚ[X] := C (1/2) * ((1 + X) ^ m + (1 - X) ^ m)
noncomputable def Hm (m : ℕ) : ℚ[X] := C (1/2) * ((1 + X) ^ m - (1 - X) ^ m)
theorem diff (m : ℕ) : Hp m - Hm m = (1 - X) ^ m := by
  unfold Hp Hm
  have h2 : C (1/2 : ℚ) * (2 : ℚ[X]) = 1 := by rw [← C_ofNat, ← C_mul]; norm_num
  linear_combination ((1 - X : ℚ[X]) ^ m) * h2
theorem Hp_zero (m : ℕ) : (Hp m).eval 0 = 1 := by norm_num [Hp]
theorem Hm_zero (m : ℕ) : (Hm m).eval 0 = 0 := by simp [Hm]
theorem derivs_agree (m k : ℕ) (hk : k < m) :
    (derivative^[k] (Hp m)).eval 1 = (derivative^[k] (Hm m)).eval 1 := by
  have h : Hp m = Hm m + (1 - X) ^ m := by rw [← diff]; ring
  rw [h, iterate_map_add derivative, eval_add]
  have : (1 - X : ℚ[X]) ^ m = C ((-1) ^ m) * (X - C 1) ^ m := by
    rw [C_pow, C_neg, C_1, ← mul_pow]; ring
  rw [this, iterate_derivative_C_mul, iterate_derivative_X_sub_pow]
  simp [Nat.sub_ne_zero_of_lt hk]

end C_T234
#print axioms C_T234.sgn_eq
#print axioms C_T234.alt_sum_zero
#print axioms C_T234.leak
#print axioms C_T234.coeff_sum
#print axioms C_T234.diff
#print axioms C_T234.Hp_zero
#print axioms C_T234.Hm_zero
#print axioms C_T234.derivs_agree
