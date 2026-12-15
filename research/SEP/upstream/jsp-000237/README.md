# Exact Optimization of Congruence-Class Unions

**Yoshiharu Onishi — version 1.2, September 11, 2026**
Contact: daxiyo15@icloud.com

This repository accompanies *Exact Optimization of Congruence-Class Unions: Fixed-parameter algorithms and a Lean verification*. Given positive integer moduli, it studies the largest density covered by choosing one residue class for each modulus, equivalently the smallest uncovered density. Repeated moduli are allowed.

- [Read the paper](paper/erdos278-paper.pdf).
- [LaTeX source](paper/main.tex).
- [Formalization scope and theorem map](FORMALIZATION.md).
- [日本語の案内](README.ja.md).

The paper gives a deterministic \(2^{O(r^2)}\operatorname{poly}(B)\) exact algorithm and a mixed-integer model with \(r^2-1\) integer or binary variables. The remaining continuous variables and constraints may be exponential in \(r\). Here \(r\) is the number of moduli and \(B\) is their binary input length.

Version 1.2 sharpens the dependence on the number \(m\) of pairs with GCD greater than one to \(2^{O(m)}\operatorname{poly}(B)\). The solver now optimizes each interaction component separately and combines the uncovered densities and residue witnesses. Lean verifies the supporting bounds of \(2^m\) states, \(d2^{2m}\) candidate transitions, and \(2^{3m}\) graph/subset pairs, together with the isolated-vertex factorization and lifting of optima. These are cardinality and correctness theorems; the complete machine bit-cost analysis remains a paper proof.

The Lean development verifies the density interpretation, graph formula, model correspondence, and existence of optimal residues. Version 1.1 also verifies the mathematical dynamic-program recurrence, exact realizable states, reconstruction of integer witnesses, equality with maximum natural density, and bounds on coordinates, states, and candidate transitions. The Python implementation, GCD preprocessing, and machine bit-complexity analysis remain outside Lean. This is an algorithmic treatment of the question associated with Erdős Problem 278. The release does not represent a third-party certification of novelty or acceptance as a resolution of the problem.

The new entry point is [verified_dp_maximum_density](Erdos278/PrimeDP.lean). It applies to every nonempty positive input, including repeated moduli and modulus one. The general radix theorem also accepts any finite family of pairwise coprime bases with a proved representation of the moduli. The unconditional specialization uses prime factors to establish that such a representation exists; it does not assert that prime factorization is fast. Lean verifies a mathematical finite-set DP specification, not an extracted executable or a refinement proof of scripts/solve.py.

## Run the exact solver

Python 3.10 or later is sufficient; no additional packages are required.

    python scripts/solve.py 2 6 10

The JSON result includes a maximum density of 11/15, a minimum uncovered density of 4/15, and attaining residues. Different optimal residue tuples can have the same density. Residues correspond to the input order, and graph vertex indices start at zero.

The solver uses arbitrary-precision integers and rational numbers. Its cost is exponential in the number of moduli. Large moduli with few interactions can be easier than small moduli with many interacting pairs.

The JSON includes component vertex indices, exact component densities, and graph counts. The total `attainable_graphs` is the product of the component counts; the solver does not enumerate this Cartesian product. Isolated moduli are handled directly. For example, 24 independent two-vertex components can have \(2^{24}\) global graphs while requiring only two local graphs per component.

## Reproduce the Lean verification

Install Git, [elan](https://github.com/leanprover/elan), and Python 3.10 or later. Run these commands from the repository root:

    lake exe cache get
    python scripts/verify.py

The lean-toolchain file selects Lean 4.33.0-rc1. The checked-in lake-manifest.json pins mathlib and its dependencies. Do not run <code>lake update</code> if you want to reproduce this release's environment.

The checker:

1. Confirms that dependency revisions match the manifest and that tracked dependency files are clean.
2. Builds all 26 Lean modules.
3. Generates Audit.lean and checks the transitive axioms of all 165 theorem declarations.
4. Runs the independent standard-library exhaustive checker and the new component-solver checks.
5. Records a fresh PASS or FAIL and source hashes in verification/report.json.

The allowed transitive axioms are <code>propext</code>, <code>Classical.choice</code>, and <code>Quot.sound</code>. Proof sources contain no <code>sorry</code>, <code>admit</code>, custom <code>axiom</code>, or <code>native_decide</code>.

## Additional computational checks

The release includes an independently generated 63-input SMT/reference record. Compare the public dynamic-program solver with it and freshly enumerate all residue graphs on the 60 small inputs:

    python scripts/partial_coding_novelty_check.py

This requires no solver installation. It checks all 370,432 normalized residue tuples for those 60 inputs and recovers optimal witnesses for all 63.

The component solver is also checked against direct period bitsets on 542 inputs and 80,270 normalized residue tuples, including repeated moduli and input permutations. Additional checks use 64 isolated prime moduli and 24 independent two-vertex components. These checks run with `verify.py`, or separately:

    python scripts/sparse_dp_check.py

To regenerate the Z3 reference, optionally install the pinned package into the local tools folder:

    python -m pip install --target .tools/z3 z3-solver==5.1.0.0
    python scripts/independent_audit.py
    python scripts/partial_coding_novelty_check.py

That checker compares original residue congruences, CRT computations, direct period counts where feasible, and the mixed-integer constraints. It also detects four intentionally broken model variants. Z3 is not used by the Lean proof or the command-line solver.

Finite checks provide implementation evidence, not general mathematical proofs. Their scope and counts are recorded in the JSON files under verification/.

## Build the paper

The paper has no external figures or BibTeX dependency. With a standard LaTeX installation:

    cd paper
    pdflatex main.tex
    pdflatex main.tex

Alternatively run <code>tectonic main.tex</code>. The distributed PDF was built with Tectonic 0.17.0. Author and date macros are in paper/metadata.tex. TeX compilation can need an initial package download.

## Evidence

| File | Contents |
|---|---|
| verification/report.json | Lean version, theorem count, dependency status, proof-source hashes |
| verification/build.log | Lake build output |
| verification/axioms.log | Transitive axioms of all audited theorems |
| verification/exhaustive_audit.json | 162 small distinct-modulus instances and structural checks |
| verification/independent_audit.json | Independent 63-input SMT/CRT/direct-count comparison and mutations |
| verification/partial_coding_novelty_check.json | Public DP solver comparison, including solver and reference hashes |
| verification/sparse_dp_check.json | Direct period checks of component optimization and large sparse families |
| verification/release_check.json | Checks performed on the assembled release |
| MANIFEST.sha256 | SHA-256 of the distributed files |

MANIFEST.sha256 identifies the distributed snapshot. Running verification updates generated logs and timestamps, so some file hashes will then differ.

## Attribution

The paper identifies the CRT and graph ingredients, O'Bryant's compression quantity, Jacobs–Longo's partial-coding representation, Kobayashi–Lin's disjointness ILP, and Harrington et al.'s period-expanded maximum-density ILP. It does not claim these ingredients as new.

OpenAI's GPT-5.6 Sol and GPT-6 Astra were used for mathematical exploration, drafting, Lean development, computation, and literature searches. This assistance is disclosed in the paper.

## License and citation

- Lean sources, Python scripts, and build configuration: [MIT License](LICENSE).
- Paper, prose documentation, and recorded results: [CC BY 4.0](LICENSE-paper.txt).

These licenses do not replace those of Lean, mathlib, Z3, or other dependencies, which are not included in this source archive. Citation metadata is provided in CITATION.cff.
