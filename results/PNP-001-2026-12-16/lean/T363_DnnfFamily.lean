/-
Owner 2026-12-05: monotone 2-CNF (Bova–Capelli–Mengel–Slivovsky DNNF family) in the Exact-One byte language.
(a) E(z_u, z_v, s) exactly-one  ⇔  z_u z_v = 0 ∧ s = 1 + z_u + z_v      (encoding, pointwise)
(b) z ≡ 0, s ≡ 1 is a witness for every graph                            (O(n+|E|))
(c) clearing one coordinate keeps every solution a solution               (certified retraction z_v = 0)
(d) polar directions: for d with d_v = 1 and distinct neighbours w_i ≠ v of v, the vectors
    e_{w_i} + d_{w_i} e_v are linearly independent  ⇒  dim C_d ≥ deg(v)  (no nonlinear AND pivot if deg ≥ 3)
The DNNF lower bound itself and closure of DNNF under projection are EXTERN (not formalized).
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

namespace DNNF

/-- exactly one of three bits (values in ZMod 2) -/
def one3 (a b c : ZMod 2) : Prop := a + b + c = 1 ∧ a * b = 0 ∧ a * c = 0 ∧ b * c = 0

instance (a b c : ZMod 2) : Decidable (one3 a b c) := by unfold one3; infer_instance

/-- (a) encoding -/
theorem encode : ∀ zu zv s : ZMod 2, one3 zu zv s ↔ (zu * zv = 0 ∧ s = 1 + zu + zv) := by decide

variable {V : Type*} [DecidableEq V]

/-- the Exact-One system H_G: one constraint per edge with slack s_e -/
def Hsol (E : Set (V × V)) (z : V → ZMod 2) (s : V × V → ZMod 2) : Prop :=
  ∀ e ∈ E, one3 (z e.1) (z e.2) (s e)

/-- (b) trivial witness -/
theorem zero_witness (E : Set (V × V)) : Hsol E (fun _ => 0) (fun _ => 1) := by
  intro e _; exact (by decide : one3 0 0 1)

/-- (c) clearing coordinate v (with s re-solved) keeps solutions -/
theorem clear_keeps (E : Set (V × V)) (z : V → ZMod 2) (s : V × V → ZMod 2) (v : V)
    (h : Hsol E z s) :
    Hsol E (Function.update z v 0)
      (fun e => 1 + Function.update z v 0 e.1 + Function.update z v 0 e.2) := by
  intro e he
  have h1 := (encode _ _ _).1 (h e he)
  rw [encode]
  refine ⟨?_, rfl⟩
  by_cases h₁ : e.1 = v <;> by_cases h₂ : e.2 = v <;>
    simp [Function.update, h₁, h₂, h1.1]

/-- (d) independence of the polar vectors at a vertex with d_v = 1 -/
theorem polar_indep {ι : Type*} (w : ι → V) (hw : Function.Injective w) (v : V) (hv : ∀ i, w i ≠ v)
    (d : V → ZMod 2) (t : Finset ι) (c : ι → ZMod 2)
    (h : ∀ x : V, ∑ i ∈ t, c i * ((if x = w i then 1 else 0) + d (w i) * (if x = v then 1 else 0)) = 0) :
    ∀ i ∈ t, c i = 0 := by
  intro i hi
  have := h (w i)
  rw [Finset.sum_eq_single i] at this
  · simpa [hv i] using this
  · intro j _ hji
    have : w i ≠ w j := fun e => hji (hw e).symm
    simp [this, hv i]
  · intro hn; exact absurd hi hn

end DNNF

#print axioms DNNF.encode
#print axioms DNNF.clear_keeps
#print axioms DNNF.polar_indep
