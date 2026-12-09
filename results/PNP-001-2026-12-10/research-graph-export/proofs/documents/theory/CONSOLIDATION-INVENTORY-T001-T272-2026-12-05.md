# Quelleninventar T001–T272 (Claude, 2026-12-05) — nur Bestandsaufnahme, keine neuen Hypothesen

**Methode.** Gesucht wurde deterministisch nach Dateinamen der Form `^(verify-)?T0*N` in:
- `theory/`
- `/root/contracts/`
- `checks/`
- `lean/`

Zusätzlich wurde im Research-Graph gezählt, wo `\bT0*N\b` in `raw_events.content` und `graph_nodes.statement` vorkommt. Dafür wurde die read-only-Kopie mit duckdb im Scratch-venv abgefragt. Skript: `scratchpad/inv.py`.

**Ergebnis.**

| Status | Anzahl | Bedeutung |
|---|---|---|
| REPORT | 255 | Theoriebericht in `theory/` |
| MANDATE | 11 | Inhalt als Owner-Mandat mit PI-Check in `/root/contracts/` (T100, T105–T111, T113–T115) |
| SCRIPT_ONLY | 3 | T139, T142, T143: nur Prüfskripte und Ausgaben in `checks/` |
| GRAPH_ONLY | 2 | T12 (Boolean Hardness Magnification, bedingte Sätze, Lokalitätsbarriere) und T14 (laut Graphknoten ausdrücklich nie angelegt: „no T14“) |
| MISSING | 1 | T250: weder als Datei noch im Graph referenziert. Vermutlich eine nie vergebene Nummer. |

**Folgerung.** Gemessen an Dateien ist der Bestand zu 266/272 vorhanden. Die Konsolidierung vom 2026-12-04 hat `/root/contracts` nicht erfasst. Sie war deshalb unvollständig, ohne dass etwas verloren war. Die Owner-Mandate T100–T115 zu T108–T113 sind im `RECONSTRUCTION-INDEX-T100-T143-2026-12-05.md` aufgeschlüsselt.

**Noch nicht getan.** Die *inhaltliche* Zusammenführung, also Sätze, Schranken, Gegenbeispiele, Korrekturen und SAT-Tabellen je Bericht, steht noch aus. Dieses Inventar ist die Arbeitsliste dafür.

| T | Status | Berichte | Mandate | Skripte | Graph-Events | Graph-Knoten | Primärquelle |
|---|---|---|---|---|---|---|---|
| T001 | REPORT | 1 | 0 | 0 | 535 | 83 | `T1-ie-compression-and-barrier.md` |
| T002 | REPORT | 1 | 0 | 0 | 253 | 49 | `T2-rank-method-and-sparse-counting.md` |
| T003 | REPORT | 1 | 0 | 0 | 56 | 11 | `T3-PI-decision-2026-11-16.md` |
| T004 | REPORT | 1 | 0 | 0 | 31 | 10 | `T4-paired-cancellation-2026-11-16.md` |
| T005 | REPORT | 1 | 0 | 0 | 44 | 23 | `T5-uniform-magnification-2026-11-16.md` |
| T006 | REPORT | 1 | 0 | 0 | 16 | 2 | `T6-zero-free-decision-2026-11-17.md` |
| T007 | REPORT | 1 | 0 | 0 | 78 | 34 | `T7-pfaffian-permanent-2026-11-17.md` |
| T008 | REPORT | 1 | 0 | 0 | 26 | 12 | `T8-pfaffian-tangency-2026-11-17.md` |
| T009 | REPORT | 1 | 0 | 0 | 53 | 16 | `T9-singular-locus-extremal-2026-11-17.md` |
| T010 | REPORT | 1 | 0 | 0 | 12 | 7 | `T10-rank-barriers-2026-11-17.md` |
| T011 | REPORT | 5 | 0 | 0 | 79 | 42 | `T11P-tableau-witness-2026-11-17.md` |
| T012 | IN_T0 | 0 | 0 | 0 | 8 | 5 | `T0-barrier-synthesis-2026-11-17.md` Z. 6–18 (Proofbook #175, Mechanismus #18484) |
| T013 | REPORT | 1 | 0 | 0 | 21 | 13 | `T13-asymptotic-natural-proofs-2026-11-17.md` |
| T014 | NOT_CREATED | 0 | 0 | 0 | 1 | 1 | Proofbook #198: „no final export, no T14“ |
| T015 | REPORT | 1 | 0 | 0 | 0 | 0 | `T15-cubic-bound-audit-2026-11-17.md` |
| T016 | REPORT | 1 | 0 | 0 | 4 | 2 | `T16-dual-variety-hilbert-cap-2026-11-17.md` |
| T017 | REPORT | 1 | 0 | 0 | 2 | 0 | `T17-prop73-audit-2026-11-17.md` |
| T018 | REPORT | 1 | 0 | 0 | 2 | 1 | `T18-invariant-filter-map-2026-11-17.md` |
| T019 | REPORT | 1 | 0 | 0 | 3 | 1 | `T19-koszul-flattenings-padding-2026-11-17.md` |
| T020 | REPORT | 1 | 0 | 0 | 4 | 2 | `T20-degeneration-stability-2026-11-17.md` |
| T021 | REPORT | 1 | 0 | 0 | 0 | 0 | `T21-target-map-and-algorithmic-method-gate-2026-11-17.md` |
| T022 | REPORT | 1 | 0 | 0 | 1 | 0 | `T22-owf-meta-complexity-check-2026-11-17.md` |
| T023 | REPORT | 1 | 0 | 0 | 0 | 0 | `T23-eth-refutation-to-circuit-lower-bounds-2026-11-17.md` |
| T024 | REPORT | 1 | 0 | 0 | 0 | 0 | `T24-compression-map-circuits-to-fixed-width-cnf-2026-11-17.md` |
| T025 | REPORT | 1 | 0 | 0 | 1 | 0 | `T25-4sat-clause-factorisation-contraction-2026-11-17.md` |
| T026 | REPORT | 1 | 0 | 0 | 1 | 1 | `T26-magnification-mmw-locality-bottleneck-2026-11-17.md` |
| T027 | REPORT | 1 | 0 | 0 | 2 | 2 | `T27-diagonalisation-and-reverse-architecture-2026-11-17.md` |
| T028 | REPORT | 1 | 0 | 0 | 1 | 0 | `T28-evaluator-requirements-and-gate-value-encodings-2026-11-17.md` |
| T029 | REPORT | 1 | 0 | 0 | 7 | 3 | `T29-annealing-mechanism-falsification-2026-11-17.md` |
| T030 | REPORT | 1 | 0 | 0 | 0 | 0 | `T30-interface-relations-transition-2026-11-17.md` |
| T031 | REPORT | 1 | 0 | 0 | 0 | 0 | `T31-information-transfer-invariant-2026-11-17.md` |
| T032 | REPORT | 1 | 0 | 0 | 0 | 0 | `T32-identity-recoverability-emergent-information-2026-11-17.md` |
| T033 | REPORT | 1 | 0 | 0 | 0 | 0 | `T33-openai-cross-theorem-proof-audit-2026-11-17.md` |
| T034 | REPORT | 1 | 0 | 0 | 0 | 0 | `T34-eth-refutations-joint-invariant-and-transfers-2026-11-17.md` |
| T035 | REPORT | 1 | 0 | 0 | 4 | 3 | `T35-turing-machine-information-transfer-theorem-audit-2026-11-17.md` |
| T036 | REPORT | 1 | 0 | 0 | 1 | 0 | `T36-information-transfer-falsification-test-2026-11-17.md` |
| T037 | REPORT | 1 | 0 | 0 | 0 | 0 | `T37-algebraic-interface-compression-alias-correction-2026-11-17.md` |
| T038 | REPORT | 1 | 0 | 0 | 37 | 15 | `T38-observable-spaces-exact-abstraction-2026-11-17.md` |
| T039 | REPORT | 1 | 0 | 0 | 0 | 0 | `T39-transfer-low-degree-invariant-to-sat-2026-11-18.md` |
| T040 | REPORT | 1 | 0 | 0 | 2 | 0 | `T40-subset-sum-coverage-correlation-exponent-dichotomy-2026-11-18.md` |
| T041 | REPORT | 1 | 0 | 0 | 187 | 47 | `T41-modular-basis-change-1in3-and-filter-criterion-2026-11-18.md` |
| T042 | REPORT | 1 | 0 | 0 | 6 | 3 | `T42-crt-subset-sum-separate-joint-exact-idempotents-2026-11-18.md` |
| T043 | REPORT | 1 | 0 | 0 | 42 | 3 | `T43-bridge-from-T40-T41-to-all-polynomial-time-algorithms-2026-11-18.md` |
| T044 | REPORT | 1 | 0 | 0 | 41 | 28 | `T44-slice-transfer-and-char3-decomposition-2026-11-18.md` |
| T045 | REPORT | 1 | 0 | 0 | 16 | 10 | `T45-transfer-lemma-d013-verdict-invariant-conditions-2026-11-18.md` |
| T046 | REPORT | 1 | 0 | 0 | 26 | 3 | `T46-learning-from-a-refutation-port-vs-affine-2026-11-18.md` |
| T047 | REPORT | 1 | 0 | 0 | 21 | 16 | `T47-graphs-what-if-not-a-stream-2026-11-21.md` |
| T048 | REPORT | 1 | 0 | 0 | 48 | 27 | `T48-gate-algebra-simultaneous-linearization-cancellation-2026-11-27.md` |
| T049 | REPORT | 1 | 0 | 0 | 24 | 14 | `T49-global-correctness-relation-2026-11-27.md` |
| T050 | REPORT | 1 | 0 | 0 | 14 | 5 | `T50-external-vpvnp-mechanism-and-boolean-transfer-2026-11-27.md` |
| T051 | REPORT | 1 | 0 | 0 | 10 | 6 | `T51-transfer-tests-external-mechanism-2026-11-27.md` |
| T052 | REPORT | 1 | 0 | 0 | 134 | 54 | `T52-functional-qe-degree-reduction-2026-11-27.md` |
| T053 | REPORT | 1 | 0 | 0 | 23 | 7 | `T53-formal-semantic-existential-qe-2026-11-27.md` |
| T054 | REPORT | 1 | 0 | 0 | 15 | 11 | `T54-graded-rees-deformation-boolean-ternary-2026-11-27.md` |
| T055 | REPORT | 1 | 0 | 0 | 16 | 9 | `T55-autoencoder-geometry-fibre-symmetry-2026-11-27.md` |
| T056 | REPORT | 1 | 0 | 0 | 7 | 7 | `T56-isolation-weight-sparsity-2026-11-27.md` |
| T057 | REPORT | 1 | 0 | 0 | 0 | 0 | `T57-oai-family379-synthesis-2026-11-28.md` |
| T058 | REPORT | 1 | 0 | 0 | 23 | 2 | `T58-hc-projection-vnp-and-mm-mechanism-2026-11-28.md` |
| T059 | REPORT | 1 | 0 | 0 | 25 | 8 | `T59-p-eq-np-consequences-and-integration-T48-T56-2026-11-28.md` |
| T060 | REPORT | 1 | 0 | 0 | 113 | 3 | `T60-gate-ideal-saturation-and-canonical-selector-algebra-2026-11-28.md` |
| T061 | REPORT | 1 | 0 | 0 | 18 | 3 | `T61-uniform-proof-attempt-architectures-2026-11-28.md` |
| T062 | REPORT | 1 | 0 | 0 | 30 | 6 | `T62-williams-computation-blocks-cost-accounting-2026-11-28.md` |
| T063 | REPORT | 1 | 0 | 0 | 5 | 3 | `T63-williams-repair-attempt-after-audit-2026-11-28.md` |
| T064 | REPORT | 1 | 0 | 0 | 1 | 0 | `T64-audit-register-and-verification-gate-2026-11-28.md` |
| T065 | REPORT | 1 | 0 | 0 | 10 | 1 | `T65-negative-results-and-review-audit-2026-11-28.md` |
| T066 | REPORT | 1 | 0 | 1 | 110 | 51 | `T66-compression-by-composition-algebras-2026-11-28.md` |
| T067 | REPORT | 1 | 0 | 1 | 35 | 23 | `T67-counterexample-driven-observable-space-construction-2026-11-28.md` |
| T068 | REPORT | 1 | 0 | 0 | 101 | 57 | `T68-structural-certificate-architecture-2026-11-28.md` |
| T069 | REPORT | 1 | 0 | 1 | 43 | 20 | `T69-masked-relational-invariants-2026-11-28.md` |
| T070 | REPORT | 1 | 0 | 1 | 17 | 13 | `T70-algebraic-residual-conservation-2026-11-28.md` |
| T071 | REPORT | 1 | 0 | 1 | 16 | 14 | `T71-recursive-sat-certificates-and-subroutine-composition-2026-11-28.md` |
| T072 | REPORT | 1 | 0 | 1 | 87 | 49 | `T72-formal-language-algebra-REGEX-001-2026-11-28.md` |
| T073 | REPORT | 1 | 0 | 1 | 76 | 48 | `T73-constructive-merge-level-elimination-2026-11-28.md` |
| T074 | REPORT | 1 | 0 | 1 | 28 | 18 | `T74-observational-factor-algebra-2026-11-28.md` |
| T075 | REPORT | 1 | 0 | 1 | 44 | 31 | `T75-ofa-literature-composition-2026-11-28.md` |
| T076 | REPORT | 1 | 1 | 1 | 142 | 89 | `T76-ofa-rsc-recursive-compression-2026-11-28.md` |
| T077 | REPORT | 1 | 0 | 1 | 56 | 34 | `T77-hac-heterogeneous-algebraic-composition-2026-11-28.md` |
| T078 | REPORT | 1 | 0 | 1 | 59 | 40 | `T78-gic-graph-interface-compression-2026-11-28.md` |
| T079 | REPORT | 1 | 0 | 0 | 21 | 14 | `T79-f2-closure-attempt-2026-11-28.md` |
| T080 | REPORT | 1 | 0 | 0 | 41 | 29 | `T80-joint-f2f4-compat-rank-2026-11-28.md` |
| T081 | REPORT | 2 | 0 | 0 | 23 | 23 | `T81-constructive-refutation-state-collision-2026-11-28.md` |
| T082 | REPORT | 1 | 0 | 0 | 63 | 49 | `T82-state-collision-target-controls-2026-11-28.md` |
| T083 | REPORT | 1 | 0 | 0 | 38 | 25 | `T83-graph-map-collision-generation-2026-11-28.md` |
| T084 | REPORT | 1 | 0 | 0 | 90 | 77 | `T84-singleton-isolation-decoder-closure-2026-11-28.md` |
| T085 | REPORT | 1 | 0 | 0 | 27 | 17 | `T85-status-ledger-T73-T84-2026-11-28.md` |
| T086 | REPORT | 1 | 0 | 0 | 43 | 31 | `T86-mathematical-overall-synthesis-2026-11-29.md` |
| T087 | REPORT | 1 | 0 | 1 | 41 | 35 | `T87-algebraic-register-machine-transfer-2026-11-29.md` |
| T088 | REPORT | 1 | 1 | 1 | 17 | 16 | `T88-triangular-state-degree-2026-11-29.md` |
| T089 | REPORT | 1 | 1 | 0 | 15 | 12 | `T89-lightcone-isolation-2026-11-29.md` |
| T090 | REPORT | 1 | 0 | 0 | 3 | 2 | `T90-mcsp-threshold-gap-CHMY-2026-11-29.md` |
| T091 | REPORT | 1 | 1 | 1 | 18 | 17 | `T91-generator-width-barrier-2026-11-29.md` |
| T092 | REPORT | 1 | 1 | 1 | 12 | 12 | `T92-joint-affine-elimination-2026-11-29.md` |
| T093 | REPORT | 2 | 1 | 2 | 15 | 13 | `T93-bingo-reconstruction-2026-11-29.md` |
| T094 | REPORT | 1 | 0 | 1 | 11 | 11 | `T94-vanishing-degree-Ds-2026-11-29.md` |
| T095 | REPORT | 1 | 0 | 0 | 6 | 4 | `T95-evasion-ledger-2026-11-29.md` |
| T096 | REPORT | 1 | 1 | 1 | 14 | 12 | `T96-aggregation-equivalence-countermodel-2026-11-29.md` |
| T097 | REPORT | 1 | 1 | 1 | 3 | 3 | `T97-implicit-rank-reconstruction-2026-11-29.md` |
| T098 | REPORT | 1 | 1 | 1 | 13 | 11 | `T98-witness-selector-proof-search-2026-11-29.md` |
| T099 | REPORT | 1 | 1 | 1 | 9 | 8 | `T99-permanent-in-colouring-system-2026-11-29.md` |
| T100 | MANDATE | 0 | 1 | 1 | 0 | 0 | `T100-OWNER-INTEGRATED-MANDATE-AND-PI-CHECK-2026-11-29.md` |
| T101 | REPORT | 1 | 1 | 1 | 6 | 4 | `T101-L4-one-occurrence-and-selector-fn-2026-11-29.md` |
| T102 | REPORT | 1 | 0 | 0 | 3 | 2 | `T102-theorem12-vs-HLT-2026-11-29.md` |
| T103 | REPORT | 1 | 0 | 0 | 3 | 2 | `T103-hrubes-thm7-and-EGLT-translation-2026-11-29.md` |
| T104 | REPORT | 1 | 0 | 0 | 3 | 2 | `T104-mod6-bbr-and-thm1-over-Z6-2026-11-29.md` |
| T105 | MANDATE | 0 | 1 | 1 | 0 | 0 | `T105-BLINDCORE-SIX-AND-PRIME-COUPLING-OWNER-2026-11-29.md` |
| T106 | MANDATE | 0 | 1 | 1 | 3 | 2 | `T106-DIRECT-DECISION-RESTRICTION-AND-ML-BOUND-OWNER-2026-11-29.md` |
| T107 | MANDATE | 0 | 1 | 1 | 3 | 2 | `T107-MINIMUM-AFFINE-BLINDNESS-LAW-OWNER-2026-11-29.md` |
| T108 | MANDATE | 0 | 1 | 2 | 6 | 6 | `T108-MABL-CLASSIFICATION-OWNER-2026-11-29.md` |
| T109 | MANDATE | 0 | 1 | 3 | 3 | 3 | `T109-MAOCL-FOUR-FAMILY-CLASSIFICATION-OWNER-2026-11-29.md` |
| T110 | MANDATE | 0 | 1 | 1 | 3 | 3 | `T110-ARITHMETIC-OBSTRUCTION-SPECTRUM-OWNER-2026-11-29.md` |
| T111 | MANDATE | 0 | 1 | 1 | 0 | 0 | `T111-PRIME-POWER-SENSITIVE-MINIMAL-CORE-OWNER-2026-11-29.md` |
| T112 | REPORT | 1 | 1 | 1 | 3 | 2 | `T112-instruction-level-calibration-2026-11-29.md` |
| T113 | MANDATE | 0 | 1 | 1 | 0 | 0 | `T113-UMSRL-UNIVERSAL-MODULAR-SPECTRUM-REALISATION-OWNER-2026-11-29.md` |
| T114 | MANDATE | 0 | 1 | 2 | 0 | 0 | `T114-UMSRL-CYCLIC-COMPRESSION-OWNER-2026-11-29.md` |
| T115 | MANDATE | 0 | 1 | 1 | 0 | 0 | `T115-MINIMUM-REALISATION-MODULAR-SPECTRA-OWNER-2026-11-29.md` |
| T116 | REPORT | 1 | 0 | 0 | 0 | 0 | `T116-maocl-universal-proof-and-mabl-verification-2026-11-29.md` |
| T117 | REPORT | 1 | 1 | 1 | 0 | 0 | `T117-diagonalisation-code-of-A-merge-2026-11-29.md` |
| T118 | REPORT | 1 | 1 | 1 | 0 | 0 | `T118-two-clocks-six-party-boolean-energy-2026-11-29.md` |
| T119 | REPORT | 1 | 0 | 2 | 0 | 0 | `T119-rooted-rank-two-determinant-char2-2026-11-29.md` |
| T120 | REPORT | 1 | 0 | 1 | 0 | 0 | `T120-hc-set-indicator-control-overlap-multilinearisation-2026-11-29.md` |
| T121 | REPORT | 1 | 0 | 1 | 0 | 0 | `T121-negative-controls-information-loss-energy-barriers-2026-11-29.md` |
| T122 | REPORT | 1 | 0 | 2 | 0 | 0 | `T122-transcript-lemma-syndrome-compression-2026-11-29.md` |
| T123 | REPORT | 1 | 0 | 1 | 0 | 0 | `T123-exptime-reverse-diagonal-2026-11-29.md` |
| T124 | REPORT | 1 | 0 | 0 | 0 | 0 | `T124-three-clock-quantified-boundary-reduction-2026-11-29.md` |
| T125 | REPORT | 1 | 0 | 1 | 0 | 0 | `T125-proof-systems-sat-speedup-exact-one-f3-2026-11-29.md` |
| T126 | REPORT | 1 | 0 | 0 | 0 | 0 | `T126-temporal-tableau-compression-2026-11-29.md` |
| T127 | REPORT | 1 | 0 | 1 | 0 | 0 | `T127-closure-mission-temporal-transition-complexity-2026-11-29.md` |
| T128 | REPORT | 1 | 0 | 0 | 0 | 0 | `T128-joint-compression-jump-diagonal-2026-11-29.md` |
| T129 | REPORT | 1 | 0 | 0 | 0 | 0 | `T129-barrier-consolidation-hard-prefix-gate-elimination-2026-11-29.md` |
| T130 | REPORT | 1 | 0 | 1 | 0 | 0 | `T130-teosc-affine-normal-form-linear-bound-2026-11-29.md` |
| T131 | REPORT | 1 | 0 | 2 | 0 | 0 | `T131-ucgrl-cut-rank-growth-regeneration-2026-11-29.md` |
| T132 | REPORT | 1 | 0 | 0 | 0 | 0 | `T132-ucrpml-structure-projection-materialization-2026-11-29.md` |
| T133 | REPORT | 1 | 0 | 2 | 0 | 0 | `T133-ctoc-krylov-rustedduck-reverse-transfer-2026-11-29.md` |
| T134 | REPORT | 1 | 0 | 5 | 0 | 0 | `T134-crgdl-cut-rank-growth-deceleration-2026-11-29.md` |
| T135 | REPORT | 1 | 0 | 4 | 0 | 0 | `T135-urmgl-or-aggregation-overlay-levels-2026-11-29.md` |
| T136 | REPORT | 1 | 0 | 2 | 0 | 0 | `T136-uliccl-link-independence-information-bound-2026-11-29.md` |
| T137 | REPORT | 1 | 0 | 1 | 0 | 0 | `T137-exact-one-coupling-twin-refutation-2026-11-29.md` |
| T138 | REPORT | 1 | 0 | 8 | 0 | 0 | `T138-exact-one-residual-closure-degree-transfer-2026-11-29.md` |
| T139 | IN_T138 | 0 | 0 | 3 | 0 | 0 | `T138-exact-one-residual-closure-degree-transfer-2026-11-29.md` §1 Z. 5–10; weiter in T144 Z. 54, T145, T146 |
| T140 | REPORT | 1 | 0 | 2 | 0 | 0 | `T140-exact-one-compressed-certificate-verification-2026-11-29.md` |
| T141 | REPORT | 1 | 0 | 3 | 0 | 0 | `T141-exact-projection-self-completion-limits-2026-11-29.md` |
| T142 | IN_T141 | 0 | 0 | 3 | 0 | 0 | `T141-exact-projection-self-completion-limits-2026-11-29.md` Z. 10–76 (Skript Z. 12) |
| T143 | ABORTED | 0 | 0 | 2 | 0 | 0 | Owner-Stopp 2026-11-29 (Solververgleiche); `T144-annihilator-self-completion-exact-one-2026-11-29.md` Z. 9; Nachfolger T144 |
| T144 | REPORT | 1 | 0 | 2 | 0 | 0 | `T144-annihilator-self-completion-exact-one-2026-11-29.md` |
| T145 | REPORT | 1 | 0 | 2 | 0 | 0 | `T145-subspace-rules-verification-demand-driven-2026-11-29.md` |
| T146 | REPORT | 1 | 0 | 2 | 0 | 0 | `T146-linear-triple-rule-reproduction-demand-generator-2026-11-29.md` |
| T147 | REPORT | 1 | 0 | 5 | 0 | 0 | `T147-hull-centers-space-coupling-2026-11-29.md` |
| T148 | REPORT | 1 | 0 | 4 | 0 | 0 | `T148-multi-center-coupling-delta-identity-types-2026-11-29.md` |
| T149 | REPORT | 1 | 0 | 6 | 0 | 0 | `T149-temporary-centers-degree-2026-11-29.md` |
| T150 | REPORT | 1 | 0 | 12 | 0 | 0 | `T150-recursive-nonlinear-self-completion-2026-11-29.md` |
| T151 | REPORT | 1 | 0 | 6 | 1 | 1 | `T151-cross-characteristic-self-completion-2026-11-30.md` |
| T152 | REPORT | 1 | 0 | 0 | 1 | 1 | `T152-temporal-algebraic-complexity-conservation-law-2026-11-30.md` |
| T153 | REPORT | 1 | 0 | 0 | 8 | 8 | `T153-four-clock-temporal-conservation-uniform-diagonalization-2026-11-30.md` |
| T154 | REPORT | 1 | 0 | 0 | 8 | 8 | `T154-final-closure-nonrelativizing-temporal-transfer-2026-11-30.md` |
| T155 | REPORT | 1 | 0 | 0 | 0 | 0 | `T155-three-clock-sound-quantified-representation-2026-11-30.md` |
| T156 | REPORT | 1 | 0 | 0 | 0 | 0 | `T156-unrestricted-tableau-representation-2026-11-30.md` |
| T157 | REPORT | 1 | 0 | 0 | 0 | 0 | `T157-dependency-driven-extension-operator-2026-11-30.md` |
| T158 | REPORT | 1 | 0 | 0 | 0 | 0 | `T158-residual-function-law-2026-11-30.md` |
| T159 | REPORT | 1 | 0 | 0 | 0 | 0 | `T159-shared-algebraic-generators-certified-access-2026-11-30.md` |
| T160 | REPORT | 1 | 0 | 0 | 0 | 0 | `T160-temporal-exact-one-certificates-2026-11-30.md` |
| T161 | REPORT | 1 | 0 | 0 | 0 | 0 | `T161-local-forcing-certificates-2026-11-30.md` |
| T162 | REPORT | 1 | 0 | 0 | 0 | 0 | `T162-relational-forcing-certificates-2026-11-30.md` |
| T163 | REPORT | 1 | 0 | 0 | 0 | 0 | `T163-diagonal-machine-relational-certificates-2026-11-30.md` |
| T164 | REPORT | 1 | 0 | 0 | 0 | 0 | `T164-event-representation-last-access-2026-11-30.md` |
| T165 | REPORT | 1 | 0 | 0 | 0 | 0 | `T165-interval-interface-algebra-2026-11-30.md` |
| T166 | REPORT | 1 | 0 | 0 | 0 | 0 | `T166-oblivious-sweep-event-string-2026-11-30.md` |
| T167 | REPORT | 1 | 0 | 0 | 0 | 0 | `T167-temporal-integration-tt-rank-NE-2026-11-30.md` |
| T168 | REPORT | 1 | 0 | 0 | 0 | 0 | `T168-joint-event-tensor-hashlife-linearisation-2026-11-30.md` |
| T169 | REPORT | 1 | 0 | 0 | 0 | 0 | `T169-tt-refutation-universality-circuit-consequence-2026-11-30.md` |
| T170 | REPORT | 1 | 0 | 0 | 0 | 0 | `T170-boolean-quotients-observation-compatibility-2026-11-30.md` |
| T171 | REPORT | 1 | 0 | 0 | 0 | 0 | `T171-acceptance-vs-trace-universality-2026-11-30.md` |
| T172 | REPORT | 1 | 0 | 0 | 0 | 0 | `T172-backward-algebraic-refutation-lfc-duality-2026-11-30.md` |
| T173 | REPORT | 1 | 0 | 0 | 0 | 0 | `T173-F3-coefficient-extraction-OBL-Omega-2026-11-30.md` |
| T174 | REPORT | 1 | 0 | 0 | 0 | 0 | `T174-F3-delta-contraction-three-faces-2026-11-30.md` |
| T175 | REPORT | 1 | 0 | 0 | 0 | 0 | `T175-telescoping-acceptance-identity-point-dichotomy-2026-11-30.md` |
| T176 | REPORT | 1 | 0 | 0 | 0 | 0 | `T176-exact-algebraic-temporal-aggregation-2026-11-30.md` |
| T177 | REPORT | 1 | 0 | 0 | 0 | 0 | `T177-temporal-closure-rank-inductive-invariants-2026-11-30.md` |
| T178 | REPORT | 1 | 0 | 0 | 0 | 0 | `T178-temporal-activation-rank-normalisation-2026-11-30.md` |
| T179 | REPORT | 1 | 0 | 0 | 0 | 0 | `T179-bidirectional-invariants-boundary-block-checks-2026-11-30.md` |
| T180 | REPORT | 1 | 0 | 0 | 0 | 0 | `T180-exact-semantic-cut-reduction-2026-11-30.md` |
| T181 | REPORT | 1 | 0 | 0 | 0 | 0 | `T181-relational-affine-cut-reduction-2026-11-30.md` |
| T182 | REPORT | 1 | 0 | 0 | 0 | 0 | `T182-invariants-parametrise-acceptance-certificate-2026-11-30.md` |
| T183 | REPORT | 1 | 0 | 0 | 0 | 0 | `T183-global-acceptance-certificate-construction-2026-11-30.md` |
| T184 | REPORT | 1 | 0 | 1 | 0 | 0 | `T184-maltsev-closure-colourings-2026-11-30.md` |
| T185 | REPORT | 1 | 0 | 1 | 0 | 0 | `T185-hierarchical-colour-families-terminated-2026-11-30.md` |
| T186 | REPORT | 1 | 0 | 1 | 0 | 0 | `T186-acceptance-observable-algebra-2026-11-30.md` |
| T187 | REPORT | 1 | 0 | 1 | 0 | 0 | `T187-escalating-graph-decision-stabilisation-2026-11-30.md` |
| T188 | REPORT | 1 | 0 | 1 | 0 | 0 | `T188-event-driven-semantic-saturation-D_U-2026-11-30.md` |
| T189 | REPORT | 1 | 0 | 0 | 0 | 0 | `T189-inductive-invariants-certified-substitution-2026-11-30.md` |
| T190 | REPORT | 1 | 0 | 0 | 0 | 0 | `T190-direct-decision-route-2026-11-30.md` |
| T191 | REPORT | 1 | 0 | 1 | 0 | 0 | `T191-time-separation-graph-operations-2026-11-30.md` |
| T192 | REPORT | 1 | 0 | 0 | 0 | 0 | `T192-adaptive-compression-squaring-circuits-2026-11-30.md` |
| T193 | REPORT | 1 | 0 | 0 | 0 | 0 | `T193-decision-equivalent-structures-depth-access-2026-11-30.md` |
| T194 | REPORT | 1 | 0 | 0 | 0 | 0 | `T194-consequences-of-a-polytime-SAT-algorithm-2026-12-01.md` |
| T195 | REPORT | 1 | 0 | 0 | 0 | 0 | `T195-access-problems-witness-classes-2026-12-01.md` |
| T196 | REPORT | 1 | 0 | 0 | 0 | 0 | `T196-relational-existence-rustedduck-retransfer-2026-12-01.md` |
| T197 | REPORT | 1 | 0 | 1 | 0 | 0 | `T197-graph-covers-cycle-consistency-descent-2026-12-01.md` |
| T198 | REPORT | 1 | 0 | 1 | 0 | 0 | `T198-equilibrated-residual-certificates-2026-12-01.md` |
| T199 | REPORT | 1 | 0 | 1 | 0 | 0 | `T199-joint-matrix-reduction-exact-one-F3-2026-12-01.md` |
| T200 | REPORT | 1 | 0 | 0 | 0 | 0 | `T200-kernel-direction-elimination-unification-2026-12-01.md` |
| T201 | REPORT | 1 | 0 | 1 | 0 | 0 | `T201-self-completion-identification-2026-12-01.md` |
| T202 | REPORT | 1 | 0 | 0 | 0 | 0 | `T202-joint-contraction-map-certificate-2026-12-01.md` |
| T203 | REPORT | 1 | 0 | 0 | 0 | 0 | `T203-cross-characteristic-coupling-in-joint-map-2026-12-01.md` |
| T204 | REPORT | 1 | 0 | 0 | 0 | 0 | `T204-joint-action-elimination-and-iteration-answers-2026-12-01.md` |
| T205 | REPORT | 1 | 0 | 1 | 0 | 0 | `T205-formula-transfer-law-joint-action-2026-12-01.md` |
| T206 | REPORT | 1 | 0 | 0 | 0 | 0 | `T206-scaled-machine-run-joint-elimination-owner-experiment-2026-12-01.md` |
| T207 | REPORT | 1 | 0 | 1 | 0 | 0 | `T207-observation-space-decision-relevant-action-2026-12-01.md` |
| T208 | REPORT | 1 | 0 | 0 | 0 | 0 | `T208-porting-lower-bounds-to-positive-1in3-2026-12-01.md` |
| T209 | REPORT | 1 | 0 | 1 | 0 | 0 | `T209-matroid-cut-consolidation-positive-1in3-2026-12-01.md` |
| T210 | REPORT | 1 | 0 | 0 | 0 | 0 | `T210-relational-existence-positive-1in3-2026-12-01.md` |
| T211 | REPORT | 1 | 0 | 1 | 0 | 0 | `T211-full-outer-join-xor-amo-positive-1in3-2026-12-01.md` |
| T212 | REPORT | 1 | 0 | 1 | 0 | 0 | `T212-cross-system-witnesses-cover-f2-colour-2026-12-01.md` |
| T213 | REPORT | 1 | 0 | 1 | 0 | 0 | `T213-overlap-order-rank-degree-communication-bounds-2026-12-01.md` |
| T214 | REPORT | 1 | 0 | 1 | 0 | 0 | `T214-residual-bound-plus-orbit-divisibility-witness-2026-12-01.md` |
| T215 | REPORT | 1 | 0 | 1 | 0 | 0 | `T215-bounds-before-join-factorised-profile-witnesses-2026-12-01.md` |
| T216 | REPORT | 1 | 0 | 0 | 0 | 0 | `T216-interface-separator-witness-interpolation-2026-12-01.md` |
| T217 | REPORT | 1 | 0 | 1 | 0 | 0 | `T217-fourier-weight-profiles-coset-weight-enumerator-2026-12-01.md` |
| T218 | REPORT | 1 | 0 | 1 | 0 | 0 | `T218-stream-index-time-graph-spectral-dirichlet-2026-12-01.md` |
| T219 | REPORT | 1 | 0 | 0 | 0 | 0 | `T219-black-hole-analogies-mapped-to-corpus-2026-12-01.md` |
| T220 | REPORT | 1 | 0 | 0 | 0 | 0 | `T220-dual-energy-bounds-potential-flow-witnesses-2026-12-01.md` |
| T221 | REPORT | 1 | 0 | 0 | 0 | 0 | `T221-energy-on-omega-blowup-width-combination-2026-12-01.md` |
| T222 | REPORT | 1 | 0 | 0 | 0 | 0 | `T222-approximate-potential-to-exact-invariant-2026-12-01.md` |
| T223 | REPORT | 1 | 0 | 1 | 0 | 0 | `T223-clause-projectors-spectral-polynomial-overlap-order-2026-12-01.md` |
| T224 | REPORT | 1 | 0 | 1 | 0 | 0 | `T224-periodic-linear-family-degree-vs-cost-2026-12-01.md` |
| T225 | REPORT | 1 | 0 | 1 | 0 | 0 | `T225-free-representation-cost-directed-energy-invariant-2026-12-01.md` |
| T226 | REPORT | 1 | 0 | 1 | 0 | 0 | `T226-gate-increment-energy-change-relation-2026-12-01.md` |
| T227 | REPORT | 1 | 0 | 1 | 0 | 0 | `T227-joint-self-completion-reduced-product-affine-hulls-2026-12-01.md` |
| T228 | REPORT | 1 | 0 | 1 | 0 | 0 | `T228-moment-bound-without-spectrum-chebyshev-2026-12-01.md` |
| T229 | REPORT | 1 | 0 | 1 | 0 | 0 | `T229-self-completion-with-fill-in-profiles-multifield-control-2026-12-01.md` |
| T230 | REPORT | 1 | 0 | 1 | 0 | 0 | `T230-integral-lattice-self-completion-index-bounded-closure-2026-12-01.md` |
| T231 | REPORT | 1 | 0 | 0 | 0 | 0 | `T231-hybrid-moment-overlap-bound-macwilliams-truncation-2026-12-01.md` |
| T232 | REPORT | 1 | 0 | 0 | 0 | 0 | `T232-backward-elimination-residual-lattice-closure-link-2026-12-01.md` |
| T233 | REPORT | 1 | 0 | 0 | 0 | 0 | `T233-deformation-interpolation-hierarchy-filter-2026-12-01.md` |
| T234 | REPORT | 1 | 0 | 1 | 0 | 0 | `T234-bidirectional-integral-self-completion-2026-12-01.md` |
| T235 | REPORT | 1 | 0 | 0 | 0 | 0 | `T235-pointwise-separation-intersection-of-invariants-2026-12-01.md` |
| T236 | REPORT | 1 | 0 | 1 | 0 | 0 | `T236-pointwise-vs-global-separation-brute-force-2026-12-01.md` |
| T237 | REPORT | 1 | 0 | 1 | 0 | 0 | `T237-universal-observation-closure-2026-12-01.md` |
| T238 | REPORT | 1 | 0 | 0 | 0 | 0 | `T238-address-length-on-D_U-cellwise-invariants-2026-12-01.md` |
| T239 | REPORT | 1 | 0 | 1 | 0 | 0 | `T239-finite-interface-obstructions-recursive-witness-composition-2026-12-01.md` |
| T240 | REPORT | 1 | 0 | 1 | 0 | 0 | `T240-clocked-control-model-unreached-code-backward-observations-2026-12-01.md` |
| T241 | REPORT | 1 | 0 | 1 | 0 | 0 | `T241-minimal-causal-cell-witnesses-enumeration-2026-12-01.md` |
| T242 | REPORT | 1 | 0 | 1 | 0 | 0 | `T242-support-law-exact-monomial-closure-2026-12-01.md` |
| T243 | REPORT | 1 | 0 | 1 | 0 | 0 | `T243-symbol-set-cell-certificates-2026-12-01.md` |
| T244 | REPORT | 1 | 0 | 1 | 0 | 0 | `T244-sparse-nonlinear-residual-time-compression-2026-12-01.md` |
| T245 | REPORT | 1 | 0 | 1 | 0 | 0 | `T245-last-write-event-algebra-tape-history-elimination-2026-12-01.md` |
| T246 | REPORT | 1 | 0 | 1 | 0 | 0 | `T246-control-trace-reset-parity-read-elimination-2026-12-01.md` |
| T247 | REPORT | 1 | 0 | 1 | 0 | 0 | `T247-interval-composition-partial-map-monoid-2026-12-01.md` |
| T248 | REPORT | 1 | 0 | 1 | 0 | 0 | `T248-guarded-symbol-bit-certificate-2026-12-01.md` |
| T249 | REPORT | 1 | 0 | 1 | 0 | 0 | `T249-universal-simulator-event-algebra-ikw-algebrization-2026-12-01.md` |
| T250 | NOT_CREATED | 0 | 0 | 0 | 0 | 0 | Inhalt in T171 Thm 171.1, T199, T200, T251 (Chat 2026-12-01) |
| T251 | REPORT | 1 | 0 | 0 | 0 | 0 | `T251-canonical-kernel-nullstellensatz-transfer-2026-12-01.md` |
| T252 | REPORT | 1 | 0 | 0 | 0 | 0 | `T252-equality-inheritance-quotient-copy-chain-projection-2026-12-01.md` |
| T253 | REPORT | 1 | 0 | 0 | 0 | 0 | `T253-sufficient-certificate-bounds-and-quotient-scopes-2026-12-01.md` |
| T254 | REPORT | 1 | 0 | 0 | 0 | 0 | `T254-implicit-refutation-format-diagonal-completeness-2026-12-01.md` |
| T255 | REPORT | 1 | 0 | 0 | 0 | 0 | `T255-recovered-mission-26-27-fragments-assessed-2026-12-01.md` |
| T256 | REPORT | 1 | 0 | 0 | 0 | 0 | `T256-targeted-hard-function-route-f-star-2026-12-01.md` |
| T257 | REPORT | 1 | 0 | 0 | 0 | 0 | `T257-synthesis-conditional-diagonal-theorem-open-statement-W-2026-12-01.md` |
| T258 | REPORT | 1 | 0 | 0 | 0 | 0 | `T258-additive-growth-stabilizer-quotient-exact-one-2026-12-01.md` |
| T259 | REPORT | 1 | 0 | 0 | 0 | 0 | `T259-evolutionary-self-completeness-stage-transitions-2026-12-01.md` |
| T260 | REPORT | 1 | 0 | 0 | 0 | 0 | `T260-dual-additive-growth-evolving-operator-library-2026-12-01.md` |
| T261 | REPORT | 1 | 0 | 0 | 0 | 0 | `T261-universal-rank-bound-and-asymptotic-boundary-2026-12-02.md` |
| T262 | REPORT | 1 | 0 | 0 | 0 | 0 | `T262-ub4-derived-by-structural-induction-2026-12-02.md` |
| T263 | REPORT | 1 | 0 | 0 | 0 | 0 | `T263-rank-surplus-and-ub4-equivalence-2026-12-02.md` |
| T264 | REPORT | 1 | 0 | 0 | 0 | 0 | `T264-recursive-rgb-space-composition-2026-12-02.md` |
| T265 | REPORT | 1 | 0 | 0 | 0 | 0 | `T265-owner-v13-verification-and-domination-branch-2026-12-02.md` |
| T266 | REPORT | 1 | 0 | 0 | 0 | 0 | `T266-owner-v14-verification-and-tt-counting-2026-12-02.md` |
| T267 | REPORT | 1 | 0 | 0 | 0 | 0 | `T267-expander-separation-signatures-vs-decision-2026-12-02.md` |
| T268 | REPORT | 1 | 0 | 0 | 0 | 0 | `T268-general-composition-law-and-algebraic-boundary-2026-12-02.md` |
| T269 | REPORT | 1 | 0 | 0 | 0 | 0 | `T269-xor-compensated-defect-representation-2026-12-02.md` |
| T270 | REPORT | 1 | 0 | 0 | 0 | 0 | `T270-effective-support-and-exact-cancellation-2026-12-02.md` |
| T271 | REPORT | 1 | 0 | 0 | 0 | 0 | `T271-primal-dual-xor-compensation-2026-12-02.md` |
| T272 | REPORT | 1 | 0 | 0 | 0 | 0 | `T272-v24-mathematical-integration-2026-12-02.md` |

## Nachtrag 2026-12-05: GitHub und Lean-Abdeckung

**GitHub `tonnestate/PNP-001-research` (main).** Das Repo enthält 90 Dateien:
- T268–T272 (byte-identisch mit `theory/`);
- V16 und V17;
- 3 Prüfskripte;
- `proofbook.jsonl`;
- 79 `proofstate`-Dateien.

T139, T142, T143 und T250 sind weder als Datei noch im Proofbook vorhanden (0 Treffer). T12 hat 3 Treffer im Proofbook, T14 einen. Auch im Repo `tonnestate/Zombie` gibt es keine Treffer.

**Lean-Abdeckung.**
- `lean/` enthält ausschließlich T273–T363.
- Für T001–T272 gibt es nur 12 thematische Dateien unter `formal/`, alle ohne sorry: ACC0L3, CutRank, ULICCL, temporal/{Jump, Temporal, Counting, TEOSC, TEOSCAffine}, wstar/{WStar, Blowup, WStarLower} und exactone/ExactOneEquiv.
- Damit ist der Bestand T001–T272 inhaltlich vorhanden, aber überwiegend **nicht Lean-geprüft**. Die Status dort sind Bericht-Status (VERIFIED/PROVED per Skript oder Handbeweis), keine formalen Beweise.

## Nachtrag 2: T12, T14, T250 geklärt (Owner-Recherche 2026-12-05, lokal gegengeprüft)

- **T12:** Der Inhalt steht im Bericht `theory/T0-barrier-synthesis-2026-11-17.md`, Abschnitt „## T12 — Boolean hardness magnification“ ab Z. 6 (lokal geprüft). Weitere Fundstellen: Proofbook #175 und Mechanismus #18484 (EXTERN, Export).
- **T14:** Wurde nie angelegt. Beleg: Proofbook #198 / Graphknoten PB:7e0851f1… mit „no final export, no T14“ (lokal im Graph geprüft).
- **T250:** Wurde nie als Bericht angelegt.
  - Die Truth-Table-Extraction steckt in `T171-acceptance-vs-trace-universality-2026-11-30.md` Z. 15, Theorem 171.1: OBL-166 ⇒ E ⊆ SIZE(2^{O(√N)}) (lokal geprüft).
  - Die Chatfassung „Exact-One-Architektur“ ist mit T199, T200 und T251 abzugleichen; diese Berichte sind lokal vorhanden.
- **Lücken nach Klärung:** Nur T139, T142 und T143 (Skripte ohne Bericht) bleiben.
- **Durchsuchbare Quelle ohne DuckDB:** der JSONL-Export `github.com/tonnestate/FruitStack-Eval/tree/555d3f57b380de476790e730f182cf2a34f8ae01/results/PNP-001-research-graph-export`.

## Nachtrag 3: T139, T142, T143 geklärt (Owner-Recherche 2026-12-05, lokal gegengeprüft)

- **T139:** In T138 §1 dokumentiert (Owner-Instanz n = 28, m = 21, d = 7, dim W₂ = 18, W₂ ∩ L = {0}, dim W₃ = 64, 1 ∈ W₃). Weiterentwickelt in T144 (Z. 54: 22 gezielte Kopplungen statt W₃) sowie in T145 und T146.
- **T142:** In T141 integriert; Skript und Ergebnis-JSON werden dort in Z. 12 genannt.
- **T143:** Per Owner-Anweisung abgebrochen; T144 Z. 9: „no results from it are used“. Nachfolger ist T144.

**Abschluss der Inventur.** Alle 272 Nummern sind zugeordnet. Keine Nummer gilt mehr als verloren. Einziger Rest: der Abgleich der T250-Chatfassung mit T199, T200 und T251 im Rahmen der inhaltlichen Zusammenführung.
