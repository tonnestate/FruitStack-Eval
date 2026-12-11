# Recovery B: T000–T150 und Manuskripte (2026-12-05)

Forschungsstopp eingehalten: nur gelesen, keine neuen Beweise, keine Originaldatei geändert. Datensätze: `B-T000-T150-manuscripts.jsonl` (42 Zeilen, jq-valide, alle `read_primary: true`).
Für T000–T150 außerhalb der Pflichtliste gelten weiter `../REGISTER-T000-T272-2026-12-05.md` und `../BLOCK-T*.md`. Hier steht nur, was dort für die 9 Felder fehlte.

## Ergebnis
- **T139, T142, T143:** Es gibt keinen eigenen Bericht (NOT_FOUND).
  - T139: Die Rechnung steht in T138 §1 Z. 9–10, dazu `checks/T139*`.
  - T142: In T141 integriert; der Satz ist die Ω(N)-Weitenschranke nur für die Mechanismusklasse M.
  - T143: Vom Owner abgebrochen, laut T144 Z. 9 wird nichts davon verwendet. `checks/T143.out` hat 0 Byte.
- **T127:** T127.A „B ⇒ U* ∉ FP ⇒ P≠NP“ ist BEDINGT. T127.B(b) und H127.1 sind OFFEN. Das Lemma ist als Lean-Datei `formal/temporal/Temporal.lean` vorhanden. In `audits/lean-*` gibt es dafür kein Hash-Log.
- **T144:** Die Soundness ist BEWIESEN; die Grenze (dynamisches PC vom Grad ≤ 3) ist BEDINGT auf A–R. Beides betrifft nur die UNSAT-Seite.
- **T146:** Regel und vollständiger Bedarfsgenerator sind BEWIESEN; ebenfalls nur UNSAT-Seite.
- **T84:** Thm 1 und Thm 3 sind BEWIESEN (Autor). MT ist OFFEN. R5 bedeutet dort MCSP-Decodierung, nicht das R5 des Briefs.
- **T60:** Der Saturationssatz ist BEWIESEN; LexAvoid ist FP^{Σ2}-vollständig.
- **T4/T65:**
  - T4: Δ = #φ. Die zweite Involution ι liefert SAT(φ) als vorzeichenfreien Kern; der Satz „Zeile 91“ ist WIDERLEGT.
  - T65: Keine der 32 Widerlegungen beweist eine allgemeine Unmöglichkeit.
- **T12:** EXTERN (Magnifikation, Lokalitätsbarriere). T12-A und T12-B sind OFFEN. Quelle: `T0-barrier-synthesis` Z. 6–18.
- **Decision→Search:** Nur der Standardweg über Selbstreduzierbarkeit unter P=NP ist belegt (T49 Lemma 2, T59 C1). V26:776 sagt ausdrücklich, dass die Zählevaluatoren beim Fixieren von Variablen ihre Parameter nicht erhalten.

## Manuskripte: Sätze zu Zeugen, Kosten und Implikationsketten
- **V17 Thm 9.13** (Z. 836, wortgleich ab V5 bis V17): BEWIESEN, mit explizitem Zeugen. Gilt nur für eine Pfadfamilie.
- **V17 S_g = 2^{d0−R_g}** (Z. 1931–1972): bedingtes Raten-Kriterium. R_g = d0 mit polynomieller Arbeit ist Voraussetzung, nicht Ergebnis.
- **V17 (AA) ⇒ P=NP:** Laut §11.2.1 ist das äquivalent zum Ziel. Die Endlich-Bereich-Erreichung ist bewiesen, aber exponentiell.
- **V17 Thm 11.5** (Z. 2098): Der Block ist in V12, V14, V16 und V17 md5-gleich. Er ist BEWIESEN als Rahmen. Nach Prop 11.8 gilt: UB-4 für alle Läufe ⇔ Polynomialzeit, also ein reines Zertifikatformat.
- **V17 Prop 11.6/11.7:** Ein Portfolio-Gerüst ist etabliert. Zweige 1–3 sind polynomiell, mit Zeuge und Lifting. Zweig 4 ist ein exponentieller Coset-Strom.
- **V17 Thm 9.41:** Die Kette CSP(0x16) ∈ P ⇔ es gibt eine zulässige Klasse mit polynomiellem Leerheitstest.
- **V26:**
  - Zweige mit Zeugen: Thm 3.3, Prop 3.4/3.5, Thm 4.1, Thm 5.1 (Zeuge über bedingte Erwartung), Thm 6.1 (d_D = 0), Thm 6.3 (Fibonacci-Blatt).
  - Prop 7.2 (2^{O(w)} poly bei *gelieferter* Zerlegung) ist BEDINGT.
  - Prop 8.1 entspricht Thm 11.5.
  - Prop 8.2 ist die etablierte Kette P=NP ⇔ C polynomiell ⇔ Positive Exact-One polynomiell.
  - Thm 9.13 und S_g kommen in V26 nicht vor.
- **Korrektur V22 → V26:** Der Term 3^{ρ/2} in Thm 6.3 wurde durch φ^ρ ersetzt (v22.txt:614).
- **Vollständige Kette bis zur polynomiellen Zeugenrekonstruktion:** In diesem Ausschnitt NICHT gefunden. Jede Kette endet an der offenen Bedingung, dass die Klasse C bzw. Zweig 4 polynomiell entschieden wird.

## Fehlende Quellen
- Owner-Reihe: V1–V11, V18–V21, V23–V25 fehlen lokal.
  - V1 und V2 werden in V17:2360 zitiert.
  - „V10“ im Repo ist ein Claude-Dokument einer anderen Reihe.
  - T272 „v24“ ist ein Theoriebericht, kein Manuskript.
- Vorhanden sind V12–V17 als md, V22 als PDF plus Text und V26 als PDF (4 Uploads, sha256 680d9a50…) plus Text.
- Daneben: die Papierreihe v0.3–v0.92 und Verträge zu v0.24, v0.25 und Basis-Blowup v4.0.

## Suchprotokoll
1. `ls theory | grep T(139|142|143|12)-` ergab 0 Dateien. Danach `CONSOLIDATION-INVENTORY` Z. 17–18, 165–169 und 309–330 sowie `RECONSTRUCTION-INDEX-T100-T143` Z. 21–26 gelesen.
2. Kanonisches Proofbook (21.671 Zeilen) und `p_vs_np.jsonl` mit `grep -cE '\bT139|\bT142|\bT143'`: jeweils 0 Treffer. T12: 5 bzw. 3 Treffer.
3. `checks/T139*`, `T142*`, `T143*`: Kopf gelesen und Ausgabe per tail.
4. Sitzungs-JSONL mit `LC_ALL=C grep -o 'T143[^"]{0,150}'`: nur Konsolidierungsverweise, kein Inhalt.
5. Manuskripte: `find / -xdev` nach den Mustern `*PNP*V1[0-9]*`, `*V2[0-9]*` und `*Hypergraph_v*`; Hashvergleich der Uploads.
6. V17: Überschriften und `**Theorem|Proposition**`-Zeilen gegrept. Gelesen: §9.5, §9.12, §11.1–11.6, §14 und Z. 2357–2432 (Provenienz).
7. V26/V22 (Textkopien): Satzköpfe gegrept. Gelesen: §5, §6.3, §6.4, §7.1, §8 sowie `witness|search|self-reduc`.
8. Lean: Für T000–T150 gibt es nur `formal/temporal/Temporal.lean` (T127). `lean/*.lean` umfasst erst T273 und später.
