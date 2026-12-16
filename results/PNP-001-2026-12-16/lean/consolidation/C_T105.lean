-- /root/contracts/T105-BLINDCORE-SIX-AND-PRIME-COUPLING-OWNER-2026-11-29.md Z.3, 4, 6: "V1 n=3,4,5: 0 blind sets, 0 minimal. n=6: 1350 blind clause sets, 900 minimal blind." "V2 5-clause system (x1+x2+x6, x1+x3+x4, x1+x3+x5, x1+x4+x5, x2+x3+x4 = 1): Boolean-unsat; F3 solution (0,0,2,2,2,1); Z6 solution (3,3,5,5,5,1)." "V4 x^2=x mod 6 has solutions {0,1,3,4}".
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fin.VecNotation

namespace C_T105

/-- V2-System (x1..x6 als Indizes 0..5) über einem Ring. -/
def Sys {R : Type} [CommRing R] (x : Fin 6 → R) : Prop :=
  x 0 + x 1 + x 5 = 1 ∧ x 0 + x 2 + x 3 = 1 ∧ x 0 + x 2 + x 4 = 1 ∧ x 0 + x 3 + x 4 = 1 ∧ x 1 + x 2 + x 3 = 1

instance {R : Type} [CommRing R] [DecidableEq R] (x : Fin 6 → R) : Decidable (Sys x) := by
  unfold Sys; infer_instance

def boolSys (x : Fin 6 → Bool) : Prop :=
  let v := fun i => (x i).toNat
  v 0 + v 1 + v 5 = 1 ∧ v 0 + v 2 + v 3 = 1 ∧ v 0 + v 2 + v 4 = 1 ∧ v 0 + v 3 + v 4 = 1 ∧ v 1 + v 2 + v 3 = 1

theorem v2_bool_unsat : ∀ x : Fin 6 → Bool, ¬ boolSys x := by unfold boolSys; decide
theorem v2_f3 : Sys (R := ZMod 3) ![0, 0, 2, 2, 2, 1] := by decide
theorem v2_z6 : Sys (R := ZMod 6) ![3, 3, 5, 5, 5, 1] := by decide

/-- V4: x² = x in Z/6 genau für x ∈ {0,1,3,4}. -/
theorem v4 : ∀ x : ZMod 6, x ^ 2 = x ↔ x ∈ ({0, 1, 3, 4} : List (ZMod 6)) := by decide

/-! V1 für n = 3, 4, 5: Klauseln = alle 3-Teilmengen von [n]; blind = F3-lösbar ∧ Boolesch unerfüllbar. -/

def triples (n : Nat) : List (List Nat) :=
  (List.range n).flatMap fun a => (List.range n).flatMap fun b => (List.range n).filterMap fun c =>
    if a < b && b < c then some [a, b, c] else none

def bsum (v : Nat) (c : List Nat) : Nat := (c.map (fun i => if v.testBit i then 1 else 0)).sum
def tsum (v : Nat) (c : List Nat) : Nat := (c.map (fun i => (v / 3 ^ i) % 3)).sum

def boolSat (n : Nat) (cs : List (List Nat)) : Bool :=
  (List.range (2 ^ n)).any fun v => cs.all fun c => bsum v c == 1
def f3Sat (n : Nat) (cs : List (List Nat)) : Bool :=
  (List.range (3 ^ n)).any fun v => cs.all fun c => tsum v c % 3 == 1

def subsetOf (cs : List (List Nat)) (s : Nat) : List (List Nat) :=
  (cs.zipIdx).filterMap fun p => if s.testBit p.2 then some p.1 else none

def blindCount (n : Nat) : Nat :=
  let cs := triples n
  ((List.range (2 ^ cs.length)).filter fun s =>
    let sub := subsetOf cs s
    !boolSat n sub && f3Sat n sub).length

theorem v1_n3 : blindCount 3 = 0 := by decide
theorem v1_n4 : blindCount 4 = 0 := by decide
set_option maxRecDepth 100000 in
theorem v1_n5 : blindCount 5 = 0 := by decide +kernel

end C_T105

#print axioms C_T105.v2_bool_unsat
#print axioms C_T105.v2_f3
#print axioms C_T105.v2_z6
#print axioms C_T105.v4
#print axioms C_T105.v1_n3
#print axioms C_T105.v1_n4
#print axioms C_T105.v1_n5
