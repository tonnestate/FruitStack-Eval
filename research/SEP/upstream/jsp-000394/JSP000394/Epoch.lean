import JSP000394.Block

/-! # Alternating long deletion intervals and recovery cutoffs -/

open Finset Filter Real
open scoped Classical
noncomputable section
namespace Sieve

def mass (T : Set ℕ) (n : ℕ) : ℝ :=
  ∑ i ∈ range n, if i+1 ∈ T then (↑(i+1) : ℝ)⁻¹ else 0

def avg (T : Set ℕ) (n : ℕ) : ℝ := mass T n / log n

def strict (X : System) : Set ℕ :=
  {m | ∀ q, 0 < q → q < m → (m : ZMod q) ∉ X q}

def inclusive (X : System) : Set ℕ := {m | ¬hit X m}

def Thin (X : System) := ∃ c : ℝ, 0 ≤ c ∧ c < 1/100 ∧ Budget (loss X) c

lemma recovery {X : System} (h : Thin X) (M : ℕ) :
    ∃ n : ℕ, M < n ∧ 0 < log n ∧ (99/100)*log n ≤ mass (inclusive X) n := by
  obtain ⟨c, hc, hsmall, hb⟩ := h
  obtain ⟨K, hK⟩ := hb.harmonic_bound (loss_nonneg X 0)
  have ht : Tendsto (fun n : ℕ => log n) atTop atTop :=
    tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  obtain ⟨n, hn, hp, hn'⟩ := ((eventually_gt_atTop M).and
    ((ht.eventually (eventually_gt_atTop 0)).and
      (ht.eventually (eventually_ge_atTop (K / (1/100-c)))))).exists
  have he : mass (inclusive X) n + (∑ i ∈ range n, loss X (i+1) * (↑(i+1) : ℝ)⁻¹) =
      harmonic n := by
    rw [mass, ← sum_add_distrib, ← harmonic_sum]
    refine sum_congr rfl fun i _ => ?_
    by_cases h : hit X (i+1) <;> simp [inclusive, loss, h]
  have hl : log n ≤ harmonic n := by
    simpa using log_le_harmonic_floor n (by positivity)
  have hd := (div_le_iff₀ (by linarith : 0 < 1/100-c)).mp hn'
  refine ⟨n, hn, hp, ?_⟩
  nlinarith [hK n, mul_nonneg (show 0 ≤ 1-c by linarith)
    (sub_nonneg.mpr hl : 0 ≤ (harmonic n : ℝ) - log n)]

/-- A deletion interval can begin past any prescribed bound, have any
prescribed power length, and use arbitrarily little of the remaining budget. -/
lemma long_block (M r : ℕ) {ε : ℝ} (he : 0 < ε) :
    ∃ (L : ℕ) (Y : System), 2*M < L ∧ 1 ≤ log L ∧
      (∀ q, q ≤ M → Y q = ∅) ∧
      (∀ m ∈ Ioc L (L^r), m ∉ strict Y) ∧ Budget (loss Y) ε := by
  let scale (k : ℕ) : ℕ := 2 ^ ((k+7)^2)
  have ht : Tendsto scale atTop atTop := by
    apply tendsto_atTop_mono _ tendsto_id
    intro k
    exact (show k ≤ (k+7)^2 by nlinarith).trans Nat.lt_two_pow_self.le
  have hd : Tendsto (fun k : ℕ => (3+256*(r : ℝ)) * ((k : ℝ)^2 * (99/100)^k))
      atTop (nhds 0) := by
    simpa using (tendsto_pow_const_mul_const_pow_of_lt_one 2
      (by norm_num : (0 : ℝ) ≤ 99/100) (by norm_num)).const_mul (3+256*(r : ℝ))
  have hl := tendsto_log_atTop.comp (tendsto_natCast_atTop_atTop.comp ht)
  obtain ⟨k, hk, hM, hlog, hε⟩ := ((eventually_ge_atTop 1).and
    ((ht.eventually (eventually_gt_atTop (2*M))).and
      ((hl.eventually (eventually_ge_atTop 1)).and (hd.eventually (gt_mem_nhds he))))).exists
  obtain ⟨d, hpos, hu, _, ⟨A⟩⟩ := tensor k
  have hs : 4*d ≤ scale k := by
    calc
      _ ≤ 2^2 * (2^(k+7))^k := Nat.mul_le_mul_left 4 hu
      _ = 2^(2 + (k+7)*k) := by rw [← pow_mul, ← pow_add]
      _ ≤ _ := Nat.pow_le_pow_right (by decide) (by nlinarith)
  obtain ⟨Y, hY, hremove, hb⟩ := interval A hpos (by positivity) hs (scale k ^ r)
  refine ⟨scale k, Y, hM, hlog, fun q hq => hY q (by omega), ?_, hb.mono (fun _ => le_rfl) ?_⟩
  · intro m hm hm'
    obtain ⟨q, hq, hlt, hmem⟩ := hremove m hm
    exact hm' q hq hlt hmem
  · have hk' : (1 : ℝ) ≤ k := by exact_mod_cast hk
    have hu' : log (scale k) ≤ 128*(k : ℝ)^2 := by
      unfold scale
      rw [Nat.cast_pow, log_pow]
      push_cast
      have hh := log_le_self (by norm_num : (0 : ℝ) ≤ 2)
      nlinarith [mul_le_mul_of_nonneg_left hh (sq_nonneg ((k : ℝ)+7))]
    change (3+256*(r : ℝ)) * ((k : ℝ)^2 * (99/100)^k) < ε at hε
    rw [Nat.cast_pow, log_pow]
    apply le_trans _ hε.le
    have h₁ : 3 + 2 * (r * log (scale k)) ≤ (3+256*(r : ℝ)) * (k : ℝ)^2 := by
      nlinarith [mul_le_mul_of_nonneg_left hu' (Nat.cast_nonneg (α := ℝ) r)]
    linarith [mul_le_mul_of_nonneg_right h₁ (by positivity : 0 ≤ (99/100 : ℝ)^k)]

lemma thin_union {X Y : System} {c ε : ℝ} (hc : 0 ≤ c) (he : 0 ≤ ε)
    (h : c+ε < 1/100) (hx : Budget (loss X) c) (hy : Budget (loss Y) ε) :
    Thin (fun q => X q ∪ Y q) := by
  refine ⟨c+ε, add_nonneg hc he, h, (hx.add hy).mono (fun x => ?_) le_rfl⟩
  have hx' := loss_nonneg X x
  have hy' := loss_nonneg Y x
  unfold loss at *
  split
  · next hu =>
    obtain ⟨q, hp, hq, hm | hm⟩ := hu
    · simp [show hit X x from ⟨q, hp, hq, hm⟩, hy']
    · simp [show hit Y x from ⟨q, hp, hq, hm⟩, hx']
  · exact add_nonneg hx' hy'

structure Stage where
  X : System
  small : Thin X
  last : ℕ

/-- Each extension preserves the old decisions through a new recovery point,
then clears a full power interval. -/
def Extends (A B : Stage) : Prop :=
  (∀ q, A.X q ⊆ B.X q) ∧
  ∃ n L : ℕ, A.last < n ∧ 2*n < L ∧ 1 ≤ log L ∧
    B.last = L^(n+1) ∧ 0 < log n ∧
    (99/100)*log n ≤ mass (inclusive A.X) n ∧
    (∀ q, q ≤ n → B.X q = A.X q) ∧
    (∃ q, A.last < q ∧ (B.X q).Nonempty) ∧
    (∀ m ∈ Ioc L B.last, m ∉ strict B.X)

lemma extend (A : Stage) : ∃ B, Extends A B := by
  obtain ⟨n, hn, hp, hrec⟩ := recovery A.small A.last
  obtain ⟨c, hc, hlt, hcost⟩ := A.small
  let ε := (1/100-c)/2
  have hε : 0 < ε := by unfold ε; linarith
  obtain ⟨L, Y, hL, hlog, hY, hdel, hb⟩ := long_block n (n+1) hε
  refine ⟨⟨fun q => A.X q ∪ Y q, thin_union hc hε.le (by unfold ε; linarith) hcost hb,
    L^(n+1)⟩, fun q => Set.subset_union_left, n, L, hn, hL, hlog, rfl, hp, hrec, ?_, ?_, ?_⟩
  · intro q hq
    simp [hY q hq]
  · have hn' : 0 < n := by omega
    have hL' : 1 < L := by omega
    have hlt : L < L^(n+1) := by
      simpa using Nat.pow_lt_pow_right hL' (show 1 < n+1 by omega)
    have h := hdel (L+1) (mem_Ioc.mpr ⟨by omega, hlt⟩)
    by_contra hnone
    apply h
    intro q _ _ hy
    by_cases hq : q ≤ n
    · simp [hY q hq] at hy
    · exact hnone ⟨q, by omega, _, Or.inr hy⟩
  · intro m hm h
    exact hdel m hm fun q hq hqm hy => h q hq hqm (Or.inr hy)

end Sieve
