/-
PNP-001 — Constructive ideal membership and certificate transport (2026-12-06). No `sorry`.
  §1 Ring-homomorphism transport (affine substitution, observational quotients, sections).
  §2 Pivot lift: f0 + x f1 = (f0 + e f1) + (x - e) f1 (affine elimination, exact multiplier).
  §3 Generator recombination (syndrome compensation): (Cᵀ g) ⬝ q = g ⬝ (C q).
  §4 Polar contraction: q(x + s•d) = q x + s·Δ_d q(x) on 𝔽₂; the transported defect
     q(ψ x + q*(ψ x)•d) equals q(x + q*(x)•d) for ψ x = x + λ(x)•d when Δ_d q* ≡ 1.
  §5 Projection: u_i v_j = (1+a) v_j q_i + a u_i q_j for selector defects (pointwise on 𝔽₂).
-/
import Mathlib

namespace PNPCert

/-! ## §1 Transport along ring homomorphisms -/

theorem transport_hom {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) {ι : Type*}
    (s : Finset ι) (g q : ι → R) (h : ∑ j ∈ s, g j * q j = 1) :
    ∑ j ∈ s, φ (g j) * φ (q j) = 1 := by
  have := congrArg φ h
  simpa [map_sum, map_mul] using this

/-! ## §2 Pivot lift -/

theorem pivot_lift {R : Type*} [CommRing R] (f0 f1 x e : R) :
    f0 + x * f1 = (f0 + e * f1) + (x - e) * f1 := by ring

/-- Lifting a certificate through one pivot substitution. If downstairs
`∑ g_j (q0_j + e q1_j) = 1` and upstairs `q_j = q0_j + x q1_j`, then upstairs
`∑ g_j q_j + (e - x) * ∑ g_j q1_j = 1`: the multiplier of the linear generator `x - e`
is explicit, and every new term has degree at most that of an old term times a linear form. -/
theorem certificate_pivot_lift {R : Type*} [CommRing R] {ι : Type*} (s : Finset ι)
    (g q0 q1 : ι → R) (x e : R) (h : ∑ j ∈ s, g j * (q0 j + e * q1 j) = 1) :
    ∑ j ∈ s, g j * (q0 j + x * q1 j) + (e - x) * ∑ j ∈ s, g j * q1 j = 1 := by
  rw [← h, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => by ring

/-! ## §3 Generator recombination -/

theorem recombination {n m : Type*} [Fintype n] [Fintype m] {R : Type*} [CommRing R]
    (C : Matrix n m R) (g : n → R) (q : m → R) :
    dotProduct (Matrix.vecMul g C) q = dotProduct g (Matrix.mulVec C q) :=
  (Matrix.dotProduct_mulVec g C q).symm

/-! ## §4 Polar contraction -/

section Polar
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V]

theorem zmod2_cases (c : ZMod 2) : c = 0 ∨ c = 1 := by revert c; decide

theorem shift_formula (q : V → ZMod 2) (x d : V) (s : ZMod 2) :
    q (x + s • d) = q x + s * (q (x + d) + q x) := by
  rcases zmod2_cases s with rfl | rfl
  · simp
  · simp only [one_smul, one_mul]
    have : q x + q x = 0 := by
      have h2 : (2 : ZMod 2) = 0 := rfl
      rw [← two_mul, h2, zero_mul]
    rw [add_comm (q (x + d)) (q x), ← add_assoc, this, zero_add]

/-- With `Δ_d q* ≡ 1` and `ψ x = x + λ(x)•d`: `ψ x + q*(ψ x)•d = x + q*(x)•d`. Hence the
contracted defect pulled back along the linear map `ψ` is `q_j(x + q*(x) d)
= q_j + q* Δ_d q_j`, an element of the original ideal since `q*` is a combination of the `q_j`. -/
theorem polar_pullback (qs : V → ZMod 2) (d : V) (hd : ∀ y, qs (y + d) = qs y + 1) (lam : V → ZMod 2) (x : V) :
    (x + lam x • d) + qs (x + lam x • d) • d = x + qs x • d := by
  have h1 : qs (x + lam x • d) = qs x + lam x := by
    rw [shift_formula qs x d (lam x), hd x]
    have : qs x + 1 + qs x = 1 := by
      rcases zmod2_cases (qs x) with h | h <;> rw [h] <;> decide
    rw [this, mul_one]
  rw [h1, add_assoc, ← add_smul]
  congr 2
  rcases zmod2_cases (lam x) with h | h <;> rcases zmod2_cases (qs x) with h' | h' <;>
    rw [h, h'] <;> decide

end Polar

/-! ## §5 Projection of selector defects -/

theorem selector_projection : ∀ a ui vi uj vj : ZMod 2,
    ui * vj = (1 + a) * vj * (a * vi + (1 + a) * ui) + a * ui * (a * vj + (1 + a) * uj) := by
  decide

end PNPCert

#print axioms PNPCert.transport_hom
#print axioms PNPCert.certificate_pivot_lift
#print axioms PNPCert.recombination
#print axioms PNPCert.shift_formula
#print axioms PNPCert.polar_pullback
#print axioms PNPCert.selector_projection
