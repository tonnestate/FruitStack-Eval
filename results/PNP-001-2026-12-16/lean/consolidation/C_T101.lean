-- /root/contracts/T101-MOD6-OWNER-2026-11-29.md Z.3 (C1): "K4-clause instance (0,1,2),(0,1,3),(0,2,3),(1,2,3) is Boolean-UNSAT; mod 2 has an affine solution with <=2 values, mod 3 has none." und Z.5 (C3): "symmetric P(s)=sum a_j C(s,j), max n with P(s)!=0 for s=1..n: deg 1..5: mod2: 1,2,3,4,5; mod3: 2,2,6,7,8; mod6: 5,8,27,36,53".
-- C1: nur die Instanz formalisiert (nicht der allgemeine Satz "Thm 1 über Z6 = Thm 1 über F3").
-- C3: P(0)=0 (a_0 = 0), Koeffizienten a_1..a_d ∈ Z_q beliebig; maxN = max über a der Länge des Anfangs 1..n ohne Nullstelle.
namespace C_T101

def k4 : List (List Nat) := [[0,1,2], [0,1,3], [0,2,3], [1,2,3]]

def digit (q v i : Nat) : Nat := (v / q ^ i) % q
def solMod (q _n : Nat) (cs : List (List Nat)) (v : Nat) : Bool :=
  cs.all fun c => (c.map (digit q v)).sum % q == 1 % q
def nVals (q n v : Nat) : Nat := ((List.range n).map (digit q v)).eraseDups.length

theorem c1_instance :
    ((List.range (2 ^ 4)).filter (fun v => k4.all fun c => (c.map (digit 2 v)).sum == 1)).length = 0 ∧
    (List.range (2 ^ 4)).any (fun v => solMod 2 4 k4 v && nVals 2 4 v ≤ 2) = true ∧
    ((List.range (3 ^ 4)).filter (solMod 3 4 k4)).length = 0 := by decide

/-! C3 -/

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def binom (s j : Nat) : Nat := ((List.range j).foldl (fun acc i => acc * (s - i)) 1) / fact j

def P (q d a s : Nat) : Nat := ((List.range d).map (fun j => digit q a j * binom s (j + 1))).sum % q

/-- Erste Nullstelle s ∈ 1..B von P (oder B+1000, falls keine gefunden). -/
def firstZero (q d a B : Nat) : Nat :=
  match (List.range B).find? (fun i => P q d a (i + 1) == 0) with
  | some i => i + 1
  | none => B + 1000

def maxN (q d : Nat) : Nat := ((List.range (q ^ d)).map (fun a => firstZero q d a 100 - 1)).foldl max 0

theorem c3_mod2 : [maxN 2 1, maxN 2 2, maxN 2 3, maxN 2 4, maxN 2 5] = [1, 2, 3, 4, 5] := by decide +kernel
theorem c3_mod3 : [maxN 3 1, maxN 3 2, maxN 3 3, maxN 3 4, maxN 3 5] = [2, 2, 6, 7, 8] := by decide +kernel
set_option maxRecDepth 1000000 in
theorem c3_mod6 : [maxN 6 1, maxN 6 2, maxN 6 3, maxN 6 4, maxN 6 5] = [5, 8, 27, 36, 53] := by decide +kernel

end C_T101

#print axioms C_T101.c1_instance
#print axioms C_T101.c3_mod2
#print axioms C_T101.c3_mod3
#print axioms C_T101.c3_mod6
