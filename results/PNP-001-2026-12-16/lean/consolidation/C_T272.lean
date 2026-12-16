-- T272-v24-mathematical-integration-2026-12-02.md, Z. 109–114: „Corollary 3.1: ordinary cycle C_ℓ: Z(C_ℓ) = tr[[1,1],[1,0]]^ℓ, the Lucas number L_ℓ, equal to the number of matchings of C_ℓ; triangle with its extra singleton clause: Z = 3; duplicate rows: factor 1. So #F′ = Π_{cycles} L_ℓ · 3^{#triangles}.“
import Mathlib.Data.Nat.Bitwise

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false
namespace C_T272

/-- tr [[1,1],[1,0]]^ℓ über die Matrixpotenz (a,b,c,d) ↦ (a,b,c,d)·[[1,1],[1,0]]. -/
def mpow : ℕ → ℕ × ℕ × ℕ × ℕ
  | 0 => (1, 0, 0, 1)
  | l + 1 => let (a, b, c, d) := mpow l; (a + b, a, c + d, c)
def tr (l : ℕ) : ℕ := (mpow l).1 + (mpow l).2.2.2
/-- Matchings von C_ℓ: Kantenmengen (Bitmaske über ℓ Kanten, Kante i = {i, i+1 mod ℓ}) ohne zwei
    zyklisch benachbarte Kanten. -/
def isMatching (l m : ℕ) : Bool :=
  (List.range l).all fun i => !(m.testBit i && m.testBit ((i + 1) % l))
def matchings (l : ℕ) : ℕ := ((List.range (2 ^ l)).filter (isMatching l)).length
def lucas : ℕ → ℕ
  | 0 => 2
  | 1 => 1
  | l + 2 => lucas (l + 1) + lucas l

theorem trace_eq_matchings : ∀ l ∈ [3,4,5,6,7,8,9,10,11,12], tr l = matchings l ∧ tr l = lucas l := by
  decide +kernel
/-- allgemein: tr M^ℓ = L_ℓ. -/
theorem trace_lucas (l : ℕ) : tr l = lucas l := by
  have key : ∀ l, (mpow (l + 1)).1 = (mpow l).1 + (mpow l).2.1 ∧ (mpow (l+1)).2.1 = (mpow l).1 ∧
      (mpow (l+1)).2.2.1 = (mpow l).2.2.1 + (mpow l).2.2.2 ∧ (mpow (l+1)).2.2.2 = (mpow l).2.2.1 := by
    intro l; simp [mpow]
  induction l using Nat.strong_induction_on with
  | _ l ih =>
    match l with
    | 0 => rfl
    | 1 => rfl
    | l + 2 =>
      have h1 := ih (l + 1) (by omega); have h0 := ih l (by omega)
      simp only [tr] at *
      obtain ⟨a1, b1, c1, d1⟩ := key (l + 1); obtain ⟨a0, b0, c0, d0⟩ := key l
      rw [show l + 1 + 1 = l + 2 from rfl] at a1 b1 c1 d1
      simp only [lucas]; omega

end C_T272
#print axioms C_T272.trace_eq_matchings
#print axioms C_T272.trace_lucas
