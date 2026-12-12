import BSD001.SelmerFinite
import BSD001.Kernel
import BSD001.MordellWeilQ

/-!
# WEAK-MW-NF: weak Mordell–Weil over number fields, full 2-torsion

For a number field `M` and `y² = (x-e₁)(x-e₂)(x-e₃)` with distinct `eᵢ ∈ M`, the image of each
descent map `δ_{eᵢ}` lies in the Selmer group `M⟮S,2⟯` for an explicit finite set `S` of primes,
which is finite by SELMER-FIN. Together with KERNEL this gives `[E(M) : 2E(M)] < ∞`.
-/

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum FractionalIdeal NumberField
open WeierstrassCurve WeierstrassCurve.Affine
open scoped nonZeroDivisors

namespace BSD001

variable {M : Type*} [Field M] [NumberField M]

local notation "w" v => (HeightOneSpectrum.valuation M (v : HeightOneSpectrum (𝓞 M)))

/-- Local parity: away from bad primes, `v(x - e₁)` is even. -/
theorem sq_val (v : HeightOneSpectrum (𝓞 M)) {x y e₁ e₂ e₃ : M}
    (hy : y ^ 2 = (x - e₁) * (x - e₂) * (x - e₃))
    (h₁ : (w v) e₁ ≤ 1) (h₂ : (w v) e₂ ≤ 1) (h₃ : (w v) e₃ ≤ 1)
    (h12 : (w v) (e₁ - e₂) = 1) (h13 : (w v) (e₁ - e₃) = 1) :
    ∃ c, (w v) (x - e₁) = c ^ 2 := by
  set u := (w v)
  have hyv : u y ^ 2 = u (x - e₁) * u (x - e₂) * u (x - e₃) := by
    rw [← map_pow, hy, map_mul, map_mul]
  by_cases hx : 1 < u x
  · have hx0 : u x ≠ 0 := ne_of_gt (lt_trans zero_lt_one hx)
    have k : ∀ e, u e ≤ 1 → u (x - e) = u x := fun e he =>
      Valuation.map_sub_eq_of_lt_left _ (lt_of_le_of_lt he hx)
    rw [k _ h₁, k _ h₂, k _ h₃] at hyv
    refine ⟨u y / u x, ?_⟩
    rw [k _ h₁, div_pow, hyv]
    field_simp
  · push Not at hx
    have le : ∀ e, u e ≤ 1 → u (x - e) ≤ 1 := fun e he =>
      (Valuation.map_sub _ _ _).trans (max_le hx he)
    rcases lt_or_eq_of_le (le _ h₁) with hlt | heq
    · have k : ∀ e, u (e₁ - e) = 1 → u (x - e) = 1 := fun e he => by
        have : x - e = (x - e₁) + (e₁ - e) := by ring
        rw [this, Valuation.map_add_eq_of_lt_right _ (he ▸ hlt), he]
      rw [k _ h12, k _ h13, mul_one, mul_one] at hyv
      exact ⟨u y, hyv.symm⟩
    · exact ⟨1, by rw [heq, one_pow]⟩

/-- If the valuation of `a ≠ 0` is a square, its `v`-adic valuation is trivial mod 2. -/
theorem valMod_two_of_sq (v : HeightOneSpectrum (𝓞 M)) {a : M} (ha : a ≠ 0)
    (h : ∃ c, (w v) a = c ^ 2) :
    v.valuationOfNeZeroMod 2 (QuotientGroup.mk (Units.mk0 a ha) :
      Mˣ ⧸ (powMonoidHom 2 : Mˣ →* Mˣ).range) = 1 := by
  obtain ⟨c, hc⟩ := h
  rw [valMod_eq_one_iff]
  have hval := v.valuationOfNeZero_eq (K := M) (Units.mk0 a ha)
  rw [Units.val_mk0, hc] at hval
  have hc0 : c ≠ 0 := by
    rintro rfl; rw [zero_pow two_ne_zero] at hval; exact WithZero.coe_ne_zero hval
  obtain ⟨m, rfl⟩ := WithZero.ne_zero_iff_exists.mp hc0
  rw [← WithZero.coe_pow, WithZero.coe_inj] at hval
  rw [hval, toAdd_pow]
  exact ⟨Multiplicative.toAdd m, by push_cast; ring⟩

/-- The primes where `a ≠ 0` is not a `v`-unit form a finite set. -/
theorem finite_bad (a : M) :
    {v : HeightOneSpectrum (𝓞 M) | a ≠ 0 ∧ (w v) a ≠ 1}.Finite := by
  by_cases ha : a = 0
  · simp [ha]
  refine (Filter.eventually_cofinite.mp
    (finite_factors (K := M) (spanSingleton (𝓞 M)⁰ a))).subset ?_
  rintro v ⟨-, hv⟩ hc
  apply hv
  have h1 := toAdd_valuationOfNeZero (K := M) v (Units.mk0 a ha)
  rw [Units.val_mk0, hc, neg_zero] at h1
  have h2 := v.valuationOfNeZero_eq (K := M) (Units.mk0 a ha)
  rw [Units.val_mk0] at h2
  rw [← h2, show v.valuationOfNeZero (Units.mk0 a ha) = 1 from h1, WithZero.coe_one]

section descent

variable [DecidableEq M]

variable (M) in
/-- `M⟮S,2⟯` as a set of square classes. -/
abbrev SelSet (S : Set (HeightOneSpectrum (𝓞 M))) : Set (Mˣ ⧸ (powMonoidHom 2 : Mˣ →* Mˣ).range) :=
  (selmerGroup (R := 𝓞 M) (K := M) (S := S) (n := 2) : Set _)

theorem cls_mem_sel {S : Set (HeightOneSpectrum (𝓞 M))} {a : M} (ha : a ≠ 0)
    (h : ∀ v ∉ S, ∃ c, (w v) a = c ^ 2) : cls a ∈ SelSet M S := by
  have : cls a = QuotientGroup.mk (Units.mk0 a ha) := by simp [cls, ha]
  rw [this]
  exact fun v hv => valMod_two_of_sq v ha (h v hv)

/-- The descent map `δ_e` lands in `M⟮S,2⟯`. -/
theorem delta_mem_sel (W : WeierstrassCurve.Affine M) {e e' e'' : M}
    (hc : ∀ x y : M, W.Equation x y → y ^ 2 = (x - e) * (x - e') * (x - e''))
    (hg : gE W e = (e - e') * (e - e'')) (hne : (e - e') * (e - e'') ≠ 0)
    {S : Set (HeightOneSpectrum (𝓞 M))}
    (hS : ∀ v ∉ S, (w v) e ≤ 1 ∧ (w v) e' ≤ 1 ∧ (w v) e'' ≤ 1 ∧ (w v) (e - e') = 1 ∧
      (w v) (e - e'') = 1) (P : W.Point) :
    delta W e P ∈ SelSet M S := by
  rcases P with _ | ⟨x, y, h⟩
  · exact (selmerGroup (R := 𝓞 M) (K := M) (S := S) (n := 2)).one_mem
  by_cases hx : x = e
  · simp only [delta, dval, hx, ↓reduceIte, hg]
    refine cls_mem_sel hne fun v hv => ⟨1, ?_⟩
    obtain ⟨-, -, -, h1, h2⟩ := hS v hv
    rw [map_mul, h1, h2, one_pow, mul_one]
  · simp only [delta, dval, hx, ↓reduceIte]
    refine cls_mem_sel (sub_ne_zero.mpr hx) fun v hv => ?_
    obtain ⟨h1, h2, h3, h12, h13⟩ := hS v hv
    exact sq_val v (hc x y h.1) h1 h2 h3 h12 h13

/-- **WEAK-MW-NF.** Weak Mordell–Weil over a number field, full 2-torsion. -/
theorem weakMW_nf (W : WeierstrassCurve.Affine M) {e₁ e₂ e₃ : M}
    (h12 : e₁ ≠ e₂) (h13 : e₁ ≠ e₃) (h23 : e₂ ≠ e₃)
    (ha₁ : W.a₁ = 0) (ha₃ : W.a₃ = 0) (ha₂ : W.a₂ = -(e₁ + e₂ + e₃))
    (ha₄ : W.a₄ = e₁ * e₂ + e₁ * e₃ + e₂ * e₃) (ha₆ : W.a₆ = -(e₁ * e₂ * e₃)) :
    (AddMonoidHom.range (nsmulAddMonoidHom (α := W.Point) 2)).FiniteIndex := by
  have he₁ : e₁ ^ 3 + W.a₂ * e₁ ^ 2 + W.a₄ * e₁ + W.a₆ = 0 := by rw [ha₂, ha₄, ha₆]; ring
  have he₂ : e₂ ^ 3 + W.a₂ * e₂ ^ 2 + W.a₄ * e₂ + W.a₆ = 0 := by rw [ha₂, ha₄, ha₆]; ring
  have hc : ∀ x y : M, W.Equation x y → y ^ 2 = (x - e₁) * (x - e₂) * (x - e₃) := by
    intro x y h; rw [(eqn_iff' ha₁ ha₃ he₁).mp h, ha₂, ha₄, ha₆]; ring
  have d12 := sub_ne_zero.mpr h12
  have d13 := sub_ne_zero.mpr h13
  have d23 := sub_ne_zero.mpr h23
  -- bad primes
  let bad : M → Set (HeightOneSpectrum (𝓞 M)) := fun a => {v | a ≠ 0 ∧ (w v) a ≠ 1}
  let S := bad e₁ ∪ bad e₂ ∪ bad e₃ ∪ bad (e₁ - e₂) ∪ bad (e₁ - e₃) ∪ bad (e₂ - e₃)
  have hSfin : S.Finite := by
    simp only [S]
    exact ((((((finite_bad _).union (finite_bad _)).union (finite_bad _)).union
      (finite_bad _)).union (finite_bad _)).union (finite_bad _))
  have le1 : ∀ v ∉ S, ∀ a ∈ [e₁, e₂, e₃], (w v) a ≤ 1 := by
    intro v hv a ha
    have hb : v ∉ bad a := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
      rcases ha with rfl | rfl | rfl <;> (intro h; apply hv; simp only [S, Set.mem_union]; tauto)
    by_cases a0 : a = 0
    · rw [a0, map_zero]; exact _root_.zero_le
    · exact le_of_eq (not_not.mp fun h => hb ⟨a0, h⟩)
  have eq1 : ∀ v ∉ S, ∀ a ∈ [e₁ - e₂, e₁ - e₃, e₂ - e₃], a ≠ 0 → (w v) a = 1 := by
    intro v hv a ha a0
    have hb : v ∉ bad a := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
      rcases ha with rfl | rfl | rfl <;> (intro h; apply hv; simp only [S, Set.mem_union]; tauto)
    exact not_not.mp fun h => hb ⟨a0, h⟩
  have hS₁ : ∀ v ∉ S, (w v) e₁ ≤ 1 ∧ (w v) e₂ ≤ 1 ∧ (w v) e₃ ≤ 1 ∧ (w v) (e₁ - e₂) = 1 ∧
      (w v) (e₁ - e₃) = 1 := fun v hv =>
    ⟨le1 v hv _ (by simp), le1 v hv _ (by simp), le1 v hv _ (by simp),
      eq1 v hv _ (by simp) d12, eq1 v hv _ (by simp) d13⟩
  have hS₂ : ∀ v ∉ S, (w v) e₂ ≤ 1 ∧ (w v) e₁ ≤ 1 ∧ (w v) e₃ ≤ 1 ∧ (w v) (e₂ - e₁) = 1 ∧
      (w v) (e₂ - e₃) = 1 := fun v hv =>
    ⟨le1 v hv _ (by simp), le1 v hv _ (by simp), le1 v hv _ (by simp),
      by rw [Valuation.map_sub_swap]; exact eq1 v hv _ (by simp) d12, eq1 v hv _ (by simp) d23⟩
  have : Fact (0 < 2) := ⟨two_pos⟩
  have hfinSel : (SelSet M S).Finite :=
    Set.finite_coe_iff.mp (finite_selmerGroup_numberField (F := M) hSfin 2)
  have mem₁ : ∀ P : W.Point, delta W e₁ P ∈ SelSet M S := delta_mem_sel W hc
    (by simp only [gE, ha₂, ha₄]; ring) (mul_ne_zero d12 d13) hS₁
  have mem₂ : ∀ P : W.Point, delta W e₂ P ∈ SelSet M S := delta_mem_sel W
    (fun x y h => by rw [hc x y h]; ring) (by simp only [gE, ha₂, ha₄]; ring)
    (mul_ne_zero (sub_ne_zero.mpr (Ne.symm h12)) d23) hS₂
  -- the additive descent map ψ = (δ₁, δ₂)
  let Φ := (deltaHom ha₁ ha₃ he₁).prod (deltaHom ha₁ ha₃ he₂)
  let ψ : W.Point →+ Additive (SqClass M × SqClass M) :=
    AddMonoidHom.mk' (fun P => Additive.ofMul (Φ (Multiplicative.ofAdd P)))
      (fun P Q => by simp only [ofAdd_add, map_mul]; rfl)
  have hfin : ((AddMonoidHom.range (G := W.Point) (N := Additive (SqClass M × SqClass M)) ψ : AddSubgroup (Additive (SqClass M × SqClass M))) : Set (Additive (SqClass M × SqClass M))).Finite := by
    refine ((hfinSel.prod hfinSel).image Additive.ofMul).subset ?_
    rintro _ ⟨P, rfl⟩
    exact ⟨(delta W e₁ P, delta W e₂ P), ⟨mem₁ P, mem₂ P⟩, rfl⟩
  have : Finite (AddMonoidHom.range (G := W.Point) (N := Additive (SqClass M × SqClass M)) ψ) :=
    hfin.to_subtype
  have hker : ψ.ker ≤ AddMonoidHom.range (nsmulAddMonoidHom (α := W.Point) 2) := by
    intro P hP
    have h := (AddMonoidHom.mem_ker).mp hP
    have h' : Φ (Multiplicative.ofAdd P) = 1 := h
    obtain ⟨Q, hQ⟩ := kernel_sub_two W two_ne_zero h12 h13 h23 ha₁ ha₃ ha₂ ha₄ ha₆ P
      (Prod.ext_iff.mp h').1 (Prod.ext_iff.mp h').2
    exact ⟨Q, by simpa using hQ⟩
  exact AddSubgroup.finiteIndex_of_le hker

omit [DecidableEq M] in
theorem isElliptic_of_roots (W : WeierstrassCurve.Affine M) {e₁ e₂ e₃ : M}
    (h12 : e₁ ≠ e₂) (h13 : e₁ ≠ e₃) (h23 : e₂ ≠ e₃)
    (ha₁ : W.a₁ = 0) (ha₃ : W.a₃ = 0) (ha₂ : W.a₂ = -(e₁ + e₂ + e₃))
    (ha₄ : W.a₄ = e₁ * e₂ + e₁ * e₃ + e₂ * e₃) (ha₆ : W.a₆ = -(e₁ * e₂ * e₃)) :
    W.IsElliptic := by
  rw [isElliptic_iff, isUnit_iff_ne_zero]
  have : W.Δ = 16 * ((e₁ - e₂) * (e₁ - e₃) * (e₂ - e₃)) ^ 2 := by
    simp only [Δ, b₂, b₄, b₆, b₈, ha₁, ha₂, ha₃, ha₄, ha₆]; ring
  rw [this]
  exact mul_ne_zero (by norm_num) (pow_ne_zero 2 (mul_ne_zero (mul_ne_zero
    (sub_ne_zero.mpr h12) (sub_ne_zero.mpr h13)) (sub_ne_zero.mpr h23)))

/-- **MW-NF-2T.** Mordell–Weil over a number field for curves with full 2-torsion. -/
theorem mordellWeil_nf (W : WeierstrassCurve.Affine M) {e₁ e₂ e₃ : M}
    (h12 : e₁ ≠ e₂) (h13 : e₁ ≠ e₃) (h23 : e₂ ≠ e₃)
    (ha₁ : W.a₁ = 0) (ha₃ : W.a₃ = 0) (ha₂ : W.a₂ = -(e₁ + e₂ + e₃))
    (ha₄ : W.a₄ = e₁ * e₂ + e₁ * e₃ + e₂ * e₃) (ha₆ : W.a₆ = -(e₁ * e₂ * e₃)) :
    AddGroup.FG W.Point := by
  have := isElliptic_of_roots W h12 h13 h23 ha₁ ha₃ ha₂ ha₄ ha₆
  exact mordellWeil_of_weak W (weakMW_nf W h12 h13 h23 ha₁ ha₃ ha₂ ha₄ ha₆)

end descent

end BSD001
