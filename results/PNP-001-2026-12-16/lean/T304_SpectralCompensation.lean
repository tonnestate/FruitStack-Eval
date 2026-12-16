/-
PNP-001 T304: spectral hypergraph compensation and integer spectral positivity (Claude, 2026-12-04).
Owner directives "Spectral Hypergraph Compensation", "Spectral Rank-Two Contraction and Global XOR
Recovery", "Global Integer Spectral Compensation" (statements: owner; formalisation: Claude).
Sorry-free.
-/
import Mathlib

open Finset

namespace PNP001.T304

/-! ### 1. Local spectral representation of a five-cycle -/

/-- `V = J₅ − 2I₅`: column `k` is the minority-at-`k` state (up to global sign). -/
def V (k i : Fin 5) : ℝ := if i = k then -1 else 1
/-- `V⁻¹ = −½ I₅ + ⅙ J₅`. -/
noncomputable def Vinv (i k : Fin 5) : ℝ := (if i = k then -1 / 2 else 0) + 1 / 6

theorem V_inv : ∀ i j : Fin 5, ∑ k, Vinv i k * V j k = if i = j then 1 else 0 := by
  intro i j; fin_cases i <;> fin_cases j <;> simp [Vinv, V, Fin.sum_univ_five] <;> norm_num

/-- Minority weights `p_k = (3 − r_k)/6` with row sums `r_k`. -/
noncomputable def p (X : Fin 5 → Fin 5 → ℝ) (k : Fin 5) : ℝ := (3 - ∑ l, X k l) / 6

set_option maxHeartbeats 4000000 in
/-- Exact local representation `X_C = V diag(p) Vᵀ` from the T303 identities (S),(P). -/
theorem local_repr (X : Fin 5 → Fin 5 → ℝ) (hd : ∀ i, X i i = 1)
    (hS : ∑ i, ∑ j, X i j = 9)
    (hP : ∀ i j, i ≠ j → 3 * X i j = (∑ k, X i k) + (∑ k, X j k) - 3) :
    ∀ i j, X i j = ∑ k, p X k * V k i * V k j := by
  have h0 := hd 0; have h1 := hd 1; have h2 := hd 2; have h3 := hd 3; have h4 := hd 4
  have a01 := hP 0 1 (by decide); have a02 := hP 0 2 (by decide); have a03 := hP 0 3 (by decide)
  have a04 := hP 0 4 (by decide); have a10 := hP 1 0 (by decide); have a12 := hP 1 2 (by decide)
  have a13 := hP 1 3 (by decide); have a14 := hP 1 4 (by decide); have a20 := hP 2 0 (by decide)
  have a21 := hP 2 1 (by decide); have a23 := hP 2 3 (by decide); have a24 := hP 2 4 (by decide)
  have a30 := hP 3 0 (by decide); have a31 := hP 3 1 (by decide); have a32 := hP 3 2 (by decide)
  have a34 := hP 3 4 (by decide); have a40 := hP 4 0 (by decide); have a41 := hP 4 1 (by decide)
  have a42 := hP 4 2 (by decide); have a43 := hP 4 3 (by decide)
  simp only [Fin.sum_univ_five] at *
  intro i j
  fin_cases i <;> fin_cases j <;> simp [p, V, Fin.sum_univ_five] <;> linarith

theorem p_sum (X : Fin 5 → Fin 5 → ℝ) (hS : ∑ i, ∑ j, X i j = 9) : ∑ k, p X k = 1 := by
  simp only [p, ← Finset.sum_div, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, hS]; norm_num

/-- Positivity: `p_k = uᵀXu ≥ 0` with `u` = row `k` of `V⁻¹`. -/
theorem p_nonneg (X : Fin 5 → Fin 5 → ℝ) (hd : ∀ i, X i i = 1) (hS : ∑ i, ∑ j, X i j = 9)
    (hP : ∀ i j, i ≠ j → 3 * X i j = (∑ k, X i k) + (∑ k, X j k) - 3)
    (hpsd : ∀ u : Fin 5 → ℝ, 0 ≤ ∑ i, ∑ j, X i j * u i * u j) (k : Fin 5) : 0 ≤ p X k := by
  have hr := local_repr X hd hS hP
  have h := hpsd (fun i => Vinv k i)
  simp only [hr] at h
  have hs := p_sum X hS
  simp only [Fin.sum_univ_five] at hs
  fin_cases k <;> simp [Vinv, V, Fin.sum_univ_five] at h ⊢ <;> nlinarith [h]

/-! ### 2. Rank-two reconstruction (local core) -/

def val (b : Bool) : ℤ := if b then 1 else -1

/-- Two remaining minority positions `a ≠ b`: the signed equalities (all non-`a,b` positions equal,
`ε_a = −ε_b`) are satisfied by both states, and EVERY ±1 assignment satisfying them has winding ±1.
Hence rank ≤ 2 on a cycle is captured exactly by XOR (signed-equality) constraints. -/
theorem rank_two_core : ∀ d : Fin 5 → Bool, ∀ a b : Fin 5, a ≠ b →
    (∀ k l, k ≠ a → k ≠ b → l ≠ a → l ≠ b → d k = d l) → d a ≠ d b →
    (∑ i, val (d i) = 3 ∨ ∑ i, val (d i) = -3) := by decide

theorem rank_two_states : ∀ d : Fin 5 → Bool, (∑ i, val (d i) = 3 ∨ ∑ i, val (d i) = -3) →
    ∀ a b : Fin 5, a ≠ b → (d a ≠ d b) → (∀ k, k ≠ a → k ≠ b → d k = d a ∨ d k = d b) →
    ∀ k l, k ≠ a → k ≠ b → l ≠ a → l ≠ b → d k = d l := by decide

/-- Kernel propagation: in a PSD correlation matrix, `X_ee = X_ff = 1`, `X_ef = s = ±1` forces
`X (1_e − s 1_f) = 0` (columns equal up to sign). -/
theorem kernel_of_pm_one {ι : Type*} [Fintype ι] [DecidableEq ι] (A : Matrix ι ι ℝ)
    (hA : A.PosSemidef) (e f : ι) (_hef : e ≠ f) (s : ℝ) (hs : s * s = 1)
    (he : A e e = 1) (hf : A f f = 1) (h1 : A e f = s) (h2 : A f e = s) :
    A.mulVec (Pi.single e 1 - s • Pi.single f 1) = 0 := by
  rw [← hA.dotProduct_mulVec_zero_iff]
  simp only [Matrix.mulVec, dotProduct, Pi.sub_apply, Pi.smul_apply, Pi.single_apply,
    star_trivial, smul_eq_mul, mul_sub, Finset.sum_sub_distrib, mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, sub_mul, ite_mul, zero_mul, Finset.mul_sum]
  simp [Finset.sum_sub_distrib, Finset.mul_sum, _hef, _hef.symm, he, hf, h1, h2, Pi.single_apply,
    mul_comm, mul_left_comm, mul_assoc]
  nlinarith [hs]

/-! ### 3. XOR coupling of Exact-One minorities -/

/-- `b_e ⊕ s ⊕ m_e = o_e` for two edges of the same cycle eliminates the majority bit. -/
theorem xor_couple : ∀ be bf s me mf oe of : Bool,
    (be ^^ s ^^ me) = oe → (bf ^^ s ^^ mf) = of → (be ^^ bf) = (me ^^ mf ^^ oe ^^ of) := by decide

/-- With exactly one minority, `m_e ⊕ m_f = m_e + m_f` over the integers. -/
theorem xor_is_sum : ∀ me mf : Bool, ¬ (me ∧ mf) → (me ^^ mf).toNat = me.toNat + mf.toNat := by
  decide

/-! ### 4. Integer spectral positivity -/

/-- `aᵀδ ≡ Σa (mod 2)` for `δ ∈ {±1}`; with odd `Σa`, `(aᵀδ)² ≥ 1`, i.e. `aᵀXa ≥ 1` for `X = δδᵀ`. -/
theorem odd_pos {ι : Type*} [Fintype ι] (a δ : ι → ℤ) (hδ : ∀ i, δ i = 1 ∨ δ i = -1)
    (hodd : (∑ i, a i) % 2 = 1) : 1 ≤ (∑ i, a i * δ i) ^ 2 := by
  have hm : (∑ i, a i * δ i) % 2 = (∑ i, a i) % 2 := by
    rw [Finset.sum_int_mod, Finset.sum_int_mod (s := Finset.univ) (f := a)]
    congr 1; refine Finset.sum_congr rfl fun i _ => ?_
    rcases hδ i with h | h <;> rw [h] <;> omega
  have hne : (∑ i, a i * δ i) ≠ 0 := by intro h0; rw [h0] at hm; omega
  have : 1 ≤ |∑ i, a i * δ i| := Int.one_le_abs hne
  nlinarith [sq_abs (∑ i, a i * δ i), abs_nonneg (∑ i, a i * δ i)]

/-- The owner's cut-metric (triangle) inequalities for `q = b_e ⊕ b_f` are the 3-term cases. -/
theorem triangle : ∀ x y z : Bool,
    (x ^^ y).toNat ≤ (y ^^ z).toNat + (z ^^ x).toNat ∧
    (x ^^ y).toNat + (y ^^ z).toNat + (z ^^ x).toNat ≤ 2 := by decide

/-! ### 5. The pairwise-correlation boundary (owner 6): arithmetic part -/

def r (L : ℤ) : ℤ := if L % 3 = 0 then 0 else if L % 3 = 1 then 4 else 2

/-- For every cycle length `L ≥ 8` the admissible winding sums `S` (|S| ≤ L, S ≡ L mod 2,
3 ∣ S) contain a value with `S² ≤ L` and the value `S = L − r_L` with `S² ≥ L`; so an
exchangeable sign-symmetric mixture has `E S² = L`, i.e. `E δδᵀ = I_L`. -/
theorem identity_admissible (L : ℤ) (hL : 8 ≤ L) :
    (∃ S : ℤ, S % 3 = 0 ∧ (S - L) % 2 = 0 ∧ |S| ≤ L ∧ S * S ≤ L) ∧
    ((L - r L) % 3 = 0 ∧ (L - r L - L) % 2 = 0 ∧ 0 ≤ L - r L ∧ L ≤ (L - r L) * (L - r L)) := by
  constructor
  · rcases Int.emod_two_eq_zero_or_one L with h | h
    · exact ⟨0, by omega, by omega, by simp; omega, by omega⟩
    · refine ⟨3, by omega, by omega, by rw [abs_of_pos (by norm_num)]; omega, ?_⟩
      have : L ≠ 8 := by omega
      omega
  · unfold r; split_ifs <;> refine ⟨by omega, by omega, by omega, by nlinarith⟩

end PNP001.T304

#print axioms PNP001.T304.V_inv
#print axioms PNP001.T304.local_repr
#print axioms PNP001.T304.p_sum
#print axioms PNP001.T304.p_nonneg
#print axioms PNP001.T304.rank_two_core
#print axioms PNP001.T304.rank_two_states
#print axioms PNP001.T304.kernel_of_pm_one
#print axioms PNP001.T304.xor_couple
#print axioms PNP001.T304.odd_pos
#print axioms PNP001.T304.triangle
#print axioms PNP001.T304.identity_admissible
