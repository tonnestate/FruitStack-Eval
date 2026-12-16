/-
T363 — corrected statements (theory/T363-recursive-branch-contraction-2026-12-05.md).

(1) Proposition H (corrected direction, owner review 2026-12-05):
    aff(M ∩ H) ⊆ aff(M) ∩ H for every affine subspace H.  (Strictness is shown by an
    explicit example in the note; it is not claimed here.)

(2) Semantic soundness of one OR-composition step (Lichter–Pago Lemma 3.1 pattern, with the
    wildcard modelled as `none`): if the genuine child instances X and Y have no solutions, then
    the OR node has none.  Assignments of the node are pairs of `Option`-valued maps; `none` is the
    wildcard c_X resp. c_Y.  `okX α` is the X-constraint system with wildcard semantics, and the
    only property used is that a wildcard-free assignment satisfying it is a genuine solution.
    The complete S relation forbids exactly (c_X, c_Y): not (some u wildcard ∧ some w wildcard).

(3) Certificate reuse (the bottom-up step of Theorem S′): ONE refutation of Y (under "no Y
    wildcard") excludes the X-wildcard at EVERY u, so all X-wildcards are deleted and the X
    refutation applies — no per-u recomputation of the Y refutation is needed.
-/
import Mathlib

namespace T363

/-- (1) Corrected Proposition H. -/
theorem propH {k V P : Type*} [Ring k] [AddCommGroup V] [Module k V] [AddTorsor V P]
    (M : Set P) (H : AffineSubspace k P) :
    affineSpan k (M ∩ (H : Set P)) ≤ affineSpan k M ⊓ H :=
  le_inf (affineSpan_mono k Set.inter_subset_left)
    (affineSpan_le.mpr Set.inter_subset_right)

variable {VX VY AX AY : Type*}

/-- (3) The reusable Y-step: if Y has no genuine solution, then in any node solution
no Y-variable is wildcard-free everywhere, hence (by S) no X-variable is a wildcard. -/
theorem y_step (okY : (VY → Option AY) → Prop) (solY : (VY → AY) → Prop)
    (hY : ∀ g : VY → AY, okY (fun w => some (g w)) → solY g)
    (unsatY : ∀ g, ¬ solY g)
    (β : VY → Option AY) (hβ : okY β) : ∃ w, β w = none := by
  by_contra h
  push Not at h
  have : ∀ w, ∃ a, β w = some a := fun w => Option.ne_none_iff_exists'.mp (h w)
  choose g hg using this
  have hβg : β = fun w => some (g w) := funext hg
  exact unsatY g (hY g (hβg ▸ hβ))

/-- (2) Semantic soundness of the OR node. -/
theorem or_unsat
    (okX : (VX → Option AX) → Prop) (solX : (VX → AX) → Prop)
    (okY : (VY → Option AY) → Prop) (solY : (VY → AY) → Prop)
    (hX : ∀ g : VX → AX, okX (fun u => some (g u)) → solX g)
    (hY : ∀ g : VY → AY, okY (fun w => some (g w)) → solY g)
    (unsatX : ∀ g, ¬ solX g) (unsatY : ∀ g, ¬ solY g) :
    ¬ ∃ α β, okX α ∧ okY β ∧ ¬ ((∃ u, α u = none) ∧ (∃ w, β w = none)) := by
  rintro ⟨α, β, hα, hβ, hS⟩
  -- the single Y refutation is used once, for all u simultaneously
  have hw := y_step okY solY hY unsatY β hβ
  have hnoX : ∀ u, α u ≠ none := fun u hu => hS ⟨⟨u, hu⟩, hw⟩
  -- X side: α is wildcard-free, hence a genuine X solution — contradiction
  have : ∀ u, ∃ a, α u = some a := fun u => Option.ne_none_iff_exists'.mp (hnoX u)
  choose g hg using this
  have hαg : α = fun u => some (g u) := funext hg
  exact unsatX g (hX g (hαg ▸ hα))

end T363
