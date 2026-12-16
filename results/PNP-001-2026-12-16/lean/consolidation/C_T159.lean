-- theory/T159-shared-algebraic-generators-certified-access-2026-11-30.md Z.140-147: "exact ANF over F_2 of the centre cell after k steps, inputs 2k+1 cells, given as (degree, #monomials): k=1: rule 90 (1,2), rule 30 (2,4), rule 110 (3,4); k=4: (1,2), (7,122), (8,72); k=7: (1,8), (13,4852), (12,1724); k=10: (1,4), (19,324572), (18,47872)".
-- Formalisiert: k = 1 und k = 4 (Wahrheitstafel über 2k+1 Eingabezellen, Möbius-Transformation über F2).
-- k = 7, 10 NICHT formalisiert (2^15 bzw. 2^21 Tafeleinträge).
namespace C_T159

def step (r : Nat) : List Bool → List Bool
  | a :: b :: c :: rest => r.testBit (4 * a.toNat + 2 * b.toNat + c.toNat) :: step r (b :: c :: rest)
  | _ => []

def centre (r k v : Nat) : Bool :=
  let row := (List.range (2 * k + 1)).map v.testBit
  ((List.range k).foldl (fun row _ => step r row) row).headD false

/-- Möbius-Transformation (ANF-Koeffizienten) einer Wahrheitstafel der Länge 2^m. -/
def mobius : Nat → List Bool → List Bool
  | 0, l => l
  | m + 1, l =>
    let lo := mobius m (l.take (2 ^ m))
    let hi := mobius m (l.drop (2 ^ m))
    lo ++ List.zipWith xor lo hi

def popcount (v : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => (if v.testBit k then 1 else 0) + popcount v k

def anf (r k : Nat) : Nat × Nat :=
  let n := 2 * k + 1
  let coeffs := mobius n ((List.range (2 ^ n)).map (centre r k))
  let mons := (coeffs.zipIdx).filterMap (fun p => if p.1 then some p.2 else none)
  ((mons.map (fun s => popcount s n)).foldl max 0, mons.length)

theorem k1 : [anf 90 1, anf 30 1, anf 110 1] = [(1,2), (2,4), (3,4)] := by decide +kernel

set_option maxRecDepth 1000000 in
theorem k4 : [anf 90 4, anf 30 4, anf 110 4] = [(1,2), (7,122), (8,72)] := by decide +kernel

end C_T159

#print axioms C_T159.k1
#print axioms C_T159.k4
