-- T41-modular-basis-change-1in3-and-filter-criterion-2026-11-18.md, Z. 88-113, 381-397, 443-446, 485-488: "ANF der 1-in-3-Indikatorfunktion x+y+z+xyz" / "Gadgets §6: Konstanten, Komplement, Implikation, AND, OR" / "§14b: EQ₄ verletzt Grassmann–Plücker; Würfel-Beispiel #SAT=0, 9 Matchings" / "§14d Gleichheitsregel E(a,b,c)∧E(a,b,d) ⇔ E(a,b,c)∧(c=d)" / "Propagation: lokale Regeln SOUND aber INCOMPLETE (x_0=0 Gegenbeispiel)"
/-
Nur die endlichen Einzelaussagen. E(x,y,z) :⇔ x+y+z = 1 (Boolesch). Die allgemeinen Sätze von T41 (D1, D3–D6, Thm T, S, PI, FP, TW, §7–§10c, §13c)
sind NICHT Gegenstand dieser Datei.
-/
import Mathlib.Data.Fintype.Basic

namespace C_T041
/-- Permutationen per struktureller Rekursion (kernel-reduzierbar; List.permutations ist es nicht) -/
def insAll {α : Type} (a : α) : List α → List (List α)
  | [] => [[a]]
  | b :: l => (a :: b :: l) :: (insAll a l).map (b :: ·)
def perms {α : Type} : List α → List (List α)
  | [] => [[]]
  | a :: l => (perms l).flatMap (insAll a)

def b2n (b : Bool) : ℕ := if b then 1 else 0
def E (x y z : Bool) : Bool := b2n x + b2n y + b2n z == 1

/-! §5 ANF -/
theorem anf_1in3 : ∀ x y z : Bool, E x y z = (x ^^ y ^^ z ^^ (x && y && z)) := by decide

/-! §6 Gadgets (Anzahl Vervollständigungen über die Hilfsvariablen) -/
def cnt3 (p : Bool → Bool → Bool → Bool) : ℕ :=
  ([false, true].flatMap fun a => [false, true].flatMap fun b => [false, true].map fun c => p a b c).count true
/-- Konstanten: E(T,a,b), E(T,b,c), E(T,c,a) hat genau eine Lösung, T=1, a=b=c=0 -/
theorem gadget_const : ∀ T a b c : Bool, (E T a b && E T b c && E T c a) = (T && !a && !b && !c) := by decide
/-- Komplement: E(x, x̄, Z) mit Z = 0: genau ein x̄, nämlich ¬x -/
theorem gadget_compl : ∀ x xb : Bool, E x xb false = (xb == !x) := by decide
/-- Implikation: E(x, ȳ, a), ȳ = ¬y: Anzahl der a = [x ≤ y] -/
theorem gadget_impl : ∀ x y : Bool,
    ([false, true].filter fun a => E x (!y) a).length = (if x && !y then 0 else 1) := by decide
/-- AND: E(l₁,a,b), E(l₂,a,c), E(u,¬l₁,c): genau eine Vervollständigung gdw u = l₁ ∧ l₂, sonst keine -/
theorem gadget_and : ∀ l1 l2 u : Bool,
    cnt3 (fun a b c => E l1 a b && E l2 a c && E u (!l1) c) = (if u == (l1 && l2) then 1 else 0) := by decide
/-- OR: E(l₁,¬u,a), E(l₂,¬u,b), E(¬l₁,b,c): genau eine Vervollständigung gdw u = l₁ ∨ l₂ -/
theorem gadget_or : ∀ l1 l2 u : Bool,
    cnt3 (fun a b c => E l1 (!u) a && E l2 (!u) b && E (!l1) b c) = (if u == (l1 || l2) then 1 else 0) := by decide

/-! §14b -/
/-- EQ₄ = [1,0,0,0,1] als Funktion des Hamming-Gewichts -/
def EQ4 (x : Fin 4 → Bool) : ℤ := if (List.finRange 4).all x || (List.finRange 4).all (fun i => !x i) then 1 else 0
def v (s : List Bool) : Fin 4 → Bool := fun i => s.getD i false
theorem EQ4_even : ∀ s ∈ [[true,false,false,false],[false,true,false,false],[false,false,true,false],[false,false,false,true],
    [true,true,true,false],[true,true,false,true],[true,false,true,true],[false,true,true,true]], EQ4 (v s) = 0 := by decide
theorem EQ4_violates_GP :
    EQ4 (v [false,false,false,false]) * EQ4 (v [true,true,true,true]) ≠
      EQ4 (v [true,true,false,false]) * EQ4 (v [false,false,true,true])
      - EQ4 (v [true,false,true,false]) * EQ4 (v [false,true,false,true])
      + EQ4 (v [true,false,false,true]) * EQ4 (v [false,true,true,false]) := by decide
/-- Würfel-Beispiel: Klausel j enthält alle Variablen außer miss j -/
def cube : List (List (Fin 4)) := [[0,1,2],[0,1,3],[0,2,3],[1,2,3]]
def sat (φ : List (List (Fin 4))) (x : Fin 4 → Bool) : Bool := φ.all fun c => (c.map fun i => b2n (x i)).sum == 1
def allX : List (Fin 4 → Bool) := (List.range 16).map fun m i => Nat.testBit m i.val
theorem cube_unsat : (allX.filter (sat cube)).length = 0 := by decide
theorem cube_degrees : ∀ i : Fin 4, (cube.filter (fun c => c.contains i)).length = 3 := by decide
/-- perfekte Matchings des Inzidenzgraphen = Bijektionen Klausel → Variable mit Variable ∈ Klausel -/
def matchings : ℕ := ((perms (List.finRange 4)).filter fun σ =>
  (List.range 4).all fun j => (cube.getD j []).contains (σ.getD j 0)).length
theorem cube_matchings : matchings = 9 := by decide +kernel

/-! §14d -/
theorem fusion_support : ∀ x1 x2 x3 x4 : Bool, (E x1 x2 x3 && E x1 x2 x4) =
    ((x1 && !x2 && !x3 && !x4) || (!x1 && x2 && !x3 && !x4) || (!x1 && !x2 && x3 && x4)) := by decide
theorem equality_rule : ∀ a b c d : Bool, (E a b c && E a b d) = (E a b c && c == d) := by decide

/-! Propagation: Gegenbeispiel zur Vollständigkeit -/
def prop : List (List ℕ) := [[0,1,2],[0,3,4],[0,5,6],[1,3,5]]
def satP (x : ℕ) : Bool := prop.all fun c => (c.map fun i => b2n (Nat.testBit x i)).sum == 1
def sols : List ℕ := (List.range (2 ^ 7)).filter satP
theorem prop_three_solutions : sols.length = 3 := by decide +kernel
theorem prop_x0_forced_zero : sols.all (fun x => !Nat.testBit x 0) = true := by decide +kernel
theorem prop_no_pair_shares_two : ∀ c ∈ prop, ∀ c' ∈ prop, c ≠ c' → (c.filter (c'.contains ·)).length ≤ 1 := by decide
theorem prop_no_unit_and_read3 : (prop.all fun c => c.length == 3) ∧
    ∀ i < 7, (prop.filter (·.contains i)).length ≤ 3 := by decide

end C_T041

#print axioms C_T041.anf_1in3
#print axioms C_T041.gadget_const
#print axioms C_T041.gadget_compl
#print axioms C_T041.gadget_impl
#print axioms C_T041.gadget_and
#print axioms C_T041.gadget_or
#print axioms C_T041.EQ4_even
#print axioms C_T041.EQ4_violates_GP
#print axioms C_T041.cube_unsat
#print axioms C_T041.cube_degrees
#print axioms C_T041.cube_matchings
#print axioms C_T041.fusion_support
#print axioms C_T041.equality_rule
#print axioms C_T041.prop_three_solutions
#print axioms C_T041.prop_x0_forced_zero
#print axioms C_T041.prop_no_pair_shares_two
#print axioms C_T041.prop_no_unit_and_read3
