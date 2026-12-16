# PNP-001 — Lean certificates (consolidated 2026-12-16)

Kernel-checked partial results of the PNP-001 programme (Positive Exact-One / 1-in-3-SAT,
affine-product residuals over F₂). **This package does not prove P = NP or P ≠ NP.** It
certifies the components of the conditional route described in the manuscript
(Zenodo 25061304, CORE_PREPRINT_V2a); the central hypothesis H (= MI-21′, Section 6.2) is
**not** formalised as proved anywhere in this tree.

## Pins

| Item | Value |
|---|---|
| Toolchain | `leanprover/lean4:v4.35.0` (`lean-toolchain`) |
| Mathlib | rev `56a005855ea17e0b0958f73ec801ae140b0a1679` (tag `v4.35.0`) |
| Transitive deps | `lake-manifest.json` (plausible, LeanSearchClient, importGraph, proofwidgets, aesop, Qq, batteries, Cli) |

## Build

Each file is checked standalone against a prebuilt Mathlib; seven files import sibling modules
(T279, T281, T283, T287, T294, T296, QuantumMorpher), which `build_all.sh` compiles first.

```bash
# 1. Prebuilt Mathlib at the pinned rev
git clone https://github.com/leanprover-community/mathlib4 mathlib && cd mathlib
git checkout 56a005855ea17e0b0958f73ec801ae140b0a1679 && lake exe cache get && lake build && cd ..
# 2. Check every file (3 parallel jobs)
LEAN=$(elan which lean 2>/dev/null || which lean) \
MATHLIB_LIB=$(ls -d mathlib/.lake/build/lib/lean mathlib/.lake/packages/*/.lake/build/lib/lean | tr '\n' ':' | sed 's/:$//') \
  ./build_all.sh 3
cat _results.txt   # OK/FAIL per file; logs in _logs/
```

## Build result (2026-12-16, Lean 4.35.0, this tree)

- **273 / 273 files OK**, 0 `declaration uses 'sorry'` warnings, 0 `axiom` declarations.
- `native_decide`: only in `T294_ProductLiftCertificates.lean` (relies on the compiler, `Lean.ofReduceBool`).
- Two files from the corpus do not build and are kept, unclaimed, under `not_building/`:
  `T289_SpanCompensation.lean` (contains `sorry`, plus errors) and `T363_Nullity.lean`
  (Mathlib API drift: `coe_piFinset`). They are excluded from the build and from every claim.
- Audits: `audit/STATIC_AXIOM_AUDIT.tsv` (textual scan; every `sorry`/`admit` hit outside
  `not_building/` is inside a comment), `audit/T369_axioms.out` (kernel `#print axioms`),
  `audit/LEAN-RESULT-T*.md` and `audit/Diagonal183.axioms.out` (earlier audits).

## Strongest certified statements and remaining hypothesis

All of the following depend only on `propext`, `Classical.choice`, `Quot.sound` (`audit/T369_axioms.out`):

| Theorem | File | Content |
|---|---|---|
| `T369.solvable_iff_rainbow_circuit` | `T369_Certification.lean` | residual solvable ⇔ rainbow circuit exists |
| `T369.bord_rank_eq_iff`, `T369.TJ_bord_iff` | `T369_Certification.lean` | bordered-rank membership test |
| `T369.exchange_le` | `T369_Certification.lean` | exchange bound |
| `T369X.cycle_of_span`, `rounds_le`, `amortised_work`, `total_work` | `T369_MI21.lean` | round count ≤ n₀; total work ≤ n₀·W + E |
| `FibreCL.equal_parts_affine` | `PNP_FibreConditionalLinear.lean` | (w+α)(w+β) = (1+α+β)(w+α) over F₂ |

**Final theorem:** `T369X.total_work`. It is unconditional arithmetic over its premises
`hstep` (every productive round strictly lowers n) and `hw` (per-round budget W), with endgame cost E.
**Remaining hypothesis (open, not formalised as proved):** H = MI-21′, i.e. that on every reachable,
satisfiable, non-terminal residual some certified portfolio rule returns a witness, a proper
dimension-lowering reduction, or a sibling commitment within polynomial time (equivalently:
polynomial fibre selection / an affine exchange map with certified transport), so that `hstep`, `hw`
hold with W, E polynomial. By Prop 6.4 of the manuscript, H is equivalent to P = NP; proving H is
therefore the open problem itself.

## Layout

- `*.lean`, `consolidation/` — main certificates; `formal/`, `checks/` — certificates from formal
  lanes and computational checks; `supplement/V27`, `supplement/V28` — manuscript supplements.
- Duplicate files (identical git blob) were included once.
