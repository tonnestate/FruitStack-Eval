/-
PNP-001 — Compressed ideal elimination in feature space (2026-12-06). No `sorry`.

A generator idempotent e is stored as e = G ∘ Φ with Φ affine onto a feature space V (an F₂-module)
and G : V → Bool the violation table. Eliminating a variable a whose feature image is the
direction c acts only on the table.

  `elim_dir`        : (∃ a ∈ F₂, G (z + a•c) = false) ↔ (G z && G (z + c)) = false.
  `elim_dir_inv`    : the eliminated table is c-invariant (it factors through V/⟨c⟩).
  `elim_witness`    : a* := G z (violation at a = 0) is a witness: G (z + a*•c) = false.
  `elim_dirs`       : simultaneous elimination of the span of directions c₁,…,c_k is the iterated
                      pairwise product (the universal operator 𝒜_U), k table passes.
  `structures_add`  : the invariance directions K = {k | ∀ z, G (z+k) = G z} are closed under +,
                      so the minimal feature quotient V/K is well defined.
  `sum_of_ideals`   : satisfaction of a sum of ideals is the conjunction (concatenation of factors).
-/
import Mathlib

namespace PNPCompressed

set_option linter.unusedSectionVars false

variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V]

theorem two_smul_zero (c : V) : c + c = 0 := by
  have : (2 : ZMod 2) • c = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
  rwa [two_smul] at this

theorem zmod2_cases' (a : ZMod 2) : a = 0 ∨ a = 1 := by revert a; decide

theorem elim_dir (G : V → Bool) (z c : V) :
    (∃ a : ZMod 2, G (z + a • c) = false) ↔ (G z && G (z + c)) = false := by
  constructor
  · rintro ⟨a, ha⟩
    rcases zmod2_cases' a with rfl | rfl
    · simp at ha; simp [ha]
    · simp at ha; simp [ha]
  · intro h
    cases hz : G z
    · exact ⟨0, by simp [hz]⟩
    · rw [hz] at h; simp at h; exact ⟨1, by simp [h]⟩

theorem elim_dir_inv (G : V → Bool) (z c : V) :
    (G (z + c) && G (z + c + c)) = (G z && G (z + c)) := by
  rw [add_assoc, two_smul_zero, add_zero, Bool.and_comm]

theorem elim_witness (G : V → Bool) (z c : V) (h : (G z && G (z + c)) = false) :
    G (z + (if G z then c else 0)) = false := by
  cases hz : G z
  · simp [hz]
  · rw [hz] at h; simp at h; simpa using h

/-- Iterated pairwise elimination along a list of directions (the operator 𝒜_U). -/
def elimAll (G : V → Bool) : List V → V → Bool
  | [] => G
  | c :: cs => fun z => elimAll G cs z && elimAll G cs (z + c)

theorem elim_dirs (G : V → Bool) :
    ∀ (cs : List V) (z : V),
      (∃ a : List (ZMod 2), a.length = cs.length ∧
        G (z + (List.zipWith (· • ·) a cs).sum) = false) ↔ elimAll G cs z = false
  | [], z => by
    constructor
    · rintro ⟨a, ha, h⟩
      have : a = [] := List.eq_nil_of_length_eq_zero (by simpa using ha)
      subst this; simpa [elimAll] using h
    · intro h; exact ⟨[], rfl, by simpa [elimAll] using h⟩
  | c :: cs, z => by
    rw [elimAll, ← elim_dir]
    constructor
    · rintro ⟨a, ha, h⟩
      match a, ha with
      | b :: bs, ha =>
        refine ⟨b, (elim_dirs G cs (z + b • c)).mp ⟨bs, by simpa using ha, ?_⟩⟩
        simpa [List.zipWith, add_assoc] using h
    · rintro ⟨b, hb⟩
      obtain ⟨bs, hl, h⟩ := (elim_dirs G cs (z + b • c)).mpr hb
      exact ⟨b :: bs, by simp [hl], by simpa [List.zipWith, add_assoc] using h⟩

/-- Linear structures of a table form an additive subgroup: closure under addition. -/
theorem structures_add (G : V → Bool) (k l : V) (hk : ∀ z, G (z + k) = G z)
    (hl : ∀ z, G (z + l) = G z) : ∀ z, G (z + (k + l)) = G z := by
  intro z; rw [← add_assoc, hl, hk]

/-- Sum of ideals: the zero set is the intersection, the satisfaction indicator the conjunction. -/
theorem sum_of_ideals (e f : V → Bool) (z : V) :
    ((e z || f z) = false) ↔ (e z = false ∧ f z = false) := by
  cases e z <;> cases f z <;> simp

end PNPCompressed

#print axioms PNPCompressed.elim_dir
#print axioms PNPCompressed.elim_dir_inv
#print axioms PNPCompressed.elim_witness
#print axioms PNPCompressed.elim_dirs
#print axioms PNPCompressed.structures_add
#print axioms PNPCompressed.sum_of_ideals
