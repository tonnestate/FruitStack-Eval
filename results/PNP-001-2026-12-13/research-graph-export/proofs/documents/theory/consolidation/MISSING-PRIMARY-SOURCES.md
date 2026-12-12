# Missing Primary Sources (INTERN) — 2026-12-05

Trennung: **nicht zugänglich** ≠ **mathematisch fehlend**.

## A. Mathematisch nie vorhanden (kein Beweis existiert)
| Kennung | Befund | Beleg |
|---|---|---|
| T14 | nie angelegt | Proofbook seq 198 |
| T143 | abgebrochen, nicht verwendbar | T144:9; `checks/T143.out` 0 Byte |
| T250 | nie angelegt; Form „(B) ⇒ E ⊆ SIZE(2^{o(m)})“ nirgends | nur T171 Thm 171.1 verwandt |
| E2 in Form O(NUS)+CC(D) | nur im Tool-Call eines Agenten | raw_events 4c1381ca29ad |
| Exact-One-Transfer von S0036/S0037/E2 | keine Quelle behauptet ihn | E2-Spec wörtlich |
| T289 `φ_aff` | Beweis unvollständig (`sorry`) | lean/T289:87–99 |

## B. Nicht lokal zugänglich (Text existierte/existiert anderswo)
| Quelle | Stand |
|---|---|
| Manuskripte V1–V11, V20, V21, V25 | fehlen lokal und beim Owner (V18/V19 Supplements und V23 seit 2026-12-05 hochgeladen, registriert: sha 543fc8a5…, 15db3fd0…, 0cb9e93b…) |
| V26 im Repo | nur Upload-PDF + flüchtige Textkopie `scratchpad/v26.txt` (d7b845fe…) |
| Prüfskripte T139, T142 (`checks/T142_adaptive_self_completion.py`) | Rechnung in T138/T141 erhalten; Skript separat nicht geprüft |
| Levin 1973 Thm 2 (T259.1) | **GESCHLOSSEN 2026-12-05:** L. A. Levin, Universal Sequential Search Problems, Probl. Inf. Transm. 9(3) (1973) 265–266; Original-PDF https://www.karlin.mff.cuni.cz/~krajicek/levin.pdf — Thm 2 vom Owner im Originaltext geprüft. Status: Owner-geprüft (ZITAT erst nach PI-Lektüre) |
| Lauria–Nordström, Alekhnovich–Razborov, Bova et al., Lichter–Pago | EXTERN; LN-Volltext vom Placement-Agenten gelesen |

## C. Durch Anbieter-Sicherheitssperre eingeschränkt
| Betroffen | Wirkung | Mathematische Pflicht |
|---|---|---|
| Recovery-Agent D (T301–T363) | Agent abgebrochen; vom PI auf Satz-/Obligationsebene nachgeholt | keine — alle T301–T363-Sätze und Obligationen erfasst (`recovery/D-T301-T363-lean.md`); nur ein fachfremdes Anwendungsbeispiel in T360 nicht wiedergegeben, für keine Obligation nötig |

## D. Nachzuholende reine Prüfarbeit (keine Forschung)
- Hash-Logs für die 28 ungeloggten Lean-Dateien; `SHA256SUMS` ab T290 ergänzen.
- 1 077 Registerzeilen T151–T272 gegen Primärtexte stichproben (bisher `read_primary:false`); T264–T267 im Volltext.

## Abgleich mit dem ChatGPT-Quellenbericht (2026-12-05, lokal geprüft, nur lesend)
| Punkt | ChatGPT | Lokaler Beleg | Status |
|---|---|---|---|
| Proofbook 5309 doppelt, 5333 fehlt | behauptet | `proofbook.seq21671.frozen.jsonl`: 21 671 Zeilen, seq 5309 ×2, Lücke 5332→5334, max 21671 | BESTÄTIGT (Nummerierungsfehler, kein fehlender Teil) |
| 12 ältere Lean-Dateien | „lokalisiert, kein sorry“ | alle 12 unter `/var/lib/pnp001-graph-sync/repo/results/PNP-001-research-graph-export/reviews/formal/*/`; grep `sorry|admit`: 0 Treffer | BESTÄTIGT (Quelltextprüfung, kein Kernel-Lauf) |
| S0033 | „Q-f1e058b72f:S0033, Satz CC(F) ≤ NU+D“ | Knoten existiert; `math_status=CLAIMED`, `evidence_status=INSUFFICIENT_EVIDENCE`, Selbstbezeichnung „bookkeeping-level, not progress“; 18 Knoten tragen Label S0033 | Kennung BESTÄTIGT; **kein Satz**, sondern behauptetes Lemma; nicht auf dem R-Weg |
| T139/T142 Prüfskripte | „fehlen“ | `checks/T139_closure_stages.py` + `_results.json` + `T139.out`; `checks/T142_adaptive_self_completion.py` + `_results.json` + `T142.out`; im Snapshot enthalten | GESCHLOSSEN |
| E2 | „nicht lokalisiert“ | E2 = `Q-0b7da33369:S0011` (README-RECOVERY.md) | GESCHLOSSEN |
| GitHub „nur zwei Commits, 2. Dez.“ | main gelesen | Snapshot liegt auf Branch `recovery-2026-12-05`, Commit 31d7527 | Bericht sah nur `main` |
| V22 | gefunden | `manuscript/PNP-001-V22-owner-2026-12-02.pdf` + Upload `06ac4e2f-…V22_Paper_EN.pdf` | lokal vorhanden |
| V24, V25 | „als PDF in der Dateibibliothek“ | nicht lokal (V24 nur als Integration T272) | OFFEN: Upload nötig |
| V20, V21 | nicht gefunden | nicht gefunden | OFFEN |
| T250 | Vorschlag (B) ⇒ E ⊆ SIZE(2^{o(m)}), kein Bericht | deckt sich mit seq 198-Befund „nie angelegt“ | GESCHLOSSEN als „nie angelegt“; nicht in die Hauptkette |

## Nachtrag 2026-12-05 (Owner-Uploads, lokal geprüft)
| Punkt | Beleg | Status |
|---|---|---|
| V20 | `manuscript/owner-uploads-2026-12-05/PNP-001_V20_Paper_EN.pdf` (188 015 B, sha256 9cc94b5a…), Titel „Evolutionary Universal Blow-Up Hypergraphs…“, 2. Dez. 2026 | GESCHLOSSEN |
| V21 | ebd. `PNP-001_V21_Paper_EN.pdf` (459 093 B, 96639df1…) + `.md` (56 061 B, c4174e63…); gleicher Titel, ≈ +200 Wörter gegenüber V20; Thm 6.3, Prop 8.1, 8.2 in beiden | GESCHLOSSEN |
| V23 (erneut) | sha256 identisch mit Upload 86d11520 | Duplikat, nichts Neues |
| Nicht verwechseln | `manuscript/PNP-001_EXPTIME_Temporal_Complexity_Paper_v0.20/.21.md` ist eine andere Versionsreihe | Hinweis |
| E2 doppeldeutig | (a) Streaming-Unrolling `Q-0b7da33369:S0011`, Review R1090 SURVIVED_REVIEW (Owner-Angabe); (b) T95-Ledger E2 = T84 Thm 1/3, lineare Zustandsschranke S ≥ N, nichtlineare Übertragung MT OFFEN (`theory/T95-evasion-ledger-2026-11-29.md:7`, lokal bestätigt) | beide identifiziert; Bezug je Kontext angeben |
| Weiter offen | V24/V25 nur in der ChatGPT-Bibliothek (V25 als .md); V1–V3; graph-duckdb und Desk-Proofstates nicht exportiert (Größe) | OFFEN |

## Final archive 2026-12-05 (pushed to branch `recovery-2026-12-05`)
| Point | Status |
|---|---|
| V24, V25 | CLOSED — `manuscript/owner-uploads-2026-12-05/` (PDF+MD, "Version 24"/"Version 25", 2 Dec 2026) |
| V20, V21 | CLOSED (see above) |
| Research graph | CLOSED — lossless parquet export `archive/graph/` (29 tables, rowcount+rowhash identical) |
| Desk proofstates | CLOSED — `archive/desk/` (tar.zst parts, inventory, original per-file SHA256SUMS) |
| Secondary proofbook | CLOSED — `archive/cherryme-ledger/p_vs_np.jsonl` (658 rows; 5 rows after 2026-12-02 → anomaly, writer unknown) |
| V1–V3 | **OPEN** — not found in the file system, upload directories, git history of the export repo, or the proofbook (earliest local: V10, V12–V17; `PAPER-BASIS-BLOWUP-v4.0`) |
