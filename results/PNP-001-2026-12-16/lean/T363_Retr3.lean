/-
T363 §23.14–23.16 (Claude, 2026-12-05): value-dependent (three-valued) translation retractions for one product pair.
(23.14) Soundness: if for each value pair v of pair j0 a translation d_v (direction of S) moves j0 to the target t
        and keeps every other product zero on the class {val_j0 = v}, then R(z) = z + d_{val_j0(z)} maps Sol into
        Sol ∩ {val_j0 = t}; hence SAT(F) ↔ SAT(F ∧ val_j0 = t)  (`retract3`, `sat_iff_commit`).
        Pointwise certificate rule (`shift_rule`) and the admissibility lemma (`adm_closed`): the admissible
        translations of a pair form a subgroup of F₂² iff the pair is not constant on the class.
(23.16) Explicit counterexample (d = 5, four pairs): satisfiable, trivial matroid-parity core, and NO
        value-dependent translation retraction for any pair/target and NO single-direction retraction for any
        linear form, even with exact classes (`cex_*`, kernel `decide`).
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Powerset
import Mathlib.Tactic.FinCases

set_option synthInstance.maxSize 4096
set_option synthInstance.maxHeartbeats 400000

namespace T363R3

/-- (x+α)(y+β) = xy + αy + βx + αβ -/
theorem shift_prod (x y α β : ZMod 2) : (x + α) * (y + β) = x * y + α * y + β * x + α * β := by ring

/-- certificate rule: each admissible shift type is justified by one implied fact on the class -/
theorem shift_rule : ∀ x y α β : ZMod 2, x * y = 0 →
    ((α = 0 ∧ β = 0) ∨ (α = 1 ∧ β = 0 ∧ y = 0) ∨ (α = 0 ∧ β = 1 ∧ x = 0) ∨ (α = 1 ∧ β = 1 ∧ x + y = 1)) →
    (x + α) * (y + β) = 0 := by decide

/-- admissible shifts for a set P of value pairs -/
def adm (P : Finset (ZMod 2 × ZMod 2)) (s : ZMod 2 × ZMod 2) : Prop := ∀ p ∈ P, (p.1 + s.1) * (p.2 + s.2) = 0

instance (P : Finset (ZMod 2 × ZMod 2)) (s) : Decidable (adm P s) := by unfold adm; infer_instance

/-- (23.14 lemma) on a class whose value pairs lie in T = {00,01,10}: the admissible shifts are closed under
addition iff the class takes at least two value pairs (non-constant pair). -/
theorem adm_closed : ∀ P : Finset (ZMod 2 × ZMod 2), (∀ p ∈ P, p.1 * p.2 = 0) → P.Nonempty →
    ((∀ s u, adm P s → adm P u → adm P (s + u)) ↔ 2 ≤ P.card) := by decide

section General
variable {V ι : Type*} [AddCommGroup V] [DecidableEq ι]

/-- (23.14) value-dependent translation retraction. `L j`, `K j` affine with linear parts `L' j`, `K' j`;
`inS` the affine space S, closed under the direction subgroup D. -/
theorem retract3 (inS : V → Prop) (D : AddSubgroup V) (hS : ∀ z d, inS z → d ∈ D → inS (z + d))
    (L K : ι → V → ZMod 2) (L' K' : ι → V →+ ZMod 2)
    (hL : ∀ j z d, L j (z + d) = L j z + L' j d) (hK : ∀ j z d, K j (z + d) = K j z + K' j d)
    (j0 : ι) (t : ZMod 2 × ZMod 2) (ht : t.1 * t.2 = 0) (dv : ZMod 2 × ZMod 2 → V) (hD : ∀ v, dv v ∈ D)
    (hmove : ∀ v, L' j0 (dv v) = v.1 + t.1 ∧ K' j0 (dv v) = v.2 + t.2)
    (hadm : ∀ v j, j ≠ j0 → ∀ z, inS z → (∀ i, L i z * K i z = 0) → (L j0 z, K j0 z) = v →
        (L j z + L' j (dv v)) * (K j z + K' j (dv v)) = 0) :
    ∀ z, inS z → (∀ i, L i z * K i z = 0) →
      let w := z + dv (L j0 z, K j0 z)
      inS w ∧ (∀ i, L i w * K i w = 0) ∧ (L j0 w, K j0 w) = t := by
  intro z hz hsol
  have hv := hmove (L j0 z, K j0 z)
  have e1 : L j0 (z + dv (L j0 z, K j0 z)) = t.1 := by
    rw [hL, hv.1]; ring_nf; have : (2 : ZMod 2) = 0 := rfl; simp [this]
  have e2 : K j0 (z + dv (L j0 z, K j0 z)) = t.2 := by
    rw [hK, hv.2]; ring_nf; have : (2 : ZMod 2) = 0 := rfl; simp [this]
  refine ⟨hS _ _ hz (hD _), fun i => ?_, by rw [e1, e2]⟩
  by_cases hi : i = j0
  · subst hi; rw [e1, e2]; exact ht
  · rw [hL, hK]; exact hadm _ i hi z hz hsol rfl

/-- Corollary: committing pair j0 to t preserves satisfiability (both directions). -/
theorem sat_iff_commit (Sol : V → Prop) (val : V → ZMod 2 × ZMod 2) (t : ZMod 2 × ZMod 2)
    (R : V → V) (hR : ∀ z, Sol z → Sol (R z) ∧ val (R z) = t) :
    (∃ z, Sol z) ↔ (∃ z, Sol z ∧ val z = t) :=
  ⟨fun ⟨z, hz⟩ => ⟨R z, hR z hz⟩, fun ⟨z, hz, _⟩ => ⟨z, hz⟩⟩

end General

/-! ### 23.16 explicit counterexample, d = 5, points as naturals < 32, forms as bit masks -/
def par (n : ℕ) : ℕ := (n % 2 + n / 2 % 2 + n / 4 % 2 + n / 8 % 2 + n / 16 % 2) % 2
def dot (a z : ℕ) : ℕ := par (a &&& z)
/-- pairs (a, alpha, b, beta): l = a·z + alpha, k = b·z + beta -/
def P : Fin 4 → ℕ × ℕ × ℕ × ℕ
  | 0 => (6, 1, 23, 1) | 1 => (3, 1, 24, 1) | 2 => (4, 0, 22, 1) | 3 => (12, 0, 14, 0)
def val (j : Fin 4) (z : ℕ) : ℕ × ℕ := ((dot (P j).1 z + (P j).2.1) % 2, (dot (P j).2.2.1 z + (P j).2.2.2) % 2)
def sol (z : ℕ) : Bool := (List.finRange 4).all fun j => (val j z).1 * (val j z).2 = 0
def T3 : List (ℕ × ℕ) := [(0, 0), (0, 1), (1, 0)]

theorem cex_sat : (List.range 32).countP (fun z => sol z) = 12 := by decide

/-- no value-dependent translation retraction, for any pair j and target t, with EXACT classes -/
theorem cex_no_retract3 : (List.finRange 4).all (fun j => T3.all fun t => T3.any fun v =>
    (List.range 32).all fun d => (List.range 32).any fun z =>
      sol z && val j z == v && !(sol (z ^^^ d) && val j (z ^^^ d) == t)) = true := by decide

/-- no single-direction retraction (§18 type) for any linear form λ ≠ 0 and any committed value c -/
theorem cex_no_retract1 : ((List.range 31).map (· + 1)).all (fun lam => [0, 1].all fun c =>
    (List.range 32).all fun d => dot lam d != 1 || (List.range 32).any fun z =>
      sol z && dot lam z != c && !sol (z ^^^ d)) = true := by decide

/-- span of a list of vectors (as xor-closure) -/
def spanL : List ℕ → List ℕ
  | [] => [0]
  | v :: vs => let s := spanL vs; s ++ s.map (· ^^^ v)
def indep (vs : List ℕ) : Bool := (spanL vs).countP (· == 0) == 1
def vecs (j : Fin 4) : List ℕ := [(P j).1, (P j).2.2.1]

/-- ν* = 2: no three pairs are independent (six vectors in F₂⁵), and the trivial core: every nonzero x is
missed by the span of some independent two-pair packing -/
theorem cex_nu_le2 : ([[0,1,2],[0,1,3],[0,2,3],[1,2,3]] : List (List (Fin 4))).all
    (fun s => !indep (s.flatMap vecs)) = true := by decide
theorem cex_core_trivial : ((List.range 31).map (· + 1)).all (fun x =>
    ([[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]] : List (List (Fin 4))).any fun s =>
      indep (s.flatMap vecs) && !(spanL (s.flatMap vecs)).contains x) = true := by decide

/-! ### 23.16 cause: the first moment is a translation invariant of even-size sets in characteristic 2 -/
theorem moment_invariant {V : Type*} [AddCommGroup V] [DecidableEq V] (h2 : ∀ x : V, x + x = 0)
    (C : Finset V) (d : V) (hev : Even C.card) :
    (C.image (· + d)).sum id = C.sum id := by
  rw [Finset.sum_image (fun a _ b _ h => add_right_cancel h)]
  simp only [id, Finset.sum_add_distrib, Finset.sum_const]
  obtain ⟨k, hk⟩ := hev
  rw [hk, ← two_mul, mul_nsmul, two_nsmul, h2, nsmul_zero, add_zero]

/-- equal-size translation forces equal moments; in the counterexample every pair has three classes of
size 4 whose moments are pairwise distinct (and whose hulls share one 3-dim direction space) -/
def cls (j : Fin 4) (v : ℕ × ℕ) : List ℕ := (List.range 32).filter fun z => sol z && val j z == v
theorem cex_moments : (List.finRange 4).all (fun j =>
    (T3.map fun v => (cls j v).length) == [4, 4, 4] &&
    ((T3.map fun v => (cls j v).foldl (· ^^^ ·) 0).eraseDups).length == 3) = true := by decide

end T363R3

#print axioms T363R3.retract3
#print axioms T363R3.adm_closed
#print axioms T363R3.cex_no_retract3
#print axioms T363R3.cex_no_retract1
#print axioms T363R3.cex_core_trivial
#print axioms T363R3.moment_invariant
#print axioms T363R3.cex_moments
