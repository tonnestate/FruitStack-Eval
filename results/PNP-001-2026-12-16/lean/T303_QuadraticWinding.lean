/-
PNP-001 T303: quadratic winding compensation (Claude, 2026-12-04).
Owner directive "Quadratic Winding Compensation" (rank-one CG argument and quadratic identities:
owner; formalisation: Claude). Sorry-free.
-/
import Mathlib

open Finset

namespace PNP001.T303

/-! ### 1. Rank-one Chvátal–Gomory cuts keep the fractional centre (owner 1) -/

/-- Rounding step: `b ≥ k/2 + 1/2` with `k` integral implies `⌊b⌋ ≥ k/2`. -/
theorem floor_half (k : ℤ) (b : ℝ) (h : (k : ℝ) / 2 + 1 / 2 ≤ b) : (k : ℝ) / 2 ≤ ⌊b⌋ := by
  have h1 : b < ⌊b⌋ + 1 := Int.lt_floor_add_one b
  have h2 : (k : ℝ) < 2 * ⌊b⌋ + 1 := by linarith
  have h3 : k < 2 * ⌊b⌋ + 1 := by exact_mod_cast h2
  have h4 : ((k : ℤ) : ℝ) ≤ 2 * (⌊b⌋ : ℝ) := by exact_mod_cast (by omega : k ≤ 2 * ⌊b⌋)
  linarith

/-- Rounded cycle relaxation in fundamental coordinates: constraints `|a_C·(p+2z)| ≤ M_C` with
`a_C ∈ [-1,1]^n` (simple cycles: coefficients in {-1,0,1}) and `M_C ≥ 1` (no 4-cycles: L ≠ 4).
Every valid integer inequality `c·z ≤ b` satisfies `c·z* ≤ ⌊b⌋` at `z* = -p/2`, i.e. every rank-one
CG cut keeps the fractional centre. -/
theorem cg_rank_one {n : ℕ} {ι : Type*} (a : ι → Fin n → ℤ) (M : ι → ℝ)
    (ha : ∀ C i, |a C i| ≤ 1) (hM : ∀ C, 1 ≤ M C) (p c : Fin n → ℤ) (b : ℝ)
    (hvalid : ∀ z : Fin n → ℝ, (∀ C, |∑ i, (a C i : ℝ) * (p i + 2 * z i)| ≤ M C) →
      ∑ i, (c i : ℝ) * z i ≤ b) :
    ∑ i, (c i : ℝ) * (-(p i : ℝ) / 2) ≤ ⌊b⌋ := by
  have hk : ∑ i, (c i : ℝ) * (-(p i : ℝ) / 2) = ((-(∑ i, c i * p i) : ℤ) : ℝ) / 2 := by
    push_cast; rw [← Finset.sum_neg_distrib, Finset.sum_div]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [hk]
  by_cases hc : ∀ i, c i = 0
  · -- c = 0: the centre itself is feasible (w = 0)
    have := hvalid (fun i => -(p i : ℝ) / 2) fun C => by
      have : ∀ i, (a C i : ℝ) * (p i + 2 * (-(p i : ℝ) / 2)) = 0 := fun i => by ring
      simp only [this, Finset.sum_const_zero, abs_zero]; linarith [hM C]
    simp only [hc, Int.cast_zero, zero_mul, Finset.sum_const_zero, mul_zero, neg_zero,
      Int.cast_zero, zero_div, zero_add] at this
    have hb : (0:ℝ) ≤ b := this
    have hsum : (∑ i, c i * p i) = 0 := Finset.sum_eq_zero fun i _ => by rw [hc i, zero_mul]
    rw [hsum, neg_zero, Int.cast_zero, zero_div]; exact_mod_cast Int.floor_nonneg.mpr hb
  · apply floor_half
    push Not at hc; obtain ⟨k, hk0⟩ := hc
    set s : ℝ := if 0 < c k then 1 else -1 with hs
    have hs2 : |s| = 1 := by rw [hs]; split_ifs <;> simp
    have hcs : (c k : ℝ) * s = |(c k : ℝ)| := by
      rw [hs]; split_ifs with h
      · rw [mul_one, abs_of_pos (by exact_mod_cast h)]
      · rw [abs_of_neg (by exact_mod_cast (lt_of_le_of_ne (not_lt.mp h) hk0))]; ring
    have hc1 : (1 : ℝ) ≤ |(c k : ℝ)| := by
      rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hk0
    let z : Fin n → ℝ := fun i => -(p i : ℝ) / 2 + if i = k then s / 2 else 0
    have hw : ∀ i, (p i : ℝ) + 2 * z i = if i = k then s else 0 := fun i => by
      simp only [z]; split_ifs <;> ring
    have hval := hvalid z fun C => by
      simp only [hw, mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
      rw [abs_mul, hs2, mul_one]
      have : |(a C k : ℝ)| ≤ 1 := by rw [← Int.cast_abs]; exact_mod_cast ha C k
      linarith [hM C]
    have hz : ∑ i, (c i : ℝ) * z i
        = ∑ i, (c i : ℝ) * (-(p i : ℝ) / 2) + (c k : ℝ) * s / 2 := by
      simp only [z, mul_add, Finset.sum_add_distrib, mul_ite, mul_zero, Finset.sum_ite_eq',
        Finset.mem_univ, ite_true]; ring
    have hcen : ∑ i, (c i : ℝ) * (-(p i : ℝ) / 2) = ((-(∑ i, c i * p i) : ℤ) : ℝ) / 2 := hk
    rw [hz, hcen] at hval
    have hh : (c k : ℝ) * s / 2 = |(c k : ℝ)| / 2 := by rw [hcs]
    linarith

/-! ### 2. Quadratic winding system (owner 2) -/

def val (b : Bool) : ℤ := if b then 1 else -1

/-- `aᵀXa = (a·δ)²` for `X = δδᵀ`; with `a·δ = 3w_C` this is `9 w_C²`. -/
theorem quad_form {ι : Type*} [Fintype ι] (a δ : ι → ℤ) :
    ∑ i, ∑ j, a i * a j * (δ i * δ j) = (∑ i, a i * δ i) ^ 2 := by
  rw [sq, Finset.sum_mul_sum]; exact Finset.sum_congr rfl fun i _ =>
    Finset.sum_congr rfl fun j _ => by ring

/-- `X_ee = δ_e² = 1` and `vᵀXv = (v·δ)² ≥ 0`. -/
theorem diag_one (b : Bool) : val b * val b = 1 := by cases b <;> rfl

/-- Five-cycle (S): `Σ_{i<j} ε_iε_j = 2` whenever `Σε = ±3`. -/
theorem five_S : ∀ d : Fin 5 → Bool, (∑ i, val (d i) = 3 ∨ ∑ i, val (d i) = -3) →
    ∑ i, ∑ j, (if i < j then val (d i) * val (d j) else 0) = 2 := by decide

/-- Owner's minority identity: `3ε_iε_j = Σ_k (ε_iε_k + ε_jε_k) − 3` for `i ≠ j`. -/
theorem five_owner : ∀ d : Fin 5 → Bool, (∑ i, val (d i) = 3 ∨ ∑ i, val (d i) = -3) →
    ∀ i j : Fin 5, i ≠ j →
      3 * (val (d i) * val (d j)) = ∑ k, (val (d i) * val (d k) + val (d j) * val (d k)) - 3 := by
  decide

/-- Same identity in the off-diagonal form used by the checker (`ε_k² = 1` removed):
`y_ij − Σ_{k∉{i,j}} (y_ik + y_jk) = −1`. -/
theorem five_P : ∀ d : Fin 5 → Bool, (∑ i, val (d i) = 3 ∨ ∑ i, val (d i) = -3) →
    ∀ i j : Fin 5, i ≠ j →
      val (d i) * val (d j)
        - ∑ k, (if k ≠ i ∧ k ≠ j then val (d i) * val (d k) + val (d j) * val (d k) else 0) = -1 := by
  decide

/-! ### 3. Certificates (owner 3) -/

/-- Interchange: `Σ_e Σ_f g e f · (Σ_j λ_j A_j e f) = Σ_j λ_j Σ_e Σ_f g e f · A_j e f`. -/
theorem expand {ι κ : Type*} [Fintype ι] [Fintype κ] (A : κ → ι → ι → ℝ) (lam : κ → ℝ)
    (g : ι → ι → ℝ) :
    ∑ e : ι, ∑ f : ι, g e f * (∑ j : κ, lam j * A j e f)
      = ∑ j : κ, lam j * ∑ e : ι, ∑ f : ι, g e f * A j e f := by
  calc ∑ e : ι, ∑ f : ι, g e f * (∑ j : κ, lam j * A j e f)
        = ∑ e : ι, ∑ f : ι, ∑ j : κ, lam j * (g e f * A j e f) :=
          Finset.sum_congr rfl fun e _ => Finset.sum_congr rfl fun f _ => by
            rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    _ = ∑ e : ι, ∑ j : κ, ∑ f : ι, lam j * (g e f * A j e f) :=
          Finset.sum_congr rfl fun e _ => Finset.sum_comm
    _ = ∑ j : κ, ∑ e : ι, ∑ f : ι, lam j * (g e f * A j e f) := Finset.sum_comm
    _ = ∑ j : κ, lam j * ∑ e : ι, ∑ f : ι, g e f * A j e f :=
          Finset.sum_congr rfl fun j _ => by
            rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun e _ => by rw [Finset.mul_sum]

/-- Soundness of a positivity certificate: if `Q = Σ λ_j A_j` is PSD and `⟨A_j, δδᵀ⟩ = b_j`,
then `Σ λ_j b_j = δᵀQδ ≥ 0`; so `Σ λ_j b_j < 0` refutes every ±1 solution. -/
theorem certificate_sound {ι κ : Type*} [Fintype ι] [Fintype κ] (A : κ → ι → ι → ℝ)
    (bb lam : κ → ℝ) (δ : ι → ℝ)
    (hA : ∀ j, ∑ e : ι, ∑ f : ι, (δ e * δ f) * A j e f = bb j)
    (hQ : ∀ v : ι → ℝ, 0 ≤ ∑ e : ι, ∑ f : ι, (v e * v f) * (∑ j : κ, lam j * A j e f)) :
    0 ≤ ∑ j : κ, lam j * bb j := by
  have h := hQ δ
  rw [expand A lam (fun e f => δ e * δ f)] at h
  simpa only [hA] using h

/-- Obstruction: if some `X = Σ_m μ_m u_m u_mᵀ` (`μ ≥ 0`) satisfies all constraints
`⟨A_j, X⟩ = b_j`, then NO certificate exists: every PSD `Q = Σ λ_j A_j` has `Σ λ_j b_j ≥ 0`. -/
theorem no_certificate {ι κ ρ : Type*} [Fintype ι] [Fintype κ] [Fintype ρ]
    (A : κ → ι → ι → ℝ) (bb lam : κ → ℝ) (μ : ρ → ℝ) (u : ρ → ι → ℝ) (hμ : ∀ m, 0 ≤ μ m)
    (hA : ∀ j, ∑ e : ι, ∑ f : ι, (∑ m : ρ, μ m * (u m e * u m f)) * A j e f = bb j)
    (hQ : ∀ v : ι → ℝ, 0 ≤ ∑ e : ι, ∑ f : ι, (v e * v f) * (∑ j : κ, lam j * A j e f)) :
    0 ≤ ∑ j : κ, lam j * bb j := by
  set Q : ι → ι → ℝ := fun e f => ∑ j : κ, lam j * A j e f with hQdef
  have h1 := expand A lam (fun e f => ∑ m : ρ, μ m * (u m e * u m f))
  simp only [hA] at h1
  -- ⟨X, Q⟩ = Σ_m μ_m u_mᵀ Q u_m
  have h2 := expand (fun m e f => u m e * u m f) μ (fun e f => Q e f)
  rw [← h1]
  have h3 : ∑ e : ι, ∑ f : ι, (∑ m : ρ, μ m * (u m e * u m f)) * Q e f
      = ∑ e : ι, ∑ f : ι, Q e f * (∑ m : ρ, μ m * (u m e * u m f)) :=
    Finset.sum_congr rfl fun e _ => Finset.sum_congr rfl fun f _ => mul_comm _ _
  rw [h3, h2]
  exact Finset.sum_nonneg fun m _ => mul_nonneg (hμ m) (by
    have := hQ (u m)
    have h4 : ∑ e : ι, ∑ f : ι, Q e f * (u m e * u m f)
        = ∑ e : ι, ∑ f : ι, (u m e * u m f) * (∑ j : κ, lam j * A j e f) :=
      Finset.sum_congr rfl fun e _ => Finset.sum_congr rfl fun f _ => by rw [hQdef, mul_comm]
    rw [h4]; exact this)

end PNP001.T303

#print axioms PNP001.T303.cg_rank_one
#print axioms PNP001.T303.quad_form
#print axioms PNP001.T303.five_S
#print axioms PNP001.T303.five_owner
#print axioms PNP001.T303.five_P
#print axioms PNP001.T303.certificate_sound
#print axioms PNP001.T303.no_certificate
