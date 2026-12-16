/-
PNP-001 — Rank elimination, signature pruning and algebraic selection (2026-12-06). No `sorry`.

  `consistent_iff_no_left_kernel` : M x = c solvable ⟺ every functional φ with φ ∘ M = 0 has φ c = 0
                                    (exact rank criterion of a conditionally linear block; the failing φ is
                                    the left-kernel inconsistency certificate).
  `collision_discard_larger`      : in a monotone left set, of two candidates with equal signature the
                                    larger is never the least member — discarding it is always sound.
  `density_truncation`            : if the members of a finite candidate set have pairwise distinct
                                    signatures inside a set of size ≤ p, then at most p candidates lie
                                    above the least member (keep the p largest).
  `selman_descent`                : a selector on a self-reducible predicate preserves satisfiability
                                    along the whole descent.
-/
import Mathlib

namespace PNPRankSel

/-! ## 1. Rank criterion and left-kernel certificates -/

theorem consistent_iff_no_left_kernel {K X V : Type*} [Field K] [AddCommGroup X] [Module K X]
    [AddCommGroup V] [Module K V] (M : X →ₗ[K] V) (c : V) :
    (∃ x, M x = c) ↔ ∀ φ : Module.Dual K V, φ.comp M = 0 → φ c = 0 := by
  constructor
  · rintro ⟨x, rfl⟩ φ hφ
    simpa using LinearMap.congr_fun hφ x
  · intro h
    have hc : c ∈ LinearMap.range M := by
      rw [← Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff]
      intro φ hφ
      apply h
      ext x
      exact (Submodule.mem_dualAnnihilator φ).mp hφ _ (LinearMap.mem_range_self M x)
    exact hc

/-! ## 2. Signature collisions in a monotone left set -/

section LeftSet
variable {α σ : Type*} [LinearOrder α]

/-- `P` is upward closed (the left-set predicate "a witness ≤ u exists"), and equal signatures force
equal membership. -/
theorem collision_discard_larger (P : α → Prop) (K : α → σ)
    (hK : ∀ u v, K u = K v → (P u ↔ P v)) {u v : α} (huv : u < v) (hcol : K u = K v) :
    ¬ (P v ∧ ∀ w, P w → v ≤ w) := by
  rintro ⟨hv, hmin⟩
  have hu : P u := (hK u v hcol).mpr hv
  exact absurd (hmin u hu) (not_le.mpr huv)

theorem density_truncation (P : α → Prop) [DecidablePred P] (K : α → σ) (S : Finset α)
    (hmono : ∀ u v, u ≤ v → P u → P v) (hinj : ∀ u ∈ S, ∀ v ∈ S, P u → P v → K u = K v → u = v)
    (T : Finset σ) (hT : ∀ u ∈ S, P u → K u ∈ T) (p : ℕ) (hp : T.card ≤ p)
    (t : α) (ht : P t) :
    (S.filter (fun w => t ≤ w)).card ≤ p := by
  have hsub : S.filter (fun w => t ≤ w) ⊆ S.filter P := by
    intro w hw
    simp only [Finset.mem_filter] at hw ⊢
    exact ⟨hw.1, hmono t w hw.2 ht⟩
  refine (Finset.card_le_card hsub).trans ?_
  have : (S.filter P).card ≤ T.card := by
    refine Finset.card_le_card_of_injOn K (fun u hu => ?_) (fun u hu v hv huv => ?_)
    · simp only [Finset.coe_filter, Set.mem_ofPred_eq] at hu
      exact hT u hu.1 hu.2
    · simp only [Finset.coe_filter, Set.mem_ofPred_eq] at hu hv
      exact hinj u hu.1 v hv.1 hu.2 hv.2 huv
  omega

end LeftSet

/-! ## 3. Selection along a self-reduction -/

theorem selman_descent {α : Type*} (sat : α → Prop) (split : α → α × α)
    (hself : ∀ a, sat a ↔ sat (split a).1 ∨ sat (split a).2)
    (sel : α → α → α) (hsel : ∀ x y, sat x ∨ sat y → sat (sel x y)) :
    ∀ (k : ℕ) (a : α), sat a → sat ((fun b => sel (split b).1 (split b).2)^[k] a)
  | 0, _, h => h
  | k + 1, a, h => by
    rw [Function.iterate_succ_apply]
    exact selman_descent sat split hself sel hsel k _ (hsel _ _ ((hself a).mp h))

end PNPRankSel

#print axioms PNPRankSel.consistent_iff_no_left_kernel
#print axioms PNPRankSel.collision_discard_larger
#print axioms PNPRankSel.density_truncation
#print axioms PNPRankSel.selman_descent
