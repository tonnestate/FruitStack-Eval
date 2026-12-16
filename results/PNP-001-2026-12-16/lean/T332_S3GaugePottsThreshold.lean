/-
PNP-001 T332 (cycle T331–T340) — S₃ gauge / orbit reduction and Potts threshold (owner directives 2026-12-04; by Claude).
Implementation: checks/t316/src/bin/t331.rs (gauge α_u = 1, α_v = 0 on an anchor edge).
§1 S₃ = GL(2,F₂) symmetry: q and det are invariant, so the T325 θ-space is already the S₃-orbit quotient; the
   anchored gauge (L u, L v) = (e₁, e₂) picks exactly one representative per orbit (simply transitive action).
§2 Potts threshold: Z(t) = Σ_σ t^{m(σ)} satisfies c₀ ≤ Z(t) ≤ c₀ + N·t (c₀ = #proper colourings, N = #σ). At
   t = 1/(8N): Z(t) ≥ 1/2 ↔ c₀ ≥ 1. The continuation Z(1) = N → Z(t) decides exactly c₀ > 0, nothing more.
§3 S₃ isotypic (fusion) decomposition of the Potts edge weight W_t = J + (t−1)I = (t+2)P₀ + (t−1)P₁ with
   orthogonal projectors P₀ = J/3 (trivial irrep), P₁ = I − J/3 (standard irrep).
-/
import Mathlib

namespace T332

set_option synthInstance.maxSize 100000

abbrev V := Fin 2 × Fin 2

def q (v : V) : Fin 2 := v.1 + v.2 + v.1 * v.2
def det (x y : V) : Fin 2 := x.1 * y.2 + x.2 * y.1
/-- the linear map with matrix [[a,b],[c,d]] -/
def act (a b c d : Fin 2) (x : V) : V := (a * x.1 + b * x.2, c * x.1 + d * x.2)

/-! ## 1. S₃ = GL(2,F₂) symmetry and gauge fixing -/

theorem q_invariant : ∀ a b c d : Fin 2, a * d + b * c = 1 → ∀ x : V, q (act a b c d x) = q x := by decide

theorem det_equivariant : ∀ a b c d : Fin 2, ∀ x y : V,
    det (act a b c d x) (act a b c d y) = (a * d + b * c) * det x y := by decide

/-- gauge fixing: for colours x, y with det x y = 1 there is exactly one g ∈ GL(2,F₂) with g x = e₁, g y = e₂. -/
theorem gauge_exists : ∀ x y : V, det x y = 1 → ∃ a b c d : Fin 2, a * d + b * c = 1 ∧
    act a b c d x = (1, 0) ∧ act a b c d y = (0, 1) := by decide

theorem gauge_unique : ∀ x y : V, det x y = 1 → ∀ a b c d a' b' c' d' : Fin 2,
    act a b c d x = (1, 0) → act a b c d y = (0, 1) → act a' b' c' d' x = (1, 0) → act a' b' c' d' y = (0, 1) →
    a = a' ∧ b = b' ∧ c = c' ∧ d = d' := by decide

/-! ## 2. Potts threshold -/

theorem potts_sandwich {σ : Type*} [Fintype σ] (m : σ → ℕ) (t : ℚ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    ((Finset.univ.filter (fun s => m s = 0)).card : ℚ) ≤ ∑ s, t ^ m s ∧
    ∑ s, t ^ m s ≤ (Finset.univ.filter (fun s => m s = 0)).card + Fintype.card σ * t := by
  have hc : ((Finset.univ.filter (fun s => m s = 0)).card : ℚ) = ∑ s, (if m s = 0 then (1 : ℚ) else 0) := by
    rw [Finset.sum_boole]
  constructor
  · rw [hc]; apply Finset.sum_le_sum; intro s _
    split_ifs with h
    · rw [h, pow_zero]
    · exact pow_nonneg ht0 _
  · have : ∑ s, t ^ m s ≤ ∑ s, ((if m s = 0 then (1 : ℚ) else 0) + t) := by
      apply Finset.sum_le_sum; intro s _
      split_ifs with h
      · rw [h, pow_zero]; linarith
      · have : t ^ m s ≤ t ^ 1 := pow_le_pow_of_le_one ht0 ht1 (Nat.one_le_iff_ne_zero.mpr h)
        simpa using this
    rw [Finset.sum_add_distrib, ← hc] at this
    simpa [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] using this

/-- Certified decision at t = 1/(8N): Z(t) ≥ 1/2 iff some σ has no monochromatic edge. -/
theorem potts_decision {σ : Type*} [Fintype σ] [Nonempty σ] (m : σ → ℕ) :
    (1 / 2 : ℚ) ≤ ∑ s, (1 / (8 * Fintype.card σ) : ℚ) ^ m s ↔ ∃ s, m s = 0 := by
  have hN : (0 : ℚ) < Fintype.card σ := by exact_mod_cast Fintype.card_pos
  have ht0 : (0 : ℚ) ≤ 1 / (8 * Fintype.card σ) := by positivity
  have ht1 : (1 / (8 * Fintype.card σ) : ℚ) ≤ 1 := by
    rw [div_le_one (by positivity)]; have : (1 : ℚ) ≤ Fintype.card σ := by exact_mod_cast Fintype.card_pos
    linarith
  obtain ⟨lo, hi⟩ := potts_sandwich m _ ht0 ht1
  have hNt : (Fintype.card σ : ℚ) * (1 / (8 * Fintype.card σ)) = 1 / 8 := by field_simp
  constructor
  · intro h; by_contra hne; push_neg at hne
    have h0 : Finset.univ.filter (fun s => m s = 0) = ∅ := Finset.filter_false_of_mem (fun s _ => hne s)
    rw [h0, Finset.card_empty, Nat.cast_zero, zero_add, hNt] at hi; linarith
  · rintro ⟨s, hs⟩
    have : 1 ≤ (Finset.univ.filter (fun s => m s = 0)).card :=
      Finset.card_pos.mpr ⟨s, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hs⟩⟩
    have : (1 : ℚ) ≤ (Finset.univ.filter (fun s => m s = 0)).card := by exact_mod_cast this
    linarith

/-! ## 3. S₃ isotypic decomposition of the edge weight -/

def W (t : ℚ) : Matrix (Fin 3) (Fin 3) ℚ := fun i j => if i = j then t else 1
def P0 : Matrix (Fin 3) (Fin 3) ℚ := fun _ _ => 1 / 3
def P1 : Matrix (Fin 3) (Fin 3) ℚ := fun i j => (if i = j then 1 else 0) - 1 / 3

theorem W_decomp (t : ℚ) : W t = (t + 2) • P0 + (t - 1) • P1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [W, P0, P1] <;> ring

theorem P0_idem : P0 * P0 = P0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [P0, Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num

theorem P1_idem : P1 * P1 = P1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [P1, Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num

theorem P0_P1 : P0 * P1 = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [P0, P1, Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num

end T332
