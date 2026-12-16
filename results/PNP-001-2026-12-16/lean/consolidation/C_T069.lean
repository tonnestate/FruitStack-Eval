-- T69-masked-relational-invariants-2026-11-28.md, Z. 25: "Prop 6: Zähler F(x)=x+1 mod 2^n stückweise affin mit n+1 Stücken; dyadischer Block F^{2^t}=+2^t hat genau n-t verschiedene affine Abbildungen"
/-
Über F2^n (Bits von x): Stück i < n = {x : untere i Bits 1, Bit i = 0}, Stück n = {alle Bits 1}; auf Stück i ist F(x) = x ⊕ (2^{i+1}−1)
(Stück n: x ⊕ (2^n−1)). Geprüft für 1 ≤ n ≤ 10: die n+1 Stücke sind nichtleer und überdecken alles, F ist auf jedem Stück diese Translation;
und #{x ⊕ ((x+2^t) mod 2^n)} = n − t für 0 ≤ t < n (Anzahl verschiedener affiner Abbildungen von F^{2^t}).
Befund-Notiz: für t = 0 ergibt das n (nicht n+1) verschiedene Abbildungen; Stück n−1 und Stück n tragen dieselbe Translation 2^n−1 —
konsistent mit „n+1 Stücken“ (Masken), nicht mit n+1 verschiedenen Abbildungen.
-/
import Mathlib.Data.Nat.Bitwise

namespace C_T069

def trailingOnes : ℕ → ℕ → ℕ
  | 0, _ => 0
  | k+1, x => if x % 2 = 1 then 1 + trailingOnes k (x / 2) else 0
def piece (n x : ℕ) : ℕ := trailingOnes n x
def transl (n i : ℕ) : ℕ := if i < n then 2 ^ (i + 1) - 1 else 2 ^ n - 1
def popc : ℕ → ℕ → ℕ
  | 0, _ => 0
  | k+1, x => x % 2 + popc k (x / 2)
def setOf (L : List ℕ) : ℕ := L.foldl (fun s v => s ||| (1 <<< v)) 0
def piecewiseOK (n : ℕ) : Bool :=
  ((List.range (2 ^ n)).all fun x => (x + 1) % 2 ^ n == x ^^^ transl n (piece n x)) &&
  ((List.range (n + 1)).all fun i => (List.range (2 ^ n)).any fun x => piece n x == i)
def distinctMaps (n t : ℕ) : ℕ := popc (2 ^ n + 1) (setOf ((List.range (2 ^ n)).map fun x => x ^^^ ((x + 2 ^ t) % 2 ^ n)))
theorem prop6_pieces : ∀ n ∈ List.range 11, 1 ≤ n → piecewiseOK n = true := by decide +kernel
theorem prop6_dyadic : ∀ n ∈ List.range 11, ∀ t < n, distinctMaps n t = n - t := by decide +kernel

end C_T069

#print axioms C_T069.prop6_pieces
#print axioms C_T069.prop6_dyadic
