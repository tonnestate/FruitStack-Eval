/-
PNP-001 T357 — RGB blow-up morphing, colour/defect decoupling, spectral transfer, exact-one interpolation
(owner directive 2026-12-04; formalised by Claude). Implementation: checks/t316/src/bin/t357.rs.
Reuses the owner's derived transformation on the two-dimensional F₃ vertex kernel.
§1 morphing U_RGB(a, b) = (c, q), c = a + 2b, q = b − c(c−1)/2 (over F₃, /2 = ·2), with exact inverse
   b = q + c(c−1)/2, a = c − 2b; it is a bijection of F₃² and the valid RGB subspace is exactly q = 0.
§2 decoupling: the three valid states are c ∈ {0,1,2} with q = 0, and the proper-colouring edge condition
   c_u ≠ c_v depends only on c, never on q. So the defect register q is eliminated exactly (set to 0) and the
   residual is the plain F₃ 3-colouring in the colour registers c. The 2|V|-dim kernel = |V| colour ⊕ |V| defect.
§3 spectral transfer (the RGB transfer identity Aˡ = 2ˡ/3·J + (−1)ˡ(I − J/3) is the spectral form A = 2e + (−1)(1−e),
   e² = e): in any commutative ring, A = a·e + b·(1−e) with e idempotent gives Aˡ = aˡ·e + bˡ·(1−e).
§4 exact-one interpolation E(a,b,c) = a+b+c − 2(ab+ac+bc) + 3abc is the indicator of exactly one of a,b,c being 1.
-/
import Mathlib

namespace T357

/-! ## 1. Morphing bijection on the F₃ vertex kernel -/

def tri (c : ZMod 3) : ZMod 3 := 2 * c * (c - 1)        -- c(c−1)/2 over F₃, since 2⁻¹ = 2
def morph (p : ZMod 3 × ZMod 3) : ZMod 3 × ZMod 3 := (p.1 + 2 * p.2, p.2 - tri (p.1 + 2 * p.2))
def unmorph (p : ZMod 3 × ZMod 3) : ZMod 3 × ZMod 3 := (p.1 - 2 * (p.2 + tri p.1), p.2 + tri p.1)

theorem morph_left_inv : ∀ p, unmorph (morph p) = p := by decide
theorem morph_right_inv : ∀ p, morph (unmorph p) = p := by decide

/-- the morphing is a bijection of the nine-element kernel -/
def morphEquiv : (ZMod 3 × ZMod 3) ≃ (ZMod 3 × ZMod 3) :=
  ⟨morph, unmorph, morph_left_inv, morph_right_inv⟩

/-- the valid RGB states are the three unit vectors with sum-of-channels one -/
abbrev valid (p : ZMod 3 × ZMod 3) : Prop := p = (1, 0) ∨ p = (0, 1) ∨ p = (0, 0)

/-- valid RGB subspace ⟺ defect register q = 0 -/
theorem valid_iff_defect_zero : ∀ p, valid p ↔ (morph p).2 = 0 := by decide

/-- the three valid states carry the three colours c ∈ {1, 2, 0}; the six invalid states carry q ≠ 0 -/
theorem valid_colours : (morph (1, 0) = (1, 0)) ∧ (morph (0, 1) = (2, 0)) ∧ (morph (0, 0) = (0, 0)) := by decide
theorem invalid_defect : ∀ p, ¬ valid p → (morph p).2 ≠ 0 := by decide

/-! ## 2. Colour/defect decoupling -/

/-- the colour channel of a valid state determines it: q = 0 means the state is read off c alone -/
theorem colour_determines (p p' : ZMod 3 × ZMod 3) (hp : valid p) (hp' : valid p')
    (h : (morph p).1 = (morph p').1) : p = p' := by
  revert hp hp' h; revert p p'; decide

/-- the proper-colouring edge condition is a condition on the colour channels only, independent of q -/
theorem edge_depends_only_on_colour (pu pv : ZMod 3 × ZMod 3) (hu : valid pu) (hv : valid pv) :
    (pu ≠ pv) ↔ (morph pu).1 ≠ (morph pv).1 :=
  ⟨fun h he => h (colour_determines pu pv hu hv he), fun h he => h (he ▸ rfl)⟩

/-! ## 3. Spectral transfer identity (RGB transfer operator) -/

theorem spectral_power {R : Type*} [CommRing R] (e : R) (he : e * e = e) (a b : R) :
    ∀ l : ℕ, (a * e + b * (1 - e)) ^ l = a ^ l * e + b ^ l * (1 - e) := by
  intro l
  induction l with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih]
    linear_combination (a ^ n * a - a ^ n * b - b ^ n * a + b ^ n * b) * he

/-! ## 4. Exact-one interpolation -/

def E (a b c : ℤ) : ℤ := a + b + c - 2 * (a * b + a * c + b * c) + 3 * (a * b * c)

/-- on 0/1 inputs, E is the indicator of exactly one argument being 1 -/
theorem E_exact_one : ∀ a b c : Fin 2,
    E a.val b.val c.val = (if a.val + b.val + c.val = 1 then 1 else 0) := by decide

end T357
