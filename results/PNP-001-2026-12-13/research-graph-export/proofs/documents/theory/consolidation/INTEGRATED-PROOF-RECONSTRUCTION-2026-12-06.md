# PNP-001 — Integrated reconstruction of the constructive proof from the theorem corpus

Date: 2026-12-06. This note evaluates the mathematics: it assembles established results into one procedure and checks every implication. It does not take the history of earlier verdicts as evidence. It is an evaluation note, not a paper. The Markdown manuscript remains the only paper.

Status labels:
- **PROVED-L**: Lean, no `sorry`, standard axioms only.
- **PROVED-P**: paper proof, checked here step by step.
- **COND**: proved under a named hypothesis.
- **EXT**: external result, not re-proved.
- **OPEN**: neither proved nor refuted in the corpus.

## 0. Source classes (kept separate)

| Class | Sources | Treatment |
|---|---|---|
| Author (Björn Tonn) | manuscripts V5–V26 (`manuscript/`, `manuscript/owner-uploads-2026-12-05/`, `manuscript/recovered-from-branch/`) | theorems used with their stated hypotheses; status remarks are not used as evidence |
| Machine-checked | Lean files under `lean/` | valid independent of author |
| AI-generated research notes | `theory/T*.md`, `theory/consolidation/*` (Claude/Codex) | used only where the proof is reproduced here or in Lean |
| AI text pasted into conversations | owner messages with ChatGPT citation artefacts (e.g. `utm_source=chatgpt.com`, favicon lines; literature review 2026-12-06; dependency analysis 2026-12-05) | not used as premises |

## 1. Target

**(T\*)** There are a fixed deterministic procedure R and constants C, k such that every satisfiable Positive Exact-One instance F of bit length N satisfies two things:
- F(R(F)) = 1;
- T_R(F) ≤ C·N^k.

T_R counts everything: construction, selection, unsuccessful attempts, intermediate representations, witness lifting and verification. By the author's Prop. 2.1 (V26), (T\*) is equivalent to P = NP.

## 2. Established implications used

All theorem numbers refer to V26 (`15aea6dd-PNP-001_V26_Paper_EN.pdf`, 2 Dec 2026) unless stated otherwise.

| Id | Result | Hypothesis → conclusion | Cost | Status |
|---|---|---|---|---|
| E1 | Prop 3.0, Lemma 3.1 (normalisation, occupancy quotient) | any F → equivalent normalised, compressed F′ | poly(N); witnesses lift back in poly(N) | PROVED-P (author) |
| E2 | Thm 5.1 (exact defect elimination) | F′ → one of three outcomes: (a) reject, (b) no defect left, so x₀ is a witness, (c) residual (5.2): ∃u ∈ C with u_j ≠ β_j, where x = x₀ + Gz, L ∈ F₂^{2m×d} and ρ = rank L | poly(N); the solution set is preserved exactly | PROVED-P (author; reproduced: codim ≤ 2 is hereditary, each step removes a defect or a dimension) |
| E3 | Thm 6.3 (combined evaluator) | residual → exact decision | O\*(min{φ^ρ, 2^{2m−ρ}, 2^h}), poly space | PROVED-P (author; the branching component is EXT, Arvind–Guruswami) |
| E4 | Lemma 6.5a | satisfiable residual → M ≥ 2^{max(0, ρ−h)} | — | PROVED-P (reproduced: impose one vanishing factor per selected product) |
| E5 | Thm 3.3, Cor 3.3a | n = 2r → witness and exact count | poly | PROVED-P (author) |
| E6 | Prop 3.4, Prop 3.5 | each variable occurs ≤ 2 times, or component-parity class → decision and witness via matching | poly | PROVED-P (author; matching EXT, Edmonds) |
| E7 | Prop 7.2 | a supplied decomposition of width w → decision | 2^{O(w)}·poly | PROVED-P (author) |
| E8 | T363 §16.3 (free commitment) | a state with S = aff(Sol) → every single commitment preserves satisfiability | — | PROVED-P (AI note, reproduced: a hull-exact S leaves no implied option of a codim-2 defect) |
| E9 | T363 §23.2 (affine barrier) | an operator that derives only implied consequences stops at aff(Sol) | — | PROVED-L (`T363S.affine_barrier`) |
| E10 | Prop 8.1 = V17 Thm 11.5 (resource certificate) | w_i + Ψ_{i+1} − Ψ_i ≤ Q(u_i − u_{i+1}) → total work ≤ Q·p + B | — | PROVED-L (`C_V17_Thm115_Equiv.lean`, `telescope_bound`) |
| E11 | Converse of E10 | every run satisfies E10 with Ψ := remaining work | — | PROVED-L (`premise_of_any_run`) |
| E12 | T141 | ∃x ∀i q_i(x,y) = 0 ⇔ U(y)V(y) = 0, and x\*(y) = U(y) | the identity carries no cost | PROVED (Lean, compiled) |
| E13 | V25/V26 Prop 8.2 | P = NP ⇔ class 𝒞 of (5.2) in P ⇔ Positive Exact-One in P | — | PROVED-P (author) |

## 3. Assembly: one fixed deterministic procedure

**Procedure R\*** (inputs: F of bit length N).
1. Apply E1 to get F′. Apply E2. If the outcome is reject, F is UNSAT. If no defect is left, go to step 5.
2. **Class dispatch.** Test the decidable predicates of E5 and E6 (n = 2r; occurrence ≤ 2; component-parity form). If one holds, solve with that theorem and go to step 5.
3. **Commit with exact branch decision.** Take the first residual defect j and its partition {u_j ≠ a} ∪̇ {u_j = a, v_j ≠ b} (the proof of E3). Both parts are affine restrictions.
   - Restrict to the first part and run E2 on it.
   - If E2 does not already decide, decide that branch exactly with E3.
   - If it is satisfiable, keep it. Otherwise keep the second part, which must then be satisfiable because the parent is.
4. Repeat steps 1–3 on the kept branch. Each commit lowers the affine dimension by at least 1, so there are at most n ≤ N commits.
5. **Lift and verify.** Read off the witness x = x₀ + Gz, undo E1, and check F(x) = 1.

**Theorem I (assembled; PROVED-P from E1–E6).** R\* is a fixed deterministic procedure. For every satisfiable F it returns x with F(x) = 1. Its running time satisfies

  T_{R\*}(F) ≤ poly(N) · (1 + Σ_{s ∈ Stall(F)} 2^{κ(s)}),  with κ(s) := min{ρ_s·log₂φ, 2m_s − ρ_s, h_s}.

Here Stall(F) is the set of at most N branch states at which E3 is invoked, with their residual parameters.

*Proof.*
- **Correctness.** E1 and E2 preserve the solution set. The two branches partition the parent, so exactly the satisfiable branch is kept, and E3 is exact. After at most n commits no defect remains, and E2 outcome (b) yields x₀.
- **Cost.**
  - E1, E2 and dispatch are poly(N) per state, over ≤ N states.
  - Each E3 call costs O\*(2^{κ(s)}). There is no backtracking beyond one E3 call per commit: an unsuccessful attempt is exactly that one call.
  - Lifting is poly(N).

**Corollary I.1.** If κ(s) = O(log N) at every stall reached on input F, then T_{R\*}(F) is polynomial. This holds unconditionally on the classes of E5 and E6, which are dispatched before any stall.

**Corollary I.2 (bounded-width route).** If a decomposition of width w = O(log N) is computable in poly(N), then E7 can replace E3 at a stall, with the same conclusion.

## 4. Where every cost is paid

| Cost | Where it arises | Paid by | Bound |
|---|---|---|---|
| Construction / normalisation | E1, E2 | Thm 5.1 iteration count ≤ #defects + dim | poly(N) |
| Selection | which defect to commit, which branch to keep | fixed rule (first defect); the branch is chosen by an exact decision | poly(N) + the E3 call |
| Unsuccessful attempts | an UNSAT first branch | exactly one E3 call per commit, at most N calls | Σ_s 2^{κ(s)} |
| Intermediate representations | affine parametrisation (x₀, G), defect matrix L, phase basis | stored explicitly, polynomial size; E3 uses poly space | poly(N) space |
| Witness lifting | z → x, undoing occupancy compression | linear algebra, E1 | poly(N) |
| Verification | F(x) | direct | O(N) |

The only term that is not polynomial without a further hypothesis is Σ_s 2^{κ(s)}.

## 5. Can the corpus bound κ? Each candidate implication checked

| Candidate | What it gives | Does it imply κ(s) = O(log N) for all satisfiable F? |
|---|---|---|
| E4 (Lemma 6.5a) | a satisfiable residual has M ≥ 2^{ρ−h} solutions | No. It bounds the solution count from below, not κ from above. Combined with E3 it gives only M/2^ρ ≥ 2^{−min(ρ,h)}, so a deterministic search is still charged 2^{min(ρ,h)}. |
| E8 (free commitment) | at a hull-exact stall the first branch is always satisfiable, so the E3 call could be skipped | Only if hull-exactness could be certified cheaply. Deciding dim aff(Sol) is coNP-complete (selector family F_H, `COUNTERWITNESS-REGISTER` §F; classical reduction #Sol(F_H) = 1 + #Sol(H)). Hull-exactness is also not preserved under commits in general: T363 §23.21 counterexample, PROVED-L `T363_HullCex`. |
| E9 (affine barrier) | no sound implicational operator progresses past aff(Sol) | Negative only: progress at non-hull-exact stalls needs a branch decision, which is exactly step 3. |
| E10/E11 (Thm 11.5) | a valid cost theorem | It needs a potential Ψ bounded independently of the run. E11 shows that such a Ψ is equivalent to a polynomial run bound, so it cannot be obtained from the run itself. No Ψ for step 3 is constructed in the corpus. |
| E12 (T141) | x\*(y) = U(y) | Evaluating U, V level by level is the same branch decision; no cost bound is given. |
| T270/T271, primal–dual blocks | polynomial when supports are small or min(d_P, d_D) = O(log N) | These are class hypotheses; each implies κ small only on its class. The block criterion charges guard evaluation separately, and the guards are the residual (5.2). |
| V9 Thm 9.13–9.16 | polynomial on specific classes | class hypotheses (subsumed by E5 and E6) |
| `not_polyShared` (PROVED-L) | the syntactic DAG implementation is exponential | It refutes only that implementation. R\* does not use it. |
| Prism, cubic-bipartite and selector families | exponential structural parameters | All are covered: prism and matching families by E6 dispatch; selector by the step-3 branch decision. **No input in the corpus is shown to have κ = ω(log N) at a stall of R\*.** |
| T363 stall measurements (ν₀ ≈ 32 at n = 300) | evidence | Evidence on a different parameter (ν₀), finite n. It is not a theorem and is not used. |

**Proposition II (the reduction is tight in strength; PROVED-P from E2, E13 and Theorem I).** Suppose κ(s) = O(log N) at every stall of R\* for every satisfiable F. Then (T\*) holds, and so P = NP. E2 maps every Positive Exact-One instance into class 𝒞 (E13 proof), so the κ-statement constrains the residuals of an NP-complete language.

The converse is not claimed. P = NP need not make R\* itself polynomial, so the κ-statement is **sufficient, not necessary**. It is the hypothesis of this assembly, not a new requirement on the problem.

## 6. Verdict on the integrated mathematics

1. **Proved by assembly (new, every step justified):**
   - Theorem I: one fixed deterministic procedure R\* that is correct on all inputs, with explicit cost accounting for selection, unsuccessful attempts, intermediate representations and lifting.
   - Corollaries I.1 and I.2: polynomial time on every input whose stalls have logarithmic κ, and on all E5/E6 classes. The proof is non-circular: the cost bound follows from E1–E6 without assuming a run-time bound.
2. **Not implied by the corpus:**
   - The universal bound κ(s) = O(log N), or any of the alternative coverage statements in §5, is OPEN.
   - No theorem in the corpus implies it, by author or machine.
   - No input in the corpus refutes it. Earlier negative results refute only specific implementations (`not_polyShared`), specific parameters (affine-cover size, R_min), or purely implicational operators (E9). None refutes R\*.
3. **Conclusion:** the corpus does not, at present, entail (T\*). The exact missing implication is the bound on Σ_s 2^{κ(s)} in Theorem I, equivalently a polynomial-time exact branch decision at the stalls of R\*. By Proposition II this implication has the full strength of P = NP for Positive Exact-One. It is a gap of this assembly, not a necessary condition imposed on all algorithms.

## 7. Reproduce
- Lean:
  - `lean/consolidation/C_V17_Thm115_Equiv.lean` (E10, E11);
  - `lean/T363_HullCex.lean`, `lean/T363_*` (E9, hull-exactness non-preservation);
  - `lean/consolidation/C_T283_NotPolyShared.lean`.
  - Toolchain `/opt/lean/lean-4.35.0-linux`, Mathlib via `/opt/lean-mathlib`.
- Author sources: V26 PDF sha256 prefix 680d9a5008e39a04 (`manuscript/recovered-from-branch/SHA256SUMS`). The text was extracted with `pdftotext -layout`. Theorem lines cited: 5.1 (l. 534), 6.3 (l. 720), 6.5a (l. 863), 7.2 (l. 949), 8.1 (l. 1212), 8.2 (l. 1239).
- No experiments were run for this note.

## 8. Dated correction (2026-12-06, after the owner's review)
- Row E8 in §5 is corrected. Using free commitment does **not** require certifying hull-exactness. Blind commitment followed by witness verification (T363 §16.4) is sound on every input, and it is complete whenever the committed chain is hull-exact.
- The coNP-hardness of deciding dim aff(Sol) therefore does not enter the cost.
- The integrated procedure, with T363 as primary source and the theorems C.1–C.4, is in `T363-V26-INTEGRATION-2026-12-06.md`. That note supersedes §3–§6 of this one where they differ.
