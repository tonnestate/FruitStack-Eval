# Cross-Layer-Konsolidierung — Index und Bilanz (INTERN, nicht veröffentlichen)

Stand 2026-12-05. Diese Datei ist der Index; die Zeilen mit allen Pflichtfeldern (Aussage mit Quantoren, Quelle, Gegenbeispiel mit Beweis, Mechanismus, Landau, formaler Status, Verbindungen) stehen in den Teildateien.

| Teil | Datei | Schichten | Zeilen |
|---|---|---|---|
| A | `CROSS-LAYER-A-GRAPH-MATROID-PROOF-2026-12-05.md` | Graph, Hypergraph, Matroid/Port, Beweiskomplexität, Tensor/Quanten | 16 (G1–G5, H1–H2, M1–M3, P1–P2, Q1–Q5) |
| B | `CROSS-LAYER-B-TENSOR-ALGEBRA-SAT-2026-12-05.md` | Cut-Rang, Algebra, Körper/Charakteristiken, XOR, SAT, UNSAT; historische Tabellen | 25 (B1–B25) + 27 historische |
| C | `CROSS-LAYER-C-EVOLUTION-CONTRACTION-2026-12-05.md` | Evolution/Graphgesetze, Verifikation, Kontraktion/Elimination, Diagonalisierung | 27 |
| Register | `STRUCTURAL-NOT-NECESSITY-REGISTER-2026-12-05.md` | Manuskriptentwurf | 23 |
| Beweissystem | `PROOF-SYSTEM-PLACEMENT-2026-12-05.md` | Einordnung des Operatorzyklus | Lemma Ü: confirmed ohne CSPLIT, kill mit CSPLIT (`REFUTER-LEMMA-U-2026-12-05.md`) |

**Logische Grenze.** Jede Zeile widerlegt höchstens einen Schluss „Struktur X ⇒ Aufwand Y“. Keine Zeile liefert Hinlänglichkeit. BRL (`FINAL-PROOF-CHAIN-STATUS-2026-12-05.md`) bleibt OFFEN.

## Duplikate über die Teile

- T31 Thm C2 (Tseitin auf Expandern) = A-Q1 = B-B4. Einzige Familie mit nichttrivialer Entscheidung (Parität). S = 2^{Ω(n)} Kontraktionszwischengröße, T = O(n³) Gauß. BEDINGT (Grohe–Marx, Markov–Shi EXTERN), kein Lean.
- T267 Thm 267.4 = A-H1 = Register 22. V26 Thm 4.1 = Register 2 (am 2026-12-05 gegen `scratchpad/v26.txt` gelesen).
- T48: B-B7 (Thm 4 vs. Thm 8.1) und Register 19 (Linearisierung, Polarrang 2s) nutzen dieselbe Quelle, aber verschiedene Aussagen; kein Duplikat.

## Stärkste Familienbelege (S = 2^{Ω(n)}, T = O(n^k))

1. T31 Thm C2 — nichttriviale Entscheidung, BEDINGT.
2. T48 Thm 4 vs. Thm 8.1 — IPS-Zertifikat O(s) gegen ≥ 2^{n−O(log n)} Stücke; Prüfung randomisiert (coRP), nur Form E∧¬E.
3. V17 Prop 9.20 + T272 Cor 3.1 — Zählen in O(n²) Bitoperationen, Lean teilweise (`C_T272.trace_lucas`); Entscheidung trivial.
4. DNNF-Familie H_G (T363 §23.22, Register 23) — Lean `T363_DnnfFamily`; Entscheidung trivial.
5. Alle übrigen Familien (T267, V26 Thm 4.1, B1/B2, B15, B16, B21) haben triviale Entscheidung.

## Gelöst vs. ungelöst (Vereinigung A §„Gelöst“, B §2, C §4)

**Gelöst:** 13 historische SAT/UNSAT-Zeilen (B §2); §20.4-Rest durch `split_commit`; Hull-Closure-Gegenbeispiel absorbiert (`T363HC.new_affine`); D-020 (2-SAT-Kontrolle) widerlegt „Nicht-Port ⇒ superpolynomiell“.

**Teilweise:** 8 historische Zeilen (B §2); 34 SAC-Instanzen (FORCE2 8 widerlegt, 7 Stall, 4 Timeout, 15 nicht gelaufen; polarer Zyklus nicht gelaufen).

**Ungelöst — die Notwendigkeit besteht weiter:**
- §23.16 Momenten-Gegenbeispiel (retract3); AND-Pivot darauf nicht geprüft.
- Iterierter Grad-2-PC für UNSAT: F16 PC-Grad 3, Lauria–Nordström-Transfer Ω(n) (BEDINGT).
- #IS auf Expandern (T1 Satz 4, nur Zählen).
- T199 R3: Kontraktion wirkungslos auf zwillingsfreien Matrizen.
- Ring-Lift für Auslöschung nötig (T270, Lean `boolean_rigidity`).
- PB seq 18299: an P = L gebunden, keine echte Widerlegung.
- ν₀ = 32 bei n300 an Cl-Stalls (T363 §23.13) — Evidenz gegen BRL in der jetzigen Operatorklasse.

## Übergang Separation → Konstruktion

T257 (2026-12-01) ist die letzte Separationssynthese; T261 §0 (2026-12-02) der Wechsel zur Konstruktion (C §5).

## Korrekturen an Owner-Angaben (gesammelt)

- Port-Kontrolle heißt D-020; D-013 ist der Port-Satz (bleibt bewiesen). T45 ist die D-013-Transferakte, nicht T46.
- V26 Thm 6.2 zählt in O*(2^h), polynomiell nur bei h = O(log n) (V26 Z. 679–700).
- Die Zähltafel #F = 2^{n−mk}(2^k−1)^m steht nirgends wörtlich; sie ist der Fall d_D = 0 von V17 Thm 9.55 / T271 Thm 271.2.
- „Vier Graphgesetze“: keine benannte Vierergruppe; T189 §2 nennt fünf Operationen.
- „Iterierter PC“ steht nur im Proofbook (seq 3778, 3822, 3849, 3860) und ist ein negativer Befund.
- T227/T230-Zeitform ist zirkulär (polynomiell nur unter P = NP).
- Arvind–Guruswami ist eine Laufzeitaussage, keine widerlegte Notwendigkeit.

## Offen

- REFUTE-first-Prüfung der rekonstruierten Zeilen durch frischen Kontext (nicht ausgeführt).
- PROOF-SYSTEM-PLACEMENT einarbeiten, sobald fertig.
- V26 dauerhaft als Quelldatei ablegen (bisher nur flüchtige Scratchpad-Kopie).
