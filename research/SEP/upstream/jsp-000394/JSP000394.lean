/-
The definition Set.HasLogDensity and statement of Erdos486.erdos_486 are
from Formal Conjectures, Copyright 2025 The Formal Conjectures Authors,
licensed under Apache-2.0. See NOTICE and LICENSES/Apache-2.0.txt.
The proofs and auxiliary statements in this file are original to this
project and released under the MIT license.
-/
import JSP000394.Oscillation

/-! # JSP-000394. Delayed residue exclusions need not have logarithmic density.

The negative solution is due to Shouqiao Wang with GPT-5.6. This construction
assigns a step to every endpoint using deterministic, multiplicative weights.
The same system works with strict or inclusive activation.
-/

open Filter Finset Real
open scoped Topology

def Set.HasLogDensity (A : Set ℕ) (d : ℝ) : Prop :=
  open scoped Classical in
  Tendsto (fun n : ℕ => (∑ k ≤ n with k ∈ A, (k : ℝ)⁻¹ / .log n : ℝ)) atTop (𝓝 d)

namespace Sieve
open scoped Classical

lemma density_iff (T : Set ℕ) (d : ℝ) :
    T.HasLogDensity d ↔ Tendsto (avg T) atTop (𝓝 d) := by
  unfold Set.HasLogDensity
  have he (n : ℕ) : (∑ k ≤ n with k ∈ T, (k : ℝ)⁻¹) = mass T n := by
    rw [← Nat.range_succ_eq_Iic, sum_filter, sum_range_succ']
    simp [mass]
  simp_rw [← Finset.sum_div, he]
  rfl

/-- Real cutoffs with the strict summation convention k < x. -/
noncomputable def realAvg (T : Set ℕ) (x : ℝ) : ℝ :=
  (∑ k ∈ range ⌈x⌉₊ with k ∈ T, (k : ℝ)⁻¹) / log x

lemma of_real_limit {T : Set ℕ} {d : ℝ} (h : Tendsto (realAvg T) atTop (𝓝 d)) :
    T.HasLogDensity d := by
  have h₁ : Tendsto (fun n : ℕ => realAvg T n) atTop (𝓝 d) :=
    h.comp tendsto_natCast_atTop_atTop
  have ht : Tendsto (fun n : ℕ => log n) atTop atTop :=
    tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  have h₂ : Tendsto (fun n : ℕ => (if n ∈ T then (n : ℝ)⁻¹ else 0) / log n)
      atTop (𝓝 0) := by
    have hu : Tendsto (fun n : ℕ => 1 / log n) atTop (𝓝 0) :=
      by simpa only [one_div, Function.comp_def] using tendsto_inv_atTop_zero.comp ht
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hu ?_ ?_
    · filter_upwards with n
      apply div_nonneg _ (log_natCast_nonneg n)
      split <;> positivity
    · filter_upwards [eventually_ge_atTop 1] with n hn
      apply div_le_div_of_nonneg_right _ (log_natCast_nonneg n)
      split
      · exact inv_le_one_of_one_le₀ (by exact_mod_cast hn)
      · norm_num
  have hs := h₁.add h₂
  rw [add_zero] at hs
  unfold Set.HasLogDensity
  refine hs.congr' (Eventually.of_forall fun n => ?_)
  simp only [realAvg, Nat.ceil_natCast, ← Nat.range_succ_eq_Iic, sum_filter,
    sum_range_succ, Finset.sum_div, ite_div, zero_div]

lemma between (X : System) : inclusive X ⊆ strict X :=
  fun _ h q hp hq he => h ⟨q, hp, hq.le, he⟩

/-- One system rules out both forms of the limit for every intermediate convention. -/
theorem counterexample :
    ∃ X : System, (∀ i : ℕ, ∃ q, i < q ∧ (X q).Nonempty) ∧
      ∀ T : Set ℕ, inclusive X ⊆ T → T ⊆ strict X →
      (¬ ∃ d, T.HasLogDensity d) ∧ (¬ ∃ d, Tendsto (realAvg T) atTop (𝓝 d)) := by
  obtain ⟨X, hs, hX⟩ := oscillation
  refine ⟨X, hs, fun T hi ht => ?_⟩
  have h : ¬ ∃ d, T.HasLogDensity d := by
    rintro ⟨d, hd⟩
    have lim := (density_iff T d).mp hd
    rcases lt_or_ge d (3/4) with hlt | hge
    · obtain ⟨i, hi'⟩ := eventually_atTop.mp (lim.eventually (gt_mem_nhds hlt))
      obtain ⟨n, _, hn, _, hhigh, _⟩ := hX T hi ht i
      have hh : avg T n < 3/4 := hi' n hn.le
      linarith
    · obtain ⟨i, hi'⟩ := eventually_atTop.mp
        (lim.eventually (lt_mem_nhds (show (1:ℝ)/2 < d by linarith)))
      obtain ⟨n, N, hn, hnN, _, hlow⟩ := hX T hi ht (i+4)
      have hh : 1/2 < avg T N := hi' N (by omega)
      have he := (lt_div_iff₀ (by positivity : 0 < (n : ℝ)+1)).mp (hh.trans_le hlow)
      linarith [show (4:ℝ) ≤ n by exact_mod_cast (show 4 ≤ n by omega)]
  exact ⟨h, fun ⟨d, hd⟩ => h ⟨d, of_real_limit hd⟩⟩

/-- The printed 1961 formulation (I.26.1)-(I.26.2), with nonempty residue
sets on an infinite set of positive moduli, inclusive activation and real cutoffs. -/
theorem printed :
    ∃ (A : Set ℕ) (X : System), A.Infinite ∧ (∀ q ∈ A, 0 < q ∧ (X q).Nonempty) ∧
      ¬ ∃ d : ℝ, Tendsto (fun x : ℝ =>
        (∑ m ∈ Ico 1 ⌈x⌉₊ with ∀ q ∈ A, q ≤ m → (m : ZMod q) ∉ X q, (m : ℝ)⁻¹) /
          log x) atTop (𝓝 d) := by
  obtain ⟨X, hs, hX⟩ := counterexample
  let A := {q : ℕ | 0 < q ∧ (X q).Nonempty}
  have inf : A.Infinite := by
    intro h
    obtain ⟨M, hM⟩ := h.bddAbove
    obtain ⟨q, hq, hn⟩ := hs M
    exact hq.not_ge (hM (show q ∈ A from ⟨by omega, hn⟩))
  refine ⟨A, X, inf, fun _ h => h, ?_⟩
  rintro ⟨d, hd⟩
  apply (hX _ Set.Subset.rfl (between X)).2
  refine ⟨d, hd.congr' (Eventually.of_forall fun x => ?_)⟩
  unfold realAvg
  congr 1
  apply sum_subset_zero_on_sdiff
  · intro m hm
    obtain ⟨h₁, h₂⟩ := mem_filter.mp hm
    refine mem_filter.mpr ⟨mem_range.mpr (mem_Ico.mp h₁).2, ?_⟩
    rintro ⟨q, hq, hqm, he⟩
    exact h₂ q ⟨hq, _, he⟩ hqm he
  · intro m hm
    obtain ⟨hm, hn⟩ := mem_sdiff.mp hm
    obtain ⟨h₁, h₂⟩ := mem_filter.mp hm
    by_cases h : m = 0
    · simp [h]
    exfalso
    exact hn (mem_filter.mpr ⟨mem_Ico.mpr ⟨by omega, mem_range.mp h₁⟩,
      fun q hq hqm he => h₂ ⟨q, hq.1, hqm, he⟩⟩)
  · intros
    rfl

end Sieve

namespace Erdos486

theorem erdos_486 :
    ¬ ∀ X : (n : ℕ) → Set (ZMod n),
      ∃ d, {m : ℕ | ∀ n, 0 < n → n < m → (m : ZMod n) ∉ X n}.HasLogDensity d := by
  obtain ⟨X, _, hX⟩ := Sieve.counterexample
  exact fun h => (hX _ (Sieve.between X) Set.Subset.rfl).1 (h X)

end Erdos486
