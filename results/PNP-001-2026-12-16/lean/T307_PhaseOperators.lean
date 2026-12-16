/-
PNP-001 T307 — phase operators, witness extraction and YM Gram-residual closure for the winding problem
(owner directive "Global Operator Closure and Winding Compensation", 2026-12-04; formalised by Claude).
Implementation: checks/t307/phase.rs. V26 and T273–T306 unchanged.
§1 spectral projectors of commuting involutions; §2 constructive extraction of a joint eigenvector;
§3 phase operators U = ω P⁺ + ω⁻¹ P⁻ and cycle identities ⇔ mod-3 sign laws (both directions);
§4 YM residual L = G − K G⁻¹ K = Wᵀ W, zero residual ⇔ invariance, A = G⁻¹K involutive and commuting;
§5 cycle projector Π = (1 + Z + Z²)/3 acts as the indicator of the mod-3 law.
-/
import Mathlib

namespace T307

section Projectors
variable {K : Type*} [Field K] [CharZero K] {V : Type*} [AddCommGroup V] [Module K V]

def pp (A : V →ₗ[K] V) (v : V) : V := (2 : K)⁻¹ • (v + A v)
def pm (A : V →ₗ[K] V) (v : V) : V := (2 : K)⁻¹ • (v - A v)

theorem pp_add_pm (A : V →ₗ[K] V) (v : V) : pp A v + pm A v = v := by
  unfold pp pm
  rw [← smul_add, show v + A v + (v - A v) = (2 : K) • v by rw [two_smul]; abel, smul_smul,
    inv_mul_cancel₀ two_ne_zero, one_smul]

theorem eig_pp (A : V →ₗ[K] V) (hA : ∀ v, A (A v) = v) (v : V) : A (pp A v) = pp A v := by
  simp only [pp, map_smul, map_add, hA, add_comm]

theorem eig_pm (A : V →ₗ[K] V) (hA : ∀ v, A (A v) = v) (v : V) : A (pm A v) = (-1 : K) • pm A v := by
  simp only [pm, map_smul, map_sub, hA, neg_one_smul, ← smul_neg, neg_sub]

theorem split_nonzero (A : V →ₗ[K] V) {v : V} (hv : v ≠ 0) : pp A v ≠ 0 ∨ pm A v ≠ 0 := by
  by_contra h
  rw [not_or, not_not, not_not] at h
  exact hv (by rw [← pp_add_pm A v, h.1, h.2, add_zero])

/-- Commutativity preserves a previous assignment: an eigenvector of B stays one after projecting with A. -/
theorem keep_pp (A B : V →ₗ[K] V) (hc : ∀ v, A (B v) = B (A v)) {v : V} {s : K} (hB : B v = s • v) :
    B (pp A v) = s • pp A v := by
  simp only [pp, map_smul, map_add]
  rw [← hc v, hB, map_smul, ← smul_add, smul_comm]

theorem keep_pm (A B : V →ₗ[K] V) (hc : ∀ v, A (B v) = B (A v)) {v : V} {s : K} (hB : B v = s • v) :
    B (pm A v) = s • pm A v := by
  simp only [pm, map_smul, map_sub]
  rw [← hc v, hB, map_smul, ← smul_sub, smul_comm]

/-- Constructive witness extraction: from any nonzero v, successively keeping a nonzero projection along the
list l of edges yields a nonzero joint eigenvector with signs ε ∈ {±1}. One step costs one matrix–vector product. -/
theorem extract {ι : Type*} [DecidableEq ι] (A : ι → V →ₗ[K] V) (hA : ∀ i v, A i (A i v) = v)
    (hc : ∀ i j v, A i (A j v) = A j (A i v)) (l : List ι) {v : V} (hv : v ≠ 0) :
    ∃ w : V, w ≠ 0 ∧ ∃ ε : ι → ℤ, (∀ i, ε i = 1 ∨ ε i = -1) ∧ ∀ i ∈ l, A i w = ((ε i : ℤ) : K) • w := by
  induction l with
  | nil => exact ⟨v, hv, fun _ => 1, fun _ => Or.inl rfl, fun _ h => absurd h (by simp)⟩
  | cons i l ih =>
    obtain ⟨w, hw, ε, hε, hl⟩ := ih
    rcases split_nonzero (A i) hw with h | h
    · refine ⟨pp (A i) w, h, Function.update ε i 1, fun j => ?_, fun j hj => ?_⟩
      · by_cases hji : j = i
        · subst hji; simp
        · simp [hji, hε j]
      · by_cases hji : j = i
        · subst hji; simp [eig_pp _ (hA j)]
        · rcases List.mem_cons.1 hj with h' | h'
          · exact absurd h' hji
          · simp only [Function.update_of_ne hji]; exact keep_pp _ _ (fun v => hc i j v) (hl j h')
    · refine ⟨pm (A i) w, h, Function.update ε i (-1), fun j => ?_, fun j hj => ?_⟩
      · by_cases hji : j = i
        · subst hji; simp
        · simp [hji, hε j]
      · by_cases hji : j = i
        · subst hji; simp [eig_pm _ (hA j)]
        · rcases List.mem_cons.1 hj with h' | h'
          · exact absurd h' hji
          · simp only [Function.update_of_ne hji]; exact keep_pm _ _ (fun v => hc i j v) (hl j h')

end Projectors

section Phase
variable {K : Type*} [Field K] [CharZero K] {V : Type*} [AddCommGroup V] [Module K V]
variable (ω : K) (hω : ω ^ 2 + ω + 1 = 0)
include hω

theorem omega_ne_zero : ω ≠ 0 := by rintro rfl; norm_num at hω

theorem omega_cube : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω

theorem omega_zpow_eq_one_iff (k : ℤ) : ω ^ k = 1 ↔ (3 : ℤ) ∣ k := by
  have h0 := omega_ne_zero ω hω
  have hk : ω ^ k = ω ^ (k % 3) := by
    have hk3 : k = 3 * (k / 3) + k % 3 := by omega
    conv_lhs => rw [hk3]
    rw [zpow_add₀ h0, zpow_mul, show ω ^ (3 : ℤ) = 1 by exact_mod_cast omega_cube ω hω, one_zpow, one_mul]
  rw [hk, Int.dvd_iff_emod_eq_zero]
  have : k % 3 = 0 ∨ k % 3 = 1 ∨ k % 3 = 2 := by omega
  rcases this with h | h | h <;> rw [h]
  · simp
  · rw [zpow_one]; constructor
    · intro h1; rw [h1] at hω; norm_num at hω
    · intro h; norm_num at h
  · rw [zpow_two]; constructor
    · intro h1
      have hw : ω = -2 := by linear_combination hω - h1
      rw [hw] at h1; norm_num at h1
    · intro h; norm_num at h

/-- Phase operator U = ω P⁺ + ω⁻¹ P⁻ and its inverse, applied with exponent σ = ±1. -/
def U (A : V →ₗ[K] V) (σ : ℤ) (v : V) : V :=
  if σ = 1 then ω • pp A v + ω⁻¹ • pm A v else ω⁻¹ • pp A v + ω • pm A v

omit hω in
theorem eig_one (A : V →ₗ[K] V) {v : V} (h : A v = v) : pp A v = v ∧ pm A v = 0 := by
  refine ⟨?_, ?_⟩
  · rw [pp, h, ← two_smul K v, smul_smul, inv_mul_cancel₀ two_ne_zero, one_smul]
  · rw [pm, h, sub_self, smul_zero]

omit hω in
theorem eig_neg (A : V →ₗ[K] V) {v : V} (h : A v = -v) : pp A v = 0 ∧ pm A v = v := by
  refine ⟨?_, ?_⟩
  · rw [pp, h, add_neg_cancel, smul_zero]
  · rw [pm, h, sub_neg_eq_add, ← two_smul K v, smul_smul, inv_mul_cancel₀ two_ne_zero, one_smul]

theorem U_of_eig (A : V →ₗ[K] V) {v : V} {e σ : ℤ} (h : A v = (e : K) • v) (he : e = 1 ∨ e = -1)
    (hσ : σ = 1 ∨ σ = -1) : U ω A σ v = ω ^ (σ * e) • v := by
  rcases he with rfl | rfl
  · obtain ⟨h1, h2⟩ := eig_one A (by simpa using h)
    unfold U; rw [h1, h2]
    rcases hσ with rfl | rfl <;> simp [zpow_neg]
  · obtain ⟨h1, h2⟩ := eig_neg A (by simpa using h)
    unfold U; rw [h1, h2]
    rcases hσ with rfl | rfl <;> simp [zpow_neg]

/-- Product of phase operators along a closed walk c = [(edge, σ)]. -/
def cyc {ι : Type*} (A : ι → V →ₗ[K] V) : List (ι × ℤ) → V → V
  | [], v => v
  | (i, σ) :: c, v => U ω (A i) σ (cyc A c v)

/-- On a joint eigenvector with signs ε the cycle product is the scalar ω^(Σ σ ε). -/
theorem cyc_eig {ι : Type*} (A : ι → V →ₗ[K] V) {w : V} (ε : ι → ℤ) (hε : ∀ i, ε i = 1 ∨ ε i = -1)
    (hw : ∀ i, A i w = ((ε i : ℤ) : K) • w) (c : List (ι × ℤ)) (hσ : ∀ p ∈ c, p.2 = 1 ∨ p.2 = -1) :
    cyc ω A c w = ω ^ (c.map (fun p => p.2 * ε p.1)).sum • w := by
  induction c with
  | nil => simp [cyc]
  | cons p c ih =>
    obtain ⟨i, σ⟩ := p
    have ih' := ih (fun q hq => hσ q (List.mem_cons_of_mem _ hq))
    simp only [cyc, ih', List.map_cons, List.sum_cons]
    have hx : A i (ω ^ (c.map (fun p => p.2 * ε p.1)).sum • w)
        = ((ε i : ℤ) : K) • (ω ^ (c.map (fun p => p.2 * ε p.1)).sum • w) := by
      rw [map_smul, hw i, smul_comm]
    rw [U_of_eig ω hω (A i) hx (hε i) (hσ (i, σ) List.mem_cons_self), smul_smul,
      ← zpow_add₀ (omega_ne_zero ω hω)]

/-- Sufficiency: a nonzero representation by commuting involutions satisfying all cycle identities yields, by
extraction, signs ε obeying every mod-3 cycle law (hence a 3-colouring via the spanning-tree potential). -/
theorem signs_of_rep {ι : Type*} [DecidableEq ι] [Fintype ι] (A : ι → V →ₗ[K] V) (hA : ∀ i v, A i (A i v) = v)
    (hc : ∀ i j v, A i (A j v) = A j (A i v)) (cycles : List (List (ι × ℤ)))
    (hσ : ∀ c ∈ cycles, ∀ p ∈ c, p.2 = 1 ∨ p.2 = -1)
    (hid : ∀ c ∈ cycles, ∀ v, cyc ω A c v = v) {v : V} (hv : v ≠ 0) :
    ∃ ε : ι → ℤ, (∀ i, ε i = 1 ∨ ε i = -1) ∧
      ∀ c ∈ cycles, (3 : ℤ) ∣ (c.map (fun p => p.2 * ε p.1)).sum := by
  obtain ⟨w, hw0, ε, hε, hw⟩ := extract A hA hc Finset.univ.toList hv
  refine ⟨ε, hε, fun c hcm => ?_⟩
  have hall : ∀ i, A i w = ((ε i : ℤ) : K) • w := fun i => hw i (by simp)
  have h := hid c hcm w
  rw [cyc_eig ω hω A ε hε hall c (hσ c hcm)] at h
  rw [← omega_zpow_eq_one_iff ω hω]
  have h2 : (ω ^ (c.map (fun p => p.2 * ε p.1)).sum - 1) • w = 0 := by rw [sub_smul, h, one_smul, sub_self]
  exact sub_eq_zero.1 ((smul_eq_zero.1 h2).resolve_right hw0)

omit hω in
/-- Converse: signs obeying the mod-3 laws give the one-dimensional representation A_i = ε_i·id on K. -/
theorem rep_of_signs {ι : Type*} (ε : ι → ℤ) (hε : ∀ i, ε i = 1 ∨ ε i = -1) :
    let A : ι → K →ₗ[K] K := fun i => ((ε i : ℤ) : K) • LinearMap.id
    (∀ i v, A i (A i v) = v) ∧ (∀ i j v, A i (A j v) = A j (A i v)) := by
  intro A
  refine ⟨fun i v => ?_, fun i j v => ?_⟩
  · rcases hε i with h | h <;> simp [A, h]
  · simp [A, mul_left_comm]

theorem rep_of_signs_cycles {ι : Type*} (ε : ι → ℤ) (hε : ∀ i, ε i = 1 ∨ ε i = -1)
    (c : List (ι × ℤ)) (hσ : ∀ p ∈ c, p.2 = 1 ∨ p.2 = -1) (h3 : (3 : ℤ) ∣ (c.map (fun p => p.2 * ε p.1)).sum)
    (v : K) : cyc ω (fun i => ((ε i : ℤ) : K) • (LinearMap.id : K →ₗ[K] K)) c v = v := by
  have hv : ∀ i, (((ε i : ℤ) : K) • (LinearMap.id : K →ₗ[K] K)) v = ((ε i : ℤ) : K) • v := fun i => rfl
  rw [cyc_eig ω hω _ ε hε hv c hσ, (omega_zpow_eq_one_iff ω hω _).2 h3, one_smul]

/-- §5: the cycle projector Π = (1 + Z + Z²)/3 acts on a phase ω^k as the indicator of 3 ∣ k. -/
theorem cycle_projector (k : ℤ) : 1 + ω ^ k + ω ^ (2 * k) = if (3 : ℤ) ∣ k then 3 else 0 := by
  have h0 := omega_ne_zero ω hω
  split_ifs with h
  · rw [(omega_zpow_eq_one_iff ω hω k).2 h, mul_comm, zpow_mul, (omega_zpow_eq_one_iff ω hω k).2 h, one_zpow]; norm_num
  · have hx : (ω ^ k) ^ 3 = 1 := by rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul]; simp [omega_cube ω hω]
    have hne : ω ^ k ≠ 1 := fun h1 => h ((omega_zpow_eq_one_iff ω hω k).1 h1)
    have : (ω ^ k - 1) * ((ω ^ k) ^ 2 + ω ^ k + 1) = 0 := by linear_combination hx
    rcases mul_eq_zero.1 this with h1 | h1
    · exact absurd (sub_eq_zero.1 h1) hne
    · rw [mul_comm, zpow_mul, zpow_two]
      linear_combination h1

end Phase

section Closure
open Matrix
variable {n r : Type*} [Fintype n] [Fintype r] [DecidableEq n] [DecidableEq r]

theorem gram_zero {W : Matrix n r ℚ} (h : Wᵀ * W = 0) : W = 0 := by
  ext i j
  have hj := congrFun (congrFun h j) j
  simp only [mul_apply, transpose_apply, Matrix.zero_apply] at hj
  have := (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => mul_self_nonneg (W k j))).1 hj i (Finset.mem_univ _)
  simpa using mul_self_eq_zero.1 this

variable (V : Matrix n r ℚ) (H : Matrix n n ℚ)

/-- YM residual identity: with G = VᵀV, K = VᵀHV and W = HV − V G⁻¹K,  Wᵀ W = G − K G⁻¹ K  (H symmetric involution). -/
theorem residual_gram (hH : Hᵀ = H) (hH2 : H * H = 1) (hG : IsUnit (Vᵀ * V).det) :
    (H * V - V * ((Vᵀ * V)⁻¹ * (Vᵀ * H * V)))ᵀ * (H * V - V * ((Vᵀ * V)⁻¹ * (Vᵀ * H * V)))
      = Vᵀ * V - (Vᵀ * H * V) * (Vᵀ * V)⁻¹ * (Vᵀ * H * V) := by
  set G := Vᵀ * V with hGdef
  set Kₑ := Vᵀ * H * V with hK
  have hGt : Gᵀ = G := by simp [hGdef, transpose_mul]
  have hKt : Kₑᵀ = Kₑ := by simp [hK, transpose_mul, hH, Matrix.mul_assoc]
  have hGi : (G⁻¹)ᵀ = G⁻¹ := by rw [transpose_nonsing_inv, hGt]
  have hinv : G⁻¹ * G = 1 := nonsing_inv_mul G hG
  have hHH : H * (H * V) = V := by rw [← Matrix.mul_assoc, hH2, Matrix.one_mul]
  have hVHV : ∀ X : Matrix r r ℚ, Vᵀ * (H * (V * X)) = Kₑ * X := by
    intro X; rw [hK]; simp only [Matrix.mul_assoc]
  have e3 : Vᵀ * (H * V) = Kₑ := by rw [hK, Matrix.mul_assoc]
  have hVV : ∀ X : Matrix r r ℚ, Vᵀ * (V * X) = G * X := by intro X; rw [hGdef, Matrix.mul_assoc]
  have hGG : ∀ X : Matrix r r ℚ, G⁻¹ * (G * X) = X := by
    intro X; rw [← Matrix.mul_assoc, hinv, Matrix.one_mul]
  simp only [transpose_sub, transpose_mul, hH, hGi, hKt, Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_assoc]
  rw [hHH, ← hGdef, hVHV, e3, hVV, hGG]
  abel

/-- Zero residual ⇔ invariant-space closure H V = V A with A = G⁻¹ K. -/
theorem closure_iff (hH : Hᵀ = H) (hH2 : H * H = 1) (hG : IsUnit (Vᵀ * V).det) :
    Vᵀ * V - (Vᵀ * H * V) * (Vᵀ * V)⁻¹ * (Vᵀ * H * V) = 0 ↔
      H * V = V * ((Vᵀ * V)⁻¹ * (Vᵀ * H * V)) := by
  rw [← residual_gram V H hH hH2 hG]
  constructor
  · intro h; exact sub_eq_zero.1 (gram_zero h)
  · intro h; rw [h, sub_self, Matrix.mul_zero]

/-- Any invariance H V = V B forces B = G⁻¹ K. -/
theorem invariant_unique (hG : IsUnit (Vᵀ * V).det) {B : Matrix r r ℚ} (h : H * V = V * B) :
    B = (Vᵀ * V)⁻¹ * (Vᵀ * H * V) := by
  rw [Matrix.mul_assoc, h, ← Matrix.mul_assoc Vᵀ V B, ← Matrix.mul_assoc, nonsing_inv_mul _ hG, Matrix.one_mul]

theorem cancel (hG : IsUnit (Vᵀ * V).det) {X Y : Matrix r r ℚ} (h : V * X = V * Y) : X = Y := by
  have : (Vᵀ * V)⁻¹ * Vᵀ * (V * X) = (Vᵀ * V)⁻¹ * Vᵀ * (V * Y) := by rw [h]
  simpa [← Matrix.mul_assoc, Matrix.mul_assoc (Vᵀ * V)⁻¹ Vᵀ V, nonsing_inv_mul _ hG] using this

/-- The compressed operator inherits the involution law. -/
theorem compressed_involution (hG : IsUnit (Vᵀ * V).det) (hH2 : H * H = 1) {A : Matrix r r ℚ}
    (h : H * V = V * A) : A * A = 1 :=
  cancel V hG (by rw [← Matrix.mul_assoc, ← h, Matrix.mul_assoc, ← h, ← Matrix.mul_assoc, hH2,
    Matrix.one_mul, Matrix.mul_one])

/-- … and commutativity. -/
theorem compressed_commute (hG : IsUnit (Vᵀ * V).det) {H₁ H₂ : Matrix n n ℚ} (hc : H₁ * H₂ = H₂ * H₁)
    {A₁ A₂ : Matrix r r ℚ} (h₁ : H₁ * V = V * A₁) (h₂ : H₂ * V = V * A₂) : A₁ * A₂ = A₂ * A₁ :=
  cancel V hG (by rw [← Matrix.mul_assoc, ← h₁, Matrix.mul_assoc, ← h₂, ← Matrix.mul_assoc, hc,
    Matrix.mul_assoc, h₁, ← Matrix.mul_assoc, h₂, Matrix.mul_assoc])

end Closure

end T307
