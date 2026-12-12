/-
BSD-001 · WEAK-MW-2T and MW-2T: Mordell–Weil over ℚ for curves with full rational 2-torsion.

E : y² = (x-e₁)(x-e₂)(x-e₃),  e₁, e₂, e₃ ∈ ℤ pairwise distinct.
  weakMW : 2E(ℚ) has finite index in E(ℚ)
  mordellWeil : E(ℚ) is a finitely generated abelian group.
Proof: Φ = (δ_{e₁}, δ_{e₂}) has finite image (IMAGE-Q) and kernel ⊆ 2E (KERNEL); then MW-RED.
(Every E/ℚ with full rational 2-torsion has such an integral model after scaling.)
Status target: BEWIESEN (Lean).
-/
import BSD001.Kernel
import BSD001.ImageQ
import BSD001.MordellWeilReduction

open WeierstrassCurve WeierstrassCurve.Affine

namespace BSD001

lemma cls_one {F : Type*} [Field F] [DecidableEq F] : cls (1 : F) = 1 := by
  simp only [cls, one_ne_zero, dite_false]
  rw [QuotientGroup.eq_one_iff]; exact ⟨1, by ext; simp⟩

/-- Membership of δ_e(P) in the finite set `{[s·d] : s = ±1, d ∣ |G|}`. -/
lemma delta_mem (W : WeierstrassCurve.Affine ℚ) (ha₁ : W.a₁ = 0) (ha₃ : W.a₃ = 0)
    (e e' e'' : ℤ) (he : (e : ℚ) ^ 3 + W.a₂ * e ^ 2 + W.a₄ * e + W.a₆ = 0)
    (hc : ∀ x y : ℚ, W.Equation x y → y ^ 2 = (x - e) * (x - e') * (x - e''))
    (hg : gE W e = (((e - e') * (e - e'') : ℤ) : ℚ)) (P : W.Point) :
    ∃ (d : ℕ) (s : ℤ), d ∣ ((e - e') * (e - e'')).natAbs ∧ (s = 1 ∨ s = -1) ∧
      delta W (e : ℚ) P = cls (((s * d : ℤ) : ℚ)) := by
  rcases P with _ | ⟨x, y, h⟩
  · exact ⟨1, 1, one_dvd _, Or.inl rfl, by simp [delta, cls_one]⟩
  by_cases hx : x = e
  · refine ⟨((e - e') * (e - e'')).natAbs, ((e - e') * (e - e'')).sign, dvd_rfl, ?_, ?_⟩
    · have hne : (e - e') * (e - e'') ≠ 0 := by
        intro h0; apply gE_ne_zero ha₁ ha₃ he (hx ▸ h); rw [hg, h0]; simp
      rcases lt_or_gt_of_ne hne with h1 | h1
      · exact Or.inr (Int.sign_eq_neg_one_of_neg h1)
      · exact Or.inl (Int.sign_eq_one_of_pos h1)
    · simp only [delta, dval, hx, ↓reduceIte, hg, Int.sign_mul_natAbs]
  · obtain ⟨d, s, hd, hs, hcls⟩ := image_class e e' e'' (hc x y h.1) hx
    exact ⟨d, s, hd, hs, by simp only [delta, dval, hx, ↓reduceIte]; exact hcls⟩

variable (e₁ e₂ e₃ : ℤ)

/-- The curve `y² = (x-e₁)(x-e₂)(x-e₃)` over ℚ. -/
def W2 : WeierstrassCurve.Affine ℚ :=
  (⟨0, -((e₁ : ℚ) + e₂ + e₃), 0, (e₁ : ℚ) * e₂ + e₁ * e₃ + e₂ * e₃, -((e₁ : ℚ) * e₂ * e₃)⟩ :
    WeierstrassCurve ℚ).toAffine

variable {e₁ e₂ e₃}

lemma W2_eq {x y : ℚ} (h : (W2 e₁ e₂ e₃).Equation x y) :
    y ^ 2 = (x - e₁) * (x - e₂) * (x - e₃) := by
  rw [equation_iff] at h; simp only [W2] at h; linear_combination h

theorem weakMW (h12 : e₁ ≠ e₂) (h13 : e₁ ≠ e₃) (h23 : e₂ ≠ e₃) :
    (AddMonoidHom.range (nsmulAddMonoidHom (α := (W2 e₁ e₂ e₃).Point) 2)).FiniteIndex := by
  set W := W2 e₁ e₂ e₃
  have ha₁ : W.a₁ = 0 := rfl
  have ha₃ : W.a₃ = 0 := rfl
  have ha₂ : W.a₂ = -((e₁ : ℚ) + e₂ + e₃) := rfl
  have ha₄ : W.a₄ = (e₁ : ℚ) * e₂ + e₁ * e₃ + e₂ * e₃ := rfl
  have ha₆ : W.a₆ = -((e₁ : ℚ) * e₂ * e₃) := rfl
  have he₁ : (e₁ : ℚ) ^ 3 + W.a₂ * e₁ ^ 2 + W.a₄ * e₁ + W.a₆ = 0 := by rw [ha₂, ha₄, ha₆]; ring
  have he₂ : (e₂ : ℚ) ^ 3 + W.a₂ * e₂ ^ 2 + W.a₄ * e₂ + W.a₆ = 0 := by rw [ha₂, ha₄, ha₆]; ring
  have q12 : (e₁ : ℚ) ≠ e₂ := by exact_mod_cast h12
  have q13 : (e₁ : ℚ) ≠ e₃ := by exact_mod_cast h13
  have q23 : (e₂ : ℚ) ≠ e₃ := by exact_mod_cast h23
  -- the additive descent map ψ = (δ₁, δ₂)
  let Φ := (deltaHom ha₁ ha₃ he₁).prod (deltaHom ha₁ ha₃ he₂)
  let ψ : W.Point →+ Additive (SqClass ℚ × SqClass ℚ) :=
    AddMonoidHom.mk' (fun P => Additive.ofMul (Φ (Multiplicative.ofAdd P)))
      (fun P Q => by simp only [ofAdd_add, map_mul]; rfl)
  -- finite range
  let S₁ : Set (SqClass ℚ) := (fun p : ℕ × ℤ => cls (((p.2 * p.1 : ℤ) : ℚ))) ''
    ((((e₁ - e₂) * (e₁ - e₃)).natAbs.divisors : Set ℕ) ×ˢ {1, -1})
  let S₂ : Set (SqClass ℚ) := (fun p : ℕ × ℤ => cls (((p.2 * p.1 : ℤ) : ℚ))) ''
    ((((e₂ - e₁) * (e₂ - e₃)).natAbs.divisors : Set ℕ) ×ˢ {1, -1})
  have hS₁ : S₁.Finite := ((Finset.finite_toSet _).prod (by simp)).image _
  have hS₂ : S₂.Finite := ((Finset.finite_toSet _).prod (by simp)).image _
  have hG₁ : ((e₁ - e₂) * (e₁ - e₃)).natAbs ≠ 0 := by
    simp [Int.natAbs_mul, sub_ne_zero.mpr h12, sub_ne_zero.mpr h13]
  have hG₂ : ((e₂ - e₁) * (e₂ - e₃)).natAbs ≠ 0 := by
    simp [Int.natAbs_mul, sub_ne_zero.mpr (Ne.symm h12), sub_ne_zero.mpr h23]
  have mem₁ : ∀ P : W.Point, delta W (e₁ : ℚ) P ∈ S₁ := fun P => by
    obtain ⟨d, s, hd, hs, h⟩ := delta_mem W ha₁ ha₃ e₁ e₂ e₃ he₁ (fun x y h => W2_eq h)
      (by simp only [gE, ha₂, ha₄]; push_cast; ring) P
    exact ⟨(d, s), ⟨by simpa [Nat.mem_divisors, hG₁] using hd, by simpa using hs⟩, h.symm⟩
  have mem₂ : ∀ P : W.Point, delta W (e₂ : ℚ) P ∈ S₂ := fun P => by
    obtain ⟨d, s, hd, hs, h⟩ := delta_mem W ha₁ ha₃ e₂ e₁ e₃ he₂
      (fun x y h => by rw [W2_eq h]; ring)
      (by simp only [gE, ha₂, ha₄]; push_cast; ring) P
    exact ⟨(d, s), ⟨by simpa [Nat.mem_divisors, hG₂] using hd, by simpa using hs⟩, h.symm⟩
  have hfin : (ψ.range : Set (Additive (SqClass ℚ × SqClass ℚ))).Finite := by
    refine ((hS₁.prod hS₂).image Additive.ofMul).subset ?_
    rintro _ ⟨P, rfl⟩
    exact ⟨(delta W (e₁ : ℚ) P, delta W (e₂ : ℚ) P), ⟨mem₁ P, mem₂ P⟩, rfl⟩
  haveI : Finite ψ.range := hfin.to_subtype
  -- kernel ⊆ 2E
  have hker : ψ.ker ≤ AddMonoidHom.range (nsmulAddMonoidHom (α := W.Point) 2) := by
    intro P hP
    have h := (AddMonoidHom.mem_ker).mp hP
    have h' : Φ (Multiplicative.ofAdd P) = 1 := h
    have h₁ : delta W (e₁ : ℚ) P = 1 := (Prod.ext_iff.mp h').1
    have h₂ : delta W (e₂ : ℚ) P = 1 := (Prod.ext_iff.mp h').2
    obtain ⟨Q, hQ⟩ := kernel_sub_two W (by norm_num) q12 q13 q23 ha₁ ha₃ ha₂ ha₄ ha₆ P h₁ h₂
    exact ⟨Q, by simpa using hQ⟩
  exact AddSubgroup.finiteIndex_of_le hker

theorem W2_isElliptic (h12 : e₁ ≠ e₂) (h13 : e₁ ≠ e₃) (h23 : e₂ ≠ e₃) :
    (W2 e₁ e₂ e₃).IsElliptic := by
  rw [isElliptic_iff, isUnit_iff_ne_zero]
  have q12 : (e₁ : ℚ) - e₂ ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast h12)
  have q13 : (e₁ : ℚ) - e₃ ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast h13)
  have q23 : (e₂ : ℚ) - e₃ ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast h23)
  have : (W2 e₁ e₂ e₃).Δ = 16 * ((e₁ - e₂) * (e₁ - e₃) * (e₂ - e₃)) ^ 2 := by
    simp only [W2, Δ, b₂, b₄, b₆, b₈, toAffine]; ring
  rw [this]; exact mul_ne_zero (by norm_num) (pow_ne_zero 2 (mul_ne_zero (mul_ne_zero q12 q13) q23))

/-- **MW-2T.** Mordell–Weil over ℚ for full rational 2-torsion: `E(ℚ)` is finitely generated. -/
theorem mordellWeil (h12 : e₁ ≠ e₂) (h13 : e₁ ≠ e₃) (h23 : e₂ ≠ e₃) :
    AddGroup.FG (W2 e₁ e₂ e₃).Point := by
  haveI := W2_isElliptic h12 h13 h23
  exact mordellWeil_of_weak (W2 e₁ e₂ e₃) (weakMW h12 h13 h23)

end BSD001

#print axioms BSD001.weakMW
#print axioms BSD001.mordellWeil
