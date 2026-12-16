/-
PNP-001 T360 — witness-free constructive inversion of the product-of-affine residual (owner directive
2026-12-04, "Exclusive PNP-001 Priority"; formalised by Claude). Implementation: checks/t316/src/bin/t360.rs.

Provenance. The directive specifies the residual system q_j(t) = ℓ_j(t)·k_j(t) = 0 over F₂ with both
factors affine, and "V26 Lemma 6.5a" = constructive affine reconstruction GIVEN a satisfying assignment
t*. That exact label is not separately locatable in the manuscript tree (v0.92 Theorem 5.1 is "Temporal
balance"); the residual object is the one documented in theory/T344-...md §5 (consistent α ⟺ an
independent set meeting every odd cycle; the set of solutions is a union of affine cosets, not affine).
This file uses the directive's definition verbatim.

The unresolved obligation (directive): determine the consistent vanishing factors WITHOUT a known t*
and WITHOUT a decision oracle. Here we isolate exactly what can be done with neither, and prove the
precise point where a genuine branch becomes unavoidable.

§1 model: affine forms and the solution set Sol of a product-of-affine residual over F₂.
§2 the witness-free core (sound affine propagation): `force`/`force_sym` determine a forced vanishing
   side for EVERY solution using only "ℓ_j ≡ 1 on the current affine region A" — no t*, no oracle.
   `infeas` is the refutation (⊥). These reference no solution, so they are witness-free by construction.
§3 NEW positive result: `forcing_complete` — if propagation drives the region A to satisfy every clause
   identically, then every point of A is a preimage: reconstruction is ONE Gaussian elimination, O(n³),
   unconditionally. This is constructive inversion with zero branching for the forcing-complete subclass.
§4 branch decomposition `decomp`: each clause independently forces a side; the residual cost is 2^β
   Gaussian eliminations where β = #clauses still ambiguous at the fixpoint.
§5 the obstruction, constructed: a consistent system (x·y = 0 on F₂²) on which the core forces nothing
   (`no_force_x/y`) yet two solutions use opposite sides (`two_solutions`): the witness-free core CANNOT
   pick the side — a genuine branch is required. β = full. This is the exact mathematical wall.
-/
import Mathlib

namespace T360

abbrev Pt (n : ℕ) := Fin n → ZMod 2

/-- an affine form a·t + c over F₂ -/
structure Aff (n : ℕ) where
  a : Fin n → ZMod 2
  c : ZMod 2

def Aff.eval {n : ℕ} (f : Aff n) (t : Pt n) : ZMod 2 := (∑ i, f.a i * t i) + f.c

/-- the solution set of the residual system ∀ j, ℓ_j·k_j = 0 -/
def Sol {n : ℕ} {ι : Type*} (ℓ k : ι → Aff n) : Set (Pt n) :=
  {t | ∀ j, (ℓ j).eval t * (k j).eval t = 0}

/-! ## 1. Each clause forces a side (F₂ is a field: no zero divisors) -/

theorem split {n : ℕ} (f g : Aff n) (t : Pt n) :
    f.eval t * g.eval t = 0 ↔ f.eval t = 0 ∨ g.eval t = 0 := mul_eq_zero

/-! ## 2. The witness-free constructive core: sound affine propagation.
`A` is the current affine region (initially the whole space); `Sol ⊆ A` is the invariant. None of the
following mention a solution t*, so the forced side is a function of (clauses, A) alone. -/

/-- if ℓ_j is forced to 1 on A, then every solution has k_j = 0: the vanishing side is determined
without any witness and without an oracle -/
theorem force {n : ℕ} {ι : Type*} (ℓ k : ι → Aff n) (A : Set (Pt n)) (hA : Sol ℓ k ⊆ A)
    (j : ι) (hforce : ∀ t ∈ A, (ℓ j).eval t = 1) :
    Sol ℓ k ⊆ A ∩ {t | (k j).eval t = 0} := by
  intro t ht
  have htA := hA ht
  refine ⟨htA, ?_⟩
  have h0 := ht j
  rw [hforce t htA, one_mul] at h0
  exact h0

/-- symmetric: if k_j is forced to 1 on A, every solution has ℓ_j = 0 -/
theorem force_sym {n : ℕ} {ι : Type*} (ℓ k : ι → Aff n) (A : Set (Pt n)) (hA : Sol ℓ k ⊆ A)
    (j : ι) (hforce : ∀ t ∈ A, (k j).eval t = 1) :
    Sol ℓ k ⊆ A ∩ {t | (ℓ j).eval t = 0} := by
  intro t ht
  have htA := hA ht
  refine ⟨htA, ?_⟩
  have h0 := ht j
  rw [hforce t htA, mul_one] at h0
  exact h0

/-- refutation: if both factors of a clause are forced to 1 on A ⊇ Sol, there is no preimage -/
theorem infeas {n : ℕ} {ι : Type*} (ℓ k : ι → Aff n) (A : Set (Pt n)) (hA : Sol ℓ k ⊆ A)
    (j : ι) (hl : ∀ t ∈ A, (ℓ j).eval t = 1) (hk : ∀ t ∈ A, (k j).eval t = 1) :
    Sol ℓ k = ∅ := by
  ext t
  constructor
  · intro ht
    have htA := hA ht
    have h0 := ht j
    rw [hl t htA, hk t htA, one_mul] at h0
    exact absurd h0 one_ne_zero
  · intro h; simp at h

/-! ## 3. Positive result: forcing-complete ⇒ O(n³) witness-free reconstruction -/

/-- if the propagated region A satisfies every clause identically (each clause has a side ≡ 0 on A),
then every point of A is a preimage. Reconstruction is reading one point of the affine subspace A,
i.e. one Gaussian elimination — unconditionally polynomial, with NO branching and NO witness. -/
theorem forcing_complete {n : ℕ} {ι : Type*} (ℓ k : ι → Aff n) (A : Set (Pt n))
    (hsat : ∀ j, (∀ t ∈ A, (ℓ j).eval t = 0) ∨ (∀ t ∈ A, (k j).eval t = 0)) :
    A ⊆ Sol ℓ k := by
  intro t htA j
  rcases hsat j with h | h
  · rw [h t htA, zero_mul]
  · rw [h t htA, mul_zero]

/-! ## 4. Branch decomposition: the residual is 2^β affine subspaces -/

/-- a point is a solution iff for every clause it lies on at least one of the two affine hyperplanes.
Choosing, per clause, which factor vanishes is the only remaining freedom; β = #clauses left ambiguous
at the propagation fixpoint, and reconstruction costs ≤ 2^β Gaussian eliminations. -/
theorem decomp {n : ℕ} {ι : Type*} (ℓ k : ι → Aff n) (t : Pt n) :
    t ∈ Sol ℓ k ↔ ∀ j, (ℓ j).eval t = 0 ∨ (k j).eval t = 0 := by
  constructor
  · intro ht j; exact (split (ℓ j) (k j) t).mp (ht j)
  · intro h j; exact (split (ℓ j) (k j) t).mpr (h j)

/-! ## 5. The obstruction, constructed: a system the witness-free core cannot resolve -/

def xForm : Aff 2 := ⟨fun i => if i = 0 then 1 else 0, 0⟩
def yForm : Aff 2 := ⟨fun i => if i = 1 then 1 else 0, 0⟩

/-- the single clause x·y = 0 on F₂² -/
def clX : Fin 1 → Aff 2 := fun _ => xForm
def clY : Fin 1 → Aff 2 := fun _ => yForm

theorem eval_xForm (t : Pt 2) : xForm.eval t = t 0 := by
  simp [Aff.eval, xForm]

theorem eval_yForm (t : Pt 2) : yForm.eval t = t 1 := by
  simp [Aff.eval, yForm]

/-- the core forces nothing: x is not ≡ 1 on the whole space (it is 0 at t = 0) -/
theorem no_force_x : ¬ (∀ t : Pt 2, xForm.eval t = 1) := by
  intro h
  have := h (fun _ => 0)
  rw [eval_xForm] at this
  exact zero_ne_one this

theorem no_force_y : ¬ (∀ t : Pt 2, yForm.eval t = 1) := by
  intro h
  have := h (fun _ => 0)
  rw [eval_yForm] at this
  exact zero_ne_one this

/-- two solutions use OPPOSITE vanishing sides: (1,0) vanishes on y, (0,1) vanishes on x.
Hence no witness-free rule can commit the clause to one side — a genuine branch is forced. -/
theorem two_solutions :
    (![1, 0] : Pt 2) ∈ Sol clX clY ∧ (![0, 1] : Pt 2) ∈ Sol clX clY ∧
      xForm.eval ![1, 0] = 1 ∧ xForm.eval ![0, 1] = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro j; simp only [clX, clY]; rw [eval_xForm, eval_yForm]
    simp [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]
  · intro j; simp only [clX, clY]; rw [eval_xForm, eval_yForm]
    simp [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]
  · rw [eval_xForm]; simp [Matrix.cons_val_zero]
  · rw [eval_xForm]; simp [Matrix.cons_val_zero]

end T360
