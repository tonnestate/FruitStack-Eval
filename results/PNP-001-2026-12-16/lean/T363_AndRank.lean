/-
T363 §23.20 (Claude, 2026-12-05): completion of the AND elimination (§23.18/23.19), owner request.
(1) factor normal form (A+p)·L and explicit affine f_L with L·uv = L·f_L (pointwise identities);
(2) rank contraction law: difference of polar forms is one decomposable 2-form ⇒ |rank B_q − rank B_q'| ≤ 2,
    and B_q' = P(B_q + η B⋆)P ⇒ rank B_q' ≤ rank(B_q + η B⋆)  (matrix level, general n);
(3) owner counterexample {p(1+u), (p+v)u, uw, vt}: identities and solution counts 9 = 9;
(4) pivot search: ∃q (A q = 0 ∧ L q = 1) ⇔ L ≠ 0 ∧ L ≠ A; two-kernel lemma; completeness over a basis.
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fintype.Prod

set_option linter.unusedSectionVars false
namespace T363AR

lemma z2cases : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide

/-! (1) factor normal form -/

/-- XY = X(X+Y+1) for Booleans -/
theorem xy_normal : ∀ X Y : ZMod 2, X * Y = X * (X + Y + 1) := by decide

/-- (A+p)(B+p) = (A+p)·L with L = A+B+1 free of p -/
theorem both_p : ∀ A B p : ZMod 2, (A + p) * (B + p) = (A + p) * (A + B + 1) := by decide

/-- explicit affine f_L for nonconstant L = αu+βv+γ: L·uv = L·f_L everywhere -/
def fL (α β γ u v : ZMod 2) : ZMod 2 :=
  α * (1 + β) * (1 + γ) * v + β * (1 + α) * (1 + γ) * u + α * β * γ * u

theorem L_uv : ∀ α β γ u v : ZMod 2, (α = 1 ∨ β = 1) →
    (α * u + β * v + γ) * (u * v) = (α * u + β * v + γ) * fL α β γ u v := by
  unfold fL; decide

/-- substitution p = uv: q' = L·(A + uv) = L·(A + f_L), a product of affine forms -/
theorem subst_product : ∀ A α β γ u v : ZMod 2, (α = 1 ∨ β = 1) →
    (A + u * v) * (α * u + β * v + γ) = (α * u + β * v + γ) * (A + fL α β γ u v) := by
  unfold fL; decide

/-! (2) rank contraction law -/

section rank
variable {n : ℕ}
open Matrix

/-- the 2-form y ∧ z as a matrix (char 2) -/
def W (y z : Fin n → ZMod 2) : Matrix (Fin n) (Fin n) (ZMod 2) := vecMulVec y z + vecMulVec z y

lemma rank_add_le' (A B : Matrix (Fin n) (Fin n) (ZMod 2)) : (A + B).rank ≤ A.rank + B.rank := by
  unfold Matrix.rank
  have h : (A + B).mulVecLin = A.mulVecLin + B.mulVecLin := by
    ext v i; simp
  rw [h]
  exact (Submodule.finrank_mono (LinearMap.range_add_le _ _)).trans
    (Submodule.finrank_add_le_finrank_add_finrank _ _)

lemma rank_W (y z : Fin n → ZMod 2) : (W y z).rank ≤ 2 :=
  (rank_add_le' _ _).trans (add_le_add (rank_vecMulVec_le _ _) (rank_vecMulVec_le _ _))

/-- p∧(βu+γv) + η·u∧v is decomposable: entrywise identity with explicit factors -/
theorem decomp_scalar : ∀ pa pb ua ub va vb β γ η : ZMod 2,
    pa * (β * ub + γ * vb) + (β * ua + γ * va) * pb + η * (ua * vb + va * ub)
      = ((1 + η * (1 + β) * (1 + γ)) * pa + η * (1 + β) * ua + η * β * va)
          * (β * ub + (γ + η * (1 + β) * (1 + γ)) * vb)
        + (β * ua + (γ + η * (1 + β) * (1 + γ)) * va)
          * ((1 + η * (1 + β) * (1 + γ)) * pb + η * (1 + β) * ub + η * β * vb) := by
  decide

theorem decomp (p u v : Fin n → ZMod 2) (β γ η : ZMod 2) :
    W p (β • u + γ • v) + η • W u v
      = W ((1 + η * (1 + β) * (1 + γ)) • p + (η * (1 + β)) • u + (η * β) • v)
          (β • u + (γ + η * (1 + β) * (1 + γ)) • v) := by
  ext i j
  simp only [W, Matrix.add_apply, Matrix.smul_apply, vecMulVec_apply, Pi.add_apply,
    Pi.smul_apply, smul_eq_mul]
  have := decomp_scalar (p i) (p j) (u i) (u j) (v i) (v j) β γ η
  linear_combination this

/-- polar forms of q and q' = σ(q) differ by p∧(βu+γv) + η u∧v ⇒ ranks differ by at most 2 -/
theorem rank_law (Bq Bq' : Matrix (Fin n) (Fin n) (ZMod 2)) (p u v : Fin n → ZMod 2)
    (β γ η : ZMod 2) (h : Bq = Bq' + (W p (β • u + γ • v) + η • W u v)) :
    Bq.rank ≤ Bq'.rank + 2 ∧ Bq'.rank ≤ Bq.rank + 2 := by
  rw [decomp] at h
  set D := W ((1 + η * (1 + β) * (1 + γ)) • p + (η * (1 + β)) • u + (η * β) • v)
          (β • u + (γ + η * (1 + β) * (1 + γ)) • v)
  have hD : D.rank ≤ 2 := rank_W _ _
  constructor
  · rw [h]; exact (rank_add_le' _ _).trans (by omega)
  · have h' : Bq' = Bq + D := by
      rw [h, add_assoc]
      have : D + D = 0 := by
        ext i j; simp only [Matrix.add_apply, Matrix.zero_apply]
        rcases z2cases (D i j) with h0 | h0 <;> rw [h0] <;> decide
      rw [this, add_zero]
    rw [h']; exact (rank_add_le' _ _).trans (by omega)

/-- upper bound: B_q' = P (B_q + η B⋆) P never has larger rank -/
theorem rank_restrict (P M : Matrix (Fin n) (Fin n) (ZMod 2)) : (P * M * P).rank ≤ M.rank :=
  (rank_mul_le_left _ _).trans (rank_mul_le_right _ _)

end rank

/-! (3) owner counterexample: variables (p,u,v,w,t) -/

def q1 (p u : ZMod 2) : ZMod 2 := p * (1 + u)
def q2 (p u v : ZMod 2) : ZMod 2 := (p + v) * u

theorem cex_pivot : ∀ p u v : ZMod 2, q1 p u + q2 p u v = p + u * v := by
  unfold q1 q2; decide

theorem cex_killed : ∀ u v : ZMod 2, q1 (u * v) u = 0 ∧ q2 (u * v) u v = 0 := by
  unfold q1 q2; decide

def S5 : Finset (ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2) :=
  Finset.univ.filter fun x => q1 x.1 x.2.1 = 0 ∧ q2 x.1 x.2.1 x.2.2.1 = 0 ∧
    x.2.1 * x.2.2.2.1 = 0 ∧ x.2.2.1 * x.2.2.2.2 = 0

def S4 : Finset (ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2) :=
  Finset.univ.filter fun x => x.1 * x.2.2.1 = 0 ∧ x.2.1 * x.2.2.2 = 0

theorem cex_count : S5.card = 9 ∧ S4.card = 9 := by decide

/-! (4) pivot search -/

section pivot
variable {P : Type*} [AddCommGroup P] [Module (ZMod 2) P]

theorem pivot_exists (A L : P →ₗ[ZMod 2] ZMod 2) :
    (∃ q, A q = 0 ∧ L q = 1) ↔ (L ≠ 0 ∧ L ≠ A) := by
  constructor
  · rintro ⟨q, hA, hL⟩
    refine ⟨fun h => by simp [h] at hL, fun h => by rw [h, hA] at hL; exact zero_ne_one hL⟩
  · rintro ⟨h0, h1⟩
    obtain ⟨s, hs⟩ : ∃ s, L s ≠ 0 := by
      by_contra hc; push Not at hc; exact h0 (LinearMap.ext hc)
    obtain ⟨r, hr⟩ : ∃ r, L r ≠ A r := by
      by_contra hc; push Not at hc; exact h1 (LinearMap.ext hc)
    have hs1 : L s = 1 := (z2cases _).resolve_left hs
    rcases z2cases (A s) with hAs | hAs
    · exact ⟨s, hAs, hs1⟩
    rcases z2cases (A r) with hAr | hAr
    · exact ⟨r, hAr, by rcases z2cases (L r) with h | h <;> simp_all⟩
    · have hLr : L r = 0 := by rcases z2cases (L r) with h | h <;> simp_all
      exact ⟨r + s, by rw [map_add, hAr, hAs]; decide, by rw [map_add, hLr, hs1, zero_add]⟩

/-- union of two kernels: x with f x ≠ 0 and y with g y ≠ 0 ⇒ one of x, y, x+y avoids both -/
theorem two_kernels {D W₁ W₂ : Type*} [AddCommGroup D] [AddCommGroup W₁] [AddCommGroup W₂]
    (f : D →+ W₁) (g : D →+ W₂) (x y : D) (hx : f x ≠ 0) (hy : g y ≠ 0) :
    ∃ d ∈ ({x, y, x + y} : Set D), f d ≠ 0 ∧ g d ≠ 0 := by
  by_cases hgx : g x = 0
  · by_cases hfy : f y = 0
    · exact ⟨x + y, by simp, by rw [map_add, hfy, add_zero]; exact hx,
        by rw [map_add, hgx, zero_add]; exact hy⟩
    · exact ⟨y, by simp, hfy, hy⟩
  · exact ⟨x, by simp, hx, hgx⟩

/-- complete search over a basis of D_C: a direction with a pivot exists iff
    some basis vector has L ≠ 0 and some has L ≠ A; then b_i, b_j or b_i + b_j works -/
theorem search_complete {D ι : Type*} [AddCommGroup D] [Module (ZMod 2) D]
    (b : Module.Basis ι (ZMod 2) D) (A L : D →ₗ[ZMod 2] (P →ₗ[ZMod 2] ZMod 2)) :
    (∃ d q, A d q = 0 ∧ L d q = 1) ↔ ((∃ i, L (b i) ≠ 0) ∧ (∃ j, (L - A) (b j) ≠ 0)) := by
  constructor
  · rintro ⟨d, q, hA, hL⟩
    have hd := (pivot_exists (A d) (L d)).1 ⟨q, hA, hL⟩
    constructor
    · by_contra hc; push Not at hc
      have hL0 : L = 0 := b.ext (fun i => by simpa using hc i)
      exact hd.1 (by rw [hL0]; rfl)
    · by_contra hc; push Not at hc
      have hLA : L - A = 0 := b.ext (fun i => by simpa using hc i)
      have hLA' : L = A := sub_eq_zero.mp hLA
      exact hd.2 (by rw [hLA'])
  · rintro ⟨⟨i, hi⟩, ⟨j, hj⟩⟩
    obtain ⟨d, -, hf, hg⟩ := two_kernels L.toAddMonoidHom (L - A).toAddMonoidHom (b i) (b j) hi hj
    obtain ⟨q, hq⟩ := (pivot_exists (A d) (L d)).2 ⟨hf, fun h => hg (by simp [h])⟩
    exact ⟨d, q, hq⟩

end pivot

/-- L_d is additive in d on directions where the polar form vanishes: q(d+d')+q(0) splits -/
theorem L_additive {V : Type*} [AddCommGroup V] (q : V → ZMod 2) (B : V → V → ZMod 2)
    (hpol : ∀ x y, q (x + y) + q x + q y + q 0 = B x y) (d d' : V) (h0 : B d d' = 0) :
    q (d + d') + q 0 = (q d + q 0) + (q d' + q 0) := by
  have := hpol d d'
  rw [h0] at this
  have two : (2 : ZMod 2) = 0 := rfl
  linear_combination this - (q d + q d' + q 0) * two

end T363AR

#print axioms T363AR.subst_product
#print axioms T363AR.rank_law
#print axioms T363AR.rank_restrict
#print axioms T363AR.cex_count
#print axioms T363AR.pivot_exists
#print axioms T363AR.search_complete
#print axioms T363AR.L_additive
