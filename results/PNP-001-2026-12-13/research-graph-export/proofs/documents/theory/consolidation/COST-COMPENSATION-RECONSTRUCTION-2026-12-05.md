# Kosten- und Kompensationsbeweis: Rekonstruktion und Ergebnis B (INTERN, 2026-12-05)
Auftrag: `/root/contracts/PNP001-COST-COMPENSATION-RECONSTRUCTION-2026-12-05.md`. Details und Quellenzeilen: `UNIFIED-RECONSTRUCTION-PROCEDURE-2026-12-05.md` §8–§15.

## 1. Ergebnis
**B.** Ein nichtzirkulärer Beweis polynomialer universeller Zeugenkonstruktion ist im Bestand nicht vorhanden (Belege §12–§15). Neu bewiesen: `PolyShared` (T283) ist falsch (Lean). Kleinste verbleibende Implikation: Abschnitt 5.

## 2. Gesetze und Status (Quelle → Status)
| Gesetz | Quelle | Status | Kostenbedingung |
|---|---|---|---|
| E_x-Projektion, aggregiert U·V | T141, `lean/consolidation/C_T141.lean` | BEWIESEN (Lean, neu kompiliert) | Ausdrucksgröße |
| simultane Elimination, x = ⋁ mᵢaᵢ | T277 `simultaneous_elim`, `witness_ok` | BEWIESEN (Lean) | — |
| ElimRep, `elimAll_sat`, `wit_sat`, `runCost_le` | T279 | BEWIESEN (Lean) | `PolyElim` (offen); `tree_size` = 2^n(s+1)−1 |
| DAG-Buchhaltung D_n ≤ D_0 + Σ(Mᵢ+1) | T283 | BEWIESEN (Lean) | `PolyShared` → **WIDERLEGT** (neu) |
| geschützte Gauss-Blockelimination, ≤ 5m(b+1)² Gatter | T287 | BEWIESEN (Lean; Gatterzahl als geschlossene Form, Zuordnung run↔Gatterliste nicht mechanisiert) | nur guarded-affine Blöcke |
| Koeffizientensättigung, ≤ d(d+1)/2+1 Runden | T325–T330, `rank_chain` | BEWIESEN | Inferenzabschluss; Vollständigkeit = Hüllenexaktheit (T363 §16.4) |
| Effective-Support W | T270.2 | BEWIESEN | Träger bzw. symbolische Summationsregel (Prämisse) |
| Blockfaktorisierung, primal/dual | T271.3 | BEWIESEN | 2^{min(d_P,d_D)} je Block |
| Strukturinduktion UB-4 | T262 | BEWIESEN | 2^{min(\|S_H\|,d_H)} |
| affine Nebenklassen | T358 `total_le` | BEWIESEN | R; R_min = \|Col₃\|/3 ≥ 2^{n/2} (§14) |
| Kette U1–U6, Pack, Polar, Retr, CSPLIT | T363 | BEWIESEN (Lean 19/20, §8) | Vollständigkeit K_U = ∅ offen |
| amortisierter Rahmen | V17 Thm 11.5 | BEWIESEN | Fortschrittsprämisse w_i + ΔΨ ≤ Q(N)Δu |
| frühe Tabellen: #F = 2^{n−mk}(2^k−1)^m, T1 3^m, T4 Auslöschung | T1, T4 | BEWIESEN | nur disjunkte/Produktfamilien bzw. äußere Summe 2^n |
| Evolution, AA | T259 Thm 259.2, V6–V9, V17 §11.2 | AA = H6 im Original als „unproved assertion“ (V6 Z. 6) | — |

## 3. Entfallene Pflichten (Beleg)
Polynomiale Hypergraphgröße, Zustandsmaterialisierung, Tabellenaufzählung, globale Breite/Rang (Gegenzeugen §E/§F, T272 §4), einzelne Operatoren polynomial, Entdeckungskosten (V17 §11.2 Proposition), exaktes Zählen, polynomiales R (§14), `PolyShared` für den syntaktischen DAG (neu, Lean).

## 4. Prüfung der Prämisse von Thm 11.5
- T279 mit `Circ`: falsch (`tree_size`).
- T283 mit Hash-Consing: falsch (`not_polyShared`).
- T358: falsch (R_min ≥ 2^{n/2}).
- T363: Prämisse ⇔ K_U = ∅ (offen).
- T270, T262, T271: bedingt auf Parameter mit linearen Gegenzeugen (§15).

## 5. Kleinste fehlende Implikation und Ableitungsversuch
Der Gegenbeweis trifft nur Darstellungen ohne Vereinfachung. Mit Konstantenfaltung bzw. kanonischer (semantischer) Knotengleichheit gilt dagegen (Papierbeweis, Claude): Beim Eliminieren der ersten k Variablen in Reihenfolge π entsteht jeder von 0 verschiedene Kofaktor F|ρ (ρ ∈ {0,1}^k) als Knoten. Die Arbeit ist also ≥ max_k #{F|ρ ≠ 0}, die OBDD-Breite von F unter π. Daher:
- **(I)** Jede kofaktorbasierte Eliminationsdarstellung mit polynomialer Arbeit verlangt für jede erfüllbare Exact-One-Instanz eine Reihenfolge π mit polynomialer OBDD-Breite.
- Positive 1-in-3 mit ≤ 2 Vorkommen je Variable ist die Perfekt-Matching-Funktion eines Graphen. Für Matching-Funktionen sind exponentielle Untergrenzen für read-once branching programs bekannt (Krause/Jukna; EXTERN, aus Erinnerung, NICHT geprüft).
- Ist das auf kubische Expander übertragbar, sind alle kofaktorbasierten Darstellungen (T279/T283/OBDD-artig) unbedingt ausgeschlossen. Übrig blieben nur Verfahren, die nicht über Kofaktoren laufen: zertifizierte Schritte (T363), guarded Gauss (T287), Fourier (T271).
- **Kleinste fehlende Implikation:** Ein nicht-kofaktorbasierter Operator, dessen Ausgabeklasse unter Elimination abgeschlossen bleibt. Für T287: Nach Elimination eines guarded-affinen Blocks X ist die Bedingung C(y) ein Schaltkreis, und der nächste Block steht darin im Allgemeinen nicht mehr guarded-affin. Gesucht ist ein Abschluss-Lemma „guarded-affin ⇒ nach Elimination wieder guarded-affin mit polynomialer Gesamtgröße“, oder dessen Gegenbeispiel.
- Nächste Prüfungen: (i) die EXTERN-Untergrenze an der Primärquelle prüfen; (ii) das Abschluss-Lemma für T287 an der Prismen-/Selektorfamilie beweisen oder widerlegen.

## 6. Reproduktion
`lean/consolidation/C_T283_NotPolyShared.lean`. Lean 4.35.0 + /opt/lean-mathlib. Vorher: T283-olean mit `lean --root=. -o <olean> T283_SharedDAG.lean`, LEAN_PATH = Mathlib + `lean/build` + Olean-Verzeichnis. `#print axioms not_polyShared`: [propext, Classical.choice, Quot.sound]. Kein sorry.

## 7. Owner-Ansatz „primal-duale bedingte Blockelimination“ (2026-12-05) — Prüfung Claude
- §1 Dualsatz ∃X ⇔ Hᵀv(y) ∈ span{h_i : g_i(y)=0}: korrekt (AX = v+e, supp e ⊆ J, im A = ker Hᵀ). Kosten O(m(1+min{r,δ})²) pro Auswertung: korrekt. Papierbeweis, nicht in Lean.
- §3: Notwendigkeit und Hinreichen korrekt. Hinreichend genügen schon die **Kreise** (minimale Abhängigkeiten) des Zeilenmatroids. Ein λ mit Träger in den aktiven Zeilen und λᵀv = 1 zerfällt in Kreise mit Träger in den aktiven Zeilen, und einer davon hat rechte Seite 1. Für einen Einzelvariablenblock (b = 1, A = Einsspalte, δ = p−1) sind die Kreise die Paare: genau C(p,2) neue Bedingungen g_i g_j (v_i+v_j) = 0. Das ist T277. Die Schranke 2^δ−1 ist dort grob.
- §4 Abschluss: korrekt. ∏ℓ_j = 0 ist eine lineare Klausel ⋁(ℓ_j = 0); Klassen „CNF über linearen Klauseln“ sind unter Elimination abgeschlossen, je Klausel ≤ d+1 Formen nach Gauss.
- Einordnung: Das Verfahren ist Davis–Putnam-Variablenelimination über linearen Klauseln (Res(⊕)/Res(lin)). Die §5-Prämisse m_neu ≤ m_entfernt ist das Kriterium der *bounded variable elimination* (SatELite, Eén–Biere 2005; EXTERN, aus Erinnerung). Für b = 1 verlangt sie C(p,2) ≤ p, also p ≤ 3 aktive Vorkommen.
- §6 (Owner): Jede k-Klausel ist ein bedingt-linearer Block mit δ = 1. Folglich ist die Blockauswahl mit Bedingungsschranke so schwer wie das Ausgangsproblem.
- Zusatz (EXTERN, ungeprüft): Auf UNSAT-Eingaben liefert eine solche Elimination eine reguläre Res(⊕)-Widerlegung; dafür gibt es exponentielle Untergrenzen (Efremenko–Garlik–Itsykson 2024). Auf SAT-Seite folgt daraus nichts direkt, weil die Arbeit auf SAT- und UNSAT-Varianten verschieden sein kann.
- Kleinste fehlende Implikation unverändert in Form: eine polynomial bestimmbare Blockfolge mit Σ_t m_t ≤ poly. Für Positive 1-in-3 heißt das: In jedem blockierten Rest gibt es einen Block mit Σ_j(Anzahl Kreise_j) ≤ entfernte Bedingungen. Das ist eine strukturelle Vermutung über K_U, keine Kostenfrage.
- Nachtrag 2026-12-06 (Owner-Beispiel F_n = ∧_{i<j} x_i x_j = 0): korrekt. Bei Elimination von x_1 sind alle v_i = 0; die Kreisbedingungen g_i g_j (v_i+v_j) sind identisch 0, und es entstehen 0 neue Bedingungen. Die Schranke 2^δ−1 (bzw. die Kreiszahl) misst potenzielle Arbeit. Maßgeblich ist die Zahl der *nichttrivialen* neuen Bedingungen nach Vereinfachung (genau das zählt BVE: nicht-tautologische Resolventen). Gemeinsame Anwendbarkeit T271.3 + T287 + T325–T330 + Thm 11.5: Die Komposition ist ein festes Portfolio mit polynomialer Laufzeit pro Schritt und ≤ n Runden. Ihr Erfolg ist genau K_U = ∅ für dieses Portfolio (vgl. UNIFIED §9–§10); keine der vier Quellen enthält eine Aussage, die einen Stillstand ausschließt.

## 8. V9 §5.1/§9.14–9.17 (Owner, 2026-12-06; Upload sha256-identisch mit `manuscript/originals-V5-V9/…v9_EN.md`)
- Kor. 5.3 (Z. 362): Ein Ausdruck mit m Blättern, ≤ m−1 Konjunktionen und n Projektionen lässt sich polynomial konstruieren. Das ist korrekt. Dieselbe Zeile sagt aber selbst: „Its evaluation is not necessarily polynomial … unresolved cost of obtaining the bit.“
- Halbierungsbaum mit I_B = V_B ∩ V_B̄: Die Blockauswahl ist erledigt, die Streichung ist korrekt. Die Auswertung eines Knotens braucht eine Relation auf I_B, kostet also ≤ 2^{|I_B|}. Das entspricht T262 UB-4 bzw. der Branch-Breite. Auf Expandern gilt |I_B| = Θ(n) (T272 §4).
- §9.16-Tabelle (Z. 924–931): nur für die Klasse aus Thm 9.15. Spalte „Random SAT“: 0/10 (Ausgabe des Algorithmus, „not independently benchmarked“). Geplante Instanzen: 10/10. Höchstens 4 Kandidaten.
- Thm 9.13–9.16 sind klassenspezifisch (vgl. V17 §11.2.1).

## 9. Owner-Literaturabgleich (2026-12-06)
- Keine Gegenschranke in §15 bzw. im COUNTERWITNESS-REGISTER stützt sich auf ETH. Geprüft per grep, 0 Treffer. Prisma R_min ≥ 2^{n/2} und `not_polyShared` (2^{3m}) sind unbedingte Untergrenzen für die jeweils tatsächlich ausgeführte Operatorklasse. Eine Widerlegung von ETH ändert daran nichts.
- „ETH is False“ (OpenAI, 10/2026): EXTERN und ungeprüft, die Arbeit liegt nach dem Wissensstand des Prüfers. Selbst wenn sie stimmt, bleibt die angegebene Laufzeit superpolynomial. Für PNP-001 ändert sich kein Status.
- W(F) = Σ_{Exec(F)} w(e) ist richtig formuliert. Die Gegenzeugen in §15 messen bereits Exec-Arbeit, nicht Zustandsräume: `mcount_ge` zählt die tatsächlich erzeugten DAG-Knoten.
- Offene Pflicht (unverändert): eine Schranke W(F) ≤ poly für einen konkreten Algorithmus. Mit Cook-Selbstreduktion ist das äquivalent zu P = NP. Keine der zitierten Arbeiten liefert sie.

## 10. W(F), Ladungsargument und fehlender Polynomialsatz (Owner-Auftrag „Final Reconstruction“, 2026-12-06)

### 10.1 Definition W(F)
Sei R eine feste deterministische Wort-RAM-Maschine mit Wortlänge O(log|F|). Bit-Arithmetik wird pro Bitoperation gezählt. Exec(F) = (e_0, …, e_{T−1}) ist die Folge der ausgeführten Instruktionen auf Eingabe F. Dazu gehören Konstruktion, Operatorauswahl und -entdeckung, Fehlversuche, Speicherzugriffe, Rekonstruktion und Schlussprüfung. Dann ist W(F) := Σ_{e∈Exec(F)} w(e), wobei w(e) die Bitkosten von e sind.
Ziel (Owner §13): ∃ C,k ∀ F ∈ SAT: W(F) ≤ C|F|^k und F(R(F)) = 1.

### 10.2 Satz A — Thm 11.5 ist eine exakte Charakterisierung, kein Hebel (BEWIESEN, Lean)
`lean/consolidation/C_V17_Thm115_Equiv.lean`. Axiome: nur propext, Classical.choice, Quot.sound; kein sorry.
- (a) `telescope_bound`: Aus w_i + Ψ_{i+1} − Ψ_i ≤ Q(u_i − u_{i+1}), Ψ_T ≥ 0, u_T ≥ 0 und Q ≥ 0 folgt Σw ≤ Ψ_0 + Q·u_0. Das ist V17 Thm 11.5.
- (b) `premise_of_any_run`: Jeder Lauf erfüllt die Prämisse mit Q = 0, u ≡ 0 und Ψ_i = Restarbeit Σ_{j≥i} w_j. Dabei ist Ψ_0 = W(F).
Folge: „Die Prämisse von Thm 11.5 gilt mit polynomialen Q, B, p“ ist äquivalent zu „W(F) ist polynomial“. Thm 11.5 liefert die Polynomialität nur, wenn Ψ und u unabhängig von der Laufzeit nach oben beschränkt werden, und zwar durch lokale Gesetze.

### 10.3 Ladungsschema
Gesucht ist eine Abbildung χ: Exec(F) → Res(F) in eine Ressourcenmenge mit |Res(F)| ≤ poly und Last Σ_{e: χ(e)=r} w(e) ≤ poly für jedes r. Die rekonstruierten Gesetze liefern folgende Ressourcen:

| Ressource r | Gesetz, das die Last pro r beschränkt | Status | gedeckte Exec-Schritte |
|---|---|---|---|
| Eingabeklausel / (Klausel, Variable) | Kor. 5.3 (V9), Halbierungsbaum | BEWIESEN (symbolische Konstruktion ≤ 2m+n−1) | Konstruktion |
| Rangeinheit r_i (u = d_0 − R_g ≤ n) | T286/T287 geführte Gauß-Elimination G ≤ 5m(b+1)², §7 | BEDINGT (Gatterkorrespondenz nicht mechanisiert) | affine Fortschrittsschritte |
| Block mit min(d_P, d_D) ≤ O(log N) | T271 | BEWIESEN, nur auf dieser Klasse | Blockauswertung |
| Effektiver Träger L_f, L_g | T270 | BEDINGT (L_f, L_g bzw. symbolische Regel poly) | Transformationen |
| Erzeugte DAG-Knoten (S_{i+1}+D_i = S_i+C_i) | T283-Bilanz | Identität korrekt; ΣD ≤ S_0 + ΣC beschränkt nur Löschungen, nicht Erzeugungen; `not_polyShared` WIDERLEGT (8^m) | — |
| Semantische Restfunktion F|ρ (Kontext-Caching) | Huang–Darwiche: Trace = Decision-DNNF (EXTERN) | Last poly ⇔ Zahl besuchter Restfunktionen poly | Auswahl, Fehlversuche |
| Erfüllende Belegung x*(y) = U(y) | T141 | Identität BEWIESEN; Kosten = Auswertung von U, V über alle Eliminationsstufen | Rekonstruktion |

Ableitungsversuch mit dem natürlichen Potential u = d_0 − R_g (T60-Zeile S_g = 2^{d_0−R_g}), Ψ = Größe der aktuellen Darstellung:
1. Schritte mit r_i ≥ 1 kosten ≤ Q(N)·r_i (Gauß-Elimination, T287). Damit ist die Prämisse erfüllt.
2. Schritte mit r_i = 0 (Stillstand, Fehlversuch) haben w_i > 0 bei Δu = 0. Sie müssen aus Ψ bezahlt werden, also muss Ψ fallen.
3. Nach T363 §16.2 tritt Stillstand genau dann ein, wenn die aktuelle affine Hülle S ≠ aff(Sol) ist. Ist die Hülle exakt, ist die Festlegung kostenlos. Die Berechnung von aff(Sol) entscheidet aber SAT (§16.4).
4. Im Stillstand gibt es nur zwei Fortsetzungen. (i) Verzweigung: die Last liegt dann auf Restfunktionen F|ρ, deren Anzahl im syntaktischen Fall 8^m beträgt (`not_polyShared`, Lean) und im semantischen Fall mit fester Ordnung ≥ OBDD-Breite ist (Perfekt-Matching-Schranke, EXTERN). (ii) Ein nicht-affiner Operator: dann wird das Abschlusslemma aus T287 benötigt, das OFFEN ist.
Das Ladungsargument schließt also für alle Schritte mit Rangfortschritt. Es schließt nicht für die Stillstandsschritte.

### 10.4 Der fehlende Polynomialsatz (genau eine Aussage)
**(MS)** Es gibt eine in Polynomialzeit berechenbare Auswahlregel σ und ein Polynom P, sodass für jede erfüllbare Positive-1-in-3-Instanz F gilt: Die σ-gesteuerte Evolution erreicht eine Belegung x mit F(x) = 1, und die Gesamtarbeit aller Stillstandsschritte (r_i = 0, einschließlich Fehlversuchen) ist ≤ P(|F|).

Satz C (BEWIESEN, Papier): (MS) ⇔ Positive 1-in-3-SAT ∈ P.
- ⇐: σ := Entscheidungsverfahren mit Selbstreduktion. Es gibt keine Fehlversuche, und es sind n Festlegungen nötig.
- ⇒: R wird mit Uhr C|F|^k getaktet, danach wird die gefundene Belegung geprüft.
Damit ist (MS) keine neu eingeführte Pflicht. Satz A plus §10.3 zeigt, dass jedes Ladungsargument für die Evolution genau (MS) liefern muss. Die rekonstruierten Gesetze decken alle Schritte mit Rangfortschritt. Keines beschränkt die Stillstandsarbeit universell. Jedes Kandidatengesetz dafür ist entweder klassenspezifisch (Thm 9.13–9.16, T271), widerlegt (PolyShared, R_min am Prisma) oder OFFEN (T287-Abschluss).

### 10.5 Literaturstatus (Owner §11)
- „The Exponential Time Hypothesis is False“ (OpenAI): Primärquelle `paper.pdf` geladen am 2026-12-06 (sha256-Präfix 5b1612dc2eebb2ca), Stand „17 October 2026, revised 25 October 2026“. Abstract: deterministisches exaktes #k-SAT für k ≥ 2 in Zeit (n+m)^{O_k(1)} · 2^{n/(log n)^{1/2+o(1)}} mit poly-Speicher. Die Aussage ist ZITAT. Den Beweis habe ich nicht geprüft (EXTERN). Die Laufzeit ist superpolynomial. Keine Gegenschranke dieser Rekonstruktion hängt von ETH ab (§9).
- Marx, Darwiche, Huang–Darwiche, FAQ, AMC u. a.: Sie stützen einzelne Mechanismen, liefern aber kein (MS) (Owner-Urteil, übernommen).

### 10.6 Urteil
Ein vollständiger, nicht-zirkulärer Beweis polynomialer Gesamtarbeit ist im Korpus nicht rekonstruierbar. Ergebnis B, Konfidenz 0.9:
- Satz A und `not_polyShared` sind formal bewiesen.
- Die Stillstandsanalyse beruht auf T363 §16 (Lean-Dateien kompilieren 19/20).
- Residuum: ein ungeprüftes Kandidatengesetz außerhalb der durchsuchten Quellen (Chats/Archive, die nicht im Repo liegen).

### 10.7 Datierte Korrekturen (Owner-Review, 2026-12-06), am Quelltext T363 Z. 397–433 geprüft
- **§10.3 Schritte 3–4 korrigiert.** ~~„Stillstand tritt genau dann ein, wenn S ≠ aff(Sol)“~~ ist FALSCH. T363 §16 Z. 404: 74 von 75 SAT-Stillständen sind hull-exakt. Dort ist nach §16.3 jede einzelne Festlegung erfüllbarkeitserhaltend (freie Faktorwahl, BEWIESEN). Die Festlegung fügt eine Gleichung hinzu (r_i = 1) und wird damit als Rangfortschritt geladen. Verzweigung ist dort nicht nötig. Die nicht geladene Arbeit beschränkt sich auf **nicht-hull-exakte Stillstände** (§16.4: Lücke = Hull-Exaktheit von Cl auf „positive 1-in-3 + affine Nebenbedingungen“). Beispiele sind `r13-n150-m97-17` (dort hilft FORCE2, §17) und die 34 SAC-Gegenbeispiele (§16 Z. 413).
- **(MS) herabgestuft.** (MS) ist ein *hinreichender* Weg, keine eigenständige Voraussetzung für P = NP. Die Richtung „⇐“ in Satz C gilt nur unter Annahme A: Die Architektur erlaubt als Auswahlschritt die Festlegung eines beliebigen, in Polynomialzeit gewählten Literals. Für die konkrete Architektur ist A nicht belegt. Status von Satz C: BEDINGT (unter A).
- **Thm 11.5.** Der Satz bleibt ein gültiger Kostensatz. Satz A schließt nur die zirkuläre Anwendung aus, also Ψ oder u aus der Laufzeit selbst zu gewinnen. Die Formulierung „kein Hebel“ ist zurückgenommen.
- **Konfidenz.** ~~0.9 für Ergebnis B~~ bezieht sich nur auf den durchsuchten Teil. Das ist kein Nachweis, dass der Gesamtkorpus keinen Beweis enthält. Für den Gesamtkorpus gilt: OFFEN. Fehlende Quellen siehe 10.8.
- **Korrigierte Formulierung der offenen Stelle.** Offen ist eine Kostenschranke für die Behandlung nicht-hull-exakter Stillstände: FORCE2 (§17), RETRACT (§18), PHASE und weitere Operatoren, einschließlich Fehlversuchen. Hull-exakte Stillstände sind durch §16.3 gedeckt.

### 10.8 Noch nicht durchsuchte Quellen
1. Archivierte Chats (ChatGPT/Claude). Auf dem Server liegt kein Export.
2. Manuskripte V11, V18, V19, V23 und V26 fehlen im Repo. V20 und V22 liegen nur als PDF vor und wurden nicht volltextgeprüft.
3. Branch `recovery-2026-12-05`: Die 2 040 Einträge wurden nicht vollständig auditiert.
4. Originalquellen zu T139, T142, T143 sowie T1, T4, T25, T31, T48, T60, T65, T72, T76 wurden nicht einzeln gegen den Auftrag abgeglichen.

### 10.9 Vertrag beendet (Owner, 2026-12-06)
~~(MS) als Ziel~~: zurückgezogen, ebenso alle danach eingeführten architekturspezifischen Pflichten. Die formalen Ergebnisse (Satz A, `not_polyShared`) und die Korrekturen in §10.7 bleiben bestehen. Die Konsolidierung steht in `ESTABLISHED-RESULTS-SCOPE-2026-12-06.md`.
