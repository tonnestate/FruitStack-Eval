import Mathlib

/-! Division-free global budget (Alpöge-type, abstract form).
If a single nonzero integer N dominates the local defects d p ≤ v_p(N) at every prime of a finite set F,
then the weighted sum Σ_{p∈F} d p · log p is bounded by log N, uniformly in F. This is the only way a
p-uniform bound arises from p-local data: the global input is ONE number N. -/
namespace BSD001

theorem prod_pow_dvd_of_le (N : ℕ) (hN : N ≠ 0) (d : ℕ → ℕ) :
    ∀ F : Finset ℕ, (∀ p ∈ F, p.Prime) → (∀ p ∈ F, d p ≤ N.factorization p) → (∏ p ∈ F, p ^ d p) ∣ N := by
  intro F
  induction F using Finset.induction_on with
  | empty => intro _ _; simp
  | insert a s ha ih =>
    intro hP hd
    rw [Finset.prod_insert ha]
    have hpa : a.Prime := hP a (Finset.mem_insert_self a s)
    have h1 : a ^ d a ∣ N := (hpa.pow_dvd_iff_le_factorization hN).mpr (hd a (Finset.mem_insert_self a s))
    have h2 : (∏ p ∈ s, p ^ d p) ∣ N :=
      ih (fun p hp => hP p (Finset.mem_insert_of_mem hp)) (fun p hp => hd p (Finset.mem_insert_of_mem hp))
    have hcop : Nat.Coprime (a ^ d a) (∏ p ∈ s, p ^ d p) := by
      apply Nat.Coprime.prod_right
      intro p hp
      apply Nat.Coprime.pow
      have hpp : p.Prime := hP p (Finset.mem_insert_of_mem hp)
      exact (Nat.coprime_primes hpa hpp).mpr (fun h => ha (h ▸ hp))
    exact hcop.mul_dvd_of_dvd_of_dvd h1 h2

theorem budget (N : ℕ) (hN : N ≠ 0) (d : ℕ → ℕ) (F : Finset ℕ) (hP : ∀ p ∈ F, p.Prime)
    (hd : ∀ p ∈ F, d p ≤ N.factorization p) :
    (∑ p ∈ F, (d p : ℝ) * Real.log p) ≤ Real.log N := by
  have hdvd := prod_pow_dvd_of_le N hN d F hP hd
  have hle : (∏ p ∈ F, p ^ d p) ≤ N := Nat.le_of_dvd (Nat.pos_of_ne_zero hN) hdvd
  have hpos : ∀ p ∈ F, (0 : ℝ) < (p : ℝ) ^ d p := fun p hp => by
    have := (hP p hp).pos; positivity
  have hprodpos : (0 : ℝ) < ∏ p ∈ F, ((p : ℝ) ^ d p) := Finset.prod_pos hpos
  calc (∑ p ∈ F, (d p : ℝ) * Real.log p) = Real.log (∏ p ∈ F, ((p : ℝ) ^ d p)) := by
        rw [Real.log_prod (fun p hp => (hpos p hp).ne')]
        exact Finset.sum_congr rfl (fun p _ => by rw [Real.log_pow])
    _ ≤ Real.log N := by
        apply Real.log_le_log hprodpos
        exact_mod_cast hle
end BSD001
