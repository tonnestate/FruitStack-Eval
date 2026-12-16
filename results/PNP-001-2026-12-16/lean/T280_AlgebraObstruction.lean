import Mathlib

/-!
# PNP-001 · T280 — Obstruction: shared linear bases closed under products

Provenance
* Baseline: B. Tonn, V26 (2 Dec 2026), https://zenodo.org/records/24747741 (unchanged).
* Builds on T278 (elimination step `Qₓ(f) = f|ₓ₌₀ · f|ₓ₌₁`) and T279 (`PolyElim`).
* NEW in T280 (Claude, 2026-12-03), kernel-verified:
  - 280.1 Any F₂-subspace `V` of Boolean functions that contains `1`, is closed under
    pointwise products (i.e. a shared basis with structure constants `b_j b_k ∈ span B`,
    which `Qₓ` requires to be computed inside the basis), and contains `m` Boolean
    functions realising all `2^m` violation patterns, contains `2^m` linearly independent
    elements (the pattern idempotents). Hence every such basis has `≥ 2^m` elements.
  - 280.2 `m` variable-disjoint Positive Exact-One clauses (input size `3m`) realise all
    `2^m` patterns. So the mechanism "shared linear basis, closed under multiplication,
    containing the input constraints" needs exponential dimension already on trivially
    satisfiable inputs.
  Scope: the obstruction applies to representations whose span is multiplicatively
  closed. It does not cover representations that realise only selected products without
  structure constants, or nonlinear (circuit/DAG) representations — those fall under the
  open `PolyElim` of T279. No claim about P vs NP.
-/

namespace PNP001.T280

abbrev Fn := (ℕ → Bool) → ZMod 2

variable {m : ℕ}

/-- Pattern idempotent `e_S = ∏_{j∈S} g_j · ∏_{j∉S} (1 + g_j)`. -/
def e (g : Fin m → Fn) (S : Finset (Fin m)) : Fn := ∏ j, if j ∈ S then g j else 1 + g j

theorem e_mem (V : Submodule (ZMod 2) Fn) (h1 : (1 : Fn) ∈ V)
    (hmul : ∀ f ∈ V, ∀ g ∈ V, f * g ∈ V) (g : Fin m → Fn) (hg : ∀ j, g j ∈ V)
    (S : Finset (Fin m)) : e g S ∈ V := by
  apply Finset.prod_induction _ (· ∈ V) (fun a b ha hb => hmul a ha b hb) h1
  intro j _
  split_ifs
  · exact hg j
  · exact V.add_mem h1 (hg j)

theorem e_eval (g : Fin m → Fn) (S T : Finset (Fin m)) (x : ℕ → Bool)
    (hx : ∀ j, (g j x = 1 ↔ j ∈ T)) (hb : ∀ j, g j x = 0 ∨ g j x = 1) :
    e g S x = if S = T then 1 else 0 := by
  have one : (1 : ZMod 2) + 1 = 0 := by decide
  simp only [e, Finset.prod_apply]
  split_ifs with hST
  · subst hST
    apply Finset.prod_eq_one
    intro j _
    split_ifs with hj
    · exact (hx j).2 hj
    · rcases hb j with h | h
      · simp [h]
      · exact absurd ((hx j).1 h) hj
  · obtain ⟨j, hj⟩ : ∃ j, ¬ (j ∈ S ↔ j ∈ T) := by
      by_contra hc; push Not at hc; exact hST (Finset.ext hc)
    apply Finset.prod_eq_zero (Finset.mem_univ j)
    by_cases hS : j ∈ S
    · have hT : j ∉ T := fun h => hj ⟨fun _ => h, fun _ => hS⟩
      simp only [hS, ite_true]
      rcases hb j with h | h
      · simpa using h
      · exact absurd ((hx j).1 h) hT
    · have hT : j ∈ T := by tauto
      simp only [hS, ite_false, Pi.add_apply, Pi.one_apply]
      rw [(hx j).2 hT, one]

/-- 280.1 Exponential dimension of any multiplicatively closed span. -/
theorem obstruction (V : Submodule (ZMod 2) Fn) (h1 : (1 : Fn) ∈ V)
    (hmul : ∀ f ∈ V, ∀ g ∈ V, f * g ∈ V) (g : Fin m → Fn) (hg : ∀ j, g j ∈ V)
    (hb : ∀ j x, g j x = 0 ∨ g j x = 1)
    (hpat : ∀ T : Finset (Fin m), ∃ x, ∀ j, (g j x = 1 ↔ j ∈ T)) :
    (∀ S, e g S ∈ V) ∧ LinearIndependent (ZMod 2) (e g) ∧
      Fintype.card (Finset (Fin m)) = 2 ^ m := by
  refine ⟨e_mem V h1 hmul g hg, ?_, by simp⟩
  rw [linearIndependent_iff']
  intro s c hsum T hT
  obtain ⟨x, hx⟩ := hpat T
  have := congrFun hsum x
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply,
    e_eval g _ T x hx (fun j => hb j x), mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq', hT, ite_true] at this
  exact this

/-! ## 280.2 Disjoint Exact-One clauses realise all patterns.
Clause `j` is `(3j, 3j+1, 3j+2)`; `g j` is its violation indicator. -/

def ok (x : ℕ → Bool) (j : ℕ) : Bool :=
  (x (3 * j)).toNat + (x (3 * j + 1)).toNat + (x (3 * j + 2)).toNat == 1

def gDisj (j : Fin m) : Fn := fun x => if ok x j then 0 else 1

def patPt (T : Finset (Fin m)) : ℕ → Bool := fun i =>
  decide (i % 3 = 0) && (if h : i / 3 < m then decide (⟨i / 3, h⟩ ∉ T) else false)

theorem disj_patterns (T : Finset (Fin m)) : ∀ j, (gDisj j (patPt T) = 1 ↔ j ∈ T) := by
  intro j
  have d0 : (3 * (j : ℕ)) / 3 = j := by omega
  have r1 : (3 * (j : ℕ) + 1) % 3 = 1 := by omega
  have r2 : (3 * (j : ℕ) + 2) % 3 = 2 := by omega
  have hj : (3 * (j : ℕ)) / 3 < m := by rw [d0]; exact j.2
  have one : (1 : ZMod 2) ≠ 0 := by decide
  simp only [gDisj, ok, patPt, r1, r2, Nat.mul_mod_right, d0, hj, dite_true]
  by_cases h : j ∈ T <;> simp [h, one]

theorem disj_bool (j : Fin m) (x : ℕ → Bool) : gDisj j x = 0 ∨ gDisj j x = 1 := by
  unfold gDisj; split_ifs <;> simp

/-- 280.2 Main obstruction for Positive Exact-One input. -/
theorem exactOne_obstruction (V : Submodule (ZMod 2) Fn) (h1 : (1 : Fn) ∈ V)
    (hmul : ∀ f ∈ V, ∀ g ∈ V, f * g ∈ V) (hg : ∀ j : Fin m, gDisj j ∈ V) :
    LinearIndependent (ZMod 2) (e (gDisj (m := m))) ∧ (∀ S, e (gDisj (m := m)) S ∈ V) ∧
      Fintype.card (Finset (Fin m)) = 2 ^ m := by
  obtain ⟨a, b, c⟩ := obstruction V h1 hmul gDisj hg disj_bool fun T => ⟨_, disj_patterns T⟩
  exact ⟨b, a, c⟩

end PNP001.T280

#print axioms PNP001.T280.obstruction
#print axioms PNP001.T280.exactOne_obstruction
