/-
PNP-001 T313 — recursive algebraic state compression over F₃ (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t313/elim.rs.
§1 p_ab = a²b − ab²; the cyclic sum p_ab + p_bc + p_ca = −(a−b)(b−c)(c−a) is NOT an identity on F₃: it vanishes
   exactly when {a,b,c} is not rainbow, i.e. it is the exact elimination constraint of an interior vertex with
   boundary neighbours a, b, c.
§2 quadratic span bound: all such constraints of independent interior vertices lie in span{p_ij}, dim ≤ |B|².
§3 adjacent interior vertices: the owner's four-point constraint is the exact elimination constraint; on proper
   boundary edges it is the disequality (a+b) ≠ (c+d) of the "missing colours" −(a+b), −(c+d): the reduced system is
   again a 3-colouring constraint (invariant representation, no complexity drop).
-/
import Mathlib

namespace T313

abbrev F := ZMod 3

def p (a b : F) : F := a ^ 2 * b - a * b ^ 2

/-! ## 1. Cyclic sum = elimination constraint of a degree-3 interior vertex -/

theorem cyclic_sum (a b c : F) : p a b + p b c + p c a = -((a - b) * (b - c) * (c - a)) := by
  unfold p; ring

theorem cyclic_not_identity : p 0 1 + p 1 2 + p 2 0 ≠ 0 := by decide

theorem deg3_elim : ∀ a b c : F, (∃ x : F, x ≠ a ∧ x ≠ b ∧ x ≠ c) ↔ p a b + p b c + p c a = 0 := by
  unfold p; decide

/-- An interior vertex with at most two boundary neighbours imposes no constraint (absorption, cf. T314 D² = J). -/
theorem deg2_free : ∀ a b : F, ∃ x : F, x ≠ a ∧ x ≠ b := by decide

/-! ## 2. Quadratic span bound for independent interior vertices -/

/-- The generator p_ij as a function of a boundary colouring x : Fin n → F. -/
def P (n : ℕ) (ij : Fin n × Fin n) : (Fin n → F) → F := fun x => p (x ij.1) (x ij.2)

theorem span_quadratic (n : ℕ) :
    Module.finrank F (Submodule.span F (Set.range (P n))) ≤ n * n := by
  have := finrank_range_le_card (R := F) (b := P n)
  simpa [Set.finrank, Fintype.card_prod, Fintype.card_fin] using this

/-- Every degree-3 elimination constraint lies in that span (so independent eliminations never leave it). -/
theorem constraint_mem_span (n : ℕ) (i j k : Fin n) :
    (fun x : Fin n → F => p (x i) (x j) + p (x j) (x k) + p (x k) (x i)) ∈
      Submodule.span F (Set.range (P n)) := by
  have h : (fun x : Fin n → F => p (x i) (x j) + p (x j) (x k) + p (x k) (x i)) =
      P n (i, j) + P n (j, k) + P n (k, i) := by funext x; rfl
  rw [h]
  exact Submodule.add_mem _ (Submodule.add_mem _ (Submodule.subset_span ⟨_, rfl⟩)
    (Submodule.subset_span ⟨_, rfl⟩)) (Submodule.subset_span ⟨_, rfl⟩)

/-- The span is linear, the conjunction is not: two nonzero generator values whose sum is zero, so a linear combination of
constraints can vanish where the conjunction fails (so linear rank does not decide simultaneous satisfiability). -/
theorem sum_loses_zeros : (p 1 2 : F) ≠ 0 ∧ p 2 1 ≠ 0 ∧ p 1 2 + p 2 1 = 0 := by decide

/-! ## 3. Adjacent interior vertices: the four-point constraint -/

def q (a b c d : F) : F := (a - b) ^ 2 * (c - d) ^ 2 * (1 - (a + b - c - d) ^ 2)

set_option maxRecDepth 100000 in
/-- u adjacent to boundary a, b; v adjacent to boundary c, d; u ~ v. Extension exists ⇔ q = 0. -/
theorem four_point : ∀ a b c d : F,
    (∃ x y : F, x ≠ a ∧ x ≠ b ∧ y ≠ c ∧ y ≠ d ∧ x ≠ y) ↔ q a b c d = 0 := by
  unfold q; decide

theorem edge_sq : ∀ a b : F, a ≠ b ↔ (a - b) ^ 2 = 1 := by decide

/-- The missing colour of a proper edge is −(a+b) (witness reconstruction, constructive). -/
theorem missing : ∀ a b : F, a ≠ b → (-(a + b) ≠ a ∧ -(a + b) ≠ b) := by decide

set_option maxRecDepth 100000 in
/-- Invariant representation: on proper edges the four-point constraint is a 3-colouring disequality
between the derived variables σ = a + b. -/
theorem four_point_sigma : ∀ a b c d : F, a ≠ b → c ≠ d → (q a b c d = 0 ↔ a + b ≠ c + d) := by
  unfold q; decide

/-! ## 4. Owner's rank-3 channel decomposition (owner computation 2026-12-04, verified here)
M_j(a,b) = (a−b)²[1 − (a+b+j)²] is the indicator "edge (a,b) proper with missing colour j". -/

def M (j a b : F) : F := (a - b) ^ 2 * (1 - (a + b + j) ^ 2)

theorem M_channel : ∀ j a b : F, M j a b = if a ≠ b ∧ -(a + b) = j then 1 else 0 := by unfold M; decide

set_option maxRecDepth 100000 in
/-- The four-point polynomial equals Σ_j M_j(a,b) M_j(c,d) as a function on F₃⁴; the owner's condition
Σ_j M_j(a,b) M_j(c,d) = 0 is therefore exactly the extension condition of `four_point`. -/
theorem rank3_decomp : ∀ a b c d : F, q a b c d = M 0 a b * M 0 c d + M 1 a b * M 1 c d + M 2 a b * M 2 c d := by
  unfold q M; decide

/-- Rows (1,2), (0,2), (0,1) (missing colours 0, 1, 2): the ab|cd matricisation contains the 3×3 identity minor,
so together with `rank3_decomp` its rank is exactly 3. -/
def r : Fin 3 → F × F := ![(1, 2), (0, 2), (0, 1)]

theorem rank3_minor : ∀ i j : Fin 3, q (r i).1 (r i).2 (r j).1 (r j).2 = if i = j then 1 else 0 := by
  unfold q r; decide

/-! ## 5. Recursive closure: contracting the channel gives a disequality on derived variables
After the channel substitution σ = −(a+b) the allowed relation is σ_ab ≠ σ_cd, i.e. the matrix J − I on F₃, which is
invertible over F₃ (det = 2). The reduced system is again a 3-colouring instance (closed class), and a matching of k
such channel edges has full rank 3^k (Kronecker, cf. T312 `kron_det_ne`): local rank 3 does not give a global bound. -/

def JI3 : Matrix (Fin 3) (Fin 3) F := fun i j => if i = j then 0 else 1

theorem JI3_det : JI3.det = 2 := by rw [Matrix.det_fin_three]; simp [JI3]; decide

theorem JI3_invertible : JI3.det ≠ 0 := by rw [JI3_det]; decide

end T313
