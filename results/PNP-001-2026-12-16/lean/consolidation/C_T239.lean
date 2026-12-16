-- T239-finite-interface-obstructions-recursive-witness-composition-2026-12-01.md, Z. 11–14: „M_ij = ∃ cross edge with colours (i, j); c_A, c_B mergeable by a colour permutation π iff M_{π(j),j} = 0 ∀j“; „Table over all 512 matrices (cyclic shift / any permutation): rows 3: 84/57/78, 4: 126/45/81, 5: 126/18/36, 6: 84/3/6, ≥ 7: 0“; „Exactly 15 minimal incompatible patterns: 3 full rows, 3 full columns, 9 2×2 rectangles; each failure has a witness of ≤ 4 cross edges“; „Three cross edges: only ‚A-colours equal, B-colours all distinct‘ or the reverse are incompatible; 36 of 729“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Fin.VecNotation

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false

namespace C_T239

/-! ### Z. 11 (allgemein, beliebige Kreuzkantenmenge) -/
/-- Kreuzkanten als Liste von Farbpaaren (c_A(u), c_B(v)); Verschmelzung mit π: c_A ∪ π∘c_B echt. -/
theorem merge_iff (E : List (Fin 3 × Fin 3)) (π : Fin 3 → Fin 3) :
    (∀ e ∈ E, e.1 ≠ π e.2) ↔ ∀ j, ¬ ((π j, j) ∈ E) := by
  constructor
  · intro h j hj; exact h _ hj rfl
  · rintro h ⟨i, j⟩ he hij; simp at hij; subst hij; exact h j he

/-! ### Z. 12–13: Matrizen als Bitmasken m < 512, Eintrag (i,j) = Bit 3i+j -/
def ent (m : ℕ) (i j : Fin 3) : Bool := m.testBit (3 * i.val + j.val)
def ones (m : ℕ) : ℕ := ((List.finRange 3).flatMap fun i => (List.finRange 3).filter fun j => ent m i j).length
def perms : List (Fin 3 → Fin 3) := [id, ![0,2,1], ![1,0,2], ![1,2,0], ![2,0,1], ![2,1,0]]
def cyc : List (Fin 3 → Fin 3) := [id, ![1,2,0], ![2,0,1]]
def compat (P : List (Fin 3 → Fin 3)) (m : ℕ) : Bool := P.any fun π => (List.finRange 3).all fun j => !ent m (π j) j
def row (P : List (Fin 3 → Fin 3)) (k : ℕ) : ℕ × ℕ × ℕ :=
  let ms := (List.range 512).filter fun m => ones m = k
  (ms.length, (ms.filter (compat cyc)).length, (ms.filter (compat P)).length)

theorem perms_are_all : ∀ π : Fin 3 → Fin 3, Function.Bijective π ↔ π ∈ perms := by decide
theorem table : row perms 3 = (84, 57, 78) ∧ row perms 4 = (126, 45, 81) ∧ row perms 5 = (126, 18, 36) ∧
    row perms 6 = (84, 3, 6) ∧ (row perms 7).2 = (0, 0) ∧ (row perms 8).2 = (0, 0) ∧ (row perms 9).2 = (0, 0) := by
  decide +kernel

/-- minimal inkompatibel: inkompatibel, aber Entfernen jeder Eins macht kompatibel. -/
def minimal (m : ℕ) : Bool :=
  !compat perms m && (List.range 9).all fun b => !m.testBit b || compat perms (m - 2 ^ b)
def fullRow (i : ℕ) : ℕ := 7 * 2 ^ (3 * i)
def fullCol (j : ℕ) : ℕ := 73 * 2 ^ j
def rect (i i' j j' : ℕ) : ℕ := 2 ^ (3*i+j) + 2 ^ (3*i+j') + 2 ^ (3*i'+j) + 2 ^ (3*i'+j')
def patterns : List ℕ :=
  [fullRow 0, fullRow 1, fullRow 2, fullCol 0, fullCol 1, fullCol 2] ++
  ([(0,1),(0,2),(1,2)].flatMap fun r => [(0,1),(0,2),(1,2)].map fun c => rect r.1 r.2 c.1 c.2)
theorem fifteen_minimal : (∀ m < 512, minimal m = true ↔ m ∈ patterns) ∧ patterns.Nodup ∧ patterns.length = 15 := by
  decide +kernel
/-- Jede Inkompatibilität enthält eines der 15 Muster (≤ 4 Kreuzkanten). -/
theorem witness_le4 : ∀ m < 512, compat perms m = false → patterns.any fun p => (p &&& m) == p ∧ ones p ≤ 4 := by
  decide +kernel

/-! ### Z. 14: drei Kreuzkanten, Farben (a_k, b_k), 3^6 = 729 Belegungen -/
def compat3 (a b : Fin 3 → Fin 3) : Bool := perms.any fun π => (List.finRange 3).all fun k => a k != π (b k)
def allEq (a : Fin 3 → Fin 3) : Bool := a 0 == a 1 && a 1 == a 2
def allDist (a : Fin 3 → Fin 3) : Bool := a 0 != a 1 && a 1 != a 2 && a 0 != a 2
theorem three_edges : ∀ a b : Fin 3 → Fin 3,
    compat3 a b = false ↔ ((allEq a && allDist b) || (allDist a && allEq b)) = true := by decide +kernel
theorem three_edges_count :
    (Finset.univ.filter fun p : (Fin 3 → Fin 3) × (Fin 3 → Fin 3) => compat3 p.1 p.2 = false).card = 36 := by
  decide +kernel

end C_T239
#print axioms C_T239.merge_iff
#print axioms C_T239.perms_are_all
#print axioms C_T239.table
#print axioms C_T239.fifteen_minimal
#print axioms C_T239.witness_le4
#print axioms C_T239.three_edges
#print axioms C_T239.three_edges_count
