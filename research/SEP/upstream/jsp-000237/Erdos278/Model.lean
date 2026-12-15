import Erdos278.MILP
import Erdos278.Maximization

namespace Erdos278

open Finset

abbrev PairIndex (r : ℕ) := {ij : Fin r × Fin r // ij.1 < ij.2}
abbrev CliqueIndex (r : ℕ) := ↥((univ : Finset (Fin r)).powerset.filter (·.Nonempty))
abbrev InternalPair {r : ℕ} (s : Finset (Fin r)) :=
  {e : PairIndex r // e.1.1 ∈ s ∧ e.1.2 ∈ s}

theorem clique_iff_internal_pairs {r : ℕ} (s : Finset (Fin r))
    (n : Fin r → ℕ) (x : Fin r → ℤ) :
    IsClique n x s ↔ ∀ e : InternalPair s, Compatible n x e.1.1.1 e.1.1.2 := by
  constructor
  · intro h e
    exact h _ e.2.1 _ e.2.2
  · intro h i hi j hj
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact h ⟨⟨(i, j), hij⟩, hi, hj⟩
    · exact Int.ModEq.refl _
    · have hc := (h ⟨⟨(j, i), hji⟩, hj, hi⟩).symm
      simpa only [Compatible, Nat.gcd_comm] using hc

/-- A redundant continuous indicator is included for every nonempty subset.
For singletons it is forced to 1, and for pairs it is forced to the corresponding
binary edge variable, so these extra continuous variables can be eliminated.
This leaves exactly the formulation in section 8. No extra integer variables
are introduced by this uniform indexing. -/
def ModelFeasible {r : ℕ} (n : Fin r → ℕ) (i₀ : Fin r)
    (x : Fin r → ℤ) (q y : PairIndex r → ℤ) (z : CliqueIndex r → ℝ) : Prop :=
  x i₀ = 0 ∧
  (∀ i, 0 ≤ x i ∧ x i < interactionModulus n i) ∧
  (∀ e, y e = 0 ∨ y e = 1) ∧
  (∀ e, pairConstraint ((n e.1.1).gcd (n e.1.2)) (x e.1.1 - x e.1.2) (q e) (y e)) ∧
  (∀ S, andConstraints (fun e : InternalPair S.1 => (y e.1 : ℝ)) (z S))

noncomputable def modelObjective {r : ℕ} (n : Fin r → ℕ) (z : CliqueIndex r → ℝ) : ℝ :=
  ∑ S, ((-1 : ℝ) ^ (S.1.card + 1) / (S.1.lcm n : ℕ)) * z S

theorem model_pair_correct {r : ℕ} (n : Fin r → ℕ) (hn : ∀ i, 0 < n i)
    (x : Fin r → ℤ) (q y : PairIndex r → ℤ)
    (hy : ∀ e, y e = 0 ∨ y e = 1)
    (hq : ∀ e, pairConstraint ((n e.1.1).gcd (n e.1.2))
      (x e.1.1 - x e.1.2) (q e) (y e)) (e : PairIndex r) :
    y e = 1 ↔ Compatible n x e.1.1 e.1.2 := by
  have hd : (0 : ℤ) < (n e.1.1).gcd (n e.1.2) := by
    exact_mod_cast Nat.gcd_pos_of_pos_left (n e.1.2) (hn e.1.1)
  exact ((pair_constraint_exact _ _ _ hd (hy e)).mp ⟨q e, hq e⟩).trans
    (compatible_iff_dvd n x e.1.1 e.1.2).symm

theorem internal_edges_iff_clique {r : ℕ} (s : Finset (Fin r))
    (n : Fin r → ℕ) (x : Fin r → ℤ) (y : PairIndex r → ℤ)
    (hy : ∀ e, y e = 1 ↔ Compatible n x e.1.1 e.1.2) :
    (∀ e : InternalPair s, (y e.1 : ℝ) = 1) ↔ IsClique n x s := by
  rw [clique_iff_internal_pairs]
  constructor
  · intro h e
    apply (hy e.1).mp
    exact_mod_cast h e
  · intro h e
    exact_mod_cast (hy e.1).mpr (h e)

/-- Soundness of the full objective, with all real continuous variables. -/
theorem model_objective_correct {r : ℕ} (n : Fin r → ℕ) (hn : ∀ i, 0 < n i)
    (i₀ : Fin r) (x : Fin r → ℤ) (q y : PairIndex r → ℤ) (z : CliqueIndex r → ℝ)
    (hf : ModelFeasible n i₀ x q y z) :
    modelObjective n z = (density univ n x : ℝ) := by
  classical
  obtain ⟨_, _, hy, hq, hz⟩ := hf
  have hpair := model_pair_correct n hn x q y hy hq
  have hzval (S : CliqueIndex r) : z S = if IsClique n x S.1 then 1 else 0 := by
    have hreal : ∀ e : InternalPair S.1, (y e.1 : ℝ) = 0 ∨ (y e.1 : ℝ) = 1 := by
      intro e
      rcases hy e.1 with h | h <;> simp [h]
    have h := (continuous_clique_indicator _ hreal (z S)).mp (hz S)
    simpa only [internal_edges_iff_clique S.1 n x y hpair] using h
  rw [density_eq_graphValue univ n (fun i _ => hn i) x]
  simp only [modelObjective, graphValue, Rat.cast_sum]
  apply Finset.sum_congr rfl
  intro S _
  rw [hzval S]
  by_cases hc : IsClique n x S.1
  · rw [if_pos hc]
    have hc' : ∀ i ∈ S.1, ∀ j ∈ S.1, Compatible n x i j := hc
    rw [if_pos hc']
    simp
  · rw [if_neg hc]
    have hc' : ¬ (∀ i ∈ S.1, ∀ j ∈ S.1, Compatible n x i j) := hc
    rw [if_neg hc']
    simp

/-- Completeness: every residue tuple yields a feasible model with the same
density, while satisfying both translation and compression bounds. -/
theorem model_complete {r : ℕ} (n : Fin r → ℕ) (hn : ∀ i, 0 < n i)
    (i₀ : Fin r) (a : Fin r → ℤ) :
    ∃ x q y z, ModelFeasible n i₀ x q y z ∧ modelObjective n z = (density univ n a : ℝ) := by
  classical
  obtain ⟨x, hx0, hxb, hxa⟩ := normalized_compressed_witness n hn a i₀
  let y : PairIndex r → ℤ := fun e => if Compatible n x e.1.1 e.1.2 then 1 else 0
  have hy (e : PairIndex r) : y e = 0 ∨ y e = 1 := by
    dsimp [y]
    split_ifs <;> simp
  have hpair (e : PairIndex r) : y e = 1 ↔ Compatible n x e.1.1 e.1.2 := by simp [y]
  have hqex (e : PairIndex r) : ∃ q : ℤ,
      pairConstraint ((n e.1.1).gcd (n e.1.2)) (x e.1.1 - x e.1.2) q (y e) := by
    apply (pair_constraint_exact _ _ _ (by
      exact_mod_cast Nat.gcd_pos_of_pos_left (n e.1.2) (hn e.1.1)) (hy e)).mpr
    exact (hpair e).trans (compatible_iff_dvd n x e.1.1 e.1.2)
  let q : PairIndex r → ℤ := fun e => Classical.choose (hqex e)
  let z : CliqueIndex r → ℝ := fun S => if IsClique n x S.1 then 1 else 0
  have hz (S : CliqueIndex r) : andConstraints
      (fun e : InternalPair S.1 => (y e.1 : ℝ)) (z S) := by
    have hreal : ∀ e : InternalPair S.1, (y e.1 : ℝ) = 0 ∨ (y e.1 : ℝ) = 1 := by
      intro e
      rcases hy e.1 with h | h <;> simp [h]
    apply (continuous_clique_indicator _ hreal (z S)).mpr
    simp only [internal_edges_iff_clique S.1 n x y hpair, z]
  have hf : ModelFeasible n i₀ x q y z :=
    ⟨hx0, hxb, hy, fun e => Classical.choose_spec (hqex e), hz⟩
  refine ⟨x, q, y, z, hf, ?_⟩
  rw [model_objective_correct n hn i₀ x q y z hf]
  exact_mod_cast density_eq_of_compatible univ n (fun i _ => hn i) x a hxa

/-- Theorem D: equality of the complete attainable-value sets for the original
covering problem and the mixed integer/real linear model. -/
theorem mixed_integer_optimization_exact {r : ℕ} (n : Fin r → ℕ)
    (hn : ∀ i, 0 < n i) (i₀ : Fin r) (d : ℚ) :
    (∃ a, density univ n a = d) ↔
      ∃ x q y z, ModelFeasible n i₀ x q y z ∧ modelObjective n z = (d : ℝ) := by
  constructor
  · rintro ⟨a, rfl⟩
    exact model_complete n hn i₀ a
  · rintro ⟨x, q, y, z, hf, hd⟩
    refine ⟨x, ?_⟩
    rw [model_objective_correct n hn i₀ x q y z hf] at hd
    exact_mod_cast hd

end Erdos278
