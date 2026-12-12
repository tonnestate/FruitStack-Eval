import BSD001.CanonicalHeight

/-!
# REG-POS: the regulator of ℤ-independent points is positive

For an elliptic curve over a number field and points `P₁,…,P_r` that are linearly independent
over ℤ, the Gram matrix `⟨Pᵢ, Pⱼ⟩` of the Néron–Tate pairing is positive definite, so
`regulator P > 0`.

Proof (elementary, no Minkowski): the Gram form is `≥ 0` on ℤʳ (it is `ĥ`), hence on ℝʳ by
homogeneity, rounding and continuity. If `det = 0`, a kernel vector `v` gives integer vectors
`round(t v)` of bounded form value for all `t`, hence infinitely many distinct points of
bounded height, contradicting Northcott.
-/

open WeierstrassCurve WeierstrassCurve.Affine Matrix Filter Topology

namespace BSD001

variable {K : Type*} [Field K] [NumberField K] [DecidableEq K] {W : WeierstrassCurve.Affine K}
  [W.IsElliptic] {r : ℕ}

/-- The Gram matrix of the Néron–Tate pairing. -/
noncomputable def gram (P : Fin r → W.Point) : Matrix (Fin r) (Fin r) ℝ :=
  Matrix.of fun i j => ntPair (P i) (P j)

omit [W.IsElliptic] in
lemma gram_isHermitian (P : Fin r → W.Point) : (gram P).IsHermitian := by
  ext i j; simp [gram, ntPair_comm]

lemma canon_lincomb (P : Fin r → W.Point) (n : Fin r → ℤ) :
    canonHeight (∑ i, n i • P i) =
      (fun i => (n i : ℝ)) ⬝ᵥ (gram P *ᵥ fun i => (n i : ℝ)) := by
  rw [← ntPair_self]
  change ntBilin (∑ i, n i • P i) (∑ j, n j • P j) = _
  simp only [map_sum, map_zsmul, AddMonoidHom.finsetSum_apply, AddMonoidHom.coe_smul,
    Pi.smul_apply, zsmul_eq_mul, dotProduct, mulVec, gram, of_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  change (n i : ℝ) * ((n j : ℝ) * ntPair (P j) (P i)) = _
  rw [ntPair_comm]; ring

/-- Homogeneity of the Gram form. -/
lemma form_smul (G : Matrix (Fin r) (Fin r) ℝ) (c : ℝ) (y : Fin r → ℝ) :
    (c • y) ⬝ᵥ (G *ᵥ (c • y)) = c ^ 2 * (y ⬝ᵥ (G *ᵥ y)) := by
  rw [mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul, smul_eq_mul]; ring

lemma round_tendsto (x : ℝ) :
    Tendsto (fun k : ℕ => ((k : ℝ) + 1)⁻¹ * (round (((k : ℝ) + 1) * x) : ℝ)) atTop (𝓝 x) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  refine ⟨N, fun k hk => ?_⟩
  have hc : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have hk' : (N : ℝ) ≤ k := by exact_mod_cast hk
  rw [Real.dist_eq]
  have e : ((k : ℝ) + 1)⁻¹ * (round (((k : ℝ) + 1) * x) : ℝ) - x =
      ((k : ℝ) + 1)⁻¹ * ((round (((k : ℝ) + 1) * x) : ℝ) - ((k : ℝ) + 1) * x) := by
    field_simp
  rw [e, abs_mul, abs_inv, abs_of_pos hc, abs_sub_comm]
  have hr := abs_sub_round (((k : ℝ) + 1) * x)
  calc ((k : ℝ) + 1)⁻¹ * |((k : ℝ) + 1) * x - (round (((k : ℝ) + 1) * x) : ℝ)|
      ≤ ((k : ℝ) + 1)⁻¹ * (1 / 2) := by gcongr
    _ < ε := by
      rw [inv_mul_lt_iff₀ hc]
      have : 1 / ε < (k : ℝ) + 1 := by linarith
      rw [div_lt_iff₀ hε] at this
      nlinarith

/-- The Gram matrix is positive semidefinite. -/
theorem gram_posSemidef (P : Fin r → W.Point) : (gram P).PosSemidef := by
  rw [posSemidef_iff_dotProduct_mulVec]
  refine ⟨gram_isHermitian P, fun x => ?_⟩
  simp only [star_trivial]
  have hQc : Continuous fun y : Fin r → ℝ => y ⬝ᵥ (gram P *ᵥ y) :=
    continuous_id.dotProduct (continuous_const.matrix_mulVec continuous_id)
  have hlim : Tendsto (fun k : ℕ => ((k : ℝ) + 1)⁻¹ •
      (fun i => (round (((k : ℝ) + 1) * x i) : ℝ))) atTop (𝓝 x) :=
    tendsto_pi_nhds.mpr fun i => by simpa using round_tendsto (x i)
  refine ge_of_tendsto' ((hQc.tendsto x).comp hlim) fun k => ?_
  simp only [Function.comp_apply]
  rw [form_smul]
  have := canon_lincomb P (fun i => round (((k : ℝ) + 1) * x i))
  rw [← this]
  exact mul_nonneg (sq_nonneg _) (canon_nonneg _)

omit [W.IsElliptic] in
lemma vecMul_gram_eq_zero (P : Fin r → W.Point) {v : Fin r → ℝ} (hv : gram P *ᵥ v = 0) :
    v ᵥ* gram P = 0 := by
  funext j
  have := congrFun hv j
  simp only [mulVec, dotProduct, Pi.zero_apply] at this
  simp only [vecMul, dotProduct, Pi.zero_apply]
  rw [← this]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [gram, of_apply, ntPair_comm (P i) (P j)]; ring

lemma form_abs_le (G : Matrix (Fin r) (Fin r) ℝ) (w : Fin r → ℝ) (hw : ∀ i, |w i| ≤ 1) :
    w ⬝ᵥ (G *ᵥ w) ≤ ∑ i, ∑ j, |G i j| := by
  simp only [dotProduct, mulVec, Finset.mul_sum]
  refine (le_abs_self _).trans ((Finset.abs_sum_le_sum_abs _ _).trans
    (Finset.sum_le_sum fun i _ => (Finset.abs_sum_le_sum_abs _ _).trans
      (Finset.sum_le_sum fun j _ => ?_)))
  rw [abs_mul, abs_mul]
  have h1 := hw i
  have h2 := hw j
  have h3 := abs_nonneg (G i j)
  calc |w i| * (|G i j| * |w j|) ≤ 1 * (|G i j| * 1) := by gcongr
    _ = |G i j| := by ring

/-- **REG-POS.** The regulator of ℤ-linearly independent points is positive. -/
theorem regulator_pos (P : Fin r → W.Point) (hP : LinearIndependent ℤ P) : 0 < regulator P := by
  have hreg : regulator P = (gram P).det := rfl
  rw [hreg]
  refine lt_of_le_of_ne (gram_posSemidef P).det_nonneg (Ne.symm fun hdet => ?_)
  obtain ⟨v, hv0, hGv⟩ := exists_mulVec_eq_zero_iff.mpr hdet
  obtain ⟨i₀, hi₀⟩ : ∃ i, v i ≠ 0 := by
    by_contra h; push Not at h; exact hv0 (funext h)
  have hvpos : 0 < |v i₀| := abs_pos.mpr hi₀
  obtain ⟨K₀, hK₀⟩ := exists_nat_gt (1 / |v i₀|)
  have hK₀' : 1 < (K₀ : ℝ) * |v i₀| := by rwa [div_lt_iff₀ hvpos] at hK₀
  let n : ℕ → Fin r → ℤ := fun k i => round (((K₀ : ℝ) * k) * v i)
  let w : ℕ → Fin r → ℝ := fun k i => (n k i : ℝ) - ((K₀ : ℝ) * k) * v i
  have hw : ∀ k i, |w k i| ≤ 1 / 2 := fun k i => by
    simp only [w, n]; rw [abs_sub_comm]; exact abs_sub_round _
  let pt : ℕ → W.Point := fun k => ∑ i, n k i • P i
  set C := ∑ i, ∑ j, |gram P i j|
  have hbound : ∀ k, canonHeight (pt k) ≤ C := by
    intro k
    rw [canon_lincomb]
    have hn : (fun i => (n k i : ℝ)) = w k + ((K₀ : ℝ) * k) • v := by
      funext i; simp only [w, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [hn, mulVec_add, mulVec_smul, hGv, smul_zero, add_zero, add_dotProduct, smul_dotProduct,
      dotProduct_mulVec v, vecMul_gram_eq_zero P hGv, zero_dotProduct, smul_zero, add_zero]
    exact form_abs_le _ _ fun i => (hw k i).trans (by norm_num)
  obtain ⟨B, hB⟩ := canon_sub_naive_bounded (W := W)
  have hmem : ∀ k, pt k ∈ {Q : W.Point | Q.naiveHeight ≤ C + B} := fun k => by
    have := abs_le.mp (hB (pt k))
    show (pt k).naiveHeight ≤ C + B
    linarith [hbound k, this.1]
  obtain ⟨a, b, hab, he⟩ := (finite_naiveHeight_le W (C + B)).exists_lt_map_eq_of_forall_mem hmem
  have hzero : ∑ i, (n a i - n b i) • P i = 0 := by
    simp only [sub_smul, Finset.sum_sub_distrib]
    exact sub_eq_zero.mpr he
  have hni := Fintype.linearIndependent_iff.mp hP _ hzero i₀
  have heq : (n a i₀ : ℝ) = n b i₀ := by exact_mod_cast sub_eq_zero.mp hni
  have hwa := abs_le.mp (hw a i₀)
  have hwb := abs_le.mp (hw b i₀)
  have hba : (1 : ℝ) ≤ (b : ℝ) - a := by
    have : a + 1 ≤ b := hab
    have : ((a : ℝ) + 1) ≤ b := by exact_mod_cast this
    linarith
  -- (K₀ b - K₀ a) v = w a - w b, so its absolute value is ≤ 1
  have hkey : ((K₀ : ℝ) * b - K₀ * a) * v i₀ = w a i₀ - w b i₀ := by
    simp only [w]; rw [heq]; ring
  have habs : |((K₀ : ℝ) * b - K₀ * a) * v i₀| ≤ 1 := by
    rw [hkey]; exact abs_le.mpr ⟨by linarith, by linarith⟩
  rw [abs_mul, show (K₀ : ℝ) * b - K₀ * a = K₀ * (b - a) by ring,
    abs_of_nonneg (by positivity : (0:ℝ) ≤ K₀ * (b - a))] at habs
  have : (K₀ : ℝ) * |v i₀| ≤ K₀ * (b - a) * |v i₀| := by
    have hK : (0 : ℝ) ≤ K₀ := by positivity
    nlinarith
  linarith

end BSD001
