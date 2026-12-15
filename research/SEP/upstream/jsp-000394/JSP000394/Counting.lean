import JSP000394.Weights
import Mathlib.NumberTheory.Harmonic.Bounds

/-! # Counting and logarithmic averaging -/

open Finset Real
namespace Sieve

/-- An upper bound for all prefix sums, with a fixed additive error. -/
def Budget (f : ℕ → ℝ) (c : ℝ) : Prop :=
  ∃ K : ℝ, ∀ n : ℕ, ∑ i ∈ range n, f i ≤ K + c*n

variable {f g : ℕ → ℝ} {a b : ℝ}

lemma Budget.add (hf : Budget f a) (hg : Budget g b) :
    Budget (fun i => f i + g i) (a+b) := by
  obtain ⟨K, hK⟩ := hf
  obtain ⟨L, hL⟩ := hg
  refine ⟨K+L, fun n => ?_⟩
  rw [sum_add_distrib]
  linarith [hK n, hL n]

lemma Budget.mono (hg : Budget g b) (h : ∀ i, f i ≤ g i) (hab : b ≤ a) : Budget f a := by
  obtain ⟨K, hK⟩ := hg
  exact ⟨K, fun n => (sum_le_sum fun i _ => h i).trans
    ((hK n).trans (by gcongr))⟩

lemma budget_sum (s : Finset ℕ) (u : ℕ → ℕ → ℝ) (c : ℕ → ℝ)
    (h : ∀ m ∈ s, Budget (u m) (c m)) :
    Budget (fun i => ∑ m ∈ s, u m i) (∑ m ∈ s, c m) := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert m s hm ih =>
    simp_rw [sum_insert hm]
    exact (h m (mem_insert_self ..)).add (ih fun i hi => h i (mem_insert_of_mem hi))

lemma periodic_budget {d : ℕ} (hd : 0 < d) (hf : Cyclic d f) (pf : ∀ i, 0 ≤ f i)
    (sf : ∑ i ∈ range d, f i ≤ d * a) : Budget f a := by
  have ha : 0 ≤ a := nonneg_of_mul_nonneg_right
    ((sum_nonneg fun i _ => pf i).trans sf) (by positivity)
  refine ⟨d*a, fun n => ?_⟩
  have h₁ : n ≤ d*(n/d + 1) := by
    have := Nat.mod_add_div n d
    have := Nat.mod_lt n hd
    rw [Nat.mul_succ]
    omega
  have h₂ : (d : ℝ) * ↑(n/d) ≤ n := by exact_mod_cast Nat.mul_div_le n d
  have he (i j : ℕ) : f (i + d*j) = f i := hf (by simp [Nat.ModEq])
  calc
    _ ≤ ∑ i ∈ range (d*(n/d+1)), f i :=
      sum_le_sum_of_subset_of_nonneg (range_mono h₁) fun i _ _ => pf i
    _ ≤ _ := by
      rw [blocks]
      simp_rw [he, sum_const, card_range, nsmul_eq_mul, Nat.cast_add, Nat.cast_one]
      apply (mul_le_mul_of_nonneg_left sf (by positivity : 0 ≤ (↑(n/d) : ℝ) + 1)).trans
      nlinarith [mul_le_mul_of_nonneg_right h₂ ha]

/-- Pull a bound on a sampled sequence back to the corresponding progression. -/
lemma progression {m q : ℕ} (hq : 0 < q) (pf : ∀ i, 0 ≤ f i) (ha : 0 ≤ a)
    (h : Budget (fun i => f (m + q*i)) a) :
    Budget (fun x => if m ≤ x ∧ m ≡ x [MOD q] then f x else 0) (a/q) := by
  obtain ⟨K, hK⟩ := h
  refine ⟨K+a, fun n => ?_⟩
  have hs : (range n).filter (fun x => m ≤ x ∧ m ≡ x [MOD q]) ⊆
      (range (n/q+1)).image (fun i => m + q*i) := by
    intro x hx
    obtain ⟨hx, hmx, hmod⟩ := mem_filter.mp hx
    obtain ⟨t, ht⟩ := (Nat.modEq_iff_dvd' hmx).mp hmod
    refine mem_image.mpr ⟨t, mem_range.mpr ?_, by omega⟩
    apply Nat.lt_succ_of_le
    rw [Nat.le_div_iff_mul_le hq, Nat.mul_comm]
    have := mem_range.mp hx
    omega
  rw [← sum_filter]
  apply (sum_le_sum_of_subset_of_nonneg hs (fun i _ _ => pf i)).trans
  rw [sum_image (by
    intro i _ j _ e
    exact Nat.eq_of_mul_eq_mul_left hq (Nat.add_left_cancel e))]
  apply (hK (n/q+1)).trans
  rw [Nat.cast_add, Nat.cast_one]
  have hd : (↑(n/q) : ℝ) ≤ (n : ℝ) / q := Nat.cast_div_le
  linarith [mul_le_mul_of_nonneg_left hd ha, show a * ((n : ℝ) / q) = a / q * n by ring]

lemma harmonic_sum (n : ℕ) :
    ∑ i ∈ range n, (↑(i+1) : ℝ)⁻¹ = harmonic n := by
  simp only [harmonic, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast]

/-- Summation by parts. The unspent prefix bound is carried through the induction. -/
lemma Budget.harmonic_bound (hf : Budget f a) (hf₀ : 0 ≤ f 0) :
    ∃ K : ℝ, ∀ n : ℕ,
      ∑ i ∈ range n, f (i+1) * (↑(i+1) : ℝ)⁻¹ ≤ K + a * harmonic n := by
  obtain ⟨K, hK⟩ := hf
  let L := K + a
  let S (n : ℕ) := ∑ i ∈ range n, f (i+1)
  have remn (n : ℕ) : 0 ≤ L + a*n - S n := by
    specialize hK (n+1)
    rw [sum_range_succ', Nat.cast_add, Nat.cast_one] at hK
    unfold L S
    linarith
  refine ⟨L, fun n => ?_⟩
  have aux (t : ℕ) :
      (∑ i ∈ range t, f (i+1) * (↑(i+1) : ℝ)⁻¹) +
        (L + a*t - S t) * (↑(t+1) : ℝ)⁻¹ ≤ L + a * ∑ i ∈ range t, (↑(i+1) : ℝ)⁻¹ := by
    induction t with
    | zero => simp [S]
    | succ t ih =>
      have hs : S (t+1) = S t + f (t+1) := sum_range_succ _ _
      have h := mul_le_mul_of_nonneg_left
        (show (↑(t+1+1) : ℝ)⁻¹ ≤ (↑(t+1) : ℝ)⁻¹ by
          apply (inv_le_inv₀ (by positivity) (by positivity)).mpr
          exact_mod_cast Nat.le_succ _) (remn (t+1))
      rw [sum_range_succ, sum_range_succ, hs]
      rw [hs] at h
      push_cast at *
      linarith
  specialize aux n
  rw [harmonic_sum] at aux
  exact le_trans (le_add_of_nonneg_right (mul_nonneg (remn n) (by positivity))) aux

end Sieve
