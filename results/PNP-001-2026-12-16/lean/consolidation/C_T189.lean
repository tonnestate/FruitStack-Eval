-- T189-inductive-invariants-certified-substitution-2026-11-30.md, Z. 12–30: „Q(G) ≤ (3/4)^m; Gleichheit ⇔ jede Kantenkomponente eindeutig 3-färbbar; Q = 3/4 ⇔ genau eine Kantenkomponente, eindeutig 3-färbbar (Isolierte erlaubt); Tabelle K1 3/1, edgeless n=3 27/1, K2 6/3/4, K3 6/3/4, K3+K1 18/3/4, K3+K2 36/9/16, K3+K3 36/9/16, P3 12/9/16“

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false

namespace C_T189

/-- Ziffer i (Basis 3) der Kodierung x einer Färbung. -/
def col (x i : Nat) : Nat := (x / 3 ^ i) % 3
def proper (E : List (Nat × Nat)) (x : Nat) : Bool := E.all fun e => col x e.1 != col x e.2
/-- Alle echten 3-Färbungen von n Ecken (als Zahlen < 3^n). -/
def colourings (n : Nat) (E : List (Nat × Nat)) : List Nat := (List.range (3 ^ n)).filter (proper E)
/-- Mal'tsev-Term x − y + z (mod 3) koordinatenweise. -/
def mal (n x y z : Nat) : Nat :=
  (List.range n).foldl (fun acc i => acc + ((col x i + 2 * col y i + col z i) % 3) * 3 ^ i) 0
/-- Anzahl der Tripel (x,y,z) ∈ C³ mit x − y + z ∈ C. -/
def hits (n : Nat) (E : List (Nat × Nat)) : Nat :=
  let C := colourings n E
  C.foldl (fun a x => C.foldl (fun b y => C.foldl (fun c z => if proper E (mal n x y z) then c + 1 else c) b) a) 0



def K3 : List (Nat × Nat) := [(0,1),(1,2),(0,2)]
theorem K1_tab : (colourings 1 []).length = 3 ∧ hits 1 [] = 3 ^ 3 := by decide +kernel
theorem E3_tab : (colourings 3 []).length = 27 ∧ hits 3 [] = 27 ^ 3 := by decide +kernel
theorem K2_tab : (colourings 2 [(0,1)]).length = 6 ∧ hits 2 [(0,1)] * 4 = 3 * 6 ^ 3 := by decide +kernel
theorem K3_tab : (colourings 3 K3).length = 6 ∧ hits 3 K3 * 4 = 3 * 6 ^ 3 := by decide +kernel
theorem K3K1_tab : (colourings 4 K3).length = 18 ∧ hits 4 K3 * 4 = 3 * 18 ^ 3 := by decide +kernel
theorem K3K2_tab : (colourings 5 (K3 ++ [(3,4)])).length = 36 ∧
    hits 5 (K3 ++ [(3,4)]) * 16 = 9 * 36 ^ 3 := by decide +kernel
theorem K3K3_tab : (colourings 6 (K3 ++ [(3,4),(4,5),(3,5)])).length = 36 ∧
    hits 6 (K3 ++ [(3,4),(4,5),(3,5)]) * 16 = 9 * 36 ^ 3 := by decide +kernel
theorem P3_tab : (colourings 3 [(0,1),(1,2)]).length = 12 ∧ hits 3 [(0,1),(1,2)] * 16 = 9 * 12 ^ 3 := by decide +kernel

end C_T189
#print axioms C_T189.K1_tab
#print axioms C_T189.E3_tab
#print axioms C_T189.K2_tab
#print axioms C_T189.K3_tab
#print axioms C_T189.K3K1_tab
#print axioms C_T189.K3K2_tab
#print axioms C_T189.K3K3_tab
#print axioms C_T189.P3_tab
