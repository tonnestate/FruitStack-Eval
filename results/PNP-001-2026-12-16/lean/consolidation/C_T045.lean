-- T45-transfer-lemma-d013-verdict-invariant-conditions-2026-11-18.md, Z. 43-47: "2-SAT auf 3 Variablen enthält P4-Minor ⇒ D-013-Obstruktion tritt in 2-SAT (in P) auf; UNSAT-Clutter kein Matroid-Port für n≥3"
/-
Formalisiert nur der explizite P4-Zeuge: feste Klauseln (x0∨¬x1), (x0∨x1), (¬x1∨x2) vorhanden, alle übrigen abwesend außer
a=(¬x0∨¬x1), b=(¬x0∨x1), c=(¬x0∨¬x2), d=(¬x0∨x2); dann ist „UNSAT“ als Funktion der Anwesenheit von a,b,c,d genau ab ∨ bc ∨ cd.
NICHT formalisiert: der Matroid-Port-Begriff und D-013 Lemma 1 (Schluss auf alle n ≥ 3).
-/
import Mathlib.Data.Fintype.Basic

namespace C_T045

/-- Literal (Variable, Wert): erfüllt gdw x_v = Wert -/
abbrev Cl := List (Fin 3 × Bool)
def satC (x : Fin 3 → Bool) (c : Cl) : Bool := c.any fun l => x l.1 == l.2
def fixed : List Cl := [[(0, true), (1, false)], [(0, true), (1, true)], [(1, false), (2, true)]]
def ca : Cl := [(0, false), (1, false)]
def cb : Cl := [(0, false), (1, true)]
def cc : Cl := [(0, false), (2, false)]
def cd : Cl := [(0, false), (2, true)]
def allX : List (Fin 3 → Bool) := (List.range 8).map fun m i => Nat.testBit m i.val
def unsat (φ : List Cl) : Bool := !(allX.any fun x => φ.all (satC x))
def inst (a b c d : Bool) : List Cl :=
  fixed ++ (if a then [ca] else []) ++ (if b then [cb] else []) ++ (if c then [cc] else []) ++ (if d then [cd] else [])
theorem P4_witness : ∀ a b c d : Bool, unsat (inst a b c d) = ((a && b) || (b && c) || (c && d)) := by decide

end C_T045

#print axioms C_T045.P4_witness
