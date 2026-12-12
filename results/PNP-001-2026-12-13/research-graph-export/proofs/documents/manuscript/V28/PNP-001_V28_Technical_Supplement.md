# Technical Supplement to "Evolutionary Universal Blow-Up Hypergraphs, Exact Compensation and Constructive Witness Reconstruction for Positive Exact-One" (Version 28)

Björn Tonn — 6 December 2026

V28 is V27 with the integrations of 6 December 2026 (§6.6–6.7, §8.5–8.6); the mathematical content is identical to the final V27 file.

This supplement records provenance, formal and computational verification, reference verification, and editorial decisions. The paper is self-contained. Nothing here is needed to follow its proofs.

## S1. Provenance of the paper's results

The paper is built on V26 (`manuscript/V26`, "PNP-001_V26_Paper_EN"). It integrates T363 (`theory/T363-*`, 2026-12-05/06) and the integration contracts of 2026-12-06 (`theory/consolidation/FINAL-CONSTRUCTIVE-INTEGRATION-2026-12-06.md`, `ESTABLISHED-RESULTS-SCOPE-2026-12-06.md`).

| paper (V28) | source | status |
|---|---|---|
| §3 generator mask, Prop 3.1–3.3, Thm 3.4–3.5 (exact projection $x^\*=U$) | V26 §2, T141 | proved in text; T141 identity Lean-verified |
| Prop 5.1, Lemma 5.2, Thm 5.3–5.4, Cor 5.5 | V26 Prop 3.0, Lemma 3.1, Thm 3.2–3.3, Cor 3.3a | proved in text |
| Prop 5.6, 5.7 | V26 Prop 3.4, 3.5 | proved in text |
| Thm 4.3 (expander separation) | V26 Thm 4.1 | proved in text |
| Thm 5.8, (5.1), Prop 5.9 | V26 Thm 5.1, Prop 8.2 | proved in text |
| Thm 5.10–5.13, Lemma 5.12 | V26 Thm 6.1–6.3, Lemma 6.5a | proved in text |
| quantum identity in §5 | V26 Prop 6.4–6.5 | proved in text |
| Def 5.14, Thm 5.15–5.17, Cor 5.18 | T363 §16, §23.2 | proved in text; §23.2 Lean |
| Thm 5.19, Prop 5.20, Thm 5.21 | V26 Thm 7.1, Prop 7.2, Thm 7.3–7.4, Prop 7.6 | proved in text |
| Lemma 5.22, Thm 5.23 (core reduction) | T363 §23.8 | Lean (`T363_Greedy.lean`) |
| Def 6.1–6.2, Thm 6.3 (paired-port / syndrome form) | V26 Prop 8.2; new | proved in text |
| Lemma 6.4, Thm 6.5 (absorption) | integration contract 2026-12-06 (Lemma 15) | proved in text |
| Thm 6.6 (shared direction), Thm 6.7 (grouped) | integration contract 2026-12-06 §2 | **Lean** (`T363_SharedDirection.lean`, theorems `single`, `grouped`); attainable-set characterisation (Thm 6.6, proof step 4) proved in text, not formalised |
| Lemma 6.12, Thm 6.13 (plane compensation) | Astra Lemma 15 (per author) | proved in text |
| Thm 6.14 (port fixing, polynomial space) | Astra Thm 13 / Cor 14 (per author) | proved in text; Python check (S3) |
| Cor 6.15 (complete mixed reconstruction) | Astra Cor 16 (per author) | proved in text |
| Prop 8.8, Cor 8.9 (affine gluing) | Astra Prop 17 (per author) | proved in text |
| Cor 8.10 (one residual witness call) | Astra Cor 14, §8.1 ("Phase D optional", per author) | proved in text |
| Thm 6.8, Cor 6.9 (DP on fixed dual space) | integration contract (Thm 13, Cor 14) | proved in text |
| Thm 6.10, Cor 6.11 (mixed reconstruction) | integration contract (Cor 16) | proved in text; Rust check (S3) |
| Def 7.1, Thm 7.2, Lemma 7.3–7.4, Thm 7.5 (polar contraction) | T363 §23.19 | Lean (`T363_Polar.lean`) |
| Prop 7.6 (hull-closed ≠ hull-exact) | T363 §23.21 | Lean (`T363_HullCex.lean`) |
| Prop 7.7, Thm 7.8 (product preservation, rank law) | T363 §23.20 | Lean (`T363_AndRank.lean`, `T363_AndDef.lean`) |
| Thm 7.9–7.10 (pivot search, cycle cost) | T363 §23.22 | proved in text |
| Thm 7.11–7.13 (certified / case-split retraction) | T363 §20, §23.14–23.16 | Lean (`T363_Repair.lean`, `T363_Retr3.lean`) |
| Remark 7.14 (finite computations, $n\le18$) | T363 selftest | computational evidence only |
| Thm 7.15 (packing $3^{\nu_0}$), Thm 7.16 (rank ≤ 2), Remark 7.17 | T363 §21.9, §21.6 | Lean (`T363_Pack.lean`, `T363_PairDrop.lean`, `T363_H21.lean`) |
| Thm 8.1–8.2 (Op(u), FORCE2, hull gap) | T363 §16–18 | proved in text |
| Def 8.3, Thm 8.4 (selector family $F_H$) | counter-witness register §F | Lean, branch $s=0$ (`T363_SelectorBranch.lean`) |
| Prop 8.5, Thm 8.6, Cor 8.7 (gluing, backward lifting) | integration contract (Prop 17) | proved in text |
| Prop 9.6 ($H_G$) | counter-witness register (DNNF family) | proved in text; encoding Lean (`T363_DnnfFamily.lean`, `T363_DnnfExt.lean`) |
| Prop 9.8 (twin shared-direction family) | new (this integration) | proved in text; $M=(5^q+1)/2$ checked for $q\le5$ (S3) |
| §3 elimination, Thm 3.5 | T363 §19 | Lean (`T363_Elim.lean`) |

Further T363 Lean files on which the text relies indirectly: `T363_Quot.lean` (§21.2, rank-0 quotient), `T363_Select.lean` (Lemma E), `T363_Nullity.lean`, `T363_Compose.lean`.

## S2. Formal verification (Lean 4)

- Toolchain: Lean 4.35.0 (`/opt/lean/lean-4.35.0-linux`), Mathlib from `/opt/lean-mathlib`.
- `T363_SharedDirection.lean` (copy in `supplement/`):
  - compiled in this integration;
  - no `sorry`;
  - axioms reported by `#print axioms`: `propext`, `Classical.choice`, `Quot.sound`.

  Statements:
  - `SharedDir.single`: $(\exists x,\ x_j\in\{0,e,v_j\},\ \sum x_j=t) \iff \exists (b,c),\ \sum b_jv_j+ce=t \wedge \neg(c=1\wedge\forall j\, b_j=1)$
  - `SharedDir.grouped`: as above, with groups $g:\mathrm{Fin}\,J\to\mathrm{Fin}\,r$ and one $c_g$ per group, and the condition "$c_g=1\Rightarrow\exists j\in g$ with $b_j=0$".
- Reproduce: `LEAN_PATH=<Mathlib build path> lean T363_SharedDirection.lean`. Memory was capped at 6 GB via `systemd-run --scope -p MemoryMax=6G`.
- The other files listed in S1 were compiled during T363 (2026-12-05). They contain no `sorry`, by `grep -c sorry` on 2026-12-06. They were not recompiled for this supplement.

## S3. Computational checks (Rust)

`supplement/shared_direction_check.rs` was compiled with `rustc -O`.

1. **Mixed reconstruction (Thm 6.10) against brute force.**
   - Random syndrome instances with a shared subset.
   - 200 000 instances: the solver and exhaustive search agreed on all of them.
   - 128 454 of the instances were feasible, and every lifted witness was verified.
2. **Port fixing (Thm 6.14).** `supplement/port_fixing_check.py` (`python3 -I`): 3000 random syndrome instances ($k\le5$, $m\le6$), 1974 feasible, 0 disagreements with brute force; every witness verified.
3. **Twin family (Prop 9.8).** Exhaustive enumeration confirms $M=(5^q+1)/2$ for $q=1,\dots,5$.

These are empirical evidence, not proofs. The corresponding statements are proved in the paper.

Two errors in the checker were found and fixed before the final run: a double-counted base offset, and an incorrect difference vector.

## S4. Topics from the "Astra" manuscript (§8.1, Thm 12 – Prop 17)

The manuscript ("A Constructive Way to P = NP?") was not available on the server. Its topics were reconstructed from the integration contract of 2026-12-06 and proved independently. The paper uses descriptive names, not Astra's numbering.

| Astra topic | paper |
|---|---|
| Thm 12 direct selector witness construction | Def 8.3, Thm 8.4 |
| Thm 13 reconstruction on a fixed dual space | Thm 6.8; polynomial space: Thm 6.14 |
| Cor 14 reconstruction without repeated exact branch decisions; Phase D optional | Cor 6.9, Thm 8.6, **Cor 8.10** |
| Lemma 15 exact syndrome absorption (two blocks with three of four points of one plane) | Lemma 6.4, Thm 6.5, **Lemma 6.12, Thm 6.13** |
| Cor 16 mixed constructive reconstruction | Thm 6.10, Cor 6.11, **Cor 6.15** (complete form) |
| Prop 17 constructive interface gluing | Prop 8.5, **Prop 8.8, Cor 8.9** |
| Shared-direction compensation by Gaussian elimination | Thm 6.6, 6.7 (Lean) |

The assignment "Phase D is optional by Astra's Corollary 14 (§8.1)" follows the author's statement of 6 December 2026; the paper proves the mathematical content (Cor 8.10) and does not use the term "Phase D".

**Open item.** The comparison of these statements with Astra's original wording is pending until the manuscript is available.

## S5. Corrections made during integration

1. Tensor example (Prop 4.4): the compensating vector is $H^{-\mathsf T}g=(1,0)^{\mathsf T}$, not $(\tfrac12,\tfrac12)$.
2. Mixed reconstruction (Thm 6.10): the residual is $r^\*=e+\sum w_j$. The feasibility condition is $t+\sigma\in U$. Exclusion applies when $\kappa=0$.
3. Theorem 6.3, converse: corrected from "every $|S_j|\le4$" to sets of at most 3 points or 4-point cosets (a non-coset 4-point set is not the image of $\mathbb F_2^2$).
4. Fourier accumulator (Thm 6.14): bound $2^{d_D}3^m$ (an earlier working note had $3^m\max w$); explicit bit cost $O(m^2(m+d_D)2^{d_D})$ with preprocessing and lifting separated.
5. Affine gluing (Prop 8.8): liftable affine subsets suffice for construction; exactness only for the complete decision criterion. Hull-exactness is explicitly distinguished from affinity (remark after Prop 8.8).
6. Abstract: reduction phase stated as $O(m^4n^4)$ (cycle alone $O(m^4n^3+m^3n^4)$), consistent with Thm 9.2.
7. Cost bounds: the generic $O(N^{c+3})$ of earlier drafts is replaced by derived bounds. The reduction stage is $O(m^4n^4)\subseteq O(N^8)$; the reduction cycle alone is $O(m^4n^3+m^3n^4)$.

## S6. Reference verification

| key | check | result |
|---|---|---|
| Edm65 | DOI 10.4153/CJM-1965-045-4 | verified. The $O(\lvert V\rvert^4)$ bound for matching comes from later accounts; the paper attributes only the polynomial algorithm. |
| **Edm70** | original: Gordon and Breach 1970, pp. 69–87, eds. Guy, Hanani, Sauer, Schönheim. Reprint: LNCS 2570, Springer 2003, pp. 11–26, DOI 10.1007/3-540-36478-1_2 | **restored at the author's instruction.** The original year is kept and the reprint is listed separately. The Springer chapter page returned an authentication redirect, so the full text was **not read**. The bibliographic data are confirmed by the publisher record (DOI) and secondary sources. The paper uses Edm70 only in a remark attributing matroid intersection to Edmonds; no proof depends on it. The content check of this attribution against the text is pending. |
| Rad42 | DOI 10.1093/qmath/os-13.1.83 | verified. Same remark as Edm70. |
| VV86 | DOI 10.1016/0304-3975(86)90135-0 | verified. The paper uses only the qualitative statement. |
| AKL25 | DOI 10.1007/s11786-025-00616-2 | verified. The arXiv title reads "Efficiently Checking Separating Indeterminates". |
| BBKL26 | DOI 10.4230/LIPIcs.SAT.2026.8 (DataCite) | verified: "Conditional Autarkies: Hard Formulas Made Easy". |
| MSS15 | DOI 10.4007/annals.2015.182.1.7 (Crossref) | verified |
| MW63 | DOI 10.1002/j.1538-7305.1963.tb04003.x (Crossref) | verified |
| For11 | cited by arXiv:0911.5508 as in V26 | publisher DOI not resolved; arXiv identifier kept |
| other keys | taken from V26 | unchanged |

**Removed:** "A Full Proof of P = NP" (dated 5 December 2026). The original document could not be located, and its authorship is not confirmed by the author. It is not cited anywhere.

**Not used:** [Cook], [For01], [Kas08], [RS91], [JKO21], [NST26], [CH96], [Tur36], [Deu85] from V26. They are not cited in the V27 text, so they are omitted from its bibliography.

## S7. Scope statement (internal labels)

- **BEWIESEN** (Paper or Lean): all numbered results of the paper.
- **OFFEN**: (★) of §11.1, i.e. polynomial evaluation of the blocked residual for all inputs. Not claimed.
- The following obligations were rejected in earlier contracts and were not reopened: universal affine gluing, operator coverage, logarithmic width, and solution-space materialisation.
- Benchmarks: none new. OGI context: none used.

## S8. Checksums (SHA-256)

    5826b90980ef4a3bf865e72602378be3d1f54b9c48acc6031d1adfef7ba4ef42  PNP-001_V28_Paper_EN.md
    787e357e058d3dabee615e9c3a10ea836b430acb1d8d5878b1227afdbb0c55db  supplement/port_fixing_check.py
    f3bbf3345e6a53fa0a7f54f4e43af5867df9691d3921b4cecd52d74249d7accc  supplement/shared_direction_check.rs
    fee84a25d22eea47c9ad7cc8374a3f9c58b443f49d7e89bcfbafd0418e4674ee  supplement/T363_SharedDirection.lean
    c2a7451d88970b907a7123edda4477a7d08fba3ecfe4b5009a5a923686b122c1  lean/T363_Polar.lean
    efbdfc8ed47e4dae6784215c018375ad66f9478e90a39ece75ebb521e582f093  lean/T363_HullCex.lean
    d0ce482e6e47d039a9e6d2f596b977538a4ad041d4167f5bece5bfac67c83199  lean/T363_Pack.lean
    ff5b3fb886a530300448036d4a8db7684639d0f09f903c930916cd2528b70d00  lean/T363_PairDrop.lean
    8b0eb885a8fcbc2b35e5d07d53e2e06cd8bd5c3f990705377e8da3695b34474d  lean/T363_Repair.lean
    8cedf402b97684e1977f0a5aae84a4e24acabef8544383f01c340c1aee808e30  lean/T363_Retr3.lean
    619dc8a479bb68c75034614cfb31ea856df62a8422baeb29635af1a9d18b50b1  lean/T363_SelectorBranch.lean
    1eaa477626adfbf28e865237a7ca6592ca15be67b320f8bce4d8e26aa7ca6e23  lean/T363_Greedy.lean
    df62fb0b1baf8f374c2d57ada776371462a33f6dbbef546d647c76357c11697c  lean/T363_H21.lean
    f597364dd5a17b066a94a78ed6b32760476230d4fca043134d46f599c7100202  lean/T363_AndRank.lean
    c1d78c95ac689a1baf8d3e0a0d8389fe1f5c0e9481112272e64b4775527c4d3c  lean/T363_AndDef.lean
    d1d45079aacb9d7a15a63adc34e2b85e3e77bfabaac01023da00f82f24629d49  lean/T363_Elim.lean
    a22d4d5f6b6c19aa6e5e10e1abf273340d3f0551b2e1c29e1e3766c6b0a91dcf  lean/T363_Quot.lean
    6b4f627e4be0d07b9833ea9453f2ea92c6c0244b9ef0bfc1b4b5c449b01684e7  lean/T363_Select.lean
    69da3b93f8c5a91f35898b0fd8a06fcd44cacef7b2511e15a27ff0ddf10c5b5a  lean/T363_Nullity.lean
    c40436846789ab2fe5caa6bfff5f988a20f7b0dfeb086684205da5ed0d7dcca6  lean/T363_Compose.lean
    ab942abf28dbd1afe1e9fe8df901c6aa3616aa4a974e208888a9f09d43aaf308  lean/T363_DnnfFamily.lean
    3c95467d5ccdd2064e4322b768ac59099bfb9ab77b51a9562495d1e4eaf308bb  lean/T363_DnnfExt.lean
