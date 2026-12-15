module

public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Algebra.Polynomial.Derivative
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Tactic

/-!
# Basic Univariate Polynomial and Approximation Lemmas for Erdős Problem #485

Implements:
1. Hajós's lemma (`hajos_card_support_ge`): a nonzero polynomial in `ℂ[X]` with a nonzero root
   of multiplicity `m` has at least `m + 1` nonzero terms.
2. Root-extraction in `ℂ[X^d]` (`support_dvd_of_sq_support_dvd`): if `g(0) ≠ 0` and every
   exponent in `(g ^ 2).support` is divisible by `d`, then every exponent in `g.support` is
   divisible by `d`.
3. Normalization (`normalize_poly`): reducing any `g : ℂ[X]` with `g.support.card ≥ 2` to
   `f₀ : ℂ[X]` with `f₀.coeff 0 ≠ 0` and gcd of exponents of `f₀ ^ 2` equal to `1`.
4. Base case `t ≤ 3` (`sq_support_card_ge_three`, `card_support_eq_two_of_sq_eq_three`).
5. Dirichlet's simultaneous approximation theorem (`dirichlet_approx`) via finite box pigeonhole.
-/

@[expose] public section

open Polynomial Finset

namespace Erdos485

/-- Shifting down by `k` (the minimal exponent in `p.support`) yields `p = X ^ k * q`
with `q.coeff 0 ≠ 0` and `q.support.card = p.support.card`. -/
lemma exists_mul_X_pow_of_min_support {R : Type*} [CommRing R] [IsDomain R]
    {p : R[X]} (hp : p ≠ 0) :
    ∃ (k : ℕ) (q : R[X]), p = X ^ k * q ∧ q.coeff 0 ≠ 0 ∧ q.support.card = p.support.card := by
  have hne : p.support.Nonempty := Polynomial.support_nonempty.mpr hp
  set k := p.support.min' hne
  have hk_mem : k ∈ p.support := Finset.min'_mem _ hne
  have hk_le : ∀ n ∈ p.support, k ≤ n := fun n hn => Finset.min'_le _ n hn
  let q : R[X] := ∑ n ∈ p.support, monomial (n - k) (p.coeff n)
  have hq_coeff : ∀ m, q.coeff m = p.coeff (m + k) := by
    intro m
    simp only [q, Polynomial.finsetSum_coeff, coeff_monomial]
    rw [Finset.sum_eq_single (m + k)]
    · simp
    · intro b hb hne'
      split_ifs with h
      · exfalso
        have hkb : k ≤ b := hk_le b hb
        omega
      · rfl
    · intro hnot
      have h0 : p.coeff (m + k) = 0 := Polynomial.notMem_support_iff.mp hnot
      simp [h0]
  have hpq : p = X ^ k * q := by
    ext n
    rw [coeff_X_pow_mul']
    split_ifs with hkn
    · rw [hq_coeff, Nat.sub_add_cancel hkn]
    · exact Polynomial.notMem_support_iff.mp (fun hn => hkn (hk_le n hn))
  have hq0 : q.coeff 0 ≠ 0 := by
    rw [hq_coeff, zero_add]
    exact Polynomial.mem_support_iff.mp hk_mem
  have hcard : q.support.card = p.support.card := by
    refine Finset.card_bij (fun m _ => m + k) ?_ ?_ ?_
    · intro m hm
      rw [Polynomial.mem_support_iff] at hm ⊢
      rwa [← hq_coeff]
    · intro m₁ _ m₂ _ h; omega
    · intro n hn
      refine ⟨n - k, ?_, Nat.sub_add_cancel (hk_le n hn)⟩
      rw [Polynomial.mem_support_iff, hq_coeff, Nat.sub_add_cancel (hk_le n hn)]
      exact Polynomial.mem_support_iff.mp hn
  exact ⟨k, q, hpq, hq0, hcard⟩

/-- In characteristic 0, if `q.coeff 0 ≠ 0`, then `q.derivative.support.card + 1 = q.support.card`. -/
lemma card_support_derivative_add_one {K : Type*} [Field K] [CharZero K]
    {q : K[X]} (hq0 : q.coeff 0 ≠ 0) :
    q.derivative.support.card + 1 = q.support.card := by
  have h0mem : (0 : ℕ) ∈ q.support := Polynomial.mem_support_iff.mpr hq0
  have hbij : q.derivative.support.card = (q.support.erase 0).card := by
    refine Finset.card_bij (fun n _ => n + 1) ?_ ?_ ?_
    · intro n hn
      rw [Finset.mem_erase, Polynomial.mem_support_iff]
      refine ⟨Nat.succ_ne_zero n, ?_⟩
      rw [Polynomial.mem_support_iff, Polynomial.coeff_derivative] at hn
      intro h0
      apply hn
      simp [h0]
    · intro n₁ _ n₂ _ h; omega
    · intro n hn
      rw [Finset.mem_erase, Polynomial.mem_support_iff] at hn
      obtain ⟨hn0, hcn⟩ := hn
      refine ⟨n - 1, ?_, Nat.sub_add_cancel (Nat.pos_of_ne_zero hn0)⟩
      rw [Polynomial.mem_support_iff, Polynomial.coeff_derivative,
        Nat.sub_add_cancel (Nat.pos_of_ne_zero hn0)]
      have hcast : ((n - 1 : ℕ) : K) + 1 ≠ 0 := by
        have h1 : ((n - 1 : ℕ) : K) + 1 = (n : K) := by
          exact_mod_cast Nat.sub_add_cancel (Nat.pos_of_ne_zero hn0)
        rw [h1]
        exact Nat.cast_ne_zero.mpr hn0
      exact mul_ne_zero hcn hcast
  rw [hbij, Finset.card_erase_add_one h0mem]

/-- If `(X - C ξ) ^ (m + 1) ∣ q`, then `(X - C ξ) ^ m ∣ q.derivative`. -/
lemma pow_dvd_derivative_of_pow_succ_dvd {K : Type*} [Field K]
    {q : K[X]} {ξ : K} {m : ℕ} (hdvd : (X - C ξ) ^ (m + 1) ∣ q) :
    (X - C ξ) ^ m ∣ q.derivative := by
  obtain ⟨r, rfl⟩ := hdvd
  rw [Polynomial.derivative_mul, Polynomial.derivative_pow,
    Polynomial.derivative_sub, Polynomial.derivative_X, Polynomial.derivative_C, sub_zero,
    mul_one]
  refine dvd_add ?_ ?_
  · refine ⟨((m + 1 : ℕ) : K[X]) * r, ?_⟩
    simp only [Nat.add_sub_cancel, map_natCast]
    ring
  · exact ⟨(X - C ξ) * r.derivative, by ring⟩

/-- **Lemma 1 (Hajós's Lemma):** Any nonzero polynomial `g : ℂ[X]` having a nonzero root `ξ ≠ 0`
of multiplicity `m` has at least `m + 1` nonzero terms. -/
theorem hajos_card_support_ge :
    ∀ (m : ℕ) (g : ℂ[X]) (_hg : g ≠ 0) (ξ : ℂ) (_hξ : ξ ≠ 0),
      m ≤ g.rootMultiplicity ξ → m + 1 ≤ g.support.card := by
  intro m
  induction m with
  | zero =>
    intro g hg _ _ _
    have hne : g.support.Nonempty := Polynomial.support_nonempty.mpr hg
    exact Finset.card_pos.mpr hne
  | succ m ih =>
    intro g hg ξ hξ hmul
    obtain ⟨k, q, hgq, hq0, hcard⟩ := exists_mul_X_pow_of_min_support hg
    have hq_ne : q ≠ 0 := by intro h; simp [h] at hq0
    have hq_mul : m + 1 ≤ q.rootMultiplicity ξ := by
      have hX : (X ^ k : ℂ[X]).rootMultiplicity ξ = 0 := by
        rw [Polynomial.rootMultiplicity_eq_zero_iff]
        intro hroot
        exfalso
        simp [Polynomial.IsRoot, hξ] at hroot
      have hprod : g.rootMultiplicity ξ = (X ^ k : ℂ[X]).rootMultiplicity ξ + q.rootMultiplicity ξ := by
        rw [hgq, Polynomial.rootMultiplicity_mul (mul_ne_zero (pow_ne_zero k X_ne_zero) hq_ne)]
      omega
    have hq'_ne : q.derivative ≠ 0 := by
      intro h0
      have hdeg : q.natDegree = 0 := Polynomial.derivative_eq_zero.mp h0
      have hroot : q.IsRoot ξ :=
        (Polynomial.rootMultiplicity_pos hq_ne).mp (by omega)
      rw [Polynomial.eq_C_of_natDegree_eq_zero hdeg] at hroot
      simp only [Polynomial.IsRoot, Polynomial.eval_C] at hroot
      exact hq0 hroot
    have hq'_mul : m ≤ q.derivative.rootMultiplicity ξ := by
      rw [Polynomial.le_rootMultiplicity_iff hq'_ne]
      exact pow_dvd_derivative_of_pow_succ_dvd
        ((Polynomial.le_rootMultiplicity_iff hq_ne).mp hq_mul)
    have hih := ih q.derivative hq'_ne ξ hξ hq'_mul
    have hder := card_support_derivative_add_one hq0
    omega

/-- **Lemma 2 (Root extraction in `ℂ[X^d]`):** If `g : ℂ[X]` has `g.coeff 0 ≠ 0` and every
exponent in `(g ^ 2).support` is divisible by `d`, then every exponent in `g.support` is
divisible by `d`. -/
theorem support_dvd_of_sq_support_dvd {g : ℂ[X]} (hg0 : g.coeff 0 ≠ 0) {d : ℕ}
    (hsq : ∀ n ∈ (g ^ 2).support, d ∣ n) :
    ∀ n ∈ g.support, d ∣ n := by
  by_contra h
  push Not at h
  let bad := g.support.filter (fun n => ¬ d ∣ n)
  have hbad_ne : bad.Nonempty := by
    obtain ⟨n, hn, hnd⟩ := h
    exact ⟨n, Finset.mem_filter.mpr ⟨hn, hnd⟩⟩
  set r := bad.min' hbad_ne
  have hr_mem : r ∈ bad := Finset.min'_mem _ hbad_ne
  have hr_supp : r ∈ g.support := (Finset.mem_filter.mp hr_mem).1
  have hr_ndvd : ¬ d ∣ r := (Finset.mem_filter.mp hr_mem).2
  have hr_pos : 0 < r := by
    by_contra h0
    have hr0 : r = 0 := by omega
    rw [hr0] at hr_ndvd
    exact hr_ndvd (dvd_zero d)
  have hlt_dvd : ∀ m ∈ g.support, m < r → d ∣ m := by
    intro m hm hmr
    by_contra hmd
    have hmbad : m ∈ bad := Finset.mem_filter.mpr ⟨hm, hmd⟩
    have := Finset.min'_le bad m hmbad
    omega
  have hcoeff : (g ^ 2).coeff r = 2 * g.coeff 0 * g.coeff r := by
    rw [sq, Polynomial.coeff_mul]
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => g.coeff i * g.coeff j) r]
    have hsum : ∑ i ∈ Finset.range (r + 1), g.coeff i * g.coeff (r - i) =
        g.coeff 0 * g.coeff r + g.coeff r * g.coeff 0 := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_range.mpr (by omega : 0 < r + 1))]
      have hr_in : r ∈ (Finset.range (r + 1)).erase 0 := by
        rw [Finset.mem_erase, Finset.mem_range]
        exact ⟨Nat.ne_of_gt hr_pos, Nat.lt_succ_self r⟩
      rw [← Finset.add_sum_erase _ _ hr_in]
      have hzero : ∑ x ∈ ((Finset.range (r + 1)).erase 0).erase r, g.coeff x * g.coeff (r - x) = 0 := by
        refine Finset.sum_eq_zero fun x hx => ?_
        rw [Finset.mem_erase, Finset.mem_erase, Finset.mem_range] at hx
        obtain ⟨hxr, hx0, hxle⟩ := hx
        have hxltr : x < r := by omega
        have hrxltr : r - x < r := by omega
        by_cases hxsupp : x ∈ g.support
        · by_cases hrxsupp : r - x ∈ g.support
          · exfalso
            have h1 := hlt_dvd x hxsupp hxltr
            have h2 := hlt_dvd (r - x) hrxsupp hrxltr
            have h3 := dvd_add h1 h2
            rw [Nat.add_sub_of_le (le_of_lt hxltr)] at h3
            exact hr_ndvd h3
          · rw [Polynomial.notMem_support_iff.mp hrxsupp, mul_zero]
        · rw [Polynomial.notMem_support_iff.mp hxsupp, zero_mul]
      simp [hzero]
    rw [hsum]
    ring
  have hcoeff_ne : (g ^ 2).coeff r ≠ 0 := by
    rw [hcoeff]
    exact mul_ne_zero (mul_ne_zero two_ne_zero hg0) (Polynomial.mem_support_iff.mp hr_supp)
  exact hr_ndvd (hsq r (Polynomial.mem_support_iff.mpr hcoeff_ne))

/-- If every exponent in `g.support` is divisible by `d > 0`, we can compress `g` to `f₀`
with `g = f₀.comp (X ^ d)` preserving `support.card` and `(· ^ 2).support.card`. -/
lemma compress_by_dvd {g : ℂ[X]} {d : ℕ} (hd : 0 < d) (hdvd : ∀ n ∈ g.support, d ∣ n) :
    ∃ f₀ : ℂ[X], g = f₀.comp (X ^ d) ∧
      f₀.support.card = g.support.card ∧
      (f₀ ^ 2).support.card = (g ^ 2).support.card ∧
      (∀ n, f₀.coeff n = g.coeff (n * d)) ∧
      (∀ n, (f₀ ^ 2).coeff n = (g ^ 2).coeff (n * d)) := by
  let f₀ : ℂ[X] := ∑ n ∈ g.support, monomial (n / d) (g.coeff n)
  have hf₀_coeff : ∀ m, f₀.coeff m = g.coeff (m * d) := by
    intro m
    simp only [f₀, Polynomial.finsetSum_coeff, coeff_monomial]
    rw [Finset.sum_eq_single (m * d)]
    · simp [Nat.mul_div_cancel m hd]
    · intro b hb hne
      split_ifs with h
      · exfalso
        obtain ⟨k, rfl⟩ := hdvd b hb
        rw [mul_comm d k, Nat.mul_div_cancel k hd] at h
        exact hne (by rw [h, mul_comm])
      · rfl
    · intro hnot
      have h0 : g.coeff (m * d) = 0 := Polynomial.notMem_support_iff.mp hnot
      simp [h0]
  have hcomp : g = f₀.comp (X ^ d) := by
    ext n
    rw [Polynomial.comp_eq_sum_left]
    simp only [Polynomial.sum_def, Polynomial.finsetSum_coeff]
    by_cases hdn : d ∣ n
    · obtain ⟨m, rfl⟩ := hdn
      rw [Finset.sum_eq_single m]
      · rw [← pow_mul, mul_comm d m, coeff_C_mul_X_pow]
        simp [hf₀_coeff]
      · intro b _ hbm
        rw [← pow_mul, coeff_C_mul_X_pow]
        split_ifs with heq
        · exfalso
          exact hbm (Nat.eq_of_mul_eq_mul_right hd (by linarith))
        · rfl
      · intro hmnot
        have hm0 : f₀.coeff m = 0 := Polynomial.notMem_support_iff.mp hmnot
        rw [hm0, map_zero, zero_mul, coeff_zero]
    · rw [Finset.sum_eq_zero]
      · exact Polynomial.notMem_support_iff.mp (fun hn => hdn (hdvd n hn))
      · intro b _
        rw [← pow_mul, coeff_C_mul_X_pow]
        split_ifs with heq
        · exfalso; exact hdn ⟨b, by linarith⟩
        · rfl
  have hsq_comp : g ^ 2 = (f₀ ^ 2).comp (X ^ d) := by
    rw [hcomp, Polynomial.pow_comp]
  have hsq_coeff : ∀ m, (f₀ ^ 2).coeff m = (g ^ 2).coeff (m * d) := by
    intro m
    rw [hsq_comp, Polynomial.comp_eq_sum_left]
    simp only [Polynomial.sum_def, Polynomial.finsetSum_coeff]
    rw [Finset.sum_eq_single m]
    · rw [← pow_mul, coeff_C_mul_X_pow, mul_comm d m]
      simp
    · intro b _ hbm
      rw [← pow_mul, coeff_C_mul_X_pow]
      split_ifs with heq
      · exfalso; exact hbm (Nat.eq_of_mul_eq_mul_right hd (by linarith))
      · rfl
    · intro hmnot
      have hm0 : (f₀ ^ 2).coeff m = 0 := Polynomial.notMem_support_iff.mp hmnot
      simp [hm0]
  have hsq_dvd : ∀ n ∈ (g ^ 2).support, d ∣ n := by
    intro n hn
    rw [hsq_comp, Polynomial.mem_support_iff, Polynomial.comp_eq_sum_left] at hn
    simp only [Polynomial.sum_def, Polynomial.finsetSum_coeff] at hn
    by_contra hnd
    apply hn
    refine Finset.sum_eq_zero fun b _ => ?_
    rw [← pow_mul, coeff_C_mul_X_pow]
    split_ifs with heq
    · exfalso; exact hnd ⟨b, by linarith⟩
    · rfl
  have hcard1 : f₀.support.card = g.support.card := by
    refine Finset.card_bij (fun m _ => m * d) ?_ ?_ ?_
    · intro m hm
      rw [Polynomial.mem_support_iff] at hm ⊢
      rwa [← hf₀_coeff]
    · intro m₁ _ m₂ _ h; exact Nat.eq_of_mul_eq_mul_right hd h
    · intro n hn
      obtain ⟨m, rfl⟩ := hdvd n hn
      refine ⟨m, ?_, mul_comm m d⟩
      rw [Polynomial.mem_support_iff, hf₀_coeff, mul_comm m d]
      exact Polynomial.mem_support_iff.mp hn
  have hcard2 : (f₀ ^ 2).support.card = (g ^ 2).support.card := by
    refine Finset.card_bij (fun m _ => m * d) ?_ ?_ ?_
    · intro m hm
      rw [Polynomial.mem_support_iff] at hm ⊢
      rwa [← hsq_coeff]
    · intro m₁ _ m₂ _ h; exact Nat.eq_of_mul_eq_mul_right hd h
    · intro n hn
      obtain ⟨m, rfl⟩ := hsq_dvd n hn
      refine ⟨m, ?_, mul_comm m d⟩
      rw [Polynomial.mem_support_iff, hsq_coeff, mul_comm m d]
      exact Polynomial.mem_support_iff.mp hn
  exact ⟨f₀, hcomp, hcard1, hcard2, hf₀_coeff, hsq_coeff⟩

/-- **Normalization:** Any polynomial `g : ℂ[X]` with `g.support.card ≥ 2` can be reduced to
`f₀ : ℂ[X]` with `f₀.coeff 0 ≠ 0`, `f₀.support.card = g.support.card`,
`(f₀ ^ 2).support.card = (g ^ 2).support.card`, and `(f₀ ^ 2).support.gcd id = 1`. -/
theorem normalize_poly {g : ℂ[X]} (hg : 2 ≤ g.support.card) :
    ∃ f₀ : ℂ[X], f₀.coeff 0 ≠ 0 ∧
      f₀.support.card = g.support.card ∧
      (f₀ ^ 2).support.card = (g ^ 2).support.card ∧
      (f₀ ^ 2).support.gcd id = 1 := by
  have hg_ne : g ≠ 0 := by
    intro h; simp [h] at hg
  obtain ⟨k, q, hgq, hq0, hqcard⟩ := exists_mul_X_pow_of_min_support hg_ne
  have hq_sq_card : (q ^ 2).support.card = (g ^ 2).support.card := by
    have hsq : g ^ 2 = X ^ (2 * k) * q ^ 2 := by
      rw [hgq, mul_pow, ← pow_mul, mul_comm k 2]
    rw [hsq]
    refine Finset.card_bij (fun n _ => n + 2 * k) ?_ ?_ ?_
    · intro n hn
      rw [Polynomial.mem_support_iff] at hn ⊢
      rw [coeff_X_pow_mul']
      simp [hn]
    · intro n₁ _ n₂ _ h; omega
    · intro n hn
      rw [Polynomial.mem_support_iff, coeff_X_pow_mul'] at hn
      split_ifs at hn with hle
      · exact ⟨n - 2 * k, Polynomial.mem_support_iff.mpr hn, Nat.sub_add_cancel hle⟩
      · exact absurd rfl hn
  have hq_ne : q ≠ 0 := by intro h; simp [h] at hq0
  have hq_deg : 0 < q.natDegree := by
    by_contra h0
    have hd0 : q.natDegree = 0 := by omega
    have hsub : q.support ⊆ {0} := by
      intro n hn
      simp only [Finset.mem_singleton]
      have := Polynomial.le_natDegree_of_mem_supp n hn
      omega
    have := Finset.card_le_card hsub
    simp at this
    omega
  set d := (q ^ 2).support.gcd id
  have hq2_deg : 0 < (q ^ 2).natDegree := by
    rw [Polynomial.natDegree_pow]; omega
  have hd_pos : 0 < d := by
    by_contra h0
    have hd0 : d = 0 := by omega
    have hmem : (q ^ 2).natDegree ∈ (q ^ 2).support :=
      Polynomial.natDegree_mem_support_of_nonzero (pow_ne_zero 2 hq_ne)
    have hdiv : d ∣ (q ^ 2).natDegree := Finset.gcd_dvd hmem
    rw [hd0, zero_dvd_iff] at hdiv
    omega
  have hq_dvd : ∀ n ∈ q.support, d ∣ n :=
    support_dvd_of_sq_support_dvd hq0 (fun n hn => Finset.gcd_dvd hn)
  obtain ⟨f₀, _, hf₀card, hf₀sqcard, hf₀coeff, hf₀sqcoeff⟩ := compress_by_dvd hd_pos hq_dvd
  have hf₀0 : f₀.coeff 0 ≠ 0 := by
    rw [hf₀coeff, zero_mul]; exact hq0
  have hgcd1 : (f₀ ^ 2).support.gcd id = 1 := by
    set e := (f₀ ^ 2).support.gcd id
    have he_dvd_q2 : ∀ n ∈ (q ^ 2).support, e * d ∣ n := by
      intro n hn
      have hdn : d ∣ n := Finset.gcd_dvd hn
      obtain ⟨m, rfl⟩ := hdn
      have hm : m ∈ (f₀ ^ 2).support := by
        rw [Polynomial.mem_support_iff, hf₀sqcoeff, mul_comm m d]
        exact Polynomial.mem_support_iff.mp hn
      have hem : e ∣ m := Finset.gcd_dvd hm
      obtain ⟨t, rfl⟩ := hem
      exact ⟨t, by ring⟩
    have hed_dvd : e * d ∣ d := Finset.dvd_gcd he_dvd_q2
    have hed_le : e * d ≤ d := Nat.le_of_dvd hd_pos hed_dvd
    have he_pos : 0 < e := by
      by_contra h0
      have he0 : e = 0 := by omega
      have hmem : (f₀ ^ 2).natDegree ∈ (f₀ ^ 2).support :=
        Polynomial.natDegree_mem_support_of_nonzero (pow_ne_zero 2 (by intro h; simp [h] at hf₀0))
      have hdiv : e ∣ (f₀ ^ 2).natDegree := Finset.gcd_dvd hmem
      rw [he0, zero_dvd_iff] at hdiv
      have hq2_supp_ne : (q ^ 2).natDegree ∈ (q ^ 2).support :=
        Polynomial.natDegree_mem_support_of_nonzero (pow_ne_zero 2 hq_ne)
      obtain ⟨m, hm⟩ := Finset.gcd_dvd (f := id) hq2_supp_ne
      have hm_pos : 0 < m := by
        by_contra h0'; have hm0 : m = 0 := by omega
        simp [hm0] at hm; omega
      have hm_supp : m ∈ (f₀ ^ 2).support := by
        rw [Polynomial.mem_support_iff, hf₀sqcoeff, mul_comm m d, ← hm]
        exact Polynomial.mem_support_iff.mp hq2_supp_ne
      have := Polynomial.le_natDegree_of_mem_supp m hm_supp
      omega
    have he_le1 : e ≤ 1 := by
      by_contra hgt
      have : 2 * d ≤ e * d := Nat.mul_le_mul_right d (by omega)
      omega
    omega
  exact ⟨f₀, hf₀0, by omega, by omega, hgcd1⟩

/-- If `g : ℂ[X]` has at least 2 nonzero terms, then `g ^ 2` has at least 3 nonzero terms. -/
theorem sq_support_card_ge_three {g : ℂ[X]} (hg : 2 ≤ g.support.card) :
    3 ≤ (g ^ 2).support.card := by
  obtain ⟨f₀, hf₀0, hf₀card, hf₀sqcard, _⟩ := normalize_poly hg
  rw [← hf₀sqcard]
  have hf₀_ne : f₀ ≠ 0 := by intro h; simp [h] at hf₀0
  have hdeg : 0 < f₀.natDegree := by
    by_contra h0
    have hd0 : f₀.natDegree = 0 := by omega
    have hsub : f₀.support ⊆ {0} := by
      intro n hn
      simp only [Finset.mem_singleton]
      have := Polynomial.le_natDegree_of_mem_supp n hn
      omega
    have := Finset.card_le_card hsub
    simp at this
    omega
  obtain ⟨ξ, hξ⟩ := Complex.exists_root (show 0 < f₀.degree by
    rw [Polynomial.degree_eq_natDegree hf₀_ne]; exact_mod_cast hdeg)
  have hξ_ne : ξ ≠ 0 := by
    intro h0; subst h0
    rw [Polynomial.IsRoot, ← Polynomial.coeff_zero_eq_eval_zero] at hξ
    exact hf₀0 hξ
  have hmul : 2 ≤ (f₀ ^ 2).rootMultiplicity ξ := by
    rw [sq, Polynomial.rootMultiplicity_mul (mul_ne_zero hf₀_ne hf₀_ne)]
    have h1 : 1 ≤ f₀.rootMultiplicity ξ :=
      (Polynomial.rootMultiplicity_pos hf₀_ne).mpr hξ
    omega
  exact hajos_card_support_ge 2 (f₀ ^ 2) (pow_ne_zero 2 hf₀_ne) ξ hξ_ne hmul

/-- **Base case `t = 3`:** If `g : ℂ[X]` has `g.support.card ≥ 2` and `(g ^ 2).support.card = 3`,
then `g.support.card = 2`. -/
theorem card_support_eq_two_of_sq_eq_three {g : ℂ[X]} (hg : 2 ≤ g.support.card)
    (hsq : (g ^ 2).support.card = 3) : g.support.card = 2 := by
  obtain ⟨f₀, hf₀0, hf₀card, hf₀sqcard, hgcd1⟩ := normalize_poly hg
  rw [← hf₀card]
  have hf₀_ne : f₀ ≠ 0 := by intro h; simp [h] at hf₀0
  have hf₀2_ne : f₀ ^ 2 ≠ 0 := pow_ne_zero 2 hf₀_ne
  have hcard3 : (f₀ ^ 2).support.card = 3 := by omega
  have h0_mem : (0 : ℕ) ∈ (f₀ ^ 2).support := by
    rw [Polynomial.mem_support_iff, sq, Polynomial.mul_coeff_zero]
    exact mul_ne_zero hf₀0 hf₀0
  have h2_card : ((f₀ ^ 2).support.erase 0).card = 2 := by
    have := Finset.card_erase_add_one h0_mem
    omega
  obtain ⟨n₁, n₂, hne12, hpair⟩ := Finset.card_eq_two.mp h2_card
  suffices hmain : ∀ m₁ m₂ : ℕ, 0 < m₁ → m₁ < m₂ →
      (f₀ ^ 2).support = {0, m₁, m₂} → f₀.support.card = 2 by
    have hmem1 : n₁ ∈ (f₀ ^ 2).support.erase 0 := by rw [hpair]; simp
    have hmem2 : n₂ ∈ (f₀ ^ 2).support.erase 0 := by rw [hpair]; simp
    have hpos1 : 0 < n₁ := Nat.pos_of_ne_zero (Finset.mem_erase.mp hmem1).1
    have hpos2 : 0 < n₂ := Nat.pos_of_ne_zero (Finset.mem_erase.mp hmem2).1
    have hsupp : (f₀ ^ 2).support = {0, n₁, n₂} := by
      rw [← Finset.insert_erase h0_mem, hpair]
    rcases lt_or_gt_of_ne hne12 with hlt | hgt
    · exact hmain n₁ n₂ hpos1 hlt hsupp
    · exact hmain n₂ n₁ hpos2 hgt (by rw [hsupp]; ext x; simp; tauto)
  intro n₁ n₂ hn₁ hn₁₂ hsupp
  set a₀ := (f₀ ^ 2).coeff 0
  set a₁ := (f₀ ^ 2).coeff n₁
  set a₂ := (f₀ ^ 2).coeff n₂
  have ha₀ : a₀ ≠ 0 := Polynomial.mem_support_iff.mp (by rw [hsupp]; simp)
  have ha₁ : a₁ ≠ 0 := Polynomial.mem_support_iff.mp (by rw [hsupp]; simp)
  have ha₂ : a₂ ≠ 0 := Polynomial.mem_support_iff.mp (by rw [hsupp]; simp)
  have hf₀2_eq : f₀ ^ 2 = C a₀ + C a₁ * X ^ n₁ + C a₂ * X ^ n₂ := by
    rw [Polynomial.as_sum_support_C_mul_X_pow (f₀ ^ 2), hsupp]
    have h01 : (0 : ℕ) ∉ ({n₁, n₂} : Finset ℕ) := by simp; omega
    have h12 : n₁ ∉ ({n₂} : Finset ℕ) := by simp; omega
    rw [Finset.sum_insert h01, Finset.sum_insert h12, Finset.sum_singleton]
    simp only [pow_zero, mul_one, a₀, a₁, a₂]
    ring
  have hgcd12 : Nat.gcd n₁ n₂ = 1 := by
    rw [hsupp] at hgcd1
    have h' : GCDMonoid.gcd n₁ n₂ = 1 := by
      simpa [Finset.gcd_insert, Finset.gcd_singleton] using hgcd1
    exact h'
  have hroot_uniq : ∀ ξ₁ ξ₂ : ℂ, f₀.IsRoot ξ₁ → f₀.IsRoot ξ₂ → ξ₁ = ξ₂ := by
    intro ξ₁ ξ₂ h₁ h₂
    have hval : ∀ ξ : ℂ, f₀.IsRoot ξ →
        a₁ * ξ ^ n₁ = -((n₂ : ℂ) / ((n₂ : ℂ) - n₁)) * a₀ ∧
        a₂ * ξ ^ n₂ = ((n₁ : ℂ) / ((n₂ : ℂ) - n₁)) * a₀ := by
      intro ξ hξ
      have hξ0 : ξ ≠ 0 := by
        intro h0; subst h0
        rw [Polynomial.IsRoot, ← Polynomial.coeff_zero_eq_eval_zero] at hξ
        exact hf₀0 hξ
      have he1 : a₀ + a₁ * ξ ^ n₁ + a₂ * ξ ^ n₂ = 0 := by
        have : (f₀ ^ 2).eval ξ = 0 := by simp [Polynomial.IsRoot.eq_zero hξ]
        rw [hf₀2_eq] at this
        simpa using this
      have he2 : (n₁ : ℂ) * (a₁ * ξ ^ n₁) + (n₂ : ℂ) * (a₂ * ξ ^ n₂) = 0 := by
        have hder : (f₀ ^ 2).derivative.eval ξ = 0 := by
          rw [Polynomial.derivative_pow]
          simp [Polynomial.IsRoot.eq_zero hξ]
        have hder_eq : (f₀ ^ 2).derivative =
            C a₁ * (n₁ : ℂ[X]) * X ^ (n₁ - 1) + C a₂ * (n₂ : ℂ[X]) * X ^ (n₂ - 1) := by
          rw [hf₀2_eq]
          simp [Polynomial.derivative_X_pow]
          ring
        rw [hder_eq] at hder
        simp only [eval_add, eval_mul, eval_C, eval_natCast, eval_pow, eval_X] at hder
        have hmulξ : ξ * (a₁ * (n₁ : ℂ) * ξ ^ (n₁ - 1) + a₂ * (n₂ : ℂ) * ξ ^ (n₂ - 1)) = 0 := by
          rw [hder, mul_zero]
        have h1 : ξ * ξ ^ (n₁ - 1) = ξ ^ n₁ := by
          rw [← pow_succ', Nat.sub_add_cancel (by omega)]
        have h2 : ξ * ξ ^ (n₂ - 1) = ξ ^ n₂ := by
          rw [← pow_succ', Nat.sub_add_cancel (by omega)]
        calc (n₁ : ℂ) * (a₁ * ξ ^ n₁) + (n₂ : ℂ) * (a₂ * ξ ^ n₂)
            = (n₁ : ℂ) * (a₁ * (ξ * ξ ^ (n₁ - 1))) + (n₂ : ℂ) * (a₂ * (ξ * ξ ^ (n₂ - 1))) := by
                rw [h1, h2]
          _ = ξ * (a₁ * (n₁ : ℂ) * ξ ^ (n₁ - 1) + a₂ * (n₂ : ℂ) * ξ ^ (n₂ - 1)) := by ring
          _ = 0 := hmulξ
      have hdiff : ((n₂ : ℂ) - (n₁ : ℂ)) ≠ 0 := by
        intro hd
        have : (n₂ : ℂ) = (n₁ : ℂ) := sub_eq_zero.mp hd
        have : n₂ = n₁ := Nat.cast_injective this
        omega
      constructor
      · field_simp [hdiff]
        linear_combination (n₂ : ℂ) * he1 - he2
      · field_simp [hdiff]
        linear_combination -(n₁ : ℂ) * he1 + he2
    have hξ₁_ne : ξ₁ ≠ 0 := by
      intro h0; subst h0
      rw [Polynomial.IsRoot, ← Polynomial.coeff_zero_eq_eval_zero] at h₁
      exact hf₀0 h₁
    have hξ₂_ne : ξ₂ ≠ 0 := by
      intro h0; subst h0
      rw [Polynomial.IsRoot, ← Polynomial.coeff_zero_eq_eval_zero] at h₂
      exact hf₀0 h₂
    have hpow1 : ξ₁ ^ n₁ = ξ₂ ^ n₁ := by
      have hv1 := (hval ξ₁ h₁).1
      have hv2 := (hval ξ₂ h₂).1
      exact mul_left_cancel₀ ha₁ (hv1.trans hv2.symm)
    have hpow2 : ξ₁ ^ n₂ = ξ₂ ^ n₂ := by
      have hv1 := (hval ξ₁ h₁).2
      have hv2 := (hval ξ₂ h₂).2
      exact mul_left_cancel₀ ha₂ (hv1.trans hv2.symm)
    have hbez : (1 : ℤ) = (n₁ : ℤ) * Nat.gcdA n₁ n₂ + (n₂ : ℤ) * Nat.gcdB n₁ n₂ := by
      have := Nat.gcd_eq_gcd_ab n₁ n₂
      rw [hgcd12] at this
      simpa using this
    have hz1 : ξ₁ ^ (n₁ : ℤ) = ξ₂ ^ (n₁ : ℤ) := by exact_mod_cast hpow1
    have hz2 : ξ₁ ^ (n₂ : ℤ) = ξ₂ ^ (n₂ : ℤ) := by exact_mod_cast hpow2
    calc ξ₁ = ξ₁ ^ (1 : ℤ) := (zpow_one ξ₁).symm
      _ = ξ₁ ^ ((n₁ : ℤ) * Nat.gcdA n₁ n₂ + (n₂ : ℤ) * Nat.gcdB n₁ n₂) := by rw [← hbez]
      _ = (ξ₁ ^ (n₁ : ℤ)) ^ Nat.gcdA n₁ n₂ * (ξ₁ ^ (n₂ : ℤ)) ^ Nat.gcdB n₁ n₂ := by
          rw [zpow_add₀ hξ₁_ne, zpow_mul, zpow_mul]
      _ = (ξ₂ ^ (n₁ : ℤ)) ^ Nat.gcdA n₁ n₂ * (ξ₂ ^ (n₂ : ℤ)) ^ Nat.gcdB n₁ n₂ := by
          rw [hz1, hz2]
      _ = ξ₂ ^ ((n₁ : ℤ) * Nat.gcdA n₁ n₂ + (n₂ : ℤ) * Nat.gcdB n₁ n₂) := by
          rw [zpow_add₀ hξ₂_ne, zpow_mul, zpow_mul]
      _ = ξ₂ ^ (1 : ℤ) := by rw [← hbez]
      _ = ξ₂ := zpow_one ξ₂
  have hdeg_pos : 0 < f₀.natDegree := by
    by_contra h0
    have hd0 : f₀.natDegree = 0 := by omega
    have hsub : f₀.support ⊆ {0} := fun n hn => by
      simp only [Finset.mem_singleton]
      have := Polynomial.le_natDegree_of_mem_supp n hn; omega
    have := Finset.card_le_card hsub; simp at this; omega
  obtain ⟨ξ, hξ⟩ := Complex.exists_root (show 0 < f₀.degree by
    rw [Polynomial.degree_eq_natDegree hf₀_ne]; exact_mod_cast hdeg_pos)
  have hξ_ne : ξ ≠ 0 := by
    intro h0; subst h0
    rw [Polynomial.IsRoot, ← Polynomial.coeff_zero_eq_eval_zero] at hξ
    exact hf₀0 hξ
  have hroots_eq : f₀.roots = Multiset.replicate f₀.natDegree ξ := by
    rw [Multiset.eq_replicate]
    refine ⟨IsAlgClosed.card_roots_eq_natDegree, fun r hr => ?_⟩
    exact hroot_uniq r ξ ((Polynomial.mem_roots hf₀_ne).mp hr) hξ
  have hmul_f₀ : f₀.rootMultiplicity ξ = f₀.natDegree := by
    rw [← Polynomial.count_roots, hroots_eq, Multiset.count_replicate_self]
  have hmul_sq : 2 * f₀.natDegree ≤ (f₀ ^ 2).rootMultiplicity ξ := by
    rw [sq, Polynomial.rootMultiplicity_mul (mul_ne_zero hf₀_ne hf₀_ne), hmul_f₀]
    omega
  have hhajos := hajos_card_support_ge (2 * f₀.natDegree) (f₀ ^ 2) hf₀2_ne ξ hξ_ne hmul_sq
  have hdeg1 : f₀.natDegree = 1 := by omega
  have hsub : f₀.support ⊆ {0, 1} := fun n hn => by
    have := Polynomial.le_natDegree_of_mem_supp n hn
    simp; omega
  have hle2 : f₀.support.card ≤ 2 := (Finset.card_le_card hsub).trans (by simp)
  omega

/-- **Dirichlet's simultaneous approximation theorem (integer form):**
For `k` natural numbers `n : Fin k → ℕ`, a positive denominator `N > 0`, and `Q > 0`,
there exist `p_last` with `0 < p_last ≤ Q ^ k` and `p : Fin k → ℤ` such that
`|(p_last : ℤ) * n j - (N : ℤ) * p j| * Q < N` for all `j : Fin k`. -/
theorem dirichlet_approx {k : ℕ} (n : Fin k → ℕ) {N Q : ℕ} (hN : 0 < N) (hQ : 0 < Q) :
    ∃ (p_last : ℕ) (p : Fin k → ℤ),
      0 < p_last ∧ p_last ≤ Q ^ k ∧
      ∀ j : Fin k, |((p_last : ℤ) * (n j : ℤ) - (N : ℤ) * p j)| * (Q : ℤ) < (N : ℤ) := by
  let box : Fin (Q ^ k + 1) → (Fin k → Fin Q) := fun m j =>
    ⟨(Q * ((m.val * n j) % N)) / N, by
      rw [Nat.div_lt_iff_lt_mul hN]
      exact Nat.mul_lt_mul_of_pos_left (Nat.mod_lt _ hN) hQ⟩
  have hcard : Fintype.card (Fin k → Fin Q) < Fintype.card (Fin (Q ^ k + 1)) := by
    simp [Fintype.card_pi]
  obtain ⟨m₁, m₂, hne, heq⟩ := Fintype.exists_ne_map_eq_of_card_lt box hcard
  suffices hord : ∀ a b : Fin (Q ^ k + 1), a.val < b.val → box a = box b →
      ∃ (p_last : ℕ) (p : Fin k → ℤ),
        0 < p_last ∧ p_last ≤ Q ^ k ∧
        ∀ j : Fin k, |((p_last : ℤ) * (n j : ℤ) - (N : ℤ) * p j)| * (Q : ℤ) < (N : ℤ) by
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with hlt | hgt
    · exact hord m₁ m₂ hlt heq
    · exact hord m₂ m₁ hgt heq.symm
  intro a b hab hbox
  refine ⟨b.val - a.val, fun j => (((b.val * n j) / N : ℕ) : ℤ) - (((a.val * n j) / N : ℕ) : ℤ),
    by omega, by omega, fun j => ?_⟩
  dsimp only
  have hbj : (Q * ((a.val * n j) % N)) / N = (Q * ((b.val * n j) % N)) / N :=
    congrArg Fin.val (congrFun hbox j)
  set ra := (a.val * n j) % N
  set rb := (b.val * n j) % N
  set qa := (a.val * n j) / N
  set qb := (b.val * n j) / N
  have hda : a.val * n j = N * qa + ra := (Nat.div_add_mod (a.val * n j) N).symm
  have hdb : b.val * n j = N * qb + rb := (Nat.div_add_mod (b.val * n j) N).symm
  have hval : ((b.val - a.val : ℕ) : ℤ) * (n j : ℤ) - (N : ℤ) * ((qb : ℤ) - qa) =
      (rb : ℤ) - (ra : ℤ) := by
    have hba : ((b.val - a.val : ℕ) : ℤ) = (b.val : ℤ) - (a.val : ℤ) := Nat.cast_sub (le_of_lt hab)
    have hda' : (a.val : ℤ) * (n j : ℤ) = (N : ℤ) * qa + ra := by exact_mod_cast hda
    have hdb' : (b.val : ℤ) * (n j : ℤ) = (N : ℤ) * qb + rb := by exact_mod_cast hdb
    rw [hba]; linarith
  rw [hval]
  set c := (Q * ra) / N
  have hca_lo : N * c ≤ Q * ra := Nat.mul_div_le (Q * ra) N
  have hca_hi : Q * ra < N * (c + 1) := Nat.lt_mul_div_succ (Q * ra) hN
  have hcb_lo : N * c ≤ Q * rb := by rw [hbj]; exact Nat.mul_div_le (Q * rb) N
  have hcb_hi : Q * rb < N * (c + 1) := by
    rw [hbj]; exact Nat.lt_mul_div_succ (Q * rb) hN
  have hQpos : (0 : ℤ) < (Q : ℤ) := by exact_mod_cast hQ
  have habs : |(rb : ℤ) - (ra : ℤ)| * (Q : ℤ) = |((rb : ℤ) - (ra : ℤ)) * (Q : ℤ)| := by
    rw [abs_mul, abs_of_pos hQpos]
  rw [habs, abs_lt]
  have hca_lo' : (N : ℤ) * c ≤ (Q : ℤ) * ra := by exact_mod_cast hca_lo
  have hca_hi' : (Q : ℤ) * ra < (N : ℤ) * (c + 1) := by exact_mod_cast hca_hi
  have hcb_lo' : (N : ℤ) * c ≤ (Q : ℤ) * rb := by exact_mod_cast hcb_lo
  have hcb_hi' : (Q : ℤ) * rb < (N : ℤ) * (c + 1) := by exact_mod_cast hcb_hi
  constructor <;> linarith

end Erdos485
