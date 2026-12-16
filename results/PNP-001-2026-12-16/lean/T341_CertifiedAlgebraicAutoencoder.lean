/-
PNP-001 T341 — certified algebraic autoencoder (owner directive 2026-12-04; formalised by Claude).
H = Σ_{s∈S} Π_{L(s)=0} is diagonal in the colouring basis: ⟨x, H x⟩ = Σ_σ E(σ) x_σ², E(σ) = #violated constraints.
§1 integer gap: G 3-colourable ⟺ λ_min(H) = 0; otherwise ⟨x,Hx⟩ ≥ ‖x‖² (λ_min ≥ 1).
§2 latent upper criterion: one latent vector with Rayleigh quotient < 1 certifies colourability.
§3 Schur criterion (owner): ⟨p,Ap⟩ ≥ a‖p‖², |⟨p,Br⟩| ≤ ε‖p‖‖r‖, ⟨r,Cr⟩ ≥ γ‖r‖², γ > 1/2,
   a ≥ 1/2 + ε²/(γ − 1/2) ⇒ ⟨x,Hx⟩ ≥ ½‖x‖²; with integer energies this certifies non-colourability.
§4 obstruction for coordinate (basis-state) latent spaces: B = 0 and a residual certificate C ⪰ γ I (γ > 0) holds
   iff every discarded colouring violates a constraint — certifying the residual IS deciding it there.
-/
import Mathlib

namespace T341

variable {σ : Type*} [Fintype σ]

/-! ## 1. Integer spectral gap -/

theorem gap (E : σ → ℕ) (hE : ∀ s, E s ≠ 0) (x : σ → ℝ) :
    ∑ s, x s ^ 2 ≤ ∑ s, (E s : ℝ) * x s ^ 2 := by
  apply Finset.sum_le_sum; intro s _
  have : (1 : ℝ) ≤ E s := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr (hE s)
  nlinarith [sq_nonneg (x s)]

theorem ground [DecidableEq σ] (E : σ → ℕ) (s0 : σ) (h : E s0 = 0) :
    ∑ s, (E s : ℝ) * (if s = s0 then (1 : ℝ) else 0) ^ 2 = 0 := by
  rw [Finset.sum_eq_single s0 (fun b _ hb => by simp [hb]) (by simp)]; simp [h]

/-! ## 2. Latent upper criterion -/

theorem latent_colourable (E : σ → ℕ) (x : σ → ℝ)
    (hx : ∑ s, (E s : ℝ) * x s ^ 2 < ∑ s, x s ^ 2) : ∃ s, E s = 0 := by
  by_contra h; push_neg at h; exact absurd (gap E h x) (not_le.mpr hx)

/-! ## 3. Schur-complement criterion -/

theorem two_by_two (u w ε p r : ℝ) (hu : 0 ≤ u) (hw : 0 ≤ w) (hp : 0 ≤ p) (hr : 0 ≤ r)
    (hd : ε ^ 2 ≤ u * w) : 2 * ε * p * r ≤ u * p ^ 2 + w * r ^ 2 := by
  have hX : 0 ≤ u * p ^ 2 + w * r ^ 2 := by positivity
  have h2 : (2 * ε * p * r) ^ 2 ≤ (u * p ^ 2 + w * r ^ 2) ^ 2 := by
    have : ε ^ 2 * (p ^ 2 * r ^ 2) ≤ u * w * (p ^ 2 * r ^ 2) :=
      mul_le_mul_of_nonneg_right hd (by positivity)
    nlinarith [sq_nonneg (u * p ^ 2 - w * r ^ 2)]
  exact (abs_le_of_sq_le_sq' h2 hX).2

theorem schur_criterion (Ap Bpr Crr np nr a γ ε : ℝ) (hp : 0 ≤ np) (hr : 0 ≤ nr)
    (hA : a * np ^ 2 ≤ Ap) (hB : |Bpr| ≤ ε * np * nr) (hC : γ * nr ^ 2 ≤ Crr)
    (hγ : 1 / 2 < γ) (hε : 0 ≤ ε) (ha : 1 / 2 + ε ^ 2 / (γ - 1 / 2) ≤ a) :
    1 / 2 * (np ^ 2 + nr ^ 2) ≤ Ap + 2 * Bpr + Crr := by
  have hg : 0 < γ - 1 / 2 := by linarith
  have hu : ε ^ 2 / (γ - 1 / 2) ≤ a - 1 / 2 := by linarith
  have hd : ε ^ 2 ≤ (a - 1 / 2) * (γ - 1 / 2) := by
    rw [div_le_iff₀ hg] at hu; linarith
  have hu0 : 0 ≤ a - 1 / 2 := le_trans (div_nonneg (sq_nonneg _) hg.le) hu
  have key := two_by_two (a - 1 / 2) (γ - 1 / 2) ε np nr hu0 hg.le hp hr hd
  have hB' : -(ε * np * nr) ≤ Bpr := (abs_le.mp hB).1
  nlinarith

/-- With integer energies, a uniform Rayleigh bound ½ on basis vectors forces E ≥ 1 everywhere. -/
theorem half_gap (E : σ → ℕ) (h : ∀ s, (1 / 2 : ℝ) ≤ E s) : ∀ s, E s ≠ 0 := by
  intro s hs; have := h s; rw [hs] at this; norm_num at this

/-! ## 4. Obstruction for coordinate latent spaces -/

theorem residual_is_decision [DecidableEq σ] (E : σ → ℕ) (Λ : Set σ) (γ : ℝ) (hγ : 0 < γ)
    (h : ∀ x : σ → ℝ, (∀ s ∈ Λ, x s = 0) → γ * ∑ s, x s ^ 2 ≤ ∑ s, (E s : ℝ) * x s ^ 2) :
    ∀ s ∉ Λ, E s ≠ 0 := by
  intro s0 hs0 hE
  have := h (fun s => if s = s0 then 1 else 0) (fun s hs => by
    have : s ≠ s0 := fun e => hs0 (e ▸ hs)
    simp [this])
  rw [ground E s0 hE] at this
  rw [Finset.sum_eq_single s0 (fun b _ hb => by simp [hb]) (by simp)] at this
  norm_num at this; linarith

end T341
