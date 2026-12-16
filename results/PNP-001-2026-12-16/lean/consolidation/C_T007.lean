-- T7-pfaffian-permanent-2026-11-17.md, Z. 67-70: "alle 2⁹ Kantenvorzeichen der Tutte-Matrix von K_{3,3}: keine Signierung macht alle 6 perfekten Matchings gleichsignig; K_{2,2} dagegen schon"
/-
Bipartiter Fall: Pf([[0,B],[−Bᵀ,0]]) = ±det B; der Term des perfekten Matchings σ hat Vorzeichen sgn(σ)·Π_i s(i,σ(i))
(der globale Faktor ± ist für alle Matchings gleich). Signierung s ∈ {±1}^{n²} kodiert als Bitmaske.
-/
import Mathlib.Data.Int.Basic

namespace C_T007

def sgnBit (s i : ℕ) : ℤ := if Nat.testBit s i then -1 else 1
/-- Permutationen von {0,1,2} mit Vorzeichen -/
def perms3 : List (List ℕ × ℤ) :=
  [([0,1,2], 1), ([0,2,1], -1), ([1,0,2], -1), ([1,2,0], 1), ([2,0,1], 1), ([2,1,0], -1)]
def perms2 : List (List ℕ × ℤ) := [([0,1], 1), ([1,0], -1)]
def term (n s : ℕ) (p : List ℕ × ℤ) : ℤ :=
  p.2 * ((List.range n).map fun i => sgnBit s (n * i + p.1.getD i 0)).prod
def allSame (L : List ℤ) : Bool := L.all (· == L.headD 0)

theorem K33_no_pfaffian_signing : ∀ s < 2 ^ 9, allSame (perms3.map (term 3 s)) = false := by decide +kernel
theorem K22_signing_exists : ∃ s < 2 ^ 4, allSame (perms2.map (term 2 s)) = true := ⟨8, by decide, by decide⟩
/-- konkret (+,+,+,−) = Bitmaske 8 (Kante (1,1) negativ) -/
theorem K22_signing_pppm : allSame (perms2.map (term 2 8)) = true := by decide

end C_T007

#print axioms C_T007.K33_no_pfaffian_signing
#print axioms C_T007.K22_signing_exists
#print axioms C_T007.K22_signing_pppm
