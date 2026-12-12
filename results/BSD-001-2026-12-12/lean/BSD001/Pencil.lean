import Mathlib

/-! Polynomial/pencil reduction (owner proposal 2026-12-11).
If a fixed integral pencil A - X•B is singular mod p at μ, and μ = 0, then p ∣ det A.
Also: the polynomial version. These are the elementary implications only; the arithmetic input
(singularity of the pencil at μ_p for almost all p) is NOT proved here. -/

namespace BSD001

theorem poly_root_zero {p : ℕ} [Fact p.Prime] (P : Polynomial ℤ)
    (h : (P.map (Int.castRingHom (ZMod p))).eval 0 = 0) : (p : ℤ) ∣ P.coeff 0 := by
  rw [Polynomial.eval_zero_map] at h
  · exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp (by simpa [Polynomial.coeff_zero_eq_eval_zero] using h)

theorem pencil_zero {p : ℕ} [Fact p.Prime] {n : Type*} [Fintype n] [DecidableEq n]
    (A B : Matrix n n ℤ)
    (h : (A.map (Int.cast : ℤ → ZMod p) - (0 : ZMod p) • B.map (Int.cast : ℤ → ZMod p)).det = 0) :
    (p : ℤ) ∣ A.det := by
  rw [zero_smul, sub_zero] at h
  have : ((A.det : ℤ) : ZMod p) = 0 := by
    rw [← h]; exact (RingHom.map_det (Int.castRingHom (ZMod p)) A)
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp this

end BSD001

namespace BSD001

/-- Nullstellensatz certificate, abstract form: any ring hom φ from an integral polynomial ring
to ZMod p that kills all F i and the parameter T kills the certificate constant D. -/
theorem nss_cert {σ ι : Type*} [Fintype ι] {p : ℕ} [Fact p.Prime]
    (F G : ι → MvPolynomial σ ℤ) (T H : MvPolynomial σ ℤ) (D : ℤ)
    (hD : MvPolynomial.C D = ∑ i, G i * F i + T * H)
    (φ : MvPolynomial σ ℤ →+* ZMod p) (hF : ∀ i, φ (F i) = 0) (hT : φ T = 0) :
    (p : ℤ) ∣ D := by
  have h := congrArg φ hD
  simp [map_sum, hF, hT] at h
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp h

/-- Tautological completeness: if μ ≠ 0 then (μ, μ⁻¹) solves T*Y - 1 = 0, whose zero fibre is
empty with certificate D = 1. Hence the certificate formalism is equivalent to the target. -/
theorem nss_taut {p : ℕ} [Fact p.Prime] (μ : ZMod p) (h : μ ≠ 0) : μ * μ⁻¹ - 1 = 0 := by
  rw [mul_inv_cancel₀ h, sub_self]

end BSD001

namespace BSD001

/-- Concrete system S_389 (Kato-pair data): F1 = δ - T*c1*c2*Δ^2 (Satz S / Befund N),
F2 = δ*w - 1 (nonvanishing witness). Certificate at T = 0: w*F1(0) - F2(0) = 1, so D = 1.
Here: any local realization forces T = μ ≠ 0. -/
theorem s389_cert {R : Type*} [CommRing R] (μ δ c₁ c₂ Δ w : R)
    (h1 : δ - μ * c₁ * c₂ * Δ ^ 2 = 0) (h2 : δ * w - 1 = 0) :
    w * (δ - 0 * c₁ * c₂ * Δ ^ 2) - (δ * w - 1) = 1 ∧ (μ = 0 → (1 : R) = 0) := by
  refine ⟨by ring, fun hμ => ?_⟩
  subst hμ
  have : δ = 0 := by linear_combination h1
  subst this
  linear_combination -h2

end BSD001
