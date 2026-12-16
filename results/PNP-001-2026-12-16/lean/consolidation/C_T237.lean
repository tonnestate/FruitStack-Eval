-- T237-universal-observation-closure-2026-12-01.md, Z. 15: „Leak lemma with Φ_k, k < s: Φ_k(0) = Σ_{x≠0}(−1)^{|x|+1}Φ_k(x) (PROVED (T234 lemma); check s = 2..6: leak for every k < s, exclusion only at k = s (d_s = 2^s))“
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

set_option linter.all false
namespace C_T237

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

/-- Monom x_T = Π_{i∈T} x_i (Komponente von Φ_k für |T| ≤ k). -/
def mono {s : ℕ} (T : Finset (Fin s)) (x : Fin s → Bool) : ℤ := ∏ i ∈ T, (if x i then 1 else 0)
/-- Für |T| ≤ k < s fehlt ein Bit, also gilt das Leck für jede Komponente von Φ_k. -/
theorem leak_Phi {s : ℕ} (T : Finset (Fin s)) (hT : T.card < s) :
    mono T (fun _ => false) = ∑ x ∈ univ.erase (fun _ => false), (- sgn x) * mono T x := by
  obtain ⟨i, hi⟩ : ∃ i, i ∉ T := by
    by_contra h; push_neg at h
    have : T = univ := Finset.eq_univ_of_forall h
    rw [this, Finset.card_univ, Fintype.card_fin] at hT; omega
  apply leak i
  intro x; unfold mono; apply Finset.prod_congr rfl; intro j hj
  have : j ≠ i := fun e => hi (e ▸ hj)
  simp [flip, Function.update_of_ne this]
/-- d_s = Σ_{j≤s} C(s,j) = 2^s. -/
theorem d_s (s : ℕ) : ∑ j ∈ Finset.range (s + 1), s.choose j = 2 ^ s := Nat.sum_range_choose s
/-- Bei k = s scheitert die Leck-Kombination an der Vollmonom-Komponente: Σ_x (−1)^{|x|} x_{[s]} = (−1)^s ≠ 0. -/
theorem top_monomial (s : ℕ) : ∑ x, sgn x * mono (univ : Finset (Fin s)) x = (-1) ^ s := by
  have : ∀ x : Fin s → Bool, sgn x * mono univ x = if x = (fun _ => true) then (-1) ^ s else 0 := by
    intro x; split_ifs with h
    · subst h; simp [sgn, mono]
    · obtain ⟨i, hi⟩ : ∃ i, x i ≠ true := by
        by_contra hc; push_neg at hc; exact h (funext hc)
      have : mono univ x = 0 := Finset.prod_eq_zero (mem_univ i) (by simp at hi; simp [hi])
      simp [this]
  simp [this]

end C_T237
#print axioms C_T237.leak
#print axioms C_T237.leak_Phi
#print axioms C_T237.d_s
#print axioms C_T237.top_monomial
