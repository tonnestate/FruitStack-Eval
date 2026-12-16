/-
T363 §23.19 (Claude, 2026-12-05): polar contractions (degree-preserving nonlinear elimination).
All statements are general (arbitrary module V over ZMod 2, arbitrary index type); the only `decide`
calls are pointwise identities in finitely many ZMod 2 scalars.

(A) product generators: q = a·b, a,b affine ⇒ q(y + s•d) = (a y + s·A d)(b y + s·B d) and
    Δ_d q = A(d)·b + B(d)·a + A(d)B(d), so lin(Δ_d q) ∈ {0, A, B, A+B}.
(B) cubic part: third difference of s·c (s with constant polar B, c affine with linear part C)
    equals (B ∧ C)(a,b,e).  Hence "s·c has degree ≤ 2" ⇔ B ∧ C = 0.
(C) classification of {B : B ∧ c = 0 ∀ c ∈ C_d} by the dimension of C_d (division lemma).
(D) contraction: Equiv between solutions and contracted solutions, explicit witness reconstruction,
    phase dimension drops (h' ≤ h − 1).
(E) product form preserved on {g = 1} when lin g ∈ span{u,v} (hull-closed nondegeneracy).
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

set_option linter.unusedSectionVars false
namespace T363P

lemma two0 : (2 : ZMod 2) = 0 := rfl
lemma z2cases : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
lemma tt0 : ∀ t : ZMod 2, t + t = 0 := by decide

variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V]

/-! (A) product generators -/

theorem prod_shift (a b : V → ZMod 2) (A B : V →ₗ[ZMod 2] ZMod 2)
    (ha : ∀ x h, a (x + h) = a x + A h) (hb : ∀ x h, b (x + h) = b x + B h)
    (y d : V) (s : ZMod 2) :
    a (y + s • d) * b (y + s • d) = (a y + s * A d) * (b y + s * B d) := by
  rw [ha, hb, map_smul, map_smul, smul_eq_mul, smul_eq_mul]

theorem prod_polar (a b : V → ZMod 2) (A B : V →ₗ[ZMod 2] ZMod 2)
    (ha : ∀ x h, a (x + h) = a x + A h) (hb : ∀ x h, b (x + h) = b x + B h) (y d : V) :
    a (y + d) * b (y + d) = a y * b y + (A d * b y + B d * a y + A d * B d) := by
  rw [ha, hb]; ring

/-! (B) cubic part = B ∧ C -/

theorem third_diff (s c : V → ZMod 2) (B : V → V → ZMod 2) (C : V →+ ZMod 2)
    (hs : ∀ x h k, s (x + h + k) + s (x + h) + s (x + k) + s x = B h k)
    (hc : ∀ x h, c (x + h) = c x + C h) (x a b e : V) :
    s (x + a + b + e) * c (x + a + b + e) + s (x + a + b) * c (x + a + b)
      + s (x + a + e) * c (x + a + e) + s (x + b + e) * c (x + b + e)
      + s (x + a) * c (x + a) + s (x + b) * c (x + b) + s (x + e) * c (x + e) + s x * c x
      = B a b * C e + B a e * C b + B b e * C a := by
  have E1 := hs x b e
  have E2 := hs (x + a) b e
  have E4 := hs (x + b) a e
  rw [show x + b + a + e = x + a + b + e by abel, show x + b + a = x + a + b by abel] at E4
  have E6 := hs (x + e) a b
  rw [show x + e + a + b = x + a + b + e by abel, show x + e + a = x + a + e by abel,
    show x + e + b = x + b + e by abel] at E6
  simp only [hc]
  linear_combination (c x) * (E1 + E2) + C a * E2 + C b * E4 + C e * E6 + c x * B b e * two0

/-! (C) exterior criterion and classification -/

/-- (B ∧ c)(a,b,e) in characteristic 2 -/
def wedge3 (B : V → V → ZMod 2) (c : V → ZMod 2) (a b e : V) : ZMod 2 :=
  B a b * c e + B b e * c a + B e a * c b

/-- (c ∧ w)(a,b) -/
def wedge2 (c w : V → ZMod 2) (a b : V) : ZMod 2 := c a * w b + c b * w a

/-- converse direction: B = c ∧ w ⇒ B ∧ c = 0 -/
theorem wedge_self (c w : V → ZMod 2) (a b e : V) : wedge3 (wedge2 c w) c a b e = 0 := by
  unfold wedge3 wedge2
  linear_combination (c a * c b * w e + c a * c e * w b + c b * c e * w a) * two0

/-- division lemma (dim C = 1): B ∧ c = 0 and c z = 1 ⇒ B = c ∧ B(z,·) -/
theorem division (B : V → V → ZMod 2) (c : V → ZMod 2) (hB : ∀ a b, B a b = B b a)
    (h : ∀ a b e, wedge3 B c a b e = 0) (z : V) (hz : c z = 1) (a b : V) :
    B a b = wedge2 c (fun x => B z x) a b := by
  have H := h a b z
  unfold wedge3 at H
  rw [hz, hB b z] at H
  unfold wedge2
  linear_combination H - (B z b * c a + B z a * c b) * two0

/-- dim C = 2: B is determined, B = B(z₁,z₂)·(c₁ ∧ c₂) -/
theorem dim_two (B : V → V → ZMod 2) (c₁ c₂ : V → ZMod 2) (hB : ∀ a b, B a b = B b a)
    (h₁ : ∀ a b e, wedge3 B c₁ a b e = 0) (h₂ : ∀ a b e, wedge3 B c₂ a b e = 0)
    (z₁ z₂ : V) (h11 : c₁ z₁ = 1) (h21 : c₂ z₁ = 0) (h22 : c₂ z₂ = 1) (a b : V) :
    B a b = B z₁ z₂ * wedge2 c₁ c₂ a b := by
  have k := division B c₁ hB h₁ z₁ h11 a b
  have k1 := division B c₂ hB h₂ z₂ h22 z₁ a
  have k2 := division B c₂ hB h₂ z₂ h22 z₁ b
  unfold wedge2 at *
  beta_reduce at k k1 k2
  rw [h21, zero_mul, zero_add, hB z₂ z₁] at k1 k2
  rw [k, k1, k2]; ring

/-- converse for dim 2: μ·(c₁ ∧ c₂) is annihilated by c₁ and c₂ -/
theorem dim_two_conv (μ : ZMod 2) (c₁ c₂ : V → ZMod 2) (a b e : V) :
    wedge3 (fun x y => μ * wedge2 c₁ c₂ x y) c₁ a b e = 0 ∧
    wedge3 (fun x y => μ * wedge2 c₁ c₂ x y) c₂ a b e = 0 := by
  unfold wedge3 wedge2
  constructor
  · linear_combination μ * (c₁ a * c₁ b * c₂ e + c₁ a * c₁ e * c₂ b + c₁ b * c₁ e * c₂ a) * two0
  · linear_combination μ * (c₂ a * c₂ b * c₁ e + c₂ a * c₂ e * c₁ b + c₂ b * c₂ e * c₁ a) * two0

/-- dim C ≥ 3: only B = 0 (substitution must be affine) -/
theorem dim_three (B : V → V → ZMod 2) (c₁ c₂ c₃ : V → ZMod 2) (hB : ∀ a b, B a b = B b a)
    (h₁ : ∀ a b e, wedge3 B c₁ a b e = 0) (h₂ : ∀ a b e, wedge3 B c₂ a b e = 0)
    (h₃ : ∀ a b e, wedge3 B c₃ a b e = 0)
    (z₁ z₂ z₃ : V) (h11 : c₁ z₁ = 1) (h12 : c₁ z₂ = 0) (h21 : c₂ z₁ = 0) (h22 : c₂ z₂ = 1)
    (h31 : c₃ z₁ = 0) (h32 : c₃ z₂ = 0) (h33 : c₃ z₃ = 1) (a b : V) : B a b = 0 := by
  have k12 := dim_two B c₁ c₂ hB h₁ h₂ z₁ z₂ h11 h21 h22
  have k13 := dim_two B c₁ c₃ hB h₁ h₃ z₁ z₃ h11 h31 h33
  have hz : B z₁ z₂ = 0 := by
    have := k13 z₁ z₂
    unfold wedge2 at this
    rw [h11, h12, h31, h32] at this
    simpa using this
  rw [k12 a b, hz, zero_mul]

/-! (D) contraction along d with defining constraint q⋆ (Δ_d q⋆ ≡ 1) -/

section contraction
variable (l : V →ₗ[ZMod 2] ZMod 2) (d : V) (hd : l d = 1) (qs : V → ZMod 2)
  (hq : ∀ x, qs (x + d) = qs x + 1) {ι : Type*} (q : ι → V → ZMod 2)

include hq in
lemma qs_shift (x : V) (t : ZMod 2) : qs (x + t • d) = qs x + t := by
  rcases z2cases t with rfl | rfl
  · simp
  · rw [one_smul, hq]

include hd in
lemma l_shift (x : V) (t : ZMod 2) : l (x + t • d) = l x + t := by
  rw [map_add, map_smul, hd, smul_eq_mul, mul_one]

lemma shift_twice (x : V) (t : ZMod 2) : x + t • d + t • d = x := by
  rw [add_assoc, ← add_smul, tt0, zero_smul, add_zero]

/-- solutions of the full system -/
def Sol : Type _ := {x : V // qs x = 0 ∧ ∀ j, q j x = 0}

/-- contracted system on the hyperplane H = ker l (dimension n − 1) -/
def Sol' : Type _ := {y : V // l y = 0 ∧ ∀ j, q j (y + qs y • d) = 0}

include hd hq in
/-- count preservation and exact witness reconstruction: x = y + q⋆(y)·d -/
def contract : Sol qs q ≃ Sol' l d qs q where
  toFun x := ⟨x.1 + l x.1 • d, by
    refine ⟨by rw [l_shift l d hd, tt0], fun j => ?_⟩
    rw [qs_shift d qs hq, x.2.1, zero_add, shift_twice]
    exact x.2.2 j⟩
  invFun y := ⟨y.1 + qs y.1 • d, by
    refine ⟨by rw [qs_shift d qs hq, tt0], y.2.2⟩⟩
  left_inv x := by
    apply Subtype.ext
    show x.1 + l x.1 • d + qs (x.1 + l x.1 • d) • d = x.1
    rw [qs_shift d qs hq, x.2.1, zero_add, shift_twice]
  right_inv y := by
    apply Subtype.ext
    show y.1 + qs y.1 • d + l (y.1 + qs y.1 • d) • d = y.1
    rw [l_shift l d hd, y.2.1, zero_add, shift_twice]

include hd hq in
theorem contract_witness (y : Sol' l d qs q) :
    ((contract l d hd qs hq q).symm y).1 = y.1 + qs y.1 • d := rfl

include hq in
/-- the defining constraint dies under substitution -/
theorem qs_killed (y : V) : qs (y + qs y • d) = 0 := by
  rw [qs_shift d qs hq, tt0]

end contraction

/-- phase dimension: substitution σ is linear on functions and kills q⋆ ∈ Q, q⋆ ≠ 0 ⇒ h' ≤ h − 1 -/
theorem phase_drop {X Y : Type*} [Fintype X] (ρ : Y → X)
    (Q : Submodule (ZMod 2) (X → ZMod 2)) (qs : X → ZMod 2) (hQ : qs ∈ Q) (hne : qs ≠ 0)
    (hk : ∀ y, qs (ρ y) = 0) :
    Module.finrank (ZMod 2) (Q.map (LinearMap.funLeft (ZMod 2) (ZMod 2) ρ)) + 1
      ≤ Module.finrank (ZMod 2) Q := by
  set σ := (LinearMap.funLeft (ZMod 2) (ZMod 2) ρ).domRestrict Q
  have hr : LinearMap.range σ = Q.map (LinearMap.funLeft (ZMod 2) (ZMod 2) ρ) := by
    simp [σ, LinearMap.range_domRestrict]
  have hrn := LinearMap.finrank_range_add_finrank_ker σ
  have hker : (⟨qs, hQ⟩ : Q) ∈ LinearMap.ker σ := by
    rw [LinearMap.mem_ker]; ext y
    simp [σ, LinearMap.funLeft_apply, hk]
  have hpos : 0 < Module.finrank (ZMod 2) (LinearMap.ker σ) := by
    rw [Nat.pos_iff_ne_zero, Ne, Submodule.finrank_eq_zero]
    intro hbot
    rw [hbot, Submodule.mem_bot] at hker
    exact hne (congrArg Subtype.val hker)
  rw [← hr]; omega

/-! (E) product form preserved under the hull-closed nondegeneracy -/

/-- on {g = 1}, g = αu+βv+γ with (α,β) ≠ 0, the product u·v equals an affine form in u, v -/
theorem uv_affine_on_slice : ∀ u v α β γ : ZMod 2, (α = 1 ∨ β = 1) → α * u + β * v + γ = 1 →
    u * v = α * (1 + β) * (1 + γ) * v + β * (1 + α) * (1 + γ) * u + α * β * γ * u := by
  decide

/-- hence g·(a + uv + ℓ) = g·(a + ℓ + L) with L affine: the substituted defect is again a product -/
theorem product_preserved : ∀ a ℓ u v α β γ : ZMod 2, (α = 1 ∨ β = 1) →
    (α * u + β * v + γ) * (a + u * v + ℓ)
      = (α * u + β * v + γ) * (a + ℓ + (α * (1 + β) * (1 + γ) * v + β * (1 + α) * (1 + γ) * u
          + α * β * γ * u)) := by
  decide

/-- case (A(d),B(d)) = (1,1): (a+s)(b+s) = (a+b+1)(a+s) pointwise -/
theorem both_factors : ∀ a b s : ZMod 2, (a + s) * (b + s) = (a + b + 1) * (a + s) := by decide

end T363P

#print axioms T363P.third_diff
#print axioms T363P.division
#print axioms T363P.dim_two
#print axioms T363P.dim_three
#print axioms T363P.contract
#print axioms T363P.phase_drop
#print axioms T363P.product_preserved
