/-
PNP-001 T343 — certified adaptive moment compression (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t316/src/bin/t343.rs. Extends T342.
E = #violated constraints, p_e = weight of energy level e (e ≤ m). Binomial moments b_r = Σ_e p_e C(e,r)
(= Σ_{|A|=r} #{L : L vanishes on A}, computed by rank; t343).
§1 Bonferroni polynomials q_K(e) = Σ_{r≤K} (−1)^r C(e,r) are exact polynomial minorants (K odd) / majorants
   (K even) of the zero-energy indicator [e = 0] on ℕ; q_K(e) = (−1)^K C(e−1,K) for e ≥ 1.
§2 certified bounds: Σ_{r≤K} (−1)^r b_r ≤ p₀ (K odd), ≥ p₀ (K even), for every nonnegative p.
§3 termination: at K = m the bound is exact (q_m = [e = 0] on {0..m}).
§4 obstruction: for every r < m the binomial moments of P(e) = C(m,e)(1 + (−1)^e) and Q(e) = C(m,e)(1 − (−1)^e)
   coincide, P ≥ 0, Q ≥ 0, P(0) = 2, Q(0) = 0: moments of order < m cannot decide p₀ > 0 in general.
-/
import Mathlib

namespace T343

open Finset

/-! ## 1. Bonferroni polynomials -/

def q (K e : ℕ) : ℤ := ∑ r ∈ range (K + 1), (-1) ^ r * (e.choose r : ℤ)

theorem q_zero (K : ℕ) : q K 0 = 1 := by
  unfold q; rw [sum_eq_single 0 (fun b _ hb => by simp [Nat.choose_eq_zero_of_lt (Nat.pos_of_ne_zero hb)]) (by simp)]
  simp

theorem q_succ (K f : ℕ) : q K (f + 1) = (-1) ^ K * (f.choose K : ℤ) :=
  Int.alternating_sum_range_choose_eq_choose

theorem q_minorant (K e : ℕ) (hK : Odd K) : q K e ≤ if e = 0 then 1 else 0 := by
  cases e with
  | zero => simp [q_zero]
  | succ f => rw [q_succ, hK.neg_one_pow]; simp

theorem q_majorant (K e : ℕ) (hK : Even K) : (if e = 0 then 1 else 0) ≤ q K e := by
  cases e with
  | zero => simp [q_zero]
  | succ f => rw [q_succ, hK.neg_one_pow]; simp

/-- §3 termination: q_m is exactly the indicator on {0..m}. -/
theorem q_exact (m e : ℕ) (he : e ≤ m) : q m e = if e = 0 then 1 else 0 := by
  cases e with
  | zero => simp [q_zero]
  | succ f => rw [q_succ, Nat.choose_eq_zero_of_lt (by omega)]; simp

/-! ## 2. Certified bounds from binomial moments -/

theorem moments_eq (m K : ℕ) (p : ℕ → ℚ) :
    ∑ r ∈ range (K + 1), (-1) ^ r * ∑ e ∈ range (m + 1), p e * (e.choose r : ℚ) =
    ∑ e ∈ range (m + 1), p e * (q K e : ℚ) := by
  simp only [q, Int.cast_sum, Int.cast_mul, Int.cast_pow, Int.cast_neg, Int.cast_one, Int.cast_natCast,
    mul_sum]
  rw [sum_comm]; apply sum_congr rfl; intro e _; apply sum_congr rfl; intro r _; ring

theorem lower_bound (m K : ℕ) (hK : Odd K) (p : ℕ → ℚ) (hp : ∀ e, 0 ≤ p e) :
    ∑ r ∈ range (K + 1), (-1) ^ r * ∑ e ∈ range (m + 1), p e * (e.choose r : ℚ) ≤ p 0 := by
  rw [moments_eq]
  calc ∑ e ∈ range (m + 1), p e * (q K e : ℚ)
      ≤ ∑ e ∈ range (m + 1), p e * (if e = 0 then 1 else 0) := by
        apply sum_le_sum; intro e _
        apply mul_le_mul_of_nonneg_left _ (hp e)
        have := q_minorant K e hK; split_ifs at this ⊢ <;> exact_mod_cast this
    _ = p 0 := by simp

theorem upper_bound (m K : ℕ) (hK : Even K) (p : ℕ → ℚ) (hp : ∀ e, 0 ≤ p e) :
    p 0 ≤ ∑ r ∈ range (K + 1), (-1) ^ r * ∑ e ∈ range (m + 1), p e * (e.choose r : ℚ) := by
  rw [moments_eq]
  calc p 0 = ∑ e ∈ range (m + 1), p e * (if e = 0 then 1 else 0) := by simp
    _ ≤ ∑ e ∈ range (m + 1), p e * (q K e : ℚ) := by
        apply sum_le_sum; intro e _
        apply mul_le_mul_of_nonneg_left _ (hp e)
        have := q_majorant K e hK; split_ifs at this ⊢ <;> exact_mod_cast this

/-! ## 4. Obstruction: moments of order < m do not determine p₀ -/

theorem alt_binom (m r : ℕ) (h : r < m) :
    ∑ e ∈ range (m + 1), ((-1 : ℤ) ^ e * (m.choose e : ℤ) * (e.choose r : ℤ)) = 0 := by
  have hm : m + 1 = r + (m - r + 1) := by omega
  rw [hm, sum_range_add]
  have h1 : ∑ x ∈ range r, ((-1 : ℤ) ^ x * (m.choose x : ℤ) * (x.choose r : ℤ)) = 0 :=
    sum_eq_zero (fun x hx => by rw [Nat.choose_eq_zero_of_lt (mem_range.mp hx)]; simp)
  rw [h1, zero_add]
  have h2 : ∀ i, ((-1 : ℤ) ^ (r + i) * (m.choose (r + i) : ℤ) * ((r + i).choose r : ℤ)) =
      (-1) ^ r * (m.choose r : ℤ) * ((-1) ^ i * ((m - r).choose i : ℤ)) := by
    intro i
    have := Nat.choose_mul (n := m) (k := r + i) (s := r) (by omega)
    rw [Nat.add_sub_cancel_left] at this
    have hc : ((m.choose (r + i) : ℤ) * ((r + i).choose r : ℤ)) = (m.choose r : ℤ) * ((m - r).choose i : ℤ) := by
      exact_mod_cast this
    rw [pow_add, mul_assoc, hc]; ring
  rw [sum_congr rfl (fun i _ => h2 i), ← mul_sum, Int.alternating_sum_range_choose_of_ne (by omega), mul_zero]

def P (m e : ℕ) : ℤ := (m.choose e : ℤ) * (1 + (-1) ^ e)
def Q (m e : ℕ) : ℤ := (m.choose e : ℤ) * (1 - (-1) ^ e)

theorem obstruction (m r : ℕ) (h : r < m) :
    ∑ e ∈ range (m + 1), P m e * (e.choose r : ℤ) = ∑ e ∈ range (m + 1), Q m e * (e.choose r : ℤ) := by
  rw [← sub_eq_zero, ← sum_sub_distrib]
  have : ∀ e ∈ range (m + 1), P m e * (e.choose r : ℤ) - Q m e * (e.choose r : ℤ) =
      2 * ((-1 : ℤ) ^ e * (m.choose e : ℤ) * (e.choose r : ℤ)) := fun e _ => by unfold P Q; ring
  rw [sum_congr rfl this, ← mul_sum, alt_binom m r h, mul_zero]

theorem P_nonneg (m e : ℕ) : 0 ≤ P m e := by
  unfold P; rcases neg_one_pow_eq_or ℤ e with h | h <;> rw [h] <;> positivity
theorem Q_nonneg (m e : ℕ) : 0 ≤ Q m e := by
  unfold Q; rcases neg_one_pow_eq_or ℤ e with h | h <;> rw [h] <;> norm_num
theorem P_zero (m : ℕ) : P m 0 = 2 := by simp [P]
theorem Q_zero (m : ℕ) : Q m 0 = 0 := by simp [Q]

end T343
