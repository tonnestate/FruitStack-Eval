import Mathlib

/-! INF-6 (Exact interpolative reconstruction): elementary certified cores.
* `kato_level_ge`, `kato_pair_ge`: a Kurihara level for p has n ≥ (2p+1)(4p+1).
* `tested_primes_finite`: finitely many Kato levels test only finitely many primes
  (obstruction O1 to extending finitely many certified observations).
* `euler_factor_sq`: 2 − σ − σ⁻¹ = −σ⁻¹(σ−1)² (norm-relation core of X4 (N)).
* `mem_pow_three`: I²·I ⊆ I³.
* `budget_gap`: p⁴ < p^(p−1) for p ≥ 7 (per-orbit budget gap, obstruction O2). -/

namespace BSD001

theorem kato_level_ge (p ℓ : ℕ) (hp : Odd p) (hℓ : Odd ℓ) (h1 : 1 < ℓ)
    (hdvd : p ∣ ℓ - 1) : 2 * p + 1 ≤ ℓ := by
  have hev : 2 ∣ ℓ - 1 := even_iff_two_dvd.mp (Nat.Odd.sub_odd hℓ odd_one)
  have hcop : Nat.Coprime 2 p := Nat.coprime_two_left.mpr hp
  have h2p : 2 * p ∣ ℓ - 1 := hcop.mul_dvd_of_dvd_of_dvd hev hdvd
  have := Nat.le_of_dvd (by omega) h2p
  omega

theorem kato_pair_ge (p ℓ₁ ℓ₂ : ℕ) (hp : Odd p) (h₁ : Odd ℓ₁) (h₂ : Odd ℓ₂)
    (h1 : 1 < ℓ₁) (hlt : ℓ₁ < ℓ₂) (d₁ : p ∣ ℓ₁ - 1) (d₂ : p ∣ ℓ₂ - 1) :
    (2 * p + 1) * (4 * p + 1) ≤ ℓ₁ * ℓ₂ := by
  have hcop : Nat.Coprime 2 p := Nat.coprime_two_left.mpr hp
  have e₁ : 2 * p ∣ ℓ₁ - 1 :=
    hcop.mul_dvd_of_dvd_of_dvd (even_iff_two_dvd.mp (Nat.Odd.sub_odd h₁ odd_one)) d₁
  have e₂ : 2 * p ∣ ℓ₂ - 1 :=
    hcop.mul_dvd_of_dvd_of_dvd (even_iff_two_dvd.mp (Nat.Odd.sub_odd h₂ odd_one)) d₂
  obtain ⟨a, ha⟩ := e₁
  obtain ⟨b, hb⟩ := e₂
  have hp0 : 0 < p := hp.pos
  have ha1 : 1 ≤ a := by
    rcases Nat.eq_zero_or_pos a with h | h
    · subst h; omega
    · exact h
  have hab : a < b := by
    by_contra h
    push_neg at h
    have : 2 * p * b ≤ 2 * p * a := Nat.mul_le_mul_left _ h
    omega
  have ha2 : 2 * p * 1 ≤ 2 * p * a := Nat.mul_le_mul_left _ ha1
  have hL1 : 2 * p + 1 ≤ ℓ₁ := by omega
  have hb2 : 2 * p * 2 ≤ 2 * p * b := Nat.mul_le_mul_left _ (by omega)
  have hL2 : 4 * p + 1 ≤ ℓ₂ := by omega
  exact Nat.mul_le_mul hL1 hL2

theorem tested_primes_finite (L : Finset ℕ) :
    {p : ℕ | p.Prime ∧ ∃ ℓ ∈ L, 1 < ℓ ∧ p ∣ ℓ - 1}.Finite := by
  apply (Set.finite_Iic (L.sup id)).subset
  rintro p ⟨-, ℓ, hℓ, h1, hd⟩
  have h₁ := Nat.le_of_dvd (by omega) hd
  have h₂ : ℓ ≤ L.sup id := Finset.le_sup (f := id) hℓ
  simp only [Set.mem_Iic]
  omega

theorem euler_factor_sq {R : Type*} [CommRing R] (σ : Rˣ) :
    (2 : R) - σ - ↑σ⁻¹ = -(↑σ⁻¹ : R) * ((σ : R) - 1) ^ 2 := by
  have h : (↑σ⁻¹ : R) * σ = 1 := Units.inv_mul σ
  linear_combination ((σ : R) - 2) * h

theorem mem_pow_three {R : Type*} [CommRing R] (I : Ideal R) {a b : R}
    (ha : a ∈ I ^ 2) (hb : b ∈ I) : a * b ∈ I ^ 3 := by
  rw [pow_succ]
  exact Ideal.mul_mem_mul ha hb

theorem budget_gap (p : ℕ) (hp : 7 ≤ p) : p ^ 4 < p ^ (p - 1) :=
  Nat.pow_lt_pow_right (by omega) (by omega)

end BSD001
