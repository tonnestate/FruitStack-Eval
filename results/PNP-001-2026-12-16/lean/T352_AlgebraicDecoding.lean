/-
PNP-001 T352 — algebraic decoding as the decision mechanism (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t316/src/bin/t352.rs (T349 execution baseline unchanged, T351 component registers).
§1 Reed–Solomon distance: two distinct polynomials of degree < k agree on fewer than k points; unique decoding
   from N ≥ k + 2e observations with at most e errors.
§2 Berlekamp–Welch: any solution (Q, E) of the key equation Q(t_i) = y_i E(t_i), E ≠ 0, deg E ≤ e,
   deg Q < k + e, on N ≥ k + 2e points satisfies Q = P·E, hence P = Q / E; the key equation is solvable
   (E = error locator, Q = P·E).
§3 distance obstruction: a polynomial code of degree < k on N points that contains two words differing in δ
   positions has k > N − δ; so N ≥ k + 2e forces 2e < δ (unique decoding), and the Guruswami–Sudan
   condition t² > N·(N − δ) forces fewer than δ errors.
§4 erasure decoding of sound observations: with error-free linear observations the certificate is determined
   iff the observation kernel is trivial; observations that depend on G only cannot single out one of two
   certificates; complete rejection needs a certified failure for every value of the missing symbols.
-/
import Mathlib

namespace T352

open Polynomial Finset

/-! ## 1. Reed–Solomon distance and unique decoding -/

theorem rs_distance {F : Type*} [Field F] [DecidableEq F] (s : Finset F) (P P' : F[X]) (k : ℕ)
    (hP : P.natDegree < k) (hP' : P'.natDegree < k) (hne : P ≠ P') :
    (s.filter (fun t => P.eval t = P'.eval t)).card < k := by
  by_contra hc; push_neg at hc
  apply hne
  refine Polynomial.eq_of_degrees_lt_of_eval_finset_eq (s.filter (fun t => P.eval t = P'.eval t)) ?_ ?_ ?_
  · exact lt_of_le_of_lt Polynomial.degree_le_natDegree (by exact_mod_cast lt_of_lt_of_le hP hc)
  · exact lt_of_le_of_lt Polynomial.degree_le_natDegree (by exact_mod_cast lt_of_lt_of_le hP' hc)
  · intro t ht; exact (Finset.mem_filter.mp ht).2

theorem unique_decoding {F : Type*} [Field F] [DecidableEq F] (s : Finset F) (y : F → F) (P P' : F[X])
    (k e : ℕ) (hP : P.natDegree < k) (hP' : P'.natDegree < k)
    (hE : (s.filter (fun t => y t ≠ P.eval t)).card ≤ e)
    (hE' : (s.filter (fun t => y t ≠ P'.eval t)).card ≤ e) (hN : k + 2 * e ≤ s.card) : P = P' := by
  by_contra hne
  have h1 := rs_distance s P P' k hP hP' hne
  have hsub : s ⊆ (s.filter (fun t => P.eval t = P'.eval t)) ∪
      ((s.filter (fun t => y t ≠ P.eval t)) ∪ (s.filter (fun t => y t ≠ P'.eval t))) := by
    intro t ht
    simp only [Finset.mem_union, Finset.mem_filter]
    by_cases h1 : y t = P.eval t
    · by_cases h2 : y t = P'.eval t
      · left; exact ⟨ht, h1 ▸ h2⟩
      · right; right; exact ⟨ht, h2⟩
    · right; left; exact ⟨ht, h1⟩
  have h2 := Finset.card_le_card hsub
  have h3 := Finset.card_union_le (s.filter (fun t => P.eval t = P'.eval t))
    ((s.filter (fun t => y t ≠ P.eval t)) ∪ (s.filter (fun t => y t ≠ P'.eval t)))
  have h4 := Finset.card_union_le (s.filter (fun t => y t ≠ P.eval t)) (s.filter (fun t => y t ≠ P'.eval t))
  omega

/-! ## 2. Berlekamp–Welch -/

/-- key equation with an explicit error locator Λ -/
theorem key_equation {F : Type*} [Field F] (s : Finset F) (y : F → F) (P Q E Λ : F[X]) (k e : ℕ)
    (hP : P.natDegree < k) (hE : E.natDegree ≤ e) (hQ : Q.natDegree < k + e)
    (hΛ : Λ.natDegree ≤ e) (hΛ0 : Λ ≠ 0) (hloc : ∀ t ∈ s, y t ≠ P.eval t → Λ.eval t = 0)
    (hkey : ∀ t ∈ s, Q.eval t = y t * E.eval t) (hN : k + 2 * e ≤ s.card) : Q = P * E := by
  have hD : (Q - P * E) * Λ = 0 := by
    refine Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero s ?_ ?_
    · have h1 : (Q - P * E).natDegree < k + e := by
        refine lt_of_le_of_lt (Polynomial.natDegree_sub_le _ _) (max_lt hQ ?_)
        exact lt_of_le_of_lt Polynomial.natDegree_mul_le (by omega)
      have h2 : ((Q - P * E) * Λ).natDegree < s.card :=
        lt_of_le_of_lt Polynomial.natDegree_mul_le (by omega)
      exact lt_of_le_of_lt Polynomial.degree_le_natDegree (by exact_mod_cast h2)
    · intro t ht
      rw [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_mul, hkey t ht]
      by_cases h : y t = P.eval t
      · rw [h]; ring
      · rw [hloc t ht h]; ring
  rcases mul_eq_zero.mp hD with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h hΛ0

/-- the error locator of a finite error set -/
theorem locator {F : Type*} [Field F] (err : Finset F) :
    (∏ t ∈ err, (X - C t)).natDegree = err.card ∧ (∏ t ∈ err, (X - C t)) ≠ 0 ∧
      ∀ t ∈ err, (∏ u ∈ err, (X - C u)).eval t = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · simpa using Polynomial.natDegree_finset_prod_X_sub_C_eq_card err (fun t : F => t)
  · exact Finset.prod_ne_zero_iff.mpr (fun t _ => Polynomial.X_sub_C_ne_zero t)
  · intro t ht
    rw [Polynomial.eval_prod]
    exact Finset.prod_eq_zero ht (by simp)

/-- Berlekamp–Welch: every solution of the key equation decodes to P -/
theorem berlekamp_welch {F : Type*} [Field F] [DecidableEq F] (s : Finset F) (y : F → F) (P Q E : F[X])
    (k e : ℕ) (hP : P.natDegree < k) (hE : E.natDegree ≤ e) (hE0 : E ≠ 0) (hQ : Q.natDegree < k + e)
    (herr : (s.filter (fun t => y t ≠ P.eval t)).card ≤ e)
    (hkey : ∀ t ∈ s, Q.eval t = y t * E.eval t) (hN : k + 2 * e ≤ s.card) : Q / E = P := by
  obtain ⟨hd, h0, hz⟩ := locator (s.filter (fun t => y t ≠ P.eval t))
  have h := key_equation s y P Q E _ k e hP hE hQ (hd ▸ herr) h0
    (fun t ht hne => hz t (Finset.mem_filter.mpr ⟨ht, hne⟩)) hkey hN
  rw [h]; exact mul_div_cancel_right₀ P hE0

/-- the key equation is solvable: E = locator, Q = P·E -/
theorem key_solvable {F : Type*} [Field F] (s : Finset F) (y : F → F) (P Λ : F[X])
    (hloc : ∀ t ∈ s, y t ≠ P.eval t → Λ.eval t = 0) :
    ∀ t ∈ s, (P * Λ).eval t = y t * Λ.eval t := by
  intro t ht
  rw [Polynomial.eval_mul]
  by_cases h : y t = P.eval t
  · rw [h]
  · rw [hloc t ht h]; ring

/-! ## 3. Distance obstruction -/

/-- a degree < k code on s containing two words that differ in at most δ positions has |s| < k + δ -/
theorem rate_bound {F : Type*} [Field F] [DecidableEq F] (s : Finset F) (P P' : F[X]) (k δ : ℕ)
    (hP : P.natDegree < k) (hP' : P'.natDegree < k) (hne : P ≠ P')
    (hδ : (s.filter (fun t => P.eval t ≠ P'.eval t)).card ≤ δ) : s.card < k + δ := by
  have h1 := rs_distance s P P' k hP hP' hne
  have hsub : s ⊆ (s.filter (fun t => P.eval t = P'.eval t)) ∪
      (s.filter (fun t => P.eval t ≠ P'.eval t)) := by
    intro t ht
    simp only [Finset.mem_union, Finset.mem_filter]
    by_cases h : P.eval t = P'.eval t
    · left; exact ⟨ht, h⟩
    · right; exact ⟨ht, h⟩
  have h2 := Finset.card_le_card hsub
  have h3 := Finset.card_union_le (s.filter (fun t => P.eval t = P'.eval t))
    (s.filter (fun t => P.eval t ≠ P'.eval t))
  omega

/-- hence N ≥ k + 2e is impossible unless 2e < δ -/
theorem redundancy_bound {F : Type*} [Field F] [DecidableEq F] (s : Finset F) (P P' : F[X]) (k δ e : ℕ)
    (hP : P.natDegree < k) (hP' : P'.natDegree < k) (hne : P ≠ P')
    (hδ : (s.filter (fun t => P.eval t ≠ P'.eval t)).card ≤ δ) (hN : k + 2 * e ≤ s.card) : 2 * e < δ := by
  have := rate_bound s P P' k δ hP hP' hne hδ; omega

/-- list decoding radius: agreement t with t² > N (N − δ) means fewer than δ errors -/
theorem gs_radius (N δ t : ℝ) (h0 : 0 ≤ δ) (hδ : δ ≤ N) (ht0 : 0 ≤ t) (ht : N * (N - δ) < t ^ 2) :
    N - t < δ := by
  by_contra hc; push_neg at hc
  nlinarith [mul_nonneg h0 (sub_nonneg.mpr hδ), mul_nonneg ht0 (sub_nonneg.mpr (by linarith : t ≤ N - δ)),
    mul_nonneg (sub_nonneg.mpr (by linarith : t ≤ N - δ)) (sub_nonneg.mpr hδ)]

/-! ## 4. Sound observations: erasure decoding, selection, rejection -/

/-- error-free linear observations determine the certificate iff the observation kernel is trivial -/
theorem erasure_unique {K V W : Type*} [Field K] [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    (A : V →ₗ[K] W) (b : W) (x₀ : V) (h₀ : A x₀ = b) :
    (∀ x, A x = b → x = x₀) ↔ ∀ z, A z = 0 → z = 0 := by
  constructor
  · intro h z hz
    have := h (x₀ + z) (by rw [map_add, h₀, hz, add_zero])
    simpa using this
  · intro h x hx
    have := h (x - x₀) (by rw [map_sub, hx, h₀, sub_self])
    exact sub_eq_zero.mp this

/-- observations that are a function of the instance alone cannot decode to two different certificates -/
theorem blind {Obs Cert : Type*} (o : Obs) (dec : Obs → Cert) (c c' : Cert) (h : c ≠ c') :
    ¬ (dec o = c ∧ dec o = c') := fun ⟨h1, h2⟩ => h (h1.symm.trans h2)

/-- complete rejection: if every value of the missing symbols has a sound refutation, there is no certificate;
a decoding failure on some values proves nothing -/
theorem rejection {Cert Sym : Type*} (sym : Cert → Sym) (refuted : Sym → Prop) (valid : Cert → Prop)
    (sound : ∀ c, valid c → ¬ refuted (sym c)) (all : ∀ z, refuted z) : ¬ ∃ c, valid c :=
  fun ⟨c, hc⟩ => sound c hc (all (sym c))

end T352
