-- /root/contracts/T110-ARITHMETIC-OBSTRUCTION-SPECTRUM-OWNER-2026-11-29.md Z.5 (S4) und Z.16 (P4): "S4 Closed counting formulas (T109 M3) evaluated for k=4..10, m=6 with the counts of allowed families: (60,1), (882,4), (2520,1), (32895,8), (188580,6), (1615185,10), (12227787,14)"; "P4 Unfiltered labelled totals k=4..10: 171, 882, 5153, 32895, 224185, 1660406, 13183479".
-- Formalisiert wird nur die Auswertung der Zählformeln aus T109 M3 (Familien I–IV, gcd-Bedingungen aus T109),
-- NICHT die Klassifikation selbst (für n=10..12 laut Bericht nur Formelwerte).
namespace C_T110

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

/-- Partitionen von `n` in nichtsteigende Teile `≥ 2` und `≤ mx`. -/
def parts : Nat → Nat → Nat → List (List Nat)
  | 0, n, _ => if n = 0 then [[]] else []
  | fuel + 1, n, mx =>
    if n = 0 then [[]] else
      ((List.range (mx + 1)).filter (fun p => 2 ≤ p && p ≤ n)).flatMap
        (fun p => (parts fuel (n - p) p).map (p :: ·))

def gcdList (m : Nat) (l : List Nat) : Nat := l.foldl Nat.gcd m

/-- Automorphismenfaktor eines Sterns mit `s` Blättern: s!, bzw. 2 für s = 1. -/
def starAut (s : Nat) : Nat := if s = 1 then 2 else fact s

def multFact (l : List Nat) : Nat :=
  (l.eraseDups.map (fun v => fact (l.count v))).foldl (· * ·) 1

/-- Liste der Familien bei n = k+2 als (Anzahl beschriftet, gcd-Bedingung erfüllt für m). -/
def families (n m : Nat) : List (Nat × Bool) :=
  let k := n - 2
  -- I: Stern K_{1,n-1}
  [(n, gcdList m [k] == 1)] ++
  -- II: Doppelstern D(a,b), 2 ≤ a ≤ b, a+b = k
  (((List.range (k + 1)).filter (fun a => 2 ≤ a && a ≤ k - a)).map (fun a =>
      let b := k - a
      (fact n / (fact a * fact b * (if a = b then 2 else 1)), gcdList m [a, b] == 1))) ++
  -- III: Sternwald mit c ≥ 3 Sternen, Teile = s_j + 1
  (((parts n n n).filter (fun p => 3 ≤ p.length)).map (fun p =>
      let s := p.map (· - 1)
      (fact n / ((s.map starAut).foldl (· * ·) 1 * multFact s),
        gcdList m ((p.length - 1) :: s.map (· - 1)) == 1))) ++
  -- IV: K3 + K_{1,s}, s = k-2
  [(fact n / (6 * starAut (k - 2)), gcdList m [3, k] == 1)]

def total (n m : Nat) : Nat := ((families n m).filter (·.2)).foldl (fun a p => a + p.1) 0
def nAllowed (n m : Nat) : Nat := ((families n m).filter (·.2)).length

/-- S4: (Anzahl, Familien) für k = 4..10 (n = 6..12), m = 6. -/
theorem s4_table :
    (List.range 7).map (fun i => (total (i + 6) 6, nAllowed (i + 6) 6)) =
      [(60,1), (882,4), (2520,1), (32895,8), (188580,6), (1615185,10), (12227787,14)] := by
  decide

/-- P4: unfiltrierte beschriftete Summen (alle Familien zugelassen, m = 1), k = 4..10. -/
theorem p4_totals :
    (List.range 7).map (fun i => total (i + 6) 1) =
      [171, 882, 5153, 32895, 224185, 1660406, 13183479] := by
  decide

end C_T110

#print axioms C_T110.s4_table
#print axioms C_T110.p4_totals
