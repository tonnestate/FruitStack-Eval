# T301: Global winding hypergraph compensation

*Claude, 2026-12-04*

- **Owner directive:** "PNP-001 — Global Winding Hypergraph Compensation".
- **Provenance:** the exact winding domains, the five-cycle Exact-One form (Σm = 1, δ_e = s_C(1−2m)), the overlap rules and the spanning-forest plan come from the owner. Claude did the verification, the Lean formalisation, the Rust checks and the B21 refutation.
- **Baselines:** V26 (B. Tonn, https://zenodo.org/records/24747741) is unchanged, and T273–T300 are unchanged.

## Artefacts

### Lean

`lean/T301_WindingHypergraph.lean`
- sha256 `6b315a259f5addd7601cd5c76674acec1cb3af04abdfc42624169c0da51c9077`
- Hash log: `audits/lean-hashbound-2026-12-03/T301_WindingHypergraph.out`
- No `sorry`. Axioms ⊆ {propext, Classical.choice, Quot.sound}.

### Rust

All programs are deterministic. Each output records the sha256 of its source.

| Source | Purpose |
|---|---|
| `checks/t301/wns.rs` | GF(3) Nullstellensatz on the cycle equations (bitsliced); B21 statistics |
| `checks/t301/wcsp.rs` | δ-variable arc consistency over cycles of length ≤ L. Recursive probing, plus the proof-producing mode `pf` |
| `checks/t301/wcls.rs` | Winding-class variables on fundamental cycles, Bellman–Ford class decision, class count |
| `checks/t301/b21check.rs` | **Independent** checker for the B21 certificate. It shares no code with `wcsp.rs`: it reads the text file and rebuilds B21, the 5-cycles and the propagation from their definitions |
| `checks/t301/b21-refutation-level4.txt` | The certificate: 118 bytes, sha256 `ab065c28…24429` |

Outputs: `wcsp-pf4-2026-12-04.out` and `b21check-2026-12-04.out`.

## 1. The owner's relations: verified

| Id (Lean) | Statement |
|---|---|
| `winding_domain` | Let δ ∈ {±1}^L with Σδ = 3w. Then \|3w\| ≤ L and w ≡ L (mod 2). |
| `winding4`–`winding7` | The resulting domains: C₄ gives w = 0; C₅ gives w = ±1; **C₆ gives w ∈ {−2, 0, 2}, three states, not Boolean**; C₇ gives w = ±1. |
| `five_EO` (decide) | For a 5-cycle, Σδ = 3s_C holds exactly when exactly one minority position m exists, with δ_i = s_C(1−2m_i). |
| `overlap2` (decide) | Two 5-cycles sharing a 2-edge path. With equal orientation the minorities are equal. With opposite orientation they are complementary: both minorities lie in the shared path, at different positions, and the other six are 0. |
| `overlap_point`, `overlap_general` | Generalisation to an arbitrary shared edge set S with relative orientation ρ. On S, δ agrees up to ρ, so m_C(e) = m_D(e) XOR [s_C ≠ ρ·s_D]. |
| `pot`, `pot_root`, `pot_step`, `reconstruct` | A tension t on a spanning forest gives a potential c via `pot`. If t is nowhere zero, then c is a proper 3-colouring (constructive reconstruction). |
| `pot_of_colouring`, `tension_of_colouring` | Conversely, every colouring induces a nowhere-zero Z₃-tension, and its potential reproduces the colouring up to the root value. |
| `upSum_eq`, `fund_cycle` | Telescoping identity. The tension is determined by its values on the tree; around a fundamental cycle the sum is 0. |

**Integration.**
- δ_e ≡ 1 + x_e (mod 3), so every cycle equation is GF(3)-affine in Boolean x. The 5-cycle relations and the overlap relations therefore lie in the GF(3) span of the β₁ fundamental equations.
- They add no new linear information. What they add are the **domain restrictions**: Boolean for 5-cycles, three states for 6-cycles. Every contradiction comes from these restrictions.

## 2. B21: exact data (not a substitute)

B21 := Z₇ three-orbit family brink(1,3,1,2):
- a = 0..6, b = 7..13, c = 14..20;
- edges a_i a_{i+1}, a_i b_i, a_i b_{i+3}, b_i c_i, b_i c_{i+1}, c_i c_{i+2}.

**Measured:**
- n = 21, |E| = 42, connected;
- **β₁ = 22**, giving 22 fundamental cycles (lengths 13×5, 8×6, 1×7);
- **49 five-cycles**;
- 0 proper 3-colourings, by two independent exhaustive counts.

**Five-cycle overlap hypergraph** (all C(49,2) = 1176 pairs):
- 721 pairs share no edge;
- 315 pairs share 1 edge;
- 140 pairs share a 2-edge path.

**Rank.** The 49 five-cycles have GF(3) rank 22 = β₁. They span the cycle space mod 3, so the owner's 5-cycle EO system is a **complete** encoding of 3-colourability for B21.

**Reflection symmetry.** c ↦ −c is a colour permutation and negates every δ. So δ_{e₀} = +1 can be fixed without loss of generality.

## 3. B21 refutation: explicit and independently checked

The following mechanisms **fail** on B21:
- GF(3) Nullstellensatz up to degree 3 (it fails even on M₄; it refutes only W₅);
- δ arc consistency with probing at levels 1–3;
- winding-class GAC up to L3 with cycles of length ≤ 8 (681 constraints, 7 min 13 s).

**Success: recursive probing at level 4 over the 49 five-cycle constraints.** Each constraint says the signed δ-sum is ±3.

**Certificate format.** The certificate is a tree:
- a step "fix δ_e = s" is refuted by a sub-tree;
- after the step, s is removed from dom(e) and arc consistency propagates;
- a node closes when the domains wipe out.

**Certificate data:**
- 30 nodes, nesting depth 4, 118 bytes;
- built in < 0.01 s;
- independent check in 0.2 s (`b21check`: `valid=true`, rc = 0);
- negative controls: four truncated certificates, all `valid=false`.

**Soundness chain:**
1. A colouring c gives a δ that satisfies every constraint (`winding5` and `five_EO`; δ is odd by T300 `d_odd`).
2. Every elimination is valid by case analysis.
3. A wipe-out means no δ exists, so no colouring exists.
4. With T299 `decode`, the Positive Exact-One instance of B21 is refuted.

**Honest classification:**
- The certificate is a **case-split proof of depth 4** over δ-literals plus local propagation. It is not branch-free algebra.
- It is short (30 nodes against 3^21 colourings) and it uses no colouring search. But it is not a GF(2)/GF(3) certificate of the T300 kind.
- Level 3 does not suffice, so depth 4 is necessary within this proof system.

**Runtime:**
- Finding the proof is instantaneous.
- The level-4 decision on non-refutable instances (Petersen, μ₂(C₇)) costs O(m⁴) GAC calls and took tens of minutes.

## 4. Winding-Class Theorem (paper; one direction in Lean)

**Theorem.** G is 3-colourable ⇔ there is a homomorphism w: H₁(G) → Z with:
- w(C) ≡ |C| (mod 2);
- |3w(C)| ≤ |C| for every cycle C.

**Proof status:**
- (⇒) is `winding_domain`.
- (⇐) is paper-level and not in Lean. For fixed w, the colours are h = π + 2g with difference constraints of interval length 1. Bellman–Ford decides them in polynomial time. The completeness of difference constraints is EXTERN-classical.

**Consequence.**
- For fixed w the problem is polynomial.
- All the NP difficulty lies in **choosing w ∈ Z^{β₁}** (on B21, 22 coordinates, each with 2 or 3 states).
- The cycle-space dimension does **not** bound the complexity: β₁ grows linearly in |E|, so the class space grows exponentially.

**Measured (`wcls.rs`):**
- Class GAC refutes M₄ and μ₂(C₇) at level 0.
- Petersen has 64 class candidates, of which 20 are feasible (consistent with the theorem).
- M₄ has 64 class candidates and 0 feasible.

## 5. Is there a complete deterministic polynomial mechanism?

**Not established.**
- For each fixed level k, level-k probing is polynomial: O(m^{k}) GAC calls. Each is polynomial because every constraint has ≤ L = 5 variables.
- **Completeness for a fixed k would require 3-COL to have bounded width.** It does not (recalled, not re-read): bounded-width / k-consistency methods cannot decide 3-COL.
- So one of two things must happen:
  - the level grows with the instance, and the cost becomes m^{k(n)}; or
  - something other than local consistency must cover the class choice in Z^{β₁}.
- B21 needs level 4. Whether the level stays bounded on Z₇ families or other girth-5 families is open. That is the next measurable question: brink(p,q,r,s) families and larger cyclic three-orbit graphs.

**P = NP is not established.** No conditional result is presented here as a solution.
