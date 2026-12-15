# Erdős Problem #324: Lean proof from openai/math

Lean-checked proof of Erdős Problem #324 (formal-conjectures `Erdos324.erdos_324`) with no hypothesis, published 12 Dec 2026. The input is a four-term equation theorem of OpenAI's openai/math release (commit `0a7d702`, `OAI.NumberTheory.Vojta.Unbounded.minimal_four_term_exception`). Version 1 (PALOMAR-2026-12-09-000013, commit `19aab13`) proved the same statement from L. Alpöge's released `FourTermEquation.Statement`, taken as a hypothesis.

**Statement.** There is a polynomial f ∈ ℤ[X] such that the sums f(a) + f(b), 0 ≤ a < b, are pairwise distinct. `Challenge.lean` copies it verbatim from formal-conjectures (commit `599cfdf`, `ErdosProblems/324.lean`).

**Proof.** f = (X + 1)^n for one large odd n. A collision gives a solution Y of a four-term equation with no cancelling pair. The openai/math theorem and the product formula give n·h(Y) ≤ 4c·h(Y) + C, with c and C independent of n, while h(Y) ≥ log 2. An odd n with (n − 4c)·log 2 > C rules out every collision. Files: `FourOffLines.lean`, `FourArithmetic.lean`, `FourPowers.lean`, `Solution.lean`.

**Axioms.** `Erdos324.erdos_324` depends on propext, Classical.choice and Quot.sound.

**Credit.** The method is that of Cornelissen (1999, Remarque 10) and Poonen (2010): a height bound for a four-term equation excludes collisions. D. Adkins proved in Lean that Alpöge's `FourTermEquation.Statement` implies #324 (`github.com/dannyadkins/vibemath`, `notes/erdos-324`, 8 December 2026). A route through a weak form of Bombieri–Lang is in `1337isnot1337/solved-conjectures` (1–2 December 2026). T. Tao described a Bombieri–Lang route on the erdosproblems forum (6 September 2025), citing Bresciani (2025). The problem page notes that the Lander–Parkin–Selfridge conjecture gives the answer.

**Build.** Lean v4.35.0-rc2, Mathlib `065356127b1d`: `lake exe cache get && lake build`. `OAI/PATCHES.md` lists the changes to the openai/math files for this toolchain; `OAI/SHA256SUMS` lists the files.

**License.** Apache-2.0. The files under `OAI/` are from openai/math, Apache-2.0 (`OAI/LICENSE`).

AI systems (Codex, OpenAI; Claude, Anthropic) wrote the Lean proof in a research process run by CRX. No human mathematician has yet checked it. Max Guillabert (CRX), 12 December 2026.
