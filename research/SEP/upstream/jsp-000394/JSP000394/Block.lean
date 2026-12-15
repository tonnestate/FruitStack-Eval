import JSP000394.Counting
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.SpecificLimits.Normed

/-! # A long interval removed at small asymptotic cost -/

open Finset Real Filter
open scoped Classical
noncomputable section
namespace Sieve

abbrev System := (q : ℕ) → Set (ZMod q)

def hit (X : System) (x : ℕ) : Prop :=
  ∃ q, 0 < q ∧ q ≤ x ∧ (x : ZMod q) ∈ X q

def loss (X : System) (x : ℕ) : ℝ := if hit X x then 1 else 0

lemma loss_nonneg (X : System) (x : ℕ) : 0 ≤ loss X x := by
  unfold loss
  split <;> norm_num

/-- Average over a common translation so the cost estimate holds with harmonic weights. -/
lemma translate {d : ℕ} {δ : ℝ} (A : Weights d δ) (hd : 0 < d)
    (L N : ℕ) (hδ : 0 ≤ δ) :
    ∃ b : ℕ, ∑ m ∈ Ioc L N, A.g (m+b) * (m : ℝ)⁻¹ ≤ δ * (1 + log N) := by
  have H : ∑ m ∈ Ioc L N, (m : ℝ)⁻¹ ≤ 1 + log N := by
    apply le_trans _ (harmonic_le_one_add_log N)
    rw [harmonic_eq_sum_Icc, Rat.cast_sum]
    simp only [Rat.cast_inv, Rat.cast_natCast]
    exact sum_le_sum_of_subset_of_nonneg
      (fun i hi => mem_Icc.mpr ⟨(mem_Ioc.mp hi).1.trans_le' (Nat.zero_le L),
        (mem_Ioc.mp hi).2⟩) fun i _ _ => by positivity
  have bound : ∑ b ∈ range d, ∑ m ∈ Ioc L N, A.g (m+b) * (m : ℝ)⁻¹ ≤
      ∑ _b ∈ range d, δ * (1 + log N) := by
    rw [sum_comm, sum_const, card_range, nsmul_eq_mul, ← mul_assoc]
    apply le_trans _ (mul_le_mul_of_nonneg_left H (by positivity : 0 ≤ (d : ℝ)*δ))
    rw [mul_sum]
    refine sum_le_sum fun m _ => ?_
    rw [← sum_mul]
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    have ht := permute A.cg hd m 1 (by simp)
    simp only [one_mul] at ht
    exact ht.le.trans A.total
  obtain ⟨b, _, h⟩ := exists_le_of_sum_le (nonempty_range_iff.mpr hd.ne') bound
  exact ⟨b, h⟩

/-- Fit any requested step residue strictly between m/2 and m. -/
lemma fit {d m : ℕ} (hd : 0 < d) (hm : 4*d < m) (r : ℕ) :
    ∃ q, m < 2*q ∧ q < m ∧ q ≡ r [MOD d] := by
  let a := m % d + d
  have small := Nat.mod_lt m hd
  have sm := Nat.mod_lt r hd
  have ha : a ≡ m [MOD d] := by simp [a, Nat.ModEq]
  have h : m - a ≡ 0 [MOD d] := by
    simpa using Nat.ModEq.sub (show a ≤ m by unfold a; omega) (le_refl m) Nat.ModEq.rfl ha
  refine ⟨m-a + r%d, ?_, ?_, by simpa using h.add (Nat.mod_modEq r d)⟩ <;> unfold a <;> omega

/-- For each endpoint pick a modulus with a cheap forward progression. -/
lemma endpoint {d m : ℕ} {δ : ℝ} (A : Weights d δ) (hd : 0 < d)
    (hm : 4*d < m) (b : ℕ) :
    ∃ q, m < 2*q ∧ q < m ∧
      Budget (fun x => if m ≤ x ∧ m ≡ x [MOD q] then A.f (x+b) else 0)
        (2 * (A.g (m+b) * (m : ℝ)⁻¹)) := by
  obtain ⟨r, hr⟩ := A.select (m+b)
  obtain ⟨q, hq, hlt, hr'⟩ := fit hd hm r
  have h := periodic_budget hd (A.cf.line (m+b) q) (fun _ => (A.pos _).le) (hr q hr')
  have e : (fun i => A.f (m + b + q*i)) = fun i => A.f (m + q*i + b) := by
    funext i
    rw [add_right_comm]
  rw [e] at h
  refine ⟨q, hq, hlt, (progression (f := fun x => A.f (x+b)) (by omega : 0 < q)
    (fun _ => (A.pos _).le) (A.nonneg _) h).mono (fun _ => le_rfl) ?_⟩
  have hq' : 0 < (q : ℝ) := by exact_mod_cast (show 0 < q by omega)
  have hm' : 0 < (m : ℝ) := by exact_mod_cast (show 0 < m by omega)
  rw [← div_eq_mul_inv, ← mul_div_assoc, div_le_div_iff₀ hq' hm']
  nlinarith [mul_le_mul_of_nonneg_left
    (show (m : ℝ) ≤ 2*q by exact_mod_cast hq.le) (A.nonneg (m+b))]

/-- Every m in (L,N] is struck. Even with inclusive activation there are few
hits in the long run. A single reciprocal weight pays for all cheap hits. -/
lemma interval {d L : ℕ} {δ : ℝ} (A : Weights d δ) (hd : 0 < d) (hδ : 0 ≤ δ)
    (hL : 4*d ≤ L) (N : ℕ) :
    ∃ X : System, (∀ q, 2*q ≤ L → X q = ∅) ∧
      (∀ m ∈ Ioc L N, ∃ q, 0 < q ∧ q < m ∧ (m : ZMod q) ∈ X q) ∧
      Budget (loss X) (δ + 2 * (δ * (1 + log N))) := by
  obtain ⟨b, hb⟩ := translate A hd L N hδ
  let s := Ioc L N
  have ep (m : ℕ) (hm : m ∈ s) := endpoint A hd (hL.trans_lt (mem_Ioc.mp hm).1) b
  choose! q hq hlt hc using ep
  let X : System := fun t => {z | ∃ m ∈ s, q m = t ∧ (m : ZMod t) = z}
  refine ⟨X, ?_, ?_, ?_⟩
  · intro t ht
    apply Set.eq_empty_of_forall_notMem
    rintro z ⟨m, hm, rfl, _⟩
    exact (mem_Ioc.mp hm).1.not_ge ((hq m hm).le.trans ht)
  · intro m hm
    have := hq m hm
    exact ⟨q m, by omega, hlt m hm, m, hm, rfl, rfl⟩
  · let u (m x : ℕ) := if m ≤ x ∧ m ≡ x [MOD q m] then A.f (x+b) else 0
    have hsum := budget_sum s u (fun m => 2 * (A.g (m+b) * (m : ℝ)⁻¹)) hc
    have hrec : Budget (fun i => (A.f (i+b))⁻¹) δ := by
      have ht := permute A.cf.inv hd b 1 (by simp)
      simp only [one_mul, Nat.add_comm b] at ht
      exact periodic_budget hd
        (fun _ _ h => A.cf.inv (h.add_right b))
        (fun _ => (inv_pos.mpr (A.pos _)).le) (ht.le.trans A.reciprocal)
    refine (hrec.add hsum).mono (fun x => ?_) ?_
    · have hp := A.pos (x+b)
      have hu (m : ℕ) (_ : m ∈ s) : 0 ≤ u m x := by
        unfold u
        split
        · exact hp.le
        · exact le_rfl
      unfold loss
      split
      · next h =>
        obtain ⟨t, _, htx, m, hm, rfl, he⟩ := h
        have hmod := (ZMod.natCast_eq_natCast_iff m x (q m)).mp he
        have hmx : m ≤ x := by
          by_contra! h
          have hdv := (Nat.modEq_iff_dvd' h.le).mp hmod.symm
          have := Nat.le_of_dvd (show 0 < m-x by omega) hdv
          have := hq m hm
          omega
        have hx := single_le_sum hu hm
        rw [show u m x = A.f (x+b) by simp [u, hmx, hmod]] at hx
        rcases le_total 1 (A.f (x+b)) with ha | ha
        · exact (ha.trans hx).trans (le_add_of_nonneg_left (inv_pos.mpr hp).le)
        · exact (one_le_inv₀ hp |>.mpr ha).trans (le_add_of_nonneg_right (sum_nonneg hu))
      · exact add_nonneg (inv_pos.mpr hp).le (sum_nonneg hu)
    · rw [← mul_sum]
      exact add_le_add le_rfl (mul_le_mul_of_nonneg_left hb (by norm_num))

end Sieve
