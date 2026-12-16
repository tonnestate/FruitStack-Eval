/-
PNP-001 T320 — affine plane absorption for nonzero parity constraints (owner directive 2026-12-04; formalised by
Claude). Implementation: checks/t316/src/bin/t320.rs.
A 3-colouring with colours in F₂² \ {0} is a homomorphism L : F₂^n → F₂² with L(c) ≠ 0 for every constraint form c
(domain e_v, edges e_u + e_v, T319 parity families Σ_M e_u). The constraint forms are the columns of a binary
matroid; L is a solution of its critical problem with exponent 2 (Crapo–Rota; literature, NOT formalised).
§1 affine plane rank reduction: 0 ∉ L(x + span{a,b}) ⇒ rank(L a, L b) ≤ 1, i.e. L a = 0 ∨ L b = 0 ∨ L a = L b.
§2 three-direction form and the forced-equality rule used for saturation.
§3 sharpness: the rule loses nothing (rank ≤ 1 always admits a valid L x).
§4 quotienting by forced kernel elements is exact.
-/
import Mathlib

namespace T320

set_option synthInstance.maxSize 100000

/-- F₂² with Fin 2 components (addition mod 2). -/
abbrev V := Fin 2 × Fin 2

/-! ## 1. Affine plane rank reduction -/

/-- The plane statement on values: p = L x, q = L a, r = L b. -/
theorem plane_values : ∀ p q r : V, p ≠ 0 → p + q ≠ 0 → p + r ≠ 0 → p + q + r ≠ 0 →
    (q = 0 ∨ r = 0 ∨ q = r) := by decide

/-- 0 ∉ L(x + span{a,b}) ⇒ rank(L a, L b) ≤ 1 (over F₂: L a = 0 ∨ L b = 0 ∨ L a = L b). -/
theorem plane_rank {W : Type*} [AddCommGroup W] (L : W →+ V) (x a b : W)
    (h0 : L x ≠ 0) (ha : L (x + a) ≠ 0) (hb : L (x + b) ≠ 0) (hab : L (x + a + b) ≠ 0) :
    L a = 0 ∨ L b = 0 ∨ L a = L b := by
  rw [map_add] at ha hb; rw [map_add, map_add] at hab
  exact plane_values _ _ _ h0 ha hb hab

/-! ## 2. Three directions and the forced equality -/

/-- Four constraint values summing to 0 (an affine plane): one of its three directions is 0. -/
theorem three_directions : ∀ p q r s : V, p + q + r + s = 0 → p ≠ 0 → q ≠ 0 → r ≠ 0 → s ≠ 0 →
    (p + q = 0 ∨ p + r = 0 ∨ p + s = 0) := by decide

/-- Saturation rule: two directions known nonzero force the third into the kernel. -/
theorem forced_equality {W : Type*} [AddCommGroup W] (L : W →+ V) (x a b : W)
    (h0 : L x ≠ 0) (ha : L (x + a) ≠ 0) (hb : L (x + b) ≠ 0) (hab : L (x + a + b) ≠ 0)
    (na : L a ≠ 0) (nb : L b ≠ 0) : L (a + b) = 0 := by
  rcases plane_rank L x a b h0 ha hb hab with h | h | h
  · exact absurd h na
  · exact absurd h nb
  · rw [map_add, h]; exact (by decide : ∀ v : V, v + v = 0) _

/-- All three directions known nonzero: the constraint system is unsatisfiable. -/
theorem plane_contradiction {W : Type*} [AddCommGroup W] (L : W →+ V) (x a b : W)
    (h0 : L x ≠ 0) (ha : L (x + a) ≠ 0) (hb : L (x + b) ≠ 0) (hab : L (x + a + b) ≠ 0)
    (na : L a ≠ 0) (nb : L b ≠ 0) (nab : L (a + b) ≠ 0) : False :=
  nab (forced_equality L x a b h0 ha hb hab na nb)

/-! ## 3. Sharpness -/

/-- Conversely every rank ≤ 1 pair admits a point value avoiding 0 on the whole plane: the plane imposes exactly
the disjunction, nothing more. -/
theorem plane_sharp : ∀ q r : V, (q = 0 ∨ r = 0 ∨ q = r) →
    ∃ p : V, p ≠ 0 ∧ p + q ≠ 0 ∧ p + r ≠ 0 ∧ p + q + r ≠ 0 := by decide

/-! ## 4. Quotient by forced kernel elements -/

theorem quotient_exact {W : Type*} [AddCommGroup W] (L : W →+ V) (c w : W) (hw : L w = 0) :
    L (c + w) = L c := by rw [map_add, hw, add_zero]

end T320
