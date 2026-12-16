-- T46-learning-from-a-refutation-port-vs-affine-2026-11-18.md, Z. 16-35 (§6 Tabelle): "… C0/C1/NAND3 P4 bei n=3 (a=[x0=0], b=[x0=1], c=[x1=1], d=[x1=0] mit C1(x2), NAND(x0,x1,x2) fest)"
/-
Formalisiert nur der explizite P4-Zeuge der letzten Tabellenzeile: Atome a=[x0=0], b=[x0=1], c=[x1=1], d=[x1=0] (Unit-Constraints C0/C1),
fest vorhanden C1(x2) und NAND(x0,x1,x2); UNSAT als Funktion der Anwesenheit von a,b,c,d ist genau ab ∨ bc ∨ cd.
Die übrigen Tabellenzeilen („kein P4“, Port für n ≤ 5, NAE-3) sind NICHT formalisiert.
-/
import Mathlib.Data.Fintype.Basic

namespace C_T046

def allX : List (Fin 3 → Bool) := (List.range 8).map fun m i => Nat.testBit m i.val
def base (x : Fin 3 → Bool) : Bool := x 2 && !(x 0 && x 1 && x 2)
def satAtoms (a b c d : Bool) (x : Fin 3 → Bool) : Bool :=
  (!a || x 0 == false) && (!b || x 0 == true) && (!c || x 1 == true) && (!d || x 1 == false)
def unsat (a b c d : Bool) : Bool := !(allX.any fun x => base x && satAtoms a b c d x)
theorem P4_witness_NAND3 : ∀ a b c d : Bool, unsat a b c d = ((a && b) || (b && c) || (c && d)) := by decide

end C_T046

#print axioms C_T046.P4_witness_NAND3
