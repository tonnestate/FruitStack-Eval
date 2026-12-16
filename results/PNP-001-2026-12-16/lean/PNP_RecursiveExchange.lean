/-
PNP-001 — Recursive algebraic exchange under affine commitments (2026-12-06). No `sorry`.
  §1 One-dimensional label spaces are realised by single cycles: if a set L of realisable
     labels spans the line through h over 𝔽₂, then h ∈ L.
  §2 Realisable sets that contain 0 and are closed under addition (disjoint flips) are subspaces.
  §3 Quotient absorption of certified components: t − y ∈ S ↔ [t] = [y] in V ⧸ S, and
     feasibility over certified components reduces to the quotient target.
-/
import Mathlib

namespace PNPRecExchange

open Submodule

variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V]

theorem zmod2_cases (c : ZMod 2) : c = 0 ∨ c = 1 := by revert c; decide

/-- §1: if `span L = ZMod 2 ∙ h` with `h ≠ 0`, some element of `L` equals `h`. -/
theorem line_realised (L : Set V) (h : V) (hh : h ≠ 0)
    (hspan : span (ZMod 2) L = (ZMod 2) ∙ h) : h ∈ L := by
  by_contra hn
  have hL : ∀ l ∈ L, l = 0 := by
    intro l hl
    have : l ∈ (ZMod 2) ∙ h := hspan ▸ subset_span hl
    obtain ⟨c, rfl⟩ := mem_span_singleton.mp this
    rcases zmod2_cases c with rfl | rfl
    · simp
    · simp at hl; exact absurd hl hn
  have : span (ZMod 2) L = ⊥ := by
    rw [span_eq_bot]; exact hL
  have hmem : h ∈ (ZMod 2) ∙ h := mem_span_singleton_self h
  rw [← hspan, this, mem_bot] at hmem
  exact hh hmem

/-- Every element of a line over 𝔽₂ is `0` or its generator. -/
theorem line_elements (h x : V) (hx : x ∈ (ZMod 2) ∙ h) : x = 0 ∨ x = h := by
  obtain ⟨c, rfl⟩ := mem_span_singleton.mp hx
  rcases zmod2_cases c with rfl | rfl <;> simp

/-- §1 consequence: with `0 ∈ A`, `L ⊆ A` and `span L` a line (or zero), `span L ⊆ A`. -/
theorem line_component_exact (A L : Set V) (h : V) (h0 : (0 : V) ∈ A) (hLA : L ⊆ A)
    (hspan : span (ZMod 2) L = (ZMod 2) ∙ h) : ∀ x ∈ span (ZMod 2) L, x ∈ A := by
  intro x hx
  rw [hspan] at hx
  rcases line_elements h x hx with rfl | rfl
  · exact h0
  · by_cases hh : x = 0
    · rw [hh]; exact h0
    · exact hLA (line_realised L x hh hspan)

/-- §2: a set containing `0`, closed under addition and containing a spanning set is the span. -/
theorem closed_is_span (A L : Set V) (h0 : (0 : V) ∈ A)
    (hadd : ∀ x ∈ A, ∀ y ∈ A, x + y ∈ A) (hLA : L ⊆ A) : ∀ x ∈ span (ZMod 2) L, x ∈ A := by
  intro x hx
  induction hx using Submodule.span_induction with
  | mem y hy => exact hLA hy
  | zero => exact h0
  | add y z _ _ hy hz => exact hadd y hy z hz
  | smul c y _ hy =>
    rcases zmod2_cases c with rfl | rfl
    · simpa using h0
    · simpa using hy

/-- §3: absorption of the certified subspace `S` into the quotient. -/
theorem quotient_absorb (S : Submodule (ZMod 2) V) (t y : V) :
    (∃ s ∈ S, t = s + y) ↔ S.mkQ t = S.mkQ y := by
  rw [mkQ_apply, mkQ_apply, Submodule.Quotient.eq]
  constructor
  · rintro ⟨s, hs, rfl⟩; simpa using hs
  · intro h; exact ⟨t - y, h, by abel⟩

end PNPRecExchange

#print axioms PNPRecExchange.line_realised
#print axioms PNPRecExchange.line_component_exact
#print axioms PNPRecExchange.closed_is_span
#print axioms PNPRecExchange.quotient_absorb
