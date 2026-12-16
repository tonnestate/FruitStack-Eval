import T287_GuardedGauss

/-!
# PNP-001 · T288 — Factor selection and conflict certificates (owner directive 2026-12-03)

Provenance
* Baseline: B. Tonn, V26, https://zenodo.org/records/24747741 (unchanged). Lemma 6.5a of V26:
  a satisfying residual assignment selects one vanishing affine factor per (basis) pair, and the
  selected system is consistent. Owner directive: investigate global selection/repair via linear
  dependencies `e ∈ span{w_j}`.
* Uses T287 (`holds`, `run`, `decide_correct`) unchanged. T273–T287 are not reopened.
* NEW in T288 (Claude, 2026-12-03), kernel-verified:
  - 288.1 `sat_iff_selection`: a pair system `ℓ_j·r_j = 0` is satisfiable iff some selection
    `σ ∈ {0,1}^m` of one factor per pair gives a consistent affine system; with T287 this is
    decided per selection by the executable Gauss–Jordan `run` (`sat_iff_run`).
  - 288.2 `cover_lower`: a rejection certificate made of inconsistent partial selections
    (conflicts), each fixing at least `k` pairs, must contain at least `2^k` conflicts.
  Consequence (stated, not a new hypothesis): any repair mechanism that rejects unsatisfiable
  inputs only by extracting conflicting dependencies among selected factors costs at least
  `2^(min conflict size)`. It is polynomial only on instances whose conflicts covering all
  selections are short. No explicit Exact-One family with long minimal conflicts is constructed
  here. No claim about P vs NP.
-/

namespace PNP001.T288
open PNP001.T287

variable {b m : ℕ}

/-- A pair `(u, v)` holds at `X` iff one of its affine factors vanishes (`ℓ·r = 0` over `F₂`). -/
def pairHolds (p : Row b × Row b) (X : Fin b → ZMod 2) : Prop := holds p.1 X ∨ holds p.2 X

def sel (P : Fin m → Row b × Row b) (σ : Fin m → Bool) (j : Fin m) : Row b :=
  if σ j then (P j).2 else (P j).1

/-- 288.1 -/
theorem sat_iff_selection (P : Fin m → Row b × Row b) :
    (∃ X, ∀ j, pairHolds (P j) X) ↔ ∃ σ : Fin m → Bool, ∃ X, ∀ j, holds (sel P σ j) X := by
  constructor
  · rintro ⟨X, hX⟩
    classical
    refine ⟨fun j => decide (¬ holds (P j).1 X), X, fun j => ?_⟩
    unfold sel
    by_cases h : holds (P j).1 X
    · simp [h]
    · simp only [h, not_false_eq_true, decide_true, ite_true]
      exact (hX j).resolve_left h
  · rintro ⟨σ, X, hX⟩
    refine ⟨X, fun j => ?_⟩
    have := hX j
    unfold sel at this
    split_ifs at this
    · exact Or.inr this
    · exact Or.inl this

/-- 288.1 with the executable T287 consistency test per selection. -/
theorem sat_iff_run (P : Fin m → Row b × Row b) :
    (∃ X, ∀ j, pairHolds (P j) X) ↔
      ∃ σ : Fin m → Bool, (run ((List.finRange m).map (sel P σ)) empty).isSome = true := by
  rw [sat_iff_selection]
  refine exists_congr fun σ => ?_
  rw [decide_correct]
  simp [List.mem_map, List.mem_finRange]

/-! ## 288.2 Conflict certificates. A conflict is a partial selection `c`; it excludes every
full selection extending it. -/

def Ext (c : Fin m → Option Bool) (σ : Fin m → Bool) : Prop := ∀ j b, c j = some b → σ j = b

def supp (c : Fin m → Option Bool) : Finset (Fin m) := Finset.univ.filter fun j => (c j).isSome

instance (c : Fin m → Option Bool) (σ : Fin m → Bool) : Decidable (Ext c σ) := by
  unfold Ext; infer_instance

/-- Selections extending `c` correspond to free values off the support. -/
def extEquiv (c : Fin m → Option Bool) :
    {σ : Fin m → Bool // Ext c σ} ≃ ({j // (c j).isSome = false} → Bool) where
  toFun σ := fun j => σ.1 j.1
  invFun g := ⟨fun j => match h : c j with
      | some b => b
      | none => g ⟨j, by simp [h]⟩, by
      intro j b hb
      dsimp only
      split <;> simp_all⟩
  left_inv σ := by
    apply Subtype.ext; funext j
    simp only
    split
    · next b h => exact (σ.2 j b h).symm
    · rfl
  right_inv g := by
    funext ⟨j, hj⟩
    simp only
    split
    · next b h => simp [h] at hj
    · rfl

theorem card_ext (c : Fin m → Option Bool) :
    (Finset.univ.filter (Ext c)).card = 2 ^ (m - (supp c).card) := by
  have h1 : (Finset.univ.filter (Ext c)).card = Fintype.card {σ : Fin m → Bool // Ext c σ} :=
    (Fintype.card_subtype _).symm
  rw [h1, Fintype.card_congr (extEquiv c), Fintype.card_fun, Fintype.card_bool,
    Fintype.card_subtype]
  congr 1
  have := Finset.card_filter_add_card_filter_not (s := (Finset.univ : Finset (Fin m)))
    (p := fun j => (c j).isSome = true)
  simp only [Finset.card_univ, Fintype.card_fin, Bool.not_eq_true] at this
  unfold supp
  omega

/-- 288.2 Covering all `2^m` selections by conflicts of size `≥ k` needs `≥ 2^k` conflicts. -/
theorem cover_lower (C : Finset (Fin m → Option Bool)) (k : ℕ)
    (hk : ∀ c ∈ C, k ≤ (supp c).card) (hcov : ∀ σ, ∃ c ∈ C, Ext c σ) :
    2 ^ k ≤ C.card := by
  have hsupp : ∀ c, (supp c).card ≤ m := fun c => by
    simpa using Finset.card_le_univ (supp c)
  have hU : (Finset.univ : Finset (Fin m → Bool)) ⊆ C.biUnion fun c => Finset.univ.filter (Ext c) := by
    intro σ _
    obtain ⟨c, hc, he⟩ := hcov σ
    exact Finset.mem_biUnion.2 ⟨c, hc, by simpa using he⟩
  have h1 := (Finset.card_le_card hU).trans Finset.card_biUnion_le
  simp only [Finset.card_univ, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin,
    card_ext] at h1
  by_cases hkm : k ≤ m
  · have h2 : ∑ c ∈ C, 2 ^ (m - (supp c).card) ≤ C.card * 2 ^ (m - k) := by
      rw [← smul_eq_mul, ← Finset.sum_const]
      exact Finset.sum_le_sum fun c hc => Nat.pow_le_pow_right (by norm_num) (by
        have := hk c hc; omega)
    have h3 : 2 ^ k * 2 ^ (m - k) ≤ C.card * 2 ^ (m - k) := by
      rw [← pow_add, Nat.add_sub_cancel' hkm]; exact h1.trans h2
    exact Nat.le_of_mul_le_mul_right h3 (by positivity)
  · obtain ⟨c, hc, -⟩ := hcov fun _ => false
    exact absurd ((hk c hc).trans (hsupp c)) hkm

end PNP001.T288

#print axioms PNP001.T288.sat_iff_selection
#print axioms PNP001.T288.sat_iff_run
#print axioms PNP001.T288.cover_lower
