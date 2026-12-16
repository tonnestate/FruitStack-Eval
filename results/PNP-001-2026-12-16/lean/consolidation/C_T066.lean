-- T66-compression-by-composition-algebras-2026-11-28.md, Z. 44, 46: "p=ab, y'=y+p, z'=z+y über F2: z_T=z_0+T y_0+C(T,2)ab (alle 16 Anfangszustände, T<40)" / "Binärzähler c'=c+1 auf m Bits: Nilpotenzindex des Top-Bits 2^{m-1}+1 (m=2..5: 3,5,9,17)"
/-
(1) Zustand (a,b,y,z) ∈ F2^4, Schritt (a,b,y,z) ↦ (a,b,y+ab,z+y); Formel für alle 16 Anfangszustände und T < 40;
    zusätzlich die Formelwerte bei T = 1000000003, a=b=y0=1, z0=0: y_T = 0, z_T = 0 (nur Formel, keine Iteration).
(2) Koopman K g = g∘F auf Funktionen {0,..,2^m−1} → F2, F(c) = c+1 mod 2^m, g = oberstes Bit;
    Nilpotenzindex = kleinstes r mit (K−I)^r g = 0; für m = 2..5 gleich 3, 5, 9, 17.
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Choose.Basic

namespace C_T066

def step (s : ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2) : ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 :=
  (s.1, s.2.1, s.2.2.1 + s.1 * s.2.1, s.2.2.2 + s.2.2.1)
def iter (T : ℕ) (s : ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2) : ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 :=
  (List.range T).foldl (fun s _ => step s) s
def states : List (ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2) :=
  (List.range 16).map fun m => ((m % 2 : ℕ), ((m / 2) % 2 : ℕ), ((m / 4) % 2 : ℕ), ((m / 8) % 2 : ℕ))
theorem z_formula : ((List.range 40).all fun T => states.all fun s =>
    decide ((iter T s).2.2.2 = s.2.2.2 + (T : ZMod 2) * s.2.2.1 + (Nat.choose T 2 : ZMod 2) * s.1 * s.2.1)) = true := by
  decide +kernel
theorem large_T : let T : ℕ := 1000000003
    ((1 : ZMod 2) + (T : ZMod 2) * 1 * 1 = 0) ∧ ((0 : ZMod 2) + (T : ZMod 2) * 1 + (Nat.choose T 2 : ZMod 2) * 1 * 1 = 0) := by
  simp only [Nat.choose_two_right]; decide

/-- Funktionen als Wertelisten über c = 0..2^m−1 -/
def Kminus (m : ℕ) (g : List (ZMod 2)) : List (ZMod 2) :=
  (List.range (2 ^ m)).map fun c => g.getD ((c + 1) % 2 ^ m) 0 - g.getD c 0
def topBit (m : ℕ) : List (ZMod 2) := (List.range (2 ^ m)).map fun c => if Nat.testBit c (m - 1) then 1 else 0
def powK (m : ℕ) : ℕ → List (ZMod 2)
  | 0 => topBit m
  | r+1 => Kminus m (powK m r)
def isZero (g : List (ZMod 2)) : Bool := g.all (· == 0)
def nilIndex (m : ℕ) : Bool := isZero (powK m (2 ^ (m - 1) + 1)) && !isZero (powK m (2 ^ (m - 1)))
theorem nilpotency_index : ∀ m ∈ [2, 3, 4, 5], nilIndex m = true := by decide +kernel
theorem values : (List.map (fun m => 2 ^ (m - 1) + 1) [2, 3, 4, 5]) = [3, 5, 9, 17] := by decide

end C_T066

#print axioms C_T066.z_formula
#print axioms C_T066.large_T
#print axioms C_T066.nilpotency_index
#print axioms C_T066.values
