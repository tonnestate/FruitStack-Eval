/-
T363 §21.6 (Claude, 2026-12-05): H-21 bounded-rank linearization via extension fields (owner route).
  pencil      : det-polynomial of the bordered (r+1)-minor has a nonzero value (|F| > r+2)
  block_iso   : rank(B+tC) <= rank B for all t  ==>  C vanishes on ker B x ker B (normal form coords)
  iso         : the same for arbitrary B, C (via Mathlib exists_rank_normal_form)
  rank_map_le : rank does not grow under field extension; rank_sum_le, rank_smul_le
  h21, h21_gf : common totally isotropic subspace of codimension <= 2 k s^2 when 2ks+2 < 2^s
-/
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Polynomial
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Matrix.ColumnRowPartitioned
import Mathlib.FieldTheory.Finite.GaloisField
import Mathlib.Tactic.Ring

open Matrix Polynomial

namespace H21
variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

lemma pencil {m : Type*} [Fintype m] [DecidableEq m] (A : Matrix m m F) (B1 : Matrix m Unit F)
    (C1 : Matrix Unit m F) (d : F) (hd : d ≠ 0) (hcard : Fintype.card m + 2 < Fintype.card F) :
    ∃ t : F, (fromBlocks (1 + t • A) (t • B1) (t • C1) (of fun _ _ => t * d)).det ≠ 0 := by
  classical
  set N0 : Matrix (m ⊕ Unit) (m ⊕ Unit) F := fromBlocks 1 0 C1 (of fun _ _ => d)
  set N1 : Matrix (m ⊕ Unit) (m ⊕ Unit) F := fromBlocks A B1 0 0
  set q : F[X] := det ((X : F[X]) • N1.map C + N0.map C)
  have hev : ∀ t : F, q.eval t = det (N0 + t • N1) := by
    intro t
    have := (Polynomial.evalRingHom t).map_det ((X : F[X]) • N1.map C + N0.map C)
    simp only [coe_evalRingHom] at this
    rw [show q = _ from rfl, this]
    congr 1; ext i j; simp [add_comm]; exact mul_comm _ _
  have h0 : q.eval 0 ≠ 0 := by
    rw [hev, zero_smul, add_zero, det_fromBlocks_zero₁₂, det_one, one_mul, det_unique]; simpa using hd
  have hq : q ≠ 0 := fun h => h0 (by simp [h])
  have hdeg : q.natDegree ≤ Fintype.card m + 1 := by
    have := natDegree_det_X_add_C_le N1 N0
    simpa [Fintype.card_sum] using this
  obtain ⟨t, ht0, ht⟩ : ∃ t : F, t ≠ 0 ∧ q.eval t ≠ 0 := by
    by_contra hcon
    simp only [ne_eq, not_exists, not_and, not_not] at hcon
    apply hq
    refine eq_zero_of_natDegree_lt_card_of_eval_eq_zero q (ι := {t : F // t ≠ 0}) Subtype.val_injective
      (fun i => hcon i.1 i.2) ?_
    have hc : Fintype.card {t : F // t ≠ 0} = Fintype.card F - 1 := by
      rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq]
    omega
  refine ⟨t, ?_⟩
  have hfac : fromBlocks (1 + t • A) (t • B1) (t • C1) (of fun _ _ => t * d) =
      fromBlocks (1 : Matrix m m F) 0 0 (of fun _ _ => t) * (N0 + t • N1) := by
    simp only [N0, N1, fromBlocks_smul, fromBlocks_add, fromBlocks_multiply]
    congr 1 <;> ext <;> simp [Matrix.mul_apply, add_comm]
  rw [hfac, det_mul, det_fromBlocks_zero₁₂, det_one, one_mul, det_unique, ← hev]
  exact mul_ne_zero (by simpa using ht0) ht


lemma block_iso {r p : ℕ} (G : Matrix (Fin r ⊕ Fin p) (Fin r ⊕ Fin p) F) (hcard : r + 2 < Fintype.card F)
    (h : ∀ t : F, (fromBlocks (1 : Matrix (Fin r) (Fin r) F) 0 0 0 + t • G).rank ≤ r)
    (i j : Fin p) : G (Sum.inr i) (Sum.inr j) = 0 := by
  classical
  by_contra hne
  let rw' : Fin r ⊕ Unit → Fin r ⊕ Fin p := Sum.elim Sum.inl (fun _ => Sum.inr i)
  let cl' : Fin r ⊕ Unit → Fin r ⊕ Fin p := Sum.elim Sum.inl (fun _ => Sum.inr j)
  obtain ⟨t, ht⟩ := pencil (G.submatrix Sum.inl Sum.inl) (of fun a _ => G (Sum.inl a) (Sum.inr j))
    (of fun _ b => G (Sum.inr i) (Sum.inl b)) (G (Sum.inr i) (Sum.inr j)) hne (by simpa using hcard)
  have hsub : (fromBlocks (1 : Matrix (Fin r) (Fin r) F) 0 0 0 + t • G).submatrix rw' cl' =
      fromBlocks (1 + t • G.submatrix Sum.inl Sum.inl) (t • of fun a _ => G (Sum.inl a) (Sum.inr j))
        (t • of fun _ b => G (Sum.inr i) (Sum.inl b)) (of fun _ _ => t * G (Sum.inr i) (Sum.inr j)) := by
    ext (a | a) (b | b) <;> simp [rw', cl']
  have hr := rank_submatrix_le (fromBlocks (1 : Matrix (Fin r) (Fin r) F) 0 0 0 + t • G) rw' cl'
  rw [hsub, rank_of_det_ne_zero ht] at hr
  have := h t
  simp [Fintype.card_sum] at hr
  omega

theorem iso {n : Type*} [Fintype n] [DecidableEq n] (B C : Matrix n n F)
    (hcard : B.rank + 2 < Fintype.card F) (h : ∀ t : F, (B + t • C).rank ≤ B.rank)
    (x y : n → F) (hx : B *ᵥ x = 0) (hy : y ᵥ* B = 0) : y ⬝ᵥ (C *ᵥ x) = 0 := by
  classical
  obtain ⟨V, U, e, hV, hU, hVBU⟩ := exists_rank_normal_form B
  set D : Matrix (Fin B.rank ⊕ Fin (Fintype.card n - B.rank)) (Fin B.rank ⊕ Fin (Fintype.card n - B.rank)) F :=
    fromBlocks 1 0 0 0
  set G := (V * C * U).submatrix e.symm e.symm
  have hVd : IsUnit V.det := (isUnit_iff_isUnit_det V).1 hV
  have hUd : IsUnit U.det := (isUnit_iff_isUnit_det U).1 hU
  have hG : ∀ a b, G (Sum.inr a) (Sum.inr b) = 0 := by
    refine block_iso G hcard (fun t => ?_)
    have : D + t • G = (V * (B + t • C) * U).submatrix e.symm e.symm := by
      rw [mul_add, add_mul, Matrix.mul_smul, Matrix.smul_mul, hVBU]
      ext a b; simp [G, D]
    rw [this, rank_submatrix, rank_mul_eq_left_of_isUnit_det _ _ hUd,
      rank_mul_eq_right_of_isUnit_det _ _ hVd]
    exact h t
  -- coordinates
  set x' := U⁻¹ *ᵥ x
  set y' := y ᵥ* V⁻¹
  have hUU : U * U⁻¹ = 1 := mul_nonsing_inv U hUd
  have hVV : V⁻¹ * V = 1 := nonsing_inv_mul V hVd
  have hxx : U *ᵥ x' = x := by simp [x', mulVec_mulVec, hUU]
  have hyy : y' ᵥ* V = y := by simp [y', vecMul_vecMul, hVV]
  have hDx : (D.submatrix e e) *ᵥ x' = 0 := by
    rw [← hVBU, ← mulVec_mulVec, hxx, ← mulVec_mulVec, hx, mulVec_zero]
  have hDy : y' ᵥ* (D.submatrix e e) = 0 := by
    rw [← hVBU, Matrix.mul_assoc, ← vecMul_vecMul, ← vecMul_vecMul, hyy, hy, zero_vecMul]
  have hx0 : ∀ l a, e l = Sum.inl a → x' l = 0 := by
    intro l a hl
    have := congrFun hDx l
    rw [mulVec, dotProduct, Finset.sum_eq_single l] at this
    · simpa [D, hl] using this
    · intro l' _ hne
      rcases hl' : e l' with b | b
      · have : a ≠ b := fun hab => hne (e.injective (by rw [hl, hl', hab]))
        simp [D, hl, hl', this]
      · simp [D, hl, hl']
    · simp
  have hy0 : ∀ l a, e l = Sum.inl a → y' l = 0 := by
    intro l a hl
    have := congrFun hDy l
    rw [vecMul, dotProduct, Finset.sum_eq_single l] at this
    · simpa [D, hl] using this
    · intro l' _ hne
      rcases hl' : e l' with b | b
      · have : b ≠ a := fun hab => hne (e.injective (by rw [hl, hl', hab]))
        simp [D, hl, hl', this]
      · simp [D, hl, hl']
    · simp
  have key : y ⬝ᵥ (C *ᵥ x) = y' ⬝ᵥ ((V * C * U) *ᵥ x') := by
    rw [← hxx, ← hyy, ← dotProduct_mulVec]
    simp only [mulVec_mulVec, Matrix.mul_assoc]
  rw [key, dotProduct, Finset.sum_eq_zero]
  intro k _
  rw [mulVec, dotProduct, Finset.mul_sum, Finset.sum_eq_zero]
  intro l _
  rcases hk : e k with a | a
  · simp [hy0 k a hk]
  · rcases hl : e l with b | b
    · simp [hx0 l b hl]
    · have : (V * C * U) k l = 0 := by
        have := hG a b
        simpa [G, ← hk, ← hl] using this
      simp [this]


section ranks
variable {K : Type*} [Field K] {n : Type*} [Fintype n] [DecidableEq n]

lemma rank_add_le' (A B : Matrix n n K) : (A + B).rank ≤ A.rank + B.rank := by
  unfold Matrix.rank
  rw [Matrix.mulVecLin_add]
  exact (Submodule.finrank_mono (LinearMap.range_add_le _ _)).trans
    (Submodule.finrank_add_le_finrank_add_finrank _ _)

lemma rank_smul_le' (c : K) (A : Matrix n n K) : (c • A).rank ≤ A.rank := by
  have : c • A = A * (c • (1 : Matrix n n K)) := by simp
  rw [this]; exact rank_mul_le_left _ _

lemma rank_sum_le {ι : Type*} (s : Finset ι) (A : ι → Matrix n n K) :
    (∑ i ∈ s, A i).rank ≤ ∑ i ∈ s, (A i).rank := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha]
    exact (rank_add_le' _ _).trans (by omega)

lemma rank_fromBlocks_le (r p : ℕ) :
    (fromBlocks (1 : Matrix (Fin r) (Fin r) K) 0 0 (0 : Matrix (Fin p) (Fin p) K)).rank ≤ r := by
  have : fromBlocks (1 : Matrix (Fin r) (Fin r) K) 0 0 (0 : Matrix (Fin p) (Fin p) K) =
      fromRows (1 : Matrix (Fin r) (Fin r) K) (0 : Matrix (Fin p) (Fin r) K) *
        fromCols (1 : Matrix (Fin r) (Fin r) K) (0 : Matrix (Fin r) (Fin p) K) := by
    rw [fromRows_mul_fromCols]; simp
  rw [this]
  exact (rank_mul_le_left _ _).trans (by simpa using rank_le_card_width (fromRows (1 : Matrix (Fin r) (Fin r) K) (0 : Matrix (Fin p) (Fin r) K)))

lemma rank_map_le {L : Type*} [Field L] (φ : K →+* L) (C : Matrix n n K) :
    (C.map φ).rank ≤ C.rank := by
  obtain ⟨V, U, e, hV, hU, h⟩ := exists_rank_normal_form C
  have hVd : (V.map φ).det ≠ 0 := by
    rw [show (V.map φ).det = φ V.det from (RingHom.map_det φ V).symm]; exact (map_ne_zero φ).2 ((isUnit_iff_isUnit_det V).1 hV).ne_zero
  have hUd : (U.map φ).det ≠ 0 := by
    rw [show (U.map φ).det = φ U.det from (RingHom.map_det φ U).symm]; exact (map_ne_zero φ).2 ((isUnit_iff_isUnit_det U).1 hU).ne_zero
  have : (V.map φ) * C.map φ * (U.map φ) = ((fromBlocks (1 : Matrix (Fin C.rank) (Fin C.rank) K) 0 0 0).submatrix e e).map φ := by
    rw [← h, Matrix.map_mul, Matrix.map_mul]
  rw [← rank_mul_eq_left_of_det_ne_zero _ _ hUd, ← rank_mul_eq_right_of_det_ne_zero _ _ hVd,
    ← Matrix.mul_assoc, this, ← Matrix.submatrix_map, rank_submatrix]
  have hb : (fromBlocks (1 : Matrix (Fin C.rank) (Fin C.rank) K) 0 0 (0 : Matrix (Fin (Fintype.card n - C.rank)) (Fin (Fintype.card n - C.rank)) K)).map φ = fromBlocks 1 0 0 0 := by
    ext (a | a) (b | b) <;> simp [Matrix.one_apply] <;> split_ifs <;> simp
  rw [hb]; exact rank_fromBlocks_le _ _

end ranks


/-- **H-21 (bounded-rank linearization).** A linear space of symmetric (e.g. alternating) F₂-forms of rank
≤ 2k has a common totally isotropic subspace W of codimension ≤ 2k·s², for any finite extension F of F₂
of degree s with 2ks + 2 < |F|. -/
theorem h21 {n : Type*} [Fintype n] [DecidableEq n] (Vs : Submodule (ZMod 2) (Matrix n n (ZMod 2)))
    (hsym : ∀ C ∈ Vs, Cᵀ = C) (k : ℕ) (hrk : ∀ C ∈ Vs, C.rank ≤ 2 * k)
    (F : Type*) [Field F] [Fintype F] [DecidableEq F] [Algebra (ZMod 2) F]
    (hF : 2 * k * Module.finrank (ZMod 2) F + 2 < Fintype.card F) :
    ∃ W : Submodule (ZMod 2) (n → ZMod 2),
      Fintype.card n ≤ Module.finrank (ZMod 2) W +
        2 * k * Module.finrank (ZMod 2) F * Module.finrank (ZMod 2) F ∧
      ∀ C ∈ Vs, ∀ x ∈ W, ∀ y ∈ W, y ⬝ᵥ (C *ᵥ x) = 0 := by
  classical
  haveI : Module.Finite (ZMod 2) F := Module.Finite.of_finite
  set s := Module.finrank (ZMod 2) F with hs
  let φ := algebraMap (ZMod 2) F
  let b := Module.finBasis (ZMod 2) F
  let Φ : (Fin s → Matrix n n (ZMod 2)) → Matrix n n F := fun Cs => ∑ i, b i • (Cs i).map φ
  let T : Finset (Fin s → Matrix n n (ZMod 2)) := Finset.univ.filter (fun Cs => ∀ i, Cs i ∈ Vs)
  obtain ⟨Cs, hCs, hmax⟩ := T.exists_max_image (fun Cs => (Φ Cs).rank)
    ⟨0, by simp [T, Vs.zero_mem]⟩
  simp only [T, Finset.mem_filter, Finset.mem_univ, true_and] at hCs hmax
  set B := Φ Cs with hB
  have hBrank : B.rank ≤ 2 * k * s := by
    calc B.rank ≤ ∑ i, (b i • (Cs i).map φ).rank := rank_sum_le _ _
      _ ≤ ∑ _i : Fin s, 2 * k := Finset.sum_le_sum fun i _ =>
          (rank_smul_le' _ _).trans ((rank_map_le φ _).trans (hrk _ (hCs i)))
      _ = 2 * k * s := by simp [mul_comm]
  have hmapsmul : ∀ (c : ZMod 2) (C : Matrix n n (ZMod 2)), (c • C).map φ = φ c • C.map φ := by
    intro c C; ext i j; simp
  have hloc : ∀ C ∈ Vs, ∀ t : F, (B + t • C.map φ).rank ≤ B.rank := by
    intro C hC t
    have hterm : ∀ i, b i • (Cs i + b.repr t i • C).map φ =
        b i • (Cs i).map φ + (b.repr t i • b i) • C.map φ := by
      intro i
      have : (Cs i + b.repr t i • C).map φ = (Cs i).map φ + φ (b.repr t i) • C.map φ := by
        ext a c; simp
      rw [this, smul_add, smul_smul]
      congr 1
      congr 1
      simp only [Algebra.smul_def]
      exact mul_comm _ _
    have heq : Φ (fun i => Cs i + b.repr t i • C) = B + t • C.map φ := by
      rw [show Φ (fun i => Cs i + b.repr t i • C) = ∑ i, b i • (Cs i + b.repr t i • C).map φ from rfl]
      simp_rw [hterm]
      rw [Finset.sum_add_distrib, ← Finset.sum_smul, b.sum_repr] <;> rfl
    rw [← heq]
    exact hmax _ (fun i => Vs.add_mem (hCs i) (Vs.smul_mem _ hC))
  have hBsym : Bᵀ = B := by
    simp only [hB, Φ, Matrix.transpose_sum, Matrix.transpose_smul]
    refine Finset.sum_congr rfl fun i _ => ?_
    congr 1
    ext a c
    have h := congrFun (congrFun (hsym _ (hCs i)) c) a
    simp only [Matrix.transpose_apply, Matrix.map_apply] at h ⊢
    rw [h]
  -- the F₂-linear restriction map into range B
  set R := LinearMap.range B.mulVecLin
  let L : (n → ZMod 2) →ₗ[ZMod 2] R :=
    { toFun := fun x => ⟨B *ᵥ (fun i => φ (x i)), LinearMap.mem_range_self B.mulVecLin _⟩
      map_add' := by
        intro x y; ext i
        simp only [Pi.add_apply, map_add, Submodule.coe_add]
        rw [show (fun i => φ (x i) + φ (y i)) = (fun i => φ (x i)) + (fun i => φ (y i)) from rfl, mulVec_add]
        rfl
      map_smul' := by
        intro c x; ext i
        simp [mulVec, dotProduct, Finset.mul_sum, Algebra.smul_def, mul_left_comm]
        rfl }
  refine ⟨LinearMap.ker L, ?_, ?_⟩
  · haveI : Module.Finite (ZMod 2) R := Module.Finite.of_finite
    have h1 := LinearMap.finrank_range_add_finrank_ker L
    have h2 : Module.finrank (ZMod 2) (LinearMap.range L) ≤ Module.finrank (ZMod 2) R :=
      Submodule.finrank_le _
    have h3 : Module.finrank (ZMod 2) R = s * B.rank := by
      rw [← Module.finrank_mul_finrank (ZMod 2) F R]; rfl
    rw [Module.finrank_fintype_fun_eq_card] at h1
    have h4 : s * B.rank ≤ s * (2 * k * s) := Nat.mul_le_mul_left _ hBrank
    have h5 : s * (2 * k * s) = 2 * k * s * s := by ring
    omega
  · intro C hC x hx y hy
    have hx' : B *ᵥ (fun i => φ (x i)) = 0 := by
      have := congrArg Subtype.val (LinearMap.mem_ker.1 hx); simpa [L] using this
    have hy0 : B *ᵥ (fun i => φ (y i)) = 0 := by
      have := congrArg Subtype.val (LinearMap.mem_ker.1 hy); simpa [L] using this
    have hy' : (fun i => φ (y i)) ᵥ* B = 0 := by
      rw [← hBsym, vecMul_transpose, hy0]
    have hcard : B.rank + 2 < Fintype.card F := by omega
    have := iso B (C.map φ) hcard (hloc C hC) _ _ hx' hy'
    have hφ : φ (y ⬝ᵥ (C *ᵥ x)) = (fun i => φ (y i)) ⬝ᵥ (C.map φ *ᵥ fun i => φ (x i)) := by
      simp [dotProduct, mulVec, map_sum, map_mul]
    rw [this] at hφ
    exact (algebraMap (ZMod 2) F).injective (by rw [hφ, map_zero])

/-- H-21 with the Galois field GF(2^s). -/
theorem h21_gf {n : Type*} [Fintype n] [DecidableEq n] (Vs : Submodule (ZMod 2) (Matrix n n (ZMod 2)))
    (hsym : ∀ C ∈ Vs, Cᵀ = C) (k s : ℕ) (hs : s ≠ 0) (hrk : ∀ C ∈ Vs, C.rank ≤ 2 * k)
    (hF : 2 * k * s + 2 < 2 ^ s) :
    ∃ W : Submodule (ZMod 2) (n → ZMod 2), Fintype.card n ≤ Module.finrank (ZMod 2) W + 2 * k * s * s ∧
      ∀ C ∈ Vs, ∀ x ∈ W, ∀ y ∈ W, y ⬝ᵥ (C *ᵥ x) = 0 := by
  classical
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  letI : Fintype (GaloisField 2 s) := Fintype.ofFinite _
  have hfr : Module.finrank (ZMod 2) (GaloisField 2 s) = s := GaloisField.finrank 2 hs
  have hc : Fintype.card (GaloisField 2 s) = 2 ^ s := by
    rw [Fintype.card_eq_nat_card]; exact GaloisField.card 2 s hs
  obtain ⟨W, hW, hiso⟩ := h21 Vs hsym k hrk (GaloisField 2 s) (by rw [hfr, hc]; exact hF)
  exact ⟨W, by rwa [hfr] at hW, hiso⟩

end H21
/-- Product forms (T363 §21.7): fixing any nonzero combination of the two factors linearizes ℓ·k. -/
theorem prod_affine : ∀ l c : ZMod 2, l * (l + c) = (1 + c) * l := by decide

#print axioms H21.h21_gf
