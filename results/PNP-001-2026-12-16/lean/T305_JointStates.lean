/-
PNP-001 T305: exact joint spectral states and cycle-state generalisation (Claude, 2026-12-04).
Owner directives "Exact Joint Spectral State Compensation" and "Exact Spectral Compensation and Cycle-State
Generalization" (statements: owner; formalisation: Claude). Sorry-free.
-/
import Mathlib

open Finset

namespace PNP001.T305

/-! ### 1. Signed minority transformation for any odd cycle with winding sum `3s` -/

/-- `T = J/6 − I/2` (for `n = 5` this is `V⁻¹`). If `Σε = 3s`, `s² = 1`, then `(Tε)_i = s·m_i` with
`m_i = (1 − sε_i)/2`, and `Σ m = (n − 3)/2` (exact-one for `n = 5`, exact-two for `n = 7`). -/
theorem T_minority {n : ℕ} (ε : Fin n → ℝ) (s : ℝ) (hs : s * s = 1) (hsum : ∑ i, ε i = 3 * s) (i : Fin n) :
    (∑ k, ε k) / 6 - ε i / 2 = s * ((1 - s * ε i) / 2) := by
  rw [hsum]; linear_combination (ε i / 2) * hs

theorem minority_count {n : ℕ} (ε : Fin n → ℝ) (s : ℝ) (hs : s * s = 1) (hsum : ∑ i, ε i = 3 * s) :
    ∑ i, (1 - s * ε i) / 2 = ((n : ℝ) - 3) / 2 := by
  rw [← Finset.sum_div, Finset.sum_sub_distrib, ← Finset.mul_sum, hsum]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]
  linear_combination (-3 / 2) * hs

/-- Pointwise identities of a 0/1 vector with exactly two ones: `m_i Σ_{j≠i} m_j = m_i²` and `Σ_{i≠j} m_i m_j = 2`. -/
theorem exact_two_moments {n : ℕ} (m : Fin n → ℝ) (h01 : ∀ i, m i * m i = m i) (h2 : ∑ i, m i = 2) :
    (∀ i, m i * m i = ∑ j, (if j = i then 0 else m i * m j)) ∧
    ∑ i, ∑ j, (if j = i then 0 else m i * m j) = 2 := by
  have row : ∀ i, ∑ j, (if j = i then 0 else m i * m j) = m i * 2 - m i * m i := by
    intro i
    have h : ∀ j, (if j = i then (0:ℝ) else m i * m j) = m i * m j - (if j = i then m i * m j else 0) := by
      intro j; split_ifs <;> ring
    rw [Finset.sum_congr rfl fun j _ => h j, Finset.sum_sub_distrib, Finset.sum_ite_eq']
    simp only [Finset.mem_univ, if_true, ← Finset.mul_sum, h2]
  refine ⟨fun i => by rw [row i, h01 i]; ring, ?_⟩
  simp only [row, Finset.sum_sub_distrib, ← Finset.sum_mul, h2, h01]; norm_num

/-- Exact local hull, sufficiency: a symmetric `H` with `H_ii = Σ_{j≠i} H_ij` equals
`Σ_{i≠j} (H_ij/2)·(e_i+e_j)(e_i+e_j)ᵀ`, a combination of the two-minority states with weights `H_ij ≥ 0`. -/
noncomputable def w {n : ℕ} (H : Fin n → Fin n → ℝ) (i j : Fin n) : ℝ := if i = j then 0 else H i j / 2

theorem pair_state_decomposition {n : ℕ} (H : Fin n → Fin n → ℝ) (hsym : ∀ i j, H i j = H j i)
    (hdiag : ∀ i, H i i = ∑ j, (if j = i then 0 else H i j)) (k l : Fin n) :
    H k l = ∑ i, ∑ j, w H i j *
      (((if k = i then 1 else 0) + (if k = j then 1 else 0)) *
       ((if l = i then 1 else 0) + (if l = j then 1 else 0))) := by
  have ex : ∀ i j, w H i j * (((if k = i then 1 else 0) + (if k = j then 1 else 0)) *
      ((if l = i then 1 else 0) + (if l = j then 1 else 0))) =
      (if k = i then (if l = i then w H i j else 0) else 0) + (if l = j then (if k = i then w H i j else 0) else 0) +
      (if k = j then (if l = i then w H i j else 0) else 0) + (if k = j then (if l = j then w H i j else 0) else 0) := by
    intro i j; unfold w; split_ifs <;> ring
  simp only [ex, Finset.sum_add_distrib]
  have hA : ∑ i, ∑ j, (if k = i then (if l = i then w H i j else 0) else 0) = if l = k then ∑ j, w H k j else 0 := by
    rw [Finset.sum_comm]; simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]; split_ifs <;> simp
  have hB : ∑ i, ∑ j, (if l = j then (if k = i then w H i j else 0) else 0) = w H k l := by
    simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
  have hC : ∑ i, ∑ j, (if k = j then (if l = i then w H i j else 0) else 0) = w H l k := by
    simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
  have hD : ∑ i, ∑ j, (if k = j then (if l = j then w H i j else 0) else 0) = if l = k then ∑ i, w H i k else 0 := by
    simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]; split_ifs <;> simp
  rw [hA, hB, hC, hD]
  by_cases hkl : l = k
  · subst hkl
    simp only [if_true, w, if_pos rfl, add_zero, ← Finset.sum_add_distrib]
    rw [hdiag l]
    refine Finset.sum_congr rfl fun j _ => ?_
    by_cases h : j = l
    · subst h; simp
    · rw [if_neg h, if_neg (Ne.symm h), if_neg h, hsym j l]; ring
  · simp only [if_neg hkl, w, if_neg (Ne.symm hkl), if_neg hkl, add_zero, zero_add]
    rw [hsym l k]; ring

/-- The `T`-image of the two-minority state `ε = 1 − 2(e_i + e_j)` (winding `+3` for `n = 7`) is `e_i + e_j`. -/
theorem state_image {n : ℕ} (i j : Fin n) (hij : i ≠ j) (k : Fin n) :
    (1 - ((1 - 2 * ((if k = i then 1 else 0) + (if k = j then (1:ℝ) else 0))))) / 2 =
      (if k = i then 1 else 0) + (if k = j then 1 else 0) := by ring

/-- `T = J₇/6 − I₇/2` is invertible with `T⁻¹ = J₇/2 − 2I₇`, so `X ↦ H = T X Tᵀ` is a linear bijection. -/
theorem T7_inv : ∀ i j : Fin 7, ∑ k, ((1:ℝ)/6 - (if i = k then 1/2 else 0)) * ((1:ℝ)/2 - (if k = j then 2 else 0))
    = if i = j then 1 else 0 := by
  intro i j; fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_seven] <;> norm_num

/-! ### 2. Pair minority bound (owner §2) -/

/-- For any finite distribution of joint states, `Σ_j |K_ij| ≤ p_{C,i}` with `K_ij = E[s_C s_D m_{C,i} m_{D,j}]`. -/
theorem pair_bound {Ω : Type*} [Fintype Ω] {n : ℕ} (w : Ω → ℝ) (hw : ∀ ω, 0 ≤ w ω)
    (sC sD : Ω → ℝ) (hC : ∀ ω, |sC ω| = 1) (hD : ∀ ω, |sD ω| = 1) (mC mD : Ω → Fin n) (i : Fin n) :
    ∑ j, |∑ ω, w ω * sC ω * sD ω * (if mC ω = i ∧ mD ω = j then 1 else 0)|
      ≤ ∑ ω, w ω * (if mC ω = i then 1 else 0) := by
  calc ∑ j, |∑ ω, w ω * sC ω * sD ω * (if mC ω = i ∧ mD ω = j then 1 else 0)|
      ≤ ∑ j, ∑ ω, w ω * (if mC ω = i ∧ mD ω = j then 1 else 0) := by
        refine Finset.sum_le_sum fun j _ => (Finset.abs_sum_le_sum_abs _ _).trans (le_of_eq ?_)
        refine Finset.sum_congr rfl fun ω _ => ?_
        rw [abs_mul, abs_mul, abs_mul, hC, hD, abs_of_nonneg (hw ω)]; split_ifs <;> simp
    _ = ∑ ω, w ω * (if mC ω = i then 1 else 0) := by
        rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun ω _ => ?_
        rw [← Finset.mul_sum]; congr 1
        by_cases h : mC ω = i <;> simp [h]

/-! ### 3. Residual transport (owner §3): sufficiency for disjoint pairs -/

theorem transport {n m : ℕ} (K : Fin n → Fin m → ℝ) (p : Fin n → ℝ) (q : Fin m → ℝ)
    (hr : ∀ i, ∑ j, |K i j| ≤ p i) (hs : ∀ j, ∑ i, |K i j| ≤ q j) (htot : ∑ i, p i = ∑ j, q j) :
    ∃ P : Fin n → Fin m → ℝ, (∀ i j, |K i j| ≤ P i j) ∧ (∀ i, ∑ j, P i j = p i) ∧ (∀ j, ∑ i, P i j = q j) := by
  set r := fun i => p i - ∑ j, |K i j|
  set s := fun j => q j - ∑ i, |K i j|
  set R := ∑ i, r i
  have hR : ∑ j, s j = R := by
    simp only [s, R, r, Finset.sum_sub_distrib, htot]; rw [Finset.sum_comm]
  have r0 : ∀ i, 0 ≤ r i := fun i => sub_nonneg.mpr (hr i)
  have s0 : ∀ j, 0 ≤ s j := fun j => sub_nonneg.mpr (hs j)
  by_cases hR0 : R = 0
  · have ri : ∀ i, r i = 0 := fun i => (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => r0 i)).mp hR0 i (mem_univ i)
    have si : ∀ j, s j = 0 := fun j => (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => s0 j)).mp (hR.trans hR0) j (mem_univ j)
    refine ⟨fun i j => |K i j|, fun _ _ => le_rfl, fun i => ?_, fun j => ?_⟩
    · have := ri i; simp only [r] at this; linarith
    · have := si j; simp only [s] at this; linarith
  · refine ⟨fun i j => |K i j| + r i * s j / R, fun i j => ?_, fun i => ?_, fun j => ?_⟩
    · have : 0 ≤ r i * s j / R := div_nonneg (mul_nonneg (r0 i) (s0 j)) (Finset.sum_nonneg fun i _ => r0 i)
      linarith
    · rw [Finset.sum_add_distrib, ← Finset.sum_div, ← Finset.mul_sum, hR, mul_div_assoc, div_self hR0]
      simp [r]
    · rw [Finset.sum_add_distrib, ← Finset.sum_div, ← Finset.sum_mul, mul_comm, mul_div_assoc]
      show _ + s j * (R / R) = _
      rw [div_self hR0]; simp [s]

/-- From `P ≥ |K|`: `P⁺ = (P+K)/2 ≥ 0`, `P⁻ = (P−K)/2 ≥ 0`, `P⁺ − P⁻ = K`, `P⁺ + P⁻ = P`. -/
theorem split_signs (k P : ℝ) (h : |k| ≤ P) : 0 ≤ (P + k) / 2 ∧ 0 ≤ (P - k) / 2 ∧
    (P + k) / 2 - (P - k) / 2 = k ∧ (P + k) / 2 + (P - k) / 2 = P := by
  refine ⟨by linarith [neg_abs_le k], by linarith [le_abs_self k], by ring, by ring⟩

/-! ### 4. Integer positivity from small off-diagonals and the `1/5` spectral bound (owner §3) -/

theorem odd_pos_of_bounds {ι : Type*} [Fintype ι] [DecidableEq ι] (X : ι → ι → ℝ) (hd : ∀ i, X i i = 1)
    (hoff : ∀ i j, i ≠ j → |X i j| ≤ 1 / 5)
    (hpsd : ∀ z : ι → ℝ, (1 / 5) * ∑ i, z i ^ 2 ≤ ∑ i, ∑ j, X i j * z i * z j)
    (a : ι → ℤ) (hodd : (∑ i, a i) % 2 = 1) : 1 ≤ ∑ i, ∑ j, X i j * a i * a j := by
  set n2 : ℤ := ∑ i, a i ^ 2 with hn2def
  have hn0 : 0 ≤ n2 := Finset.sum_nonneg fun i _ => sq_nonneg _
  have hpar : n2 % 2 = 1 := by
    have hd2 : (2:ℤ) ∣ n2 - ∑ i, a i := by
      rw [hn2def, ← Finset.sum_sub_distrib]
      exact Finset.dvd_sum fun i _ => by
        obtain ⟨r, hr⟩ := Int.even_mul_pred_self (a i)
        exact ⟨r, by linear_combination hr⟩
    omega
  have hn2R : (n2 : ℝ) = ∑ i, ((a i : ℝ)) ^ 2 := by simp [hn2def]
  by_cases big : 5 ≤ n2
  · have := hpsd (fun i => (a i : ℝ)); have h5 : (5:ℝ) ≤ n2 := by exact_mod_cast big
    rw [← hn2R] at this; linarith
  · have hle : n2 ≤ 3 := by omega
    have hai : ∀ i, -1 ≤ a i ∧ a i ≤ 1 := by
      intro i
      have : a i ^ 2 ≤ n2 := Finset.single_le_sum (f := fun i => a i ^ 2) (fun i _ => sq_nonneg _) (Finset.mem_univ i)
      constructor <;> nlinarith
    have hsq : ∀ i, ((a i : ℝ)) ^ 2 = |(a i : ℝ)| := by
      intro i; obtain ⟨h1, h2⟩ := hai i
      rcases (show a i = -1 ∨ a i = 0 ∨ a i = 1 by omega) with h | h | h <;> simp [h]
    have key : ∀ i j, (if i = j then ((a i : ℝ)) ^ 2 else 0) - (1 / 5) * (|(a i : ℝ)| * |(a j : ℝ)|)
        + (if i = j then (1 / 5) * ((a i : ℝ)) ^ 2 else 0) ≤ X i j * a i * a j := by
      intro i j; split_ifs with h
      · subst h; rw [hd, abs_mul_abs_self]; nlinarith [sq ((a i : ℝ))]
      · have h1 := hoff i j h
        have h2 : |X i j * a i * a j| ≤ 1 / 5 * (|(a i : ℝ)| * |(a j : ℝ)|) := by
          rw [abs_mul, abs_mul, mul_assoc]; exact mul_le_mul_of_nonneg_right h1 (by positivity)
        linarith [neg_abs_le (X i j * a i * a j)]
    have lower := Finset.sum_le_sum fun i (_ : i ∈ Finset.univ) =>
      Finset.sum_le_sum fun j (_ : j ∈ Finset.univ) => key i j
    have hs1 : ∑ i, |(a i : ℝ)| = n2 := by rw [hn2R]; exact Finset.sum_congr rfl fun i _ => (hsq i).symm
    have t2 : ∑ i, ∑ j, (1 / 5) * (|(a i : ℝ)| * |(a j : ℝ)|) = (1 / 5) * (n2 : ℝ) ^ 2 := by
      rw [sq, ← hs1, Finset.sum_mul_sum, Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => by rw [Finset.mul_sum]
    have t3 : ∑ i, (1 / 5) * ((a i : ℝ)) ^ 2 = (1 / 5) * (n2 : ℝ) := by rw [← Finset.mul_sum, hn2R]
    simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq, Finset.mem_univ, if_true,
      t2, t3, ← hn2R] at lower
    have h13 : n2 = 1 ∨ n2 = 3 := by omega
    rcases h13 with h | h
    · have e1 : (n2 : ℝ) = 1 := by exact_mod_cast h
      rw [e1] at lower; linarith
    · have e3 : (n2 : ℝ) = 3 := by exact_mod_cast h
      rw [e3] at lower; linarith

/-! ### 5. The explicit counter-witness (owner §3): two disjoint five-cycles -/

/-- `X = diag(V,V)·K·diag(V,V)ᵀ` with `K = [[I/5, M],[Mᵀ, I/5]]`, `M = e₁1ᵀ/15`:
diagonal blocks `(J+4I)/5`, off-diagonal block `X_CD = (1 − 2e₁)1ᵀ/5`. -/
noncomputable def X : Fin 5 ⊕ Fin 5 → Fin 5 ⊕ Fin 5 → ℝ
  | .inl i, .inl j => if i = j then 1 else 1 / 5
  | .inr i, .inr j => if i = j then 1 else 1 / 5
  | .inl i, .inr _ => if i = 0 then -1 / 5 else 1 / 5
  | .inr j, .inl i => if i = 0 then -1 / 5 else 1 / 5

theorem X_diag : ∀ u, X u u = 1 := by rintro (i | i) <;> simp [X]

theorem X_off : ∀ u v, u ≠ v → |X u v| ≤ 1 / 5 := by
  rintro (i | i) (j | j) h <;> simp only [X] <;> split_ifs <;> simp_all <;> norm_num [abs_of_pos, abs_of_neg]

theorem X_symm : ∀ u v, X u v = X v u := by
  rintro (i | i) (j | j) <;> simp only [X] <;> split_ifs <;> simp_all [eq_comm]

/-- Local five-cycle identities (T303/T304 form) on both diagonal blocks. -/
theorem X_local (b : Bool) :
    let Y : Fin 5 → Fin 5 → ℝ := fun i j => if b then X (.inl i) (.inl j) else X (.inr i) (.inr j)
    (∑ i, ∑ j, Y i j = 9) ∧ (∀ i j, i ≠ j → 3 * Y i j = (∑ k, Y i k) + (∑ k, Y j k) - 3) := by
  intro Y
  have hY : Y = fun i j => if i = j then 1 else 1 / 5 := by funext i j; cases b <;> simp [Y, X]
  rw [hY]; refine ⟨by simp [Fin.sum_univ_five]; norm_num, fun i j h => ?_⟩
  fin_cases i <;> fin_cases j <;> simp_all [Fin.sum_univ_five] <;> norm_num

/-- Cut-metric triangle inequalities hold because all off-diagonal entries are at most `1/5` in absolute value. -/
theorem X_triangle (u v w : Fin 5 ⊕ Fin 5) (huv : u ≠ v) (hvw : v ≠ w) (huw : u ≠ w) (s₁ s₂ s₃ : ℝ)
    (h₁ : |s₁| = 1) (h₂ : |s₂| = 1) (h₃ : |s₃| = 1) : -1 ≤ s₁ * X u v + s₂ * X v w + s₃ * X u w := by
  have b : ∀ s x : ℝ, |s| = 1 → |x| ≤ 1 / 5 → -(1 / 5) ≤ s * x := fun s x hs hx => by
    have : |s * x| ≤ 1 / 5 := by rw [abs_mul, hs, one_mul]; exact hx
    linarith [neg_abs_le (s * x)]
  linarith [b _ _ h₁ (X_off _ _ huv), b _ _ h₂ (X_off _ _ hvw), b _ _ h₃ (X_off _ _ huw)]

set_option maxHeartbeats 4000000 in
/-- Spectral bound `X ⪰ I/5` (owner: `X ⪰ 4(1/5 − √5/15) I ≻ I/5`; the weaker bound suffices). -/
theorem X_psd (z : Fin 5 ⊕ Fin 5 → ℝ) : (1 / 5) * ∑ u, z u ^ 2 ≤ ∑ u, ∑ v, X u v * z u * z v := by
  simp only [Fintype.sum_sum_type, Fin.sum_univ_five, X]
  simp
  set x0 := z (.inl 0); set x1 := z (.inl 1); set x2 := z (.inl 2); set x3 := z (.inl 3); set x4 := z (.inl 4)
  set y0 := z (.inr 0); set y1 := z (.inr 1); set y2 := z (.inr 2); set y3 := z (.inr 3); set y4 := z (.inr 4)
  linarith [sq_nonneg (y0 - y1), sq_nonneg (y0 - y2), sq_nonneg (y0 - y3), sq_nonneg (y0 - y4), sq_nonneg (y1 - y2),
    sq_nonneg (y1 - y3), sq_nonneg (y1 - y4), sq_nonneg (y2 - y3), sq_nonneg (y2 - y4), sq_nonneg (y3 - y4),
    sq_nonneg (x1 - x2), sq_nonneg (x1 - x3), sq_nonneg (x1 - x4), sq_nonneg (x2 - x3), sq_nonneg (x2 - x4), sq_nonneg (x3 - x4),
    sq_nonneg ((y0 + y1 + y2 + y3 + y4) + 5 / 8 * ((x1 + x2 + x3 + x4) - x0)),
    sq_nonneg (x0 + 13 / 27 * (x1 + x2 + x3 + x4)), sq_nonneg (x1 + x2 + x3 + x4)]

/-- Every integer positivity inequality `aᵀXa ≥ 1` with odd coefficient sum holds. -/
theorem X_integer_positivity (a : Fin 5 ⊕ Fin 5 → ℤ) (hodd : (∑ u, a u) % 2 = 1) :
    1 ≤ ∑ u, ∑ v, X u v * a u * a v :=
  odd_pos_of_bounds X X_diag X_off X_psd a hodd

/-- `V⁻¹ = −I/2 + J/6`. The joint block `K_CD = V⁻¹ X_CD V⁻ᵀ` has first row `(1/15,…,1/15)`. -/
noncomputable def Vinv (i k : Fin 5) : ℝ := (if i = k then -1 / 2 else 0) + 1 / 6

theorem K_first_row (j : Fin 5) :
    ∑ k, ∑ l, Vinv 0 k * X (.inl k) (.inr l) * Vinv j l = 1 / 15 := by
  fin_cases j <;> simp [Vinv, X, Fin.sum_univ_five] <;> norm_num

/-- Strict separation: the minority weight `p_{C,0} = (3 − Σ_l X_{0l})/6 = 1/5`, but `Σ_j |K_{0j}| = 1/3`. -/
theorem strict_separation :
    (3 - ∑ l, X (.inl 0) (.inl l)) / 6 = 1 / 5 ∧
    ∑ j, |∑ k, ∑ l, Vinv 0 k * X (.inl k) (.inr l) * Vinv j l| = 1 / 3 ∧ (1 / 5 : ℝ) < 1 / 3 := by
  refine ⟨by simp [X, Fin.sum_univ_five]; norm_num, ?_, by norm_num⟩
  simp only [K_first_row]; simp [Fin.sum_univ_five]; norm_num [abs_of_pos]

end PNP001.T305

#print axioms PNP001.T305.T_minority
#print axioms PNP001.T305.minority_count
#print axioms PNP001.T305.exact_two_moments
#print axioms PNP001.T305.pair_state_decomposition
#print axioms PNP001.T305.state_image
#print axioms PNP001.T305.T7_inv
#print axioms PNP001.T305.pair_bound
#print axioms PNP001.T305.transport
#print axioms PNP001.T305.split_signs
#print axioms PNP001.T305.odd_pos_of_bounds
#print axioms PNP001.T305.X_local
#print axioms PNP001.T305.X_triangle
#print axioms PNP001.T305.X_psd
#print axioms PNP001.T305.X_integer_positivity
#print axioms PNP001.T305.strict_separation
