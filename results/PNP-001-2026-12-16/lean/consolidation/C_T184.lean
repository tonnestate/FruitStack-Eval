-- T184-maltsev-closure-colourings-2026-11-30.md, Z. 57–64: „Q-Tabelle: C5 27/100; K_{3,3} 321/1372; Petersen 123/1600; zwei-K4−e 27/64; K_{2,2,2}, K_{3,3,3}, Dreiecksstreifen 3/4; K4, Grötzsch, W5, C4[K2]: keine Färbung“ (Q(C) = Pr(X−Y+Z ∈ C), X,Y,Z unabhängig gleichverteilt auf den echten 3-Färbungen C)

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false

namespace C_T184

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

def C5 : List (Nat × Nat) := [(0,1),(1,2),(2,3),(3,4),(4,0)]

theorem C5_card : (colourings 5 C5).length = 30 := by decide +kernel
/-- Q(C5) = 27/100, d. h. hits · 100 = 27 · 30³. -/
theorem C5_Q : hits 5 C5 * 100 = 27 * 30 ^ 3 := by decide +kernel

def K222 : List (Nat × Nat) :=
  [(0,2),(0,3),(0,4),(0,5),(1,2),(1,3),(1,4),(1,5),(2,4),(2,5),(3,4),(3,5)]
theorem K222_card : (colourings 6 K222).length = 6 := by decide +kernel
theorem K222_Q : hits 6 K222 * 4 = 3 * 6 ^ 3 := by decide +kernel

def K333 : List (Nat × Nat) :=
  [(0,3),(0,4),(0,5),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5),
   (0,6),(0,7),(0,8),(1,6),(1,7),(1,8),(2,6),(2,7),(2,8),
   (3,6),(3,7),(3,8),(4,6),(4,7),(4,8),(5,6),(5,7),(5,8)]
theorem K333_card : (colourings 9 K333).length = 6 := by decide +kernel
theorem K333_Q : hits 9 K333 * 4 = 3 * 6 ^ 3 := by decide +kernel

/-- Dreiecksstreifen auf 8 Ecken (Annahme: Kanten i–i+1, i–i+2; Definition nicht im Bericht). -/
def strip8 : List (Nat × Nat) :=
  [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(0,2),(1,3),(2,4),(3,5),(4,6),(5,7)]
theorem strip8_card : (colourings 8 strip8).length = 6 := by decide +kernel
theorem strip8_Q : hits 8 strip8 * 4 = 3 * 6 ^ 3 := by decide +kernel

def K4 : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
theorem K4_none : (colourings 4 K4).length = 0 := by decide +kernel

/-- W5 = Nabe 5 + Kreis C5 auf 0..4. -/
def W5 : List (Nat × Nat) := C5 ++ [(5,0),(5,1),(5,2),(5,3),(5,4)]
theorem W5_none : (colourings 6 W5).length = 0 := by decide +kernel

/-- C4[K2]: Ecke (i,a) ↦ 2i+a; gleiche i verbunden, in C4 benachbarte i vollständig verbunden. -/
def C4K2 : List (Nat × Nat) :=
  [(0,1),(2,3),(4,5),(6,7)] ++
  ([(0,1),(1,2),(2,3),(3,0)].flatMap fun e =>
    [(2*e.1, 2*e.2), (2*e.1, 2*e.2+1), (2*e.1+1, 2*e.2), (2*e.1+1, 2*e.2+1)])
theorem C4K2_none : (colourings 8 C4K2).length = 0 := by decide +kernel

/-- Grötzsch = Mycielski(C5): Kreis 0..4, Schatten 5..9 (5+i ~ Nachbarn von i), Nabe 10. -/
def groetzsch : List (Nat × Nat) :=
  C5 ++ [(5,1),(5,4),(6,0),(6,2),(7,1),(7,3),(8,2),(8,4),(9,3),(9,0)]
     ++ [(10,5),(10,6),(10,7),(10,8),(10,9)]
theorem groetzsch_none : (colourings 11 groetzsch).length = 0 := by decide +kernel

end C_T184
#print axioms C_T184.C5_card
#print axioms C_T184.C5_Q
#print axioms C_T184.K222_card
#print axioms C_T184.K222_Q
#print axioms C_T184.K333_card
#print axioms C_T184.K333_Q
#print axioms C_T184.strip8_card
#print axioms C_T184.strip8_Q
#print axioms C_T184.K4_none
#print axioms C_T184.W5_none
#print axioms C_T184.C4K2_none
#print axioms C_T184.groetzsch_none
