# PNP-001 — Final constructive integration: V26 + T363 + compensation theorems

Date: 2026-12-06.
- V26 is preserved unchanged as the foundation. T363 is its constructive extension.
- No experiments were run. No research programme is opened.
- Every decisive step below carries a derivation and a source.
- Statements are labelled PROVED-L (Lean, standard axioms, no `sorry`), PROVED-P (paper derivation given or checked here), COND, EXT or OPEN.

**Result in one sentence.**
- The integration proves a correct constructive procedure that is polynomial on a strictly larger class than any single mechanism covers.
- It refutes my earlier selector objection and confirms all six of the owner's distinctions.
- It does **not** yield a polynomial bound for every satisfiable input. §5 shows, route by route, the exact derivation step that does not follow from the established theorems. None of these steps is declared impossible.

---

## 1. The six distinctions, checked mathematically

**1.1 Hull-closed vs hull-exact. CONFIRMED.**
- Hull-closed means: Cl fixpoint, Q₀ = 0. It is computable in poly time (T363 §16.1).
- Hull-exact means: S = aff(Sol).
- Hull-exact ⇒ hull-closed, because every affine member of Q|_S vanishes on Sol and is therefore implied on aff(Sol) = S.
- The converse fails. The selector family F_H at s free is hull-closed but has hull gap Ω(N) (COUNTERWITNESS-REGISTER §F, COND w.h.p.). §1.2 gives an elementary hull-closed, non-hull-exact example.

**1.2 Affine inference vs equisatisfiable nonlinear contraction. CONFIRMED (PROVED-L).**
- §16.2 (`T363S.affine_barrier`) concerns operators whose output is an affine equation implied on aff(Sol).
- A polar contraction (§23.19 (D), `contract`) is a solution bijection x = y + q⋆(y)·d between differently coordinatised systems. It is not an inference rule and is not covered by §16.2.
- It closes hull gaps that affine inference cannot. In `T363_HullCex`, S = F₂³ is hull-closed (no affine member, `no_affine_member`). After the pivot p := uv, the equation v = 0 holds on all solutions (`new_affine`).
- Mapped back through the bijection, v = 0 is an equation valid on Sol and not on S. It is a hull-gap equation of the original state, closed by contraction.
- So the affine barrier is **not** a barrier for the architecture.

**1.3 Blind commitment vs certified retraction. CONFIRMED.**
- A certified retraction (§18.2, `retract_safe`, `retract_commit`; §20.2 `split_commit`) is equisatisfiable by proof, so an UNSAT derived after certified steps only is sound.
- A blind commitment is equisatisfiable at hull-exact states (§16.3, `free_commit`). Elsewhere it is only sound together with witness verification (§16.4).
- My earlier statement that the procedure must *recognise* hull-exactness was wrong: verification certifies after the fact. This is corrected in `INTEGRATED-PROOF-RECONSTRUCTION` §8.

**1.4 Explicit enumeration vs symbolic compensation. CONFIRMED.**
- §21.2 (`T363Q.sub_char`, `coset_sum`): 2^m → 2^h → |Q/Q₀| is exact, with no enumeration of the 2^m terms.
- T270: Z = fᵀg = (Hf)ᵀ(H^{−ᵀ}g).
- F_m = ∧(x_i ∨ y_i): cut rank 2^m, but the count 3^m takes O(m²) bit operations (`C_T065.B35_*`).
- Exponential representation cost does not transfer to computation cost (STRUCTURAL-NOT-NECESSITY rows 3, 4, 10, 18).

**1.5 Proof-degree lower bounds vs computational work. CONFIRMED.**
- Lemma Ü (`REFUTER-LEMMA-U`) states only this: UNSAT outputs of a fixed list of components without CSPLIT are PC_F₂ refutations of degree ≤ 6 + 2ν₀.
- It says nothing about runs that output a witness, nothing about CSPLIT, and nothing about compositions with operators outside that list.
- A degree lower bound for H therefore bounds only that sub-list on refuting H. It is not a lower bound for the architecture's running time on a satisfiable input.

**1.6 Exact solution-space representation vs witness extraction. CONFIRMED.**
- Several families have an exponential exact representation but a polynomial witness:
  - R_min = |Col₃|/3, with prism R_min ≥ 2^{n/2};
  - the cubic-bipartite family, L_min ≥ (4/3·2^{−2/g})^n (COND, EXT);
  - H_G with DNNF 2^{Ω(n)} (EXT).
- Each has a polynomial witness: by matching (V26 Prop 3.4), by retraction to z = 0 (`T363_DnnfFamily`), or by the trivial witness.

## 2. The selector objection is withdrawn (PROVED-L)

The claim under test was: a satisfiable F_H can force the run into the hard branch s = 1 ∧ H.

**Lemma S (new; PROVED-L `lean/T363_SelectorBranch.lean`, `SelB.branch0_point`, `step_t`, `step_zv`, `step_u`, `step_xy`).** On every gadget, the branch s = 0 has exactly one solution, (x, y, z, t, u, v) = (0, 0, 0, 1, 1, 0). It is fixed by four unit-propagation steps:
- E(s,t,0) ⇒ t = 1;
- E(z,t,v) ⇒ z = v = 0;
- E(u,v,0) ⇒ u = 1;
- E(x,y,u) ⇒ x = y = 0.

**Consequence (PROVED-P).**
- s is shared across all gadgets, and x, y, z are the variables of H. So Cl(S ∧ {s = 0}) is a single point for every H, and V26 Thm 5.1 propagation alone gets there.
- FORCE2 (§17) runs Cl on the option-literal branches, and {s = 0} is the branch of option t = 1 in E(s, t, 0). Its closure is a point; verifying the point gives a witness.
- Hence the architecture constructs the witness of F_H in poly(N) whatever the commitment order. The hard branch is never entered.
- My earlier conditional argument was therefore an artefact of one fixed rule. It is withdrawn and not recorded as an impossibility.

## 3. The integrated procedure 𝒜 (all components established)

𝒜 is not tied to one selection rule. It is the closure of the following equisatisfiable or verified moves. Each move has polynomial cost, and each comes with explicit witness lifting:

| Move | Effect | Source |
|---|---|---|
| M1 Cl | adds implied affine equations; n ↓ | V26 Thm 5.1, T363 §16.1 |
| M2 XOR/Gauss | eliminates them | §23.21 |
| M3 complete pivot search + polar/AND contraction | solution bijection; n ↓ 1, h ↓ ≥ 1; product form kept; can close hull gaps (§1.2) | §23.19 (D), §23.20 (1), (4); Lean |
| M4 FORCE2 / branch closure | a Cl-refuted literal branch forces the opposite literal; a branch closing to a verified point gives a witness | §17, Thm 17.1; Lemma S |
| M5 certified retraction, case-split retraction | equisatisfiable commit; degree-preserving elimination | §18.2–18.3, §20.2; Lean |
| M6 free commitment + verification | always sound; complete on hull-exact chains | §16.3–16.4; Lean |
| M7 leaf evaluators | V26 Thm 3.3, Prop 3.4, 3.5; Thm 6.3; 3^{ν₀} | V26; §21.9 |
| M8 exact branch decision | decide one branch with M7 when everything else stalls | V26 Thm 6.3 partition |

**Theorem F.1 (correctness; PROVED-P).**
- Every move preserves satisfiability or outputs only verified witnesses.
- Witnesses are lifted back through contractions (`contract_witness`, O(n·N)), retractions (identity) and normalisation (V26 Lemma 3.1).
- So 𝒜 returns a witness iff F is satisfiable.

**Theorem F.2 (cost; PROVED-P from Thm 11.5 with u = n, Ψ = 0, `telescope_bound`).**
- Every productive move among M1–M6 lowers n by ≥ 1.
- There are ≤ n of them, each poly(N). The reduction part costs O(N^{c+4}).
- The total is O(N^{c+4}) + Σ_{M8 calls} min{2^κ, 3^{ν₀}}·poly(N), where κ and ν₀ are measured after all reductions.

**Theorem F.3 (polynomial classes; PROVED).** 𝒜 is polynomial on the union of the following classes:
- V26 extremal rank, occurrence ≤ 2, component parity;
- hull-exact chains;
- inputs reduced to a leaf by M1–M5, which includes H_G (§23.22) and F_H for **every** H (Lemma S);
- inputs whose M8 residuals have ν₀ or κ = O(log N);
- every family in the counter-witness register.

**Interaction is essential (the compensation the owner asked for), shown on two families:**

| Family | Which mechanism fails | Which one compensates |
|---|---|---|
| H_G (§23.22) | blocked for M3: no degree-preserving pivot through degree-≥3 vertices; h = \|E\| large, so the 2^h term is useless | M5 retraction z_v := 0 (`clear_keeps`) |
| F_H | affine inference (M1) leaves hull gap Ω(N); blind commit order arbitrary | M4 (Lemma S) |

So "blocked" or "large h" in one mechanism is not a limitation of 𝒜.

## 4. What remains to close the universal statement

To conclude (T\*) from Theorem F.2, it would suffice that every state where 𝒜 reaches M8 already has a polynomial move among M1–M6 or M7. This is the Coverage condition of T363 §23.17; it is not a new requirement.

I tried to derive Coverage from the established results along every route present in the corpus. For each route, the table names the derivation step that does **not** follow. None is shown to be false.

## 5. Derivation attempts (route by route)

**Route A — hull gap at a blocked state.**
- *Derivation.* Let X be blocked under M1–M5 and not hull-exact. Then there is an affine ℓ, constant on Sol and non-constant on S (definition of hull gap). By Thm 17.2 (`uv_forces` + `affine_barrier`), any literal forced by M4 lies in this gap.
- *Missing step:* that some gap equation is exposed by Cl on a branch of bounded depth k. With bounded k, (2m)^k·poly Cl calls would suffice, an extension of M4 to depth k.
- No theorem in V26 or T363 bounds the branch depth needed to expose a gap equation. Thm 17.2 says where gap equations lie, not how deep they are. Lemma S gives depth 1 on F_H; this is not proved in general.

**Route B — potential compensation (Thm 11.5 with Ψ ≠ 0).**
- *Derivation.* Choose Ψ as one of the established conserved quantities:
  - T283 balance S_{i+1} + D_i = S_i + C_i;
  - T270 support L_f + L_g;
  - T271 Σ 2^{min(d_P, d_D)};
  - V26 phase dimension h.
- *Missing step:* Ψ₀ ≤ poly(N). Each quantity is polynomial only under its class hypothesis: small support, logarithmic min(d_P, d_D), or h = O(log N). `premise_of_any_run` (PROVED-L) shows that Ψ cannot be taken from the run itself.

**Route C — exact projection, T141 / §19.1.**
- *Derivation.* x\*(y) = U(y), with U = 1 + Π(1 + q_i(0, y)). Eliminating one variable gives one constraint UV = 0. Eliminating the next variable from a single constraint c gives c(0,·)·c(1,·) = 0 (`elim_exact`).
- *Missing step:* that the circuits c(0,·) and c(1,·) share structure, so that the size does not double at each step. §23.18 (D) and §23.19 (B) give exactly this, but only for AND-definitions satisfying the cubic criterion. That is M3, so this route coincides with Route A at blocked states.

**Route D — evaluator parameters after contraction.**
- *Derivation.* Each contraction lowers h by ≥ 1 (`phase_drop`), and Φ = (ν\*, h, n) never increases (§23.20 (5)).
- *Missing step:* "blocked ⇒ h or ν₀ = O(log N)".
- This lemma is **false** as stated: H_G is blocked for M3 with h = |E|. But H_G is solved by M5, so it is no counterexample to Coverage. Route D can only be completed jointly with M5. The joint statement is again Route A.

**Route E — density, V26 Lemma 6.5a.**
- *Derivation.* A satisfiable residual has M ≥ 2^{ρ−h}, i.e. density ≥ 2^{−min(ρ, h)}.
- *Missing step:* a deterministic extraction that uses density. Density alone gives randomized sampling in 2^{min(ρ, h)} expected trials. §19.3 (VV, EXT) rules out gaining from fewer solutions alone. It does not rule out deterministic use of structure; no such use is established.

**Route F — primal–dual block elimination.**
- *Derivation.* A block is feasible iff Hᵀv(y) ∈ span{h_i : i ∈ J(y)}, at cost O(m(1 + min{r, δ})²) after preprocessing.
- *Missing step:* the guards g_i(y) are charged separately, and they are the residual problem (5.2) itself. The route is exact for linear blocks and polynomial per block, but it does not bound the guard evaluation.

## 6. Verdict

1. **Proved (beyond V26):**
   - Theorems F.1–F.3 and Lemma S;
   - the six distinctions (§1), each established with its derivation;
   - the compensation examples (§3), where one mechanism's failure is absorbed by another.
2. **Withdrawn:** my selector objection (§2). It was an artefact of one commitment rule.
3. **Not derived:** the Coverage step of §4. Every route in the corpus (A–F) reduces to the same unproven step: exposing a hull-gap equation (or contraction) at a blocked, non-hull-exact state in polynomial time. That step is not refuted.
   - Neither V26 nor T363 nor T001–T362 contains a theorem that implies it.
   - I cannot supply a derivation of it here. Claiming one would be an unsupported theorem.
4. **Status of (T\*):** not established by the integrated corpus. It is not refuted. No established result is weakened.

## 7. Reproduce
- New Lean file: `lean/T363_SelectorBranch.lean`. Compiles with toolchain `/opt/lean/lean-4.35.0-linux` and Mathlib from `/opt/lean-mathlib`; axioms propext, Classical.choice, Quot.sound.
- Cited Lean files:
  - `T363_HullCex`, `T363_Polar`, `T363_AndRank`, `T363_AndDef`, `T363_Pack`, `T363_DnnfFamily`, `T363_Elim`, `T138_Selector`;
  - `consolidation/C_V17_Thm115_Equiv`, `C_T065`.
- Sources:
  - V26 PDF, sha256 prefix 680d9a5008e39a04;
  - T363, sections as cited;
  - `COUNTERWITNESS-REGISTER-2026-12-05.md` §F;
  - `REFUTER-LEMMA-U-2026-12-05.md`.
