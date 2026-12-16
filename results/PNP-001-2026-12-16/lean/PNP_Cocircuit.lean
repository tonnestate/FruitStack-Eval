/-
PNP-001 — Cocircuit selection (2026-12-06). No `sorry`.
  §1 Dual form: e ∉ span S ↔ ∃ linear functional f, f e = 1, f = 0 on S (over a field).
  §2 Selection ↔ functional: ∃ choice s_j ∈ {a_j,b_j} with e ∉ span{s_j}
       ↔ ∃ f, f e = 1 ∧ ∀ j, f a_j = 0 ∨ f b_j = 0.
  §3 Clause gadget over 𝔽₂: Exact-One(x,y,z) ↔ xy=xz=yz=0 ∧ 1+x+y+z=0.
-/
import Mathlib

namespace PNPCocircuit

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

theorem not_mem_span_iff (S : Set V) (e : V) :
    e ∉ Submodule.span K S ↔ ∃ f : Module.Dual K V, f e = 1 ∧ ∀ s ∈ S, f s = 0 := by
  constructor
  · intro he
    obtain ⟨f, hfe, hf⟩ := Submodule.exists_dual_map_eq_bot_of_notMem he inferInstance
    refine ⟨(f e)⁻¹ • f, by simp [hfe], fun s hs => ?_⟩
    have : f s = 0 := by
      have h1 : f s ∈ (Submodule.span K S).map f :=
        Submodule.mem_map_of_mem (Submodule.subset_span hs)
      rw [hf] at h1; simpa using h1
    simp [this]
  · rintro ⟨f, hfe, hf⟩ he
    have : f e = 0 := by
      refine Submodule.span_induction (p := fun x _ => f x = 0) (fun s hs => hf s hs)
        (by simp) (fun x y _ _ hx hy => by simp [hx, hy]) (fun a x _ hx => by simp [hx]) he
    rw [hfe] at this; exact one_ne_zero this

theorem selection_iff {ι : Type*} (a b : ι → V) (e : V) :
    (∃ c : ι → Bool, e ∉ Submodule.span K (Set.range fun j => if c j then a j else b j)) ↔
    ∃ f : Module.Dual K V, f e = 1 ∧ ∀ j, f (a j) = 0 ∨ f (b j) = 0 := by
  constructor
  · rintro ⟨c, hc⟩
    obtain ⟨f, hfe, hf⟩ := (not_mem_span_iff _ e).mp hc
    refine ⟨f, hfe, fun j => ?_⟩
    have := hf _ ⟨j, rfl⟩
    cases h : c j <;> simp_all
  · rintro ⟨f, hfe, hf⟩
    classical
    refine ⟨fun j => decide (f (a j) = 0), (not_mem_span_iff _ e).mpr ⟨f, hfe, ?_⟩⟩
    rintro _ ⟨j, rfl⟩
    by_cases h : f (a j) = 0
    · simp [h]
    · simp [h]; exact (hf j).resolve_left h

theorem clause_gadget : ∀ x y z : ZMod 2,
    ((x = 1 ∧ y = 0 ∧ z = 0) ∨ (x = 0 ∧ y = 1 ∧ z = 0) ∨ (x = 0 ∧ y = 0 ∧ z = 1)) ↔
    (x * y = 0 ∧ x * z = 0 ∧ y * z = 0 ∧ (1 + x + y + z) * (1 + x + y + z) = 0) := by
  decide


/-! ## §4 Parallel pairs (Lemma 4.2) -/

theorem parallel_pair (f : Module.Dual K V) (a : V) (l : K) (hl : l ≠ 0) :
    (f a = 0 ∨ f (l • a) = 0) ↔ f a = 0 := by
  simp [hl]

/-! ## §5 One-pair augmentation (Theorem 5.1) -/

/-- Original instance I on V. -/
def Feas {ι : Type*} (e : V) (a b : ι → V) : Prop :=
  ∃ f : Module.Dual K V, f e = 1 ∧ ∀ j, f (a j) = 0 ∨ f (b j) = 0

/-- The escape instance P on V × K has the known solution `snd`. -/
theorem escape_feasible {ι : Type*} (e : V) (a b : ι → V) :
    (LinearMap.snd K V K) (e, 1) = 1 ∧
      ∀ j, (LinearMap.snd K V K) (a j, 0) = 0 ∨ (LinearMap.snd K V K) (b j, 0) = 0 := by
  simp

/-- Adding the pair (u,u), u = (0,1), makes P equivalent to I. -/
theorem augmentation_iff {ι : Type*} (e : V) (a b : ι → V) :
    (∃ g : Module.Dual K (V × K), g (e, 1) = 1 ∧ g (0, 1) = 0 ∧
        ∀ j, g (a j, 0) = 0 ∨ g (b j, 0) = 0) ↔ Feas (K := K) e a b := by
  constructor
  · rintro ⟨g, he, hu, hp⟩
    refine ⟨g.comp (LinearMap.inl K V K), ?_, fun j => by simpa using hp j⟩
    have : g (e, 1) = g (e, 0) + g (0, 1) := by rw [← map_add]; simp
    simpa [this, hu] using he
  · rintro ⟨f, he, hp⟩
    refine ⟨f.comp (LinearMap.fst K V K), by simpa using he, by simp, fun j => by simpa using hp j⟩

/-! ## §6 Clause reduction at the functional level (Theorem 3.1) -/

/-- For any functional f on 𝔽₂^(n+1) with f(ε₀)=1, the four pair conditions of a clause
(a,b,c) hold iff exactly one of f(ε_a), f(ε_b), f(ε_c) equals 1. -/
theorem clause_reduction {n : ℕ} (f : Module.Dual (ZMod 2) (Fin (n+1) → ZMod 2))
    (h0 : f (Pi.single 0 1) = 1) (a b c : Fin (n+1)) :
    let x := fun i => f (Pi.single i 1)
    (x a * x b = 0 ∧ x a * x c = 0 ∧ x b * x c = 0 ∧
      f (Pi.single 0 1 + Pi.single a 1 + Pi.single b 1 + Pi.single c 1) *
      f (Pi.single 0 1 + Pi.single a 1 + Pi.single b 1 + Pi.single c 1) = 0) ↔
    ((x a = 1 ∧ x b = 0 ∧ x c = 0) ∨ (x a = 0 ∧ x b = 1 ∧ x c = 0) ∨
      (x a = 0 ∧ x b = 0 ∧ x c = 1)) := by
  intro x
  simp only [map_add, h0]
  exact (clause_gadget (x a) (x b) (x c)).symm

/-- Every assignment x arises from a functional with f(ε₀)=1 (surjectivity of x ↦ f_x). -/
theorem functional_of_assignment {n : ℕ} (x : Fin (n+1) → ZMod 2) (_hx : x 0 = 1) :
    ∃ f : Module.Dual (ZMod 2) (Fin (n+1) → ZMod 2), ∀ i, f (Pi.single i 1) = x i := by
  refine ⟨∑ i, x i • LinearMap.proj i, fun i => ?_⟩
  simp [Pi.single_apply]

/-- The map f ↦ (f(ε_i))_i is injective on functionals (bijection with assignments). -/
theorem functional_ext {n : ℕ} (f g : Module.Dual (ZMod 2) (Fin (n+1) → ZMod 2))
    (h : ∀ i, f (Pi.single i 1) = g (Pi.single i 1)) : f = g := by
  apply LinearMap.pi_ext; intro i r
  have : (Pi.single i r : Fin (n+1) → ZMod 2) = r • Pi.single i 1 := by
    ext j; by_cases hj : j = i <;> simp [Pi.single_apply, hj]
  rw [this, map_smul, map_smul, h]

end PNPCocircuit

#print axioms PNPCocircuit.not_mem_span_iff
#print axioms PNPCocircuit.selection_iff
#print axioms PNPCocircuit.clause_gadget
#print axioms PNPCocircuit.parallel_pair
#print axioms PNPCocircuit.escape_feasible
#print axioms PNPCocircuit.augmentation_iff
#print axioms PNPCocircuit.clause_reduction
#print axioms PNPCocircuit.functional_of_assignment
#print axioms PNPCocircuit.functional_ext
