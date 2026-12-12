# Final Proof and Asymptotic Complexity — chain status (INTERN, nicht veröffentlichen)

Stand 2026-12-05. Problem: Positive 1-in-3-SAT, Eingabegröße N = |F|, n, m ≤ N.

- Dies ist kein Beweis von P = NP.
- Die Datei hält fest, welche Glieder der verlangten Kette I–VIII bewiesen sind, mit welcher Landau-Schranke.
- Sie benennt genau ein offenes Glied.
- Statuslabels folgen der Wissenschaftlichen Methode in /root/.claude/CLAUDE.md.

## Rahmensatz: V17 Thm 11.5 (ZITAT, `manuscript/PNP-001-V17-2026-12-02.md:2098–2125`)

**Voraussetzungen**
- uniforme deterministische Implementierung mit Initialisierung in Polynomzeit;
- semantikerhaltende Übergänge mit Arbeit w_i ≥ 1;
- monotoner Zähler u_i ≤ p(N);
- Potential Ψ ≥ 0 mit Ψ₀ ≤ B(N);
- (UB-4): w_i + Ψ_{i+1} − Ψ_i ≤ Q(N)(u_i − u_{i+1});
- **Totalität:** jeder nichtterminale Zustand hat einen Übergang;
- exaktes Endbit.

**Folgerung (UB-5):** T_D(F) ≤ T_init + B(N) + Q(N)p(N) + T_output.

Der Beweis ist vollständig, aber nicht in Lean formalisiert. Damit ist die verlangte Kostenbilanz T_D = T_construction + … + T_output ein Spezialfall.

## Instanziierung durch den rekursiven Zyklus (T363 §23.21)

- **Zustand:** (S, Q|_S), produktgeneriert, mit m' ≤ m Generatoren. Die Eingabegröße wächst nicht (§23.19 (E), §23.20 (1)).
- **Übergang (eine Runde):**
  1. Cl/PHASE;
  2. XOR/Gauß;
  3. Pivot-Suche über alle Richtungen (§23.20 (4));
  4. polare Kontraktion.
- **Zähler:** u = n (Variablendimension), also p(N) = N, und Ψ ≡ 0.
- Jede produktive Runde senkt n um mindestens 1.
- Die Arbeit pro Runde ist w ≤ T_Cl + O(m²)·T_Gauß = O(N^{c+2}). Damit gilt (UB-4) mit Q(N) = O(N^{c+2}).
- **Terminale Zustände:**
  - (a) Widerspruch (Cl leer), Endbit 0;
  - (b) blockierter Rest: hull-closed, ohne graderhaltenden Pivot.
- **Auswertung eines blockierten Rests:** T_eval = 3^{ν₀}·poly(N) (T363 §21.7/21.9; 4^{ν₀} BEWIESEN, 3^{ν₀} laut 21.9). Polynomiell ist das genau dann, wenn ν₀ = O(log N).

## Kette I–VIII

| Schritt | Gegenstand | Status | Beleg | Landau |
|---|---|---|---|---|
| I | Universal Blow-Up Theorem | BEWIESEN (Papier); Lean nur tw über F₃ | BB4:263–267, V17:162–172; `formal/wstar/` | – |
| II | Evolutionäre Hypergraphenkonstruktion | Rahmen ZITAT (V17 §11, Prop 11.4 BEDINGT); konkrete Instanz = Zyklus §23.21 | V17:2084–2125; RECON-EVOLUTIONARY-GRAPH | T_construction = O(N²) (Kodierung der Produkte) |
| III | Semantikerhaltung aller Transformationen | BEWIESEN | Cl-Soundness §16.1/16.2 (Lean `T363S.affine_barrier`); `T363P.contract` (Equiv, Zeuge); zertifizierte Retraktion §18.2; affine Substitution | – |
| IV | Algebraische Kompensation, rekursive Kontraktion | BEWIESEN für die Operatoren | `T363_Polar`, `T363_AndRank`, `T363_HullCex`, `T363_AndDef`; Phasenquotient 21.2 (`T363Q`) | Runde O(N^{c+2}) |
| V | Vollständigkeit SAT/UNSAT | **BEDINGT auf BRL** (siehe unten). Soundness BEWIESEN; Zeugenrekonstruktion BEWIESEN (`contract_witness`, O(n·N)) | §23.19 (D), §21.7 | T_output = O(N²) |
| VI | Globale Terminierung | BEWIESEN: ≤ n produktive Runden; Thm 11.5 mit u = n | §23.21 (3) | ≤ N Runden |
| VII | Uniforme polynomielle Schranke | Reduktion BEWIESEN: O(N^{c+3}). **Auswertung blockierter Reste OFFEN** | §23.21; §21.7 | Gesamt: O(N^{c+3}) + 3^{ν₀}·poly(N) |
| VIII | Formale Schlussfolgerung | **nicht ziehbar** | – | – |

**Abhängigkeit zu I.** Die Entscheidungsprozedur II–VII verwendet I logisch nicht. I ist strukturelle Motivation; es ist weder Voraussetzung noch Hindernis. Belegt ist das durch die Lesart der Kette, nicht durch eine Formalisierung.

**Konstanten.**
- c ist der Gauß-Exponent von Cl und der Pivotsuche, eine feste Konstante.
- Der exakte Wert ist nicht bestimmt (OFFEN, mechanisch).
- k = c + 3 ist eingabeunabhängig.

## Das einzige offene Glied

**BRL (Blocked-Residual Lemma), OFFEN.**
- Aussage: Für jeden blockierten Rest, der aus einer Instanz F entsteht, gilt ν₀ = O(log N).
- Alternativ würde es genügen, dass der Rest in poly(N) auswertbar ist oder ein weiterer polynomiell findbarer, semantikerhaltender Operator mit (UB-4) existiert.
- In Thm-11.5-Sprache ist das die **Totalität** mit polynomieller Endarbeit.
- In T363-Sprache ist es Coverage, also MI-21′ (§23.20 (5)).

**Bedingter Satz (BEDINGT auf BRL, Beweis aus den Zeilen III–VII).**
- Unter BRL gibt es D, C, k mit D(F) = 1 ⇔ Sol(F) ≠ ∅ und T_D(F) ≤ C·N^k für alle F.
- Dabei ist k = max(c+3, Grad aus 3^{O(log N)}).

Ohne BRL ist VIII nicht ziehbar.

**Was gegen BRL bekannt ist, ohne es zu widerlegen:**
- §20.4: Ein Selbsttest-Rest blockiert die Ein-Richtungs-Retraktion. AND-Pivots wurden darauf nicht geprüft (nächste Probe, nicht ausgeführt, weil keine neuen Experimente erlaubt sind).
- §23.16: Das Momenten-Gegenbeispiel blockiert retract3.
- Annahme (A) aus §23.15 ist WIDERLEGT (`cex_no_retract3`).
- Folge: Jeder BRL-Beweis muss die Operatorklasse über retract3 hinaus nutzen.
- §23.13 (gemessen, Evidenz, keine Widerlegung): An Cl-Stalls ohne Commits ist ν₀ = 32 bei n300 (dimS 105/103), ν₀/dimS ≈ 0.3. Das ist ≫ log₂ n. AND-Pivots waren dort nicht aktiv; ob sie ν₀ senken, ist OFFEN. Konfidenz für ν₀ = Θ(dimS) an diesen Stalls: 0.7 (nur 6 Stalls, eine Familie).

**Beweissystem-Einordnung (`PROOF-SYSTEM-PLACEMENT-2026-12-05.md`, geprüft in `REFUTER-LEMMA-U-2026-12-05.md`):**
- Lemma Ü, Fassung **ohne §20.2 CSPLIT**: Jede UNSAT-Ausgabe von Cl/PHASE, XOR, Pivotsuche, polarer/AND-Kontraktion, §18.2-Retraktion und 3^{ν₀}-Auswertung ist eine PC_F₂-Widerlegung vom Grad ≤ 6 + 2ν₀. Refuter: confirmed (Gradrückzug D_r = max(D_{r+1}, 3), weil die Vorwärtsabbildung x ↦ x + l(x)d linear ist, `lean/T363_Polar.lean:137,152`, vom PI nachgelesen; 3^{ν₀}: Entscheidungsbaum Tiefe 2ν₀).
- Mit Lauria–Nordström Thm 3.7 (Transfer affin, confirmed 0.93) und Alekhnovich–Razborov (über T138): **BRL ist für den wörtlichen Zyklus §23.21 WIDERLEGT, BEDINGT auf Ü** — Urteil prototype, Konfidenz ≈ 0.82. Nicht formalisiert.
- **Mit CSPLIT (§20.2) bricht Ü:** jeder bedingte Commit umschließt die Restwiderlegung, Grad +1 pro Commit, kumulativ bis n. Belegt ist dann nur ν₀ + k_CSPLIT/2 ≥ (cN−6)/2 — keine Aussage über BRL. Urteil research. CSPLIT ist genau der Operator, der im Selbsttest die letzte Blockade löst (§20.4: 1 → 0).
- **OFFEN (neu):** Ist CSPLIT gradtreu, bzw. erzeugt es kurze Widerlegungen jenseits von PC_F₂? Kandidat für eine Untergrenze: eine 1-in-3-Kodierung von PHP (vgl. Bonacina et al., EXTERN, nicht gelesen).
- Lücke in retract3 (§23.14): Fall S_v = ∅ fehlt; reparierbar.

**Hinreichende Ersatzformen** (jede einzelne würde VIII liefern, alle OFFEN):
- (a) BRL;
- (b) MI-21 (für jeden Schritt eine ν\*-Senkung);
- (c) H3/H4/H5 aus V17:2197–2221.

## Abweichungen zu Owner-Angaben (aus der Rekonstruktion, Primärquelle geprüft)

- Thm 9.13 stammt aus V5 (V17:2366), nicht aus V6.
- 500 ist die Greedy-Feature-Dimension; die minimale ist r = 250.
- Thm 11.5 heißt „Input-relative amortized termination and work“.
- Eine definierte Vierergruppe von Graphoperationen (Umsortieren/Neuverknüpfen/Erweitern/Kontrahieren) existiert im Text nicht. Am nächsten kommt T187 §2, im D_U-Kontext.
- V5–V9 und V11 sind lokal nicht vorhanden.

## Abgleich Owner-Gesamtrekonstruktion (2026-12-05, 21:06) — an Primärstellen geprüft

- **Packungsungleichung:** T363:656 beweist ν₀ ≤ k ≤ 2ν₀ mit k = ½·max rank, nicht ν₀ ≤ ν* ≤ 2ν₀.
- **ν*(A/U) = ⌊(2p+1−d)/2⌋** (T363:768): zeigt, dass Θ(p) eindimensionale Kontraktionen nötig sein können (Schrittzahl scharf). Herkunft: externe Antwort, vom PI in Prosa geprüft; Lean OFFEN. Das ist nicht das Gegenbeispiel aus §20.4. §20.4 (Rest mit 6 Lösungen) blockiert die Ein-Richtungs-Retraktion und wird durch CSPLIT gelöst.
- **T321–T324, „17 Lean-Sätze“:** 17 theorem/lemma stehen allein in `lean/T321_QuadraticClosure.lean`. Für T322–T324 gibt es keine eigene Lean-Datei.
- **T306 B21:** Marge 3302067412/2³¹ = 1.537645, rc = 0 (T306:19, 68, 81). Bestätigt.
- **T272:** O*(φ^{n/2}) = O*(1.2720^n) (T272:95). Bestätigt; die Schranke ist langsamer als bekannte Exact-3-SAT-Verfahren.
- **Existenzielle Elimination:** Die Äquivalenz ist bewiesen (Lean `REG8.exists_elim`). Die Lösungsanzahl bleibt dabei nicht erhalten, und die Zahl der Bedingungen wächst auf |I|·|J|.
- **Testlauf:** 600/600 nur für n ≤ 18. Bei den größeren Kontrollen gibt es neben Timeouts auch Stalls (§20.6, §23.13).
- **Fehlt in der Owner-Fassung — das wichtigste Ergebnis des Tages:** BRL ist für den Zyklus ohne CSPLIT bedingt widerlegt (Lemma Ü, Konfidenz 0.82). Damit ist Pflicht 3 („polynomiale Gesamtkosten“) für den **Widerlegungsweg** (UNSAT durch Auswertung blockierter Reste) mit dieser Operatormenge bedingt negativ entschieden. [Korrektur 2026-12-05, siehe Abschnitt „R-Weg“: Der Zeugenweg ist davon nicht betroffen.]
- Ungeprüft: T269 „300 Instanzen“, T280 Lean-Status, T325–T330, T351–T354.

## R-Weg: Entscheidung aus Zeugenrekonstruktion (Owner 2026-12-05; T257, T363 §20.5)

**Satz (BEWIESEN, Standard).** Gibt es ein deterministisches R mit Laufzeit ≤ p(N), das für jedes erfüllbare F einen Zeugen liefert, dann entscheidet D(F) := [R(F) liefert innerhalb von p(N) Schritten einen Zeugen, der die Prüfung besteht] SAT mit T_D ≤ p(N) + T_verify. UNSAT braucht keine Widerlegung, nur die Uhr.

**Folge für Lemma Ü.**
- Ü beschränkt nur Verfahren, die UNSAT *widerlegen*.
- Im R-Weg wird auf UNSAT-Eingaben nichts widerlegt. Die PC-Gradschranken (Lauria–Nordström, Alekhnovich–Razborov) gelten nur für unerfüllbare Instanzen und beschränken R deshalb nicht.
- BRL ist damit eine hinreichende Prämisse des Auswertungswegs, keine notwendige Bedingung für R.
- Der Hauptsatz hängt also nicht an BRL.

**Implikationskette aus vorhandenen Sätzen (Rekonstruktion):**
| Glied | Satz | Status |
|---|---|---|
| R1 Uhr-Entscheidung | obiger Satz; T257 Selbstreduzierbarkeit | BEWIESEN |
| R2 Semantikerhaltung aller Schritte, Zeugenrückgabe | §16.1/16.2, §18.2, `T363P.contract`/`contract_witness`, `T363R.split_commit` | BEWIESEN (Lean) |
| R3 ≤ n Commitments, jeder poly | §16.4; V17 Thm 11.5 mit u = n | BEWIESEN |
| R4 Freier Commit am hull-exakten Rest | §16.3, Lean `T363S.free_commit` | BEWIESEN |
| R5 **Totalität auf der SAT-Seite:** jeder erfüllbare Rest mit dim S ≥ 1 hat einen in poly(N) findbaren zertifizierten Commit (Hull-Exaktheit von Cl, §18-Retraktion oder CSPLIT) | §20.5 formuliert genau das | **OFFEN** — das einzige fehlende Glied |

**Keine der genannten Quellen liefert R5:**
- T254 Lemma 254.2 ist eine Haltezeit-Schranke für den Diagonalisierer D_U und sagt nichts über die Existenz von R.
- V26 Prop 7.2 braucht eine *gelieferte* Zerlegung mit Breite w = O(log N) und ist damit bedingt.
- T297: Vollständigkeit und Bitkomplexität offen (Owner-Angabe).
- T268–T271 sind Darstellungs- und Zählsätze (2^{min(d_P,d_D)}).

**Evidenz zu R5:**
- §20.4: Selbsttest SAT-seitig 0 Stalls mit CSPLIT (n ≤ 18).
- §20.6: n150 11/12, 1 Stall.
- Eine Gegenrichtung ist nicht bekannt: Für SAT-Instanzen gibt es keine Untergrenze, die R5 widerlegt.
- Eine Lösung von R5 wäre gleichwertig mit P = NP (§20.5). Das ist zirkulär, aber der Satz ist so genau richtig formuliert.

## R5 abgeschwächt auf erreichbare Zustände (Owner 2026-12-05)

**Abstrakter Hauptsatz (BEWIESEN, Lean `lean/R5_Reach.lean`, `R5.reach_final`, rc = 0, Standardaxiome).**
- Voraussetzung: Jeder von s₀ aus erreichbare, erfüllbare, nicht finale Zustand geht in einen erfüllbaren Zustand mit kleinerem μ über.
- Folgerung: Ein erfüllbarer finaler Zustand wird nach höchstens μ(s₀) Schritten erreicht.
- Nicht modelliert: Witness-Lifting (§23.19 (D)) und Bitkosten (Thm 11.5).

**Stärke der Abschwächung.**
- Zu den erreichbaren Zuständen gehören alle Eingaben (k = 0).
- Unter COMMIT bleibt man in der Klasse C = „positive 1-in-3 + affine Nebenbedingungen“ (§16.4).
- Die Abschwächung schließt also nur fremde algebraische Reste aus, nicht die Schwierigkeit. R5_reach für ein festes Verfahren ist äquivalent zu „dieses Verfahren ist korrekt“ und impliziert P = NP. Für jede hinreichende Bedingung ist das unvermeidlich.

**Hierarchie hinreichender Formen für COMMIT-artige Verfahren (stärkste zuerst):**
1. Cl ist hull-exakt auf allen erreichbaren SAT-Zuständen. Dann ist jeder Commit frei (§16.3, Lean `free_commit`), und R = Cl + blinder Commit, ohne Zertifikat.
   - **WIDERLEGT** für PHASE+COMMIT: `r13-n150-m97-17` ist ein erreichbarer, nicht hull-exakter SAT-Zustand; der blinde Commit stallt dort (§17, T363:433).
2. An jedem erreichbaren SAT-Stall ist der *gewählte* Commit erfüllbarkeitserhaltend (R5_min, = Korrektheit des Verfahrens).
   - Für PHASE+COMMIT durch dieselbe Instanz widerlegt.
   - Für PHASE+FORCE2+COMMIT: Evidenz 18/18 Sat bei n150/n300 (C1, §20.6). Das ist keine Garantie.
3. Mit zertifizierten Schritten: Selbsttest mit CSPLIT 0 Stalls (n ≤ 18, §20.4). n150 11/12 mit 1 Stall `m97-2` — dieser Lauf war **ohne CSPLIT** (PHASE+FORCE2+RETRACT+ALLV, T363:519); V* mit CSPLIT ist auf `m97-2` nie gelaufen. [Korrektur 2026-12-05 nach Owner-Hinweis]

**SAT-seitige Hindernisse im Bestand (nur Einordnung):**
- T360 `two_solutions`: Keine *lokale* Deduktion bestimmt mehrdeutige Klauseln; β = Θ(n) auf der konstruierten Familie. Das trifft Deduktion, nicht freie Commits.
- T361: φ > 0 ist hinreichend, nicht notwendig (Lean `sound`, `descent`); auf der Lücke φ ≤ 0 schweigt der Decoder.

**Präzise offene Aussage (OFFEN):** Für das Verfahren V* = PHASE+FORCE2+RETRACT+CSPLIT+COMMIT gilt R5_min auf allen erreichbaren SAT-Zuständen. Nächster Schritt: ein einzelner Lauf von V* (mit CSPLIT) auf `m97-2` — informativste Einzelprobe; braucht Owner-Freigabe, da Experiment. Gespeichert (flüchtiges Scratchpad `fs/`): certonly150.out `m97-2` Stall nach 59 s, forcing2 = 91; nu0.out erster Cl-Stall dimS = 50, aktive Defekte 86, ν₀ = 15; rand150.out (Zufalls-Commit-Variante) Sat in 47 s. Der Rest am certonly-Stall selbst ist nicht gespeichert, also analytisch ohne Lauf nicht entscheidbar. Das ist das kleinste bekannte Gegenstück.

## Portfolio-Form (Owner 2026-12-05; T257 + T259)

**Satz (BEWIESEN, elementar):**
- Voraussetzung (Abdeckung): Für feste Verfahren A_1..A_k gilt ∀F ∈ SAT: min_i T_{A_i}(F) ≤ C·N^c.
- Konstruktion: Die A_i laufen verzahnt; jede Ausgabe wird geprüft; nach k·C·N^c + poly(N) Schritten wird abgebrochen.
- Folgerung: Das ist ein Polynomialzeitentscheider.
- Die Uhr ist nur bekannt, weil C und c in der Voraussetzung bewiesen sind. Bei Levin-Suche über unbekanntes A fehlt die Uhr. Darauf bezieht sich T259:59 korrekt.

**T259.1:** Die Aussage ist Levins Satz, im Text „PROVED from Levin, FROM MEMORY“ (T259:30). Status EXTERN, Primärquelle nicht gelesen.

**Stärke der Portfolio-Form.**
- Die Abdeckung ist eine *Umformulierung* von R5, keine Abschwächung.
- Das verzahnte Portfolio ist selbst ein deterministisches Verfahren; sein Zustand ist das Tupel der Einzelzustände. Abdeckung ⇔ R5_reach für dieses Tupelverfahren (`lean/R5_Reach.lean`).
- Gewonnen wird *Form*, nicht Stärke: Keine Einzelkomponente muss universell sein. Lokale Fortschrittsbeweise pro Operator werden durch eine Abdeckungsaussage über erfüllbare Instanzen ersetzt.
- Jede hinreichende Bedingung ist gleich stark wie P = NP. Für irgendein Portfolio ist sie unter P = NP auch notwendig (Levin); für *unser* festes Portfolio ist sie nicht notwendig.

**Stand:**
- Im gelesenen Bestand beweist kein Satz Abdeckung für ein festes Portfolio.
- V7/V9/V17 Kompensation S_g = 2^{d₀−R_g}: R_g = d₀ mit effizienten Operatoren ist Voraussetzung, nicht Ergebnis.
- T146: Die Vollständigkeit betrifft den Generator einer Regel, nicht SAT.
- Nicht erschlossen: T12, T14, T139, T142, T143, T250 (Owner-Angabe).

**Offene Hauptaussage (eine von mehreren äquivalenten Formen):** Abdeckung für das Portfolio {V*, T360-FORCING, T361-Decoder, T269.4-Abstieg, V17 9.15/9.21/9.22, T271.6}.
