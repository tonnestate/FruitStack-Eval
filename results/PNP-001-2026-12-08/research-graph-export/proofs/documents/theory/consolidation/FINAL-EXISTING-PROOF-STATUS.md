# Final Existing-Proof Status (INTERN) — 2026-12-05

**Ergebnis der vollständigen Wiederherstellung:** Im gesamten zugänglichen Bestand (Proofbook 21 671 Zeilen, Graph, 393 Theoriedateien, 100 Lean-Dateien, V12–V17, V18/V19, V22, V23, V26) gibt es **keine etablierte vollständige Implikationskette** zu polynomieller SAT-Zeugenrekonstruktion oder zu P = NP; ebenso keine zu P ≠ NP. Keine Proofbook-Zeile behauptet eine solche Kette; V23 und V26 Prop 8.2 nennen die uniforme Entscheidung ausdrücklich offen.

## Established (in Quellen bewiesen)
- R-Weg-Gerüst R1–R4 (Uhr-Entscheidung, Semantikerhaltung/Zeugenrückgewinnung, ≤ n Commitments, free_commit) — FINAL-PROOF-CHAIN-STATUS.
- Abstrakter Erreichbarkeitssatz `R5.reach_final` (Lean).
- Portfolio-Satz (verzahnte Ausführung mit bewiesener Uhr) — elementar.
- Polynomielle Rekonstruktion auf den Klassen in RECONSTRUCTION-COVERAGE-REGISTER §1.
- V26 Prop 8.2: P=NP ⇔ Klasse C poly ⇔ Positive Exact-One poly (Äquivalenz).
- BRL für den Zyklus ohne CSPLIT bedingt widerlegt (Lemma Ü, prototype 0.82); betrifft nur den Widerlegungsweg.

## Proposed (Verbindungen, nicht in Quellen bewiesen)
- Dass die Klassen aus §1 gemeinsam alle erfüllbaren Instanzen abdecken.
- Dass S0036/S0037/E2 (Streaming) auf Exact-One übertragbar sind.
- T250 (nie angelegt).

## Die offenen Pflichten, auf eine reduziert
- **R5 / Portfolio-Abdeckung** (eine Aussage in äquivalenten Formen: T349-Registerschranke, T359-Präfix-Orakel, T360 β, T361 φ-Lücke, T362 Selektionsvektor, R5_reach). Jede hinreichende Form hat die Stärke von P = NP.
- **OBL-Ω** gehört zum Separationsweg: OBL-Ω ⇒ P ≠ NP (T183:52). **R5 und OBL-Ω können nicht beide gelten**; ein Programm, das beide schließen will, ist widersprüchlich. Es ist genau eine Richtung zu wählen.

## Nicht als Pflicht geführt
MI-21 (stark), BRL, universelle Hull-Exaktheit, CSPLIT-Vollständigkeit, UNSAT-Zertifikate, Tensor-/Rangkompression, Modellzählung, Exponentenangabe.

## Formale Mängel
T289 `φ_aff` (`sorry`, rc=1); 28 Lean-Dateien ohne gespeichertes Log.
