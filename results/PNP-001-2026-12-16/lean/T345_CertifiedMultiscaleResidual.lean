/-
PNP-001 T345 — certified multiscale residual compression (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t316/src/bin/t345.rs.
§1 predictive (SZ3) and multiscale (starlet) reconstruction are exact telescoping identities.
§2 min-plus contraction F(x,z) = min_y [A(x,y) + B(y,z)] is 1-Lipschitz: ‖F − F̃‖∞ ≤ εA + εB.
§3 integer-energy decision: |F̃ − F| < 1/2, F ∈ ℕ ⇒ (F = 0 ↔ F̃ < 1/2); approximate argmin with 2ε < 1 is an
   exact optimum (witness reconstruction).
§4 information limit: two integer tables with a common ε-approximation, ε < 1/2, are equal — every certified
   ε-encoding (ε < 1/2) is injective, so the lossy budget saves no information over lossless encoding.
-/
import Mathlib

namespace T345

open Finset

/-! ## 1. Predictive and multiscale reconstruction -/

theorem sz3 (x pred : ℤ) : pred + (x - pred) = x := by ring

theorem starlet (c : ℕ → ℤ) (J : ℕ) : c 0 = c J + ∑ j ∈ range J, (c j - c (j + 1)) := by
  rw [sum_range_sub']; ring

/-! ## 2. Certified min-plus contraction -/

theorem minplus_lipschitz {Y : Type*} (s : Finset Y) (hs : s.Nonempty) (A B A' B' : Y → ℝ) (εA εB : ℝ)
    (hA : ∀ y, |A y - A' y| ≤ εA) (hB : ∀ y, |B y - B' y| ≤ εB) :
    |s.inf' hs (fun y => A y + B y) - s.inf' hs (fun y => A' y + B' y)| ≤ εA + εB := by
  have h1 : ∀ y, A' y + B' y - (εA + εB) ≤ A y + B y := fun y => by
    have := abs_le.mp (hA y); have := abs_le.mp (hB y); linarith
  have h2 : ∀ y, A y + B y - (εA + εB) ≤ A' y + B' y := fun y => by
    have := abs_le.mp (hA y); have := abs_le.mp (hB y); linarith
  rw [abs_le]; constructor
  · -- inf A+B ≥ inf A'+B' − ε
    have : s.inf' hs (fun y => A' y + B' y) - (εA + εB) ≤ s.inf' hs (fun y => A y + B y) := by
      rw [le_inf'_iff]; intro y hy
      exact le_trans (by linarith [inf'_le (fun y => A' y + B' y) hy]) (h1 y)
    linarith
  · have : s.inf' hs (fun y => A y + B y) - (εA + εB) ≤ s.inf' hs (fun y => A' y + B' y) := by
      rw [le_inf'_iff]; intro y hy
      exact le_trans (by linarith [inf'_le (fun y => A y + B y) hy]) (h2 y)
    linarith

/-! ## 3. Integer-energy decision and witness -/

theorem decide_zero (F : ℕ) (Ft : ℝ) (h : |Ft - F| < 1 / 2) : F = 0 ↔ Ft < 1 / 2 := by
  rw [abs_lt] at h
  constructor
  · intro h0; subst h0; simp at h; linarith
  · intro hlt; by_contra hne
    have : (1 : ℝ) ≤ F := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hne
    linarith

theorem witness_exact {Y : Type*} (s : Finset Y) (A : Y → ℕ) (At : Y → ℝ) (ε : ℝ) (hε : 2 * ε < 1)
    (hA : ∀ y, |At y - A y| ≤ ε) (y0 : Y) (hy0 : y0 ∈ s) (hmin : ∀ y ∈ s, At y0 ≤ At y) :
    ∀ y ∈ s, A y0 ≤ A y := by
  intro y hy
  have h1 := abs_le.mp (hA y0); have h2 := abs_le.mp (hA y); have := hmin y hy
  have hlt : (A y0 : ℝ) < A y + 1 := by linarith
  exact_mod_cast Nat.lt_succ_iff.mp (by exact_mod_cast hlt)

/-! ## 4. Information limit of the error budget -/

theorem budget_injective (F G : ℤ) (Ft : ℝ) (hF : |Ft - F| < 1 / 2) (hG : |Ft - G| < 1 / 2) : F = G := by
  have h1 := abs_lt.mp hF; have h2 := abs_lt.mp hG
  have : |((F : ℝ) - G)| < 1 := by rw [abs_lt]; constructor <;> linarith
  have : |F - G| < 1 := by exact_mod_cast this
  have := abs_lt.mp this; omega

end T345
