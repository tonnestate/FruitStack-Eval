/-
PNP-001 T315 — recursive degree-preserving elimination over F₂ (owner directive 2026-12-04; formalised by Claude).
Colours = nonzero vectors of F₂². §1 rainbow determinant; 3-COL ⇔ system of products of two affine forms.
§2 owner's elimination identity (exact, constructive) and its general form ∃x ⋀ g_k(x)=0 ⇔ ⋀ g_k(0)·g_l(1)=0.
§3 exact rank reduction: common zeros of S = common zeros of span S; quadratic space dim ≤ 1 + b + C(b,2);
   products of affine forms and rainbow determinants of affine colour coordinates lie in it.
§4 limits: outside product form the eliminated constraint leaves the quadratic space (degree 4); in the direct
   3-COL encoding no factor gradient is a coloop (owner's eliminability criterion never fires).
-/
import Mathlib

namespace T315

abbrev F := ZMod 2
abbrev V2 := F × F

def det (y z : V2) : F := y.1 * z.2 + y.2 * z.1
def enc : Fin 3 → V2 := ![(1, 0), (0, 1), (1, 1)]

/-! ## 1. Encoding -/

theorem rainbow_det : ∀ a b c : Fin 3,
    det (enc a + enc b) (enc a + enc c) = 0 ↔ ¬(a ≠ b ∧ b ≠ c ∧ a ≠ c) := by decide

theorem ne_iff_prod : ∀ y z : V2, y ≠ z ↔ (y.1 + z.1 + 1) * (y.2 + z.2 + 1) = 0 := by decide
theorem nz_iff_prod : ∀ y : V2, y ≠ 0 ↔ (y.1 + 1) * (y.2 + 1) = 0 := by decide

def dec (y : V2) : Fin 3 := if y = (1, 0) then 0 else if y = (0, 1) then 1 else 2
theorem enc_nz : ∀ a, enc a ≠ 0 := by decide
theorem enc_inj : ∀ a b, enc a = enc b → a = b := by decide
theorem enc_dec : ∀ y : V2, y ≠ 0 → enc (dec y) = y := by decide

/-- 3-colourability ⇔ solvability of a system of products of two affine forms over F₂ (2 bits per vertex). -/
theorem colour_iff_products {V E : Type*} (src dst : E → V) :
    (∃ c : V → Fin 3, ∀ e, c (src e) ≠ c (dst e)) ↔
      ∃ y : V → V2, (∀ v, ((y v).1 + 1) * ((y v).2 + 1) = 0) ∧
        ∀ e, ((y (src e)).1 + (y (dst e)).1 + 1) * ((y (src e)).2 + (y (dst e)).2 + 1) = 0 := by
  constructor
  · rintro ⟨c, hc⟩
    exact ⟨fun v => enc (c v), fun v => (nz_iff_prod _).mp (enc_nz _),
      fun e => (ne_iff_prod _ _).mp (fun h => hc e (enc_inj _ _ h))⟩
  · rintro ⟨y, hnz, he⟩
    refine ⟨fun v => dec (y v), fun e h => (ne_iff_prod _ _).mpr (he e) ?_⟩
    rw [← enc_dec _ ((nz_iff_prod _).mpr (hnz _)), ← enc_dec (y (dst e)) ((nz_iff_prod _).mpr (hnz _))]
    exact congrArg enc h

/-! ## 2. Elimination identity -/

theorem bit : ∀ x : F, x = 0 ∨ x = 1 := by decide

/-- General form: x may be eliminated from any family g_k(x) = 0. -/
theorem elim_general {ι : Type*} (g : ι → F → F) : (∃ x, ∀ k, g k x = 0) ↔ ∀ k l, g k 0 * g l 1 = 0 := by
  constructor
  · rintro ⟨x, hx⟩ k l
    rcases bit x with rfl | rfl
    · simp [hx k]
    · simp [hx l]
  · intro h
    by_cases h0 : ∀ k, g k 0 = 0
    · exact ⟨0, h0⟩
    · push_neg at h0; obtain ⟨k, hk⟩ := h0
      exact ⟨1, fun l => (mul_eq_zero.mp (h k l)).resolve_left hk⟩

/-- Owner's identity: ∃x (⋀ xM_i = 0 ∧ ⋀ (1+x)N_j = 0) ⇔ ⋀ M_iN_j = 0. -/
theorem elim_owner {ι κ : Type*} (M : ι → F) (N : κ → F) :
    (∃ x : F, (∀ i, x * M i = 0) ∧ ∀ j, (1 + x) * N j = 0) ↔ ∀ i j, M i * N j = 0 := by
  constructor
  · rintro ⟨x, hM, hN⟩ i j
    rcases bit x with rfl | rfl
    · have := hN j; simp at this; simp [this]
    · have := hM i; simp at this; simp [this]
  · intro h
    by_cases hM : ∀ i, M i = 0
    · exact ⟨1, fun i => by simp [hM i], fun j => by
        have : (1 + 1 : F) = 0 := rfl
        rw [this, zero_mul]⟩
    · push_neg at hM; obtain ⟨i, hi⟩ := hM
      exact ⟨0, fun _ => zero_mul _, fun j => by simpa using (mul_eq_zero.mp (h i j)).resolve_left hi⟩

/-- Constructive witness: x := 1 if all M_i vanish, else 0. -/
theorem elim_witness {ι κ : Type*} [Fintype ι] (M : ι → F) (N : κ → F) (h : ∀ i j, M i * N j = 0) :
    let x : F := if ∀ i, M i = 0 then 1 else 0
    (∀ i, x * M i = 0) ∧ ∀ j, (1 + x) * N j = 0 := by
  intro x
  by_cases hM : ∀ i, M i = 0
  · simp only [x, if_pos hM]
    exact ⟨fun i => by simp [hM i], fun j => by
      have : (1 + 1 : F) = 0 := rfl
      rw [this, zero_mul]⟩
  · simp only [x, if_neg hM]
    push_neg at hM; obtain ⟨i, hi⟩ := hM
    exact ⟨fun _ => zero_mul _, fun j => by simpa using (mul_eq_zero.mp (h i j)).resolve_left hi⟩

/-! ## 3. Exact rank reduction and the quadratic bound -/

/-- Replacing a constraint family by any family with the same linear span preserves the common zero set. -/
theorem zeros_span {σ : Type*} (S : Set (σ → F)) (a : σ) :
    (∀ h ∈ S, h a = 0) ↔ ∀ h ∈ Submodule.span F S, h a = 0 := by
  constructor
  · intro hS h hh
    induction hh using Submodule.span_induction with
    | mem x hx => exact hS x hx
    | zero => rfl
    | add x y _ _ hx hy => simp [hx, hy]
    | smul c x _ hx => simp [hx]
  · exact fun h x hx => h x (Submodule.subset_span hx)

variable (b : ℕ)

/-- Monomials 1 and t_i t_j (i = j gives t_i, since t² = t on F₂). -/
def mono : Option (Sym2 (Fin b)) → (Fin b → F) → F
  | none => fun _ => 1
  | some s => fun t => Sym2.lift ⟨fun i j => t i * t j, fun _ _ => mul_comm _ _⟩ s

def Q : Submodule F ((Fin b → F) → F) := Submodule.span F (Set.range (mono b))

/-- Owner's bound: at most 1 + b + C(b,2) independent quadratic conditions. -/
theorem quad_dim : Module.finrank F (Q b) ≤ 1 + b + b.choose 2 := by
  have h := finrank_range_le_card (R := F) (b := mono b)
  have hc : Fintype.card (Option (Sym2 (Fin b))) = 1 + b + b.choose 2 := by
    rw [Fintype.card_option, Sym2.card, Fintype.card_fin, Nat.choose_succ_succ', Nat.choose_one_right]; ring
  simp only [Set.finrank] at h
  exact hc ▸ h

/-- Affine forms in the bits. -/
def L : Submodule F ((Fin b → F) → F) :=
  Submodule.span F (Set.range (fun o : Option (Fin b) => match o with | none => fun _ => 1 | some i => fun t => t i))

theorem sq_bit : ∀ x : F, x * x = x := by decide

/-- Products of two affine forms are quadratic. -/
theorem mul_mem_Q {f g : (Fin b → F) → F} (hf : f ∈ L b) (hg : g ∈ L b) : f * g ∈ Q b := by
  have hle : L b * L b ≤ Q b := by
    rw [L, Submodule.span_mul_span, Submodule.span_le]
    rintro _ ⟨_, ⟨o₁, rfl⟩, _, ⟨o₂, rfl⟩, rfl⟩
    rcases o₁ with _ | i <;> rcases o₂ with _ | j
    · exact Submodule.subset_span ⟨none, by funext t; simp [mono]⟩
    · exact Submodule.subset_span ⟨some s(j, j), by funext t; simp [mono, sq_bit]⟩
    · exact Submodule.subset_span ⟨some s(i, i), by funext t; simp [mono, sq_bit]⟩
    · exact Submodule.subset_span ⟨some s(i, j), by funext t; simp [mono]⟩
  exact hle (Submodule.mul_mem_mul hf hg)

/-- Rainbow determinant with affine colour coordinates (2-list neighbours) is quadratic. -/
theorem det_mem_Q {y₁ y₂ z₁ z₂ : (Fin b → F) → F} (h1 : y₁ ∈ L b) (h2 : y₂ ∈ L b) (h3 : z₁ ∈ L b)
    (h4 : z₂ ∈ L b) : y₁ * z₂ + y₂ * z₁ ∈ Q b :=
  Submodule.add_mem _ (mul_mem_Q b h1 h4) (mul_mem_Q b h2 h3)

/-! ## 4. Limits -/

/-- Parity functional: sum over the 4-cube. It vanishes on every quadratic, but not on t₀t₁t₂t₃. -/
def cube (f : (Fin 4 → F) → F) : F := ∑ t, f t

theorem cube_mono : ∀ m, cube (mono 4 m) = 0 := by
  intro m; rcases m with _ | s
  · decide
  · induction s using Sym2.ind with
    | h i j => revert i j; simp only [cube, mono, Sym2.lift_mk]; decide

theorem cube_Q {f} (hf : f ∈ Q 4) : cube f = 0 := by
  induction hf using Submodule.span_induction with
  | mem x hx => obtain ⟨m, rfl⟩ := hx; exact cube_mono m
  | zero => simp [cube]
  | add x y _ _ hx hy => simp only [cube, Pi.add_apply, Finset.sum_add_distrib] at *; rw [hx, hy, add_zero]
  | smul c x _ hx => simp only [cube, Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum] at *; rw [hx, mul_zero]

/-- Eliminating x from {x + yz = 0, x + uw + 1 = 0} (general form, g(0) quadratic) produces yz·uw,
which is not quadratic: degree is preserved only in the product form x·M / (1+x)·N. -/
theorem degree_increase : (fun t : Fin 4 → F => t 0 * t 1 * (t 2 * t 3)) ∉ Q 4 := by
  intro h; have := cube_Q h; revert this; simp only [cube]; decide

/-- Direct 3-COL encoding: the factor gradients of a vertex-bit, its neighbour's bit and their edge form a
circuit e_u + e_v + (e_u + e_v) = 0, so each lies in the span of the other two — no coloop, the owner's
eliminability criterion never applies to a vertex with a neighbour. -/
theorem no_coloop {W : Type*} [AddCommGroup W] [Module F W] (eu ev : W) :
    eu ∈ Submodule.span F {ev, eu + ev} ∧ ev ∈ Submodule.span F {eu, eu + ev} ∧
      eu + ev ∈ Submodule.span F {eu, ev} := by
  refine ⟨?_, ?_, Submodule.add_mem _ (Submodule.subset_span (by simp)) (Submodule.subset_span (by simp))⟩
  · have : eu = (eu + ev) + ev := by
      rw [add_assoc, ← two_smul F ev]; simp [show (2 : F) = 0 from rfl]
    have h := Submodule.add_mem (Submodule.span F {ev, eu + ev}) (Submodule.subset_span (by simp) : eu + ev ∈ _)
      (Submodule.subset_span (by simp) : ev ∈ _)
    rwa [← this] at h
  · have : ev = (eu + ev) + eu := by
      rw [add_comm eu ev, add_assoc, ← two_smul F eu]; simp [show (2 : F) = 0 from rfl]
    have h := Submodule.add_mem (Submodule.span F {eu, eu + ev}) (Submodule.subset_span (by simp) : eu + ev ∈ _)
      (Submodule.subset_span (by simp) : eu ∈ _)
    rwa [← this] at h

end T315
