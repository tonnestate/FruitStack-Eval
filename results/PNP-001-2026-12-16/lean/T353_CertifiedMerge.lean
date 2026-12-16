/-
PNP-001 T353 — locally certified merges: a solution-preserving elimination law and its obstruction
(owner directive 2026-12-04 "Evidence-Driven Discovery of Universal Algebraic Elimination"; formalised by Claude).
Implementation: checks/t316/src/bin/t353.rs.
§1 merge law: let W be a vertex set and u, v ∈ V. If every proper colouring of G[W] can be replaced by a proper
   colouring of G[W] with the same values on the boundary of W (vertices of W with a neighbour outside W) and
   equal colours on u and v, then G is 3-colourable iff G has a 3-colouring with c u = c v (iff G/uv is
   3-colourable). The same statement holds for any target relation on (c u, c v) (edge insertion: c u ≠ c v).
§2 existence: every 3-colouring of more than 3 vertices has two distinct vertices of equal colour, so a
   solution-preserving merge always exists on a colourable graph; the potential |V| drops to ≤ 3.
§3 obstruction: on a tree with fixed leaf colours every node can be forced to any prescribed colour
   (two children coloured t+1, t+2 force t). Hence a ball that is a tree with ≥ 2 leaf children per inner
   vertex certifies no merge and no edge: the certificate must contain a cycle.
-/
import Mathlib

namespace T353

/-! ## 1. Merge law -/

def Proper {V : Type*} (adj : V → V → Prop) (S : Set V) (c : V → Fin 3) : Prop :=
  ∀ x y, x ∈ S → y ∈ S → adj x y → c x ≠ c y

theorem certified_relation {V : Type*} (adj : V → V → Prop) (hsymm : ∀ x y, adj x y → adj y x)
    (W : Set V) [DecidablePred (· ∈ W)] (u v : V) (hu : u ∈ W) (hv : v ∈ W) (R : Fin 3 → Fin 3 → Prop)
    (cert : ∀ φ : V → Fin 3, Proper adj W φ → ∃ ψ : V → Fin 3, Proper adj W ψ ∧
      (∀ x ∈ W, (∃ y, y ∉ W ∧ adj x y) → ψ x = φ x) ∧ R (ψ u) (ψ v)) :
    (∃ c, Proper adj Set.univ c) ↔ ∃ c, Proper adj Set.univ c ∧ R (c u) (c v) := by
  constructor
  · rintro ⟨c, hc⟩
    obtain ⟨ψ, hψ, hb, hR⟩ := cert c (fun x y _ _ h => hc x y trivial trivial h)
    refine ⟨fun x => if x ∈ W then ψ x else c x, ?_, by simpa [hu, hv] using hR⟩
    intro x y _ _ hxy
    by_cases hx : x ∈ W <;> by_cases hy : y ∈ W
    · simpa [hx, hy] using hψ x y hx hy hxy
    · simp only [hx, hy, if_true, if_false]
      rw [hb x hx ⟨y, hy, hxy⟩]; exact hc x y trivial trivial hxy
    · simp only [hx, hy, if_true, if_false]
      rw [hb y hy ⟨x, hx, hsymm x y hxy⟩]; exact hc x y trivial trivial hxy
    · simpa [hx, hy] using hc x y trivial trivial hxy
  · rintro ⟨c, hc, _⟩; exact ⟨c, hc⟩

/-- merge: R = equality; decoding a colouring of G/uv is the pull-back c u := c v -/
theorem certified_merge {V : Type*} (adj : V → V → Prop) (hsymm : ∀ x y, adj x y → adj y x)
    (W : Set V) [DecidablePred (· ∈ W)] (u v : V) (hu : u ∈ W) (hv : v ∈ W)
    (cert : ∀ φ : V → Fin 3, Proper adj W φ → ∃ ψ : V → Fin 3, Proper adj W ψ ∧
      (∀ x ∈ W, (∃ y, y ∉ W ∧ adj x y) → ψ x = φ x) ∧ ψ u = ψ v) :
    (∃ c, Proper adj Set.univ c) ↔ ∃ c, Proper adj Set.univ c ∧ c u = c v :=
  certified_relation adj hsymm W u v hu hv (· = ·) cert

/-- local refutation: a set W without proper colouring refutes G -/
theorem local_refutation {V : Type*} (adj : V → V → Prop) (W : Set V)
    (h : ¬ ∃ φ : V → Fin 3, Proper adj W φ) : ¬ ∃ c, Proper adj Set.univ c :=
  fun ⟨c, hc⟩ => h ⟨c, fun x y _ _ hxy => hc x y trivial trivial hxy⟩

/-! ## 2. Existence of a solution-preserving merge -/

theorem merge_exists {V : Type*} [Fintype V] (adj : V → V → Prop) (c : V → Fin 3)
    (hc : Proper adj Set.univ c) (hV : 3 < Fintype.card V) :
    ∃ u v, u ≠ v ∧ c u = c v ∧ ¬ adj u v := by
  obtain ⟨u, v, hne, heq⟩ := Fintype.exists_ne_map_eq_of_card_lt c (by simpa using hV)
  exact ⟨u, v, hne, heq, fun h => hc u v trivial trivial h heq⟩

/-! ## 3. Tree obstruction -/

inductive Tree
  | leaf (c : Fin 3)
  | node (l r : Tree)

/-- `Col T x`: the tree with its leaf colours fixed has a proper colouring whose root has colour x -/
def Col : Tree → Fin 3 → Prop
  | Tree.leaf c, x => x = c
  | Tree.node l r, x => ∃ a b, Col l a ∧ Col r b ∧ x ≠ a ∧ x ≠ b

/-- the full binary tree of depth n whose leaf colours force the root to colour t -/
def force : ℕ → Fin 3 → Tree
  | 0, t => Tree.leaf t
  | n + 1, t => Tree.node (force n (t + 1)) (force n (t + 2))

theorem third : ∀ t x : Fin 3, (x ≠ t + 1 ∧ x ≠ t + 2) ↔ x = t := by decide

theorem tree_force (n : ℕ) : ∀ t x : Fin 3, Col (force n t) x ↔ x = t := by
  induction n with
  | zero => intro t x; rfl
  | succ n ih =>
    intro t x
    simp only [force, Col]
    constructor
    · rintro ⟨a, b, ha, hb, h1, h2⟩
      rw [(ih _ _).mp ha] at h1; rw [(ih _ _).mp hb] at h2
      exact (third t x).mp ⟨h1, h2⟩
    · intro h
      exact ⟨t + 1, t + 2, (ih _ _).mpr rfl, (ih _ _).mpr rfl, ((third t x).mpr h).1, ((third t x).mpr h).2⟩

/-- any two prescribed colours can be forced on two disjoint subtrees: no relation between them is certified -/
theorem tree_no_relation (n : ℕ) (a b : Fin 3) :
    ∀ x y : Fin 3, Col (force n a) x → Col (force n b) y → x = a ∧ y = b :=
  fun x y hx hy => ⟨(tree_force n a x).mp hx, (tree_force n b y).mp hy⟩

end T353
