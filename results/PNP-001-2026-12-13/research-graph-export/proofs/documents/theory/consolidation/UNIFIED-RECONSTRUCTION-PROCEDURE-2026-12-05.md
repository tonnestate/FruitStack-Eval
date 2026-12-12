# Einheitliches Rekonstruktionsverfahren U und seine Abdeckungspflicht (INTERN) — 2026-12-05

Konsolidierung vorhandener, bewiesener Bausteine. Es gibt keinen neuen Operator, keinen Lauf und keine neue Behauptung. Jeder Schritt nennt seinen Beleg. Wo die Bausteine noch nicht als ein Programm integriert sind, ist das ausdrücklich gekennzeichnet.

## 1. Zustand
s = (S, Q, K): S affiner Raum (Paritätsrest), Q Produktgeneratoren q_j = ℓ_j·k_j (Defekte, V21 Thm 5.1 / V26 Thm 5.1), K Stapel der Kontraktionen für die Rückrekonstruktion. Eingabegröße N; die Darstellung wächst nicht (§23.21 Invarianten).

## 2. Verfahren U (feste Reihenfolge)
| Schritt | Operation | Korrektheit | Kosten |
|---|---|---|---|
| U1 | Cl/PHASE: affine Folgerungen, Defekt-Elimination | §16.1/16.2 `affine_barrier`; V21 Thm 5.1 | poly |
| U2 | XOR/Gauss auf S | linear | O(N^{c₁}) |
| U3 | AND-Pivot, sonst weiter mit U5 | §23.20 (4); kubisches Kriterium | O(m²·N^{c₂}) |
| U4 | Polare Kontraktion, zurück zu U1 | `T363P.contract` (Bijektion), `contract_witness` | poly |
| U5 | FORCE2 | T363 §17 (gültige Folgerungen) | poly |
| U6 | Zertifizierte Schritte: RETRACT §18, CSPLIT §20.2 | §18.2, `T363R.split_commit` | poly je Kandidat, Kandidaten ≤ poly |
| U7 | **Blockierter Rest R**: Auswahl über das Portfolio P (Abschnitt 3) | jeweils eigener Satz | siehe 3 |
| U8 | Rückrekonstruktion über K, Zeugenprüfung | `contract_witness`, O(n·N) | linear |
| — | Uhr/Verzahnung aller Glieder von P (Levin-Form, T259.1; Levin 1973 Thm 2, Owner-geprüft) | elementar (Portfolio-Satz) | Summe der Glieder × \|P\| |

U1–U6 bilden den bewiesenen Reduktionszyklus. Er hat höchstens n produktive Runden (Potential Φ = (ν\*, h, n)) und kostet **T_red = O(N^{c+3})** (T363 §23.21, BEWIESEN, Exponent c nicht ausgerechnet). Ergebnis: Ein blockierter Rest R ist hüllen-geschlossen, hat keinen Pivot und ist gleich erfüllbar wie F.

## 3. Portfolio P für blockierte Reste (vorhandene Sätze)
| Glied | Anwendbar, wenn | Beleg | Kosten |
|---|---|---|---|
| P1 Packung | ν₀ ≤ K·log N | §21.9 `T363_Pack.lean` (3^ν, exakt) | 3^{ν₀}·poly |
| P2 Dual | d_D = 2m−ρ klein | V21 Thm 6.1 | 2^{d_D}·poly |
| P3 Quadratische Phase | h klein | V21 Thm 6.2 | 2^h·poly |
| P4 Faktorzerlegung | Ränge rangunabhängiger Blöcke klein | V21 Thm 7.1 / Prop 7.2 | Σ Block-Kosten |
| P5 Matching | Eingabe hat ≤ 2 Vorkommen je Variable | V21 Prop 3.4 / 3.5 | poly bzw. 2^{d_B} |
| P6 Extremfall | n = 2r nach Besetzungsquotient | V21 Thm 3.3 | poly |
| P7 d_D = 0 | alle Portkombinationen erreichbar | V21 nach Thm 6.1 | poly |
| P8 Zeugenprobe | triviale Belegungen (z. B. Nullbelegung) erfüllen | Prüfung linear | linear |
| P9 freier Commit | S = aff(Sol) **bekannt** | R4 `T363S.free_commit` | poly |

**Integrationsstand (am Code geprüft 2026-12-05):** U1, U2, U5 und U6 (PHASE, FORCE2, RETRACT, CSPLIT) stehen in `checks/t316/src/bin/factorsel.rs`. ~~U3/U4 sind nicht in Rust umgesetzt.~~ **Korrektur 2026-12-05 (spät):** U1–U4 laufen jetzt als `checks/t316/src/bin/andpiv.rs`, zusammen mit P10 (Kontrollmenge) und P11 (Syndromkorrektur), beides Owner-Sätze. Validierung: 600/600, Lösungszahl erhalten, 0 unsound, Vollständigkeit der Pivot-Suche 0/354 Fehlschläge; Ergebnisse in `ANDPIV-PREDICTIONS-2026-12-05.md`. U5/U6 sind noch nicht in andpiv integriert; sie stehen in factorsel.rs. P1–P8 existieren als Sätze. Sie sind **nicht** als ein integriertes Programm nachgewiesen. Insbesondere P5 und P6 erkennen ihre Klasse an der *Eingabe*. Nach affinen Substitutionen ist die Klauselstruktur im Rest nicht mehr sichtbar, und das Wiedererkennen im Rest ist nicht formuliert.

## 4. Bewiesene Gesamtschranke
T_U(F) ≤ O(N^{c+3}) + min_{p ∈ P anwendbar} T_p(R) + O(n·N). Mit P1 allein: **O(N^{c+3}) + 3^{ν₀}·poly(N)** (FINAL-PROOF-CHAIN-STATUS VII). Diese Schranke ist exponentiell in ν₀; die Gegenzeugen §E/§F zeigen, dass ν₀ linear werden kann.

## 5. Abdeckung auf bekannten Familien (Register-Abgleich, Beleg je Zeile)
| Familie | deckt ab | Status |
|---|---|---|
| T363 §20.4 (6 Lösungen) | U6 CSPLIT | Evidenz n ≤ 18 (600/600, 0 Fehler) |
| T363 §23.16 (12 Lösungen) | P1 (≤ 9 Systeme) | BEWIESEN |
| r13-n150-m97-17 | U5 FORCE2 | Evidenz, 1 Lauf |
| r13-n150 (zertifiziert) | U1–U6 | 12/12 Sat: m97-2 mit V* inkl. CSPLIT Sat in 102 s (2026-12-05); 0 Unsat; Evidenz |
| Prisma (§B) / kubisch-bipartit (§E) | P5; an der Wurzel P9 | BEWIESEN (P5 auf der Eingabe) |
| Selektor (§F) | P8 | BEWIESEN |
| DNNF H_G (§G1) | P8 (Nullbelegung), G2 2-SAT | BEWIESEN |
| Tseitin-Gadget (§G4) | Gauss auf der Paritätsprojektion. Q-T1: U1 (Q₀) gewinnt die Paritäten **nicht** zurück (andpiv B4, Leiter r ≤ 20); P10 \|C\| = 3r | OFFEN (U1 widerlegt als Abdeckung; FORCE2 ungetestet) |

**Lesart:** Jede bekannte Familie wird von *einem* Glied abgedeckt. Kein Glied deckt *alle* ab, und für keine Kombination ist Vollständigkeit bewiesen.

## 6. Die eine offene Pflicht, exakt formuliert für U
**COV(U).** Für jede Eingabe F ∈ C mit Sol(F) ≠ ∅ und jeden von U erreichten blockierten Rest R gilt: Ein Glied p ∈ P entscheidet R mit Zeugen in Zeit ≤ C·N^k, oder U6 liefert einen zertifizierten Schritt. Dabei sind C, k fest und unabhängig von F.

- COV(U) ⇒ P = NP (§16.4 Umkehrung; V21 Prop 8.2). Eine Abschwächung unter diese Stärke gibt es nicht (R5-DEPENDENCY-AUDIT §4).
- **Fehlender Schluss:** Es gibt keine Größe μ auf blockierten Resten, die (i) polynomiell beschränkt ist, (ii) bei jedem zertifizierten Schritt oder beim Übergang zur Meta-Instanz §20.3 streng fällt und (iii) bei μ = 0 die Anwendbarkeit eines Glieds von P erzwingt. Die Kandidaten ν₀, h, d_D, d_B sind durch §E/§F als unbeschränkt nachgewiesen. Für keine Kombination ist (ii) bewiesen.
- **Was ein Beweis leisten müsste:** μ angeben und (i)–(iii) beweisen. Es gibt dafür keinen Ansatz im Bestand. Die Gegenzeugen schließen aus, dass μ eine der einzeln registrierten Größen ist.

## 7. Aussagegrenzen
- „Das allgemeine Problem ist gelöst“ wäre P = NP. Das setzt einen Beweis von COV(U) und dessen unabhängige Prüfung voraus. Bis dahin ist der Status: Verfahren mit bewiesenem polynomiellem Reduktionszyklus, exponentieller Auswertung des Rests in ν₀ und offener Abdeckung.
- Überlegenheit gegenüber CDCL- oder algebraischen Solvern ist nicht belegt. Es fehlen vergleichende Benchmarks; das Manuskript bleibt intern.

## 8. Lean-Neuprüfung T363 (Claude, 2026-12-05, frisch kompiliert)
Lean 4.35.0 + /opt/lean-mathlib, je Datei `lake env lean`, MemoryMax 6G; Axiome je Satz mit `#print axioms` (wo die Datei keine enthielt, angehängt).
- **19/20 Dateien rc = 0**, kein sorry/admit/native_decide/axiom, alle Sätze nur propext, Classical.choice, Quot.sound: Alg, AndDef, AndRank, Compose, DnnfExt, DnnfFamily, Elim, ExistElim, Greedy, H21, HullCex, Pack, PairDrop, Polar, Prism, Quot, Repair, Retr3, Select.
- **T363_Nullity: rc = 1** (4 Fehler, Mathlib-Namensdrift). Laut T363 Z. 381 ohnehin „never compiled, not part of the record“. Kein Satz der Kette stützt sich darauf.
- Grenzen: T363 §15.2 (Rado-Kern) ist Handbeweis, in Lean nur Lemma E; §23.22 (e)–(g) sind Papierbeweise. Die Lean-Dateien prüfen die Einzelidentitäten, nicht die Vollständigkeit der Kette.

## 9. Vollständigkeit der Kette (Owner-Einigung 2026-12-05: Kosten bewiesen, nur Abschluss offen)
- Kosten: T_red = O(N^{c+3}) über V17 Thm 11.5 (BEWIESEN). Das Teleskop zählt produktive Runden; ein blockierter Rest beendet die Kette ohne Zeugen. Vollständigkeit heißt daher: **kein SAT-Eingang endet blockiert**.
- Bereits bewiesene exakte Umformulierung (T363 §16.2–16.4): Stillstand nur bei S ≠ aff(Sol); bei S = aff(Sol) ist Commitment frei. Vollständigkeit der Kette ⇔ Hüllenexaktheit von Cl (+ U5/U6) auf der Klasse; aff(Sol) zu berechnen entscheidet SAT. §20.3: Retraktion verlagert die Schwierigkeit in eine Meta-Instanz derselben Klasse.
- Ältere Bestände T123–T183, T254, T257: dort sind die Sätze überwiegend „PROVED under P = NP“ (OBL-Ω-/Diagonallinie, eingefroren). Sie sind für eine unbedingte Vollständigkeit nicht verwendbar (zirkulär). T257 nennt „open statement W“ ausdrücklich offen. T14 nie angelegt, T250 nie vergeben (Inventar Nachtrag 2).
- Billigste Falsifikation der Hypothese „V* (U1–U6) blockiert auf keiner SAT-Eingabe“: Stresslauf factorsel V* auf erfüllbaren Zufallsinstanzen größerer n, Suche nach einem SAT-Stillstand. Bisher ist kein SAT-Stillstand von V* bekannt (r13-n150 12/12, Selftest 600/600). Das ist Evidenz, kein Beweis. Nicht ausgeführt.

## 10. Kompositionssatz (Owner 2026-12-05) — Prüfung Claude
- R(F) = L_F(L_Rado(R_1(B_1),…,R_r(B_r))): korrekt aus T363 §15.2 (Handbeweis + Lemma E Lean), T271.3 (Zählfaktorisierung #F = 2^{d−ρ}·Π_i(…); daraus SAT ⇔ ∧_i SAT(B_i), da Produkt > 0 ⇔ jeder Faktor > 0; Zeugen setzen sich wegen Rangadditivität über L zusammen) und T363 contract_witness. Status: BEWIESEN (Papier), nicht in Lean.
- Schranke O(N^{c+3}) + N^{O(1)}·Σ_i 2^{μ_i}: korrekt als obere Schranke; der Term (9/2)b_i+3 bleibt BEDINGT (Oum–Seymour EXTERN, b ordnungsabhängig, ANDPIV D2).
- **Restkern-Klasse ist nicht leichter als das Ausgangsproblem (BEWIESEN, elementar):** Zerlegung + Rado + alle Operatoren laufen in Polynomialzeit und sind erfüllbarkeitserhaltend. F ↦ (Restkerne von F) ist also eine Polynomialreduktion von Positive 1-in-3-SAT auf SAT der Restkerne. ~~COV(U) ⇔ SAT auf Restkernen ist polynomiell konstruktiv lösbar.~~ **Korrektur (Owner, 2026-12-05):** Es gilt nur COV(U) ⇒ SAT_Restkerne ∈ P. Die Umkehrung fehlt, weil ein Polynomialverfahren für Restkerne einen Mechanismus außerhalb von U nutzen könnte. Die Reduktion zeigt nur: SAT_Restkerne ist NP-schwer. COV(U) ist die stärkere Aussage über das *feste* Portfolio: K_U := R_SAT ∩ ⋂_i Fail(U_i) = ∅.
- Breitenterm: Korhonen–Oum §5 zitiert Oum–Seymour (b' ≤ 3b+c, 2^{O(b)}·N^{O(1)}), Owner-geprüft. b ist die *minimale* Breite. ANDPIV D2 widerlegt den Satz nicht; es zeigt nur, dass die BFS-Zerlegung in andpiv ungeeignet ist. Status EXTERN (geprüft), nicht formalisiert. Konsequenz: P12 braucht die Approximationszerlegung statt BFS.
- Integrationsstand (Korrektur zur GitHub-Fassung): U3/U4 laufen seit 2026-12-05 in `checks/t316/src/bin/andpiv.rs` (§3). Getrennt bleibt: U5/U6 nur in `factorsel.rs`, U3/U4 + P10–P12 nur in `andpiv.rs`. Kein Programm führt U1–U6 + Portfolio gemeinsam aus.

## 11. Evolvierende Bibliothek L_t (Owner 2026-12-05, T259/T260) — Einordnung Claude
- T259 Thm 259.2 (BEWIESEN, Levin ZITAT aus Erinnerung): Ein uniformer evolutionärer Prozess erreicht Stufe 7 ⇔ P = NP. Die dynamische Fassung ist also äquivalent zur Ausgangsfrage, keine Abschwächung.
- L_∞ ist trivial vollständig (enthält Erschöpfung/Levin-Suche); offen ist nur die Kostenseite. Offline-Entdeckung zählt als Konstante genau dann, wenn danach ein **festes** L_{t*} für alle Eingaben reicht. ~~Die Pflicht lautet damit: ∃ t*: K_{L_{t*}} = ∅, also COV(U) mit U := L_{t*}.~~ (Korrektur 2026-12-08, Owner: nur die hinreichende Offline-Variante; Operatoren entwickeln sich laufzeitintern, siehe ADAPTIVE-OPERATOR-PREMISE-2026-12-08.md) Instanzabhängige Evolution ist selbst ein Algorithmus; ihre Kosten gehören in die Bilanz (T259 §3/§8).
- T260: b ∈ R_n ⇔ SAT ist exakt, aber R_n ist die Teilsummenmenge (bis 2^n Elemente) und daher nur als Erschöpfung exakt. SAT-seitig entschied die Bibliothek 0/12 Instanzen bei n = 12 (8 CAP bei 200.000 Elementen); Lemma 260.3: Fixierregeln forcieren nichts bei mehreren Lösungen. T260 Z. 136: kein Beleg für asymptotischen Vorteil gegenüber Branching.
- Folgerung für den Arbeitsplan: Integration (Schritt 1) und Versagensprofile (Schritt 2) bleiben nötig. Die K_U-Instanzen sind die natürlichen Fitness-Ziele für die Evolution neuer Operatoren; jeder neue Operator braucht Beweis + Kostenschranke, bevor er in U aufgenommen wird.
- Nachtrag (V17 §11.1–11.2.1 lokal gelesen, `manuscript/PNP-001-V17-2026-12-02.md` Z. 1931–2056, 2223): Der Ratensatz W_g ≤ CN^k(R_g+1) ist ausdrücklich *bedingt*. Er setzt eine uniforme Implementierung voraus, die auf jeder Eingabe einen terminalen Rest erreicht, und zählt erfolglose Versuche mit. Die Prämisse ist (AA) = H6. Endliche-Domänen-Erreichung (∀N ∃t_N) wird dort per exhaustivem Trie bewiesen und gilt laut §11.2.1 auch für EXPTIME-vollständige Sprachen. Daher Filter: Jedes Argument für (AA) muss eine NP-spezifische Eigenschaft nutzen, sonst folgte P = EXPTIME (Zeithierarchie). Thm 9.13 (2 Zustände, Matrix [[2,2],[1,0]]) gilt nur für die Familie F_r. (AA) mit festem t* ist ein festes L_{t*} plus polynomielle Adaption, also COV(L_{t*}).

## 12. Rekonstruktion des AA-Übergangs in den historischen Ketten (Claude, 2026-12-05, lokal gelesen)
| Bestand | Was bewiesen ist | Prämisse/Lücke für (AA) |
|---|---|---|
| T175–T183 | Zertifikatsformate sound/vollständig ohne Größenschranke; Kernlemmata | überwiegend „PROVED under P = NP“ (OBL-Ω) → zirkulär |
| T227 | K ≤ Σd_i Erweiterungsschritte, kleinstes induktives I_W | Kosten nur „under P = NP“ (jeder Schritt eine NP-Suche, T227 Z. 15); Vollständigkeit OFFEN (Z. 23) |
| T229 | K ≤ Σd_i + 7m | wie T227 |
| T230 | K ≤ d + ⌊d·log₂(√d·H)⌋ | Kosten „under P = NP“ (Z. 20); Vollständigkeit für D_U unbedingt OFFEN (Z. 26) |
| T259 | Thm 259.2: Stufe 7 ⇔ P = NP | Äquivalenz, kein Übergang |
| T260 | duale additive Evolution exakt | R_n bis 2^n; SAT-seitig 0/12 bei n = 12 |
| T261 | d ≤ ⌊n/2⌋, Laufzeit 2^{⌊n/2⌋}·poly | exponentiell |
| T262 | UB-4: Korrektheit per Strukturinduktion | Relationsgröße ≤ 2^{min(\|S_H\|, d_H)} → exponentiell in der Schnittstelle |
| T263 | Rangüberschuss, Spezialklassen (n = 2r, Kegel) | nur Teilklassen |
| V12/V13/V17 §11.2 | zero repeated discovery cost (Proposition), endliche Domänen per Trie | (AA) = H6 ausdrücklich als Behauptung des Autors; §11.2.1 EXPTIME-Filter |
| V6–V9 | lokal nicht vorhanden (frühestes lokales Manuskript V10; §11.2 erstmals in V12) | nicht prüfbar |
Ergebnis: In keinem lokal vorhandenen Bestand ist der Übergang zu (AA) nichtzirkulär bewiesen. Die einzigen polynomialen Schrittzahlschranken (T227/T229/T230) haben ihre Kostenbeweise unter P = NP und sind invariantenseitig (Widerlegungsrichtung), nicht zeugenseitig.

## 13. T279/T277/T283/T141, Originale V5–V9 und Anwendbarkeit von V17 Thm 11.5 (Claude, 2026-12-05)
- Lean frisch kompiliert (Lean 4.35.0 + Mathlib; T283 mit `lean/build` im LEAN_PATH): T277_GeneralElimination, T279_EliminationFramework, T283_SharedDAG, consolidation/C_T141 fehlerfrei, kein sorry, nur Standardaxiome. (Zwei Fehlermeldungen bei T279 stammen nur aus den nachträglich angehängten `#print axioms` für den Unternamensraum `Circ`.)
- T279 sagt selbst (Kopf Z. 9–25): `wit_sat` gilt für jede ElimRep; `exactOne_poly_of` ist BEDINGT auf `PolyElim E enc`; „NOT established: PolyElim for any E“; Baum-Instanz `Circ` hat Größe genau 2^n(s+1)−1 (`tree_size`). Universeller Erfolg ohne Kostenschranke gilt auch für Erschöpfung; er ist Aussage 2, nicht Aussage 3.
- **Anwendbarkeit von Thm 11.5 auf T279:** Thm 11.5 verlangt w_i + Ψ_{i+1} − Ψ_i ≤ Q(N)(u_i − u_{i+1}) mit polynomial beschränkten Ψ, u. Für eine ElimRep E ist das (mit u = Zahl verbleibender Variablen) genau `PolyElim E enc` in amortisierter Form; `runCost_le` ist der Fall Ψ = 0. Für `Circ` ist die Prämisse **beweisbar falsch**: Summe der Arbeit ≥ tree_size = 2^n(s+1)−1, aber Thm 11.5 gäbe ≤ B(N)+Q(N)p(N). Für T283 ist die Prämisse `PolyShared` (formuliert, nicht bewiesen). T227–T230 beschränken die Zahl der Erweiterungen, deren Schrittkosten aber nur unter P = NP. Thm 9.13 gilt nur für F_r. Die Umbenennung „Anwendbarkeit von Thm 11.5 auf T279“ ist also inhaltsgleich mit „∃ E mit PolyElim“, also mit der offenen Pflicht.
- Originale V5–V9 (Owner-Fund, SHA256 5/5 OK) liegen unter `manuscript/originals-V5-V9/`. V6 Z. 6: „automatic uniform polynomial attainment is the central unproved assertion“. V7 Z. 6 und V8/V9 Z. 18: „author's argument“; V9 Z. 6: „the universal polynomial construction is not yet established“. Die Originale bestätigen §12. Nicht nach GitHub übertragen.
- Nachtrag Kompensation (Owner 2026-12-05): x*(y) = U(y) mit U = 1+∏(1+q_i(0,y)), V analog, ist korrekt (U = 0 ⇒ x = 0 erfüllt; U = 1 ∧ UV = 0 ⇒ V = 0 ⇒ x = 1 erfüllt); Spezialfall von T141/T277. 2^{Σd_i} → Σ2^{d_i} gilt nur bei Produktzerlegung (T271.3). Bei iterierter Elimination ist nach Schritt 1 nur noch eine Gleichung UV = 0 da; Schritt k+1 bildet UV|_{x=0} und UV|_{x=1}, also zwei Kopien des x-abhängigen Teils. Ohne Teilen: Größe 2^n(s+1)−1 (T279 `tree_size`). Mit Teilen: D_n ≤ D_0 + n + ΣM_i (T283), ΣM_i poly = `PolyShared`. Der Endausdruck ist variablenfrei; seine Auswertung ist die SAT-Entscheidung und linear in der DAG-Größe. Damit sind „T_Projektion + T_Auswertung“ genau PolyShared. Owner-Zeile „erstmalige Auswertungsarbeit nicht nachgewiesen“ = dieselbe offene Pflicht.

## 14. R in T358 und selektive Zeugenkonstruktion (Owner 2026-12-05) — Prüfung Claude
- **Satz R_min(G) = |Col₃(G)|/3 (G zusammenhängend, 3-färbbar): BEWIESEN (Papier, Claude nachvollzogen).** Auf einem affinen A ⊆ Col₃ ist c ↦ c_u − c_v affin, Bild Punkt oder F₃; 0 ausgeschlossen ⇒ konstant; zusammenhängend ⇒ A ⊆ c₀ + F₃·𝟙, |A| ≤ 3; die Bahnen c + F₃·𝟙 sind gültig und affin. Schärft T358 §„Why R is forced to blow up“ (dort nur K₃ ⇒ R ≥ 2, Lean).
- Bipartiter kubischer Prismengraph C_{2r}×K₂ (n = 4r): Seite A ≡ 0, Seite B frei in {1,2} ⇒ ≥ 2^{n/2} Färbungen in paarweise verschiedenen Bahnen ⇒ R_min ≥ 2^{n/2}; Zeuge in O(n) per Bipartition (Grund: bipartit, nicht kubisch). Folgerung: Jedes Verfahren, das die Lösungsfamilie exakt als Vereinigung affiner F₃-Nebenklassen trägt (T358), ist auf dieser Familie exponentiell. Polynomiales R ist als Pflicht WIDERLEGT (DO-NOT-RE-ATTACK).
- Selektive Zeugenkonstruktion: Bei T279-Elimination mit bedarfsgesteuerter Auswertung (T349, Kurzschluss im ∨) und Teilen (T283) ist die Wahl des Astes je Variable eine Entscheidung SAT(F|x=b); ohne Orakel ist das Suche mit Rücksprung. Kurzschluss + Memoisierung ist DPLL mit Formel-Caching (Beame–Impagliazzo–Pitassi–Segerlind, exponentielle Untergrenzen für solche Verfahren; EXTERN, aus Erinnerung, ungeprüft). Polynomiale Astwahl ohne Rücksprung haben wir genau dort, wo zertifizierte Schritte greifen (T363 §16.3 freies Commitment bei Hüllenexaktheit, §18 RETRACT, §20 CSPLIT): das ist die Kette U. Die selektive Konstruktion ist also dieselbe Pflicht K_U = ∅, nicht eine neue.

## 15. Abgleich: vollständige Auswertungen × Kostenbeweise (Claude, 2026-12-05)
| Vollständige Auswertung | Kostenbeweis | Kostenparameter | Unbeschränkt nachgewiesen durch |
|---|---|---|---|
| E_x-Komposition (T141/T277/T279) | T279 `runCost_le`, `tree_size` | Ausdrucksgröße 2^n(s+1)−1 ohne Teilen | `tree_size` (Lean) |
| … mit DAG-Teilen (T283) | `dist_elimAll_le` | ΣM_i (`PolyShared`) | **WIDERLEGT (Lean, 2026-12-05):** `lean/consolidation/C_T283_NotPolyShared.lean`, `not_polyShared`; Familie F_m disjunkter Klauseln, Mcount + 24m + 1 ≥ 8^m |
| Strukturinduktion (T262, UB-4) | Lemma 262.3 | 2^{min(\|S_H\|, d_H)} | lineare Schnittstellen (Expander, T272 §4) |
| Fourier-/Zählsumme (T269/T271) | T271.3 | \|ker Lᵀ\| = 2^{2m−ρ} bzw. 2^{min(d_P,d_D)} je Block | Register §E/§F: d_D linear |
| Primal (T271) | Fibonacci-Verzweigung (T272 §2) | ρ·log₂φ | ρ linear |
| Phase (V21 Thm 6.2) | — | h | Register: h linear |
| Packung (T363 §21.9) | `T363_Pack` | ν₀·log₂3 | §E/§F: ν₀ linear |
| Syndrom (P12) | owner, EXTERN Oum–Seymour | (9/2)b+3 | 3-COL-Expander: b = Θ(n) (T272 §4) |
| Affine Nebenklassen (T358) | `total_le` | R | R_min ≥ 2^{n/2} (§14) |
Ergebnis: Jeder vorhandene Kostenbeweis einer vollständigen Auswertung ist durch einen Parameter bedingt; für jeden Parameter außer ΣM_i liegt eine Familie mit linearem bzw. exponentiellem Wachstum vor. Ein unbedingter Kostenbeweis für eine vollständige Auswertung ist im Bestand nicht vorhanden. Einziger nicht widerlegter Parameter: ΣM_i (PolyShared).
- Nachtrag (Owner-Funde T1, T4, T25, T270, V9 §9.2–9.5/Prop 11.4): Einordnung in §15. #F = 2^{n−mk}(2^k−1)^m und T1 (3^m) gelten für variablendisjunkte bzw. Produktfamilien (Spezialfall T271.3). T4: innere Summe löscht exakt aus, äußere Summe läuft über 2^n Belegungen. V9 E_u/A_u: kommutierende idempotente Projektoren; E_U f ist die ∃-Elimination aus T279 (gleiche Kostenfrage, PolyShared); 1⊕E_U f = A_U(1⊕f) ist De Morgan. T270.2: Kosten über T_f, L_f, τ_g; die symbolische Erweiterung setzt eine effiziente Summationsregel voraus (= Prämisse). V9 Prop 11.4: Σ_H q_H·2^{d_H}·p_H = T262 UB-4; Ersatz durch symbolische Regel ist wieder die Prämisse. Kein neuer Tabelleneintrag; §15 bleibt vollständig.
