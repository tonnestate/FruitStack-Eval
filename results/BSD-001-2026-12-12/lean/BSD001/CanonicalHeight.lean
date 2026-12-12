import Mathlib

/-!
# CANON-HT: the Néron–Tate canonical height (Tate's limit construction)

For an elliptic curve `W` over a number field `K`, with naive height `h`:
`ĥ(P) = lim h(2ⁿP)/4ⁿ` exists, `|ĥ - h|` is bounded, `ĥ(2P) = 4ĥ(P)`, `ĥ ≥ 0`, and `ĥ`
satisfies the exact parallelogram law. Inputs from Mathlib: `approx_parallelogram_law`
(M. Stoll) and nonnegativity of the logarithmic height.
Prior art (unmerged): mathlib4 PR #25986.
-/

open WeierstrassCurve WeierstrassCurve.Affine Filter Topology

namespace BSD001

variable {K : Type*} [Field K] [NumberField K] [DecidableEq K] {W : WeierstrassCurve.Affine K}
  [W.IsElliptic]

omit [DecidableEq K] [W.IsElliptic] in
lemma nh_nonneg (P : W.Point) : 0 ≤ P.naiveHeight := by
  rw [Point.naiveHeight_eq_logHeight]; exact Height.logHeight_nonneg _

variable (W) in
lemma dbl_bound : ∃ C, 0 ≤ C ∧ ∀ P : W.Point, |(2 • P).naiveHeight - 4 * P.naiveHeight| ≤ C := by
  obtain ⟨C, hC⟩ := approx_parallelogram_law W
  have hC0 : 0 ≤ C := (abs_nonneg _).trans (hC 0 0)
  refine ⟨C + |(0 : W.Point).naiveHeight|, by positivity, fun P => ?_⟩
  have h1 := abs_le.mp (hC P P)
  rw [sub_self] at h1
  rw [two_nsmul]
  have h2 := neg_abs_le ((0 : W.Point).naiveHeight)
  have h3 := le_abs_self ((0 : W.Point).naiveHeight)
  exact abs_le.mpr ⟨by linarith [h1.1], by linarith [h1.2]⟩

/-- `h(2ⁿP)/4ⁿ`. -/
noncomputable def hseq (P : W.Point) (n : ℕ) : ℝ := ((2 ^ n) • P).naiveHeight / 4 ^ n

omit [W.IsElliptic] in
lemma hseq_succ (P : W.Point) (n : ℕ) :
    hseq P (n + 1) - hseq P n =
      ((2 • ((2 ^ n) • P)).naiveHeight - 4 * ((2 ^ n) • P).naiveHeight) / 4 ^ (n + 1) := by
  simp only [hseq]
  rw [← mul_nsmul', ← pow_succ']
  field_simp
  ring

omit [W.IsElliptic] in
lemma hseq_dist {C : ℝ} (hC : ∀ P : W.Point, |(2 • P).naiveHeight - 4 * P.naiveHeight| ≤ C)
    (P : W.Point) (n : ℕ) : dist (hseq P n) (hseq P (n + 1)) ≤ C / 4 * (1 / 4) ^ n := by
  rw [Real.dist_eq, abs_sub_comm, hseq_succ, abs_div, abs_of_pos (by positivity : (0:ℝ) < 4 ^ (n+1))]
  calc _ ≤ C / 4 ^ (n + 1) := by gcongr; exact hC _
    _ = C / 4 * (1 / 4) ^ n := by rw [pow_succ, one_div, inv_pow]; field_simp

variable (W) in
lemma hseq_cauchy (P : W.Point) : CauchySeq (hseq P) := by
  obtain ⟨C, -, hC⟩ := dbl_bound W
  exact cauchySeq_of_le_geometric (1 / 4) (C / 4) (by norm_num) (hseq_dist hC P)

/-- The **Néron–Tate canonical height** `ĥ(P) = lim h(2ⁿP)/4ⁿ`. -/
noncomputable def canonHeight (P : W.Point) : ℝ := limUnder atTop (hseq P)

lemma tendsto_canon (P : W.Point) : Tendsto (hseq P) atTop (𝓝 (canonHeight P)) :=
  (hseq_cauchy W P).tendsto_limUnder

/-- `ĥ - h` is bounded. -/
theorem canon_sub_naive_bounded : ∃ B, ∀ P : W.Point, |canonHeight P - P.naiveHeight| ≤ B := by
  obtain ⟨C, -, hC⟩ := dbl_bound W
  refine ⟨C / 4 / (1 - 1 / 4), fun P => ?_⟩
  have := dist_le_of_le_geometric_of_tendsto₀ (1 / 4) (C / 4) (by norm_num) (hseq_dist hC P)
    (tendsto_canon P)
  rw [Real.dist_eq, abs_sub_comm] at this
  simpa [hseq] using this

theorem canon_nonneg (P : W.Point) : 0 ≤ canonHeight P :=
  ge_of_tendsto' (tendsto_canon P) fun n => div_nonneg (nh_nonneg _) (by positivity)

/-- `ĥ(2P) = 4 ĥ(P)`. -/
theorem canon_two (P : W.Point) : canonHeight (2 • P) = 4 * canonHeight P := by
  have h1 : Tendsto (fun n => 4 * hseq P (n + 1)) atTop (𝓝 (4 * canonHeight P)) :=
    ((tendsto_canon P).comp (tendsto_add_atTop_nat 1)).const_mul 4
  have h2 : (fun n => 4 * hseq P (n + 1)) = hseq (2 • P) := by
    funext n
    simp only [hseq]
    rw [← mul_nsmul', ← pow_succ]
    field_simp
    ring
  rw [h2] at h1
  exact tendsto_nhds_unique (tendsto_canon _) h1

/-- The **exact parallelogram law** for `ĥ`. -/
theorem canon_parallelogram (P Q : W.Point) :
    canonHeight (P + Q) + canonHeight (P - Q) = 2 * (canonHeight P + canonHeight Q) := by
  obtain ⟨C, hC⟩ := approx_parallelogram_law W
  set f : ℕ → ℝ := fun n =>
    hseq (P + Q) n + hseq (P - Q) n - 2 * (hseq P n + hseq Q n)
  have hf : Tendsto f atTop (𝓝 (canonHeight (P + Q) + canonHeight (P - Q) -
      2 * (canonHeight P + canonHeight Q))) :=
    ((tendsto_canon _).add (tendsto_canon _)).sub
      (((tendsto_canon _).add (tendsto_canon _)).const_mul 2)
  have hb : ∀ n, |f n| ≤ C * (1 / 4) ^ n := by
    intro n
    have e : f n = ((2 ^ n • P + 2 ^ n • Q).naiveHeight + (2 ^ n • P - 2 ^ n • Q).naiveHeight -
        2 * ((2 ^ n • P).naiveHeight + (2 ^ n • Q).naiveHeight)) / 4 ^ n := by
      simp only [f, hseq, smul_add, smul_sub]; field_simp
    rw [e, abs_div, abs_of_pos (by positivity : (0:ℝ) < 4 ^ n), div_eq_mul_inv, one_div, inv_pow]
    exact mul_le_mul_of_nonneg_right (hC _ _) (by positivity)
  have h0 : Tendsto f atTop (𝓝 0) := by
    refine squeeze_zero_norm hb ?_
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ) ≤ 1 / 4)
      (by norm_num)).const_mul C
  have := tendsto_nhds_unique hf h0
  linarith

theorem canon_zero : canonHeight (0 : W.Point) = 0 := by
  have := canon_parallelogram (0 : W.Point) 0
  simp only [add_zero, sub_self] at this; linarith

theorem canon_neg (P : W.Point) : canonHeight (-P) = canonHeight P := by
  have := canon_parallelogram (0 : W.Point) P
  rw [zero_add, zero_sub, canon_zero] at this; linarith

/-- Fréchet's identity: `ĥ` is a quadratic function. -/
theorem canon_frechet (x y z : W.Point) :
    canonHeight (x + y + z) = canonHeight (x + y) + canonHeight (y + z) + canonHeight (x + z)
      - canonHeight x - canonHeight y - canonHeight z := by
  have I1 := canon_parallelogram (x + y + z) x
  have I2 := canon_parallelogram (x + y + z) y
  have I3 := canon_parallelogram (x + y) (x + z)
  have I4 := canon_parallelogram (x + y) (x - z)
  have I5 := canon_parallelogram (x + y) (y + z)
  have I6 := canon_parallelogram (x + y) z
  have I7 := canon_parallelogram (x + y - z) x
  rw [show x + y + z + x = 2 • x + y + z by abel, show x + y + z - x = y + z by abel] at I1
  rw [show x + y + z + y = x + 2 • y + z by abel, show x + y + z - y = x + z by abel] at I2
  rw [show x + y + (x + z) = 2 • x + y + z by abel, show x + y - (x + z) = y - z by abel] at I3
  rw [show x + y + (x - z) = 2 • x + y - z by abel, show x + y - (x - z) = y + z by abel] at I4
  rw [show x + y + (y + z) = x + 2 • y + z by abel, show x + y - (y + z) = x - z by abel] at I5
  rw [show x + y - z + x = 2 • x + y - z by abel, show x + y - z - x = y - z by abel] at I7
  linear_combination (-1/4 : ℝ) * I1 + (-1/2 : ℝ) * I2 + (1/4 : ℝ) * I3 + (1/4 : ℝ) * I4 +
    (1/2 : ℝ) * I5 + (-1/2 : ℝ) * I6 + (-1/4 : ℝ) * I7

/-- The Néron–Tate pairing `⟨P, Q⟩ = (ĥ(P+Q) - ĥ(P) - ĥ(Q)) / 2`. -/
noncomputable def ntPair (P Q : W.Point) : ℝ :=
  (canonHeight (P + Q) - canonHeight P - canonHeight Q) / 2

theorem ntPair_add_left (P P' Q : W.Point) : ntPair (P + P') Q = ntPair P Q + ntPair P' Q := by
  simp only [ntPair]
  have := canon_frechet P P' Q
  linarith

omit [W.IsElliptic] in
theorem ntPair_comm (P Q : W.Point) : ntPair P Q = ntPair Q P := by
  simp only [ntPair, add_comm P Q]; ring

theorem ntPair_self (P : W.Point) : ntPair P P = canonHeight P := by
  simp only [ntPair, ← two_nsmul, canon_two]; ring

/-- The Néron–Tate pairing as a ℤ-bilinear map. -/
noncomputable def ntBilin : W.Point →+ W.Point →+ ℝ :=
  AddMonoidHom.mk' (fun P => AddMonoidHom.mk' (ntPair P) fun Q Q' => by
      rw [ntPair_comm, ntPair_add_left, ntPair_comm, ntPair_comm Q' P])
    fun P P' => by ext Q; simp [ntPair_add_left]

/-- The **regulator** of a family of points: `det ⟨Pᵢ, Pⱼ⟩`. -/
noncomputable def regulator {r : ℕ} (P : Fin r → W.Point) : ℝ :=
  (Matrix.of fun i j => ntPair (P i) (P j)).det

/-- `ĥ(nP) = n² ĥ(P)`. -/
theorem canon_nsmul (P : W.Point) (n : ℕ) : canonHeight (n • P) = (n : ℝ) ^ 2 * canonHeight P := by
  have key : ∀ n : ℕ, canonHeight (n • P) = (n : ℝ) ^ 2 * canonHeight P ∧
      canonHeight ((n + 1) • P) = ((n : ℝ) + 1) ^ 2 * canonHeight P := by
    intro n
    induction n with
    | zero => simp [canon_zero]
    | succ n ih =>
      refine ⟨by rw [ih.2]; push_cast; ring, ?_⟩
      have hp := canon_parallelogram ((n + 1) • P) P
      rw [← succ_nsmul, show (n + 1) • P - P = n • P by rw [succ_nsmul, add_sub_cancel_right],
        ih.1, ih.2] at hp
      push_cast
      linarith
  exact (key n).1

/-- **ĥ(P) = 0 iff P is torsion** (Northcott). -/
theorem canon_eq_zero_iff (P : W.Point) : canonHeight P = 0 ↔ IsOfFinAddOrder P := by
  constructor
  · intro h0
    obtain ⟨B, hB⟩ := canon_sub_naive_bounded (W := W)
    have hmem : ∀ n : ℕ, n • P ∈ {Q : W.Point | Q.naiveHeight ≤ B} := by
      intro n
      have := abs_le.mp (hB (n • P))
      rw [canon_nsmul, h0, mul_zero] at this
      show (n • P).naiveHeight ≤ B
      linarith [this.1]
    obtain ⟨a, b, hab, he⟩ := (finite_naiveHeight_le W B).exists_lt_map_eq_of_forall_mem hmem
    refine isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨b - a, by omega, ?_⟩
    have : a • P + (b - a) • P = a • P + 0 := by
      rw [← add_nsmul, Nat.add_sub_cancel' hab.le, add_zero]; exact he.symm
    exact add_left_cancel this
  · intro h
    obtain ⟨n, hn, hnP⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp h
    have := canon_nsmul P n
    rw [hnP, canon_zero] at this
    have hn' : ((n : ℝ)) ^ 2 ≠ 0 := by positivity
    exact (mul_eq_zero.mp this.symm).resolve_left hn'

end BSD001
