/-
PNP-001 T309 — simultaneous Kempe-component induction (owner directive, 2026-12-04; formalised by Claude).
Implementation: checks/t309/kempe.rs. V26 and T273–T308 unchanged.
§1 a Kempe swap on a closed {a,b}-set S preserves properness and negates δ exactly on E(S);
§2 winding transformation 3w' = 3w − 2 Σ s_i C δ_{E(S_i)}  (owner: w' = w + Σ s_i Δw_i, Δw_i = −(2/3) C δ_{E(S_i)});
§3 batch XOR law: for one colour pair, a new edge between {a,b}-vertices of components i, j is proper after the
   swaps ⇔ (c_u ≠ c_v) xor (s_i ≠ s_j); third-colour endpoints are unaffected.
-/
import Mathlib

namespace T309

/-- Colour transposition a ↔ b. -/
def sw (a b x : ZMod 3) : ZMod 3 := if x = a then b else if x = b then a else x

theorem sw_mem (a b x : ZMod 3) (hx : x = a ∨ x = b) : sw a b x = a ∨ sw a b x = b := by
  unfold sw; rcases hx with rfl | rfl <;> split_ifs <;> simp_all

/-- Pointwise core facts over ZMod 3 (finite check). -/
theorem sw_core1 : ∀ a b x y : ZMod 3, a ≠ b → (x = a ∨ x = b) → (y = a ∨ y = b) → x ≠ y →
    sw a b y - sw a b x = -(y - x) := by unfold sw; decide

theorem sw_core2 : ∀ a b x t : ZMod 3, a ≠ b → (x = a ∨ x = b) → t ≠ a → t ≠ b →
    t - sw a b x = -(t - x) ∧ sw a b x ≠ t := by unfold sw; decide

theorem sw_core : (∀ a b x y : ZMod 3, a ≠ b → (x = a ∨ x = b) → (y = a ∨ y = b) → x ≠ y →
        sw a b y - sw a b x = -(y - x)) ∧
    (∀ a b x t : ZMod 3, a ≠ b → (x = a ∨ x = b) → t ≠ a → t ≠ b →
        t - sw a b x = -(t - x) ∧ sw a b x ≠ t) := ⟨sw_core1, sw_core2⟩

variable {V : Type*} (adj : V → V → Prop) (c : V → ZMod 3) (a b : ZMod 3) (S : V → Prop) [DecidablePred S]

/-- S is a union of {a,b}-Kempe components: coloured in {a,b} and closed along {a,b}-edges. -/
def Closed : Prop :=
  (∀ v, S v → c v = a ∨ c v = b) ∧ ∀ x y, adj x y → S x → (c y = a ∨ c y = b) → S y

def swapOn (v : V) : ZMod 3 := if S v then sw a b (c v) else c v

theorem kempe_proper (hab : a ≠ b) (hS : Closed adj c a b S) (hsym : ∀ x y, adj x y → adj y x)
    (hc : ∀ x y, adj x y → c x ≠ c y) : ∀ x y, adj x y → swapOn c a b S x ≠ swapOn c a b S y := by
  intro x y hxy
  have core := sw_core
  unfold swapOn
  by_cases hx : S x <;> by_cases hy : S y <;> simp only [hx, hy, if_true, if_false]
  · intro h; have := core.1 a b (c x) (c y) hab (hS.1 x hx) (hS.1 y hy) (hc x y hxy)
    rw [h, sub_self] at this; exact hc x y hxy (by linear_combination -this)
  · have hy3 : c y ≠ a ∧ c y ≠ b := by
      constructor <;> intro h <;> exact hy (hS.2 x y hxy hx (by simp [h]))
    exact (core.2 a b (c x) (c y) hab (hS.1 x hx) hy3.1 hy3.2).2
  · have hx3 : c x ≠ a ∧ c x ≠ b := by
      constructor <;> intro h <;> exact hx (hS.2 y x (hsym x y hxy) hy (by simp [h]))
    exact fun h => (core.2 a b (c y) (c x) hab (hS.1 y hy) hx3.1 hx3.2).2 h.symm
  · exact hc x y hxy

/-- δ is negated exactly on the edges incident to S and unchanged elsewhere. -/
theorem kempe_delta (hab : a ≠ b) (hS : Closed adj c a b S) (hsym : ∀ x y, adj x y → adj y x)
    (hc : ∀ x y, adj x y → c x ≠ c y) (x y : V) (hxy : adj x y) :
    swapOn c a b S y - swapOn c a b S x = if S x ∨ S y then -(c y - c x) else c y - c x := by
  have core := sw_core
  unfold swapOn
  by_cases hx : S x <;> by_cases hy : S y <;> simp only [hx, hy, if_true, if_false, true_or, or_true, or_false]
  · exact core.1 a b (c x) (c y) hab (hS.1 x hx) (hS.1 y hy) (hc x y hxy)
  · have hy3 : c y ≠ a ∧ c y ≠ b := by
      constructor <;> intro h <;> exact hy (hS.2 x y hxy hx (by simp [h]))
    exact (core.2 a b (c x) (c y) hab (hS.1 x hx) hy3.1 hy3.2).1
  · have hx3 : c x ≠ a ∧ c x ≠ b := by
      constructor <;> intro h <;> exact hx (hS.2 y x (hsym x y hxy) hy (by simp [h]))
    have := (core.2 a b (c y) (c x) hab (hS.1 y hy) hx3.1 hx3.2).1
    linear_combination -this

/-! ## 2. Winding transformation -/

/-- With Cδ = 3w, disjoint swap supports E_i and δ' = δ − 2 Σ_i s_i 1_{E_i} δ:
C δ' = 3 w − 2 Σ_i s_i C(1_{E_i} δ), i.e. w' = w + Σ s_i Δw_i with 3 Δw_i = −2 C δ_{E(S_i)}. -/
theorem winding_transform {Cy E ι : Type*} [Fintype E] [Fintype ι] (C : Matrix Cy E ℤ) (δ : E → ℤ) (w : Cy → ℤ)
    (hw : C.mulVec δ = 3 • w) (ind : ι → E → ℤ) (s : ι → ℤ) :
    C.mulVec (fun e => δ e - 2 * ∑ i, s i * ind i e * δ e) =
      3 • w - 2 • ∑ i, s i • C.mulVec (fun e => ind i e * δ e) := by
  have hlin : (fun e => δ e - 2 * ∑ i, s i * ind i e * δ e) = δ - 2 • ∑ i, s i • (fun e => ind i e * δ e) := by
    ext e; simp [Finset.sum_apply, Finset.mul_sum, mul_assoc]
  rw [hlin, Matrix.mulVec_sub, hw, Matrix.mulVec_smul, Matrix.mulVec_sum]
  rw [Finset.sum_congr rfl (fun i _ => Matrix.mulVec_smul C (s i) (fun e => ind i e * δ e))]

/-- Integrality: both colourings satisfy the mod-3 law, so C δ_{E(S)} ≡ 0 (mod 3) and Δw is integral. -/
theorem delta_w_integral (x y : ℤ) (hx : (3 : ℤ) ∣ x) (hy : (3 : ℤ) ∣ x - 2 * y) : (3 : ℤ) ∣ y := by omega

/-! ## 3. Batch XOR law for one colour pair -/

/-- Swap by flag f. -/
def fl (a b : ZMod 3) (f : Bool) (x : ZMod 3) : ZMod 3 := if f then sw a b x else x

theorem xor_law : ∀ a b x y : ZMod 3, ∀ f g : Bool, a ≠ b → (x = a ∨ x = b) → (y = a ∨ y = b) →
    (fl a b f x ≠ fl a b g y ↔ xor (decide (x ≠ y)) (decide (f ≠ g)) = true) := by decide

/-- A third-colour endpoint is fixed by every swap of the pair, so such edges are unaffected. -/
theorem third_fixed : ∀ a b t : ZMod 3, ∀ f : Bool, t ≠ a → t ≠ b → fl a b f t = t := by decide

/-! ## 4. Simultaneous cyclic rotations c' = c + s, s ∈ {0,1}^V (owner, second directive) -/

/-- Old proper edge with difference d = c_y − c_x ∈ {1, 2}: after rotation it stays proper ⇔ the implication
(d = 1: s_x → s_y; d = 2: s_y → s_x) holds. -/
theorem rot_old : ∀ x y : ZMod 3, ∀ sx sy : Bool, x ≠ y →
    (x + (if sx then 1 else 0) ≠ y + (if sy then 1 else 0) ↔
      (if y - x = 1 then (sx = true → sy = true) else (sy = true → sx = true))) := by decide

/-- New monochromatic edge (c_u = c_v): proper after rotation ⇔ s_u xor s_v. -/
theorem rot_new : ∀ x : ZMod 3, ∀ su sv : Bool,
    (x + (if su then 1 else 0) ≠ x + (if sv then 1 else 0) ↔ xor su sv = true) := by decide

/-- Hence one rotation step is a 2-SAT instance (implications + XOR = two implications each), decidable in
linear time with witness reconstruction (Aspvall–Plass–Tarjan; T306C `scc_refutes`). One step is incomplete:
with no old edges, c ≡ 0 and a new triangle, c + s takes only the values {0,1}, so no rotation colours the
triangle, although the triangle is 3-colourable. -/
theorem rot_incomplete :
    (¬ ∃ s : Fin 3 → Bool, ∀ i j : Fin 3, i ≠ j → ((0 : ZMod 3) + (if s i then 1 else 0)) ≠ (0 + (if s j then 1 else 0))) ∧
      (∃ c : Fin 3 → ZMod 3, ∀ i j : Fin 3, i ≠ j → c i ≠ c j) := by
  refine ⟨by decide, ⟨![0, 1, 2], by decide⟩⟩

/-- Two rotation steps from c ≡ 0 (no old edges) reach every colouring: z = [z ≠ 0] + [z = 2]. Hence the
two-step repair question "∃ s₁ ∃ s₂" is exactly 3-colourability of the new edges F: reachability is complete,
the difficulty lies entirely in selecting the intermediate step s₁. -/
theorem two_bits : ∀ z : ZMod 3, ((if z ≠ 0 then 1 else 0) + (if z = 2 then 1 else 0) : ZMod 3) = z := by decide

theorem two_step_universal {W : Type*} (F : W → W → Prop) :
    (∃ s₁ s₂ : W → Bool, ∀ x y, F x y →
        ((if s₁ x then 1 else 0) + (if s₂ x then 1 else 0) : ZMod 3) ≠ (if s₁ y then 1 else 0) + (if s₂ y then 1 else 0)) ↔
      ∃ c : W → ZMod 3, ∀ x y, F x y → c x ≠ c y := by
  constructor
  · rintro ⟨s₁, s₂, h⟩; exact ⟨_, h⟩
  · rintro ⟨c, hc⟩
    refine ⟨fun x => decide (c x ≠ 0), fun x => decide (c x = 2), fun x y hxy => ?_⟩
    have hx := two_bits (c x); have hy := two_bits (c y)
    simp only [decide_eq_true_eq] at *
    rw [hx, hy]; exact hc x y hxy

end T309
