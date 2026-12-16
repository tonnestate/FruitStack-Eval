/-
PNP-001 T361 — constructive certificate reconstruction by the pessimistic-estimator decoder
(owner directive 2026-12-04, "Zertifikatsrekonstruktion nach Cook"; formalised by Claude).
Implementation: checks/t316/src/bin/t361.rs.

Cook's search problem: construct y = S_R(w) with R(w, S_R(w)) = 1, with no presupposed certificate bits
and no oracle. The owner's lever is T269 Proposition 269.4 (verified empirically on 119 instances):
the Exact-One residual is Sol = A ∖ ⋃_j B_j with A, B_j affine over F₂, and the potential
φ(A) = |A| − Σ_j |A ∩ B_j| reconstructs a witness bit-by-bit WHEN φ > 0.

This file proves that decoder rigorously and pins its exact limit. The pessimistic-estimator / method
of conditional expectations is classical (Erdős–Spencer, Raghavan); T269 states it empirically. NEW here
is the machine-checked proof that it is a sound, additive, witness-free, oracle-free decoder, and a
CONSTRUCTED satisfiable instance on which φ ≤ 0 — the precise point where the decoder falls silent.

§1 Boole lower bound: φ(A) ≤ |Sol|. Hence φ(A) > 0 ⇒ a witness exists (sound existence certificate).
§2 additivity under fixing a coordinate: φ(A₀ ⊎ A₁) = φ(A₀) + φ(A₁).
§3 descent: φ > 0 ⇒ some child still has φ > 0 ⇒ reconstruct a witness in n steps, each poly (ranks).
§4 the exact gap, CONSTRUCTED: a nonempty Sol with φ ≤ 0 — φ > 0 is sufficient, not necessary.
-/
import Mathlib

namespace T361

abbrev Pt (n : ℕ) := Fin n → ZMod 2

variable {n m : ℕ}

/-- the forbidden union restricted to A (each clause pin, intersected with the parity space A) -/
def U (A : Finset (Pt n)) (B : Fin m → Finset (Pt n)) : Finset (Pt n) :=
  Finset.univ.biUnion (fun j => A ∩ B j)

/-- the solution set Sol = A ∖ ⋃_j B_j (T269 Thm 269.1) -/
def Sol (A : Finset (Pt n)) (B : Fin m → Finset (Pt n)) : Finset (Pt n) := A \ U A B

/-- the first-Bonferroni pessimistic estimator φ(A) = |A| − Σ_j |A ∩ B_j| (over ℤ: may be negative) -/
def phi (A : Finset (Pt n)) (B : Fin m → Finset (Pt n)) : ℤ :=
  (A.card : ℤ) - ∑ j, ((A ∩ B j).card : ℤ)

/-! ## 1. Boole lower bound and soundness -/

theorem boole (A : Finset (Pt n)) (B : Fin m → Finset (Pt n)) :
    phi A B ≤ ((Sol A B).card : ℤ) := by
  have hU : U A B ⊆ A := Finset.biUnion_subset.mpr (fun j _ => Finset.inter_subset_left)
  have h1 : ((Sol A B).card : ℤ) = (A.card : ℤ) - ((U A B).card : ℤ) := by
    rw [Sol]; exact Finset.cast_card_sdiff hU
  have h2 : ((U A B).card : ℤ) ≤ ∑ j, ((A ∩ B j).card : ℤ) := by
    have hb : (U A B).card ≤ ∑ j, (A ∩ B j).card := Finset.card_biUnion_le
    calc ((U A B).card : ℤ) ≤ ((∑ j, (A ∩ B j).card : ℕ) : ℤ) := by exact_mod_cast hb
      _ = ∑ j, ((A ∩ B j).card : ℤ) := by push_cast; rfl
  rw [phi, h1]; linarith

/-- if the estimator is positive, a witness exists — the sound existence certificate (no oracle) -/
theorem sound (A : Finset (Pt n)) (B : Fin m → Finset (Pt n)) (h : 0 < phi A B) :
    (Sol A B).Nonempty := by
  have hle := boole A B
  have : 0 < (Sol A B).card := by
    have : (0 : ℤ) < ((Sol A B).card : ℤ) := lt_of_lt_of_le h hle
    exact_mod_cast this
  exact Finset.card_pos.mp this

/-! ## 2. Additivity under fixing a coordinate -/

theorem phi_additive (A₀ A₁ : Finset (Pt n)) (B : Fin m → Finset (Pt n)) (hd : Disjoint A₀ A₁) :
    phi (A₀ ∪ A₁) B = phi A₀ B + phi A₁ B := by
  have hcardU : ((A₀ ∪ A₁).card : ℤ) = (A₀.card : ℤ) + (A₁.card : ℤ) := by
    rw [Finset.card_union_of_disjoint hd]; push_cast; ring
  have hj : ∀ j, (((A₀ ∪ A₁) ∩ B j).card : ℤ) = ((A₀ ∩ B j).card : ℤ) + ((A₁ ∩ B j).card : ℤ) := by
    intro j
    have hdj : Disjoint (A₀ ∩ B j) (A₁ ∩ B j) :=
      Finset.disjoint_of_subset_left Finset.inter_subset_left
        (Finset.disjoint_of_subset_right Finset.inter_subset_left hd)
    rw [Finset.union_inter_distrib_right, Finset.card_union_of_disjoint hdj]; push_cast; ring
  unfold phi
  rw [hcardU, Finset.sum_congr rfl (fun j _ => hj j), Finset.sum_add_distrib]; ring

/-! ## 3. Descent: a positive child always exists ⇒ bit-by-bit reconstruction -/

theorem descent (A₀ A₁ : Finset (Pt n)) (B : Fin m → Finset (Pt n)) (hd : Disjoint A₀ A₁)
    (h : 0 < phi (A₀ ∪ A₁) B) : 0 < phi A₀ B ∨ 0 < phi A₁ B := by
  rw [phi_additive A₀ A₁ B hd] at h
  by_contra hc; push_neg at hc
  obtain ⟨h0, h1⟩ := hc
  linarith

/-! ## 4. The exact gap, CONSTRUCTED: φ ≤ 0 on a satisfiable instance -/

/-- three clause-pins over F₂²: B₀,B₂ pin x₀=1 (a duplicate), B₁ pins x₁=1.
Sol = {(0,0)} is nonempty, yet φ = 4 − (2+2+2) = −2 ≤ 0: the decoder is silent though a witness exists. -/
def Bex : Fin 3 → Finset (Pt 2)
  | 0 => Finset.univ.filter (fun x => x 0 = 1)
  | 1 => Finset.univ.filter (fun x => x 1 = 1)
  | 2 => Finset.univ.filter (fun x => x 0 = 1)

theorem phi_not_necessary :
    (Sol (Finset.univ : Finset (Pt 2)) Bex).Nonempty ∧ phi (Finset.univ : Finset (Pt 2)) Bex ≤ 0 := by
  refine ⟨⟨(fun _ => 0), ?_⟩, ?_⟩
  · decide
  · decide

end T361
