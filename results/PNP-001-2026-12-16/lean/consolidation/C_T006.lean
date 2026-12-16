-- T6-zero-free-decision-2026-11-17.md, Z. 120-124: "Z_{F_t}(λ)=8λ(7+λ)^t; Nullstellen 0 und −7; Abstand ≥ 7 von [0,1]" (F0 = alle 8 Klauseln auf 3 Variablen, F_t = F0 ∧ t variablen-disjunkte erfüllbare 3-Klauseln)
/-
Z_F(λ) = Σ_x λ^{v(x)}, v(x) = Anzahl verletzter Klauseln (Bericht Z. 32). Koeffizientenliste a_j = #{x : v(x) = j}.
Formalisiert: Koeffizientengleichheit Z_{F_t} = 8λ(7+λ)^t per Aufzählung für t = 0,1,2,3 (die allgemeine Multiplikativität
für alle t ist NICHT formalisiert); Nullstellen von 8λ(7+λ)^t über ℂ für alle t; Abstand von −7 zu [0,1] ist 7.
-/
import Mathlib.Analysis.Complex.Basic

namespace C_T006

/-- Literal (Variable, Polarität); Klausel = Liste von Literalen -/
abbrev Clause := List (ℕ × Bool)
def violated (x : ℕ → Bool) (c : Clause) : Bool := c.all (fun l => x l.1 != l.2)
def F0 : List Clause := (List.range 8).map fun s => (List.range 3).map fun i => (i, Nat.testBit s i)
/-- t frische positive 3-Klauseln (x_{3+3j} ∨ x_{4+3j} ∨ x_{5+3j}) -/
def Ft (t : ℕ) : List Clause := F0 ++ (List.range t).map fun j => [(3+3*j, true), (4+3*j, true), (5+3*j, true)]
def assignment (bits : ℕ) : ℕ → Bool := fun i => Nat.testBit bits i
def vcount (F : List Clause) (bits : ℕ) : ℕ := (F.filter (violated (assignment bits))).length
/-- Koeffizienten von Z_F (Länge |F|+1) bei nv Variablen -/
def zcoeffs (F : List Clause) (nv : ℕ) : List ℕ :=
  (List.range (F.length + 1)).map fun j => ((List.range (2 ^ nv)).filter (fun b => vcount F b == j)).length
/-- Koeffizienten von 8λ(7+λ)^t, aufgefüllt auf Länge 9+t (= |F_t|+1) -/
def polymul (p q : List ℕ) : List ℕ :=
  (List.range (p.length + q.length - 1)).map fun k =>
    ((List.range (k+1)).map fun i => p.getD i 0 * q.getD (k - i) 0).sum
def target : ℕ → List ℕ
  | 0 => [0, 8]
  | t+1 => polymul (target t) [7, 1]
def pad (L : List ℕ) (len : ℕ) : List ℕ := L ++ List.replicate (len - L.length) 0

theorem ZF0 : zcoeffs F0 3 = pad [0, 8] 9 := by decide +kernel
theorem ZF1 : zcoeffs (Ft 1) 6 = pad (target 1) 10 := by decide +kernel
theorem ZF2 : zcoeffs (Ft 2) 9 = pad (target 2) 11 := by decide +kernel
theorem ZF3 : zcoeffs (Ft 3) 12 = pad (target 3) 12 := by decide +kernel

/-- Nullstellen von 8λ(7+λ)^t: genau 0 und (für t ≥ 1) −7. -/
theorem roots (t : ℕ) (z : ℂ) : 8 * z * (7 + z) ^ t = 0 ↔ z = 0 ∨ (t ≠ 0 ∧ z = -7) := by
  simp only [mul_eq_zero, pow_eq_zero_iff', OfNat.ofNat_ne_zero, false_or]
  constructor
  · rintro (h | ⟨h, ht⟩)
    · exact Or.inl h
    · exact Or.inr ⟨ht, by linear_combination h⟩
  · rintro (h | ⟨ht, h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨by rw [h]; norm_num, ht⟩

/-- Abstand von −7 zu jedem Punkt aus [0,1] ist ≥ 7. -/
theorem dist_m7 (x : ℝ) (hx : 0 ≤ x) : 7 ≤ ‖(-7 : ℂ) - x‖ := by
  have : (-7 : ℂ) - x = ((-7 - x : ℝ) : ℂ) := by push_cast; ring
  rw [this, Complex.norm_real, Real.norm_eq_abs, abs_of_neg (by linarith)]
  linarith

end C_T006

#print axioms C_T006.ZF0
#print axioms C_T006.ZF1
#print axioms C_T006.ZF2
#print axioms C_T006.ZF3
#print axioms C_T006.roots
#print axioms C_T006.dist_m7
