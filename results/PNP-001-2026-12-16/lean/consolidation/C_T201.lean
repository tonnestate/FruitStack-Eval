-- T201-self-completion-identification-2026-12-01.md, Z. 11, 18–19: „Diamond (triangles abu, abv). Every 3-colouring has c(u) = c(v): all 6 colourings checked. Identifying u and v preserves satisfiability exactly. If u and v are adjacent, the instance is UNSAT (K_4).“; „In the 3COL Exact-One encoding of the diamond, neither the triangle equations x_{a,c} + x_{b,c} + x_{u,c} = 1 nor x_{u,c} − x_{v,c} lies in the F_3 row span of [A | 1] (rank test, all three colours: False).“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false

namespace C_T201

/-! ### Diamant: a = 0, b = 1, u = 2, v = 3; Kanten ab, au, bu, av, bv (wie checks/T201/diamond.py) -/
def E : List (Fin 4 × Fin 4) := [(0,1),(0,2),(1,2),(0,3),(1,3)]
def proper (E : List (Fin 4 × Fin 4)) (c : Fin 4 → Fin 3) : Bool := E.all fun e => c e.1 != c e.2

theorem six_colourings : (Finset.univ.filter fun c => proper E c = true).card = 6 := by decide
theorem u_eq_v : ∀ c, proper E c = true → c 2 = c 3 := by decide
/-- Identifikation u = v: Färbungen des Diamanten ↔ Färbungen des Dreiecks abu (beide 6). -/
theorem identification : ∀ c : Fin 4 → Fin 3,
    proper E c = true ↔ (proper [(0,1),(0,2),(1,2)] c = true ∧ c 3 = c 2) := by decide
theorem adjacent_unsat : ∀ c, proper (E ++ [(2,3)]) c = false := by decide

/-! ### §2 Nichtlinearität: Zeilenraum-Test über F_3 -/
/-- Spalten: x_{w,c} (inl) und Schlupf s_{e,c} (inr); Zeilen: Ecke w (Σ_c x_{w,c} = 1) und (Kante e, Farbe c)
    (x_{p,c} + x_{q,c} + s_{e,c} = 1); rechte Seite überall 1. -/
abbrev Col := (Fin 4 × Fin 3) ⊕ (Fin 5 × Fin 3)
abbrev Row := Fin 4 ⊕ (Fin 5 × Fin 3)
def edge (e : Fin 5) : Fin 4 × Fin 4 := E.getD e (0,0)
def A : Row → Col → ZMod 3
  | .inl w, .inl (w', _) => if w = w' then 1 else 0
  | .inl _, .inr _ => 0
  | .inr (e, c), .inl (w, c') => if c = c' ∧ (w = (edge e).1 ∨ w = (edge e).2) then 1 else 0
  | .inr (e, c), .inr (e', c') => if e = e' ∧ c = c' then 1 else 0

theorem not_in_span {ι κ K : Type} [Fintype ι] [Fintype κ] [CommRing K]
    (A : ι → κ → K) (b : ι → K) (ζ : κ → K) (hζ : ∀ i, ∑ j, A i j * ζ j = b i)
    (d : κ → K) (e : K) (h : ∑ j, d j * ζ j ≠ e) :
    ¬ ∃ l : ι → K, (∀ j, ∑ i, l i * A i j = d j) ∧ ∑ i, l i * b i = e := by
  rintro ⟨l, hd, he⟩
  apply h
  rw [← he]
  calc ∑ j, d j * ζ j = ∑ j, (∑ i, l i * A i j) * ζ j := by simp [hd]
    _ = ∑ i, l i * ∑ j, A i j * ζ j := by
      simp only [Finset.sum_mul, Finset.mul_sum]; rw [Finset.sum_comm]; congr 1; ext i; congr 1; ext j; ring
    _ = ∑ i, l i * b i := by simp [hζ]

/-- F_3-Lösung von [A|1] mit Farbe 0 überall (nicht Boolesch: s_{e,0} = −1). -/
def ζ0 : Col → ZMod 3
  | .inl (_, k) => if k = 0 then 1 else 0
  | .inr (_, k) => if k = 0 then -1 else 1
/-- F_3-Lösung mit x_u = e_c, x_v = e_{c+1}, sonst e_0; Schlupf = 1 − x_p − x_q. -/
def xw (c : Fin 3) (w : Fin 4) (k : Fin 3) : ZMod 3 :=
  if w = 2 then (if k = c then 1 else 0) else if w = 3 then (if k = c + 1 then 1 else 0) else (if k = 0 then 1 else 0)
def ζc (c : Fin 3) : Col → ZMod 3
  | .inl (w, k) => xw c w k
  | .inr (e, k) => 1 - xw c (edge e).1 k - xw c (edge e).2 k

theorem ζ0_sol : ∀ i, ∑ j, A i j * ζ0 j = 1 := by decide +kernel
theorem ζc_sol : ∀ c i, ∑ j, A i j * ζc c j = 1 := by decide +kernel

/-- Dreiecksgleichung für Farbe c: Koeffizienten an x_{a,c}, x_{b,c}, x_{u,c}, rechte Seite 1. -/
def tri (c : Fin 3) : Col → ZMod 3
  | .inl (w, k) => if k = c ∧ (w = 0 ∨ w = 1 ∨ w = 2) then 1 else 0
  | .inr _ => 0
def diff (c : Fin 3) : Col → ZMod 3
  | .inl (w, k) => if k = c then (if w = 2 then 1 else if w = 3 then -1 else 0) else 0
  | .inr _ => 0

theorem tri_eval : ∀ c, ∑ j, tri c j * ζ0 j ≠ 1 := by decide +kernel
theorem diff_eval : ∀ c, ∑ j, diff c j * ζc c j ≠ 0 := by decide +kernel

theorem triangle_not_linear (c : Fin 3) :
    ¬ ∃ l : Row → ZMod 3, (∀ j, ∑ i, l i * A i j = tri c j) ∧ ∑ i, l i * 1 = 1 :=
  not_in_span A (fun _ => 1) ζ0 ζ0_sol (tri c) 1 (tri_eval c)
theorem identification_not_linear (c : Fin 3) :
    ¬ ∃ l : Row → ZMod 3, (∀ j, ∑ i, l i * A i j = diff c j) ∧ ∑ i, l i * 1 = 0 :=
  not_in_span A (fun _ => 1) (ζc c) (ζc_sol c) (diff c) 0 (diff_eval c)

end C_T201
#print axioms C_T201.six_colourings
#print axioms C_T201.u_eq_v
#print axioms C_T201.identification
#print axioms C_T201.adjacent_unsat
#print axioms C_T201.triangle_not_linear
#print axioms C_T201.identification_not_linear
