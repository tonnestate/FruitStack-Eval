# PNP-001 — Gesamtzusammenfassung (Stand 2026-12-06)

**Gegenstand:** Positive 1-in-3-SAT (Exact-One), Eingabegröße N = |F|, n Variablen, m Klauseln. **Ziel des Programms:** ein uniformes deterministisches Verfahren R mit F(R(F)) = 1 für jedes erfüllbare F und Laufzeit ≤ C·N^k.

**Charakter dieses Dokuments:** redaktionelle Zusammenfassung. Es führt keine neuen Pflichten, Hypothesen oder Experimente ein. Der Kostenkompensations-Vertrag ist beendet (Owner, 2026-12-06). MS und alle danach eingeführten architekturspezifischen Pflichten sind zurückgezogen.

**Status-Labels:**
- **BEWIESEN-Lean:** kompiliert, kein `sorry`, nur propext, Classical.choice, Quot.sound.
- **BEWIESEN-Papier:** Herleitung nachvollzogen, nicht formalisiert.
- **BEDINGT:** Satz unter einer benannten Annahme.
- **WIDERLEGT**.
- **EVIDENZ:** endliche Rechnung, kein Beweis.
- **EXTERN:** fremde Aussage, nicht selbst geprüft.
- **AUTOR:** Schluss des Autors, nicht unabhängig verifiziert.

Begleitdateien:
- **Zeugen** (Struktur ≠ Notwendigkeit, 23 Einträge): `STRUCTURAL-NOT-NECESSITY-REGISTER-2026-12-05.md`.
- **Gegenzeugen** (Abschnitte A–G): `COUNTERWITNESS-REGISTER-2026-12-05.md`.

---

## 1. Architektur (Evolutionärer Universal-Blow-Up-Hypergraph)

| Baustein | Inhalt | Status |
|---|---|---|
| Universal Blow-Up Theorem | ∀B: GK₂ ↪ H_B (Überlappung ist unvermeidbar) | BEWIESEN-Papier (BB4:263–267, V17:162–172); Lean nur teilweise über F₃ (`formal/wstar/`) |
| Symbolische Konstruktion (V9 §5.1, Prop. 5.1–5.2, Kor. 5.3) | Ausdruck mit ≤ 2m+n−1 Knoten, polynomial konstruierbar | BEWIESEN-Papier. V9 Z. 362 sagt selbst: Die Auswertung ist „not necessarily polynomial“ |
| Blockbildung | ein rekursiver Halbierungsplan existiert polynomial | keine eigenständige Pflicht (vom Owner gestrichen, bestätigt) |
| Semantikerhaltung aller Transformationen | Cl-Soundness, polare Kontraktion, zertifizierte Retraktion, affine Substitution | BEWIESEN (Lean `T363S.affine_barrier`, `T363P.contract`) |
| Rekursiver Zyklus (T363 §23.21) | Cl/PHASE → XOR/Gauß → Pivot-Suche über alle Richtungen → polare/AND-Kontraktion | BEWIESEN für die Operatoren; jede Runde kostet O(N^{c+2}) |
| Zeugenrekonstruktion | `contract_witness`, O(n·N) | BEWIESEN |
| Terminierung | ≤ n produktive Runden (Thm 11.5 mit u = n) | BEWIESEN |

## 2. Kostensatz

- **V17 Thm 11.5:** Aus w_i + Ψ_{i+1} − Ψ_i ≤ Q(N)(u_i − u_{i+1}) folgt T_D ≤ T_init + B(N) + Q(N)p(N) + T_out.
  - Status: BEWIESEN-Lean (`C_V17_Thm115_Equiv.lean`, `telescope_bound`).
  - Der Satz ist ein gültiger Kostensatz.
- **Umkehrung:** Jeder Lauf erfüllt die Prämisse mit Ψ = Restarbeit (BEWIESEN-Lean, `premise_of_any_run`).
  - Das schließt nur die zirkuläre Anwendung aus.
  - Ψ und u müssen unabhängig von der Laufzeit beschränkt werden.
- **Gesamtarbeit:** W(F) = Σ_{e∈Exec(F)} w(e), gezählt in Bitkosten aller ausgeführten Schritte. Mitgezählt werden Auswahl, Fehlversuche, Rekonstruktion und Prüfung.

## 3. Verifizierte Kompensations- und Strukturgesetze (mit Geltungsbereich)

| Gesetz | Aussage | Geltungsbereich | Status |
|---|---|---|---|
| T1 / Disjunkte Klauseln | #F = 2^{n−mk}(2^k−1)^m | disjunkte Klauseln | BEWIESEN-Papier (Produktregel) |
| Proofbook 35 / F_m = ∧(x_i∨y_i) | Cut-Rang 2^m, #F_m = 3^m, Zählung in O(m²) Bitoperationen | Familie | BEWIESEN-Lean (`C_T065.B35_*`) |
| T4 Paarweise Auslöschung | Indikator 1[x ⊨ F] über gepaarte Terme | Identität | BEWIESEN (T4) |
| T141 | ∃x ∀i q_i = 0 ⇔ U(y)V(y) = 0; x*(y) = U(y) | universelle Identität; die Kosten der U/V-Auswertung sind nicht Teil des Satzes | BEWIESEN (Lean kompiliert) |
| T270 Effective-Support | Z = fᵀg = (Hf)ᵀ(H^{−ᵀ}g); Kosten über L_f, L_g | polynomial nur bei polynomialem (oder symbolisch auswertbarem) Träger | BEDINGT |
| T271 Primal–Dual | d_P + d_D = k; W ≤ poly · Σ 2^{min(d_P,d_D)} | unabhängige Blöcke | BEWIESEN, klassenspezifisch |
| Primal-duales Blockkriterium | erfüllbar ⇔ Hᵀv(y) ∈ span{h_i : i ∈ J(y)} | lineare Blöcke | BEWIESEN-Papier |
| T283 Bilanz | S_{i+1} + D_i = S_i + C_i | Identität | BEWIESEN |
| T286/T287 geführte Gauß-Elimination | G ≤ 5m(b+1)² | Gatterkorrespondenz nicht mechanisiert | BEDINGT |
| Phasenquotient | 2^m → 2^h → \|Q/Q₀\| exakt | allgemein | BEWIESEN-Lean (`T363Q`) |
| AND-Elimination (Rang-Gesetz) | k−1 ≤ k' ≤ k, eine Runde kostet O(m²·N^c) | allgemein | BEWIESEN-Lean (`T363AR.rank_law`) |
| Davis–Putnam über Exact-One | ∃p-Elimination, der Grad bleibt ≤ 2 | allgemein; die Constraint-Zahl wächst | BEWIESEN-Lean (`REG8.exists_elim`) |
| T363 §16.3 freie Festlegung | Bei hull-exaktem Zustand erhält jede einzelne Festlegung SAT | hull-exakte Zustände; 74/75 gemessene SAT-Stillstände sind hull-exakt (EVIDENZ) | BEWIESEN |
| T363 §23.2 affine Barriere | Jeder Operator, der nur implizierte Konsequenzen ableitet, stoppt bei aff(Sol) | alle solchen Operatoren | BEWIESEN-Lean |
| R_min(G) = \|Col₃(G)\|/3 | minimale affine Überdeckung über 𝔽₃ | zusammenhängende 3-färbbare G | BEWIESEN-Papier |
| V9 Thm 9.13–9.16 | Auswertung auf der Matching-Klasse, der Komponenten-Paritätsklasse und bei identischen Inzidenzspalten | nur diese Klassen (V17 §11.2.1) | AUTOR-Satz, klassenspezifisch |
| V21 Prop 3.4 | Exact-One mit ≤ 2 Vorkommen pro Variable: Entscheidung und Zeuge über Matching | diese Klasse | BEWIESEN (Edmonds, EXTERN-Basis) |

## 4. Zeugen — „Strukturelle Komplexität ist keine rechnerische Notwendigkeit“ (Kurzfassung, 23 Einträge)

Reichweite: Ein Eintrag zeigt nur, dass ein Schluss „Struktur X ⇒ Aufwand Y“ unzulässig ist. Er liefert keine Hinlänglichkeit.

| # | Widerlegte Notwendigkeit | Zeuge | Status |
|---|---|---|---|
| 2, 22 | exponentielle Schnittstellen ⇒ exponentielle Entscheidung | V26 Satz 4.1 (Expander): \|R_S\| ≥ ¼·2^{Ω(n)}, Zeuge in O(n); T267 Thm 267.4 | BEWIESEN-Papier / BEDINGT (Expander-Existenz EXTERN) |
| 3 | exponentielle Feature-Räume müssen enumeriert werden | Thm 9.13, F_r: Dimension r, Zählung in O(r²) Bitoperationen | BEWIESEN-Papier |
| 4, 10 | exponentiell viele Summanden / Tensorgröße ⇒ Härte | Phasenquotient, T270 | BEWIESEN-Lean (Quotient) |
| 5 | große Nullität verhindert Entscheidung | Occupancy-Quotient (Prop 9.16) | BEWIESEN-Papier; in der Rang-Kodierung leerlaufend |
| 6, 7 | hoher Polarrang / nur affine Transformationen | AND-Elimination, polare Kontraktion | BEWIESEN-Lean |
| 8 | Elimination braucht eine funktional bestimmte Variable | Davis–Putnam-Elimination | BEWIESEN-Lean |
| 9 | strukturelles Wachstum ⇒ rechnerisches Wachstum | T134: Rang 2^k nach k Operationen; V26 Thm 6.2 | BEWIESEN (teilweise) |
| 15 | eine einzelne zertifizierte Richtung ist nötig | Fallsplit (`T363R.split_commit`) | BEWIESEN-Lean |
| 16 | Hull-Closure muss unter Elimination erhalten bleiben | `T363HC.*`: Die Kontraktion erzeugt v = 0 (neue Cl-Runde) | BEWIESEN-Lean |
| 18 | exponentieller Cut-Rang erzwingt Belegungen | F_m = ∧(x_i∨y_i), #F_m = 3^m | BEWIESEN-Lean |
| 19 | vollständige Linearisierung ist nötig | q_s = ⊕x_iy_i: Linearisierung 2^{Ω(s)}, Zählung poly(s) (Dickson) | BEWIESEN-Papier / Zählformel EXTERN |
| 20 | Graphwachstum zerstört die Semantik | T189 Erweiterungsgesetz (π_I(X) total ⇔ Erhalt) | BEWIESEN-Papier |
| 21 | hohe Überlappungsbreite ⇒ große Widerlegung | BB4 Prop 6.5: tw 2n−1, Widerlegung O(1) | BEWIESEN-Papier |
| 23 | exponentielle DNNF ⇒ schwere Entscheidung | H_G: DNNF 2^{Ω(n)}, Zeuge z=0, s=1 in O(n+\|E\|) | BEWIESEN-Lean (Zeuge) / DNNF-Schranke EXTERN |
| — | kubisch-bipartite Matching-Familie | exponentielle affine Überdeckung, Zeuge in O(n^{3/2}) | BEWIESEN-Papier / Teile EXTERN |

Vollständige Tabelle mit Quellen: `STRUCTURAL-NOT-NECESSITY-REGISTER-2026-12-05.md`.

## 5. Gegenzeugen (Kurzfassung)

### 5a. Operator blockiert → vorhandener Operator löst (alle Instanzen erfüllbar)

| # | Gegenzeuge | blockiert | löst | Status |
|---|---|---|---|---|
| 1 | T360, β = m | FORCING („alles erzwungen“) | direkte Faktorauswahl | Lean `two_solutions` |
| 2 | T361, φ ≤ 0 | „φ > 0 notwendig“ | andere Operatoren | BEWIESEN |
| 3 | T362, eindeutiger Zeuge | lokale Faktorauswahl | global konsistente Selektion | Lean `mem_iff` |
| 4 | T363 §20.4, Rest mit 6 Lösungen | FORCING, PHASE, FORCE2, Ein-Richtungs-Retraktion | CSPLIT | EVIDENZ (Selbsttest: 600 Instanzen, 0 Fehler, n ≤ 18) |
| 5 | T363 §23.16, 12 Lösungen | Retraktion, Translation (MI-21 (A)) | 3^ν-Verzweigung (ν* = 2) | BEWIESEN-Lean (`T363_Pack`) |
| 6 | T363 §23.20 | „Packungsrang sinkt je Schritt“ | AND-Elimination | Lean `rank_law` |
| 7 | T363 §23.21 | „Hull-Closure bleibt erhalten“ | erneute PHASE findet v = 0 | Lean `T363_HullCex` |
| 8 | **Prismenfamilie** C_r × K₂ (r gerade) | φ ≤ 0, ν* = r/2, affine Überdeckung ≥ (3/2)^{r/3}, 3^ν-Methode | Matching (V21 Prop 3.4); die Wurzel ist hull-exakt | BEWIESEN-Lean (`T363_Prism`: Zeuge, `sol_iff`, `h_const`, …) |
| 9 | r13-n150-m97-17 | PHASE+COMMIT | FORCE2 (38 Ableitungen, verifizierter Zeuge) | EVIDENZ (n = 1) |

### 5b. Familien
- **Kubisch-bipartite Matching-Familie (E).**
  - aff(Sol) = S (hull-exakt).
  - Gegen eine polynomiale affine Darstellung gilt: L_min ≥ (4/3·2^{−2/g})^n (BEDINGT auf Voorhoeve/Schrijver, EXTERN).
  - Ein Zeuge ist trotzdem polynomial konstruierbar.
- **Selektor-Familie F_H (F).**
  - s=0 ⇒ alles 0; s=1 ⇒ H.
  - #Sol = 1 + #Sol(H); Zeuge in O(n+m) (Lean `T138_Selector`).
  - PC-Grad Ω(N), BEDINGT auf w.h.p. (Alekhnovich–Razborov).
  - Die Wurzel ist nicht hull-exakt. Cl kann s=0 nicht ableiten; ein Zeugen-Probeversuch auf s=0 deckt die Familie ab.
- **Symbolische Kompression (G).**
  - H_G mit linearem Präfix-Orakel (Lean `T363_DnnfExt`).
  - Tseitin auf Expandern (Gauß löst).
  - Exact-One-Paritätsgadget (Lean `DX.sound_det`).
- **Elementare Kontrollen (C).**
  - GZ-01: SAT, PHASE erzwingt.
  - GZ-02: UNSAT, Widerspruch nur über F₃.
  - GZ-03: Defekt aus V21 Thm 5.1.
- **Daten:** 34 SAC-Gegenbeispiele (z. B. `r13-n300-m195-13`, nicht hull-exakt), Datei `checks/export/pnp001-sac-counterexamples-34-2026-12-05.json`.

### 5c. Widerlegte Behauptungen

| Behauptung | Gegenbeispiel | Reichweite | Status |
|---|---|---|---|
| `PolyShared` (T283, syntaktische Substitution) | disjunkte Exact-One-Klauseln: ≥ 8^m DAG-Knoten | **nur diese Implementierung**, nicht die Architektur | WIDERLEGT, Lean `C_T283_NotPolyShared.lean` |
| polynomiales R für T358 | Prisma: R_min ≥ 2^{n/2} | Größe der Lösungsraum-Darstellung | WIDERLEGT-Papier |
| Annahme (A) aus §23.15 (retract3 überall) | `cex_no_retract3` | retract3 allein | WIDERLEGT-Lean |
| COV(U) ⇔ Restkern-SAT ∈ P | — | nur „⇒“ gilt | korrigiert |

## 6. Beweiskette I–VIII (Stand der Rekonstruktion 2026-12-05)

| Schritt | Gegenstand | Status |
|---|---|---|
| I | Universal Blow-Up | BEWIESEN-Papier |
| II | Evolutionäre Konstruktion | Rahmen V17 §11; Instanz T363 §23.21; T_construction = O(N²) |
| III | Semantikerhaltung | BEWIESEN |
| IV | Kompensation, rekursive Kontraktion | BEWIESEN für die Operatoren; Runde O(N^{c+2}) |
| V | Vollständigkeit SAT/UNSAT | Soundness und Zeugenrekonstruktion BEWIESEN; Vollständigkeit nicht belegt |
| VI | Terminierung | BEWIESEN (≤ n Runden) |
| VII | Uniforme Polynomschranke | Reduktionsteil O(N^{c+3}) BEWIESEN; die Auswertung blockierter Reste kostet 3^{ν₀}·poly(N) |
| VIII | Schlussfolgerung P = NP | nicht ziehbar aus den verifizierten Teilen |

Dokumentierter Befund der Rekonstruktion (keine neue Pflicht):
- Polynomialität von VII folgt aus I–VI genau dann, wenn auch die blockierten Reste polynomial ausgewertet werden. Dokumentiert ist das als BRL (Blocked-Residual Lemma) in `FINAL-PROOF-CHAIN-STATUS-2026-12-05.md`.
- Bekannte Einordnung ohne CSPLIT: Lemma Ü (UNSAT-Ausgaben sind PC_F₂-Widerlegungen vom Grad ≤ 6+2ν₀). Zusammen mit Alekhnovich–Razborov folgt daraus, dass ν₀ für den wörtlichen Zyklus nicht logarithmisch ist. BEDINGT, Konfidenz ≈ 0.82, nicht formalisiert.
- Mit CSPLIT greift diese Einordnung nicht. Keine Aussage.

## 7. Korrekturen und Rücknahmen (datiert)

- 2026-12-06: „Stillstand ⇔ S ≠ aff(Sol)“ zurückgenommen. 74/75 SAT-Stillstände sind hull-exakt, dort gilt die freie Festlegung.
- 2026-12-06: MS zurückgezogen; es war nur ein hinreichender Weg.
- 2026-12-06: Die Formulierung „Thm 11.5 kein Hebel“ ist zurückgenommen. Der Satz bleibt ein gültiger Kostensatz.
- 2026-12-06: Die Konfidenz 0,9 galt nur für den durchsuchten Teil des Korpus.
- 2026-12-05:
  - COV(U)-Äquivalenz auf „⇒“ korrigiert;
  - w*-Formalisierung existiert (`PNP001.wstar_eq_iff`);
  - Thm 9.13 stammt aus V5, nicht V6;
  - r = 250 ist die minimale, 500 die Greedy-Dimension.

## 8. Externe Literatur (EXTERN, stützt Einzelmechanismen, kein Beweisbaustein)

- **Bezüge der Owner-Literaturdurchsicht:**
  - Marx (2009, 2013: relationsabhängige Zerlegung);
  - Darwiche (DNNF); Darwiche–Marquis (Compilation Map); Huang–Darwiche (DPLL with a Trace);
  - Abo Khamis–Ngo–Rudra (FAQ); Kimmig et al. (AMC);
  - SAT Backdoors (2024); Equality-Graph Extraction (2024);
  - 1-in-3 Sparsification (2025); Conditional Autarkies (SAT 2026).
- **OpenAI, „The Exponential Time Hypothesis is False“:**
  - Primärquelle gelesen, revidiert am 25.10.2026.
  - Inhalt: deterministisches #k-SAT in (n+m)^{O_k(1)}·2^{n/(log n)^{1/2+o(1)}}, poly-Speicher.
  - Status: ZITAT (Abstract), Beweis EXTERN. Die Laufzeit ist superpolynomial.
  - Keine Gegenschranke dieser Zusammenfassung hängt von ETH ab.

## 9. Schluss des Autors (AUTOR) und verifizierter Stand — getrennt

**Autor (Owner, 2026-12-06, wörtlich bzw. sinngemäß):**
- Die nötigen Mechanismen liegen im historischen Korpus vor, sind aber noch nicht zu einem einzigen vollständig verifizierten Beweis zusammengesetzt (Arbeitshypothese).
- Die Literatur unterstützt das Abrücken von statischen Strukturgrenzen. Sie liefert keinen externen Satz für universelle Polynomialität.
- „Ein abschließender P=NP-Beweis ist damit noch nicht belegt.“
- Die universelle polynomiale Auswertung des Gesamtplans ist „nicht abschließend belegt“.

**Unabhängig verifiziert:**
- die Sätze in §2–§3, die Zeugen in §4 und die Gegenzeugen und Widerlegungen in §5, jeweils nur im angegebenen Geltungsbereich;
- die Kettenglieder I, III, IV, VI und der Reduktionsteil von VII.

**Nicht verifiziert:**
- Ein unbedingter Beweis polynomialer Gesamtarbeit W(F) liegt in den geprüften Quellen nicht vor. Das ist eine Aussage über die geprüften Quellen, kein Satz über den Gesamtkorpus.
- Nicht geprüft wurden archivierte Chats, V11 (fehlt), die Volltexte von V18, V19, V23, V26 (gesichert) sowie die PDF-Volltexte von V20 und V22.

## 10. Ablageorte

- Konsolidierung: `theory/consolidation/` (ESTABLISHED-RESULTS-SCOPE, COST-COMPENSATION-RECONSTRUCTION, FINAL-PROOF-CHAIN-STATUS, UNIFIED-RECONSTRUCTION-PROCEDURE, beide Register).
- Lean: `lean/` und `lean/consolidation/`.
- Gegenzeugen-Daten: `checks/counterwitness-data-2026-12-06/` und `checks/export/`.
- Manuskripte: `manuscript/` (V5–V9 Originale, V10–V26, `recovered-from-branch/`).
