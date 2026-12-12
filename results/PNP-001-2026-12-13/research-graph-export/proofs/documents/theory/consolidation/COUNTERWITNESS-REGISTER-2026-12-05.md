# Gegenzeugenregister — komplementäre Rekonstruktion (INTERN) — 2026-12-05

Zweck: Für jeden Operator wird festgehalten, welcher Gegenzeuge auf einer **erfüllbaren** Instanz ihn blockiert und welcher **vorhandene** Operator dieselbe Instanz nachweislich löst. Es enthält keine Laufzeitaussage für R5 und keine Widerlegung von R5. UNSAT-Beispiele gehören zum Widerlegungsweg und stehen nur am Ende.

## A. Übergänge (blockiert → löst)
| # | Gegenzeuge | Blockiert / widerlegte Notwendigkeit | Löst (vorhandener Operator) | Beleg / Status |
|---|---|---|---|---|
| 1 | T360, β = m bei SAT | „alle Faktorentscheidungen erzwungen“; FORCING | direkte Faktorauswahl bei unabhängigen Faktoren | T360 `two_solutions` (Lean) |
| 2 | T361, SAT bei φ ≤ 0 | „φ > 0 notwendig“ | andere Operatoren (φ>0 nur hinreichend) | T361; siehe auch #8 |
| 3 | T362, eindeutiger Zeuge | lokale Faktorauswahl | global konsistente Selektion s | T362 `mem_iff` (Lean) |
| 4 | T363 §20.4, Rest mit 6 Lösungen | FORCING, PHASE, FORCE2, jede Ein-Richtungs-Retraktion | CSPLIT (fallabhängige Richtungen) | Selbsttest 600 Inst./442 SAT/0 Fehler; Stalls PHASE 75 → lineare Zert. 59 → Literale 58 → NAND 1 → CSPLIT 0; **nur n ≤ 18** (Evidenz) |
| 5 | T363 §23.16, 5 Variablen, 4 Paare, 12 Lösungen | Ein-Richtungs-Retraktion, wertabhängige Translation (MI-21 (A)), T_{a,b} | 3^ν-Verzweigung §21.9: ν₀ ≤ ν* = 2 ⇒ ≤ 9 lineare Systeme | §21.9 `T363_Pack.lean` (BEWIESEN); Verknüpfung hier neu, nur Anwendung |
| 6 | T363 §23.20, 9 Lösungen vor/nach Kontraktion | „Packungsrang sinkt je Schritt“ | AND-Elimination (Dimension und Generatorzahl sinken) | `rank_law` |
| 7 | T363 §23.21 (`T363_HullCex.lean`) | „Hull-Closure bleibt nach Kontraktion erhalten“ | erneute PHASE-Closure findet v = 0 | Lean rc=0 |
| 8 | **Prismenfamilie** (Owner 2026-12-05), r gerade | φ ≤ 0; keine erzwungene Entscheidung; ν* = r/2 (linear); affine Überdeckung ≥ (3/2)^{r/3}; 3^ν-Methode exponentiell; PHASE/FORCE2 ohne neue affine Folgerung | (i) Matching: jede Variable kommt genau 2× vor ⇒ V21 Prop 3.4 (Edmonds) entscheidet und konstruiert; (ii) Wurzel ist hüllen-exakt ⇒ R4 `free_commit` gilt dort | siehe B |
| 9 | r13-n150-m97-17 (T363 §17) | PHASE+COMMIT (Hüllen-Exaktheit auf erreichtem SAT-Zustand) | FORCE2, +38 Ableitungen, verifizierter Zeuge, 1,5 s | Einzellauf (Evidenz, n = 1) |

**Struktur, die das Register zeigt:** #5 und #8 sind gegenläufig. Bei #5 versagt die Retraktion, und die Packung löst. Bei #8 versagt die Packung (ν* linear), und das Matching löst; das ist ein Blatt, das nicht affin ist und trotzdem polynomiell entscheidbar bleibt. Genau so einen Mechanismus verlangt T363 §23.12(d). Keiner der vorhandenen Operatoren deckt beide Fälle mit derselben Messgröße ab. Das ist die Form, in der R5\* offen bleibt.

## B. Prismenfamilie — Prüfstatus
Klauseln E(a_{i−1}, a_i, c_i), E(b_{i−1}, b_i, c_i), i ∈ ℤ_r; 3r Variablen, 2r Klauseln.
| Aussage | Status |
|---|---|
| Zeuge a = b = 0, c = 1 | BEWIESEN, Lean `lean/T363_Prism.lean` `Prism.witness` (rc = 0, propext/Quot.sound) |
| Lösung ⇔ c_i = 1+a_{i−1}+a_i = 1+b_{i−1}+b_i, a_{i−1}a_i = 0, b_{i−1}b_i = 0 | BEWIESEN, Lean `sol_iff` |
| h = a+b konstant entlang des Zyklus (Paritätsschritt) | BEWIESEN, Lean `h_const` |
| h = 0: jede unabhängige Menge a des Zyklus C_r, b = a | BEWIESEN, Lean `indep_sol` |
| h = 1: alternierendes a, b = 1+a, c ≡ 0 | BEWIESEN, Lean `alt_sol` |
| Paritätsrest hat Dimension r+1 | BEWIESEN (Prosa): 3r Variablen, Rang 2r−1 |
| aff(Sol) = gesamter Rest | BEWIESEN (Prosa): Differenzen e_i-Lösungen (r ≥ 3) und h=1-Lösung sind unabhängig (a-Teile e_i; nur die h=1-Differenz hat b−a ≠ 0) ⇒ Cl kann nichts ableiten, jede gültige Ableitung ist trivial |
| #Sol = L(C_r) + 2 (Lucas-Zahl, unabhängige Mengen) | BEWIESEN (Prosa) aus `sol_iff`; neu notiert, nicht im Owner-Text |
| φ = 2^{r+1}(1 − r/2) | BEWIESEN (Prosa): 2r Defekte der Kodimension 2, je ¼ |
| ν* = r/2 | BEWIESEN (Prosa): Obergrenze ⌊(r+1)/2⌋ = r/2; erreicht durch a-Defekte (a_0,a_1),(a_2,a_3),… |
| affine Überdeckung ≥ (3/2)^{r/3} | BEWIESEN (Prosa) über §23.12(b) auf dem Schnitt h = 0, a_{3j} = 0; Schnitt mit affinem Raum bleibt affin |
| Vorarbeit im Bestand | Proofbook 60 Treffer zu „prism“, im Kontext Färbungs-Prismen C₅×K₂ (T299/T302). **Keine identische Exact-One-Konstruktion gefunden** (Suche nur per Schlagwort, nicht inhaltlich vollständig) |

## C. Elementare Kontrollen GZ-01 bis GZ-03 (nur GZ-02 ist UNSAT)
| Beispiel | Befund |
|---|---|
| GZ-01 E(x,a,b)∧E(x,a,c)∧E(x,b,c) | SAT, einziger Zeuge x=1. Über F₂ erzwingt PHASE x=1 direkt (a=b=c). Der Fall blockiert nur einen blinden Commit x=0, und den schließt R4 bereits aus |
| GZ-02 alle vier Tripel auf {a,b,c,d} | UNSAT: über F₂ ergibt die Summe 0=0, also keinen Widerspruch; über F₃ ergibt sie 0≡1, also einen Widerspruch. Ein Charakteristik-Beispiel für den Widerlegungsweg |
| GZ-03 E(x,y,z), 111 ∈ aff | Das ist der Defekt aus V21 Thm 5.1, abgedeckt durch T363HC / T358 `triangle_not_coset` |

## D. Externe Bezüge (EXTERN, nicht selbst gelesen)
Edmonds 1965 (Matching); Valiant 1979 (#P, Permanente); Raghavan 1988 (pessimistische Schätzer); Gwynne–Kullmann 2014 (SLUR_k = UC_k). Sie stützen die Trennung von Darstellung, Widerlegung, Zählung und Konstruktion. Für keine Pflicht sind sie Prämisse.

## E. Kubisch-bipartite Matching-Familie (Owner 2026-12-05) — unabhängig nachgeprüft (Claude, refute-first)
Instanz: G zusammenhängend, kubisch, bipartit, |L| = |R| = n; Variable x_e je Kante, Exact-One an jedem Knoten. Sol = perfekte Matchings. Das ist ein Spezialfall der Klasse „jede Variable genau 2×“, also V21 Prop 3.4.
| Aussage | Prüfung | Status |
|---|---|---|
| Sol ≠ ∅, Zeuge in O(n^{3/2}) | Hall + Hopcroft–Karp | EXTERN (klassisch) |
| rank A = 2n−1, dim S = n+1, Ax = 1 konsistent | Inzidenzmatrix eines zusammenhängenden Graphen; Zeilensumme 0 = 2n mod 2 | BEWIESEN (Prosa) |
| **aff(Sol) = S** | Owner-Beweis nachvollzogen: G/M ist Euler-Digraph (2 ein, 2 aus) und zusammenhängend, also stark zusammenhängend. Jeder Zyklus ist eine ±1-Zirkulation; nach Addition von k·𝟙 ist sie nichtnegativ und zerfällt in gerichtete Zyklen; auch 𝟙 ist eine Summe gerichteter Zyklen. Mod 2 erzeugen gerichtete Zyklen = M-alternierende Zyklen also den Zyklusraum. Kontraktion des Matchings (eines Waldes) erhält den Zyklusraum (Dimension n+1 auf beiden Seiten) | BEWIESEN (Prosa, geprüft); Lean OFFEN |
| φ = 2^{n+1}(1 − n/2) | Projektion auf 2 Kanten eines Knotens enthält 10, 01, 00; das spannt F₂² affin, also \|B_v\| = 2^{n−1} | BEWIESEN (Prosa) |
| T360: β = m = 2n | β = Zahl der am Propagations-Fixpunkt mehrdeutigen Klauseln (T360:35). Keine Kante ist erzwungen: Jede Kante liegt in einem PM, und jede fehlt in einem PM, denn reguläre bipartite Graphen sind matching-covered | BEWIESEN (Prosa) |
| (n+1−2n/g)/2 ≤ ν₀ ≤ ν* ≤ ⌊(n+1)/2⌋ | Quotient nach W: an jedem Knoten 0 oder genau 2 gleiche Formen ≠ 0 (ℓ₃ = ℓ₁+ℓ₂); Träger knotendisjunkte Zyklen der Länge ≥ g; Kantenformen spannen den Dual | BEWIESEN (Prosa, geprüft) |
| \|Sol\| ≥ (4/3)^n | Voorhoeve 1979 / Schrijver 1998 | EXTERN |
| Affine U ⊆ Sol: \|U\| ≤ 2^{2n/g} | lokaler Schritt BEWIESEN Lean `Prism.onehot_affine_le2`; danach Grad ≤ 2, also Pfade und Zyklen, Zyklen tragen je 2 PM | BEWIESEN (Lean lokal + Prosa) |
| L_min ≥ (4/3 · 2^{−2/g})^n; g = 6: ≥ 1,0583^n | Folgt aus den beiden vorigen Zeilen | BEDINGT nur auf EXTERN (4/3)^n |
| lineare Schnittbreite für Expander | T267 Lemma 267.3 (d-regulär, beliebiges d) überträgt nur die Mittelmenge \|S_t\| ≥ εv; die q_t-Schranke von T267 betrifft RGB-Schnittstellen, nicht Matchings | Übertragung der Mittelmenge: korrekt; Schnittstellen-Zahl für Matchings: nicht belegt |
| #PM auf kubisch-bipartiten Graphen #P-vollständig | Dagum–Luby 1992 | EXTERN (nicht gelesen) |

**Einordnung (wichtig).**
1. Die Familie liegt vollständig in einer bekannten P-Klasse, nämlich Exact-One mit höchstens zwei Vorkommen pro Variable (V21 Prop 3.4). Die eliminierten Bedingungen sind deshalb nicht notwendig für effiziente Konstruktion im Allgemeinen. Über R5\* auf der Restklasse sagt das nichts.
2. **Gegen unser Portfolio V\* gelesen:** Die Wurzel ist hüllen-exakt (aff(Sol) = S), also gilt dort R4 `free_commit`, und jeder erste Commit ist zulässig. Danach ist der Restgraph nicht mehr regulär. Kanten ohne PM entsprechen einer Dulmage–Mendelsohn-Struktur, keiner affinen. **Offene, eng gefasste Frage Q-M1:** Bleibt Cl nach Commits auf dieser Familie hüllen-exakt, oder blockiert ein späterer blinder Commit? Keine Messung ist gelaufen, nur die Formulierung steht.
3. V\* enthält keinen Matching-Operator. V21 Prop 3.4 ist bewiesen und darf als Portfolio-Glied aufgenommen werden; dann ist die Familie trivial abgedeckt. Das ist eine Wahl des Portfolios, keine neue Mathematik.
4. Neuheit: Die Matching-Reduktion ist klassisch. Neu ist nur die Zusammenführung der PNP-001-Parameter. Eine Neuheitsprüfung gegen die Literatur steht aus.

## F. Selektor-Familie F_H (Owner 2026-12-05) — geprüft
Ersetzung E(x,y,z) ↦ E(x,y,u), E(z,t,v), E(u,v,0) sowie E(s,t,0).
| Aussage | Prüfung | Status |
|---|---|---|
| lokal: s=0 ⇒ x=y=z=0; s=1 ⇒ E(x,y,z); beide Fortsetzungen existieren | Lean `lean/T138_Selector.lean` `Sel.sound`, `complete0`, `complete1` (rc=0, Standard-Axiome) | BEWIESEN |
| #Sol(F_H) = 1 + #Sol(H), wenn jede Variable vorkommt | aus der lokalen Aussage; u,v,t sind eindeutig bestimmt | BEWIESEN (Prosa) |
| Zeuge in O(n+m), eindeutig, falls H UNSAT | s=0-Zeuge explizit (`complete0`) | BEWIESEN |
| deg_PC(F_{H_N} ∧ s=1) ≥ deg_PC(H_N) | Eine Widerlegung von F' wird mit t:=0, u:=z, v:=1+z und einer erfüllenden Belegung des Konstantengadgets substituiert. Sie geht in eine Widerlegung von H über; neue Axiome werden zu Folgerungen der Boole-Axiome (Grad 2); affine Substitution erhöht den Grad nicht | BEWIESEN (Prosa) |
| deg_PC(H_N) = Ω(N) | T138 §§3–5: **zufällige** Familie, Ω(N) und UNSAT nur **w.h.p.** (Alekhnovich–Razborov 2003 Kor. 4.7, im Original gelesen laut T138:26) | BEDINGT: „w.h.p.“; Existenz pro N gesichert, keine explizite Konstruktion |
| Hüllenlücke dim S − dim aff(Sol) = Ω(N) | d_H ≥ deg(H) − O(1), denn UNSAT in d Variablen ist mit Grad d+O(1) widerlegbar; S(F_H) ⊇ s=1-Schicht und s=0-Punkt | BEWIESEN (Prosa), unter der w.h.p.-Annahme |
| weiterer Zeuge NP-vollständig; Eindeutigkeit, „s=0 auf allen Lösungen“, dim aff = 0 jeweils coNP-vollständig | direkte Reduktion über #Sol = 1 + #Sol(H) | BEWIESEN (Prosa); klassisch (Another-Solution-/Backbone-Härte) |
| Variablen-/Klauselzahl n+2m+6 / 3m+4 | hängt vom Konstantengadget ab | nicht nachgezählt |

**Einordnung gegenüber R5 und unserem V\*.**
1. Die Familie ist erfüllbar, aber an der Wurzel nicht hüllen-exakt. Ein Commit erhält SAT genau dann, wenn er mit s=0 verträglich ist (ein Originalliteral auf 0, s=0, t=1). Jeder Commit x=1 oder s=1 macht die Instanz unerfüllbar.
2. Lemma Ü (REFUTER-LEMMA-U): Ein Zyklus ohne CSPLIT, der s=0 ableitet, liefert eine PC-Widerlegung vom Grad ≤ 6+2ν₀. Wegen Ω(N) kann Cl s=0 also nicht ableiten, es sei denn ν₀ = Ω(N). **Konsequenz:** V\* muss hier richtig *wählen*, statt zu *folgern*. Das ist eine scharfe Prüfinstanz für R5_min, also dafür, dass der gewählte Commit SAT erhält. Wie V\* bei einem Stall Option 0 tatsächlich wählt, ist nicht geprüft, und es ist kein Lauf erfolgt.
3. Das bestätigt die Owner-Unterscheidung: Ein Implikationszertifikat ist nicht nötig, es genügt ein SAT-erhaltender Schritt. Konkret: Der Versuch s=0 lässt sich in Polynomialzeit prüfen (Zeugenprobe). Ein Portfolio-Glied „Zeugenprobe auf trivialen Belegungen“ würde die Familie abdecken. Das ist eine Wahl des Portfolios.
4. Neuheit: Die Selektor-/Padding-Konstruktion ist klassisch. Neu ist nur die Kopplung an T138, Lemma Ü und R5_min.

## G. Symbolische Kompression (Owner 2026-12-05) — geprüft
| Punkt | Prüfung | Status |
|---|---|---|
| G1 DNNF-Familie H_G | bereits T363 §23.22 + `lean/T363_DnnfFamily.lean` | **bestehend, nicht neu verbuchen**; DNNF-Untergrenze und Projektionsabschluss EXTERN |
| G2 jede partielle Belegung p: SAT(H_G\|p) linear | Fälle je Kante: s frei ⇒ z_u z_v = 0, s=0 ⇒ z_u⊕z_v = 1, s=1 ⇒ z_u=z_v=0; Lean `lean/T363_DnnfExt.lean` `prefix_free/s0/s1` (rc=0); danach 2-SAT (Aspvall–Plass–Tarjan, EXTERN) | BEWIESEN (lokal Lean + EXTERN). Bedeutung für T359: Ein effizientes Präfix-Orakel braucht hier keine kompakte Gesamtdarstellung |
| G3 Tseitin, kubischer Expander, erfüllbar (Σ b_v ≡ 0) | rank A = n−1, dim Sol = n/2+1, \|Sol\| = 2^{n/2+1}; Gauss liefert Zeugen und Zählung | Dimensionen BEWIESEN (Prosa); DNNF ≥ 2^{Ω(tw)} EXTERN; **Zuordnung zu de Colnet–Mengel 2023 (Titel „Tseitin … regular resolution“) nicht geprüft** |
| G4 Exact-One-Kodierung einer Paritätsbedingung | E(a,b,u), E(c,d,v), E(u,v,0), E(a,d,x̄), E(b,d,ȳ), E(c,d,z̄). **Korrektur: zusätzlich E(x,x̄,0), E(y,ȳ,0), E(z,z̄,0) und das Konstantengadget nötig** (positives Exact-One kennt keine Negation). Lean `DX.sound_det` (korrekt und parsimonisch: alle Hilfsvariablen sind Funktionen von x,y,z) und `DX.complete` (rc=0) | BEWIESEN (lokal); DNNF-Übertragung über Projektion EXTERN |
| G5 monotone Schaltkreise für bipartites PM superpolynomial | Razborov 1985 (klassisch); Cavalar u. a. 2025; Rao, ECCC TR26-129 (2026) | EXTERN, nicht gelesen. Rao 2026 liegt nach meinem Wissensstand, Quelle ungeprüft |
| G6 „Traktabilität ⇏ Traktabilität unter affinen Restriktionen“ | Unabhängige E-Klauseln + x_i+x_j=0 ergeben jede Positive-1-in-3-Instanz | korrekt, aber **nicht neu**: Das ist genau die Klasse C aus §16.4 bzw. V21 Prop 8.2 und der Grund, warum R5\* die Stärke von P=NP hat. COMMIT setzt Option 0 eines Defekts, also eine allgemeine affine Form ℓ_j = 0 und keine Koordinate. Abdeckungsbeweise müssen daher C-abgeschlossen sein |

**Zur nächsten Frage (Operatoren nach PHASE/FORCE2/CSPLIT/AND).** Das wäre ein Lauf des Rust-Verfahrens auf synthetischen Familien, also ein Experiment. Es ist nicht ausgeführt, weil die Recovery-Phase Experimente ausschließt. Vorformulierte Prüffragen, je mit Vorhersage vor einer Messung:
- **Q-M1** (Matching, §E): Bleibt Cl nach Commits hüllen-exakt?
- **Q-S1** (Selektor, §F): Wählt COMMIT beim Stall s=0-verträglich?
- **Q-T1** (Tseitin-Gadget G4): Gewinnt PHASE die Paritätsstruktur aus der Exact-One-Kodierung zurück? Ist die Wurzel hüllen-exakt?
