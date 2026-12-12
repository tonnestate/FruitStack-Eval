/-
BSD-001 · IMAGE-Q: over ℚ the 2-descent image is finite (full rational 2-torsion, eᵢ ∈ ℤ).

Integer core (no valuations):
  x = a/b (lowest terms), Aᵢ = a − eᵢb.  gcd(A₁b, A₂A₃) ∣ (e₁−e₂)(e₁−e₃) =: G₁, and
  (A₁b)(A₂A₃) = (y b²)² ⇒ A₁b = ±g·w² with g ∣ G₁ ⇒ [x − e₁] ∈ {[±d] : d ∣ |G₁|}.
Status target: BEWIESEN (Lean).
-/
import BSD001.DescentMap

namespace BSD001

/-- `uv = Y²`, `u ≠ 0`, `gcd(u,v) ∣ G` ⇒ `u = s·d·w²` with `s = ±1`, `d ∣ |G|`. -/
lemma int_sq_class {u v Y G : ℤ} (hu : u ≠ 0) (huv : u * v = Y ^ 2)
    (hg : ((Int.gcd u v : ℕ) : ℤ) ∣ G) :
    ∃ (d : ℕ) (s w : ℤ), d ∣ G.natAbs ∧ (s = 1 ∨ s = -1) ∧ u = s * d * w ^ 2 := by
  have hpos : 0 < Int.gcd u v := Int.gcd_pos_of_ne_zero_left v hu
  obtain ⟨g, u', v', hg0, hcop, rfl, rfl⟩ := Int.exists_gcd_one' hpos
  have hgg : Int.gcd (u' * g) (v' * g) = g := by
    rw [Int.gcd_mul_right, hcop, one_mul, Int.natAbs_natCast]
  rw [hgg] at hg
  have hg0' : (g : ℤ) ≠ 0 := by exact_mod_cast hg0.ne'
  -- g ∣ Y
  have hdvd : (g : ℤ) ^ 2 ∣ Y ^ 2 := ⟨u' * v', by rw [← huv]; ring⟩
  obtain ⟨Z, hZ⟩ := (Int.pow_dvd_pow_iff two_ne_zero).mp hdvd
  have hZ2 : u' * v' = Z ^ 2 := by
    have : (g : ℤ) ^ 2 * (u' * v') = (g : ℤ) ^ 2 * Z ^ 2 := by rw [← mul_pow, ← hZ, ← huv]; ring
    exact mul_left_cancel₀ (pow_ne_zero 2 hg0') this
  obtain ⟨w, hw | hw⟩ := Int.sq_of_gcd_eq_one hcop hZ2
  · exact ⟨g, 1, w, Int.natCast_dvd.mp hg, Or.inl rfl, by rw [hw]; ring⟩
  · exact ⟨g, -1, w, Int.natCast_dvd.mp hg, Or.inr rfl, by rw [hw]; ring⟩

/-- gcd bound: with `IsCoprime a b`, `Aᵢ = a − eᵢb`:  `gcd(A₁b, A₂A₃) ∣ (e₁−e₂)(e₁−e₃)`. -/
lemma gcd_dvd_G {a b e₁ e₂ e₃ : ℤ} (hab : IsCoprime a b) :
    ((Int.gcd ((a - e₁ * b) * b) ((a - e₂ * b) * (a - e₃ * b)) : ℕ) : ℤ) ∣
      (e₁ - e₂) * (e₁ - e₃) := by
  set g : ℤ := ((Int.gcd ((a - e₁ * b) * b) ((a - e₂ * b) * (a - e₃ * b)) : ℕ) : ℤ)
  have hg1 : g ∣ (a - e₁ * b) * b := Int.gcd_dvd_left ..
  have hg2 : g ∣ (a - e₂ * b) * (a - e₃ * b) := Int.gcd_dvd_right ..
  have cop : ∀ e : ℤ, IsCoprime (a - e * b) b := fun e => by
    have := hab.add_mul_right_left (-e); convert this using 1; ring
  have hb23 : IsCoprime b ((a - e₂ * b) * (a - e₃ * b)) :=
    ((cop e₂).symm).mul_right (cop e₃).symm
  -- g coprime to b, hence g ∣ A₁
  have hgb : IsCoprime g b := (hb23.symm.of_isCoprime_of_dvd_left hg2)
  have hgA : g ∣ a - e₁ * b := hgb.dvd_of_dvd_mul_right hg1
  -- A₂A₃ ≡ (e₁-e₂)(e₁-e₃) b² (mod A₁)
  have key : g ∣ (e₁ - e₂) * (e₁ - e₃) * b ^ 2 := by
    have h := dvd_sub hg2 (dvd_mul_of_dvd_left hgA ((a - e₁ * b) + (e₁ - e₂) * b + (e₁ - e₃) * b))
    convert h using 1; ring
  exact (hgb.pow_right (n := 2)).dvd_of_dvd_mul_right key

/-- A rational whose square is an integer is an integer. -/
lemma rat_int_of_sq {q : ℚ} {N : ℤ} (h : q ^ 2 = N) : ∃ m : ℤ, q = m := by
  have h1 : (q ^ 2).den = 1 := by rw [h]; simp
  rw [Rat.den_pow] at h1
  have hq : q.den = 1 := by
    rcases Nat.pow_eq_one.mp h1 with h | h
    · exact h
    · norm_num at h
  exact ⟨q.num, (Rat.coe_int_num_of_den_eq_one hq).symm⟩

/-- **IMAGE-Q (affine part).** On `y² = (x-e₁)(x-e₂)(x-e₃)` over ℚ with `eᵢ ∈ ℤ` and `x ≠ e₁`,
the square class of `x - e₁` is that of `±d` with `d ∣ |(e₁-e₂)(e₁-e₃)|`. -/
theorem image_class (e₁ e₂ e₃ : ℤ) {x y : ℚ}
    (hc : y ^ 2 = (x - e₁) * (x - e₂) * (x - e₃)) (hx : x ≠ e₁) :
    ∃ (d : ℕ) (s : ℤ), d ∣ ((e₁ - e₂) * (e₁ - e₃)).natAbs ∧ (s = 1 ∨ s = -1) ∧
      cls (x - e₁) = cls (((s * d : ℤ) : ℚ)) := by
  set a : ℤ := x.num
  set b : ℤ := (x.den : ℤ)
  have hbz : b ≠ 0 := by simp [b]
  have hb : (b : ℚ) ≠ 0 := by exact_mod_cast hbz
  have hxab : x = (a : ℚ) / b := by simp [a, b, Rat.num_div_den]
  have hab : IsCoprime a b := by
    rw [Int.isCoprime_iff_gcd_eq_one]; simpa [a, b, Int.gcd] using x.reduced
  set u : ℤ := (a - e₁ * b) * b
  set v : ℤ := (a - e₂ * b) * (a - e₃ * b)
  have hA₁ : ((a - e₁ * b : ℤ) : ℚ) = (x - e₁) * b := by
    rw [hxab]; push_cast; try field_simp
  have hA₁' : (a : ℚ) - e₁ * b = (x - e₁) * b := by exact_mod_cast hA₁
  have hu : u ≠ 0 := by
    have : ((u : ℤ) : ℚ) ≠ 0 := by
      simp only [u]; push_cast
      rw [hA₁']
      exact mul_ne_zero (mul_ne_zero (sub_ne_zero.mpr hx) hb) hb
    exact_mod_cast this
  have hY : (y * b ^ 2) ^ 2 = ((u * v : ℤ) : ℚ) := by
    simp only [u, v]; push_cast
    rw [mul_pow, hc, hxab]; field_simp
  obtain ⟨m, hm⟩ := rat_int_of_sq hY
  have huv : u * v = m ^ 2 := by
    have : ((m : ℚ)) ^ 2 = ((u * v : ℤ) : ℚ) := by rw [← hm, hY]
    exact_mod_cast this.symm
  obtain ⟨d, s, w, hd, hs, huw⟩ := int_sq_class hu huv (gcd_dvd_G hab)
  refine ⟨d, s, hd, hs, ?_⟩
  have hw : w ≠ 0 := by rintro rfl; apply hu; rw [huw]; ring
  have hsd : ((s * d : ℤ) : ℚ) ≠ 0 := by
    intro h0; apply hu; rw [huw]; have : s * (d : ℤ) = 0 := by exact_mod_cast h0
    rw [this]; ring
  have hwb : ((w : ℚ) / b) ≠ 0 := div_ne_zero (by exact_mod_cast hw) hb
  have hrepr : x - e₁ = ((s * d : ℤ) : ℚ) * ((w : ℚ) / b) ^ 2 := by
    have hu' : ((u : ℤ) : ℚ) = (((s * d : ℤ) : ℚ)) * (w : ℚ) ^ 2 := by
      rw [huw]; push_cast; ring
    have : (x - e₁) * (b : ℚ) ^ 2 = ((u : ℤ) : ℚ) := by
      simp only [u]; push_cast; rw [hA₁']; ring
    rw [div_pow, ← mul_div_assoc, eq_div_iff (pow_ne_zero 2 hb), this, hu']
  rw [hrepr, cls_mul hsd (pow_ne_zero 2 hwb), cls_sq hwb]
  exact mul_one _

end BSD001

#print axioms BSD001.int_sq_class
#print axioms BSD001.gcd_dvd_G
#print axioms BSD001.image_class
