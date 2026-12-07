# PNP-001 Complete Proof Inventory (INTERN) — Stand 2026-12-05

Research freeze; nur Wiederherstellung. Datensätze: `VERIFIED-THEOREM-DEPENDENCIES.jsonl` (1 466 Zeilen; Feld `slice` A/B/C; 136 an der Primärquelle gelesen, Rest aus Registern übernommen `read_primary:false`). Teil D (T301–T363, Lean) als Tabelle in `recovery/D-T301-T363-lean.md`.

| Teil | Quelle | Datei | Datensätze |
|---|---|---|---|
| A | Proofbook (kanonisch 21 671 Zeilen), Proofstates, Forschungsgraph | `recovery/A-proofbook-graph.{jsonl,md}` | 230 (25 primär, 205 Graph-Kandidaten) |
| B | T000–T150, Manuskripte V12–V17, V22, V23, V26, V18/V19-Supplements | `recovery/B-T000-T150-manuscripts.{jsonl,md}` | 42 (alle primär) |
| C | T151–T300, Lean-Logs T273–T300 | `recovery/C-T151-T300.{jsonl,md}` | 1 194 (65 primär, 52 statuslose eingestuft, 1 077 Registerzeilen) |
| D | T301–T363, Lean-Inventar 100 Dateien | `recovery/D-T301-T363-lean.md` | Tabelle |

**Statusverteilung (alle 1 466):** BEWIESEN 772 · OFFEN 487 · BEDINGT 78 · WIDERLEGT 74 · EXTERN 48 · NOT_FOUND 7.

**Recovery-Zahlen 2026-12-03:** 64 Lean-bestätigt und 245 statuslos stimmen; „557 extrahiert“ nicht reproduzierbar (DRYRUN-SUMMARY: 529; Dry-Run nur T1–T272).

## Formale Verifikation — Befunde
- Kein Quell-Hash-Drift bei allen 78 geloggten Lean-Dateien.
- **T289_SpanCompensation:** `sorry` in `φ_aff` (Z. 87–99), Log rc=1 mit 2 Fehlern, obwohl der Header „kernel-verified“ sagt → **nicht verifiziert**.
- T287: `guarded_holds`, `decide_correct`, `witness_correct`, `gates_le` geprüft; `gates_le` ist nur die Formelungleichung, Entsprechung von `run` zur Schaltung nicht mechanisiert.
- 28 neuere Dateien (R5_Reach, T363_*, T306_BagCert, T359–T362, SAC_Soundness) ohne gespeichertes Log (in der Sitzung rc=0). `SHA256SUMS` deckt Logs ab T290 nicht ab.

## Quellenkorrekturen (an der Primärquelle bestätigt)
- T12 = seq 175 (EXTERN, T12-A/B OFFEN); T14 nie angelegt (seq 198 „no final export, no T14“).
- T139 nur in T138 §1 + `checks/T139*`; T142 in T141 aufgegangen; T143 abgebrochen (T144:9); T250 nie angelegt; einzige verwandte Quelle T171 Thm 171.1.
- S0217: Q-156fa9c912:S0217 = Streaming-Lemma; „decision-to-search“ nur Q-10bbdfaf2a:S0217. S0037: Review R1180 betraf anderes Lemma (zurückgenommen G0024, zählt aber noch in `validations`); echter O(U·S)-Satz: SURVIVED R1551; frühester Eintrag 21.11. 18:39.
- E2 = Q-0b7da33369:S0011, Spec: „no transfer to online reconstruction or P vs NP is claimed“.
- Graph: „61 ungenutzte Lückenschlüsse“ = Exporter-Artefakt (tatsächlich 0); 2 180 Obligationen alle OPEN.
- Proofbook seq 10055 (S0037+E2+S0036 ⇒ QE* ≤ L*) durch 17337/17409 korrigiert.
