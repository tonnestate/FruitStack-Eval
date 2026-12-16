import Mathlib

/-!
# PNP-001 · T278 — Aggregated elimination is Shannon quantification

Provenance
* Baseline: B. Tonn, V26 (2 Dec 2026), https://zenodo.org/records/24747741 (unchanged).
* Builds on T276 (affine pairs) and T277 (simultaneous elimination, 277.5 obstruction).
* The aggregated identity `∃x ⋀(x+aᵢ)mᵢ=0 ⇔ AB=0`, witness `x = A`, was proposed in the
  T278 owner directive (derived by ChatGPT); verified here, not originated here.
* NEW in T278 (Claude, 2026-12-03), kernel-verified:
  - 278.1 `A` and `B` are exactly the violation indicator `G(x) = ⋁ᵢ (x+aᵢ)mᵢ` at
    `x = 0` and `x = 1`; hence the aggregated rule is the Shannon rule
    `∃x. G(x) = 0 ⇔ G(0)·G(1) = 0` (278.2), which holds for EVERY Boolean `G`.
  Consequence: aggregation introduces no compression beyond Shannon existential
  quantification on a shared DAG; see the analysis in the T278 report.
-/

namespace PNP001.T278

def bor (u v : ZMod 2) : ZMod 2 := u + v + u * v

/-- Boolean OR of a list over F₂. -/
def OR (l : List (ZMod 2)) : ZMod 2 := l.foldr bor 0

theorem z01 : ∀ v : ZMod 2, v = 0 ∨ v = 1 := by decide

theorem OR_eq_one (l : List (ZMod 2)) : OR l = 1 ↔ 1 ∈ l := by
  have h : ∀ u v : ZMod 2, bor u v = 1 ↔ u = 1 ∨ v = 1 := by decide
  induction l with
  | nil => simp [OR]
  | cons u l ih => simp only [OR, List.foldr_cons] at ih ⊢; simp [h, ih, eq_comm]

def Aagg (L : List (ZMod 2 × ZMod 2)) : ZMod 2 := OR (L.map fun p => p.2 * p.1)
def Bagg (L : List (ZMod 2 × ZMod 2)) : ZMod 2 := OR (L.map fun p => p.2 * (1 + p.1))

/-- Violation indicator of the constraints `(x+aᵢ)mᵢ = 0`. -/
def G (L : List (ZMod 2 × ZMod 2)) (x : ZMod 2) : ZMod 2 := OR (L.map fun p => (x + p.1) * p.2)

/-! ## 278.1 `A = G(0)`, `B = G(1)`. -/
theorem A_eq_G0 (L : List (ZMod 2 × ZMod 2)) : Aagg L = G L 0 := by
  simp only [Aagg, G, zero_add, mul_comm]

theorem B_eq_G1 (L : List (ZMod 2 × ZMod 2)) : Bagg L = G L 1 := by
  simp only [Bagg, G, mul_comm, add_comm]

theorem G_eq_zero_iff (L : List (ZMod 2 × ZMod 2)) (x : ZMod 2) :
    G L x = 0 ↔ ∀ p ∈ L, (x + p.1) * p.2 = 0 := by
  rcases z01 (G L x) with h | h
  · simp only [h, true_iff]
    intro p hp
    rcases z01 ((x + p.1) * p.2) with h' | h'
    · exact h'
    · have := (OR_eq_one (L.map fun p => (x + p.1) * p.2)).2 (List.mem_map.2 ⟨p, hp, h'⟩)
      simp [G] at h; rw [h] at this; exact absurd this (by decide)
  · simp only [h, one_ne_zero, false_iff, not_forall]
    obtain ⟨p, hp, hp1⟩ := List.mem_map.1 ((OR_eq_one _).1 h)
    exact ⟨p, hp, by rw [hp1]; decide⟩

/-! ## 278.2 Shannon rule, for every Boolean function. -/
theorem shannon (F : ZMod 2 → ZMod 2) : (∃ y, F y = 0) ↔ F 0 * F 1 = 0 := by
  constructor
  · rintro ⟨y, h⟩
    rcases z01 y with rfl | rfl <;> simp [h]
  · intro h
    rcases mul_eq_zero.1 h with h | h
    · exact ⟨0, h⟩
    · exact ⟨1, h⟩

/-- The owner-directive identity, as an instance of 278.1 + 278.2. -/
theorem aggregated (L : List (ZMod 2 × ZMod 2)) :
    (∃ x, ∀ p ∈ L, (x + p.1) * p.2 = 0) ↔ Aagg L * Bagg L = 0 := by
  rw [A_eq_G0, B_eq_G1, ← shannon]
  simp only [G_eq_zero_iff]

/-- Witness `x = A`. -/
theorem witness_A (L : List (ZMod 2 × ZMod 2)) (h : Aagg L * Bagg L = 0) :
    ∀ p ∈ L, (Aagg L + p.1) * p.2 = 0 := by
  rw [← G_eq_zero_iff]
  rw [A_eq_G0, B_eq_G1] at h
  rw [A_eq_G0]
  rcases z01 (G L 0) with h0 | h0
  · rw [h0]; exact h0
  · rw [h0]; simpa [h0] using h

end PNP001.T278

#print axioms PNP001.T278.aggregated
#print axioms PNP001.T278.witness_A
#print axioms PNP001.T278.shannon
