import Mathlib

/-! PNP-001 T131 (UCGRL) + T132 (UCRPML): cut rank under expansion, projection, observation, JOIN (2026-11-29).
All statements are standard linear algebra; the file formalizes them. Field K arbitrary unless stated; F₂ = ZMod 2.
Column space of A : Matrix m n K is `cs A = span (range A.col)`, and `A.rank = finrank (cs A)` (Mathlib). -/

namespace PNP001.CutRank
open Module Matrix Submodule

variable {K : Type*} [Field K]

/-! ### Quotient growth (UCGRL-1, UCRPML-4/8) -/

/-- For U ≤ S: finrank S = finrank U + finrank (S mod U). -/
theorem finrank_eq_add_quot {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (U S : Submodule K V) (h : U ≤ S) : finrank K S = finrank K U + finrank K (S.map U.mkQ) := by
  have h1 := LinearMap.finrank_range_add_finrank_ker (U.mkQ.domRestrict S)
  rw [LinearMap.range_domRestrict] at h1
  have h2 : LinearMap.ker (U.mkQ.domRestrict S) = comap S.subtype U := by
    ext x; simp [LinearMap.mem_ker]
  rw [h2, (comapSubtypeEquivOfLe h).finrank_eq] at h1
  omega

theorem finrank_sup_eq_add_quot {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (U W : Submodule K V) : finrank K ↥(U ⊔ W) = finrank K U + finrank K (W.map U.mkQ) := by
  rw [finrank_eq_add_quot U (U ⊔ W) le_sup_left, Submodule.map_sup, mkQ_map_self, bot_sup_eq]

variable {m m' n n' : Type*} [Fintype m] [Fintype m'] [Fintype n] [Fintype n']

def cs (A : Matrix m n K) : Submodule K (m → K) := span K (Set.range A.col)

theorem rank_eq_cs (A : Matrix m n K) : A.rank = finrank K (cs A) := rank_eq_finrank_span_cols A

theorem cs_fromCols (A : Matrix m n K) (B : Matrix m n' K) : cs (fromCols A B) = cs A ⊔ cs B := by
  unfold cs; rw [← span_union]; congr 1
  ext v; constructor
  · rintro ⟨j | j, rfl⟩
    · exact Or.inl ⟨j, by ext i; simp [Matrix.col]⟩
    · exact Or.inr ⟨j, by ext i; simp [Matrix.col]⟩
  · rintro (⟨j, rfl⟩ | ⟨j, rfl⟩)
    · exact ⟨Sum.inl j, by ext i; simp [Matrix.col]⟩
    · exact ⟨Sum.inr j, by ext i; simp [Matrix.col]⟩

/-- UCGRL-1 / UCRPML-8: rank [A|B] = rank A + dim((im A + im B)/im A). -/
theorem rank_fromCols (A : Matrix m n K) (B : Matrix m n' K) :
    (fromCols A B).rank = A.rank + finrank K ((cs B).map (cs A).mkQ) := by
  rw [rank_eq_cs, rank_eq_cs, cs_fromCols, finrank_sup_eq_add_quot]

/-- Growth is at most rank B; one new column adds at most 1. -/
theorem rank_fromCols_le (A : Matrix m n K) (B : Matrix m n' K) :
    A.rank ≤ (fromCols A B).rank ∧ (fromCols A B).rank ≤ A.rank + B.rank := by
  rw [rank_fromCols]
  refine ⟨Nat.le_add_right _ _, Nat.add_le_add_left ?_ _⟩
  rw [rank_eq_cs]; exact finrank_map_le _ _

theorem rank_fromCols_single (A : Matrix m n K) (b : Matrix m Unit K) :
    (fromCols A b).rank ≤ A.rank + 1 :=
  (rank_fromCols_le A b).2.trans (Nat.add_le_add_left (by simpa using rank_le_card_width b) _)

/-- Row version (transpose). -/
theorem rank_fromRows (H : Matrix m n K) (Q : Matrix m' n K) :
    (fromRows H Q).rank = H.rank + finrank K ((cs Qᵀ).map (cs Hᵀ).mkQ) := by
  rw [← rank_transpose (fromRows H Q), transpose_fromRows, rank_fromCols, rank_transpose]

/-! ### UCRPML-4 / L03–L05: observation innovation δ(Q|H) -/

/-- δ(Q | H) := rank [H;Q] − rank H. -/
noncomputable def delta (H : Matrix m n K) (Q : Matrix m' n K) : ℕ := (fromRows H Q).rank - H.rank

/-- L03 + L04: δ = dim((row H + row Q)/row H). -/
theorem delta_eq_quot (H : Matrix m n K) (Q : Matrix m' n K) :
    delta H Q = finrank K ((cs Qᵀ).map (cs Hᵀ).mkQ) := by
  unfold delta; rw [rank_fromRows]; omega

/-- Grassmann form: rank[H;Q] + dim(row H ∩ row Q) = rank H + rank Q, i.e. δ = rank Q − dim(U_Q ∩ U_H). -/
theorem delta_grassmann (H : Matrix m n K) (Q : Matrix m' n K) :
    (fromRows H Q).rank + finrank K ↥(cs Hᵀ ⊓ cs Qᵀ) = H.rank + Q.rank := by
  rw [← rank_transpose (fromRows H Q), transpose_fromRows, rank_eq_cs, cs_fromCols,
    ← rank_transpose H, ← rank_transpose Q, rank_eq_cs Hᵀ, rank_eq_cs Qᵀ]
  exact finrank_sup_add_finrank_inf_eq _ _

theorem ker_fromRows [DecidableEq n] (H : Matrix m n K) (Q : Matrix m' n K) :
    LinearMap.ker (fromRows H Q).mulVecLin = LinearMap.ker H.mulVecLin ⊓ LinearMap.ker Q.mulVecLin := by
  ext v; simp only [LinearMap.mem_ker, Matrix.mulVecLin_apply, Submodule.mem_inf, fromRows_mulVec]
  constructor
  · intro h; exact ⟨funext fun i => by simpa using congrFun h (Sum.inl i),
                    funext fun i => by simpa using congrFun h (Sum.inr i)⟩
  · rintro ⟨h1, h2⟩; funext i; rcases i with i | i
    · simpa using congrFun h1 i
    · simpa using congrFun h2 i

/-- L05: δ(Q | H) = dim Q(ker H). -/
theorem delta_eq_ker_image [DecidableEq n] (H : Matrix m n K) (Q : Matrix m' n K) :
    delta H Q = finrank K ((LinearMap.ker H.mulVecLin).map Q.mulVecLin) := by
  have e1 := LinearMap.finrank_range_add_finrank_ker H.mulVecLin
  have e2 := LinearMap.finrank_range_add_finrank_ker (fromRows H Q).mulVecLin
  have e3 := LinearMap.finrank_range_add_finrank_ker (Q.mulVecLin.domRestrict (LinearMap.ker H.mulVecLin))
  rw [LinearMap.range_domRestrict] at e3
  have hmap : (LinearMap.ker (Q.mulVecLin.domRestrict (LinearMap.ker H.mulVecLin))).map
      (LinearMap.ker H.mulVecLin).subtype = LinearMap.ker (fromRows H Q).mulVecLin := by
    rw [ker_fromRows]; ext x; constructor
    · rintro ⟨y, hy, rfl⟩; exact ⟨y.2, by simpa [LinearMap.mem_ker] using hy⟩
    · rintro ⟨hx, hq⟩; exact ⟨⟨x, hx⟩, by simpa [LinearMap.mem_ker] using hq, rfl⟩
  have hk' := (Submodule.equivMapOfInjective _ (LinearMap.ker H.mulVecLin).injective_subtype
    (LinearMap.ker (Q.mulVecLin.domRestrict (LinearMap.ker H.mulVecLin)))).finrank_eq
  rw [hmap] at hk'
  unfold delta; rw [Matrix.rank, Matrix.rank]
  omega

/-! ### L06 / L07: representation-independent information bound over F₂ -/

/-- L06: any exact supplementary code E (arbitrary, nonlinear) with decoder D(Hx, E x) = Qx needs b ≥ δ(Q|H) bits.
Assumption: the decoder sees only Hx and E x. -/
theorem info_lower_bound [DecidableEq n] (H : Matrix m n (ZMod 2)) (Q : Matrix m' n (ZMod 2)) (b : ℕ)
    (E : (n → ZMod 2) → (Fin b → Bool)) (D : (m → ZMod 2) → (Fin b → Bool) → (m' → ZMod 2))
    (hD : ∀ x, D (H *ᵥ x) (E x) = Q *ᵥ x) : delta H Q ≤ b := by
  classical
  set W := (LinearMap.ker H.mulVecLin).map Q.mulVecLin
  have hpre : ∀ w : W, ∃ x, H *ᵥ x = 0 ∧ Q *ᵥ x = w := by
    rintro ⟨w, hw⟩; obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.1 hw
    exact ⟨x, by simpa [LinearMap.mem_ker] using hx, rfl⟩
  let g : W → (Fin b → Bool) := fun w => E (hpre w).choose
  have hg : Function.Injective g := by
    intro w w' h
    have a := hD (hpre w).choose; have a' := hD (hpre w').choose
    rw [(hpre w).choose_spec.1, (hpre w).choose_spec.2] at a
    rw [(hpre w').choose_spec.1, (hpre w').choose_spec.2] at a'
    exact Subtype.ext (a.symm.trans ((congrArg (D 0) h).trans a'))
  have hc := Fintype.card_le_of_injective g hg
  rw [Module.card_eq_pow_finrank (K := ZMod 2) (V := W), Fintype.card_fun, Fintype.card_bool,
    Fintype.card_fin, ZMod.card] at hc
  rw [delta_eq_ker_image]
  exact (Nat.pow_le_pow_iff_right (by norm_num)).1 hc

/-- L07: a linear supplementary code with exactly δ(Q|H) rows exists, and Q is a linear function of (Hx, Ex). -/
theorem info_achievable (H : Matrix m n K) (Q : Matrix m' n K) :
    ∃ Em : Matrix (Fin (delta H Q)) n K, ∃ C : Matrix m' (m ⊕ Fin (delta H Q)) K, Q = C * fromRows H Em := by
  classical
  set U := cs Hᵀ; set W := (cs Qᵀ).map U.mkQ
  have hd : finrank K W = delta H Q := (delta_eq_quot H Q).symm
  let bW := (Module.finBasis K W).reindex (finCongr hd)
  have hlift : ∀ i, ∃ v ∈ cs Qᵀ, U.mkQ v = (bW i : _) := fun i => Submodule.mem_map.1 (bW i).2
  let v : Fin (delta H Q) → (n → K) := fun i => (hlift i).choose
  let Em : Matrix (Fin (delta H Q)) n K := fun i => v i
  -- every row of Q lies in span(rows H ∪ rows Em)
  have hrow : ∀ k, Q k ∈ span K (Set.range (fromRows H Em)) := by
    intro k
    have hq : Q k ∈ cs Qᵀ := subset_span ⟨k, by ext; simp [Matrix.col]⟩
    have hmem : (⟨U.mkQ (Q k), Submodule.mem_map_of_mem hq⟩ : W) ∈ span K (Set.range bW) := by
      rw [bW.span_eq]; trivial
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun K).1 hmem
    have hc' : U.mkQ (Q k - ∑ i, c i • v i) = 0 := by
      have := congrArg Subtype.val hc
      simp only [Submodule.coe_sum, Submodule.coe_smul] at this
      rw [map_sub, map_sum]; simp only [map_smul, v, fun i => (hlift i).choose_spec.2]; rw [this, sub_self]
    have hU : Q k - ∑ i, c i • v i ∈ U := (Submodule.Quotient.mk_eq_zero U).1 hc'
    have hUs : U ≤ span K (Set.range (fromRows H Em)) := by
      apply span_le.2; rintro _ ⟨j, rfl⟩; exact subset_span ⟨Sum.inl j, by ext; simp [Matrix.col]⟩
    have hv : ∑ i, c i • v i ∈ span K (Set.range (fromRows H Em)) :=
      Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (subset_span ⟨Sum.inr i, rfl⟩)
    simpa using Submodule.add_mem _ (hUs hU) hv
  choose C hC using fun k => (Submodule.mem_span_range_iff_exists_fun K).1 (hrow k)
  refine ⟨Em, Matrix.of C, ?_⟩
  ext k j; rw [← hC k]; simp [Matrix.mul_apply, Finset.sum_apply]

/-! ### L01 / L02: projection and minimal factorization -/

/-- L01 (UCRPML-1): ρ_Q = rank(L A R) ≤ min(rank L, rank A, rank R). -/
theorem projection_law {a b : Type*} [Fintype a] [Fintype b] (L : Matrix a m K) (A : Matrix m n K) (R : Matrix n b K) :
    (L * A * R).rank ≤ A.rank ∧ (L * A * R).rank ≤ L.rank ∧ (L * A * R).rank ≤ R.rank :=
  ⟨(rank_mul_le_left _ _).trans (rank_mul_le_right _ _), (rank_mul_le_left _ _).trans (rank_mul_le_left _ _),
   rank_mul_le_right _ _⟩

/-- L02 (UCRPML-3), lower half: any factorization A = B C with inner dimension k has rank A ≤ k. -/
theorem factor_lower (A : Matrix m n K) (k : ℕ) (B : Matrix m (Fin k) K) (C : Matrix (Fin k) n K) (h : A = B * C) :
    A.rank ≤ k := by
  rw [h]; exact (rank_mul_le_right _ _).trans (by simpa using rank_le_card_height C)

/-- L02, upper half: a factorization with inner dimension exactly rank A exists. -/
theorem factor_exists (A : Matrix m n K) :
    ∃ B : Matrix m (Fin A.rank) K, ∃ C : Matrix (Fin A.rank) n K, A = B * C := by
  classical
  -- A = A·I = (Aᵀ)ᵀ; columns of A lie in cs A, which has a basis of size rank A
  let bs := (Module.finBasis K (cs A)).reindex (finCongr (rank_eq_cs A).symm)
  have hcol : ∀ j, A.col j ∈ cs A := fun j => subset_span ⟨j, rfl⟩
  refine ⟨Matrix.of fun i k => (bs k : m → K) i, Matrix.of fun k j => bs.repr ⟨A.col j, hcol j⟩ k, ?_⟩
  ext i j
  have := congrArg (fun v : cs A => (v : m → K) i) (bs.sum_repr ⟨A.col j, hcol j⟩)
  simp only [Submodule.coe_sum, Submodule.coe_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
  rw [Matrix.mul_apply]; simp only [Matrix.of_apply, Matrix.col, transpose_apply] at this ⊢
  rw [← this]; exact Finset.sum_congr rfl fun k _ => mul_comm _ _

/-! ### UCGRL-3 / UCRPML-2: monotonicity of submatrices, deficit -/
theorem submatrix_mono {m₀ n₀ : Type*} [Fintype n₀] (A : Matrix m n K) (r : m₀ → m) (c : n₀ → n) :
    (A.submatrix r c).rank ≤ A.rank := rank_submatrix_le A r c

/-! ### UCGRL-2: basis-free two-sided growth; interaction term ι ≥ 0 -/

/-- For S ≤ T and linear f: dim T − dim S ≥ dim f(T) − dim f(S). -/
theorem quot_map_le {V V' : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    [AddCommGroup V'] [Module K V'] [FiniteDimensional K V'] (f : V →ₗ[K] V') (S T : Submodule K V) (h : S ≤ T) :
    finrank K (T.map f) + finrank K S ≤ finrank K T + finrank K (S.map f) := by
  have a := finrank_eq_add_quot S T h
  have b := finrank_eq_add_quot (S.map f) (T.map f) (Submodule.map_mono h)
  have hq : (T.map f).map (S.map f).mkQ = (T.map S.mkQ).map (S.mapQ (S.map f) f (Submodule.le_comap_map f S)) := by
    rw [← Submodule.map_comp, ← Submodule.map_comp]; congr 1
  have c : finrank K ((T.map f).map (S.map f).mkQ) ≤ finrank K (T.map S.mkQ) := by
    rw [hq]; exact finrank_map_le _ _
  omega

theorem cs_submatrix_inl {p : Type*} (N : Matrix (m ⊕ m') p K) :
    cs (N.submatrix Sum.inl id) = (cs N).map (LinearMap.funLeft K K Sum.inl) := by
  unfold cs; rw [Submodule.map_span]; congr 1
  ext v; constructor
  · rintro ⟨j, rfl⟩; exact ⟨N.col j, ⟨j, rfl⟩, by ext i; simp [Matrix.col, LinearMap.funLeft_apply]⟩
  · rintro ⟨_, ⟨j, rfl⟩, rfl⟩; exact ⟨j, by ext i; simp [Matrix.col, LinearMap.funLeft_apply]⟩

/-- UCGRL-2 (basis-free): ρ(A') = ρ(A) + b + c + ι with b = ρ[A|B] − ρ(A), c = ρ[A;C] − ρ(A), ι ≥ 0.
Equivalently ρ(A') + ρ(A) ≥ ρ[A|B] + ρ[A;C]. M : full matrix, A = top-left block. -/
theorem two_sided [DecidableEq m] [DecidableEq n] (M : Matrix (m ⊕ m') (n ⊕ n') K) :
    (M.submatrix Sum.inl id).rank + (M.submatrix id Sum.inl).rank ≤ M.rank + (M.submatrix Sum.inl Sum.inl).rank := by
  let π : ((m ⊕ m') → K) →ₗ[K] (m → K) := LinearMap.funLeft K K Sum.inl
  have hle : cs (M.submatrix id Sum.inl) ≤ cs M := by
    apply span_le.2; rintro _ ⟨j, rfl⟩; exact subset_span ⟨Sum.inl j, by ext i; simp [Matrix.col]⟩
  have key := quot_map_le π _ _ hle
  have e1 : (M.submatrix Sum.inl Sum.inl) = (M.submatrix id Sum.inl).submatrix Sum.inl id := rfl
  rw [rank_eq_cs (M.submatrix Sum.inl id), rank_eq_cs (M.submatrix id Sum.inl), rank_eq_cs M,
    e1, rank_eq_cs, cs_submatrix_inl, cs_submatrix_inl]
  omega

/-! ### UCGRL-7: atomic rank change (one entry, one row/column) -/
theorem rank_add_le [DecidableEq n] (A E : Matrix m n K) : (A + E).rank ≤ A.rank + E.rank := by
  rw [Matrix.rank, Matrix.rank, Matrix.rank]
  refine (Submodule.finrank_mono ?_).trans (Submodule.finrank_add_le_finrank_add_finrank _ _)
  rintro _ ⟨v, rfl⟩
  rw [Matrix.mulVecLin_apply, Matrix.add_mulVec]
  exact Submodule.add_mem_sup (LinearMap.mem_range_self A.mulVecLin v) (LinearMap.mem_range_self E.mulVecLin v)

/-- Atomic change: a rank-one update u vᵀ (one entry: u = e_i·c, v = e_j; one row: u = e_i; one column: v = e_j)
changes the rank by at most 1. -/
theorem rank_one_update [DecidableEq n] (A : Matrix m n K) (u : m → K) (v : n → K) :
    (A + vecMulVec u v).rank ≤ A.rank + 1 ∧ A.rank ≤ (A + vecMulVec u v).rank + 1 := by
  refine ⟨(rank_add_le _ _).trans (Nat.add_le_add_left (rank_vecMulVec_le u v) _), ?_⟩
  have e : A = (A + vecMulVec u v) + vecMulVec (-u) v := by ext i j; simp [vecMulVec_apply]
  have := rank_add_le (A + vecMulVec u v) (vecMulVec (-u) v)
  rw [← e] at this; have := rank_vecMulVec_le (-u) v; omega

theorem single_eq_vecMulVec [DecidableEq m] [DecidableEq n] (i : m) (j : n) (c : K) :
    Matrix.single i j c = vecMulVec (Pi.single i c) (Pi.single j 1) := by
  ext a b; rw [Matrix.single_apply, vecMulVec_apply]
  by_cases ha : i = a <;> by_cases hb : j = b
  · subst ha; subst hb; simp
  · simp [ha, hb, Pi.single_apply, Ne.symm hb]
  · simp [ha, Pi.single_apply, Ne.symm ha]
  · simp [ha, Pi.single_apply, Ne.symm ha]

/-! ### UCGRL-6/7, UCRPML-6/7: rank variation along a sequence (pure arithmetic) -/
def Pos (ρ : ℕ → ℕ) (T : ℕ) : ℕ := ∑ t ∈ Finset.range T, (ρ (t + 1) - ρ t)
def Neg (ρ : ℕ → ℕ) (T : ℕ) : ℕ := ∑ t ∈ Finset.range T, (ρ t - ρ (t + 1))

/-- UCGRL-6 regeneration equation: ρ_T + L_T = ρ_0 + P_T (in ℕ; i.e. ρ_T − ρ_0 = P_T − L_T). -/
theorem regeneration_eq (ρ : ℕ → ℕ) (T : ℕ) : ρ T + Neg ρ T = ρ 0 + Pos ρ T := by
  induction T with
  | zero => simp [Pos, Neg]
  | succ T ih => simp only [Pos, Neg, Finset.sum_range_succ] at ih ⊢; omega

/-- UCGRL-7: if every step changes ρ by at most 1, then the number of steps M ≥ P_M + L_M. -/
theorem atomic_bound (ρ : ℕ → ℕ) (M : ℕ) (h : ∀ t < M, ρ (t + 1) ≤ ρ t + 1 ∧ ρ t ≤ ρ (t + 1) + 1) :
    Pos ρ M + Neg ρ M ≤ M := by
  induction M with
  | zero => simp [Pos, Neg]
  | succ M ih =>
    have := ih (fun t ht => h t (by omega)); have hM := h M (by omega)
    simp only [Pos, Neg, Finset.sum_range_succ] at this ⊢; omega

theorem neg_ge (ρ : ℕ → ℕ) (s : ℕ) : ρ 0 - ρ s ≤ Neg ρ s := by
  induction s with
  | zero => simp
  | succ s ih => simp only [Neg, Finset.sum_range_succ] at ih ⊢; omega

theorem neg_mono (ρ : ℕ → ℕ) {s T : ℕ} (h : s ≤ T) : Neg ρ s ≤ Neg ρ T :=
  Finset.sum_le_sum_of_subset (Finset.range_subset_range.2 h)

/-- UCGRL-7 full cycle: ρ_M = ρ_0 and some intermediate loss λ ⇒ M ≥ 2λ (λ = lam). -/
theorem cycle_bound (ρ : ℕ → ℕ) (M s lam : ℕ) (hs : s ≤ M) (hl : ρ s + lam ≤ ρ 0) (hc : ρ M = ρ 0)
    (h : ∀ t < M, ρ (t + 1) ≤ ρ t + 1 ∧ ρ t ≤ ρ (t + 1) + 1) : 2 * lam ≤ M := by
  have a := atomic_bound ρ M h; have b := regeneration_eq ρ M
  have c := neg_ge ρ s; have d := neg_mono ρ hs
  omega

/-- UCRPML-6: cumulative innovation telescopes for monotone ρ (ρ_t = rank H_t). -/
theorem cumulative_innovation (ρ : ℕ → ℕ) (hm : Monotone ρ) (T : ℕ) : Pos ρ T = ρ T - ρ 0 := by
  have h1 := regeneration_eq ρ T
  have hn : Neg ρ T = 0 := Finset.sum_eq_zero fun t _ => by have := hm (Nat.le_add_right t 1); omega
  omega

/-- UCRPML-7: projection change, dim U' − dim U = I − L with I = dim U' − dim(U ∩ U'), L = dim U − dim(U ∩ U'). -/
theorem projection_change {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V] (U U' : Submodule K V) :
    (finrank K U' : ℤ) - finrank K U =
      ((finrank K U' : ℤ) - finrank K ↥(U ⊓ U')) - ((finrank K U : ℤ) - finrank K ↥(U ⊓ U')) := by ring

/-- The innovation I equals δ(U' | U) = dim((U + U')/U) (link to UCRPML-4). -/
theorem innovation_eq_quot {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V] (U U' : Submodule K V) :
    finrank K U' - finrank K ↥(U ⊓ U') = finrank K (U'.map U.mkQ) := by
  have := finrank_sup_eq_add_quot U U'; have := finrank_sup_add_finrank_inf_eq U U'; omega

/-! ### L10 / L11: rank of an equality-JOIN matrix -/
section Join
variable {κ : Type*} [DecidableEq κ]

/-- JOIN matrix with SQL NULL = `none` (never equal). -/
def joinMat (kL : m → Option κ) (kR : n → Option κ) : Matrix m n K :=
  fun i j => if ∃ k, kL i = some k ∧ kR j = some k then 1 else 0

/-- common non-null keys -/
def Common (kL : m → Option κ) (kR : n → Option κ) : Type _ :=
  {k : κ // (∃ i, kL i = some k) ∧ ∃ j, kR j = some k}

/-- L10: rank(A_JOIN) = number of common non-null keys (any field). -/
theorem join_rank (kL : m → Option κ) (kR : n → Option κ) [Fintype (Common kL kR)] :
    (joinMat (K := K) kL kR).rank = Fintype.card (Common kL kR) := by
  classical
  apply le_antisymm
  · -- factorization through the common keys
    let B : Matrix m (Common kL kR) K := Matrix.of fun i k => if kL i = some k.1 then 1 else 0
    let C : Matrix (Common kL kR) n K := Matrix.of fun k j => if kR j = some k.1 then 1 else 0
    have : joinMat (K := K) kL kR = B * C := by
      ext i j; simp only [joinMat, B, C, Matrix.mul_apply, Matrix.of_apply]
      by_cases h : ∃ k, kL i = some k ∧ kR j = some k
      · obtain ⟨k, hk1, hk2⟩ := h
        rw [if_pos ⟨k, hk1, hk2⟩, Finset.sum_eq_single ⟨k, ⟨i, hk1⟩, ⟨j, hk2⟩⟩]
        · simp [hk1, hk2]
        · intro k' _ hk'; simp only [mul_ite, mul_one, mul_zero]
          split_ifs with h1 h2 <;> try rfl
          exact absurd (Subtype.ext (Option.some_injective _ (h2.symm.trans hk1))) hk'
        · intro h; exact absurd (Finset.mem_univ _) h
      · rw [if_neg h]; symm; apply Finset.sum_eq_zero; intro k _
        split_ifs with h1 h2 <;> simp_all
    rw [this]; exact (rank_mul_le_right _ _).trans (rank_le_card_height C)
  · -- identity submatrix on representatives
    choose ri hri using fun k : Common kL kR => k.2.1
    choose rj hrj using fun k : Common kL kR => k.2.2
    have hsub : (joinMat (K := K) kL kR).submatrix ri rj = 1 := by
      ext k l; simp only [submatrix_apply, joinMat, Matrix.one_apply, hri, hrj]
      by_cases h : k = l
      · subst h; simp
      · rw [if_neg h, if_neg]; rintro ⟨x, h1, h2⟩
        exact h (Subtype.ext ((Option.some_injective _ h1).trans (Option.some_injective _ h2).symm))
    have := rank_submatrix_le (joinMat (K := K) kL kR) ri rj
    rwa [hsub, rank_one] at this

/-- Multiplicity form: ρ_JOIN = #{k : c_L k > 0 ∧ c_R k > 0}. -/
def rhoCount [Fintype κ] (cL cR : κ → ℕ) : ℕ := (Finset.univ.filter fun k => 0 < cL k ∧ 0 < cR k).card

/-- L11: inserting one left row with key k (c_L' = c_L + e_k): Δρ = 1 iff c_L k = 0 ∧ c_R k > 0, else 0.
Deletion is the same statement read backwards (c_L = c_L' − e_k): ρ drops iff the last representative of k goes and c_R k > 0. -/
theorem join_insert [Fintype κ] (cL cR : κ → ℕ) (k : κ) :
    rhoCount (Function.update cL k (cL k + 1)) cR =
      rhoCount cL cR + (if cL k = 0 ∧ 0 < cR k then 1 else 0) := by
  classical
  simp only [rhoCount, Finset.card_filter]
  rw [Fintype.sum_eq_add_sum_compl k, Fintype.sum_eq_add_sum_compl k (fun x => if 0 < cL x ∧ 0 < cR x then 1 else 0)]
  have hrest : ∑ x ∈ ({k}ᶜ : Finset κ), (if 0 < Function.update cL k (cL k + 1) x ∧ 0 < cR x then 1 else 0) =
      ∑ x ∈ ({k}ᶜ : Finset κ), (if 0 < cL x ∧ 0 < cR x then 1 else 0) :=
    Finset.sum_congr rfl fun x hx => by rw [Function.update_of_ne (by simpa using hx)]
  rw [hrest, Function.update_self]
  split_ifs <;> omega
end Join

/-! ### L12 (UCGRL-8 / UCRPML-9): disjointness matrix over F₂ -/
section Disj
variable (k : ℕ)
abbrev Vk := Fin k → Bool

/-- D x y = 1 iff supp x ∩ supp y = ∅, as a tensor power of [[1,1],[1,0]]. -/
def d2 (a b : Bool) : ZMod 2 := if a && b then 0 else 1
def e2 (a b : Bool) : ZMod 2 := if !a && !b then 0 else 1  -- inverse of d2: [[0,1],[1,1]]
def Dm : Matrix (Vk k) (Vk k) (ZMod 2) := fun x y => ∏ i, d2 (x i) (y i)
def Em : Matrix (Vk k) (Vk k) (ZMod 2) := fun x y => ∏ i, e2 (x i) (y i)

theorem Dm_disj (x y : Vk k) : Dm k x y = if ∀ i, ¬(x i = true ∧ y i = true) then 1 else 0 := by
  unfold Dm d2
  rw [show (∏ i, if (x i && y i) then (0 : ZMod 2) else 1) = ∏ i, if ¬(x i = true ∧ y i = true) then 1 else 0 from
    Finset.prod_congr rfl fun i _ => by cases x i <;> cases y i <;> rfl]
  rw [Fintype.prod_boole]; congr

theorem Dm_mul_Em : Dm k * Em k = 1 := by
  ext x z
  simp only [Dm, Em, Matrix.mul_apply, Matrix.one_apply]
  rw [show (∑ y : Vk k, (∏ i, d2 (x i) (y i)) * ∏ i, e2 (y i) (z i)) =
      ∑ y : Vk k, ∏ i, d2 (x i) (y i) * e2 (y i) (z i) from
    Finset.sum_congr rfl fun y _ => (Finset.prod_mul_distrib).symm]
  rw [← Fintype.prod_sum (fun i b => d2 (x i) b * e2 b (z i))]
  · have hl : ∀ a c : Bool, (∑ b : Bool, d2 a b * e2 b c) = if a = c then 1 else 0 := by decide
    rw [Finset.prod_congr rfl fun i _ => hl (x i) (z i)]
    by_cases h : x = z
    · subst h; simp
    · rw [if_neg h]; obtain ⟨i, hi⟩ : ∃ i, x i ≠ z i := by by_contra hc; push Not at hc; exact h (funext hc)
      exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)

theorem Dm_rank : (Dm k).rank = 2 ^ k := by
  rw [rank_of_isUnit (Dm k) ((Matrix.isUnit_iff_isUnit_det _).2 (Matrix.isUnit_det_of_right_inverse (Dm_mul_Em k)))]; simp

/-- Cut matrix of the overlap graph: rows (x,0), x ≠ 0; columns (y,1); adjacent iff supp x ∩ supp y ≠ ∅. -/
def Lcut : Matrix {x : Vk k // x ≠ 0} (Vk k) (ZMod 2) := fun x y => if ∀ i, ¬(x.1 i = true ∧ y i = true) then 0 else 1

/-- L12: ρ(L) = 2^k − 1 = 2^(m−1) − 1 for m = k + 1 (full row rank). -/
theorem Lcut_rank : (Lcut k).rank = 2 ^ k - 1 := by
  classical
  -- Lcut = S * Dm with S x x' = [x' = 0] + [x' = x]  (over F₂, 1 − D x y = D 0 y + D x y)
  let S : Matrix {x : Vk k // x ≠ 0} (Vk k) (ZMod 2) := fun x x' => (if x' = 0 then 1 else 0) + (if x' = x.1 then 1 else 0)
  have hS : Lcut k = S * Dm k := by
    ext x y
    rw [Matrix.mul_apply]
    simp only [Lcut, S, add_mul, Finset.sum_add_distrib, ite_mul, one_mul, zero_mul,
      Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    rw [Dm_disj, Dm_disj]
    have h0 : ∀ i, ¬((0 : Vk k) i = true ∧ y i = true) := by intro i; simp
    rw [if_pos h0]; split_ifs <;> decide
  have hrank : (S * Dm k).rank = S.rank :=
    rank_mul_eq_left_of_isUnit_det _ _ (Matrix.isUnit_det_of_right_inverse (Dm_mul_Em k))
  have hcard : Fintype.card {x : Vk k // x ≠ 0} = 2 ^ k - 1 := by
    rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin]
  rw [hS, hrank]
  apply le_antisymm
  · exact (rank_le_card_height S).trans hcard.le
  · have hsub : S.submatrix id (Subtype.val : {x : Vk k // x ≠ 0} → Vk k) = (1 : Matrix {x : Vk k // x ≠ 0} {x : Vk k // x ≠ 0} (ZMod 2)) := by
      ext x x'
      show S x x'.1 = (1 : Matrix {x : Vk k // x ≠ 0} {x : Vk k // x ≠ 0} (ZMod 2)) x x'
      rw [Matrix.one_apply]; simp only [S, if_neg x'.2, zero_add]
      by_cases h : x = x'
      · subst h; simp
      · rw [if_neg (fun e => h (Subtype.ext e.symm)), if_neg h]
    have := rank_submatrix_le S id (Subtype.val : {x : Vk k // x ≠ 0} → Vk k)
    rw [hsub, rank_one, hcard] at this; exact this
end Disj

/-! ## CRGDL (T134): stage cost in the rank-one-update model R1 -/
section CRGDL

/-- L04/L05: T rank-one updates change the rank by at most T (both directions). -/
theorem stage_lower [DecidableEq n] (A : Matrix m n K) (u : ℕ → m → K) (v : ℕ → n → K) (T : ℕ) :
    (A + ∑ i ∈ Finset.range T, vecMulVec (u i) (v i)).rank ≤ A.rank + T ∧
    A.rank ≤ (A + ∑ i ∈ Finset.range T, vecMulVec (u i) (v i)).rank + T := by
  induction T with
  | zero => simp
  | succ T ih =>
    rw [Finset.sum_range_succ, ← add_assoc]
    have h := rank_one_update (A + ∑ i ∈ Finset.range T, vecMulVec (u i) (v i)) (u T) (v T)
    omega

/-- Exact optimum, upper half: every matrix is a sum of `rank` rank-one matrices. -/
theorem rank_one_decomp (M : Matrix m n K) :
    ∃ u : Fin M.rank → m → K, ∃ v : Fin M.rank → n → K, M = ∑ i, vecMulVec (u i) (v i) := by
  obtain ⟨B, C, h⟩ := factor_exists M
  refine ⟨fun i r => B r i, fun i c => C i c, ?_⟩
  ext r c
  rw [show M r c = (B * C) r c by rw [← h]]
  simp [Matrix.mul_apply, vecMulVec_apply, Matrix.sum_apply]

/-- Exact optimum, lower half: any representation of B − A by T rank-one updates has T ≥ rank (B − A). -/
theorem min_updates_lower [DecidableEq n] (A B : Matrix m n K) (u : ℕ → m → K) (v : ℕ → n → K) (T : ℕ)
    (h : B = A + ∑ i ∈ Finset.range T, vecMulVec (u i) (v i)) : (B - A).rank ≤ T := by
  have e : B - A = 0 + ∑ i ∈ Finset.range T, vecMulVec (u i) (v i) := by rw [h]; abel
  have := (stage_lower (0 : Matrix m n K) u v T).1
  rw [← e] at this; simpa using this

/-- L06: speed bound v = 1/T ≤ c/a from T ≥ a/c. -/
theorem speed_bound (a c T : ℝ) (ha : 0 < a) (hc : 0 < c) (hT : a / c ≤ T) : 1 / T ≤ c / a := by
  have hp : 0 < a / c := div_pos ha hc
  calc 1 / T ≤ 1 / (a / c) := one_div_le_one_div_of_le hp hT
    _ = c / a := by rw [one_div_div]

/-- L07: ρ_k = 2^k − 1 gives a_ρ(k) = 2^k. -/
theorem exp_sprout (k : ℕ) : (2 ^ (k + 1) - 1) - (2 ^ k - 1) = 2 ^ k := by
  have : 1 ≤ 2 ^ k := Nat.one_le_two_pow; rw [pow_succ]; omega

/-- L08: cumulative development time: per-stage bound ρ(k+1) ≤ ρ k + T k sums up. -/
theorem cumulative_time (ρ T : ℕ → ℕ) (K : ℕ) (h : ∀ k < K, ρ (k + 1) ≤ ρ k + T k) :
    ρ K ≤ ρ 0 + ∑ k ∈ Finset.range K, T k := by
  induction K with
  | zero => simp
  | succ K ih =>
    rw [Finset.sum_range_succ]
    have := ih (fun k hk => h k (by omega)); have := h K (by omega); omega

/-- L11 (sufficient condition for real slowdown): if the next stage needs more new rank than the
current stage costs, the next stage is strictly more expensive (for any T with T ≥ a). -/
theorem slowdown_suff (a T : ℕ → ℕ) (k : ℕ) (hlow : a (k + 1) ≤ T (k + 1)) (hs : T k < a (k + 1)) :
    T k < T (k + 1) := lt_of_lt_of_le hs hlow

/-- L11 (the lower bound alone does not force slowdown): T ≥ a and ρ increasing, yet T decreases. -/
theorem lower_bound_not_slowdown :
    ∃ ρ T : ℕ → ℕ, (∀ k, ρ k < ρ (k + 1)) ∧ (∀ k, ρ (k + 1) - ρ k ≤ T k) ∧ T 1 < T 0 :=
  ⟨fun k => if k = 0 then 0 else k + 4, fun k => if k = 0 then 5 else 1,
    fun k => by rcases k with _ | k <;> simp, fun k => by rcases k with _ | k <;> simp, by simp⟩

/-- L12 (constant rank, growing explicit size): the all-ones d×d matrix has rank ≤ 1 for every d. -/
theorem allOnes_rank_le (d : ℕ) [DecidableEq (Fin d)] :
    (Matrix.of fun (_ : Fin d) (_ : Fin d) => (1 : K)).rank ≤ 1 := by
  have : (Matrix.of fun (_ : Fin d) (_ : Fin d) => (1 : K)) = vecMulVec (fun _ => 1) (fun _ => 1) := by
    ext i j; simp [vecMulVec_apply]
  rw [this]; exact rank_vecMulVec_le _ _

end CRGDL

/-! ## URMGL (T135): OR aggregation and exact navigation overlay -/
section URMGL

def Aor : Matrix (Fin 4) (Fin 3) (ZMod 2) := !![1,0,1;0,1,1;1,0,1;0,1,1]
def Aor' : Matrix (Fin 3) (Fin 3) (ZMod 2) := !![1,1,1;1,0,1;0,1,1]

/-- L07: OR of the first two rows of `Aor` gives `Aor'` (entrywise max over {0,1}). -/
theorem Aor'_is_or : (∀ j, Aor' 0 j = max (Aor 0 j).val (Aor 1 j).val) ∧ (∀ i : Fin 2, ∀ j, Aor' i.succ j = Aor (i.succ.succ) j) := by
  constructor <;> decide

theorem Aor'_rank : Aor'.rank = 3 := by
  have h : Aor'.det = 1 := by simp [Aor', Matrix.det_fin_three]
  rw [rank_of_isUnit _ ((Matrix.isUnit_iff_isUnit_det _).2 (by rw [h]; exact isUnit_one))]; simp

theorem Aor_rank_le : Aor.rank ≤ 2 := by
  have e : Aor = (!![1,0;0,1;1,0;0,1] : Matrix (Fin 4) (Fin 2) (ZMod 2)) * (!![1,0,1;0,1,1] : Matrix (Fin 2) (Fin 3) (ZMod 2)) := by decide
  rw [e]; exact (rank_mul_le_left _ _).trans (by simpa using rank_le_card_width (!![1,0;0,1;1,0;0,1] : Matrix (Fin 4) (Fin 2) (ZMod 2)))

/-- L07: the coarser OR-aggregated matrix has strictly larger F₂ rank. -/
theorem or_aggregation_raises_rank : Aor.rank < Aor'.rank := by rw [Aor'_rank]; have := Aor_rank_le; omega

/-- Entrywise OR over F₂: a ∨ b = a + b + a·b. -/
def orv {ι : Type*} (a b : ι → ZMod 2) : ι → ZMod 2 := a + b + a * b

/-- General OR-rank theorem (row space form): replacing rows a, b by a ∨ b raises the rank by at most 1. -/
theorem or_merge_le {ι : Type*} [Fintype ι] (a b : ι → ZMod 2) (S : Set (ι → ZMod 2)) :
    finrank (ZMod 2) (span (ZMod 2) (insert (orv a b) S)) ≤ finrank (ZMod 2) (span (ZMod 2) (insert a (insert b S))) + 1 := by
  rw [Submodule.span_insert]
  have h1 : finrank (ZMod 2) (span (ZMod 2) ({orv a b} : Set (ι → ZMod 2))) ≤ 1 :=
    (finrank_span_le_card ({orv a b} : Set (ι → ZMod 2))).trans (by simp)
  have h2 : span (ZMod 2) S ≤ span (ZMod 2) (insert a (insert b S)) :=
    span_mono ((Set.subset_insert _ _).trans (Set.subset_insert _ _))
  have := Submodule.finrank_add_le_finrank_add_finrank (span (ZMod 2) ({orv a b} : Set (ι → ZMod 2))) (span (ZMod 2) S)
  have := Submodule.finrank_mono h2; omega

/-- Disjoint supports: OR = XOR is linear, so the merge cannot raise the rank. -/
theorem or_merge_disjoint {ι : Type*} [Fintype ι] (a b : ι → ZMod 2) (S : Set (ι → ZMod 2)) (h : a * b = 0) :
    finrank (ZMod 2) (span (ZMod 2) (insert (orv a b) S)) ≤ finrank (ZMod 2) (span (ZMod 2) (insert a (insert b S))) := by
  apply Submodule.finrank_mono; rw [span_le]
  intro x hx
  rcases hx with rfl | hx
  · rw [orv, h, add_zero]
    exact add_mem (subset_span (Set.mem_insert _ _)) (subset_span (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))
  · exact subset_span (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ hx))

end URMGL

/-- Weighted reachability with exact cost: `Reach R x y c` iff some walk from x to y has total weight c. -/
inductive Reach {V : Type*} (R : V → V → ℕ → Prop) : V → V → ℕ → Prop
  | refl (x : V) : Reach R x x 0
  | step {x y z : V} {w c : ℕ} : R x y w → Reach R y z c → Reach R x z (w + c)

theorem Reach.trans {V : Type*} {R : V → V → ℕ → Prop} {x y z : V} {a b : ℕ} (h1 : Reach R x y a) (h2 : Reach R y z b) :
    Reach R x z (a + b) := by
  revert h2
  induction h1 with
  | refl x => intro h2; simpa using h2
  | step e _ ih => intro h2; rw [add_assoc]; exact .step e (ih h2)

theorem Reach.mono {V : Type*} {R S : V → V → ℕ → Prop} (h : ∀ x y w, R x y w → S x y w) {x y : V} {c : ℕ}
    (r : Reach R x y c) : Reach S x y c := by
  induction r with
  | refl x => exact .refl x
  | step e _ ih => exact .step (h _ _ _ e) ih

section Overlay
variable {V ι : Type*} (E : V → V → ℕ → Prop) (cell : V → ι) (B : Set V)

/-- Edges inside one cell of the partition `cell`. -/
def inCell (k : ι) : V → V → ℕ → Prop := fun u v w => E u v w ∧ cell u = k ∧ cell v = k

/-- L11 overlay: cross-cell edges kept; inside each cell, boundary-to-boundary shortcuts of every internal walk cost. -/
def overlay : V → V → ℕ → Prop := fun u v w =>
  (E u v w ∧ cell u ≠ cell v) ∨ (u ∈ B ∧ v ∈ B ∧ cell u = cell v ∧ Reach (inCell E cell (cell u)) u v w)

theorem inCell_end {k : ι} {x y : V} {w : ℕ} (r : Reach (inCell E cell k) x y w) (hx : cell x = k) : cell y = k := by
  revert hx
  induction r with
  | refl _ => exact id
  | step e _ ih => intro _; exact ih e.2.2

theorem overlay_sound {x y : V} {w : ℕ} (r : Reach (overlay E cell B) x y w) : Reach E x y w := by
  induction r with
  | refl x => exact .refl x
  | step o _ ih =>
    rcases o with ⟨e, _⟩ | ⟨_, _, _, ri⟩
    · exact .step e ih
    · exact (Reach.mono (fun _ _ _ h => h.1) ri).trans ih

theorem overlay_complete_aux (hB : ∀ u v w, E u v w → cell u ≠ cell v → u ∈ B ∧ v ∈ B) {x t : V} {c : ℕ}
    (r : Reach E x t c) (ht : t ∈ B) :
    ∃ b c1 c2, Reach (inCell E cell (cell x)) x b c1 ∧ b ∈ B ∧ Reach (overlay E cell B) b t c2 ∧ c = c1 + c2 := by
  revert ht
  induction r with
  | refl x => intro ht; exact ⟨x, 0, 0, .refl x, ht, .refl x, rfl⟩
  | @step x y z w c' e _ ih =>
    intro ht
    obtain ⟨b, c1, c2, hi, hb, ho, rfl⟩ := ih ht
    by_cases hc : cell x = cell y
    · exact ⟨b, w + c1, c2, .step ⟨e, rfl, hc.symm⟩ (by rw [hc]; exact hi), hb, ho, by ring⟩
    · obtain ⟨hx, hy⟩ := hB _ _ _ e hc
      have hcb : cell b = cell y := inCell_end E cell hi rfl
      refine ⟨x, 0, w + (c1 + c2), .refl x, hx, ?_, by ring⟩
      have o1 : overlay E cell B x y w := Or.inl ⟨e, hc⟩
      have o2 : overlay E cell B y b c1 := Or.inr ⟨hy, hb, hcb.symm, hi⟩
      exact .step o1 (by simpa using (Reach.step o2 (Reach.refl b)).trans ho)

/-- L11 (URMGL-9): for a partition whose boundary B contains every endpoint of a cross-cell edge, the overlay has
exactly the same walk costs between boundary nodes as the original graph (both directions); hence equal distances. -/
theorem overlay_exact (hB : ∀ u v w, E u v w → cell u ≠ cell v → u ∈ B ∧ v ∈ B) {s t : V} {c : ℕ}
    (hs : s ∈ B) (ht : t ∈ B) : Reach E s t c ↔ Reach (overlay E cell B) s t c := by
  constructor
  · intro r
    obtain ⟨b, c1, c2, hi, hb, ho, rfl⟩ := overlay_complete_aux E cell B hB r ht
    have hcb : cell b = cell s := inCell_end E cell hi rfl
    simpa using (Reach.step (Or.inr ⟨hs, hb, hcb.symm, hi⟩ : overlay E cell B s b c1) (Reach.refl b)).trans ho
  · exact overlay_sound E cell B

end Overlay

end PNP001.CutRank
#print axioms PNP001.CutRank.finrank_eq_add_quot
#print axioms PNP001.CutRank.finrank_sup_eq_add_quot
#print axioms PNP001.CutRank.rank_eq_cs
#print axioms PNP001.CutRank.cs_fromCols
#print axioms PNP001.CutRank.rank_fromCols
#print axioms PNP001.CutRank.rank_fromCols_le
#print axioms PNP001.CutRank.rank_fromCols_single
#print axioms PNP001.CutRank.rank_fromRows
#print axioms PNP001.CutRank.delta_eq_quot
#print axioms PNP001.CutRank.delta_grassmann
#print axioms PNP001.CutRank.ker_fromRows
#print axioms PNP001.CutRank.delta_eq_ker_image
#print axioms PNP001.CutRank.info_lower_bound
#print axioms PNP001.CutRank.info_achievable
#print axioms PNP001.CutRank.projection_law
#print axioms PNP001.CutRank.factor_lower
#print axioms PNP001.CutRank.factor_exists
#print axioms PNP001.CutRank.submatrix_mono
#print axioms PNP001.CutRank.quot_map_le
#print axioms PNP001.CutRank.cs_submatrix_inl
#print axioms PNP001.CutRank.two_sided
#print axioms PNP001.CutRank.rank_add_le
#print axioms PNP001.CutRank.rank_one_update
#print axioms PNP001.CutRank.single_eq_vecMulVec
#print axioms PNP001.CutRank.regeneration_eq
#print axioms PNP001.CutRank.atomic_bound
#print axioms PNP001.CutRank.neg_ge
#print axioms PNP001.CutRank.neg_mono
#print axioms PNP001.CutRank.cycle_bound
#print axioms PNP001.CutRank.cumulative_innovation
#print axioms PNP001.CutRank.projection_change
#print axioms PNP001.CutRank.innovation_eq_quot
#print axioms PNP001.CutRank.join_rank
#print axioms PNP001.CutRank.join_insert
#print axioms PNP001.CutRank.Dm_disj
#print axioms PNP001.CutRank.Dm_mul_Em
#print axioms PNP001.CutRank.Dm_rank
#print axioms PNP001.CutRank.Lcut_rank
#print axioms PNP001.CutRank.stage_lower
#print axioms PNP001.CutRank.rank_one_decomp
#print axioms PNP001.CutRank.min_updates_lower
#print axioms PNP001.CutRank.speed_bound
#print axioms PNP001.CutRank.exp_sprout
#print axioms PNP001.CutRank.cumulative_time
#print axioms PNP001.CutRank.slowdown_suff
#print axioms PNP001.CutRank.lower_bound_not_slowdown
#print axioms PNP001.CutRank.allOnes_rank_le
#print axioms PNP001.CutRank.Aor'_is_or
#print axioms PNP001.CutRank.Aor'_rank
#print axioms PNP001.CutRank.Aor_rank_le
#print axioms PNP001.CutRank.or_aggregation_raises_rank
#print axioms PNP001.CutRank.or_merge_le
#print axioms PNP001.CutRank.or_merge_disjoint
#print axioms PNP001.CutRank.Reach.trans
#print axioms PNP001.CutRank.overlay_sound
#print axioms PNP001.CutRank.overlay_exact
