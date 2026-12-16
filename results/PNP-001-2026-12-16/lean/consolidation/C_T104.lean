-- theory/T104-mod6-bbr-and-thm1-over-Z6-2026-11-29.md Z.11 ((c)): "Criterion: exists z in Z_m^n with A_E z = 1 (mod m) and |{z_i}|<=2. For ALL subsets of triples on n=4 (16) and n=5 (1024) and 400 random instances on n=6: Boolean satisfiability == F_3 criterion == Z_6 criterion. Mod-2 criterion alone is satisfied on 549 of these UNSAT instances (vacuous), e.g. the K4 instance".
-- Formalisiert: n=4 vollständig (Boolesch = F3 = Z6), n=5 Boolesch = F3 (alle 1024 Teilmengen).
-- NICHT formalisiert: n=5 Z6-Kriterium (6^5 Vektoren je Teilmenge), n=6 Zufallsinstanzen, Zahl 549.
namespace C_T104

def triples (n : Nat) : List (List Nat) :=
  (List.range n).flatMap fun a => (List.range n).flatMap fun b => (List.range n).filterMap fun c =>
    if a < b && b < c then some [a, b, c] else none

def digit (q v i : Nat) : Nat := (v / q ^ i) % q
def nVals (q n v : Nat) : Nat := ((List.range n).map (digit q v)).eraseDups.length

/-- Kriterium: ∃ z ∈ Z_q^n, A z ≡ 1 (mod q), |{z_i}| ≤ 2. -/
def crit (q n : Nat) (cs : List (List Nat)) : Bool :=
  (List.range (q ^ n)).any fun v => nVals q n v ≤ 2 && cs.all fun c => (c.map (digit q v)).sum % q == 1

def boolSat (n : Nat) (cs : List (List Nat)) : Bool :=
  (List.range (2 ^ n)).any fun v => cs.all fun c => (c.map (digit 2 v)).sum == 1

def subsetOf (cs : List (List Nat)) (s : Nat) : List (List Nat) :=
  (cs.zipIdx).filterMap fun p => if s.testBit p.2 then some p.1 else none

theorem n4_all : (List.range 16).all (fun s => let cs := subsetOf (triples 4) s;
    boolSat 4 cs == crit 3 4 cs && boolSat 4 cs == crit 6 4 cs) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem n5_f3 : (List.range 1024).all (fun s => let cs := subsetOf (triples 5) s;
    boolSat 5 cs == crit 3 5 cs) = true := by decide +kernel

end C_T104

#print axioms C_T104.n4_all
#print axioms C_T104.n5_f3
