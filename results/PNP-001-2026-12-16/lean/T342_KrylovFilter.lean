/-
PNP-001 T342 — quantum Krylov compression and exact spectral filter (owner directive 2026-12-04; by Claude).
Implementation / resource accounting: checks/t316/src/bin/t342.rs.
H = Σ_s Π_{L(s)=0} is diagonal with integer energies E(σ) ∈ {0..m}.
§1 Krylov bound: span{H^k ψ : k ∈ ℕ} ⊆ span{P_j ψ : j ≤ m}, hence dim ≤ m + 1 (owner's claim, proved).
§2 exact filter: ∏_{j=1}^m (1 − e/j) = [e = 0] for e ∈ {0..m}, so P₀ = ∏ (I − H/j).
§3 the latent coordinates are the energy histogram: ‖P_j 𝟙‖² = N_j = #{σ : E σ = j}; in particular the
   ground amplitude is N₀ = #colourings (the Krylov encoder must carry #-information).
-/
import Mathlib

namespace T342

variable {σ : Type*} [Fintype σ] [DecidableEq σ]

/-- H^k ψ for diagonal H -/
def hk (E : σ → ℕ) (ψ : σ → ℝ) (k : ℕ) : σ → ℝ := fun s => (E s : ℝ) ^ k * ψ s
/-- spectral component P_j ψ -/
def lvl (E : σ → ℕ) (ψ : σ → ℝ) (j : ℕ) : σ → ℝ := fun s => if E s = j then ψ s else 0

/-! ## 1. Krylov dimension -/

theorem hk_mem (E : σ → ℕ) (m : ℕ) (hm : ∀ s, E s ≤ m) (ψ : σ → ℝ) (k : ℕ) :
    hk E ψ k = ∑ j : Fin (m + 1), (((j : ℕ) : ℝ) ^ k) • lvl E ψ j := by
  funext s
  simp only [hk, lvl, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  rw [Finset.sum_eq_single ⟨E s, Nat.lt_succ_of_le (hm s)⟩]
  · simp
  · intro b _ hb
    have : E s ≠ (b : ℕ) := fun h => hb (Fin.ext h.symm)
    simp [this]
  · simp

theorem krylov_dim (E : σ → ℕ) (m : ℕ) (hm : ∀ s, E s ≤ m) (ψ : σ → ℝ) :
    Module.finrank ℝ (Submodule.span ℝ (Set.range (hk E ψ))) ≤ m + 1 := by
  have hle : Submodule.span ℝ (Set.range (hk E ψ)) ≤
      Submodule.span ℝ (Set.range (fun j : Fin (m + 1) => lvl E ψ j)) := by
    rw [Submodule.span_le]; rintro _ ⟨k, rfl⟩
    rw [hk_mem E m hm ψ k]
    exact Submodule.sum_mem _ (fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩))
  calc _ ≤ Module.finrank ℝ (Submodule.span ℝ (Set.range (fun j : Fin (m + 1) => lvl E ψ j))) :=
        Submodule.finrank_mono hle
    _ ≤ Fintype.card (Fin (m + 1)) := finrank_range_le_card _
    _ = m + 1 := Fintype.card_fin _

/-! ## 2. Exact spectral filter -/

theorem filter (m e : ℕ) (he : e ≤ m) :
    ∏ j ∈ Finset.Icc 1 m, (1 - (e : ℚ) / j) = if e = 0 then 1 else 0 := by
  split_ifs with h
  · subst h; simp
  · apply Finset.prod_eq_zero (i := e) (Finset.mem_Icc.mpr ⟨Nat.one_le_iff_ne_zero.mpr h, he⟩)
    have : (e : ℚ) ≠ 0 := by exact_mod_cast h
    rw [div_self this, sub_self]

/-! ## 3. Latent coordinates = energy histogram -/

theorem level_norm (E : σ → ℕ) (j : ℕ) :
    ∑ s, (lvl E (fun _ => (1 : ℝ)) j s) ^ 2 = (Finset.univ.filter (fun s => E s = j)).card := by
  simp only [lvl]
  rw [← Finset.sum_boole]
  exact Finset.sum_congr rfl (fun s _ => by split_ifs <;> simp)

end T342
