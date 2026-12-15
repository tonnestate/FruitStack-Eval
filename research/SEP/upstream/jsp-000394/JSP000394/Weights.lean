import Mathlib.NumberTheory.Bertrand
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Periodic weights for a delayed sieve

A prime coordinate is cheap on its first half and expensive on its second half.
Choose a step freezing the cheap coordinates and cycling through the others.
Both the mean reciprocal weight and the mean cost of the chosen progressions
decay geometrically. Everything here uses finite sums.
-/

open Finset
namespace Sieve

def Cyclic (d : ℕ) (f : ℕ → ℝ) : Prop :=
  ∀ ⦃i j : ℕ⦄, i ≡ j [MOD d] → f i = f j

lemma blocks (f : ℕ → ℝ) (d k : ℕ) :
    ∑ i ∈ range (d*k), f i =
      ∑ j ∈ range k, ∑ i ∈ range d, f (i + d*j) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.mul_succ, sum_range_add, ih, sum_range_succ]
    simp_rw [Nat.add_comm (d*k)]

lemma permute {p : ℕ} {f : ℕ → ℝ} (hf : Cyclic p f) (hp : 0 < p)
    (a b : ℕ) (hb : p.Coprime b) :
    ∑ i ∈ range p, f (a + b*i) = ∑ i ∈ range p, f i := by
  let e (i : ℕ) := (a + b*i) % p
  have he : Set.InjOn e ↑(range p) := by
    intro i hi j hj h
    have eq : a + b*i ≡ a + b*j [MOD p] := h
    exact (Nat.ModEq.cancel_left_of_coprime hb
      (Nat.ModEq.rfl.add_left_cancel eq)).eq_of_lt_of_lt (mem_range.mp hi) (mem_range.mp hj)
  have he' : (range p).image e = range p := by
    apply eq_of_subset_of_card_le
    · exact image_subset_iff.mpr fun i _ => mem_range.mpr (Nat.mod_lt _ hp)
    · rw [card_image_of_injOn he]
  calc
    _ = ∑ i ∈ range p, f (e i) :=
      sum_congr rfl fun i _ => hf (Nat.mod_modEq _ _).symm
    _ = ∑ i ∈ (range p).image e, f i := (sum_image he).symm
    _ = _ := by rw [he']

lemma factor {d p : ℕ} {f g : ℕ → ℝ} (hf : Cyclic d f) (hg : Cyclic p g)
    (hp : 0 < p) (h : p.Coprime d) :
    ∑ i ∈ range (d*p), f i * g i =
      (∑ i ∈ range d, f i) * ∑ i ∈ range p, g i := by
  rw [blocks (fun i => f i * g i), sum_comm, sum_mul]
  refine sum_congr rfl fun i _ => ?_
  have hs (j : ℕ) : f (i + d*j) = f i :=
    hf (by simp [Nat.ModEq])
  simp_rw [hs, ← mul_sum, permute hg hp i d h]

lemma Cyclic.mul {d p : ℕ} {f g : ℕ → ℝ} (hf : Cyclic d f) (hg : Cyclic p g) :
    Cyclic (d*p) (fun i => f i * g i) :=
  fun _ _ h => congrArg₂ (· * ·) (hf (h.of_dvd (dvd_mul_right ..)))
    (hg (h.of_dvd (dvd_mul_left ..)))

lemma Cyclic.line {d : ℕ} {f : ℕ → ℝ} (hf : Cyclic d f) (m q : ℕ) :
    Cyclic d (fun i => f (m + q*i)) :=
  fun _ _ h => hf ((h.mul_left q).add_left m)

lemma Cyclic.inv {d : ℕ} {f : ℕ → ℝ} (hf : Cyclic d f) :
    Cyclic d (fun i => (f i)⁻¹) :=
  fun _ _ h => congrArg Inv.inv (hf h)

noncomputable def splitWeight (p : ℕ) (a b : ℝ) (i : ℕ) : ℝ :=
  if i % p < p/2 then a else b

lemma split_cyclic (p : ℕ) (a b : ℝ) : Cyclic p (splitWeight p a b) := by
  intro i j h
  unfold splitWeight
  rw [show i % p = j % p from h]

lemma split_sum (p : ℕ) (a b : ℝ) :
    ∑ i ∈ range p, splitWeight p a b i = (p/2 : ℕ) * a + ((p : ℝ) - ↑(p/2)) * b := by
  have hp : p/2 ≤ p := by omega
  calc
    _ = ∑ i ∈ range p, ((if i < p/2 then a-b else 0) + b) := by
      refine sum_congr rfl fun i hi => ?_
      simp only [splitWeight, Nat.mod_eq_of_lt (mem_range.mp hi)]
      split <;> ring
    _ = _ := by
      have hh : (range p).filter (· < p/2) = range (p/2) := by
        ext i
        simp only [mem_filter, mem_range]
        omega
      rw [sum_add_distrib, ← sum_filter, hh]
      simp only [sum_const, card_range, nsmul_eq_mul]
      ring

noncomputable def w (p : ℕ) := splitWeight p (4/5) (3/2)
noncomputable def cost (p : ℕ) := splitWeight p (4/5) (29/25)

lemma local_estimates {p : ℕ} (hp : 100 ≤ p) :
    (∑ i ∈ range p, (w p i)⁻¹) ≤ p * (99/100 : ℝ) ∧
    (∑ i ∈ range p, cost p i) ≤ p * (99/100 : ℝ) ∧
    (∑ i ∈ range p, w p i) ≤ p * (29/25 : ℝ) := by
  have h₁ : 2 * (↑(p/2 : ℕ) : ℝ) ≤ p := by exact_mod_cast (show 2*(p/2) ≤ p by omega)
  have h₂ : (p : ℝ) ≤ 2 * (↑(p/2 : ℕ) : ℝ) + 1 := by
    exact_mod_cast (show p ≤ 2*(p/2)+1 by omega)
  have h₃ : (100 : ℝ) ≤ p := by exact_mod_cast hp
  have h (i : ℕ) : (w p i)⁻¹ = splitWeight p (5/4) (2/3) i := by
    unfold w splitWeight
    split <;> norm_num
  simp_rw [h, cost, w, split_sum]
  constructor
  · linarith
  constructor <;> linarith

structure Weights (d : ℕ) (δ : ℝ) where
  f : ℕ → ℝ
  g : ℕ → ℝ
  pos : ∀ i, 0 < f i
  nonneg : ∀ i, 0 ≤ g i
  cf : Cyclic d f
  cg : Cyclic d g
  reciprocal : ∑ i ∈ range d, (f i)⁻¹ ≤ d * δ
  total : ∑ i ∈ range d, g i ≤ d * δ
  select : ∀ m, ∃ r, ∀ q : ℕ, q ≡ r [MOD d] →
    ∑ i ∈ range d, f (m + q*i) ≤ d * g m

lemma single_prime {p : ℕ} (hp : 100 ≤ p) :
    Nonempty (Weights p (99/100)) := by
  obtain ⟨hi, hg, hf⟩ := local_estimates hp
  refine ⟨⟨w p, cost p, ?_, ?_, split_cyclic .., split_cyclic .., hi, hg, ?_⟩⟩
  · intro i
    unfold w splitWeight
    split <;> norm_num
  · intro i
    unfold cost splitWeight
    split <;> norm_num
  · intro m
    by_cases h : m % p < p/2
    · refine ⟨0, fun q hq => ?_⟩
      have he (i : ℕ) : w p (m + q*i) = w p m :=
        split_cyclic p _ _ (by simpa using (hq.mul_right i).add_left m)
      simp_rw [he]
      simp [cost, w, splitWeight, h]
    · refine ⟨1, fun q hq => ?_⟩
      have hc := (Nat.coprime_of_mul_modEq_one 1 (a := q) (by simpa using hq)).symm
      rw [permute (f := w p) (split_cyclic ..) (by omega) m q hc]
      simpa [cost, splitWeight, h] using hf

lemma combine {d p : ℕ} {δ ε : ℝ} (A : Weights d δ) (B : Weights p ε)
    (hp : 0 < p) (h : p.Coprime d) : Nonempty (Weights (d*p) (δ*ε)) := by
  have bound {f g : ℕ → ℝ} {a b : ℝ}
      (hf : Cyclic d f) (hg : Cyclic p g)
      (pf : ∀ i, 0 ≤ f i) (pg : ∀ i, 0 ≤ g i)
      (sf : ∑ i ∈ range d, f i ≤ d * a)
      (sg : ∑ i ∈ range p, g i ≤ p * b) :
      ∑ i ∈ range (d*p), f i * g i ≤ ↑(d*p) * (a*b) := by
    rw [factor hf hg hp h, Nat.cast_mul, mul_mul_mul_comm (d : ℝ) (p : ℝ)]
    exact mul_le_mul sf sg (sum_nonneg fun i _ => pg i)
      ((sum_nonneg fun i _ => pf i).trans sf)
  refine ⟨⟨_, _, fun i => mul_pos (A.pos i) (B.pos i),
    fun i => mul_nonneg (A.nonneg i) (B.nonneg i), A.cf.mul B.cf, A.cg.mul B.cg, ?_,
    bound A.cg B.cg A.nonneg B.nonneg A.total B.total, ?_⟩⟩
  · simp_rw [mul_inv]
    exact bound A.cf.inv B.cf.inv (fun i => (inv_pos.mpr (A.pos i)).le)
      (fun i => (inv_pos.mpr (B.pos i)).le) A.reciprocal B.reciprocal
  · intro m
    obtain ⟨a, ha⟩ := A.select m
    obtain ⟨b, hb⟩ := B.select m
    obtain ⟨r, hr, hs⟩ := Nat.chineseRemainder h.symm a b
    refine ⟨r, fun q hq => ?_⟩
    exact bound (A.cf.line m q) (B.cf.line m q)
      (fun i => (A.pos _).le) (fun i => (B.pos _).le)
      (ha q ((hq.of_dvd (dvd_mul_right ..)).trans hr))
      (hb q ((hq.of_dvd (dvd_mul_left ..)).trans hs))

/-- The product modulus has logarithm at most quadratic in the number of coordinates. -/
theorem tensor (k : ℕ) :
    ∃ d : ℕ, 0 < d ∧ d ≤ (2^(k+7))^k ∧
      (∀ p : ℕ, p.Prime → 2^(k+7) < p → p.Coprime d) ∧
      Nonempty (Weights d ((99/100)^k)) := by
  induction k with
  | zero =>
    refine ⟨1, by decide, by simp, fun _ _ _ => by simp,
      ⟨⟨fun _ => 1, fun _ => 1, fun _ => by norm_num, fun _ => by norm_num,
        fun _ _ _ => rfl, fun _ _ _ => rfl, by simp, by simp,
        fun _ => ⟨0, fun _ _ => by simp⟩⟩⟩⟩
  | succ k ih =>
    obtain ⟨d, hd, hu, hc, ⟨A⟩⟩ := ih
    obtain ⟨p, hp, hl, hr⟩ := Nat.exists_prime_lt_and_le_two_mul (2^(k+7)) (by positivity)
    have h₁ : 2^(k+7) ≤ 2^(k+1+7) := Nat.pow_le_pow_right (by decide) (by omega)
    have h₂ : p ≤ 2^(k+1+7) := by rw [show k+1+7 = k+7+1 by omega, pow_succ']; exact hr
    refine ⟨d*p, Nat.mul_pos hd hp.pos, ?_, ?_, ?_⟩
    · rw [pow_succ _ k]
      exact Nat.mul_le_mul (hu.trans (Nat.pow_le_pow_left h₁ k)) h₂
    · intro l hl' hlt
      exact (hc l hl' (h₁.trans_lt hlt)).mul_right
        (hl'.coprime_iff_not_dvd.mpr fun hdiv =>
          (h₂.trans_lt hlt).not_ge (Nat.le_of_dvd hp.pos hdiv))
    · have h₃ : 2^7 ≤ 2^(k+7) := Nat.pow_le_pow_right (by decide) (by omega)
      obtain ⟨B⟩ := single_prime (p := p) (by omega)
      rw [pow_succ]
      exact combine A B hp.pos (hc p hp hl)

end Sieve
