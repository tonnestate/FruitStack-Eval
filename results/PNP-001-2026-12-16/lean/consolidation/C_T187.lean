-- T187-escalating-graph-decision-stabilisation-2026-11-30.md, Z. 29–31: „(S) Satisfiability-preserving: not a congruence. Counterexample: the diamond K4−e, with relation I on its two degree-2 vertices, versus two isolated terminals, with relation J. Both are colourable. With the context edge a–b, the first becomes UNSAT and the second SAT.“
import Mathlib.Data.Fintype.Pi

set_option maxRecDepth 100000
set_option linter.all false

namespace C_T187

/-- Diamant K4−e: Terminals a = 0, b = 1 (Grad 2), c = 2, d = 3; Kanten ac, ad, bc, bd, cd. -/
def diamond : List (Fin 4 × Fin 4) := [(0,2),(0,3),(1,2),(1,3),(2,3)]
def proper (E : List (Fin 4 × Fin 4)) (c : Fin 4 → Fin 3) : Bool := E.all fun e => c e.1 != c e.2

theorem diamond_colourable : ∃ c, proper diamond c = true := by decide
/-- Randrelation des Diamanten auf (a,b) ist I (Gleichheit) … -/
theorem diamond_rel_I : ∀ c, proper diamond c = true → c 0 = c 1 := by decide
theorem diamond_rel_I_full : ∀ x : Fin 3, ∃ c, proper diamond c = true ∧ c 0 = x := by decide
/-- … zwei isolierte Terminals haben Relation J (alle Paare). Mit Kontextkante a–b: -/
theorem diamond_ctx_unsat : ∀ c, proper (diamond ++ [(0,1)]) c = false := by decide
theorem isolated_ctx_sat : ∃ c, proper [(0,1)] c = true := by decide

end C_T187
#print axioms C_T187.diamond_colourable
#print axioms C_T187.diamond_rel_I
#print axioms C_T187.diamond_rel_I_full
#print axioms C_T187.diamond_ctx_unsat
#print axioms C_T187.isolated_ctx_sat
