-- T254-implicit-refutation-format-diagonal-completeness-2026-12-01.md, Z. 125–134, 159, §14 (Z. 216–224): „Affine Kontraktion e ↔ (a∧b) bei hergeleiteter Ausschlussklausel: (0,0): e ↔ a⊕b⊕1; (0,1): e ↔ b; (1,0): e ↔ a; (1,1): e ↔ 0“; „§10(4) ‚Soundness forces non-full gates‘ (affine hull of graph of AND is all of F₂³) — REFUTED for several gates (§14): c = ab and d = (1⊕a)b are both full, yet c ⊕ d ⊕ b = 0“; „§14(3) F(a,b) = (a,b,ab), G(a,b,c) = c ⊕ ab, G∘F = 0“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Notation

set_option linter.all false
namespace C_T254

/-- §9: unter der Ausschlussklausel ¬(a = α ∧ b = β) gilt e ↔ a∧b genau dann, wenn die affine Ersetzung gilt. -/
def repl (α β a b : Bool) : Bool :=
  match α, β with
  | false, false => xor (xor a b) true
  | false, true => b
  | true, false => a
  | true, true => false
theorem contraction_rule : ∀ α β a b e : Bool, ¬ (a = α ∧ b = β) →
    ((e = (a && b)) ↔ (e = repl α β a b)) := by decide

/-- §10(4) Einzelgatter: der Graph von AND, {(a,b,ab)}, hat affine Hülle F₂³
    (Differenzen zu 000 spannen F₂³ auf). -/
theorem and_graph_full : ∀ v : Fin 3 → ZMod 2, ∃ c1 c2 c3 : ZMod 2,
    v = fun i => c1 * ![1,0,0] i + c2 * ![0,1,0] i + c3 * ![1,1,1] i := by decide
/-- §14(1): zwei volle Gatter mit affiner Beziehung: c = ab, d = (1⊕a)b, c ⊕ d ⊕ b = 0 — Widerlegung von §10(4)
    jenseits eines Gatters. Beide Gatter sind „voll“ (Graph-Hülle F₂³ wie oben, d ist AND von (1⊕a, b)). -/
theorem two_gates : ∀ a b : Bool, xor (xor (a && b) ((!a) && b)) b = false := by decide
/-- §14(3): zeitversetzte Kompensation G∘F = 0. -/
theorem time_shift : ∀ a b : Bool, xor (a && b) (a && b) = false := by decide

end C_T254
#print axioms C_T254.contraction_rule
#print axioms C_T254.and_graph_full
#print axioms C_T254.two_gates
#print axioms C_T254.time_shift
