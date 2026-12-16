-- theory/T99-permanent-in-colouring-system-2026-11-29.md Z.6-9: "Gadget factor sum_{c_w proper} w(c_w) = 1 - c_u c_v on all 4 inputs (c_u,c_v in {0,1})"; "n=2: FULL enumeration of all matrix colours and all gadget colours (proper colourings only) equals the factorised sum ... Z_{G_n} = sum over independent sets of R_n of prod X_ij ...: number of monomials 7 (n=2), 34 (n=3) = sum_k C(n,k)^2 k! (rook numbers); max degree n. Degree-n component == per(X)"; "Lemma 6 correspondence on G_2 (one-hot x_{v,c}, slack y_{e,c}=1-x_{u,c}-x_{v,c}): Boolean solutions = 258 = proper 3-colourings, y uniquely determined (G_2 has 8 vertices, 8 edges)."
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fintype.BigOperators

namespace C_T99

/-- Gadgetgewichte w(0)=-1, w(1)=0, w(2)=1. -/
def wg : Fin 3 → ℤ := ![-1, 0, 1]

/-- Gadgetfaktor: Summe über eigentliche Gadgetfarben = 1 - c_u c_v für c_u, c_v ∈ {0,1}. -/
theorem gadget_factor : ∀ cu cv : Fin 2,
    (((List.finRange 3).filter (fun c => c.val ≠ cu.val && c.val ≠ cv.val)).map wg).sum
      = 1 - (cu.val : ℤ) * cv.val := by decide

/-- Matrixgewichte w(0)=1, w(1)=X, w(2)=0. -/
def wm (x : ℤ) : Fin 3 → ℤ := ![1, x, 0]

/-- Kanten des Turmgraphen R_2 (Zellen 0=(0,0),1=(0,1),2=(1,0),3=(1,1)); je Kante ein Gadgetknoten. -/
def E2 : Fin 4 → Fin 4 × Fin 4 := ![(0,1), (2,3), (0,2), (1,3)]

/-- Volle Enumeration n=2: alle Matrixfarben und alle Gadgetfarben (nur eigentliche). -/
def Zfull (X : Fin 4 → ℤ) : ℤ :=
  ∑ c : Fin 4 → Fin 3, ∑ g : Fin 4 → Fin 3,
    (if ∀ e, g e ≠ c (E2 e).1 ∧ g e ≠ c (E2 e).2 then 1 else 0) *
      ((∏ i, wm (X i) (c i)) * ∏ e, wg (g e))

def e4 : (Fin 4 → Fin 3) ≃ Fin 3 × Fin 3 × Fin 3 × Fin 3 where
  toFun c := (c 0, c 1, c 2, c 3)
  invFun p := ![p.1, p.2.1, p.2.2.1, p.2.2.2]
  left_inv c := by funext i; fin_cases i <;> rfl
  right_inv p := rfl

def G : Fin 3 → Fin 3 → ℤ := ![![1, 1, 0], ![1, 0, -1], ![0, -1, -1]]

theorem gsum (a b : Fin 3) : (∑ k : Fin 3, (if k ≠ a ∧ k ≠ b then (1:ℤ) else 0) * wg k) = G a b := by
  revert a b; decide

theorem sum_fun4 (f : (Fin 4 → Fin 3) → ℤ) :
    ∑ c, f c = ∑ a : Fin 3, ∑ b : Fin 3, ∑ d : Fin 3, ∑ e : Fin 3, f ![a, b, d, e] := by
  rw [← e4.symm.sum_comp]
  simp only [Fintype.sum_prod_type]
  rfl

set_option maxHeartbeats 4000000 in
theorem full_n2 (X : Fin 4 → ℤ) :
    Zfull X = 1 + X 0 + X 1 + X 2 + X 3 + X 0 * X 3 + X 1 * X 2 := by
  have hg : ∀ c : Fin 4 → Fin 3, (∑ g : Fin 4 → Fin 3,
      (if ∀ e, g e ≠ c (E2 e).1 ∧ g e ≠ c (E2 e).2 then (1:ℤ) else 0) * ∏ e, wg (g e))
      = ∏ e, ∑ k : Fin 3, (if k ≠ c (E2 e).1 ∧ k ≠ c (E2 e).2 then (1:ℤ) else 0) * wg k := by
    intro c
    rw [Finset.prod_univ_sum]
    refine Finset.sum_congr rfl (fun g _ => ?_)
    rw [Finset.prod_mul_distrib]
    congr 1
    by_cases h : ∀ e, g e ≠ c (E2 e).1 ∧ g e ≠ c (E2 e).2
    · rw [if_pos h, eq_comm]; exact Finset.prod_eq_one (fun e _ => if_pos (h e))
    · rw [if_neg h, eq_comm]; push_neg at h; obtain ⟨e, he⟩ := h
      exact Finset.prod_eq_zero (Finset.mem_univ e) (if_neg (fun h' => h'.2 (he h'.1)))
  unfold Zfull
  have : ∀ c : Fin 4 → Fin 3, (∑ g : Fin 4 → Fin 3,
      (if ∀ e, g e ≠ c (E2 e).1 ∧ g e ≠ c (E2 e).2 then (1:ℤ) else 0) *
        ((∏ i, wm (X i) (c i)) * ∏ e, wg (g e)))
      = (∏ i, wm (X i) (c i)) * ∏ e, ∑ k : Fin 3,
          (if k ≠ c (E2 e).1 ∧ k ≠ c (E2 e).2 then (1:ℤ) else 0) * wg k := by
    intro c; rw [← hg, Finset.mul_sum]; refine Finset.sum_congr rfl (fun g _ => by ring)
  rw [Finset.sum_congr rfl (fun c _ => this c)]
  simp only [gsum, Fin.prod_univ_four]
  rw [sum_fun4]
  simp only [Fin.sum_univ_three]
  simp [wm, G, E2]
  ring

end C_T99

namespace C_T99

/-- Unabhängige Mengen des Turmgraphen R_n (Bitmaske über n² Zellen, Zelle (i,j) = Bit i*n+j). -/
def indep (n v : Nat) : Bool :=
  (List.range (n * n)).all fun a => (List.range (n * n)).all fun b =>
    !(a < b && v.testBit a && v.testBit b && (a / n == b / n || a % n == b % n))

def popcount (v : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => (if v.testBit k then 1 else 0) + popcount v k

def nIndep (n : Nat) : Nat := ((List.range (2 ^ (n * n))).filter (indep n)).length
def nIndepSize (n k : Nat) : Nat :=
  ((List.range (2 ^ (n * n))).filter (fun v => indep n v && popcount v (n * n) == k)).length
def nIndepAbove (n : Nat) : Nat :=
  ((List.range (2 ^ (n * n))).filter (fun v => indep n v && n < popcount v (n * n))).length

def rook (n : Nat) : Nat := ((List.range (n + 1)).map fun k => Nat.choose n k ^ 2 * Nat.factorial k).sum

set_option maxRecDepth 100000 in
/-- Monome 7 (n=2), 34 (n=3) = Σ_k C(n,k)² k!; Maximalgrad n (keine unabhängige Menge größer n);
    Grad-n-Anteil hat n! Monome (Permutationsmatrizen). -/
theorem monomials :
    nIndep 2 = 7 ∧ nIndep 3 = 34 ∧ rook 2 = 7 ∧ rook 3 = 34 ∧
    nIndepAbove 2 = 0 ∧ nIndepAbove 3 = 0 ∧ nIndepSize 2 2 = 2 ∧ nIndepSize 3 3 = 6 := by decide +kernel

/-- G_2: Matrixknoten 0..3, Gadgetknoten 4..7 (je einer pro Konfliktkante), 8 Kanten. -/
def G2edges : List (Nat × Nat) := [(4,0),(4,1),(5,2),(5,3),(6,0),(6,2),(7,1),(7,3)]

def colour (v i : Nat) : Nat := (v / 3 ^ i) % 3

/-- Lemma 6: Boolesche Lösungen von (14)-(15) (one-hot x = Färbung, y_{e,c} = 1 - x_{u,c} - x_{v,c} muss in {0,1}
    liegen, ist also eindeutig) = eigentliche 3-Färbungen = 258. -/
theorem lemma6 :
    ((List.range (3 ^ 8)).filter (fun v => G2edges.all fun e => (List.range 3).all fun c =>
        (if colour v e.1 = c then 1 else 0) + (if colour v e.2 = c then 1 else 0) ≤ 1)).length = 258 ∧
    ((List.range (3 ^ 8)).filter (fun v => G2edges.all fun e => colour v e.1 != colour v e.2)).length = 258 := by
  decide +kernel

end C_T99

#print axioms C_T99.gadget_factor
#print axioms C_T99.full_n2
#print axioms C_T99.monomials
#print axioms C_T99.lemma6
