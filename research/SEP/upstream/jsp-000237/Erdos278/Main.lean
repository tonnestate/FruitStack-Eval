import Erdos278.Dimension
import Erdos278.AsymptoticDensity

namespace Erdos278

open Finset Filter Topology

/-- Verified central theorem of the supplied manuscript, for every nonempty
finite family of positive moduli. Moduli need not be distinct, so in particular
the original distinct-modulus setting is included.

The witnesses simultaneously give a genuine asymptotic density, its clique
formula, a bounded normalized MILP solution, and a global maximum. This theorem
does not assert a complexity bound or novelty/acceptance as resolution of #278. -/
theorem verified_maximum_density {r : ℕ} (n : Fin r → ℕ)
    (hn : ∀ i, 0 < n i) (i₀ : Fin r) :
    ∃ (a : Fin r → ℤ) (q y : PairIndex r → ℤ) (z : CliqueIndex r → ℝ) (d : ℚ),
      ModelFeasible n i₀ a q y z ∧
      Tendsto (fun N : ℕ => (Nat.count (CoveredNat univ n a) N : ℝ) / N)
        atTop (𝓝 (d : ℝ)) ∧
      d = graphValue univ n (Compatible n a) ∧
      modelObjective n z = (d : ℝ) ∧
      (∀ b : Fin r → ℤ, density univ n b ≤ d) ∧
      (∀ a' q' y' z', ModelFeasible n i₀ a' q' y' z' →
        modelObjective n z' ≤ (d : ℝ)) := by
  obtain ⟨a, q, y, z, hf, hmax, hmodelmax⟩ := model_maximum_attained n hn i₀
  have heq := model_objective_correct n hn i₀ a q y z hf
  refine ⟨a, q, y, z, density univ n a, hf,
    density_is_natural_density univ n (fun i _ => hn i) a,
    density_eq_graphValue univ n (fun i _ => hn i) a, heq, ?_, ?_⟩
  · intro b
    have h := hmax b
    rw [heq] at h
    exact_mod_cast h
  · intro a' q' y' z' hf'
    rw [← heq]
    exact hmodelmax a' q' y' z' hf'

end Erdos278
