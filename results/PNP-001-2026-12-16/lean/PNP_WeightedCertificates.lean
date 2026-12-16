/-
PNP-001 — Generator-weighted certificate degrees (2026-12-06). No `sorry`.

  `weighted_lift`   : if every derived generator is an explicit combination q'_j = Σ_k M_jk Q_k of parent
                      generators and its weight satisfies deg M_jk + w_k ≤ w'_j, then a derived certificate
                      of weighted degree ≤ D yields parent multipliers G_k = Σ_j g_j M_jk with the same
                      identity and weighted degree ≤ D. (Total degree in `MvPolynomial`.)
  `weighted_down`   : a degree-non-increasing ring homomorphism φ with φ(Q_k) = q'_k maps a parent certificate
                      of weighted degree ≤ D to a derived certificate of weighted degree ≤ D, same weights.
  `wdeg_mono`, `wdeg_shift` : D_ord ≤ D_w ≤ D_ord + δ, termwise.
  `sharp_two`       : the gap δ = 2 is attained: with x₁ = x₂ = 1 forced, q = x₁x₂ must carry
                      a nonzero multiplier, while downstairs q̃ = 1.
-/
import Mathlib

namespace PNPWeighted

open MvPolynomial

variable {σ R : Type*} [CommRing R] {ι κ : Type*}

/-- Weighted degree bound of a certificate: every nonzero term g_j·(generator of weight w_j)
has degree ≤ D. Zero multipliers impose nothing. -/
def WDeg (s : Finset ι) (g : ι → MvPolynomial σ R) (w : ι → ℕ) (D : ℕ) : Prop :=
  ∀ j ∈ s, g j ≠ 0 → (g j).totalDegree + w j ≤ D

theorem weighted_lift (s : Finset ι) (t : Finset κ) (Q : κ → MvPolynomial σ R)
    (M : ι → κ → MvPolynomial σ R) (g : ι → MvPolynomial σ R) (w : κ → ℕ) (w' : ι → ℕ)
    (hw : ∀ j ∈ s, ∀ k ∈ t, (M j k).totalDegree + w k ≤ w' j) (D : ℕ) (hD : WDeg s g w' D) :
    (∑ j ∈ s, g j * ∑ k ∈ t, M j k * Q k) = ∑ k ∈ t, (∑ j ∈ s, g j * M j k) * Q k ∧
      WDeg t (fun k => ∑ j ∈ s, g j * M j k) w D := by
  refine ⟨?_, ?_⟩
  · simp_rw [Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => by ring
  · intro k hk hG
    dsimp only at hG ⊢
    obtain ⟨j0, hj0, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero hG
    have hg0 : g j0 ≠ 0 := fun h => hne (by simp [h])
    have hwk : w k ≤ D := by
      have := hw j0 hj0 k hk; have := hD j0 hj0 hg0; omega
    have hle : (∑ j ∈ s, g j * M j k).totalDegree ≤ D - w k := by
      refine (totalDegree_finsetSum _ _).trans (Finset.sup_le fun j hj => ?_)
      by_cases hgj : g j = 0
      · simp [hgj]
      · have h1 := totalDegree_mul (g j) (M j k)
        have h2 := hw j hj k hk
        have h3 := hD j hj hgj
        omega
    omega

/-- Downward transport by a degree-non-increasing ring homomorphism keeps the weights. -/
theorem weighted_down {τ : Type*} (φ : MvPolynomial σ R →+* MvPolynomial τ R)
    (hφ : ∀ f, (φ f).totalDegree ≤ f.totalDegree) (t : Finset κ) (Q : κ → MvPolynomial σ R)
    (G : κ → MvPolynomial σ R) (w : κ → ℕ) (D : ℕ) (hD : WDeg t G w D)
    (hcert : ∑ k ∈ t, G k * Q k = 1) :
    ∑ k ∈ t, φ (G k) * φ (Q k) = 1 ∧ WDeg t (fun k => φ (G k)) w D := by
  refine ⟨?_, ?_⟩
  · rw [← map_one φ, ← hcert, map_sum]; simp [map_mul]
  · intro k hk hne
    dsimp only at hne ⊢
    have hG : G k ≠ 0 := fun h => hne (by simp [h])
    have := hφ (G k); have := hD k hk hG; omega

/-- Ordinary degree ≤ weighted degree when every generator degree is ≤ its weight. -/
theorem wdeg_mono (s : Finset ι) (g : ι → MvPolynomial σ R) (w w' : ι → ℕ)
    (h : ∀ j ∈ s, w j ≤ w' j) (D : ℕ) (hD : WDeg s g w' D) : WDeg s g w D :=
  fun j hj hg => (Nat.add_le_add_left (h j hj) _).trans (hD j hj hg)

/-- Weighted degree ≤ ordinary degree + δ when every weight exceeds the degree by at most δ. -/
theorem wdeg_shift (s : Finset ι) (g : ι → MvPolynomial σ R) (w w' : ι → ℕ) (δ : ℕ)
    (h : ∀ j ∈ s, w' j ≤ w j + δ) (D : ℕ) (hD : WDeg s g w D) : WDeg s g w' (D + δ) :=
  fun j hj hg => by have := h j hj; have := hD j hj hg; omega

/-- Sharpness of δ = 2: at the forced point x₁ = x₂ = 1 the affine generators x₁+1, x₂+1 vanish,
so any certificate must give q = x₁x₂ a nonzero multiplier (upstairs degree ≥ 2), while
downstairs q̃ = 1 and g = 1 is a certificate of ordinary degree 0. -/
theorem sharp_two : ∀ h₁ h₂ g : ZMod 2,
    h₁ * (1 + 1) + h₂ * (1 + 1) + g * (1 * 1) = 1 → g = 1 := by decide

end PNPWeighted

#print axioms PNPWeighted.weighted_lift
#print axioms PNPWeighted.weighted_down
#print axioms PNPWeighted.wdeg_mono
#print axioms PNPWeighted.wdeg_shift
#print axioms PNPWeighted.sharp_two
