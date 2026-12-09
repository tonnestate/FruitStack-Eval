# A — Proofbook and research graph (recovery slice, 2026-12-05)

The research freeze applies. This is read-only evidence recovery: no new mathematics, no new hypotheses. Records are in `A-proofbook-graph.jsonl` (230 lines: 25 primary records, then 205 graph candidates). `S` = `/tmp/claude-0/-root/5714c268-5024-4035-86e9-ea07eff7a9fa/scratchpad`.

## 1. T-series (canonical proofbook, 21,671 rows)

| ID | Seq | Kind | Status | GitHub snapshot (9,631 rows) |
|---|---|---|---|---|
| T12 | 175 | KNOWN_RESULT | EXTERN (conditional magnification, CHOPRS locality barrier; T12-A/B open) | same key and hash |
| T5 | 176 | KNOWN_RESULT | EXTERN (NP ⊄ P/poly ⇒ P ≠ NP; Karp-Lipton; T5-A/B open) | same key and hash |
| T13 | 177 | KNOWN_RESULT | EXTERN (algebraic natural proofs; T13-A open) | same key and hash |
| T0 synthesis | 178 | CONNECTION | OFFEN ("no obligation is discharged") | same key and hash |
| T11 | 171, 173, 174, 180–192 | KNOWN_RESULT / REFUTATION / VERIFICATION | EXTERN plus corrected small-case numerics (T11-B′ replaces T11-B) | not checked row by row |
| T14 | 198 | — | **NOT_FOUND** | same key and hash |

Seq 198, quoted verbatim: *"T0 CORRECTED STATUS NODE (PNP-001 stays an ACTIVE mission; no final export, no T14)."* It also states verbatim: *"NOT PROVEN (do not derive as premises): that growing tableau treewidth is necessary; that such equations must lie outside VP; that a separating equation must be a multiplicity obstruction."*

**Anomaly:** seq 5309 occurs twice in the canonical proofbook.

## 2. Named results (from the graph, proofstate, specs and Lean)

| Owner ID | Graph node (how it was matched) | Status | Branch | Transfer to Exact-One stated? |
|---|---|---|---|---|
| S0010 prefix separation | Q-156fa9c912:S0010 (Satz B; the closure report names it "prefix separation") | BEDINGT; only a same-family review | streaming (QE*) | no |
| S0033 streaming→circuit | Q-f1e058b72f:S0033 (matched by content only; 17 other S0033 nodes have different content) | BEDINGT; NOT_REVIEWED | streaming/MCSP | no |
| S0036 representation completeness | Q-156fa9c912:S0036 | BEDINGT; edge M2 is "not cross-family verified" | streaming | no |
| S0037 resource transfer | Q-156fa9c912:S0037: CC(F_t)=O(U·S) via tableau simulation | BEDINGT; formal lane NOT_FORMALIZED | streaming | no |
| E2 cost accumulation | Q-0b7da33369:S0011: size Σ_t CC(F_t)+CC(D_N), cut-width ≤ S | BEDINGT | streaming (Frage 1) | **no**: the spec says verbatim *"no transfer to online reconstruction or P vs NP is claimed"* (`/root/contracts/PNP-001-STATE-RECODING-BOUNDS-CHECK-2026-11-21.md`, end of the "Frage 1 focus" section) |
| S0098 | Q-156fa9c912:S0098 (linear-update dimension) | BEDINGT; graph DISPUTED; T86 says the refutation is wrong | streaming | no |
| S0138 | Q-156fa9c912:S0138 (Lemma R, k ≥ rank M_t) | BEDINGT | streaming | no |
| S0186 | Q-156fa9c912:S0186 (K(A) ≤ 3^{t−r}) | BEDINGT | streaming | no |
| S0217 | **Two different nodes share this ID.** Q-156fa9c912:S0217 is the constant-s streaming update lemma (proofstate; nemotron R1892). Q-10bbdfaf2a:S0217 is decision-to-search MCSP Lemma T′ (nemotron) | BEDINGT (both) | streaming / MCSP | no |
| WStar | `formal/wstar/WStarLower.lean` `wstar_eq_iff`: w* = 2·tw+1 | **BEWIESEN** (Lean, seq 4079/8730, sha256 dbfc812c… still matches; not recompiled here) | structural width (1-in-3 kernel) | no |

Owner hints, checked at the primary sources:

1. **S0217 — confirmed.** In proofstate Q-156fa9c912, S0217 is the streaming lemma. The label "decision-to-search" for S0217 in seq 17337 has no support in that node. The only content match is in a different question (Q-10bbdfaf2a).
2. **S0037 — confirmed.** The claude-haiku R1180 review covers a different lemma (the image bound). G0024 retracted it, but it still counts in the graph's `validations` table. The real O(U·S) statement has its own SURVIVED review by nemotron R1551 (2026-11-22). The owner's date "23 Nov 04:52" does not match: the earliest record is 2026-11-21 18:39 CET.
3. **T250 — partly confirmed.** "No original report" is correct (inventory: NOT_CREATED). The form "(B) ⇒ E ⊆ SIZE(2^{o(m)})" was **not found**. The only source is T171 Thm 171.1: "OBL-166 ⇒ E ⊆ SIZE(2^{O(√N)})".

Owner's formula Σ CC(F_t)+CC(D) ≤ O(NUS)+CC(D): it is not a recorded result. It is only the combination E2+S0037 (proposed). The string "O(N*u*S)" appears only inside an agent tool call (raw_events 4c1381ca29ad, laguna R2939, 2026-11-24).

## 3. Graph indices (owner counts 1,860 / 61 / 2,663)

Location: `/var/lib/pnp001-graph-sync/repo/results/PNP-001-research-graph-export/indexes/` (commit 555d3f5, 2026-12-02, 47,869 nodes / 10,408 edges = the rg copy). Older exports under `$S/ghv` (830/60/1467) and `$S/fse-export` (712/60/1426) do not match.

| Index | Rows observed | SQL reproduction on `$S/rg/rg.duckdb` |
|---|---|---|
| unconnected-results | 1,860 | 1,860 |
| closed-not-reused | 61 | 61 (all 61 have closing_node_id joined with ";") |
| proofs/proof-index | 2,663 | 2,663 = proofbook kinds PROOF_STEP+VERIFICATION+KNOWN_RESULT+CONNECTION+REFUTATION+RETRACTION+HYPOTHESIS+TARGET |
| cross-campaign | 54 | not re-queried |

**Artifact in "61 unused closures":** the exporter (`/root/fruits/integration/Aurora-sync/integration/pnp_graph/build_export.py:338-339`) compares the whole ";"-joined list with node IDs. Split by node, every one of the 548 closing-node references (across 164 obligations) has an outgoing edge. So by the exporter's own criterion, **0** closures are unused.

Other graph counts:
- proof_obligations: 2,180, all OPEN.
- obligation_register: 34.
- validations: SURVIVED 1,876 / REFUTED 354 / DISPUTED 15.
- review_scope: FULL_TEXT 1,858 / INCOMPLETE 202 / UNDETERMINED 32.

None of the named targets in section 2 is among the 1,860 unconnected results.

Relevant extract from the 1,860: **205 candidates**, tagged in the JSONL. These tags come from keywords only, and only the beginning of each statement was read (`read_primary: false`).

| Tag | Count |
|---|---|
| WITNESS_RECONSTRUCTION | 104 |
| POLY_CONSTRUCTION_OR_P=NP | 73 |
| SEARCH_TO_DECISION | 33 |
| PORTFOLIO | 4 (main hit Q-88090df9cf:S0145 E-LEVIN) |
| off-topic (MCSP cofactor) | 14 |
| keyword-only | 23 |

Status of the 205: 204 OFFEN, 1 WIDERLEGT. The tags overlap.

Clusters: Q-156fa9c912:S09xx–S12xx (witness projection/elimination circuits), Q-08a1c5b68f:S08xx–S10xx (witness transducers), Q-1c841c90f7 and Q-aea782b366 (prefix selectors / canonical decoding), Q-2aad0fa1df (witness relation composition), Q-88090df9cf (owner/PI syntheses T48–T91).

## 4. Proofbook rows claiming a complete chain

| Seq | Content | Later correction |
|---|---|---|
| 10055 | CHAIN ASSEMBLY S0037+E2+S0036+MMW19 ⇒ "QE* ≤ L*" | 17337: "a reduction to another open lower bound, not an unconditional D … no gap shrinks"; 17409: WIDTH vs SIZE mismatch |
| closure report (2026-11-26) | route M | "**P ≠ NP is not proved**"; core obligation O* OPEN |
| 1749 / 1765 / 1850 | external P=NP or kernel claims (Vohra, Bura) | EXTERN, unverified |

QE-ORACLE-BARRIER-AND-SEARCH.md, lines 110–122: witness extraction has 1 hit, "No construction"; decision-to-search has "No transfer usable".

**No proofbook row claims a complete chain to P=NP or to polynomial SAT witness reconstruction.** Search patterns used:
- "complete chain" — 0 hits
- "polynomial witness reconstruction" — 0 hits
- "hence/therefore P=NP" — 11 hits, all external, conditional or negative

## NOT_FOUND

- T14
- T250 as a report, and the form "(B) ⇒ E ⊆ SIZE(2^{o(m)})"
- E2 in the form O(NUS)+CC(D)
- any source stating that S0037/E2/S0036 transfer to Exact-One reconstruction
- the owner's S0037 timestamp "23 Nov 04:52"
- any proofbook row claiming a complete P=NP or polynomial-witness chain

## Search log (all read-only)

- `sed -n '175,178p;198p'` on the canonical proofbook; `jq` comparison of key and hash against `$S/pnp-gh/proofbook.jsonl` for seq 175–178 and 198.
- `grep -n 'T14'` and `jq 'select(.seq<400 and (tostring|test("\\bT11\\b")))'` on the canonical proofbook.
- `jq -r .seq | sort | uniq -d` → 5309.
- SQL: `select … from graph_nodes where regexp_matches(node_id, ':(S0037|S0010|S0033|S0036|S0098|S0138|S0186|S0217|E2|WStar)$')`.
- SQL: content search on `lower(statement||label)` for `'resource transfer'`, `'decision-to-search'`, `'cost accumulation'`, `'wstar'`, `'w\*'`, `'streaming'`, `'exact-one'`, `'exactly-one'`.
- SQL on raw_events.content and graph_nodes.statement: `o\(\s*n\s*\*?\s*u\s*\*?\s*s\)`, `sum_\{?t`, `tableau simulation`.
- SQL: raw_events where `content like '%RESOURCE TRANSFER%'` or (S0037 and Q-156fa9c912), ordered by `event_at`.
- SQL: validations and proof_obligations for each target node.
- Proofstate: `jq` selecting `id` / `review_of` ∈ {S0037, S0217} in `$S/staging/desk/proofstate/Q-156fa9c912.json` and in the GitHub snapshot copy.
- `grep` on the session transcript for 'Resource Transfer', '1,860', 'unused closures' (owner text located).
- `find / -type d -name unconnected-results`; `wc -l` on each index; `build_export.py` lines 137–155, 292–298, 338–339.
- Unconnected (reproduction query): `node_type in (VERIFICATION,LEMMA,LOWER_BOUND,ALGORITHM,PROCEDURE,KNOWN_RESULT)`, not a source of any edge or hyperedge premise, and not the target of any non-PART_OF edge or hyperedge conclusion.
- Closed-not-reused (reproduction query): `closing_node_id <> ''` and closing_node_id not among edge sources. The per-node split used `unnest(string_split(closing_node_id, ';'))`.
- Candidate regex over the 1,860 (lowercased):

  ```
  witness.{0,60}(construct|reconstruct|extract|recover|find|output|search|produc|comput) | (verb).{0,60}witness | search[- ]to[- ]decision | decision[- ]to[- ]search | self[- ]reduc | reconstruct | recover… (assignment|solution|witness) | satisfying assignment | find… (assignment|solution) | portfolio | poly(nomial)?[- ]time (algorithm|construction|procedure) | in polynomial time (construct|find|output|compute) | constructs? .{0,40}in (time )?poly | \bp ?= ?np\b
  ```

- Proofbook chain patterns on the flattened text:
  - `complete (proof )?chain`
  - `chain (to|for) P ?= ?NP`
  - `hence|therefore|thus P ?= ?NP`
  - `polynomial[- ](time )?witness reconstruction`
  - `CHAIN ASSEMBLY|chain closed|full chain`
  - `SAT in P|1-in-3 … in P`
  - S0037 / E2 / S0217 rows crossed with `exact[- ]one|1-in-3|reconstruct`
- T250: `grep -E '\bT250\b'` over `theory/` and the proofbook (0 proofbook rows); T171 line 15.
