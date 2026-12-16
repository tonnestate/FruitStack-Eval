# PNP-001 — research and Lean formalisations, snapshot 2026-12-16

This folder supplements the earlier snapshots on this branch. The last research-graph export,
`../PNP-001-2026-12-13/research-graph-export/`, covers proofbook seq 23263. This folder adds:

- the consolidated, kernel-checked Lean package of the whole programme;
- the computational checks (Rust) produced between 2026-12-13 and 2026-12-16.

Earlier snapshots are unchanged.

## Publications

| What | Where |
|---|---|
| Manuscript (CORE_PREPRINT_V2a) | Zenodo record 25061304 — https://zenodo.org/records/25061304 |
| MathDB contribution (Exposition) | https://mathdb.com/p/oe7ef3d4caec/p-versus-np-problem |
| Lean package (this folder) | `lean/` |

## Mathematical status (exact; nothing here proves P = NP or P ≠ NP)

- **H (= MI-21′, Section 6.2 of the manuscript): OPEN.** By Prop 6.4, H ⇔ P = NP ⇔ PMLMP ∈ P ⇔ BPRM ∈ FP.
  This equivalence is a reformulation, not a resolution.
- **Chain (★) ⇒ H_A ⇒ H: established.** (★) is the evaluator bound of V28 Thm 9.2 and is open.
  Strictness of the chain is not established.
- **Fibre route (Satz F), 2026-12-16:**
  - compact constructive fibre representation: proved;
  - affine guards and right-hand sides: Lean-certified (`FibreCL.*`);
  - polynomial fibre check and reconstruction: proved;
  - **polynomial fibre selection: OPEN**;
  - alternative descent: OPEN, not refuted.
- **Final Lean theorem: `T369X.total_work`** (`lean/T369_MI21.lean`), total work ≤ n₀·W + E. It is
  unconditional over its premises `hstep` (every productive round strictly lowers n) and `hw`
  (per-round budget W). That these premises hold with polynomial W and E on every reachable residual
  is exactly H. It is not discharged.
- **Computational results** (`checks/`) are empirical evidence for the instances run, never proofs.
  For example, `checks/t316/stall_replay_2026-12-16/RESULTS.tsv` lists 12 factorsel stall residuals.
  Each was solved by the P10/P12 evaluators with a witness verified against the CNF.

## Structure

| Path | Content |
|---|---|
| `lean/` | 273 Lean files that build, plus `lean/not_building/` (2 files that do not build, excluded from all claims). README, pins, `build_all.sh`, `audit/` |
| `lean/audit/` | `T369_axioms.out` (kernel `#print axioms`), `STATIC_AXIOM_AUDIT.tsv`, earlier audits `LEAN-RESULT-T*.md`, `Diagonal183.axioms.out` |
| `checks/t316/` | Rust crate: factorsel, andpiv replay, T316–T363 checks; `stall_replay_2026-12-16/` |
| `checks/symbolic_drift_kernel/`, `checks/unified-transport/`, `checks/normalform_blocks/`, `checks/drift_reconstruction/` | Rust checks and their Lean companions (also included in `lean/checks/`) |

## Lean: toolchain, dependencies, verification

- Toolchain `leanprover/lean4:v4.35.0` (`lean/lean-toolchain`).
- Mathlib rev `56a005855ea17e0b0958f73ec801ae140b0a1679` (tag `v4.35.0`). Transitive pins are in
  `lean/lake-manifest.json`.
- Result on 2026-12-16: **273/273 files OK**, 0 `sorry` warnings, 0 `axiom` declarations.
  `native_decide` is used only in `T294_ProductLiftCertificates.lean`. The headline theorems depend
  only on `propext`, `Classical.choice` and `Quot.sound`.

```bash
# run from the root of a FruitStack-Eval checkout
git clone https://github.com/leanprover-community/mathlib4 mathlib && cd mathlib
git checkout 56a005855ea17e0b0958f73ec801ae140b0a1679 && lake exe cache get && lake build && cd ..
cd results/PNP-001-2026-12-16/lean
LEAN=$(which lean) MATHLIB_LIB=$(ls -d ../../../mathlib/.lake/build/lib/lean ../../../mathlib/.lake/packages/*/.lake/build/lib/lean | tr '\n' ':' | sed 's/:$//') ./build_all.sh 3
cat _results.txt
```

The `MATHLIB_LIB` paths are relative to the `lean/` folder. Adjust them if `mathlib` lives elsewhere.

Rust checks: `cd checks/t316 && cargo build --release`. The crate depends on the RustedDuck GF(2)
library by pinned git revision, as stated in `Cargo.toml`; that library is not part of this archive.
