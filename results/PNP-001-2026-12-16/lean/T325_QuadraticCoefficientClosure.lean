/-
PNP-001 T325–T330 — global quadratic information compression (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t316/src/bin/t325.rs.
Every indicator q = q_L (T321) on F₂^d is a quadratic function q(x) = Σ_{i∈x} a_i + Σ_{i<j∈x} b_ij with coefficient
vector θ = (a, b) in the FIXED space F₂^{d(d+1)/2}: q(x) = ⟨θ, ev(x)⟩ is linear in θ. All T320/T321 rules (planes,
polarization, kernel radical) are linear consequences in θ-space. This file proves:
§1 anchored rank-two Pfaffian identities: with det(u,v) = 1, det(x,y) = det(x,u)det(y,v) + det(x,v)det(y,u) and
   q(x) = det(x,u) + det(x,v) + det(x,u)det(x,v); anchored coordinates are a bijection.
§2 completeness: coefficients (a, b) satisfying the anchored identities are realised by some colouring L, and every
   colouring satisfies them. Hence the anchored identities are the COMPLETE nonlinear residual of the θ-relaxation.
§3 polynomial cumulative complexity: a strictly increasing chain of subspaces (rank growth) or of finite clause sets
   (monotone clause accumulation) has length at most the dimension, resp. the number of possible clauses.
-/
import Mathlib

namespace T325

set_option synthInstance.maxSize 100000

abbrev V := Fin 2 × Fin 2

def q (v : V) : Fin 2 := v.1 + v.2 + v.1 * v.2
def det (x y : V) : Fin 2 := x.1 * y.2 + x.2 * y.1

/-! ## 1. Anchored rank-two Pfaffian identities -/

/-- 4×4 Pfaffian Pf(x,y,u,v) = 0 solved for det(x,y) when det(u,v) = 1. -/
theorem anchored_pfaffian : ∀ x y u v : V, det u v = 1 →
    det x y = det x u * det y v + det x v * det y u := by decide

theorem anchored_q : ∀ x u v : V, det u v = 1 → q x = det x u + det x v + det x u * det x v := by decide

theorem anchored_coords_exist : ∀ u v : V, det u v = 1 → ∀ α β : Fin 2, ∃ p : V, det p u = α ∧ det p v = β := by
  decide

theorem anchored_coords_unique : ∀ u v p p' : V, det u v = 1 → det p u = det p' u → det p v = det p' v → p = p' := by
  decide

/-! ## 2. Completeness of the anchored identities -/

/-- Soundness: a colouring's coefficients satisfy the anchored identities. -/
theorem anchored_sound {ι : Type*} (L : ι → V) (u v : ι) (huv : det (L u) (L v) = 1) :
    (∀ i j, det (L i) (L j) = det (L i) (L u) * det (L j) (L v) + det (L i) (L v) * det (L j) (L u)) ∧
    (∀ i, q (L i) = det (L i) (L u) + det (L i) (L v) + det (L i) (L u) * det (L i) (L v)) :=
  ⟨fun _ _ => anchored_pfaffian _ _ _ _ huv, fun _ => anchored_q _ _ _ huv⟩

/-- Completeness: any coefficient data (a, b) satisfying the anchored identities is realised by a colouring. -/
theorem anchored_complete {ι : Type*} (a : ι → Fin 2) (b : ι → ι → Fin 2) (u v : ι)
    (hb : ∀ i j, b i j = b i u * b j v + b i v * b j u)
    (ha : ∀ i, a i = b i u + b i v + b i u * b i v) :
    ∃ L : ι → V, (∀ i, q (L i) = a i) ∧ ∀ i j, det (L i) (L j) = b i j := by
  refine ⟨fun i => (b i v, b i u), fun i => ?_, fun i j => ?_⟩
  · rw [ha i]; exact (by decide : ∀ s t : Fin 2, t + s + t * s = s + t + s * t) _ _
  · rw [hb i j]; exact (by decide : ∀ p r s t : Fin 2, p * r + s * t = s * t + p * r) _ _ _ _

/-! ## 3. Polynomial cumulative complexity -/

/-- Rank growth: a strictly increasing chain of subspaces of length N forces N ≤ dim. -/
theorem rank_chain {K E : Type*} [Field K] [AddCommGroup E] [Module K E] [FiniteDimensional K E]
    (S : ℕ → Submodule K E) (N : ℕ) (h : ∀ k < N, S k < S (k + 1)) : N ≤ Module.finrank K E := by
  have step : ∀ k ≤ N, k ≤ Module.finrank K (S k) := by
    intro k; induction k with
    | zero => intro _; exact Nat.zero_le _
    | succ k ih =>
      intro hk
      have := Submodule.finrank_lt_finrank_of_lt (h k (by omega))
      have := ih (by omega); omega
  exact (step N le_rfl).trans (Submodule.finrank_le _)

/-- Clause saturation: a strictly increasing chain of clause sets over a finite universe has length ≤ its size. -/
theorem clause_chain {α : Type*} [Fintype α] [DecidableEq α] (S : ℕ → Finset α) (N : ℕ)
    (h : ∀ k < N, S k ⊂ S (k + 1)) : N ≤ Fintype.card α := by
  have step : ∀ k ≤ N, k ≤ (S k).card := by
    intro k; induction k with
    | zero => intro _; exact Nat.zero_le _
    | succ k ih =>
      intro hk
      have := Finset.card_lt_card (h k (by omega))
      have := ih (by omega); omega
  exact (step N le_rfl).trans (Finset.card_le_univ _)

end T325
