/-
T360 — Tree lemma (Lemma T, theory/TVM-hyperplane-avoidance-2026-12-05.md §M2): base case and leaf step.

Points of the lattice are pairs (y, t) with y : W → ℤ (or a product carrying the new
coordinates) and t ∈ ℤ.  L(S) := ℤ-span {(x, 1) : x ∈ S}.

Proved here (no sorry):
* `base_case`      : for one clause on Fin 3,  (y,t) ∈ L ↔ y 0 + y 1 + y 2 = t.
* `leaf_step`      : the completeness half of the inductive step (needs a model x0 with x0 v = 0).
* `leaf_sound`     : every point of L(S⁺) satisfies y_v + y_a + y_b = t.
* `proj_mem`       : every point of L(S⁺) projects into L(S).
* `leaf_step_iff`  : L(S⁺) = {((y,(ya,yb)),t) : (y,t) ∈ L(S) ∧ y v + ya + yb = t}.
NOT formalised: the induction over arbitrary Berge-acyclic hypergraphs, the auxiliary
fact (existence of x0), and the mod-q corollary.
-/
import Mathlib

namespace PNP001.T360

/-- L(S) = ℤ-span of the points (x, 1), x ∈ S. -/
def L {W : Type*} [AddCommGroup W] [Module ℤ W] (S : Set W) : Submodule ℤ (W × ℤ) :=
  Submodule.span ℤ ((fun x => (x, (1 : ℤ))) '' S)

/-! ## Base case: one clause {a,b,c} = Fin 3 -/

/-- Models of a single exact-one clause on Fin 3: the unit vectors. -/
def clause3 : Set (Fin 3 → ℤ) := Set.range (fun i => (Pi.single i 1 : Fin 3 → ℤ))

theorem base_case (p : (Fin 3 → ℤ) × ℤ) : p ∈ L clause3 ↔ p.1 0 + p.1 1 + p.1 2 = p.2 := by
  constructor
  · intro hp
    induction hp using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨_, ⟨i, rfl⟩, rfl⟩ := hx
      fin_cases i <;> simp [Pi.single_apply]
    | zero => simp
    | add x y _ _ hx hy =>
      simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply]; linarith
    | smul a x _ hx =>
      simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; rw [← hx]; ring
  · intro h
    obtain ⟨y, t⟩ := p
    simp only at h
    have key : ((y, t) : (Fin 3 → ℤ) × ℤ) =
        y 0 • ((Pi.single 0 1 : Fin 3 → ℤ), (1 : ℤ)) + y 1 • ((Pi.single 1 1 : Fin 3 → ℤ), (1 : ℤ))
          + y 2 • ((Pi.single 2 1 : Fin 3 → ℤ), (1 : ℤ)) := by
      ext i
      · fin_cases i <;> simp [Pi.single_apply]
      · simp; omega
    rw [key]
    refine Submodule.add_mem _ (Submodule.add_mem _ ?_ ?_) ?_ <;>
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, ⟨_, rfl⟩, rfl⟩)

/-! ## Leaf step: R = R' ∪ {v, a, b}, a and b fresh -/

variable {V : Type*}

/-- Extended model set S⁺; the fresh coordinates (y_a, y_b) are stored as a pair. -/
def ext (S : Set (V → ℤ)) (v : V) : Set ((V → ℤ) × (ℤ × ℤ)) :=
  {p | p.1 ∈ S ∧ ((p.1 v = 0 ∧ (p.2 = (1, 0) ∨ p.2 = (0, 1))) ∨ (p.1 v = 1 ∧ p.2 = (0, 0)))}

/-- (y, t) ↦ (y, (t - y v, 0), t): extend every model with x v = 0 by e_a, with x v = 1 by 0. -/
def lift (v : V) : ((V → ℤ) × ℤ) →ₗ[ℤ] (((V → ℤ) × (ℤ × ℤ)) × ℤ) where
  toFun p := ((p.1, (p.2 - p.1 v, 0)), p.2)
  map_add' p q := by
    ext <;> simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply] <;> ring
  map_smul' c p := by
    ext <;> simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul,
      RingHom.id_apply] <;> ring

theorem lift_apply (v : V) (p : (V → ℤ) × ℤ) : lift v p = ((p.1, (p.2 - p.1 v, 0)), p.2) := rfl

theorem lift_mem {S : Set (V → ℤ)} {v : V} (hS : ∀ x ∈ S, x v = 0 ∨ x v = 1)
    {p : (V → ℤ) × ℤ} (hp : p ∈ L S) : lift v p ∈ L (ext S v) := by
  have h : L S ≤ (L (ext S v)).comap (lift v) := by
    unfold L
    rw [Submodule.span_le]
    rintro _ ⟨x, hx, rfl⟩
    rw [SetLike.mem_coe, Submodule.mem_comap, lift_apply]
    apply Submodule.subset_span
    rcases hS x hx with h | h
    · exact ⟨(x, (1, 0)), ⟨hx, Or.inl ⟨h, Or.inl rfl⟩⟩, by simp [h]⟩
    · exact ⟨(x, (0, 0)), ⟨hx, Or.inr ⟨h, rfl⟩⟩, by simp [h]⟩
  exact h hp

/-- **Leaf step (completeness half of the inductive step of Lemma T).** -/
theorem leaf_step {S : Set (V → ℤ)} {v : V} (hS : ∀ x ∈ S, x v = 0 ∨ x v = 1)
    {x0 : V → ℤ} (hx0 : x0 ∈ S) (hx0v : x0 v = 0)
    {y : V → ℤ} {ya yb t : ℤ} (hy : (y, t) ∈ L S) (heq : y v + ya + yb = t) :
    ((y, (ya, yb)), t) ∈ L (ext S v) := by
  have h1 := lift_mem hS hy
  have hd : ((x0, ((0 : ℤ), (1 : ℤ))), (1 : ℤ)) - ((x0, ((1 : ℤ), (0 : ℤ))), (1 : ℤ))
      ∈ L (ext S v) :=
    Submodule.sub_mem _ (Submodule.subset_span ⟨_, ⟨hx0, Or.inl ⟨hx0v, Or.inr rfl⟩⟩, rfl⟩)
      (Submodule.subset_span ⟨_, ⟨hx0, Or.inl ⟨hx0v, Or.inl rfl⟩⟩, rfl⟩)
  have key : ((y, (ya, yb)), t) = lift v (y, t) +
      yb • (((x0, ((0 : ℤ), (1 : ℤ))), (1 : ℤ)) - ((x0, ((1 : ℤ), (0 : ℤ))), (1 : ℤ))) := by
    have hya : ya = t - y v - yb := by omega
    subst hya
    rw [lift_apply]
    ext <;> simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub,
      Prod.snd_sub, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul] <;> ring
  rw [key]
  exact Submodule.add_mem _ h1 (Submodule.smul_mem _ _ hd)

/-- Soundness: every point of L(S⁺) satisfies the new clause equation. -/
theorem leaf_sound {S : Set (V → ℤ)} {v : V} {p : ((V → ℤ) × (ℤ × ℤ)) × ℤ}
    (hp : p ∈ L (ext S v)) : p.1.1 v + p.1.2.1 + p.1.2.2 = p.2 := by
  induction hp using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨q, ⟨_, hc⟩, rfl⟩ := hx
    rcases hc with ⟨h0, h | h⟩ | ⟨h0, h⟩ <;> simp [h0, h]
  | zero => simp
  | add x y _ _ hx hy =>
    simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply]; linarith
  | smul a x _ hx =>
    simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; rw [← hx]; ring

/-- Projection: every point of L(S⁺) restricts to a point of L(S). -/
theorem proj_mem {S : Set (V → ℤ)} {v : V} {p : ((V → ℤ) × (ℤ × ℤ)) × ℤ}
    (hp : p ∈ L (ext S v)) : (p.1.1, p.2) ∈ L S := by
  let π : (((V → ℤ) × (ℤ × ℤ)) × ℤ) →ₗ[ℤ] ((V → ℤ) × ℤ) :=
    LinearMap.prodMap (LinearMap.fst ℤ (V → ℤ) (ℤ × ℤ)) LinearMap.id
  have h : L (ext S v) ≤ (L S).comap π := by
    unfold L
    rw [Submodule.span_le]
    rintro _ ⟨q, hq, rfl⟩
    rw [SetLike.mem_coe, Submodule.mem_comap]
    exact Submodule.subset_span ⟨q.1, hq.1, rfl⟩
  exact h hp

/-- **Inductive step of Lemma T, both directions.** -/
theorem leaf_step_iff {S : Set (V → ℤ)} {v : V} (hS : ∀ x ∈ S, x v = 0 ∨ x v = 1)
    {x0 : V → ℤ} (hx0 : x0 ∈ S) (hx0v : x0 v = 0)
    (y : V → ℤ) (ya yb t : ℤ) :
    ((y, (ya, yb)), t) ∈ L (ext S v) ↔ (y, t) ∈ L S ∧ y v + ya + yb = t :=
  ⟨fun hp => ⟨proj_mem hp, leaf_sound hp⟩, fun ⟨hy, heq⟩ => leaf_step hS hx0 hx0v hy heq⟩

end PNP001.T360

#print axioms PNP001.T360.base_case
#print axioms PNP001.T360.leaf_step
#print axioms PNP001.T360.leaf_step_iff
