-- /root/contracts/T109-MAOCL-FOUR-FAMILY-CLASSIFICATION-OWNER-2026-11-29.md Z.5-7 (M2, M3): "M2 gcd conditions: for every family instance above, the owner's gcd condition equals the independent criterion D2 (T108) for all m=2..40." "M3 Closed labelled-count formulas n!/|Aut| ... Totals: n=6: 6+90+15+60=171; n=7: 7+420+315+140=882; n=8: 8+840+560+105+840+2520+280=5153".
-- Formalisiert: Auswertung der Formeln (M3, n = 6,7,8, auch n = 9) und Gleichheit gcd-Bedingung = Kriterium D2 (T108, wörtlich
-- (a)/(b)) für alle Familieninstanzen n = 6..9 und m = 2..40 (M2). Komponentenzerlegung der Familiengraphen:
-- I: K_{1,n-1} = bipartit (1,n-1); II D(a,b): bipartit (1+b,1+a); III: Sterne (1,s_j); IV: Dreieck (nichtbipartit, 3) + Stern (1,s).
-- NICHT formalisiert: |Aut| per Automorphismen-Enumeration, Vollständigkeit der Klassifikation (M1).
namespace C_T109

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def parts : Nat → Nat → Nat → List (List Nat)
  | 0, n, _ => if n = 0 then [[]] else []
  | fuel + 1, n, mx =>
    if n = 0 then [[]] else
      ((List.range (mx + 1)).filter (fun p => 2 ≤ p && p ≤ n)).flatMap
        (fun p => (parts fuel (n - p) p).map (p :: ·))

def starAut (s : Nat) : Nat := if s = 1 then 2 else fact s
def multFact (l : List Nat) : Nat := (l.eraseDups.map (fun v => fact (l.count v))).foldl (· * ·) 1
def gcdList (m : Nat) (l : List Nat) : Nat := l.foldl Nat.gcd m

/-- Familieninstanz: (Anzahl, Owner-gcd-Liste, bipartite Komponenten (l,r), Größen nichtbipartiter Komponenten). -/
structure Fam where
  count : Nat
  ownerGcd : List Nat
  bip : List (Nat × Nat)
  nonbip : List Nat

def families (n : Nat) : List Fam :=
  let k := n - 2
  [⟨n, [k], [(1, n - 1)], []⟩] ++
  (((List.range (k + 1)).filter (fun a => 2 ≤ a && a ≤ k - a)).map (fun a =>
      let b := k - a
      ⟨fact n / (fact a * fact b * (if a = b then 2 else 1)), [a, b], [(1 + b, 1 + a)], []⟩)) ++
  (((parts n n n).filter (fun p => 3 ≤ p.length)).map (fun p =>
      let s := p.map (· - 1)
      ⟨fact n / ((s.map starAut).foldl (· * ·) 1 * multFact s),
        (p.length - 1) :: s.map (· - 1), s.map (fun x => (1, x)), []⟩)) ++
  [⟨fact n / (6 * starAut (k - 2)), [3, k], [(1, k - 2)], [3]⟩]

def v2 : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, m => if m ≠ 0 && m % 2 == 0 then v2 fuel (m / 2) + 1 else 0

/-- Kriterium D2 aus T108 (wörtlich (a)/(b)). -/
def d2 (m : Nat) (f : Fam) : Bool :=
  let R : Int := (f.bip.map (fun p => (p.2 : Int))).sum
  let δ : List Int := f.bip.map (fun p => (p.1 : Int) - p.2)
  let S : Nat := f.nonbip.sum
  if f.nonbip = [] then
    gcdList m ((R - 1).natAbs :: δ.map Int.natAbs) == 1
  else
    let e := v2 m m
    let m' := m / 2 ^ e
    let oddOk := gcdList m' (((S : Int) + 2 * R - 2).natAbs :: δ.map Int.natAbs) == 1
    let twoOk :=
      if e = 0 then true
      else if e = 1 then S % 2 == 1 || δ.any (fun d => d % 2 != 0) || f.nonbip.any (· % 2 == 1)
      else S % 2 == 1 || δ.any (fun d => d % 2 != 0)
    oddOk && twoOk

/-- M2: Owner-gcd-Bedingung = D2 für alle Familieninstanzen n = 6..9 und m = 2..40. -/
theorem m2_gcd_eq_d2 :
    (List.range 4).all (fun i => (families (i + 6)).all (fun f =>
      (List.range 39).all (fun j => (gcdList (j + 2) f.ownerGcd == 1) == d2 (j + 2) f))) = true := by
  decide

/-- M3: Einzelzählungen und Summen n = 6, 7, 8 (und n = 9: 32895). -/
theorem m3_counts :
    (families 6).map (·.count) = [6, 90, 15, 60] ∧
    (families 7).map (·.count) = [7, 420, 315, 140] ∧
    (families 8).map (·.count) = [8, 840, 560, 105, 2520, 840, 280] ∧
    ((families 6).map (·.count)).sum = 171 ∧ ((families 7).map (·.count)).sum = 882 ∧
    ((families 8).map (·.count)).sum = 5153 ∧ ((families 9).map (·.count)).sum = 32895 := by
  decide

end C_T109

#print axioms C_T109.m2_gcd_eq_d2
#print axioms C_T109.m3_counts
