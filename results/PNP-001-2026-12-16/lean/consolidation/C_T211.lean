-- T211-full-outer-join-xor-amo-positive-1in3-2026-12-01.md, Z. 57, 60–62: „Incompleteness. Three failure sets that intersect pairwise but have no common point force a triangle in every per-point structure, so no tree is exact.“; „Owner instance (correction). |A| = 2 and |E_{aef}| = 2 = |A|: the XOR system already forces a = e = f = 1. A single failure set covers A, so UNSAT follows from one rank computation.“ (Instanz = GF(3)-blinde Eigentümerinstanz aus checks/T209/matroid_cut.py, a..f = 0..5; Identifikation über E_{aef})
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Linarith

set_option maxRecDepth 100000
set_option linter.all false
namespace C_T211

/-! ### Unvollständigkeit: drei paarweise schneidende, gemeinsam punktfreie Mengen -/
/-- Jeder Baum auf drei Knoten ist ein Pfad mit Mitte m; ein Punkt der beiden Enden fehlt in der Mitte
    (Punktstruktur nicht zusammenhängend) … -/
theorem per_point_triangle {α : Type} (A B C : Set α) (hAB : (A ∩ B).Nonempty) (hAC : (A ∩ C).Nonempty)
    (hBC : (B ∩ C).Nonempty) (h3 : A ∩ B ∩ C = ∅) :
    (∃ x, x ∈ A ∧ x ∈ B ∧ x ∉ C) ∧ (∃ x, x ∈ A ∧ x ∈ C ∧ x ∉ B) ∧ (∃ x, x ∈ B ∧ x ∈ C ∧ x ∉ A) := by
  obtain ⟨x, hxA, hxB⟩ := hAB; obtain ⟨y, hyA, hyC⟩ := hAC; obtain ⟨z, hzB, hzC⟩ := hBC
  refine ⟨⟨x, hxA, hxB, fun h => ?_⟩, ⟨y, hyA, hyC, fun h => ?_⟩, ⟨z, hzB, hzC, fun h => ?_⟩⟩
  · have : x ∈ A ∩ B ∩ C := ⟨⟨hxA, hxB⟩, h⟩; rw [h3] at this; exact this
  · have : y ∈ A ∩ B ∩ C := ⟨⟨hyA, h⟩, hyC⟩; rw [h3] at this; exact this
  · have : z ∈ A ∩ B ∩ C := ⟨⟨h, hzB⟩, hzC⟩; rw [h3] at this; exact this
/-- … und die Baum-Inklusion–Exklusion (Pfad mit Mitte C) ist nicht exakt: sie verfehlt |A ∪ B ∪ C| um |A ∩ B| > 0. -/
theorem tree_ie_not_exact {α : Type} [DecidableEq α] (A B C : Finset α) (hAB : (A ∩ B).Nonempty)
    (h3 : A ∩ B ∩ C = ∅) :
    ((A.card + B.card + C.card : ℤ) - (A ∩ C).card - (B ∩ C).card) ≠ (A ∪ B ∪ C).card := by
  have u1 := Finset.card_union_add_card_inter A B
  have u2 := Finset.card_union_add_card_inter (A ∪ B) C
  have e : (A ∪ B) ∩ C = (A ∩ C) ∪ (B ∩ C) := Finset.union_inter_distrib_right A B C
  have u3 := Finset.card_union_add_card_inter (A ∩ C) (B ∩ C)
  have e2 : (A ∩ C) ∩ (B ∩ C) = A ∩ B ∩ C := by ext x; simp [Finset.mem_inter] <;> tauto
  rw [e2, h3, Finset.card_empty] at u3
  rw [e] at u2
  have hpos : 0 < (A ∩ B).card := Finset.card_pos.2 hAB
  intro h; push_cast at h; omega

/-! ### Eigentümerinstanz -/
def CE : List (Fin 6 × Fin 6 × Fin 6) := [(0,4,5),(1,2,5),(1,3,5),(2,3,4),(2,3,5)]
def csum (x : Fin 6 → Bool) (c : Fin 6 × Fin 6 × Fin 6) : ℕ := (x c.1).toNat + (x c.2.1).toNat + (x c.2.2).toNat
def inA (x : Fin 6 → Bool) : Bool := CE.all fun c => csum x c % 2 == 1
theorem card_A : (Finset.univ.filter fun x => inA x = true).card = 2 := by decide
/-- XOR-System erzwingt a = e = f = 1, also E_{aef} = A (|E_{aef}| = 2 = |A|) und UNSAT. -/
theorem forces_aef : ∀ x, inA x = true → x 0 = true ∧ x 4 = true ∧ x 5 = true := by decide
theorem E_aef_covers : ∀ x, inA x = true → csum x (0,4,5) ≠ 1 := by decide

end C_T211
#print axioms C_T211.per_point_triangle
#print axioms C_T211.tree_ie_not_exact
#print axioms C_T211.card_A
#print axioms C_T211.forces_aef
#print axioms C_T211.E_aef_covers
