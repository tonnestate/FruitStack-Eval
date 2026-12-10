import Mathlib

namespace ULICCL
open Matrix

/-! ULICCL-1: Horn closure; conservative rule extensions do not change it. -/
variable {V : Type*}

/-- A Horn rule: all premises imply the conclusion. -/
structure Rule (V : Type*) where
  prem : Finset V
  concl : V

/-- Least-fixpoint closure of S under rules D. -/
inductive Cl (D : Set (Rule V)) (S : Set V) : V → Prop
  | base {v} : v ∈ S → Cl D S v
  | app (r : Rule V) : r ∈ D → (∀ p ∈ r.prem, Cl D S p) → Cl D S r.concl

theorem Cl_mono {D D' : Set (Rule V)} {S : Set V} (h : D ⊆ D') {v} (hv : Cl D S v) :
    Cl D' S v := by
  induction hv with
  | base hs => exact Cl.base hs
  | app r hr _ ih => exact Cl.app r (h hr) ih

/-- Conservative extension: every added rule whose premises are derivable already has a
derivable conclusion. Then the closure is unchanged. -/
theorem Cl_conservative {D R : Set (Rule V)} {S : Set V}
    (hR : ∀ r ∈ R, (∀ p ∈ r.prem, Cl D S p) → Cl D S r.concl) (v : V) :
    Cl (D ∪ R) S v ↔ Cl D S v := by
  constructor
  · intro hv
    induction hv with
    | base hs => exact Cl.base hs
    | app r hr _ ih =>
      rcases hr with hr | hr
      · exact Cl.app r hr ih
      · exact hR r hr ih
  · exact Cl_mono Set.subset_union_left

/-- Pure navigation links are a separate relation L that the closure never reads:
for any two link sets the closure is the same (definitional, stated for the record). -/
def ClL (D : Set (Rule V)) (_L : V → V → Prop) (S : Set V) : V → Prop := Cl D S

theorem link_invariance (D : Set (Rule V)) (L₁ L₂ : V → V → Prop) (S : Set V) :
    ClL D L₁ S = ClL D L₂ S ∧ ClL D L₁ S = Cl D S := ⟨rfl, rfl⟩

/-! ULICCL-2: counting link structures. -/
theorem count_binary (a b : ℕ) : Fintype.card (Fin a → Fin b → Bool) = 2 ^ (a * b) := by
  simp only [Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]; ring

theorem count_typed (m a b : ℕ) :
    Fintype.card (Fin m → Fin a → Fin b → Bool) = 2 ^ (m * a * b) := by
  simp only [Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]; ring

/-- at most one of m types per pair (or none) -/
theorem count_one_type (m a b : ℕ) :
    Fintype.card (Fin a → Fin b → Option (Fin m)) = (m + 1) ^ (a * b) := by
  simp only [Fintype.card_fun, Fintype.card_fin, Fintype.card_option]; ring

/-! ULICCL-3: every rank r ≤ min(a,b) is realized by a link matrix. -/
def Bm {a r : ℕ} (h : r ≤ a) : Matrix (Fin a) (Fin r) (ZMod 2) :=
  fun i k => if i = Fin.castLE h k then 1 else 0

theorem BtB {a r : ℕ} (h : r ≤ a) : (Bm h)ᵀ * Bm h = 1 := by
  ext k l
  simp only [Bm, mul_apply, transpose_apply, one_apply, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq' Finset.univ (Fin.castLE h l)]
  simp [Fin.castLE_inj, eq_comm]

def linkMat {a b r : ℕ} (ha : r ≤ a) (hb : r ≤ b) : Matrix (Fin a) (Fin b) (ZMod 2) :=
  Bm ha * (Bm hb)ᵀ

theorem linkMat_rank {a b r : ℕ} (ha : r ≤ a) (hb : r ≤ b) :
    (linkMat ha hb).rank = r := by
  apply le_antisymm
  · exact (rank_mul_le_left _ _).trans (by simpa using rank_le_width (Bm ha))
  · have e : (Bm ha)ᵀ * linkMat ha hb * Bm hb = 1 := by
      simp only [linkMat, ← Matrix.mul_assoc, BtB, Matrix.one_mul]
    calc r = (1 : Matrix (Fin r) (Fin r) (ZMod 2)).rank := by simp
      _ = _ := by rw [← e]
      _ ≤ _ := rank_mul_le_left _ _
      _ ≤ _ := rank_mul_le_right _ _

theorem free_rank_variation (a b r : ℕ) (h : r ≤ min a b) :
    ∃ A : Matrix (Fin a) (Fin b) (ZMod 2), A.rank = r :=
  ⟨linkMat (le_min_iff.mp h).1 (le_min_iff.mp h).2, linkMat_rank _ _⟩

/-! ULICCL-4: rank masking. Any dependency matrix OR-ed with the complementary links gives J. -/
def orM {m n : Type*} (A B : Matrix m n Bool) : Matrix m n Bool := fun i j => A i j || B i j

def toF2 {m n : Type*} (A : Matrix m n Bool) : Matrix m n (ZMod 2) :=
  fun i j => if A i j then 1 else 0

theorem mask_to_J {m n : Type*} (AD : Matrix m n Bool) :
    orM AD (fun i j => !AD i j) = fun _ _ => true := by
  ext i j; simp [orM]

theorem J_rank {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    (toF2 (fun (_ : Fin a) (_ : Fin b) => true)).rank = 1 := by
  have hJ : toF2 (fun (_ : Fin a) (_ : Fin b) => true) =
      (Matrix.of fun (_ : Fin a) (_ : Fin 1) => (1 : ZMod 2)) *
      (Matrix.of fun (_ : Fin 1) (_ : Fin b) => (1 : ZMod 2)) := by
    ext i j; simp [toF2, mul_apply]
  apply le_antisymm
  · rw [hJ]; exact (rank_mul_le_left _ _).trans (by simpa using rank_le_width _)
  · have e : (Matrix.of fun (_ : Fin 1) (i : Fin a) => if i = ⟨0, ha⟩ then (1 : ZMod 2) else 0) *
        toF2 (fun (_ : Fin a) (_ : Fin b) => true) *
        (Matrix.of fun (j : Fin b) (_ : Fin 1) => if j = ⟨0, hb⟩ then (1 : ZMod 2) else 0) = 1 := by
      ext x y
      rw [Fin.fin_one_eq_zero x, Fin.fin_one_eq_zero y]
      simp [toF2, mul_apply]
    calc 1 = (1 : Matrix (Fin 1) (Fin 1) (ZMod 2)).rank := by simp
      _ = _ := by rw [← e]
      _ ≤ _ := rank_mul_le_left _ _
      _ ≤ _ := rank_mul_le_right _ _

theorem rank_masking {a b : ℕ} (ha : 0 < a) (hb : 0 < b) (AD : Matrix (Fin a) (Fin b) Bool) :
    ∃ AL : Matrix (Fin a) (Fin b) Bool, (toF2 (orM AD AL)).rank = 1 :=
  ⟨fun i j => !AD i j, by rw [mask_to_J]; exact J_rank ha hb⟩

/-! ULICCL-5 (partial): adding navigation edges never removes a walk (distances can only
shrink) and never changes the closure (ULICCL-1). -/
inductive Reach {α : Type*} (E : α → α → ℕ → Prop) : α → α → ℕ → Prop
  | refl (x) : Reach E x x 0
  | step {x y z w c} : E x y w → Reach E y z c → Reach E x z (w + c)

theorem Reach_add_links {α : Type*} {E L : α → α → ℕ → Prop} {x y c}
    (h : Reach E x y c) : Reach (fun u v w => E u v w ∨ L u v w) x y c := by
  induction h with
  | refl x => exact Reach.refl x
  | step e _ ih => exact Reach.step (Or.inl e) ih


/-! ULICCL-6: universal result linking. -/
/-- nodes: inputs (inl) and result nodes (inr); one link x → f x of weight 1 -/
def resultLinks {n : ℕ} (f : (Fin n → Bool) → Bool) :
    ((Fin n → Bool) ⊕ Bool) → ((Fin n → Bool) ⊕ Bool) → ℕ → Prop :=
  fun u v w => ∃ x, u = Sum.inl x ∧ v = Sum.inr (f x) ∧ w = 1

theorem result_link_dist_one {n : ℕ} (f : (Fin n → Bool) → Bool) (x : Fin n → Bool) :
    Reach (resultLinks f) (Sum.inl x) (Sum.inr (f x)) 1 :=
  Reach.step (c := 0) ⟨x, rfl, rfl, rfl⟩ (Reach.refl _)

theorem count_boolfun (n : ℕ) : Fintype.card ((Fin n → Bool) → Bool) = 2 ^ 2 ^ n := by
  simp [Fintype.card_fun]

/-- any lossless encoding of all n-bit Boolean functions into k bits needs k ≥ 2^n -/
theorem encoding_lower (n k : ℕ) (enc : ((Fin n → Bool) → Bool) → (Fin k → Bool))
    (hinj : Function.Injective enc) : 2 ^ n ≤ k := by
  have := Fintype.card_le_of_injective enc hinj
  simp only [count_boolfun, Fintype.card_fun, Fintype.card_fin, Fintype.card_bool] at this
  exact (Nat.pow_le_pow_iff_right (by norm_num)).mp this

/-! ULICCL-7/8: fibre information, adaptive decision trees, b + r ≥ I(Q|H). -/
/-- adaptive binary decision tree of depth ≤ r; each query is an arbitrary binary question
about the unknown state x. -/
inductive DT (Ω α : Type) : ℕ → Type
  | leaf {r : ℕ} (a : α) : DT Ω α r
  | node {r : ℕ} (q : Ω → Bool) (t f : DT Ω α r) : DT Ω α (r + 1)

def DT.eval {Ω α : Type} : {r : ℕ} → DT Ω α r → Ω → α
  | _, .leaf a, _ => a
  | _, .node q t f, x => if q x then t.eval x else f.eval x

theorem DT.image_card {Ω α : Type} [Fintype Ω] [DecidableEq α] :
    ∀ {r : ℕ} (t : DT Ω α r), (Finset.univ.image t.eval).card ≤ 2 ^ r
  | _, .leaf a => by
      refine (Finset.card_le_one.mpr ?_).trans (Nat.one_le_two_pow)
      intro u hu v hv
      simp only [Finset.mem_image, DT.eval] at hu hv
      obtain ⟨_, _, rfl⟩ := hu; obtain ⟨_, _, rfl⟩ := hv; rfl
  | r + 1, .node q t f => by
      have hs : Finset.univ.image (DT.node q t f).eval ⊆
          Finset.univ.image t.eval ∪ Finset.univ.image f.eval := by
        intro v hv
        simp only [Finset.mem_image, Finset.mem_univ, true_and, DT.eval] at hv
        obtain ⟨x, rfl⟩ := hv
        by_cases h : q x <;> simp [h]
      calc _ ≤ _ := Finset.card_le_card hs
        _ ≤ _ := Finset.card_union_le _ _
        _ ≤ 2 ^ r + 2 ^ r := Nat.add_le_add (DT.image_card t) (DT.image_card f)
        _ = 2 ^ (r + 1) := by ring

/-- values of Q on the fibre H = h -/
def fibreVals {Ω 𝓗 𝓠 : Type} [Fintype Ω] [DecidableEq 𝓗] [DecidableEq 𝓠]
    (H : Ω → 𝓗) (Q : Ω → 𝓠) (h : 𝓗) : Finset 𝓠 :=
  (Finset.univ.filter (fun x => H x = h)).image Q

/-- L10/L11: b stored bits E(x) (links, addresses, results, certificates, anything) plus an
adaptive tree of depth r over the unknown state: exact reconstruction forces
|fibre values| ≤ 2^(b+r) on every fibre. -/
theorem info_lower {Ω 𝓗 𝓠 : Type} [Fintype Ω] [DecidableEq 𝓗] [DecidableEq 𝓠]
    (H : Ω → 𝓗) (Q : Ω → 𝓠) (b r : ℕ) (E : Ω → (Fin b → Bool))
    (T : 𝓗 → (Fin b → Bool) → DT Ω 𝓠 r)
    (hcorr : ∀ x, (T (H x) (E x)).eval x = Q x) (h : 𝓗) :
    (fibreVals H Q h).card ≤ 2 ^ (b + r) := by
  have hs : fibreVals H Q h ⊆
      Finset.univ.biUnion (fun e => Finset.univ.image (T h e).eval) := by
    intro v hv
    simp only [fibreVals, Finset.mem_image, Finset.mem_filter, Finset.mem_univ,
      true_and] at hv
    obtain ⟨x, hx, rfl⟩ := hv
    simp only [Finset.mem_biUnion, Finset.mem_univ, Finset.mem_image, true_and]
    exact ⟨E x, x, by rw [← hx, hcorr]⟩
  calc _ ≤ _ := Finset.card_le_card hs
    _ ≤ ∑ e : Fin b → Bool, (Finset.univ.image (T h e).eval).card := Finset.card_biUnion_le
    _ ≤ ∑ _e : Fin b → Bool, 2 ^ r := Finset.sum_le_sum (fun e _ => (T h e).image_card)
    _ = 2 ^ (b + r) := by simp [Finset.sum_const, Fintype.card_fun, pow_add]

/-- same bound in clog form: I(Q|H) = ⌈log₂ M⌉ ≤ b + r -/
theorem info_lower_clog {Ω 𝓗 𝓠 : Type} [Fintype Ω] [DecidableEq 𝓗] [DecidableEq 𝓠]
    (H : Ω → 𝓗) (Q : Ω → 𝓠) (b r : ℕ) (E : Ω → (Fin b → Bool))
    (T : 𝓗 → (Fin b → Bool) → DT Ω 𝓠 r)
    (hcorr : ∀ x, (T (H x) (E x)).eval x = Q x) (h : 𝓗) :
    Nat.clog 2 (fibreVals H Q h).card ≤ b + r :=
  (Nat.clog_le_iff_le_pow (by norm_num)).mpr (info_lower H Q b r E T hcorr h)

/-- L09 achievability (information-theoretic only, no efficiency claim): if every fibre has
≤ 2^b values, b stored bits and no queries suffice. -/
theorem info_achievable {Ω 𝓗 𝓠 : Type} [Fintype Ω] [DecidableEq 𝓗] [DecidableEq 𝓠]
    [Inhabited 𝓠] (H : Ω → 𝓗) (Q : Ω → 𝓠) (b : ℕ)
    (hM : ∀ h, (fibreVals H Q h).card ≤ 2 ^ b) :
    ∃ (E : Ω → (Fin b → Bool)) (dec : 𝓗 → (Fin b → Bool) → 𝓠), ∀ x, dec (H x) (E x) = Q x := by
  have emb : ∀ h, Nonempty ((fibreVals H Q h) ↪ (Fin b → Bool)) := fun h =>
    Function.Embedding.nonempty_of_card_le (by simpa [Fintype.card_fun] using hM h)
  classical
  let ι := fun h => Classical.choice (emb h)
  have mem : ∀ x, Q x ∈ fibreVals H Q (H x) := fun x => by
    simp only [fibreVals, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨x, rfl, rfl⟩
  refine ⟨fun x => ι (H x) ⟨Q x, mem x⟩,
    fun h e => if hx : ∃ s, ι h s = e then (Classical.choose hx).1 else default, ?_⟩
  intro x
  have hx : ∃ s, ι (H x) s = ι (H x) ⟨Q x, mem x⟩ := ⟨_, rfl⟩
  dsimp only
  rw [dif_pos hx]
  exact congrArg Subtype.val ((ι (H x)).injective (Classical.choose_spec hx))

end ULICCL

#print axioms ULICCL.Cl_conservative
#print axioms ULICCL.count_typed
#print axioms ULICCL.count_one_type
#print axioms ULICCL.free_rank_variation
#print axioms ULICCL.rank_masking
#print axioms ULICCL.Reach_add_links
#print axioms ULICCL.result_link_dist_one
#print axioms ULICCL.encoding_lower
#print axioms ULICCL.info_lower
#print axioms ULICCL.info_lower_clog
#print axioms ULICCL.info_achievable
