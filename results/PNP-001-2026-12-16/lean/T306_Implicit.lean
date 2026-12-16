/-
PNP-001 T306 — implicit cycle laws and the degree-1 linear winding criterion (Claude, 2026-12-04).
Owner directive: "generalized PSD overlap system on M₃(C7) … implicit cycle-state representations …
recursive contraction through fundamental cycles … completeness". Implementation: checks/t306/gpsd.rs,
lincontract.rs, l1check.rs. V26 and all earlier T-files unchanged. Completeness is NOT claimed.
-/
import Mathlib

open Finset

namespace T306I

theorem pm_sum_parity {L : ℕ} (ε : Fin L → ℤ) (hε : ∀ i, ε i = 1 ∨ ε i = -1) :
    ∑ i, ε i = (L : ℤ) - 2 * ∑ i, ((1 - ε i) / 2) := by
  rw [Finset.mul_sum]
  have h : ∀ i, ε i = 1 - 2 * ((1 - ε i) / 2) := fun i => by rcases hε i with h | h <;> rw [h] <;> norm_num
  conv_lhs => rw [Finset.sum_congr rfl (fun i _ => h i)]
  rw [Finset.sum_sub_distrib]; simp

/-- An odd cycle has odd signed sum, in particular a·δ ≠ 0. -/
theorem odd_cycle_odd {L : ℕ} (ε : Fin L → ℤ) (hε : ∀ i, ε i = 1 ∨ ε i = -1) (hL : Odd L) :
    Odd (∑ i, ε i) := by
  rw [pm_sum_parity ε hε]; obtain ⟨k, hk⟩ := hL
  have hk2 : (L : ℤ) = 2 * k + 1 := by exact_mod_cast hk
  exact ⟨(k : ℤ) - ∑ i, ((1 - ε i) / 2), by rw [hk2]; ring⟩

/-- 4-cycle law: four ±1 terms with 3 ∣ Σ sum to 0 (zero winding, an exact linear identity in δ). -/
theorem four_cycle_zero (ε : Fin 4 → ℤ) (hε : ∀ i, ε i = 1 ∨ ε i = -1) (h3 : (3 : ℤ) ∣ ∑ i, ε i) :
    ∑ i, ε i = 0 := by
  rw [Fin.sum_univ_four] at h3 ⊢
  rcases hε 0 with h0 | h0 <;> rcases hε 1 with h1 | h1 <;> rcases hε 2 with h2 | h2 <;>
    rcases hε 3 with h4 | h4 <;> rw [h0, h1, h2, h4] at h3 ⊢ <;> omega

/-- 6- and 8-cycle law: Σ ∈ {0, ±6}, hence Σ² ≤ 36. -/
theorem six_eight_bound {L : ℕ} (ε : Fin L → ℤ) (hε : ∀ i, ε i = 1 ∨ ε i = -1) (hL : L = 6 ∨ L = 8)
    (h3 : (3 : ℤ) ∣ ∑ i, ε i) : (∑ i, ε i) ^ 2 ≤ 36 := by
  have hb : |∑ i, ε i| ≤ L := by
    calc |∑ i, ε i| ≤ ∑ i, |ε i| := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ _i : Fin L, (1 : ℤ) := Finset.sum_congr rfl (fun i _ => by rcases hε i with h | h <;> simp [h])
      _ = L := by simp
  have hp := pm_sum_parity ε hε
  set S := ∑ i, ε i; set M := ∑ i, ((1 - ε i) / 2)
  have hL' : (L : ℤ) = 6 ∨ (L : ℤ) = 8 := by rcases hL with h | h <;> simp [h]
  rw [abs_le] at hb
  obtain ⟨c, hc⟩ := h3
  have : S = 0 ∨ S = 6 ∨ S = -6 := by rcases hL' with h | h <;> rw [h] at hb hp <;> omega
  rcases this with h | h | h <;> rw [h] <;> norm_num

/-- L1 soundness: if q·a = Σ y_i A_i with q ≠ 0, every A_i·δ = 0 (4-cycles), then a·δ = 0;
so a cannot be an odd cycle (odd a·δ). -/
theorem l1_sound {m k : ℕ} (δ a : Fin m → ℤ) (A : Fin k → Fin m → ℤ) (y : Fin k → ℤ) (q : ℤ)
    (hq : q ≠ 0) (hcomb : ∀ e, q * a e = ∑ i, y i * A i e) (hA : ∀ i, ∑ e, A i e * δ e = 0) :
    ∑ e, a e * δ e = 0 := by
  have h : q * ∑ e, a e * δ e = 0 := by
    rw [Finset.mul_sum]
    simp_rw [← mul_assoc, hcomb, Finset.sum_mul]
    rw [Finset.sum_comm]
    simp_rw [mul_assoc, ← Finset.mul_sum, hA, mul_zero, Finset.sum_const_zero]
  exact (mul_eq_zero.mp h).resolve_left hq

theorem l1_refutes {m k : ℕ} (δ a : Fin m → ℤ) (A : Fin k → Fin m → ℤ) (y : Fin k → ℤ) (q : ℤ)
    (hq : q ≠ 0) (hcomb : ∀ e, q * a e = ∑ i, y i * A i e) (hA : ∀ i, ∑ e, A i e * δ e = 0)
    (hodd : Odd (∑ e, a e * δ e)) : False := by
  rw [l1_sound δ a A y q hq hcomb hA] at hodd; exact absurd hodd (by decide)

/-- Implicit overlap sign laws (no state enumeration): a shared edge gives s s'(1−2m_a)(1−2m_b) = t
(t = σσ' = ±1); hence the four indicator moments have the signs below (linear in X after
s·m = (T'ε)/6, Lean T305 `T_minority`). -/
theorem overlap_sign_laws (s s' t ma mb : ℤ) (ha : ma = 0 ∨ ma = 1) (hb : mb = 0 ∨ mb = 1)
    (hrel : s * s' * ((1 - 2 * ma) * (1 - 2 * mb)) = t) :
    0 ≤ t * (s * s' * (ma * mb)) ∧ 0 ≤ -t * (s * s' * (ma * (1 - mb))) ∧
      0 ≤ -t * (s * s' * ((1 - ma) * mb)) ∧ 0 ≤ t * (s * s' * ((1 - ma) * (1 - mb))) := by
  generalize s * s' = p at hrel ⊢
  have h2 := congrArg (fun z => z * t) hrel
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> refine ⟨?_, ?_, ?_, ?_⟩ <;>
    nlinarith [mul_self_nonneg t, h2]

end T306I
