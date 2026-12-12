import Mathlib

/-!
# SELMER-FIN: finiteness of `K⟮S, n⟯`

Mathlib (`Mathlib/RingTheory/DedekindDomain/SelmerGroup.lean`) defines the Selmer group
`K⟮S, n⟯` and lists its finiteness for global fields as a TODO. We prove: if the Dedekind
domain `R` has finite class group and finitely generated unit group, `S` is finite and
`n > 0`, then `K⟮S, n⟯` is finite. In particular this holds for rings of integers of number
fields (class number theorem + Dirichlet unit theorem, both in Mathlib).
-/

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum FractionalIdeal
open scoped nonZeroDivisors

namespace BSD001

variable {R : Type*} [CommRing R] [IsDedekindDomain R] {K : Type*} [Field K]
  [Algebra R K] [IsFractionRing R K]

/-- The `v`-adic valuation of `x ≠ 0` is minus the `v`-count of the principal ideal `(x)`. -/
theorem toAdd_valuationOfNeZero (v : HeightOneSpectrum R) (x : Kˣ) :
    Multiplicative.toAdd (v.valuationOfNeZero x) = - count K v (spanSingleton R⁰ (x : K)) := by
  classical
  set p := IsLocalization.sec R⁰ (x : K)
  have hspec : (x : K) * algebraMap R K (p.2 : R) = algebraMap R K p.1 :=
    IsLocalization.sec_spec R⁰ (x : K)
  have hs : algebraMap R K (p.2 : R) ≠ 0 :=
    IsLocalization.to_map_ne_zero_of_mem_nonZeroDivisors K le_rfl p.2.2
  have hx : spanSingleton R⁰ (x : K) ≠ 0 := by simp
  have hrep : spanSingleton R⁰ (x : K) =
      spanSingleton R⁰ ((algebraMap R K) (p.2 : R))⁻¹ * ↑(Ideal.span {p.1}) := by
    rw [coeIdeal_span_singleton, ← map_mul]
    congr 1
    rw [← hspec]; field_simp
  rw [count_well_defined K v hx hrep]
  simp [valuationOfNeZero, valuationOfNeZeroToFun, p]
  ring

/-- The `v`-adic valuation of `x` is trivial mod `n` iff `n` divides it. -/
theorem valMod_eq_one_iff (v : HeightOneSpectrum R) (n : ℕ) (x : Kˣ) :
    v.valuationOfNeZeroMod n (QuotientGroup.mk x : Kˣ ⧸ (powMonoidHom n : Kˣ →* Kˣ).range) = 1 ↔
      (n : ℤ) ∣ Multiplicative.toAdd (v.valuationOfNeZero x) := by
  erw [valuationOfNeZeroMod, MonoidHom.comp_apply, ← QuotientGroup.coe_mk',
    QuotientGroup.map_mk' (G := Kˣ) (N := MonoidHom.range (powMonoidHom n))]
  erw [MulEquiv.map_eq_one_iff, QuotientGroup.eq_one_iff]
  exact Int.mem_zmultiples_iff

/-- In a Dedekind domain, a nonzero fractional ideal all of whose `v`-counts are divisible by
`n` is an `n`-th power. -/
theorem exists_pow_eq_of_count_dvd {n : ℕ} {I : FractionalIdeal R⁰ K} (hI : I ≠ 0)
    (h : ∀ v : HeightOneSpectrum R, (n : ℤ) ∣ count K v I) :
    ∃ J : FractionalIdeal R⁰ K, J ≠ 0 ∧ J ^ n = I := by
  classical
  have hfin : ∀ᶠ v : HeightOneSpectrum R in Filter.cofinite, count K v I / n = 0 :=
    (finite_factors I).mono fun v hv => by rw [hv, Int.zero_ediv]
  let e : HeightOneSpectrum R →₀ ℤ :=
    Finsupp.mk hfin.toFinset (fun v => count K v I / n) (fun _ => hfin.mem_toFinset)
  let J : FractionalIdeal R⁰ K := e.prod (fun v k => (v.asIdeal : FractionalIdeal R⁰ K) ^ k)
  have hJ : J ≠ 0 := by
    show e.prod (fun v k => (v.asIdeal : FractionalIdeal R⁰ K) ^ k) ≠ 0
    rw [Finsupp.prod, Finset.prod_ne_zero_iff]
    exact fun v _ => zpow_ne_zero _ (coeIdeal_ne_zero.mpr v.ne_bot)
  have hcJ : ∀ v, count K v J = count K v I / n := fun v => count_finsuppProd K v e
  have hJn : J ^ n ≠ 0 := pow_ne_zero _ hJ
  refine ⟨J, hJ, ?_⟩
  rw [← finprod_heightOneSpectrum_factorization' K hJn,
    ← finprod_heightOneSpectrum_factorization' K hI]
  refine finprod_congr fun v => ?_
  rw [count_pow, hcJ, Int.mul_ediv_cancel' (h v)]

section Empty

variable (R K) (n : ℕ) [Fact (0 < n)]

local notation "Sel∅" => selmerGroup (R := R) (K := K) (S := (∅ : Set (HeightOneSpectrum R))) (n := n)

theorem count_dvd_of_mem (y : Sel∅) (v : HeightOneSpectrum R) :
    (n : ℤ) ∣ count K v (spanSingleton R⁰ ((Quotient.out (y : Kˣ ⧸ (powMonoidHom n : Kˣ →* Kˣ).range) : Kˣ) : K)) := by
  have h := y.2 v (Set.notMem_empty v)
  rw [← QuotientGroup.out_eq' (y : Kˣ ⧸ (powMonoidHom n : Kˣ →* Kˣ).range)] at h
  rw [valMod_eq_one_iff, toAdd_valuationOfNeZero] at h
  exact (dvd_neg).mp h

/-- An `n`-th root of the principal ideal of a representative of `y`. -/
noncomputable def rootIdeal (y : Sel∅) : (FractionalIdeal R⁰ K)ˣ :=
  have hI : spanSingleton R⁰ ((Quotient.out (y : Kˣ ⧸ (powMonoidHom n : Kˣ →* Kˣ).range) : Kˣ) : K) ≠ 0 := by simp
  Units.mk0 (Classical.choose (exists_pow_eq_of_count_dvd hI (count_dvd_of_mem R K n y)))
    (Classical.choose_spec (exists_pow_eq_of_count_dvd hI (count_dvd_of_mem R K n y))).1

theorem rootIdeal_pow (y : Sel∅) :
    ((rootIdeal R K n y : FractionalIdeal R⁰ K)) ^ n =
      spanSingleton R⁰ ((Quotient.out (y : Kˣ ⧸ (powMonoidHom n : Kˣ →* Kˣ).range) : Kˣ) : K) := by
  have hI : spanSingleton R⁰ ((Quotient.out (y : Kˣ ⧸ (powMonoidHom n : Kˣ →* Kˣ).range) : Kˣ) : K) ≠ 0 := by simp
  exact (Classical.choose_spec (exists_pow_eq_of_count_dvd hI (count_dvd_of_mem R K n y))).2

/-- The class of the `n`-th root ideal. -/
noncomputable def selClass (y : Sel∅) : ClassGroup R := ClassGroup.mk K (rootIdeal R K n y)

theorem mem_range_of_selClass_eq {y y' : Sel∅} (h : selClass R K n y = selClass R K n y') :
    y'⁻¹ * y ∈ (@selmerGroup.fromUnit R _ _ K _ _ _ n).range := by
  set x := (Quotient.out (y : Kˣ ⧸ (powMonoidHom n : Kˣ →* Kˣ).range) : Kˣ) with hx
  set x' := (Quotient.out (y' : Kˣ ⧸ (powMonoidHom n : Kˣ →* Kˣ).range) : Kˣ) with hx'
  have h1 : ClassGroup.mk K (rootIdeal R K n y * (rootIdeal R K n y')⁻¹) = 1 := by
    unfold selClass at h
    rw [map_mul, map_inv, h, mul_inv_cancel]
  rw [ClassGroup.mk_eq_one_iff] at h1
  obtain ⟨a, ha⟩ := h1.principal
  have hJ : (rootIdeal R K n y : FractionalIdeal R⁰ K) * (rootIdeal R K n y' : FractionalIdeal R⁰ K)⁻¹
      = spanSingleton R⁰ a := by
    apply coeToSubmodule_injective
    change (((rootIdeal R K n y : FractionalIdeal R⁰ K) * (rootIdeal R K n y' : FractionalIdeal R⁰ K)⁻¹
      : FractionalIdeal R⁰ K) : Submodule R K) = (spanSingleton R⁰ a : Submodule R K)
    rw [coe_spanSingleton, ← ha, Units.val_mul, Units.val_inv_eq_inv_val]
  have hpow : spanSingleton R⁰ ((x : K) * (x' : K)⁻¹) = spanSingleton R⁰ (a ^ n) := by
    rw [← spanSingleton_pow, ← hJ, mul_pow, inv_pow, rootIdeal_pow, rootIdeal_pow,
      spanSingleton_inv, ← map_mul]
  obtain ⟨u, hu⟩ := spanSingleton_eq_spanSingleton.mp hpow
  rw [Units.smul_def, Algebra.smul_def] at hu
  have hu0 : algebraMap R K (u : R) ≠ 0 :=
    (Units.map (algebraMap R K : R →* K) u).ne_zero
  have ha0 : a ≠ 0 := by
    rintro rfl
    rw [zero_pow (Fact.out : 0 < n).ne', mul_eq_zero] at hu
    rcases hu with hu | hu
    · exact hu0 hu
    · simp at hu
  refine ⟨u⁻¹, Subtype.ext ?_⟩
  change (QuotientGroup.mk (Units.map (algebraMap R K : R →* K) u⁻¹) : Kˣ ⧸ _) =
    (y' : Kˣ ⧸ (powMonoidHom n : Kˣ →* Kˣ).range)⁻¹ * (y : Kˣ ⧸ _)
  rw [← QuotientGroup.out_eq' (y : Kˣ ⧸ (powMonoidHom n : Kˣ →* Kˣ).range),
    ← QuotientGroup.out_eq' (y' : Kˣ ⧸ (powMonoidHom n : Kˣ →* Kˣ).range),
    ← QuotientGroup.mk_inv, ← QuotientGroup.mk_mul, QuotientGroup.eq]
  refine ⟨Units.mk0 a ha0, Units.ext ?_⟩
  simp only [powMonoidHom_apply, Units.val_pow_eq_pow_val, Units.val_mk0, Units.val_mul,
    Units.val_inv_eq_inv_val, Units.coe_map, MonoidHom.coe_ofClass, map_units_inv]
  rw [← hu, ← hx, ← hx']
  field_simp

omit [IsDedekindDomain R] in
/-- `Rˣ / (Rˣ)ⁿ` is finite when `Rˣ` is finitely generated. -/
theorem finite_units_mod [Monoid.FG Rˣ] :
    Finite (Rˣ ⧸ (powMonoidHom n : Rˣ →* Rˣ).range) := by
  have : Group.FG Rˣ := Group.fg_iff_monoid_fg.mpr inferInstance
  refine @CommGroup.finite_of_fg_isMulTorsion _ _
    (Group.fg_of_surjective (QuotientGroup.mk'_surjective _)) ?_
  intro q
  induction q using QuotientGroup.induction_on with
  | H g =>
    refine isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Fact.out, ?_⟩
    rw [← QuotientGroup.mk_pow, QuotientGroup.eq_one_iff]
    exact ⟨g, rfl⟩

/-- **SELMER-FIN (S = ∅).** -/
theorem finite_selmerGroup_empty [Finite (ClassGroup R)] [Monoid.FG Rˣ] : Finite Sel∅ := by
  set H := (@selmerGroup.fromUnit R _ _ K _ _ _ n).range
  have hH : Finite H := by
    have := finite_units_mod R n
    exact Finite.of_equiv _ ((QuotientGroup.quotientMulEquivOfEq
      (selmerGroup.fromUnit_ker (R := R) (K := K))).symm.trans
        (QuotientGroup.quotientKerEquivRange _)).toEquiv
  have hQ : Finite (Sel∅ ⧸ H) := by
    refine Finite.of_injective (fun q => selClass R K n (Quotient.out q)) ?_
    intro q q' hqq
    rw [← QuotientGroup.out_eq' q, ← QuotientGroup.out_eq' q', QuotientGroup.eq]
    exact mem_range_of_selClass_eq R K n hqq.symm
  exact (finite_iff_subgroup_quotient H).mpr ⟨hH, hQ⟩

end Empty

/-- **SELMER-FIN.** For a Dedekind domain with finite class group and finitely generated unit
group (e.g. the ring of integers of a number field), `K⟮S, n⟯` is finite for finite `S` and
`n > 0`. -/
theorem finite_selmerGroup [Finite (ClassGroup R)] [Monoid.FG Rˣ] {S : Set (HeightOneSpectrum R)}
    (hS : S.Finite) (n : ℕ) [Fact (0 < n)] :
    Finite (selmerGroup (R := R) (K := K) (S := S) (n := n)) := by
  have := finite_selmerGroup_empty R K n
  have : Finite S := hS.to_subtype
  have : NeZero n := ⟨(Fact.out : 0 < n).ne'⟩
  set φ := selmerGroup.valuation (R := R) (K := K) (S := S) (n := n)
  have hker : Finite φ.ker := by
    rw [selmerGroup.valuation_ker_eq]
    exact Finite.of_injective (fun z => (⟨z.1.1, z.2⟩ :
      selmerGroup (R := R) (K := K) (S := (∅ : Set (HeightOneSpectrum R))) (n := n)))
      fun a b hab => by
        have h2 := congrArg Subtype.val hab
        simp only at h2
        exact Subtype.ext (Subtype.ext h2)
  have hQ : Finite (_ ⧸ φ.ker) :=
    Finite.of_equiv _ (QuotientGroup.quotientKerEquivRange φ).toEquiv.symm
  exact (finite_iff_subgroup_quotient φ.ker).mpr ⟨hker, hQ⟩


/-- **SELMER-FIN for number fields** (class number theorem + Dirichlet unit theorem). -/
theorem finite_selmerGroup_numberField {F : Type*} [Field F] [NumberField F]
    {S : Set (HeightOneSpectrum (NumberField.RingOfIntegers F))} (hS : S.Finite) (n : ℕ)
    [Fact (0 < n)] :
    Finite (selmerGroup (R := NumberField.RingOfIntegers F) (K := F) (S := S) (n := n)) :=
  finite_selmerGroup (R := NumberField.RingOfIntegers F) (K := F) hS n

end BSD001
