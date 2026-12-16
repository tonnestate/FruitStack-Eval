-- T242-support-law-exact-monomial-closure-2026-12-01.md, Z. 14: „Sharp: (k+1)-cube minus one point, w = (−1)^{|x|} (PROVED (T234/T237 leak lemma); check k = 0..3)“ — w hat auf {0,1}^{k+1} alle Momente bis Ordnung k gleich 0 und Träger 2^{k+1}
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

set_option linter.all false
namespace C_T242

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

def mono {s : ℕ} (T : Finset (Fin s)) (x : Fin s → Bool) : ℤ := ∏ i ∈ T, (if x i then 1 else 0)
/-- Alle Momente der Ordnung ≤ k von w = (−1)^{|x|} auf {0,1}^{k+1} verschwinden (allgemeines k). -/
theorem moments_vanish (k : ℕ) (T : Finset (Fin (k + 1))) (hT : T.card ≤ k) :
    ∑ x, sgn x * mono T x = 0 := by
  obtain ⟨i, hi⟩ : ∃ i, i ∉ T := by
    by_contra h; push_neg at h
    have : T = univ := Finset.eq_univ_of_forall h
    rw [this, Finset.card_univ, Fintype.card_fin] at hT; omega
  apply alt_sum_zero i
  intro x; unfold mono; apply Finset.prod_congr rfl; intro j hj
  have : j ≠ i := fun e => hi (e ▸ hj)
  simp [flip, Function.update_of_ne this]
/-- Träger von w ist der ganze Würfel: |supp w| = 2^{k+1} (Schranke 2^{k+1} scharf). -/
theorem support_full (k : ℕ) : (univ.filter fun x : Fin (k + 1) → Bool => sgn x ≠ 0).card = 2 ^ (k + 1) := by
  have : ∀ x : Fin (k + 1) → Bool, sgn x ≠ 0 := by
    intro x; unfold sgn; rw [Finset.prod_ne_zero_iff]; intro j _; split_ifs <;> norm_num
  simp [this, Fintype.card_fun]

end C_T242
#print axioms C_T242.moments_vanish
#print axioms C_T242.support_full
