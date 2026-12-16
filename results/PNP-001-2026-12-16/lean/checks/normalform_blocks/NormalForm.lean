import Mathlib.Data.Bool.Basic

inductive Chain {α : Type} (edge : α → α → Prop) : α → α → Prop
  | step {a b} : edge a b → Chain edge a b
  | refl (a) : Chain edge a a
  | symm {a b} : Chain edge a b → Chain edge b a
  | trans {a b c} : Chain edge a b → Chain edge b c → Chain edge a c

theorem chain_invariant {α β : Type} (edge : α → α → Prop) (g : α → β)
    (invariant : ∀ a b, edge a b → g a = g b) {a b} :
    Chain edge a b → g a = g b := by
  intro h
  induction h with
  | step h => exact invariant _ _ h
  | refl _ => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem exact_quotient {α β : Type} (edge : α → α → Prop) (g : α → β)
    (nf : α → α) (invariant : ∀ a b, edge a b → g a = g b)
    (sound : ∀ a, Chain edge a (nf a))
    (label_complete : ∀ a b, g a = g b → nf a = nf b) (a b : α) :
    Chain edge a b ↔ g a = g b := by
  constructor
  · exact chain_invariant edge g invariant
  · intro h
    have t : nf a = nf b := label_complete a b h
    exact Chain.trans (sound a) (t ▸ Chain.symm (sound b))

def pairNormal (a b : Bool) : Bool × Bool := (a && b, a && b)

theorem pairNormal_preserves_product (a b : Bool) :
    ((pairNormal a b).1 && (pairNormal a b).2) = (a && b) := by
  cases a <;> cases b <;> decide

theorem pairNormal_equal_iff (a b c d : Bool) :
    pairNormal a b = pairNormal c d ↔ (a && b) = (c && d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide
