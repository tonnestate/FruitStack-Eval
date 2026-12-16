import Mathlib

/-!
# PNP-001 · T274 — Exact implicit boundary representation (V26 §4, §7.2–7.3)

Provenance
* Baseline: B. Tonn, *Evolutionary Universal Blow-Up Hypergraphs: Exact-One, Algebraic
  Compression and Recursive Decision*, Version 26 (2 Dec 2026),
  https://zenodo.org/records/24747741 (unchanged).
* V26 results used (not new): Positive Exact-One with integer clause semantics (§2.1,
  Prop. 3.0); exact contraction (4.1) with conditional independence on the interface;
  interface tables (Prop. 7.2); open local replacement (§7.3).
* NEW in T274 (Claude, 2026-12-03), kernel-verified:
  - 274.1 interface gluing law for predicates reading disjoint variable sets
    (implicit form of (4.1), no table is materialised);
  - 274.2 implicit boundary relation of a clause list, exact under merge, with size
    additive in the number of clauses (construction and contraction cost linear);
  - 274.3 root evaluation of the implicit representation is exactly satisfiability.
  Consequence (stated, not claimed as progress): construction and contraction of an exact
  implicit representation are free; the whole §7.3 obligation sits in evaluation.
-/

namespace PNP001.T274

/-! ## 274.1 Gluing law (NEW). -/

/-- `P` reads only the variables in `S`. -/
def ReadsOnly {V : Type*} (P : (V → Bool) → Prop) (S : Set V) : Prop :=
  ∀ x x' : V → Bool, (∀ v ∈ S, x v = x' v) → (P x ↔ P x')

theorem glue {V : Type*} {SA SB Bd : Set V} (A B : (V → Bool) → Prop)
    (hA : ReadsOnly A SA) (hB : ReadsOnly B SB) (α : V → Bool) :
    (∃ x, A x ∧ B x ∧ ∀ v ∈ Bd, x v = α v) ↔
    ∃ x₁ x₂, A x₁ ∧ B x₂ ∧ (∀ v ∈ SA ∩ SB, x₁ v = x₂ v) ∧
      (∀ v ∈ Bd, x₁ v = α v) ∧ (∀ v ∈ Bd, x₂ v = α v) := by
  classical
  constructor
  · rintro ⟨x, ha, hb, hα⟩
    exact ⟨x, x, ha, hb, fun _ _ => rfl, hα, hα⟩
  · rintro ⟨x₁, x₂, ha, hb, hsh, h₁, h₂⟩
    let x : V → Bool := fun v => if v ∈ SA then x₁ v else x₂ v
    refine ⟨x, (hA x x₁ fun v hv => by simp [x, hv]).2 ha,
      (hB x x₂ fun v hv => ?_).2 hb, fun v hv => ?_⟩
    · by_cases h : v ∈ SA
      · simp [x, h, hsh v ⟨h, hv⟩]
      · simp [x, h]
    · by_cases h : v ∈ SA
      · simp [x, h, h₁ v hv]
      · simp [x, h, h₂ v hv]

/-! ## 274.2 Implicit boundary representation of Positive Exact-One (NEW). -/

/-- A Positive Exact-One clause on variables `V` (arguments may repeat, V26 Prop. 3.0). -/
structure Clause (V : Type*) where
  a : V
  b : V
  c : V

/-- Integer clause semantics: exactly one argument occurrence is true. -/
def Clause.sat {V : Type*} (cl : Clause V) (x : V → Bool) : Prop :=
  (x cl.a).toNat + (x cl.b).toNat + (x cl.c).toNat = 1

def sat {V : Type*} (F : List (Clause V)) (x : V → Bool) : Prop := ∀ cl ∈ F, cl.sat x

def vars {V : Type*} (F : List (Clause V)) : Set V := {v | ∃ cl ∈ F, v = cl.a ∨ v = cl.b ∨ v = cl.c}

theorem sat_readsOnly {V : Type*} (F : List (Clause V)) : ReadsOnly (sat F) (vars F) := by
  intro x x' h
  have key : ∀ cl ∈ F, (cl.sat x ↔ cl.sat x') := by
    intro cl hcl
    have ha := h cl.a ⟨cl, hcl, Or.inl rfl⟩
    have hb := h cl.b ⟨cl, hcl, Or.inr (Or.inl rfl)⟩
    have hc := h cl.c ⟨cl, hcl, Or.inr (Or.inr rfl)⟩
    simp [Clause.sat, ha, hb, hc]
  exact ⟨fun hs cl hcl => (key cl hcl).1 (hs cl hcl), fun hs cl hcl => (key cl hcl).2 (hs cl hcl)⟩

/-- The implicit boundary relation: the pair (clause list, boundary set) *is* the
representation; `R F Bd α` holds iff `α|Bd` extends to a satisfying assignment. -/
def R {V : Type*} (F : List (Clause V)) (Bd : Set V) (α : V → Bool) : Prop :=
  ∃ x, sat F x ∧ ∀ v ∈ Bd, x v = α v

theorem sat_append {V : Type*} (F G : List (Clause V)) (x : V → Bool) :
    sat (F ++ G) x ↔ sat F x ∧ sat G x := by
  simp [sat, List.mem_append, or_imp, forall_and]

/-- 274.2 Exact implicit contraction: the representation of the merged subsystem is the
concatenated clause list; its boundary relation is the interface gluing of the parts. -/
theorem merge_exact {V : Type*} (F G : List (Clause V)) (Bd : Set V)
    (α : V → Bool) :
    R (F ++ G) Bd α ↔
    ∃ x₁ x₂, sat F x₁ ∧ sat G x₂ ∧ (∀ v ∈ vars F ∩ vars G, x₁ v = x₂ v) ∧
      (∀ v ∈ Bd, x₁ v = α v) ∧ (∀ v ∈ Bd, x₂ v = α v) := by
  unfold R
  simp only [sat_append, and_assoc]
  exact glue (sat F) (sat G) (sat_readsOnly F) (sat_readsOnly G) α

/-- Representation size is additive under contraction (linear construction cost). -/
theorem merge_size {V : Type*} (F G : List (Clause V)) :
    (F ++ G).length = F.length + G.length := List.length_append

/-! ## 274.3 Root evaluation (NEW). With empty boundary the implicit representation
evaluates exactly to satisfiability of the full instance. -/
theorem root_eval_iff_sat {V : Type*} (F : List (Clause V)) (α : V → Bool) :
    R F ∅ α ↔ ∃ x, sat F x := by
  simp [R]

end PNP001.T274

#print axioms PNP001.T274.glue
#print axioms PNP001.T274.merge_exact
#print axioms PNP001.T274.merge_size
#print axioms PNP001.T274.root_eval_iff_sat
