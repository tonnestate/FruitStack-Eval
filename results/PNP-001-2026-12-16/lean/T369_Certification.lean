/-
T369 certification (Claude, 2026-12-08). Lean 4.35 / Mathlib (/opt/lean-mathlib).
Machine-checked:
  (1) residual system solvable  ⇔  ∃ rainbow binary circuit through the pinned column t,
      with explicit witness maps in both directions;
  (3) bordered criterion for symmetric zero-quadratic-form T over F₂:
      a ∈ range T ⇒ rank B = rank T;  a ∉ range T ⇒ rank B > rank T;
  structural counts (matrix size, k, choices per colour, exchange distance ≤ 2k).
Paper-only (no P/NP framework in Mathlib): NP-membership/hardness and the P=NP equivalences;
evenness of alternating rank (gives the exact value 2k+2).
Circuit = inclusion-minimal nonempty zero-sum column set (binary-matroid circuit).
-/
import Mathlib

open Matrix Finset

namespace T369

abbrev F := ZMod 2

lemma f2_add_eq_zero (a b : F) : a + b = 0 ↔ a = b := by revert a b; decide
lemma f2_ne_one (a : F) : a ≠ 1 → a = 0 := by revert a; decide
lemma f2_self_add (a : F) : a + a = 0 := by revert a; decide

variable {n m : ℕ}

/-- Residual system ℓ_j(z)·k_j(z) = 0 with affine factors (constants kept). -/
structure Residual (n m : ℕ) where
  l0 : Fin m → F
  k0 : Fin m → F
  L : Fin m → Fin n → F
  K : Fin m → Fin n → F

def Residual.ell (R : Residual n m) (j : Fin m) (z : Fin n → F) : F := R.l0 j + ∑ i, R.L j i * z i
def Residual.kap (R : Residual n m) (j : Fin m) (z : Fin n → F) : F := R.k0 j + ∑ i, R.K j i * z i
def Solvable (R : Residual n m) : Prop := ∃ z : Fin n → F, ∀ j, R.ell j z * R.kap j z = 0

/-- Columns: t | z_i | u_j | v_j. Rows: L-block | K-block. -/
abbrev Col (n m : ℕ) := Unit ⊕ (Fin n ⊕ (Fin m ⊕ Fin m))
abbrev Row (m : ℕ) := Fin m ⊕ Fin m

def colT : Col n m := Sum.inl ()
def colZ (i : Fin n) : Col n m := Sum.inr (Sum.inl i)
def colU (j : Fin m) : Col n m := Sum.inr (Sum.inr (Sum.inl j))
def colV (j : Fin m) : Col n m := Sum.inr (Sum.inr (Sum.inr j))

/-- A = [[L, I, 0], [K, 0, I]] with the homogenising column t = (l0; k0). -/
def A (R : Residual n m) : Matrix (Row m) (Col n m) F
  | Sum.inl j, Sum.inl _ => R.l0 j
  | Sum.inl j, Sum.inr (Sum.inl i) => R.L j i
  | Sum.inl j, Sum.inr (Sum.inr (Sum.inl j')) => if j' = j then 1 else 0
  | Sum.inl _, Sum.inr (Sum.inr (Sum.inr _)) => 0
  | Sum.inr j, Sum.inl _ => R.k0 j
  | Sum.inr j, Sum.inr (Sum.inl i) => R.K j i
  | Sum.inr _, Sum.inr (Sum.inr (Sum.inl _)) => 0
  | Sum.inr j, Sum.inr (Sum.inr (Sum.inr j')) => if j' = j then 1 else 0

lemma mulVec_inl (R : Residual n m) (x : Col n m → F) (j : Fin m) :
    (A R *ᵥ x) (Sum.inl j) = x colT * R.l0 j + ∑ i, R.L j i * x (colZ i) + x (colU j) := by
  simp [mulVec, dotProduct, Fintype.sum_sum_type, A, colT, colZ, colU, mul_comm]; ring

lemma mulVec_inr (R : Residual n m) (x : Col n m → F) (j : Fin m) :
    (A R *ᵥ x) (Sum.inr j) = x colT * R.k0 j + ∑ i, R.K j i * x (colZ i) + x (colV j) := by
  simp [mulVec, dotProduct, Fintype.sum_sum_type, A, colT, colZ, colV, mul_comm]; ring

/-- Kernel description: u = L(t,z), v = K(t,z). -/
theorem ker_iff (R : Residual n m) (x : Col n m → F) :
    A R *ᵥ x = 0 ↔ ∀ j, x (colU j) = x colT * R.l0 j + ∑ i, R.L j i * x (colZ i) ∧
                        x (colV j) = x colT * R.k0 j + ∑ i, R.K j i * x (colZ i) := by
  constructor
  · intro h j
    have h1 := congrFun h (Sum.inl j); have h2 := congrFun h (Sum.inr j)
    rw [mulVec_inl] at h1; rw [mulVec_inr] at h2
    exact ⟨((f2_add_eq_zero _ _).1 h1).symm, ((f2_add_eq_zero _ _).1 h2).symm⟩
  · intro h; funext r
    rcases r with j | j
    · rw [mulVec_inl, (h j).1]; exact f2_self_add _
    · rw [mulVec_inr, (h j).2]; exact f2_self_add _

def ind (C : Finset (Col n m)) : Col n m → F := fun c => if c ∈ C then 1 else 0

def IsCycle (R : Residual n m) (C : Finset (Col n m)) : Prop := A R *ᵥ ind C = 0

def IsCircuit (R : Residual n m) (C : Finset (Col n m)) : Prop :=
  C.Nonempty ∧ IsCycle R C ∧ ∀ D, D ⊂ C → D.Nonempty → ¬ IsCycle R D

/-- Colour: t alone, each z_i alone, {u_j, v_j} share colour j. -/
def colour : Col n m → Option (Fin n ⊕ Fin m)
  | Sum.inl _ => none
  | Sum.inr (Sum.inl i) => some (Sum.inl i)
  | Sum.inr (Sum.inr (Sum.inl j)) => some (Sum.inr j)
  | Sum.inr (Sum.inr (Sum.inr j)) => some (Sum.inr j)

def Rainbow (C : Finset (Col n m)) : Prop := Set.InjOn colour (C : Set (Col n m))

lemma rainbow_not_both {C : Finset (Col n m)} (h : Rainbow C) (j : Fin m) :
    ¬ (colU j ∈ C ∧ colV j ∈ C) := by
  rintro ⟨hu, hv⟩
  have := h hu hv (by simp [colour, colU, colV])
  simp [colU, colV] at this

lemma ind_sdiff {C D : Finset (Col n m)} (h : D ⊆ C) : ind (C \ D) = ind C + ind D := by
  funext c; by_cases hd : c ∈ D
  · simp [ind, hd, h hd]; decide
  · by_cases hc : c ∈ C <;> simp [ind, hd, hc]

/-- (⇐) A rainbow circuit through t yields a witness z_i := [z_i ∈ C]. -/
theorem solvable_of_circuit (R : Residual n m) (C : Finset (Col n m))
    (hC : IsCycle R C) (ht : colT ∈ C) (hr : Rainbow C) :
    ∀ j, R.ell j (fun i => ind C (colZ i)) * R.kap j (fun i => ind C (colZ i)) = 0 := by
  intro j
  have hk := ((ker_iff R (ind C)).1 hC j)
  have h1 : ind C (colT : Col n m) = 1 := by simp [ind, ht]
  simp only [h1, one_mul] at hk
  have hu : R.ell j (fun i => ind C (colZ i)) = ind C (colU j) := by rw [hk.1]; rfl
  have hv : R.kap j (fun i => ind C (colZ i)) = ind C (colV j) := by rw [hk.2]; rfl
  rw [hu, hv]
  by_cases a : colU j ∈ C
  · have b : colV j ∉ C := fun b => rainbow_not_both hr j ⟨a, b⟩
    simp [ind, b]
  · simp [ind, a]

/-- The kernel vector of a witness: (1, z, ℓ(z), k(z)). -/
def vecOf (R : Residual n m) (z : Fin n → F) : Col n m → F
  | Sum.inl _ => 1
  | Sum.inr (Sum.inl i) => z i
  | Sum.inr (Sum.inr (Sum.inl j)) => R.ell j z
  | Sum.inr (Sum.inr (Sum.inr j)) => R.kap j z

def suppOf (R : Residual n m) (z : Fin n → F) : Finset (Col n m) :=
  univ.filter (fun c => vecOf R z c = 1)

lemma ind_suppOf (R : Residual n m) (z : Fin n → F) : ind (suppOf R z) = vecOf R z := by
  funext c; by_cases h : vecOf R z c = 1
  · simp [ind, suppOf, h]
  · simp [ind, suppOf, f2_ne_one _ h]

lemma cycle_suppOf (R : Residual n m) (z : Fin n → F) : IsCycle R (suppOf R z) := by
  unfold IsCycle; rw [ind_suppOf, ker_iff]
  intro j; exact ⟨by simp [vecOf, colU, colT, colZ, Residual.ell],
                  by simp [vecOf, colV, colT, colZ, Residual.kap]⟩

lemma uv_not (R : Residual n m) (z : Fin n → F) (hz : ∀ j, R.ell j z * R.kap j z = 0) (j : Fin m) :
    ¬ (R.ell j z = 1 ∧ R.kap j z = 1) := by
  rintro ⟨a, b⟩; have := hz j; rw [a, b] at this; exact absurd this (by decide)

lemma rainbow_suppOf (R : Residual n m) (z : Fin n → F) (hz : ∀ j, R.ell j z * R.kap j z = 0) :
    Rainbow (suppOf R z) := by
  intro c1 h1 c2 h2 he
  simp only [suppOf, coe_filter, mem_univ, true_and] at h1 h2
  have hn := uv_not R z hz
  rcases c1 with _ | i | j | j <;> rcases c2 with _ | i' | j' | j' <;>
    simp [colour, vecOf] at he h1 h2 ⊢ <;> subst_vars <;> first | rfl | exact absurd ⟨h1, h2⟩ (hn _) | exact absurd ⟨h2, h1⟩ (hn _)

/-- (⇒) A witness yields a rainbow circuit through t (minimal cycle containing t). -/
theorem circuit_of_solvable (R : Residual n m) (z : Fin n → F) (hz : ∀ j, R.ell j z * R.kap j z = 0) :
    ∃ C, IsCircuit R C ∧ colT ∈ C ∧ Rainbow C ∧ C ⊆ suppOf R z := by
  classical
  set S := suppOf R z
  let Fam := S.powerset.filter (fun D => colT ∈ D ∧ IsCycle R D)
  have hS : S ∈ Fam := by
    simp only [Fam, mem_filter, mem_powerset, subset_refl, true_and]
    exact ⟨mem_filter.2 ⟨mem_univ _, rfl⟩, cycle_suppOf R z⟩
  obtain ⟨C, hCF, hmin⟩ := Fam.exists_min_image card ⟨S, hS⟩
  simp only [Fam, mem_filter, mem_powerset] at hCF
  obtain ⟨hCS, htC, hcyc⟩ := hCF
  refine ⟨C, ⟨⟨_, htC⟩, hcyc, ?_⟩, htC, (rainbow_suppOf R z hz).mono (by exact_mod_cast hCS), hCS⟩
  intro D hDC hDne hDcyc
  by_cases htD : colT ∈ D
  · have := hmin D (by simp only [Fam, mem_filter, mem_powerset]; exact ⟨hDC.1.trans hCS, htD, hDcyc⟩)
    exact absurd (card_lt_card hDC) (not_lt.2 this)
  · have hsub : C \ D ∈ Fam := by
      simp only [Fam, mem_filter, mem_powerset]
      refine ⟨sdiff_subset.trans hCS, mem_sdiff.2 ⟨htC, htD⟩, ?_⟩
      unfold IsCycle at *; rw [ind_sdiff hDC.1, mulVec_add, hcyc, hDcyc, add_zero]
    have := hmin _ hsub
    have hlt : (C \ D).card < C.card := by
      rw [card_sdiff_of_subset hDC.1]; have := hDne.card_pos; have := card_le_card hDC.1; omega
    omega

/-- **Theorem 369.1 (machine-checked).** Solvable ⇔ ∃ rainbow circuit through t. -/
theorem solvable_iff_rainbow_circuit (R : Residual n m) :
    Solvable R ↔ ∃ C, IsCircuit R C ∧ colT ∈ C ∧ Rainbow C := by
  constructor
  · rintro ⟨z, hz⟩
    obtain ⟨C, h1, h2, h3, -⟩ := circuit_of_solvable R z hz
    exact ⟨C, h1, h2, h3⟩
  · rintro ⟨C, ⟨-, hcyc, -⟩, ht, hr⟩
    exact ⟨_, solvable_of_circuit R C hcyc ht hr⟩

/-! ### Bordered criterion -/

variable {ι : Type} [Fintype ι] [DecidableEq ι]

def bord (T : Matrix ι ι F) (a : ι → F) : Matrix (ι ⊕ Unit) (ι ⊕ Unit) F :=
  fromBlocks T (replicateCol Unit a) (replicateRow Unit a) 0

lemma rank_le_bord (T : Matrix ι ι F) (a : ι → F) : T.rank ≤ (bord T a).rank := by
  have : (bord T a).submatrix Sum.inl Sum.inl = T := by ext i j; simp [bord]
  rw [← this]; exact rank_submatrix_le _ _ _

/-- a = T y with T symmetric and yᵀTy = 0 ⇒ rank B = rank T. -/
theorem bord_rank_of_mem (T : Matrix ι ι F) (hT : Tᵀ = T) (hAlt : ∀ y, y ⬝ᵥ T *ᵥ y = 0)
    (a y : ι → F) (h : T *ᵥ y = a) : (bord T a).rank = T.rank := by
  refine le_antisymm ?_ (rank_le_bord T a)
  let P : Matrix (ι ⊕ Unit) (ι ⊕ Unit) F := fromBlocks 1 (replicateCol Unit y) 0 1
  let D : Matrix (ι ⊕ Unit) (ι ⊕ Unit) F := fromBlocks T 0 0 0
  have hsym : ∀ i j, T j i = T i j := fun i j => by
    have := congrFun (congrFun hT i) j; simpa [transpose_apply] using this
  have hq : (∑ j, (∑ i, y i * T i j) * y j) = 0 := by
    have := hAlt y
    simp only [dotProduct, mulVec] at this
    rw [← this]; simp only [Finset.sum_mul, Finset.mul_sum]; rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
  have hB : bord T a = Pᵀ * D * P := by
    simp only [P, D, bord, fromBlocks_transpose, fromBlocks_multiply]
    congr 1 <;> ext i j <;>
      simp [Matrix.mul_apply, replicateCol, replicateRow, ← h, mulVec, dotProduct, Matrix.one_apply]
    all_goals first
      | exact hq.symm
      | (apply Finset.sum_congr rfl; intro x _; rw [hsym j x, mul_comm])
      | (apply Finset.sum_congr rfl; intro x _; ring)
      | (apply Finset.sum_congr rfl; intro x _; rw [hsym]; ring)
      | (apply Finset.sum_congr rfl; intro x _; rw [hsym])
  have hD : D = fromRows (1 : Matrix ι ι F) 0 * T * (fromRows (1 : Matrix ι ι F) 0)ᵀ := by
    ext i j; rcases i with i | i <;> rcases j with j | j <;> simp [D, Matrix.mul_apply, Matrix.one_apply]
  calc (bord T a).rank = (Pᵀ * D * P).rank := by rw [hB]
    _ ≤ (Pᵀ * D).rank := rank_mul_le_left _ _
    _ ≤ D.rank := rank_mul_le_right _ _
    _ ≤ T.rank := by rw [hD]; exact (rank_mul_le_left _ _).trans (rank_mul_le_right _ _)

/-- a ∉ range T ⇒ rank B > rank T. -/
theorem bord_rank_of_not_mem (T : Matrix ι ι F) (a : ι → F) (h : ∀ y, T *ᵥ y ≠ a) :
    T.rank < (bord T a).rank := by
  have hTop : (bord T a).submatrix Sum.inl id = fromCols T (replicateCol Unit a) := by
    ext i j; rcases j with j | j <;> simp [bord]
  have hle : (fromCols T (replicateCol Unit a)).rank ≤ (bord T a).rank := by
    rw [← hTop]; exact rank_submatrix_le _ _ _
  refine lt_of_lt_of_le ?_ hle
  rw [rank_eq_finrank_span_cols, rank_eq_finrank_span_cols]
  apply Submodule.finrank_lt_finrank_of_lt
  rw [lt_iff_le_and_ne]; constructor
  · apply Submodule.span_mono; rintro _ ⟨j, rfl⟩; exact ⟨Sum.inl j, by ext i; simp [Matrix.col]⟩
  · intro heq
    have ha : a ∈ Submodule.span F (Set.range (fromCols T (replicateCol Unit a)).col) :=
      Submodule.subset_span ⟨Sum.inr (), by ext i; simp [Matrix.col]⟩
    rw [← heq, ← Matrix.range_mulVecLin] at ha
    obtain ⟨y, hy⟩ := ha; exact h y hy

/-- **Theorem 369.3 (machine-checked).** For symmetric T with vanishing quadratic form over F₂:
    a ∈ range T ⇔ rank B = rank T. -/
theorem bord_rank_eq_iff (T : Matrix ι ι F) (hT : Tᵀ = T) (hAlt : ∀ y, y ⬝ᵥ T *ᵥ y = 0) (a : ι → F) :
    (∃ y, T *ᵥ y = a) ↔ (bord T a).rank = T.rank := by
  constructor
  · rintro ⟨y, hy⟩; exact bord_rank_of_mem T hT hAlt a y hy
  · intro he; by_contra hn; push Not at hn
    exact absurd he (ne_of_gt (bord_rank_of_not_mem T a hn))


/-! ### T_J = Σ (p qᵀ + q pᵀ) satisfies the hypotheses of the bordered criterion -/

def TJ {κ : Type} (p q : κ → ι → F) (J : Finset κ) : Matrix ι ι F :=
  ∑ e ∈ J, (vecMulVec (p e) (q e) + vecMulVec (q e) (p e))

theorem TJ_symm {κ : Type} (p q : κ → ι → F) (J : Finset κ) : (TJ p q J)ᵀ = TJ p q J := by
  simp only [TJ, transpose_sum, transpose_add, transpose_vecMulVec]
  exact Finset.sum_congr rfl fun _ _ => add_comm _ _

theorem TJ_alt {κ : Type} (p q : κ → ι → F) (J : Finset κ) (y : ι → F) :
    y ⬝ᵥ TJ p q J *ᵥ y = 0 := by
  simp only [TJ, sum_mulVec, add_mulVec, vecMulVec_mulVec, dotProduct_sum, dotProduct_add,
    dotProduct_smul, smul_eq_mul]
  refine Finset.sum_eq_zero fun e _ => ?_
  rw [dotProduct_comm y (p e), dotProduct_comm y (q e)]
  have h2 : ∀ a b : F, a * b + b * a = 0 := by decide
  exact h2 _ _

/-- **Corollary 369.3′ (machine-checked).** For every packing J:
    â ∈ range T_J ⇔ rank B_J = rank T_J. -/
theorem TJ_bord_iff {κ : Type} (p q : κ → ι → F) (J : Finset κ) (a : ι → F) :
    (∃ y, TJ p q J *ᵥ y = a) ↔ (bord (TJ p q J) a).rank = (TJ p q J).rank :=
  bord_rank_eq_iff _ (TJ_symm p q J) (TJ_alt p q J) a

/-! ### Structural counts (machine-checked arithmetic) -/

/-- A has 2m rows and 1 + n + 2m columns; parity space dim 2m + 2(n+m); k = n + m. -/
theorem sizes : Fintype.card (Row m) = 2 * m ∧ Fintype.card (Col n m) = 1 + n + 2 * m := by
  simp [Fintype.card_sum]; omega

/-- Choices per colour including the dummy: colour of {u_j,v_j} has 3, colour of z_i has 2. -/
def choices : Fin n ⊕ Fin m → ℕ
  | Sum.inl _ => 1 + 1
  | Sum.inr _ => 2 + 1
theorem choices_le_three (c : Fin n ⊕ Fin m) : choices c ≤ 3 := by cases c <;> simp [choices]

/-- Exchange distance: two packings of size k differ in at most 2k elements. -/
theorem exchange_le {α : Type} [DecidableEq α] (J J' : Finset α) (k : ℕ)
    (hJ : J.card = k) (hJ' : J'.card = k) : (symmDiff J J').card ≤ 2 * k := by
  rw [symmDiff_def]
  calc (J \ J' ⊔ J' \ J).card ≤ (J \ J').card + (J' \ J).card := card_union_le _ _
    _ ≤ J.card + J'.card := add_le_add (card_le_card sdiff_subset) (card_le_card sdiff_subset)
    _ = 2 * k := by omega

end T369

#print axioms T369.solvable_iff_rainbow_circuit
#print axioms T369.bord_rank_eq_iff
#print axioms T369.TJ_bord_iff
#print axioms T369.sizes
#print axioms T369.choices_le_three
#print axioms T369.exchange_le
