-- T240-clocked-control-model-unreached-code-backward-observations-2026-12-01.md, Z. 12: „Predicates up to 4 gates: 6 170 (m = 2), 44 790 (m = 4) | REPRODUCED (8+33+165+899+5065; 10+60+464+4122+40134)“ — nur Konsistenz der Summen, nicht die Zählung selbst
set_option linter.all false
namespace C_T240
theorem sums : 8 + 33 + 165 + 899 + 5065 = 6170 ∧ 10 + 60 + 464 + 4122 + 40134 = 44790 := by decide
end C_T240
#print axioms C_T240.sums
