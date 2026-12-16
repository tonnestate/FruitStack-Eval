-- /root/contracts/T100-OWNER-INTEGRATED-MANDATE-AND-PI-CHECK-2026-11-29.md Z.5 (P1): "Identity per_n(X) = 2^(n^2) * f^_n(X, 1/2 * 1), f_n(X,Y)=[Y perm matrix and Y<=X], char != 2." (n=2,3) und Z.9 (P5): "Over F3: UBIT_2(x) = prod_{i in {0,1}} (x-i)/(2-i) = -x(x-1) = 1-(x-2)^2, so chi = 1-UBIT_2 = (x-2)^2."
-- P1 formalisiert für n = 2 über ℚ mit f_2 wörtlich wie in P1 definiert und f^ = gemeinsame multilineare Erweiterung in (X,Y).
-- P4 (Monomzahlen 7, 34) siehe C_T99.monomials.
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fintype.BigOperators

namespace C_T100

/-! P5 -/

/-- UBIT_2 als Lagrange-Selektor über F3 (x-0)(x-1)·((2-0)(2-1))⁻¹ mit ((2-0)(2-1))⁻¹ = 2. -/
def ubit2 (x : ZMod 3) : ZMod 3 := (x - 0) * (x - 1) * 2

/-- Der Nenner (2-0)(2-1) = 2 hat in F3 das Inverse 2. -/
theorem denom_inv : ((2 : ZMod 3) - 0) * (2 - 1) * 2 = 1 := by decide

theorem p5_values : ∀ x : ZMod 3, ubit2 x = -x * (x - 1) ∧ ubit2 x = 1 - (x - 2) ^ 2 ∧
    1 - ubit2 x = (x - 2) ^ 2 ∧ ubit2 x = if x = 2 then 1 else 0 := by decide

/-- Polynomidentität -x(x-1) = 1-(x-2)² in jedem Ring der Charakteristik 3 (also in F3[x]). -/
theorem p5_poly {R : Type} [CommRing R] (h3 : (3 : R) = 0) (x : R) : -x * (x - 1) = 1 - (x - 2) ^ 2 := by
  linear_combination (1 - x) * h3

/-! P1 für n = 2. Zellen 0=(0,0), 1=(0,1), 2=(1,0), 3=(1,1); Permutationsmatrizen {0,3}, {1,2}. -/

def f2 (a b : Fin 4 → Bool) : Bool :=
  ((b 0 && b 3 && !b 1 && !b 2) || (b 1 && b 2 && !b 0 && !b 3)) &&
  (List.finRange 4).all (fun i => !b i || a i)

def lit (t : Bool) (x : ℚ) : ℚ := if t then x else 1 - x

/-- Multilineare Erweiterung von f2 in allen 8 Variablen. -/
def fhat (X Y : Fin 4 → ℚ) : ℚ :=
  ∑ a : Fin 4 → Bool, ∑ b : Fin 4 → Bool,
    (if f2 a b then 1 else 0) * (∏ i, lit (a i) (X i)) * ∏ j, lit (b j) (Y j)

def per2 (X : Fin 4 → ℚ) : ℚ := X 0 * X 3 + X 1 * X 2

lemma sum_b (a : Fin 4 → Bool) :
    (∑ b : Fin 4 → Bool, (if f2 a b then (1:ℚ) else 0) * ∏ j, lit (b j) (1/2))
      = (((Finset.univ.filter (fun b => f2 a b = true)).card : ℕ) : ℚ) / 16 := by
  have h : ∀ b : Fin 4 → Bool, ∏ j, lit (b j) (1/2 : ℚ) = 1/16 := by
    intro b; simp only [Fin.prod_univ_four, lit]; split_ifs <;> norm_num
  simp only [h, ← Finset.sum_mul, Finset.sum_boole]
  ring

lemma card_b : ∀ a : Fin 4 → Bool, (Finset.univ.filter (fun b => f2 a b = true)).card =
    (if a 0 && a 3 then 1 else 0) + (if a 1 && a 2 then 1 else 0) := by decide

def e4 : (Fin 4 → Bool) ≃ Bool × Bool × Bool × Bool where
  toFun c := (c 0, c 1, c 2, c 3)
  invFun p := ![p.1, p.2.1, p.2.2.1, p.2.2.2]
  left_inv c := by funext i; fin_cases i <;> rfl
  right_inv p := rfl

theorem sum_fun4 (f : (Fin 4 → Bool) → ℚ) :
    ∑ c, f c = ∑ a : Bool, ∑ b : Bool, ∑ d : Bool, ∑ e : Bool, f ![a, b, d, e] := by
  rw [← e4.symm.sum_comp]
  simp only [Fintype.sum_prod_type]
  rfl

theorem p1_n2 (X : Fin 4 → ℚ) : per2 X = 2 ^ (2 ^ 2) * fhat X (fun _ => 1/2) := by
  unfold fhat
  have : ∀ a : Fin 4 → Bool, (∑ b : Fin 4 → Bool,
      (if f2 a b then (1:ℚ) else 0) * (∏ i, lit (a i) (X i)) * ∏ j, lit (b j) (1/2))
      = (∏ i, lit (a i) (X i)) * ((((if a 0 && a 3 then 1 else 0) + (if a 1 && a 2 then 1 else 0) : ℕ) : ℚ) / 16) := by
    intro a; rw [← card_b, ← sum_b, Finset.mul_sum]; exact Finset.sum_congr rfl (fun b _ => by ring)
  rw [Finset.sum_congr rfl (fun a _ => this a)]
  rw [sum_fun4]
  simp only [Fintype.sum_bool]
  simp [Fin.prod_univ_four, lit, per2]
  ring

end C_T100

#print axioms C_T100.p5_values
#print axioms C_T100.p5_poly
#print axioms C_T100.p1_n2
#print axioms C_T100.denom_inv
