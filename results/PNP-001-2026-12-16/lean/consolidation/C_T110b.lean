-- /root/contracts/T110-ARITHMETIC-OBSTRUCTION-SPECTRUM-OWNER-2026-11-29.md Z.5 (S4) und Z.16 (P4): "S4 Closed counting formulas (T109 M3) evaluated for k=4..10, m=6 with the counts of allowed families: (60,1), (882,4), (2520,1), (32895,8), (188580,6), (1615185,10), (12227787,14)"; "P4 Unfiltered labelled totals k=4..10: 171, 882, 5153, 32895, 224185, 1660406, 13183479".
-- Ausgelagert aus C_T110.lean (P2-Teil), 2026-12-05.
namespace C_T110b

/-! P2 (Z.14): "n=4 (k=2): exactly one minimal type, K_{1,3}. n=5 (k=3): exactly four: K_{1,4}, K3+K2, C5, bull"
    (Boolesch minimal-unerfüllbare Komplementgraphen; Klausel zu Kante {u,v} = Summe über i ∉ {u,v} gleich 1). -/

def pairsOf (n : Nat) : List (Nat × Nat) :=
  (List.range n).flatMap fun u => (List.range n).filterMap fun v => if u < v then some (u, v) else none

def edgesOf (n g : Nat) : List (Nat × Nat) :=
  ((pairsOf n).zipIdx).filterMap fun p => if g.testBit p.2 then some p.1 else none

def sat (n : Nat) (es : List (Nat × Nat)) : Bool :=
  (List.range (2 ^ n)).any fun x => es.all fun e =>
    ((List.range n).filter (fun i => i != e.1 && i != e.2 && x.testBit i)).length == 1

def minUnsat (n g : Nat) : Bool :=
  let es := edgesOf n g
  !sat n es && es.all (fun e => sat n (es.erase e))

def maskOf (n : Nat) (es : List (Nat × Nat)) : Nat :=
  ((pairsOf n).zipIdx).foldl (fun acc p => if es.contains p.1 then acc + 2 ^ p.2 else acc) 0

def insertAll (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | b :: bs => (a :: b :: bs) :: (insertAll a bs).map (b :: ·)

def perms : List Nat → List (List Nat)
  | [] => [[]]
  | a :: as => (perms as).flatMap (insertAll a)

def permute (pi : List Nat) (es : List (Nat × Nat)) : List (Nat × Nat) :=
  es.map fun e => let a := pi.getD e.1 0; let b := pi.getD e.2 0; if a < b then (a, b) else (b, a)

def isoTo (n : Nat) (rep : List (Nat × Nat)) (g : Nat) : Bool :=
  (perms (List.range n)).any fun pi => maskOf n (permute pi rep) == g

def degHist (n : Nat) (es : List (Nat × Nat)) : List Nat :=
  (List.range n).map fun d => ((List.range n).filter fun v => (es.filter fun e => e.1 == v || e.2 == v).length == d).length

def reps4 : List (List (Nat × Nat)) := [[(0,1),(0,2),(0,3)]]
def reps5 : List (List (Nat × Nat)) :=
  [[(0,1),(0,2),(0,3),(0,4)], [(0,1),(0,2),(1,2),(3,4)], [(0,1),(1,2),(2,3),(3,4),(0,4)],
   [(0,1),(0,2),(1,2),(1,3),(2,4)]]

/-- Jeder minimal-unerfüllbare beschriftete Graph ist isomorph zu einem Repräsentanten, alle Repräsentanten
    sind minimal-unerfüllbar und paarweise nicht isomorph (verschiedene Gradverteilungen). -/
def classified (n : Nat) (reps : List (List (Nat × Nat))) : Bool :=
  ((List.range (2 ^ (pairsOf n).length)).filter (minUnsat n)).all (fun g => reps.any fun r => isoTo n r g) &&
  reps.all (fun r => minUnsat n (maskOf n r)) &&
  (reps.map (degHist n)).eraseDups.length == reps.length

theorem p2_n4 : classified 4 reps4 = true := by decide +kernel

set_option maxRecDepth 1000000 in
theorem p2_n5 : classified 5 reps5 = true := by decide +kernel

end C_T110b

#print axioms C_T110b.p2_n4
#print axioms C_T110b.p2_n5
