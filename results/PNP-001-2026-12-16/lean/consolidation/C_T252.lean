-- T252-equality-inheritance-quotient-copy-chain-projection-2026-12-01.md, Z. 16, 27: „Moser spindle. Two diamonds give c(0) = c(7) and c(2) = c(7). The edge 02 then contracts to a loop, so UNSAT follows by inheritance alone.“; „Identity (PROVED). ∃a,b: (x+a+b = 1) ∧ (y+a+b = 1) ⟺ x = y. The equality is exact over Boolean values.“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.VecNotation

set_option maxRecDepth 100000
set_option linter.all false
namespace C_T252

/-- Diamant (Dreiecke r s u, r s v; u, v nicht adjazent): in jeder echten 3-Färbung c(u) = c(v). -/
theorem diamond_inherit : ∀ c : Fin 4 → Fin 3,
    (c 0 ≠ c 1 ∧ c 0 ≠ c 2 ∧ c 1 ≠ c 2 ∧ c 0 ≠ c 3 ∧ c 1 ≠ c 3) → c 2 = c 3 := by decide

/-- Moser-Spindel (Beschriftung des Skripts nicht im Bericht; hier: Spitze p = 7, Diamant 1 mit Kante 1–3 und
    Endpunkt 0, Diamant 2 mit Kante 4–5 und Endpunkt 2, Kante 0–2; 7 Ecken {0,1,2,3,4,5,7}, 11 Kanten).
    Allein durch Vererbung: c(0) = c(7), c(2) = c(7), Kante 0–2 ⇒ Widerspruch. -/
theorem moser_unsat_by_inheritance (c : Fin 8 → Fin 3)
    (h : c 7 ≠ c 1 ∧ c 7 ≠ c 3 ∧ c 1 ≠ c 3 ∧ c 0 ≠ c 1 ∧ c 0 ≠ c 3 ∧
         c 7 ≠ c 4 ∧ c 7 ≠ c 5 ∧ c 4 ≠ c 5 ∧ c 2 ≠ c 4 ∧ c 2 ≠ c 5 ∧ c 0 ≠ c 2) : False := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩ := h
  have e1 : c 7 = c 0 := diamond_inherit ![c 1, c 3, c 7, c 0] ⟨h3, h1.symm, h2.symm, h4.symm, h5.symm⟩
  have e2 : c 7 = c 2 := diamond_inherit ![c 4, c 5, c 7, c 2] ⟨h8, h6.symm, h7.symm, h9.symm, h10.symm⟩
  exact h11 (e1.symm.trans e2)

/-- Kopierketten-Identität über Booleschen Werten (ganzzahlige Summen). -/
theorem copy_identity : ∀ x y : Bool,
    (∃ a b : Bool, x.toNat + a.toNat + b.toNat = 1 ∧ y.toNat + a.toNat + b.toNat = 1) ↔ x = y := by decide

end C_T252
#print axioms C_T252.diamond_inherit
#print axioms C_T252.moser_unsat_by_inheritance
#print axioms C_T252.copy_identity
