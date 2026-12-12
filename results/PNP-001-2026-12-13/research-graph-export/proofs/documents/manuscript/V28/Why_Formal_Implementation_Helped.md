# Why implementing PNP-001 in Lean and Rust mattered

*Björn Tonn, PNP-001, 6 December 2026. An explanatory note to accompany V28.*

## 1. Short answer

Parts of PNP-001 were implemented in two languages:
- **Lean 4 with Mathlib**, a proof assistant, to verify proofs;
- **Rust** (and small Python scripts) for exhaustive and randomised checks.

These checks did more than confirm the work. They caught wrong statements, made hidden assumptions visible, and showed that some theorems hold in more generality than first stated.

The key capabilities come from what a **proof assistant** offers. They are not unique to Lean: Coq, Isabelle and Agda offer similar ones. They do not exist in a paper proof, and they do not exist in an ordinary programming language either. Section 2 lists them, and section 3 shows what each one achieved in this project.

## 2. What a proof assistant provides that paper does not

| capability | what it does | why paper cannot do it |
|---|---|---|
| **Kernel-checked proofs** | Every inference step is checked by a small trusted kernel. A proof either compiles or it does not. | A reader can overlook a gap; the kernel cannot. |
| **`#print axioms`** | Lists exactly which axioms a theorem depends on. For PNP-001 the list is only the standard `propext`, `Classical.choice` and `Quot.sound`. | On paper there is no mechanical way to prove that no hidden assumption was used. |
| **No `sorry`** | `sorry` marks an unproved step. A file without it has no unproved step. | On paper, "clearly" and "similarly" can hide missing arguments. |
| **`decide`** | Exhaustive evaluation of a finite statement, certified by the kernel. Example: the case analysis on the three values of an Exact-One clause. | A hand case analysis can skip a case. |
| **Termination checking** | Recursive procedures must come with a proof that they stop, for instance via a decreasing measure (`termination_by`). | A paper algorithm can loop without anyone noticing. |
| **Explicit hypotheses as data** | An assumption must be written down as a premise or a structure field. It cannot appear silently halfway through. | Assumptions drift in through phrasing. |
| **Mathlib** | A large verified library of algebra (`ZMod 2`, modules, finite sums, linear algebra). | Each standard fact would otherwise need its own careful re-proof. |

Rust adds a different capability: **speed**. Rust can enumerate every case of a finite instance, or hundreds of thousands of random instances, and compare a clever algorithm against brute force. This is empirical evidence, not proof. It is very good at catching a wrong formula before anyone tries to prove it.

## 3. What this achieved in PNP-001

### 3.1 Theorems became general and certain

- **Shared-direction compensation** (paper Theorem 6.6, `T363_SharedDirection.lean`). Lean proved the criterion for **arbitrary modules over ℤ/2**, with **no independence assumption** on the directions. The informal version had been stated more narrowly. The formal version showed that the narrower hypotheses were not needed.
- The **grouped version** (Theorem 6.7) was proved in the same file. Its parameter $r$ interpolates between one Gaussian elimination and the general NP-complete case.
- **Polar contraction** (`T363_Polar.lean`) is degree-preserving nonlinear elimination. Lean proved it for arbitrary modules and index types.
- Further results now verified in Lean:
  - the product-preservation identity (`T363_AndRank.lean`);
  - the packing law (`T363_Pack.lean`);
  - bounded-rank linearisation H-21 (`T363_H21.lean`);
  - greedy core reduction (`T363_Greedy.lean`);
  - repair and retraction directions (`T363_Repair.lean`, `T363_Retr3.lean`);
  - the selector branch (`T363_SelectorBranch.lean`).

### 3.2 Wrong expectations were refuted, cleanly

- **Hull closure is not preserved by polar contraction** (`T363_HullCex.lean`, paper Proposition 7.6). A concrete three-variable system is hull-closed but not hull-exact. Lean checks the counterexample completely. This ended a line of argument that would otherwise have rested on an unproved assumption.
- **Implied-consequence operators stop at the affine hull** (T363 §23.2, the affine barrier). This is a proved *limit*. It shows which mechanisms cannot close the remaining gap, so no more effort is spent on them.
- **`PolyShared` is not polynomial** (`C_T283_NotPolyShared.lean`). One specific substitution implementation needs at least $8^m$ nodes. Lean fixed precisely what was refuted: that implementation, not the evolutionary architecture as a whole.

### 3.3 The cost theorem was clarified, not inflated

The cost-compensation theorem (V17 Thm 11.5) is a telescoping bound:
$$\sum w_i\le\Psi_0+Q\,u_0.$$
Lean proved it (`telescope_bound`). Lean also proved its **converse** (`premise_of_any_run`): *every* run satisfies the premise if $\Psi$ is chosen as the remaining work. So the theorem is valid, but all of its strength lies in finding a potential $(\Psi,u)$ that is bounded *independently* of the run. This insight came from formalising both directions. It prevents the circular use "the run is polynomial because a potential exists".

### 3.4 The open gap is stated exactly

`PNP_ReconstructionCostBridge.lean` connects universal symbolic reconstruction (T141, explicit lift $a^\*=U$) with the cost theorem. The construction is proved correct and complete with cost $\le C+Q\cdot\mu(F)$ **under one hypothesis**: a measure-lowering certified step always exists outside the terminal class. This hypothesis is a polynomially bounded, measure-decreasing family of certified steps. It is the form of the open step R5\* of the clocked reconstruction route (`theory/consolidation/R5-DEPENDENCY-AUDIT-2026-12-05.md` §4). It is not H-21, which is proved in Lean (`T363_H21.lean`). It is a premise of this one constructive route, not a requirement for every proof of the open question.

Lean forces this hypothesis to appear as an explicit structure (`MIHyp`). It cannot be smuggled into the proof. The result is a precise statement: *everything composes, and exactly this one premise is missing for this route.*

### 3.5 Fast checks caught errors early

Rust and Python checks compared each algorithm against brute force:

| check | instances | result |
|---|---|---|
| mixed reconstruction (Thm 6.10) | 200 000 random | 128 454 feasible, every lifted witness valid |
| twin-family count $M=(5^q+1)/2$ (Prop 9.8) | all cases, $q\le5$ | formula confirmed |
| polynomial-space port fixing (Thm 6.14) | 3 000 random | 0 disagreements |
| shared-direction attainable set (Thm 6.6) | 4 000 random | 0 disagreements |
| plane compensation (Lemma 6.12) | 2 000 random | 0 disagreements |

The checker itself had two bugs before the final run, a double-counted offset and a wrong difference vector. Comparison against brute force exposed both. This is the practical value: a wrong formula fails in seconds, before a proof is attempted.

## 4. What the implementation does *not* do

Honest limits matter as much as the gains.

1. **Lean checks the formal statement, not the paper sentence.** Whether a Lean theorem says the same as the paper must still be checked by reading both side by side.
2. **Not everything is formalised.** The Landau cost bounds of the paper are paper proofs, and so are several results added on 6 December 2026: Lemma 6.12, Theorems 6.13–6.14, Corollary 6.15, Proposition 8.8. The bridge file counts costs only abstractly.

   Two errors found that day lay exactly in unformalised parts:
   - the converse of Theorem 6.3;
   - a Fourier accumulator bound.

   This is an argument for formalising more.
3. **Rust and Python checks are evidence, not proof.** They test finitely many or randomly chosen instances.
4. **Formalisation does not settle the open question.** The open step R5\* of this route is neither proved nor refuted. It implies P = NP. It is not shown to be necessary for other proof strategies. Lean only makes its exact position visible.

## 5. Summary

The proof assistant turned the PNP-001 constructions from persuasive text into checked objects:
- results that hold, with every assumption listed;
- counterexamples that close dead ends for good;
- a cost theorem whose real content is now known;
- a single, explicitly stated open premise instead of a vague gap.

The fast implementations caught wrong formulas before they reached a proof. Together, they are the reason the V28 paper can separate what is **proved** from what is **open**.
