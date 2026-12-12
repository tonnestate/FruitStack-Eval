import Mathlib

/-! LIFT-1 (owner 2026-12-12, PNP T151 transfer): short integral representatives of a
functional mod p, and exactness of the lifted evaluation.
* `short_lift`: for λ : Fin d → ℤ, p, s, q with p ≤ s*q and q^d < p there are 0 < c < p and
  b with b ≡ c·λ (mod p) coordinatewise and |b_i| < s (pigeonhole over the multiples c·λ).
  With q = ⌈p^{1/d}⌉-type choices this gives ‖b‖_∞ = O(p^{1-1/d}).
* `exact_of_small`: p ∣ x and |x| < p ⇒ x = 0 (mod-p vanishing of a small value is exact). -/

namespace BSD001

theorem exact_of_small (p : ℕ) (x : ℤ) (hd : (p : ℤ) ∣ x) (hs : |x| < p) : x = 0 := by
  by_contra hx
  obtain ⟨k, rfl⟩ := hd
  have hk : k ≠ 0 := by rintro rfl; simp at hx
  have : (p : ℤ) ≤ |(p : ℤ) * k| := by
    rw [abs_mul, abs_of_nonneg (by positivity : (0:ℤ) ≤ p)]
    exact le_mul_of_one_le_right (by positivity) (Int.one_le_abs hk)
  linarith

theorem short_lift (d p s q : ℕ) (hs : 0 < s) (hp : p ≤ s * q) (hq : q ^ d < p)
    (lam : Fin d → ℤ) :
    ∃ c : ℤ, 0 < c ∧ c < p ∧ ∃ b : Fin d → ℤ,
      (∀ i, (p : ℤ) ∣ b i - c * lam i) ∧ ∀ i, |b i| < s := by
  have hp0 : 0 < p := lt_of_le_of_lt (Nat.zero_le _) hq
  -- box index of the residue of c·λ_i
  let f : ℕ → (Fin d → Fin q) := fun c i =>
    ⟨((c * lam i) % p).toNat / s, by
      have h1 : 0 ≤ (c * lam i) % p := Int.emod_nonneg _ (by exact_mod_cast hp0.ne')
      have h2 : (c * lam i) % p < p := Int.emod_lt_of_pos _ (by exact_mod_cast hp0)
      have h3 : ((c * lam i) % p).toNat < p := by omega
      exact (Nat.div_lt_iff_lt_mul hs).mpr (by nlinarith)⟩
  have hcard : (Finset.univ : Finset (Fin d → Fin q)).card < (Finset.range p).card := by
    simpa [Fintype.card_fun, Fintype.card_fin] using hq
  obtain ⟨c1, hc1, c2, hc2, hne, heq⟩ :=
    Finset.exists_ne_map_eq_of_card_lt_of_maps_to hcard (f := f) (fun _ _ => Finset.mem_univ _)
  simp only [Finset.mem_range] at hc1 hc2
  -- generic step for an ordered pair a > b̂
  have key : ∀ a e : ℕ, a < p → e < p → e < a → f a = f e →
      ∃ c : ℤ, 0 < c ∧ c < p ∧ ∃ b : Fin d → ℤ,
        (∀ i, (p : ℤ) ∣ b i - c * lam i) ∧ ∀ i, |b i| < s := by
    intro a e ha he hlt hf
    refine ⟨(a : ℤ) - e, by omega, by omega, fun i => (a * lam i) % p - (e * lam i) % p, ?_, ?_⟩
    · intro i
      rw [show (a * lam i) % p - (e * lam i) % p - ((a : ℤ) - e) * lam i
          = (p : ℤ) * (-(a * lam i / p) + (e * lam i / p)) by
            rw [Int.emod_def, Int.emod_def]; ring]
      exact dvd_mul_right _ _
    · intro i
      have hfi := congrArg (fun g => (g i : ℕ)) hf
      simp only [f] at hfi
      have p0 : (0 : ℤ) < p := by exact_mod_cast hp0
      have n1 : 0 ≤ (↑a * lam i) % p := Int.emod_nonneg _ p0.ne'
      have n2 : 0 ≤ (↑e * lam i) % p := Int.emod_nonneg _ p0.ne'
      set u := ((↑a * lam i) % p).toNat
      set v := ((↑e * lam i) % p).toNat
      have hu : ((u : ℕ) : ℤ) = (↑a * lam i) % p := Int.toNat_of_nonneg n1
      have hv : ((v : ℕ) : ℤ) = (↑e * lam i) % p := Int.toNat_of_nonneg n2
      have du := Nat.div_add_mod u s
      have dv := Nat.div_add_mod v s
      have mu := Nat.mod_lt u hs
      have mv := Nat.mod_lt v hs
      show |(↑a * lam i) % ↑p - (↑e * lam i) % ↑p| < ↑s
      rw [← hu, ← hv, abs_lt]
      rw [hfi] at du
      have du' : (s : ℤ) * ((v / s : ℕ) : ℤ) + ((u % s : ℕ) : ℤ) = (u : ℤ) := by exact_mod_cast du
      have dv' : (s : ℤ) * ((v / s : ℕ) : ℤ) + ((v % s : ℕ) : ℤ) = (v : ℤ) := by exact_mod_cast dv
      have mu' : ((u % s : ℕ) : ℤ) < s := by exact_mod_cast mu
      have mv' : ((v % s : ℕ) : ℤ) < s := by exact_mod_cast mv
      have z1 : (0 : ℤ) ≤ ((u % s : ℕ) : ℤ) := by positivity
      have z2 : (0 : ℤ) ≤ ((v % s : ℕ) : ℤ) := by positivity
      constructor <;> linarith
  rcases lt_or_gt_of_ne hne with h | h
  · exact key c2 c1 hc2 hc1 h heq.symm
  · exact key c1 c2 hc1 hc2 h heq

end BSD001
