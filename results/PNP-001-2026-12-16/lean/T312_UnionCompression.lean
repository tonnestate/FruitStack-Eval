/-
PNP-001 T312 — exact union compression (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t312/union.rs. V26 and T273–T311 unchanged.
§1 union of products over independent components = product of unions (no 2^k enumeration), with a
   constructive per-component class choice;
§2 T311 family: {0,2} ∪ {0,1} = ℤ/3, so the union of all 2^k class images is the whole boundary space;
   algebraic cancellation 1_{0,2} + 1_{0,1} − 1_{0} = 1 (rank-one tensor);
§3 rank side: (J − I) on three colours is invertible and Kronecker products of invertible matrices are invertible,
   so the boundary indicator of k independent cross edges has full rank 3^k across the cut — exact rank reduction
   alone does not compress it, factorization does.
-/
import Mathlib

namespace T312

/-! ## 1. Union of products = product of unions -/

theorem union_pi {ι β α : Type*} (A : ι → β → Set α) :
    (⋃ s : ι → β, Set.pi Set.univ (fun i => A i (s i))) = Set.pi Set.univ (fun i => ⋃ b, A i b) := by
  ext f
  simp only [Set.mem_iUnion, Set.mem_pi, Set.mem_univ, true_implies]
  constructor
  · rintro ⟨s, hs⟩ i; exact ⟨s i, hs i⟩
  · intro h; exact ⟨fun i => (h i).choose, fun i => (h i).choose_spec⟩

/-- Constructive form: if each factor admits a decidable choice rule, the class vector is computed coordinatewise. -/
theorem union_pi_choice {ι β α : Type*} (A : ι → β → Set α) (pick : ι → α → β)
    (hpick : ∀ i x, x ∈ ⋃ b, A i b → x ∈ A i (pick i x)) (f : ι → α)
    (hf : f ∈ Set.pi Set.univ (fun i => ⋃ b, A i b)) :
    f ∈ Set.pi Set.univ (fun i => A i (pick i (f i))) :=
  fun i _ => hpick i (f i) (hf i (Set.mem_univ _))

/-! ## 2. The T311 family -/

/-- Images of the two C5 winding classes (T311 `c5_classes`): w = +1 ↦ {0,2}, w = −1 ↦ {0,1}. -/
def img : Bool → Set (ZMod 3) := fun b => if b then {0, 2} else {0, 1}

theorem c5_union : (⋃ b, img b) = Set.univ := by
  ext x; simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
  have h3 : x = 0 ∨ x = 1 ∨ x = 2 := by revert x; decide
  rcases h3 with rfl | rfl | rfl
  · exact ⟨true, by simp [img]⟩
  · exact ⟨false, by simp [img]⟩
  · exact ⟨true, by simp [img]⟩

/-- Constructive class choice: difference 1 needs w = −1, otherwise w = +1. -/
def pick (d : ZMod 3) : Bool := !(d = 1)

theorem pick_ok : ∀ d : ZMod 3, d ∈ img (pick d) := by
  intro d
  have h0 : (0 : ZMod 3) ≠ 1 := by decide
  have h2 : (2 : ZMod 3) ≠ 1 := by decide
  have h3 : d = 0 ∨ d = 1 ∨ d = 2 := by revert d; decide
  rcases h3 with rfl | rfl | rfl <;> simp [img, pick, h0, h2]

/-- All 2^k combinations together impose no boundary restriction. -/
theorem family_free' (k : ℕ) :
    (⋃ s : Fin k → Bool, Set.pi Set.univ (fun i : Fin k => img (s i))) = Set.univ := by
  rw [union_pi (fun (_ : Fin k) b => img b)]
  simp [c5_union]

/-- Algebraic cancellation: inclusion–exclusion of the two images is the constant one (rank-one indicator). -/
theorem cancellation : ∀ x : ZMod 3,
    ((if x = 0 ∨ x = 2 then 1 else 0) + (if x = 0 ∨ x = 1 then 1 else 0) - (if x = 0 then 1 else 0) : ℤ) = 1 := by
  decide

/-! ## 3. Rank side -/

def JI : Matrix (Fin 3) (Fin 3) ℚ := fun i j => if i = j then 0 else 1

theorem JI_det : JI.det = 2 := by
  rw [Matrix.det_fin_three]; simp [JI]; norm_num

theorem kron_det_ne {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (A : Matrix m m ℚ) (B : Matrix n n ℚ) (hA : A.det ≠ 0) (hB : B.det ≠ 0) :
    (Matrix.kronecker A B).det ≠ 0 := by
  show (Matrix.kroneckerMap (· * ·) A B).det ≠ 0
  rw [Matrix.det_kronecker]; exact mul_ne_zero (pow_ne_zero _ hA) (pow_ne_zero _ hB)

end T312
