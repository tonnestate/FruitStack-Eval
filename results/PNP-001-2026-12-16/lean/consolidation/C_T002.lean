-- T2-rank-method-and-sparse-counting.md, Z. 44-46: "Ob ein Schnittrang ≥ 1 ist, ist SAT (Matrix 0 ⇔ F unerfüllbar); Struktur nicht effizient ablesbar (außer P=NP)"
/-
Formalisiert nur „Matrix 0 ⇔ F unerfüllbar“ (allgemein, jeder Schnitt X|Y, jedes F); „Rang ≥ 1 ⇔ Matrix ≠ 0“ ist Standard (nicht eigens formalisiert).
Die Komplexitätsaussage („nicht effizient ablesbar außer P=NP“) ist NICHT formalisiert.
-/
import Mathlib.LinearAlgebra.Matrix.Rank

namespace C_T002
open Matrix

def cutMatrix {X Y : Type} (F : X → Y → Bool) : Matrix X Y ℚ := Matrix.of fun x y => if F x y then 1 else 0

theorem cut_zero_iff_unsat {X Y : Type} (F : X → Y → Bool) : cutMatrix F = 0 ↔ ¬ ∃ x y, F x y = true := by
  constructor
  · rintro h ⟨x, y, hxy⟩
    have := congrFun (congrFun h x) y
    simp [cutMatrix, hxy] at this
  · intro h; ext x y
    have : F x y = false := by
      cases hF : F x y
      · rfl
      · exact absurd ⟨x, y, hF⟩ h
    simp [cutMatrix, this]


end C_T002

#print axioms C_T002.cut_zero_iff_unsat
