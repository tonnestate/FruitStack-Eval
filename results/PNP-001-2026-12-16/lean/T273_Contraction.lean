import Mathlib

/-!
# PNP-001 · T273 — Contraction laws for the V26 §7.3 evaluation obligation

Provenance
* Baseline: B. Tonn, *Evolutionary Universal Blow-Up Hypergraphs: Exact-One, Algebraic
  Compression and Recursive Decision*, Version 26 (2 Dec 2026); research record
  https://zenodo.org/records/24747741. V26 is not modified by this file.
* V26 results used (not new): exact contraction law (4.1), §4; recursive interface
  tables, Prop. 7.2; hybrid node evaluation and the open local replacement, §7.3;
  canonical colouring coordinates, Thm. 7.3.
* NEW in T273 (Claude, 2026-12-03), kernel-verified below:
  - 273.1 support law of nonnegative contraction (decision needs only supports);
  - 273.2 weight invariance: any positive reweighting of leaf factors gives the same
    decision at every node of a contraction;
  - 273.3 product bound for coordinatewise-affine sets (scope: representations by
    unions of affine pieces only; no claim about other evaluators).
-/

namespace PNP001.T273

open Finset

/-! ## 273.1 Support law (NEW). Decision semantics of the counting contraction
`C(x,z) = Σ_y C_A(x,y) C_B(y,z)` (V26 §4) depends only on the supports. -/
theorem support_contraction {X Y Z : Type*} [Fintype Y]
    (ga : X → Y → ℕ) (gb : Y → Z → ℕ) (x : X) (z : Z) :
    (∑ y, ga x y * gb y z) ≠ 0 ↔ ∃ y, ga x y ≠ 0 ∧ gb y z ≠ 0 := by
  simp [Finset.sum_eq_zero_iff, mul_eq_zero, not_or]

/-! ## 273.2 Weight invariance (NEW). Replacing counts by *any* weights with the same
supports preserves the decision. This is a SUFFICIENT mechanism an evaluator for the
§7.3 obligation may exploit (counting is not required, cf. V26 Prop. 8.2); it is not
claimed to be the only exact decision mechanism. -/
theorem weight_invariance {X Y Z : Type*} [Fintype Y]
    (ga ga' : X → Y → ℕ) (gb gb' : Y → Z → ℕ)
    (ha : ∀ x y, ga x y ≠ 0 ↔ ga' x y ≠ 0) (hb : ∀ y z, gb y z ≠ 0 ↔ gb' y z ≠ 0)
    (x : X) (z : Z) :
    (∑ y, ga x y * gb y z) ≠ 0 ↔ (∑ y, ga' x y * gb' y z) ≠ 0 := by
  rw [support_contraction, support_contraction]
  simp only [ha, hb]

/-! Recursive form: a binary contraction tree whose leaves are weight functions on a
common finite domain of boundary values; internal nodes contract along an explicit
shared index. The root decision depends only on leaf supports. -/
inductive CTree (V : Type*) : Type _
  | leaf (g : V → ℕ) : CTree V
  | node (l r : CTree V) : CTree V

variable {V : Type*} [Fintype V]

/-- Evaluation on a single shared boundary type (all interfaces identified with `V`):
`node` multiplies the children pointwise; the root sums over `V`. -/
def CTree.eval : CTree V → V → ℕ
  | .leaf g => g
  | .node l r => fun v => l.eval v * r.eval v

def CTree.supp : CTree V → V → Prop
  | .leaf g => fun v => g v ≠ 0
  | .node l r => fun v => l.supp v ∧ r.supp v

omit [Fintype V] in
theorem CTree.eval_ne_zero_iff (t : CTree V) (v : V) : t.eval v ≠ 0 ↔ t.supp v := by
  induction t with
  | leaf g => rfl
  | node l r ihl ihr => simp [CTree.eval, CTree.supp, ihl, ihr]

/-- 273.2' Root decision is determined by the supports of the leaves. -/
theorem CTree.root_decision (t : CTree V) :
    (∑ v, t.eval v) ≠ 0 ↔ ∃ v, t.supp v := by
  simp [Finset.sum_eq_zero_iff, ← CTree.eval_ne_zero_iff]

/-! ## 273.3 Product bound for affine pieces (NEW; scoped).
A set of assignments `A ⊆ Π_i V` has at most `∏_i |π_i A|` elements. If `A` is
affine-closed, so is every projection; inside a set `X` whose affine-closed subsets have
at most two points this gives `|A| ≤ 2^k`. Scope: this bounds unions of affine pieces
only; it says nothing about signed, phase or other representations. -/
theorem card_le_prod_image {k : ℕ} {α : Type*} [DecidableEq α] (A : Finset (Fin k → α)) :
    A.card ≤ ∏ i, (A.image (fun f => f i)).card := by
  calc A.card ≤ (Fintype.piFinset fun i => A.image (fun f => f i)).card :=
        Finset.card_le_card fun f hf =>
          Fintype.mem_piFinset.2 fun i => Finset.mem_image_of_mem _ hf
    _ = ∏ i, (A.image (fun f => f i)).card := Fintype.card_piFinset _

/-- Affine closure in an additive group: `a - b + c` stays inside. -/
def AffClosed {G : Type*} [AddCommGroup G] (S : Set G) : Prop :=
  ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a - b + c ∈ S

theorem affClosed_image {k : ℕ} {G : Type*} [AddCommGroup G] [DecidableEq G]
    (A : Finset (Fin k → G)) (hA : AffClosed (A : Set (Fin k → G))) (i : Fin k) :
    AffClosed ((A.image fun f => f i : Finset G) : Set G) := by
  intro a ha b hb c hc
  simp only [coe_image, Set.mem_image, mem_coe] at ha hb hc ⊢
  obtain ⟨f, hf, rfl⟩ := ha
  obtain ⟨g, hg, rfl⟩ := hb
  obtain ⟨h, hh, rfl⟩ := hc
  exact ⟨f - g + h, hA f hf g hg h hh, by simp⟩

theorem affine_piece_bound {k : ℕ} {G : Type*} [AddCommGroup G] [DecidableEq G]
    (X : Finset G) (hX : ∀ S : Finset G, S ⊆ X → AffClosed (S : Set G) → S.card ≤ 2)
    (A : Finset (Fin k → G)) (hAX : ∀ f ∈ A, ∀ i, f i ∈ X)
    (hA : AffClosed (A : Set (Fin k → G))) : A.card ≤ 2 ^ k := by
  refine (card_le_prod_image A).trans ?_
  calc ∏ i, (A.image fun f => f i).card ≤ ∏ _i : Fin k, 2 :=
        Finset.prod_le_prod fun i _ =>
          hX _ (fun x hx => by
            obtain ⟨f, hf, rfl⟩ := Finset.mem_image.1 hx; exact hAX f hf i)
            (affClosed_image A hA i)
    _ = 2 ^ k := by simp


/-! ## 273.4 The canonical edge relation (V26 Thm. 7.3 coordinates; local fact NEW).
Vertex colour in parity coordinates `(a,b)`, `x₂ = 1+a+b`; colours `10, 01, 00`;
`11` is the vertex defect. The proper-edge relation `X ⊆ F₂⁴` has 6 points and no
affine-closed subset with more than 2 points (kernel `decide`). With 273.3 any union of
affine pieces covering `Xᵏ` needs at least `6ᵏ / 2ᵏ = 3ᵏ` pieces. -/
abbrev P4 := Fin 4 → ZMod 2

def colours : List (ZMod 2 × ZMod 2) := [(1, 0), (0, 1), (0, 0)]

def edgeX : Finset P4 :=
  ((colours ×ˢ colours).filter (fun p => p.1 ≠ p.2)).toFinset.image
    (fun p => ![p.1.1, p.1.2, p.2.1, p.2.2])

theorem edgeX_card : edgeX.card = 6 := by decide

theorem edgeX_affine_le_two :
    ∀ S ∈ edgeX.powerset, (∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a - b + c ∈ S) → S.card ≤ 2 := by
  decide

end PNP001.T273

#print axioms PNP001.T273.support_contraction
#print axioms PNP001.T273.weight_invariance
#print axioms PNP001.T273.CTree.root_decision
#print axioms PNP001.T273.affine_piece_bound
#print axioms PNP001.T273.edgeX_affine_le_two
