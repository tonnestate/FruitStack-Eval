-- T9-singular-locus-extremal-2026-11-17.md, Z. 9-12 (§0): "Fourier matrices are a cautionary case: F_4, F_5 have perm = 0 but ∇perm ≠ 0 (e.g. ∂perm_4/∂x_00(F_4) = −2) — NOT singular; only F_6 is singular"
/-
Hier nur F_5 (Fourier-Matrix (F_5)_{jk} = ζ_5^{jk}, wie im Bericht „Fourier matrices“).
Rechnung in ℤ[C_5] = ℤ[x]/(x^5−1), Elemente als 5 Koeffizienten (c0,…,c4).
ÜBERHOLT durch C_T009p.permanent_F5 (Mathlib Matrix.permanent, ζ primitive 5. Einheitswurzel, ohne Annahme). Frühere Brückenannahme: (i) die Auswertung x ↦ ζ_5 ist ein Ringhomomorphismus ℤ[C_5] → ℂ,
also bildet sie die hier berechnete Permanente auf perm(F_5) ∈ ℂ ab; (ii) ihr Kern sind genau die Vektoren mit
c0 = c1 = … = c4 (Kern = (Φ_5)/(x^5−1), Φ_5 irreduzibel). Mit (i) und 1+ζ+ζ²+ζ³+ζ⁴ = 0 ist das Bild von (20,25,25,25,25)
gleich 20 − 25 = −5 ≠ 0.
BEFUND: perm(F_5) = −5 ≠ 0; der Berichtssatz „F_5 hat perm = 0“ ist falsch (übereinstimmend mit dem bekannten Wert per(F_5) = −5).
-/
namespace C_T009a

structure C5 where
  c0 : Int
  c1 : Int
  c2 : Int
  c3 : Int
  c4 : Int
deriving DecidableEq

instance : Add C5 := ⟨fun x y => ⟨x.c0+y.c0, x.c1+y.c1, x.c2+y.c2, x.c3+y.c3, x.c4+y.c4⟩⟩
/-- zyklische Faltung: (xy)_k = Σ_i x_i y_{k−i mod 5} -/
instance : Mul C5 := ⟨fun x y => ⟨
  x.c0*y.c0 + x.c1*y.c4 + x.c2*y.c3 + x.c3*y.c2 + x.c4*y.c1,
  x.c0*y.c1 + x.c1*y.c0 + x.c2*y.c4 + x.c3*y.c3 + x.c4*y.c2,
  x.c0*y.c2 + x.c1*y.c1 + x.c2*y.c0 + x.c3*y.c4 + x.c4*y.c3,
  x.c0*y.c3 + x.c1*y.c2 + x.c2*y.c1 + x.c3*y.c0 + x.c4*y.c4,
  x.c0*y.c4 + x.c1*y.c3 + x.c2*y.c2 + x.c3*y.c1 + x.c4*y.c0⟩⟩
instance : Zero C5 := ⟨⟨0,0,0,0,0⟩⟩
instance : One C5 := ⟨⟨1,0,0,0,0⟩⟩

/-- Bild 0 in Int[ζ_5] ⇔ alle Koeffizienten gleich (offene Annahme (ii)) -/
def isZ5 (x : C5) : Bool := x.c1 == x.c0 && x.c2 == x.c0 && x.c3 == x.c0 && x.c4 == x.c0

def zeta5pow (e : Nat) : C5 :=
  match e % 5 with
  | 0 => ⟨1,0,0,0,0⟩ | 1 => ⟨0,1,0,0,0⟩ | 2 => ⟨0,0,1,0,0⟩ | 3 => ⟨0,0,0,1,0⟩ | _ => ⟨0,0,0,0,1⟩

def permAux {α : Type} [Add α] [Mul α] [Zero α] [One α] : Nat → List (List α) → α
  | 0, _ => 1
  | _, [] => 1
  | k+1, (r :: rs) =>
    ((List.range r.length).map (fun j => r.getD j 0 * permAux k (rs.map (fun row => row.eraseIdx j)))).foldr (· + ·) 0
def permL {α : Type} [Add α] [Mul α] [Zero α] [One α] (X : List (List α)) : α := permAux X.length X

def delRC {α : Type} (X : List (List α)) (rows cols : List Nat) : List (List α) :=
  ((X.zipIdx.filter (fun p => !(rows.contains p.2))).map (fun p =>
    (p.1.zipIdx.filter (fun q => !(cols.contains q.2))).map (·.1)))

def F5 : List (List C5) := (List.range 5).map fun j => (List.range 5).map fun k => zeta5pow (j*k)

theorem F5_perm_val : permL F5 = ⟨20, 25, 25, 25, 25⟩ := by decide +kernel
theorem F5_perm_ne : isZ5 (permL F5) = false := by decide +kernel
/-- ∇perm(F_5) ≠ 0: der (0,0)-Kofaktor ist nicht 0 in Int[ζ_5] -/
theorem F5_grad00_ne : isZ5 (permL (delRC F5 [0] [0])) = false := by decide +kernel

end C_T009a

#print axioms C_T009a.F5_perm_val
#print axioms C_T009a.F5_perm_ne
#print axioms C_T009a.F5_grad00_ne
