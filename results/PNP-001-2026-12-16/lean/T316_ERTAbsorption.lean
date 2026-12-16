/-
PNP-001 T316 — structural absorption before tensor construction (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t316 (Cargo crate; RustedDuck reused unmodified, pinned rev 3c6ae53).
§1 list-size accounting: a vertex of current degree 3 with `out` outside neighbours keeps ≥ 3 − out = deg_S colours.
§2 exact absorption: if every proper colouring of the outside extends to S, S can be deleted (both directions).
   The extension hypothesis is supplied by the Borodin / Erdős–Rubin–Taylor theorem (connected, |L(v)| ≥ deg_S(v),
   not a Gallai tree) — that theorem is used as a literature result and is NOT formalised here.
§3 residual cover: colourings ⇔ points of F₂^{2n} avoiding codimension-2 affine defects (T315 `colour_iff_products`),
   which is exactly RustedDuck's branch.rs codim-2 class.
-/
import Mathlib

namespace T316

/-! ## 1. List sizes -/

theorem lists_large (U : Finset (Fin 3)) (out : ℕ) (h : U.card ≤ out) :
    3 - out ≤ (Finset.univ \ U).card := by
  rw [Finset.card_sdiff, Finset.inter_univ, Finset.card_univ, Fintype.card_fin]; omega

/-- With current degree 3 = deg_S + out, the residual list has at least deg_S colours. -/
theorem list_ge_deg (U : Finset (Fin 3)) (degS out : ℕ) (hdeg : degS + out = 3) (h : U.card ≤ out) :
    degS ≤ (Finset.univ \ U).card := by have := lists_large U out h; omega

/-! ## 2. Exact absorption -/

variable {V : Type*} (adj : V → V → Prop) (S : Set V)

def Proper (T : Set V) (c : V → Fin 3) : Prop := ∀ u ∈ T, ∀ v ∈ T, adj u v → c u ≠ c v

/-- If every proper colouring of the complement extends over S (ERT), deleting S is exact. -/
theorem absorb (hext : ∀ c, Proper adj Sᶜ c → ∃ c', (∀ v ∈ Sᶜ, c' v = c v) ∧ Proper adj Set.univ c') :
    (∃ c, Proper adj Set.univ c) ↔ ∃ c, Proper adj Sᶜ c := by
  constructor
  · rintro ⟨c, hc⟩; exact ⟨c, fun u _ v _ h => hc u trivial v trivial h⟩
  · rintro ⟨c, hc⟩; obtain ⟨c', _, h'⟩ := hext c hc; exact ⟨c', h'⟩

/-! ## 3. Boundary pins are codimension-2 defects -/

abbrev F := ZMod 2

/-- A vertex adjacent to a boundary vertex of colour vector e: y ≠ e is one codim-2 defect {y = e}. -/
theorem pin_codim2 : ∀ y e : F × F, y ≠ e ↔ ¬(y.1 = e.1 ∧ y.2 = e.2) := by decide

end T316
