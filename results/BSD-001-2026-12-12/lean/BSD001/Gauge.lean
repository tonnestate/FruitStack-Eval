import Mathlib

/-! Gauge invariance of the normalised Kurihara constant μ⁰ = δ / (c₁ c₂ Δ²).
Changing the p-Sylow generator at q_i by s_i rescales coordinates by s_i⁻¹ and the tame constant c_i by s_i²;
changing the primitive root at q_i by k_i rescales both δ and c_i by k_i⁻¹. -/
namespace BSD001
variable {F : Type*} [Field F]

theorem gauge_generator (δ c₁ c₂ x₁ y₁ x₂ y₂ s₁ s₂ : F) (h₁ : s₁ ≠ 0) (h₂ : s₂ ≠ 0) :
    δ / ((s₁ ^ 2 * c₁) * (s₂ ^ 2 * c₂) * ((x₁ / s₁) * (y₂ / s₂) - (y₁ / s₁) * (x₂ / s₂)) ^ 2)
      = δ / (c₁ * c₂ * (x₁ * y₂ - y₁ * x₂) ^ 2) := by
  congr 1; field_simp

theorem gauge_eta (δ c₁ c₂ Δ k₁ k₂ : F) (h₁ : k₁ ≠ 0) (h₂ : k₂ ≠ 0) :
    (δ / (k₁ * k₂)) / ((c₁ / k₁) * (c₂ / k₂) * Δ ^ 2) = δ / (c₁ * c₂ * Δ ^ 2) := by
  by_cases hc : c₁ * c₂ * Δ ^ 2 = 0
  · have : (c₁ / k₁) * (c₂ / k₂) * Δ ^ 2 = 0 := by
      rw [show (c₁ / k₁) * (c₂ / k₂) * Δ ^ 2 = (c₁ * c₂ * Δ ^ 2) / (k₁ * k₂) by field_simp, hc, zero_div]
    rw [this, hc, div_zero, div_zero]
  · field_simp
end BSD001
