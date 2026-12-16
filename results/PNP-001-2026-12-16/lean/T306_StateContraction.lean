/-
PNP-001 T306 — Recursive spectral state contraction: exact lemmas (Claude, 2026-12-04).
Owner directives "Recursive Spectral State Contraction and Exact Discrete Recovery" and
"Continue T306 … P_ij = s_ij K_ij ≥ 0". Statements by the owner; formalisation by Claude.
V26 (B. Tonn, https://zenodo.org/records/24747741) and T273–T305 unchanged.
Contents:
 1. shared-edge orientation sign, P = sK ≥ 0, incompatible cells, row transport (overlapping pairs);
 2. soundness of certificates with equalities and inequalities;
 3. signless-Laplacian quadratic identity and kernel (rank formula 7 − b(D) NOT formalised);
 4. K22 support example on the seven-cycle states;
 5. sign-cube theorem (S² ≡ 9 on {±1}^k) and the mod-3 criterion;
 6. 2-SAT Gram identities: implication ⇒ ‖v_m − v_ℓ‖² = p_m − p_ℓ, SCC ⇒ equal vectors,
    ℓ and ¬ℓ in one SCC ⇒ contradiction; satisfiable ⇒ rank-one vector solution.
    (The converse "no ℓ,¬ℓ in one SCC ⇒ satisfiable" is Aspvall–Plass–Tarjan; NOT formalised here.)
-/
import Mathlib

open Finset
open scoped RealInnerProductSpace

namespace T306

/-! ## 1. Overlapping pairs -/

/-- A shared edge (position a in C, b in D) fixes the relative orientation sign: if
`ε^C_a = s_C·c1 = σ δ` and `ε^D_b = s_D·c2 = τ δ` (c1 = 1 − 2[i=a], c2 = 1 − 2[j=b]), then
`s_C s_D = σ τ c1 c2`. -/
theorem shared_edge_sign (sC sD σ τ δ c1 c2 : ℤ)
    (hc1 : c1 = 1 ∨ c1 = -1) (hc2 : c2 = 1 ∨ c2 = -1) (hδ : δ = 1 ∨ δ = -1)
    (h1 : sC * c1 = σ * δ) (h2 : sD * c2 = τ * δ) : sC * sD = σ * τ * c1 * c2 := by
  have e1 : c1 * c1 = 1 := by rcases hc1 with h | h <;> simp [h]
  have e2 : c2 * c2 = 1 := by rcases hc2 with h | h <;> simp [h]
  have e3 : δ * δ = 1 := by rcases hδ with h | h <;> simp [h]
  linear_combination (-sC * sD * c2 * c2) * e1 + (-sC * sD) * e2 + (c1 * c2 * sD * c2) * h1
    + (c1 * c2 * σ * δ) * h2 + (c1 * c2 * σ * τ) * e3

/-- `P_ij = s_ij K_ij` with `K_ij = s_C s_D m_i m_j` equals `m_i m_j ≥ 0` whenever the cell is compatible. -/
theorem pair_sign (s sC sD m : ℤ) (hm : m = 0 ∨ m = 1) (hs : s = 1 ∨ s = -1)
    (h : m = 1 → sC * sD = s) : s * (sC * sD * m) = m := by
  rcases hm with hm | hm
  · simp [hm]
  · rw [h hm, hm]; rcases hs with hs | hs <;> simp [hs]

theorem pair_nonneg (s sC sD m : ℤ) (hm : m = 0 ∨ m = 1) (hs : s = 1 ∨ s = -1)
    (h : m = 1 → sC * sD = s) : 0 ≤ s * (sC * sD * m) := by
  rw [pair_sign s sC sD m hm hs h]; rcases hm with hm | hm <;> simp [hm]

/-- Contradictory orientation requirements force the cell to zero. -/
theorem incompatible_zero (s1 s2 sC sD m : ℤ) (hm : m = 0 ∨ m = 1)
    (h1 : m = 1 → sC * sD = s1) (h2 : m = 1 → sC * sD = s2) (hne : s1 ≠ s2) :
    sC * sD * m = 0 := by
  rcases hm with hm | hm
  · simp [hm]
  · exact absurd ((h1 hm).symm.trans (h2 hm)) hne

/-- Exact transport row: `Σ_j s_ij K_ij = m_i` because `Σ_j m_j = 1` (Exact-One). -/
theorem row_transport {n : ℕ} (sC sD mi : ℤ) (mD s : Fin n → ℤ)
    (hs : ∀ j, s j * (sC * sD * (mi * mD j)) = mi * mD j) (hsum : ∑ j, mD j = 1) :
    ∑ j, s j * (sC * sD * (mi * mD j)) = mi := by
  simp_rw [hs]; rw [← Finset.mul_sum, hsum, mul_one]

/-! ## 2. Certificates with inequalities -/

/-- If `q = δᵀQδ ≥ 0` and `q = Σ λ_r f_r − Σ μ_k g_k + κ` with `f_r = 0`, `g_k ≥ 0`, `μ ≥ 0`,
then `κ ≥ 0`; hence `κ = Σd − c0 < 0` refutes every colouring. -/
theorem ineq_certificate_sound {R K : Type*} [Fintype R] [Fintype K] (q κ : ℝ) (hq : 0 ≤ q)
    (lam : R → ℝ) (μ : K → ℝ) (f : R → ℝ) (g : K → ℝ) (hf : ∀ r, f r = 0)
    (hg : ∀ k, 0 ≤ g k) (hμ : ∀ k, 0 ≤ μ k)
    (hid : q = ∑ r, lam r * f r - ∑ k, μ k * g k + κ) : 0 ≤ κ := by
  have h0 : ∑ r, lam r * f r = 0 := by simp [hf]
  have h1 : 0 ≤ ∑ k, μ k * g k := Finset.sum_nonneg (fun k _ => mul_nonneg (hμ k) (hg k))
  linarith

/-! ## 3. Signless Laplacian of the state graph -/

/-- `e_a + e_b`. -/
def ind {n : ℕ} (a b : Fin n) (i : Fin n) : ℝ := (if i = a then 1 else 0) + (if i = b then 1 else 0)

theorem dot_ind {n : ℕ} (z : Fin n → ℝ) (a b : Fin n) : ∑ i, z i * ind a b i = z a + z b := by
  simp [ind, mul_add, Finset.sum_add_distrib]

/-- `H = Σ_{e∈E} p_e (e_a+e_b)(e_a+e_b)ᵀ`. -/
def H {n : ℕ} (E : Finset (Fin n × Fin n)) (p : Fin n × Fin n → ℝ) (i k : Fin n) : ℝ :=
  ∑ e ∈ E, p e * (ind e.1 e.2 i * ind e.1 e.2 k)

theorem quad_H {n : ℕ} (E : Finset (Fin n × Fin n)) (p : Fin n × Fin n → ℝ) (z : Fin n → ℝ) :
    ∑ i, ∑ k, z i * H E p i k * z k = ∑ e ∈ E, p e * (z e.1 + z e.2) ^ 2 := by
  have h : ∀ i k, z i * H E p i k * z k
      = ∑ e ∈ E, p e * ((z i * ind e.1 e.2 i) * (z k * ind e.1 e.2 k)) := by
    intro i k; simp only [H, Finset.mul_sum, Finset.sum_mul]
    exact Finset.sum_congr rfl (fun e _ => by ring)
  calc ∑ i, ∑ k, z i * H E p i k * z k
        = ∑ i, ∑ k, ∑ e ∈ E, p e * ((z i * ind e.1 e.2 i) * (z k * ind e.1 e.2 k)) := by simp_rw [h]
    _ = ∑ i, ∑ e ∈ E, ∑ k, p e * ((z i * ind e.1 e.2 i) * (z k * ind e.1 e.2 k)) :=
        Finset.sum_congr rfl (fun i _ => Finset.sum_comm)
    _ = ∑ e ∈ E, ∑ i, ∑ k, p e * ((z i * ind e.1 e.2 i) * (z k * ind e.1 e.2 k)) := Finset.sum_comm
    _ = ∑ e ∈ E, p e * (z e.1 + z e.2) ^ 2 := by
        refine Finset.sum_congr rfl (fun e _ => ?_)
        rw [← dot_ind z e.1 e.2, sq, Finset.sum_mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl (fun i _ => ?_)
        rw [Finset.mul_sum]

/-- Kernel of the quadratic form: with positive weights, `zᵀHz = 0` iff `z_a + z_b = 0` on every edge
(a sign-alternating vector on each bipartite component, zero on non-bipartite ones). -/
theorem quad_zero_iff {n : ℕ} (E : Finset (Fin n × Fin n)) (p : Fin n × Fin n → ℝ)
    (hp : ∀ e ∈ E, 0 < p e) (z : Fin n → ℝ) :
    ∑ e ∈ E, p e * (z e.1 + z e.2) ^ 2 = 0 ↔ ∀ e ∈ E, z e.1 + z e.2 = 0 := by
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun e he => mul_nonneg (hp e he).le (sq_nonneg _))]
  refine forall₂_congr (fun e he => ⟨fun h => ?_, fun h => by simp [h]⟩)
  have := (mul_eq_zero.mp h).resolve_left (hp e he).ne'
  simpa using this

/-! ## 4. K22 support on the seven-cycle states -/

/-- Seven-cycle state with minority positions a, b and majority sign s. -/
def st (s : ℤ) (a b : Fin 7) : Fin 7 → ℤ := fun k => if k = a ∨ k = b then -s else s

/-- Support {13,14,23,24} (0-based {02,03,12,13}): ε₁ = −ε₂, ε₃ = −ε₄, ε₅ = ε₆ = ε₇ = s. -/
theorem k22_xor : ∀ s : ℤ, s = 1 ∨ s = -1 → ∀ a b : Fin 7,
    (a, b) ∈ ({(0, 2), (0, 3), (1, 2), (1, 3)} : Finset (Fin 7 × Fin 7)) →
    st s a b 0 = -st s a b 1 ∧ st s a b 2 = -st s a b 3 ∧
      st s a b 4 = s ∧ st s a b 5 = s ∧ st s a b 6 = s := by
  intro s hs a b hab
  simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hab
  rcases hab with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp [st]

/-- The K22 state graph: zᵀHz = 0 iff z₂ = z₁ and z₃ = z₄ = −z₁ (z₅,z₆,z₇ free): kernel dimension 4, rank 3. -/
theorem k22_kernel (z : Fin 7 → ℝ) :
    (∀ e ∈ ({(0, 2), (0, 3), (1, 2), (1, 3)} : Finset (Fin 7 × Fin 7)), z e.1 + z e.2 = 0) ↔
      (z 1 = z 0 ∧ z 2 = -z 0 ∧ z 3 = -z 0) := by
  simp only [Finset.mem_insert, Finset.mem_singleton, forall_eq_or_imp, forall_eq]
  constructor
  · rintro ⟨h1, h2, h3, h4⟩; refine ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨h1, h2, h3⟩; refine ⟨by linarith, by linarith, by linarith, by linarith⟩

/-! ## 5. Sign cube and mod-3 criterion -/

theorem flip_sum {R : Type*} [CommRing R] {k : ℕ} (a σ : Fin k → R) (j : Fin k) :
    ∑ l, a l * Function.update σ j (-σ j) l = ∑ l, a l * σ l - 2 * (a j * σ j) := by
  have h : ∑ l, a l * Function.update σ j (-σ j) l - ∑ l, a l * σ l = -2 * (a j * σ j) := by
    rw [← Finset.sum_sub_distrib, Finset.sum_eq_single j]
    · simp; ring
    · intro b _ hb; simp [hb]
    · simp
  linear_combination h

def Adm {R : Type*} [Ring R] {k : ℕ} (σ : Fin k → R) : Prop := ∀ j, σ j = 1 ∨ σ j = -1

theorem adm_flip {R : Type*} [Ring R] {k : ℕ} (σ : Fin k → R) (hσ : Adm σ) (j : Fin k) :
    Adm (Function.update σ j (-σ j)) := by
  intro l
  by_cases hl : l = j
  · subst hl; rcases hσ l with h | h <;> simp [h]
  · simp [hl, hσ l]

/-- Sign-cube theorem: `(Σ a_j σ_j)² = 9` on the whole cube iff exactly one `a_j² = 9`, all others 0. -/
theorem sign_cube {k : ℕ} (a : Fin k → ℝ) :
    (∀ σ : Fin k → ℝ, Adm σ → (∑ j, a j * σ j) ^ 2 = 9) ↔
      ∃ j, a j ^ 2 = 9 ∧ ∀ l, l ≠ j → a l = 0 := by
  constructor
  · intro h
    have key : ∀ σ : Fin k → ℝ, Adm σ → ∀ j, a j ≠ 0 → ∑ l, a l * σ l = a j * σ j := by
      intro σ hσ j hj
      have h1 := h σ hσ
      have h2 := h _ (adm_flip σ hσ j)
      rw [flip_sum] at h2
      have hσj : σ j ≠ 0 := by rcases hσ j with e | e <;> rw [e] <;> norm_num
      have hm : (a j * σ j) * (∑ l, a l * σ l - a j * σ j) = 0 := by linear_combination (h1 - h2) / 4
      rcases mul_eq_zero.mp hm with e | e
      · exact absurd e (mul_ne_zero hj hσj)
      · linarith
    have hone : Adm (fun _ : Fin k => (1 : ℝ)) := fun _ => Or.inl rfl
    obtain ⟨j, hj⟩ : ∃ j, a j ≠ 0 := by
      by_contra hz; push Not at hz
      have := h _ hone; simp [hz] at this
    refine ⟨j, ?_, ?_⟩
    · have := h _ hone; rw [key _ hone j hj] at this; simpa using this
    · intro l hl; by_contra hal
      have hσ2 := adm_flip (fun _ : Fin k => (1 : ℝ)) hone j
      have e1 := key _ hσ2 j hj
      have e2 := key _ hσ2 l hal
      have e3 := key _ hone j hj
      have e4 := key _ hone l hal
      simp only [Function.update_apply, ↓reduceIte, hl, mul_one, mul_neg] at e1 e2 e3 e4
      have : a j = 0 := by linarith
      exact hj this
  · rintro ⟨j, hj9, hz⟩ σ hσ
    rw [Finset.sum_eq_single j (fun l _ hl => by simp [hz l hl]) (by simp)]
    rcases hσ j with e | e <;> rw [e] <;> nlinarith [hj9]

/-- Mod-3 criterion: `3 ∣ Σ a_j σ_j` on the whole cube iff every `a_j ≡ 0 (mod 3)`. -/
theorem mod3_criterion {k : ℕ} (a : Fin k → ℤ) :
    (∀ σ : Fin k → ℤ, Adm σ → (3 : ℤ) ∣ ∑ j, a j * σ j) ↔ ∀ j, (3 : ℤ) ∣ a j := by
  constructor
  · intro h j
    have hone : Adm (fun _ : Fin k => (1 : ℤ)) := fun _ => Or.inl rfl
    have h1 := h _ hone
    have h2 := h _ (adm_flip _ hone j)
    rw [flip_sum] at h2
    simp only [mul_one] at h1 h2
    omega
  · intro h σ _
    exact Finset.dvd_sum (fun j _ => Dvd.dvd.mul_right (h j) _)

/-! ## 6. 2-SAT Gram identities -/

section Gram
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {L : Type*} (neg : L → L) (v : L → E) (g : E)

theorem inner_g (hsum : ∀ ℓ, v ℓ + v (neg ℓ) = g) (horth : ∀ ℓ, inner ℝ (v ℓ) (v (neg ℓ)) = 0) (ℓ : L) :
    inner ℝ (v ℓ) (g) = ‖v ℓ‖ ^ 2 := by
  rw [← hsum ℓ, inner_add_right, horth, add_zero, real_inner_self_eq_norm_sq]

/-- An implication ℓ → m (clause ¬ℓ ∨ m: ⟨v_ℓ, v_¬m⟩ = 0) gives `‖v_m − v_ℓ‖² = p_m − p_ℓ`. -/
theorem impl_gram (hsum : ∀ ℓ, v ℓ + v (neg ℓ) = g) (horth : ∀ ℓ, inner ℝ (v ℓ) (v (neg ℓ)) = 0)
    (ℓ m : L) (h : inner ℝ (v ℓ) (v (neg m)) = 0) : ‖v m - v ℓ‖ ^ 2 = ‖v m‖ ^ 2 - ‖v ℓ‖ ^ 2 := by
  have hm : v m = g - v (neg m) := by rw [← hsum m]; abel
  have hlm : inner ℝ (v ℓ) (v m) = ‖v ℓ‖ ^ 2 := by
    rw [hm, inner_sub_right, h, sub_zero, inner_g neg v g hsum horth]
  rw [norm_sub_sq_real, real_inner_comm (v ℓ) (v m), hlm]; ring

variable (R : L → L → Prop)

theorem path_mono (hsum : ∀ ℓ, v ℓ + v (neg ℓ) = g) (horth : ∀ ℓ, inner ℝ (v ℓ) (v (neg ℓ)) = 0)
    (hR : ∀ a b, R a b → inner ℝ (v a) (v (neg b)) = 0) {a b : L} (hab : Relation.ReflTransGen R a b) :
    ‖v a‖ ^ 2 ≤ ‖v b‖ ^ 2 := by
  induction hab with
  | refl => exact le_rfl
  | @tail c d _ hcd ih =>
    have := impl_gram neg v g hsum horth c d (hR c d hcd)
    nlinarith [sq_nonneg ‖v d - v c‖]

theorem path_eq (hsum : ∀ ℓ, v ℓ + v (neg ℓ) = g) (horth : ∀ ℓ, inner ℝ (v ℓ) (v (neg ℓ)) = 0)
    (hR : ∀ a b, R a b → inner ℝ (v a) (v (neg b)) = 0) {a b : L} (hab : Relation.ReflTransGen R a b)
    (hle : ‖v b‖ ^ 2 ≤ ‖v a‖ ^ 2) : v a = v b := by
  induction hab with
  | refl => rfl
  | @tail c d hac hcd ih =>
    have hgr := impl_gram neg v g hsum horth _ _ (hR _ _ hcd)
    have m1 := path_mono neg v g R hsum horth hR hac
    have m2 : ‖v c‖ ^ 2 ≤ ‖v d‖ ^ 2 := by nlinarith [sq_nonneg ‖v d - v c‖]
    have hac' := ih (by linarith)
    have h0 : ‖v d - v c‖ ^ 2 = 0 := by linarith
    have : v d = v c := by simpa [sub_eq_zero] using h0
    rw [hac', this]

/-- ℓ and ¬ℓ in one strongly connected component of the implication graph: no Gram solution with g ≠ 0. -/
theorem scc_contradiction (hsum : ∀ ℓ, v ℓ + v (neg ℓ) = g) (horth : ∀ ℓ, inner ℝ (v ℓ) (v (neg ℓ)) = 0)
    (hR : ∀ a b, R a b → inner ℝ (v a) (v (neg b)) = 0) (hg : g ≠ 0) (ℓ : L)
    (h1 : Relation.ReflTransGen R ℓ (neg ℓ)) (h2 : Relation.ReflTransGen R (neg ℓ) ℓ) : False := by
  have heq := path_eq neg v g R hsum horth hR h1 (path_mono neg v g R hsum horth hR h2)
  have h0 : inner ℝ (v ℓ) (v ℓ) = 0 := by have := horth ℓ; rwa [← heq] at this
  have hv : v ℓ = 0 := inner_self_eq_zero.mp h0
  apply hg; rw [← hsum ℓ, ← heq, hv, add_zero]

/-- Conversely every satisfying assignment gives the rank-one Gram solution `v_ℓ = [ℓ true]·g`. -/
theorem sat_gives_vectors (τ : L → Bool) (hneg : ∀ ℓ, τ (neg ℓ) = !τ ℓ)
    (hR : ∀ a b, R a b → τ a = true → τ b = true) :
    let w : L → E := fun ℓ => if τ ℓ then g else 0
    (∀ ℓ, w ℓ + w (neg ℓ) = g) ∧ (∀ ℓ, inner ℝ (w ℓ) (w (neg ℓ)) = 0) ∧
      (∀ a b, R a b → inner ℝ (w a) (w (neg b)) = 0) := by
  refine ⟨fun ℓ => ?_, fun ℓ => ?_, fun a b h => ?_⟩
  · simp only [hneg]; cases τ ℓ <;> simp
  · simp only [hneg]; cases τ ℓ <;> simp
  · cases ha : τ a
    · simp [ha]
    · have hb := hR a b h ha; simp [ha, hneg, hb]

end Gram

end T306
