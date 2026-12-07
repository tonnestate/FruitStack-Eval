# From Failed Separation Arguments to Constructive Polynomial Computation: Belegtabelle (INTERN)

Stand 2026-12-05. Nur gelesen und belegt. Nichts neu hergeleitet, keine Experimente.
- Suchorte: `/root/contracts/PNP-001-*` (19./20./21./22.11.), `manuscript/`, `theory/`, `theory/consolidation/`.
- Gesucht wurde mit `grep -rn` nach Inhalt (`rg` ist nicht installiert).
- Kurzformen: v0.24 = `/root/contracts/PNP-001-MANUSCRIPT-v0.24.md` (22.11.); v0.25 = `/root/contracts/PNP-001-MANUSCRIPT-v0.25-EXACT-ONE.md` (22.11.); BB4 = `/root/contracts/PNP-001-PAPER-BASIS-BLOWUP-v4.0.md` (22.11.); ACC0 = `/root/contracts/PNP-001-ACC0-MOD6-2026-11-19.md` (Einträge 19./20.11.); ALGBIT = `/root/contracts/PNP-001-ALGEBRAIC-BITLEVEL-2026-11-19.md`; OPCR = `/root/contracts/PNP-001-OWNER-PROOF-CHAIN-REVIEW-2026-11-21.md`; REG = `theory/consolidation/STRUCTURAL-NOT-NECESSITY-REGISTER-2026-12-05.md`; T363 = `theory/T363-recursive-branch-contraction-2026-12-05.md`; LR = `theory/consolidation/LEAN-RESULT-*.md`; DG = `theory/consolidation/DEPGRAPH-FORMAL-T000-T272-2026-12-05.md`.
- Statuslabels nach `/root/.claude/CLAUDE.md`. „Nachfolger“: Steht die Zuordnung so im Korpus, ist die Fundstelle angegeben. Sonst ist sie als *eigene Zuordnung* markiert.

## Tabelle

| # | Ursprünglicher Ansatz | Ursprüngliche Behauptung (Zitat, Datei:Zeile) | Festgestellte Grenze (Zitat, Datei:Zeile) | Daraus entwickelter Operator/Satz | Status | Lean |
|---|---|---|---|---|---|---|
| 1 | Matroid-Port-Obstruktion D-013 | „failure to be a matroid port (D-013 obstruction) indicates computational hardness“ (T46-…-2026-11-18.md:6, „implicit since D-011“). Satz: „For every n≥6, the clutter Ln is not the port of any matroid“ (v0.24:198) | „Proposition 18 (A control in P) … Qn has a minor isomorphic to P4 and is therefore not a matroid port“ (v0.24:211); „refutes every implication of the form … not a matroid port ⇒ superpolynomial unrestricted circuit complexity“ (v0.24:217–218). Horn: „2-SAT, Horn and dual-Horn satisfiability … The matroid-port obstruction fails this test by Proposition 18“ (v0.24:237); Tabelle „Horn (n=3: x, ~x\|~y, ~x\|y) \| Horn \| P \| P4“ (T46:21), „dual Horn … P4“ (T46:22). Erstbeleg: T45-…-2026-11-18.md:43–51 | Korpus: „non-port ⇒ superpolynomial (seq 947) \| T65 \| 2-SAT decided without port structure (implication graph) \| rank 2, 2-clauses“ (T363:608); „a complete decision on a low-rank class (2-SAT, 21.3)“ (T363:617); Satz 21.3 „rank ≤ 2 phase spaces are decided in polynomial time“ (T363:547); REG Zeile 14 (REG:29) | Thm 16: BEWIESEN (Papier). Port-Schluss: WIDERLEGT (Prop 18, v0.24:211; T65:16). Horn/dual Horn als Nicht-Port: empirische Evidenz (Rechnung, T46:21–22). T363 21.3: BEWIESEN in Prosa + Rust-Kontrolle | Nur Teil: `C_T045.P4_witness` LEAN_OK_TEIL (LR-T000-T090:76; DG:48); `C_T046.P4_witness_NAND3`, „übrige Tabellenzeilen nicht formalisiert“ (LR-T000-T090:78; DG:49). Die Horn-Zeile hat **keinen** Lean-Beleg |
| 2 | Universal Blow-Up (Überlappungsbreite) | „for every field and every spanning family, HB contains the lexicographic product G[K2] … min tw(HB) = 2 tw(G)+1“ (BB4:13–18) | „Proposition 6.5 (No Resolution lower bound from overlap width alone). There is an infinite family of unsatisfiable formulas F(Gn) with minB tw(HB) = 2n−1 … whose standard CNF translations have Resolution refutations of size bounded by an absolute constant“ (BB4:328–330); „no unbounded function of the minimum overlap treewidth alone can bound Resolution refutation size“ (BB4:336). Gleichartig: v0.24:242–247 (2-SAT mit Primärgraph Kn) | Korpus (REG:16): „Universal Blow-Up beweist die Überlappung … Dass sie nicht verarbeitet werden muss, zeigt erst die Familie aus Thm 9.13“. In T363 §22 gibt es **keine eigene Zeile** für Blow-Up | Main Theorem: BEWIESEN (Papier). Prop 6.5: BEWIESEN (elementar, BB4:331–335) | tw-Identität über F₃ formalisiert (BB4:368–381; v0.24:35). „Not formalised are … Proposition 5.5 and Proposition 6.5“ (BB4:383–384) |
| 3 | Polynomial Calculus, Gradschranken | „Theorem 44 (Degree transfer) … have polynomial-calculus degree Ω(Nt) … refutations have size 2^Ω(Nt)“ (v0.24:518–520) | „Lauria and Nordström sketch cutting-planes refutations of their colouring instances of length polynomial in the number of vertices [26, Proposition 4.3] … The refutation therefore applies to FGt with polynomial overhead. It rests on integer counting, ultimately on a pigeonhole argument“ (v0.24:533); „a graph-colouring family needs linear degree. The same family has short cutting-planes refutations“ (v0.24:693). Vorbehalt: „not independently checked proof scripts for FGt“ (v0.24:534) | **Im Register nicht gefunden** (weder REG noch T363 §22, Z. 595–620). Nächste Fundstellen: Kurze CP-Widerlegung UW4 „by hand, PROVED“ (T151-…:66); „the current §2 rule set is simulated by Cutting Planes“ (T260-…:99). Beides ist keine ausgewiesene Nachfolge | Thm 44 (1), der Transfer: BEWIESEN (v0.24:518–531). Gradschranke (2): EXTERN [26] Lauria–Nordström, CCC 2017 (v0.24:761), aufbauend auf Mikša–Nordström [29] (v0.24:764). CP polynomial: EXTERN [26, Prop 4.3] + lokale Übersetzung (BEDINGT) | nicht gefunden |
| 4 | Algebraische Koeffizientenränge (roABP/IPS, M9b) | „rank(P_Psi) >= 2^{Omega(n)} at a prefix cut of every order … PROVED (report sec. 16, independently reviewed)“ (ACC0:355–356), Vorschlag vom 2026-11-20 (ACC0:346) | „Since Psi is unsatisfiable, P_Psi = 0 on every Boolean input: the multilinear representation of the Boolean function is the zero polynomial, while the formal (unreduced mod x_i^2 - x_i) polynomial has high rank AND a polynomial-size arithmetic circuit“ (OPCR:23–25, Owner, 21.11.). Dazu: „cut rank is not a general circuit-size measure - EQ_m and IP_n have linear-size Boolean circuits but cut rank 2^m resp. 2^n“ (ACC0:408–409); Prop 22 EQn (v0.24:249) | Korpus: Owner-Folgerung „A new combination must preserve algebraic information that survives Boolean simplification“ (OPCR:26). *Eigene Zuordnung* (im Korpus nicht so verknüpft): exakte Auslöschung / linearer Phasenquotient „2^m terms → 2^h, then → \|Q/Q₀\|“ (T363:604; REG:19, 25) | M9b'-Rang: BEWIESEN (laut ACC0:355, Bericht §16, Scope nur diese Zertifikatsform). Null auf dem Würfel: BEWIESEN (trivial: UNSAT ⇒ Produkt = 0). Cut-Rang ≠ Schaltkreisgröße: BEWIESEN (ACC0:408, Bericht §17) | M9b: nicht gefunden. Phasenquotient: `T363Q.sub_char`, `coset_sum` (REG:19) |
| 5 | Streaming-Untergrenzen (Search-MCSP, QE*) | „Proposition 14 (linear-state lower bound; restricted model) … r ≥ 2^{m−1} field coordinates“ (v0.25:495, 514) | „This statement does **not** apply to nonlinear updates, general recodings or oracle-assisted updates … provides no proof of (8) or (40a)“ (v0.25:514); „Their satisfaction for **arbitrary nonlinear online circuits** is not established by the universal kernel theorem“ (v0.25:582); „Linear re-encodings only … says nothing about nonlinear reformulations“ (BB4:429–430). Gegenkonstruktion (Modellreview, R1585): „Constructed explicit nonlinear algorithm (degree-3 polynomial state encoding) whose reachable state space is an algebraic variety … the map A -> B_A required by Clause 3 does NOT exist for nonlinear algorithms“ (`theory/transfer-audit/inventory-table.md`:180, 22.11.; Prüfauftrag `/root/contracts/PNP-001-THEOREM-TO-CIRCUIT-TRANSFER-AUDIT-2026-11-22.md`:117–118) | **nicht gefunden** (kein Streaming-Eintrag in REG oder T363 §22) | Prop 14: BEWIESEN im eingeschränkten Modell, „independent external review … outstanding“ (v0.25:514). Nichtanwendbarkeit auf nichtlineare Updates: Scope-Aussage, kein Satz. Nichtlineares Gegenbeispiel: Modellbehauptung, nicht selbst geprüft. Damit **OFFEN**. **Abweichung:** Belegt ist, dass die lineare Schranke nichtlineare Zustände *nicht erfasst*. Dass ein nichtlinearer Algorithmus die Barriere tatsächlich *umgeht*, ist nicht belegt | nicht gefunden |
| 6 | Allgemeine Schaltkreisuntergrenzen (Transfer eingeschränkt → beliebig) | Ziel „lower bounds for general computation“ (v0.24:8); „Condition A (transfer from unrestricted computation)“ (v0.24:223–227) | „None of them is a lower bound for unrestricted computation“ (v0.24:30); „This bounds the PROOF SYSTEM … not arbitrary algorithms“ (ALGBIT:77–80); „growing degree says nothing about arbitrary algorithms“ (ALGBIT:89–90); „The current PNP-001 rank measures bound fixed-cut / fixed-order models only, so no connection to general circuit size exists yet“ (ACC0:409–410); „No complexity separation. The theorem implies no lower bound for Boolean circuits“ (BB4:431–433) | Korpus: Umkehr der Richtung, nämlich „refuted necessity claims and the mechanism that bypassed each“ (T363:595), und deren Vereinheitlichung in drei Zügen (T363:614–619); REG:9–12 | Transfer: OFFEN (nirgends erbracht). Einzelgrenzen (EQ/IP-Kontrolle, 2-SAT-Kontrolle): BEWIESEN | nicht gefunden |

## Die geboxte Familienaussage: S und Status

Behauptung: „Es gibt Instanzfamilien mit struktureller Größe S(F_n) = 2^{Ω(n)} und Laufzeit O(n^k).“

**V17 Theorem 9.13.** `manuscript/PNP-001-V17-2026-12-02.md`:822–836; Beweis 838–869; Tabelle 871–882. Eingeführt in V5 (V17:2366).
- Familie: F_r auf n = 4r−1 Variablen, mit EXACT1(a_i,b_i,c_i) und EXACT1(c_i,c_{i+1},d_i) (V17:824–830).
- Größe S: die *minimale globale linearisierende Feature-Dimension*. Laut Satz ist sie „exactly r“ (V17:836), also dim W* = r = (n+1)/4.
- Die Paritätsdimension ist 2r. Die Greedy-Feature-Dimension ist 2r und erzwingt „2^{2r} classes for that greedy global enumeration“ (V17:850).
- Exponentiell ist also nicht S selbst. Exponentiell ist die damit verbundene globale Enumeration (2^r optimal, 2^{2r} greedy) und der Zählwert Z_r.
- Laufzeit: „two-state recurrence in O(r) integer operations and O(r²) elementary bit operations“ (V17:836).
- Die Aufgabe ist das exakte **Zählen** der Zeugen. Die Familie ist erfüllbar (Z_1 = 3), eine Entscheidung ist also trivial.
- Status: BEWIESEN (Papier). Kein Lean (RECON-EVOLUTIONARY-GRAPH-2026-12-05.md:199). Die Tabelle ist empirische Evidenz. Ihr Skript `recursive_hyperedge_test.py` liegt nicht lokal vor (RECON:200).
- **Abweichung in REG:18:** Dort steht „Auswertung in O(n) Bitoperationen“. Laut V17:836 sind es O(r) Ganzzahl- und O(r²) Bitoperationen.

**T267 Theorem 267.4** (`theory/T267-expander-separation-signatures-vs-decision-2026-12-02.md`:67–83).
- Familie: bipartite 4-reguläre Vertex-Expander G_v (Instanz: 3-Färbbarkeit).
- Größe S: die *realisierte RGB-Signatur* q_t, also die Anzahl der Gleichheitspartitionen von c\|_{S_t} über die echten 3-Färbungen der Teilkante (T267:17–20).
- Satz: Jede volle kantenbasierte Zerlegung hat einen Knoten mit q_t ≥ 2^{εv/5}/4, ε = h/(3(1+h)) (T267:77).
- Laufzeit: Entscheidung in O(v+\|E\|) mit Zeugen per BFS (T267:80).
- Status: „PROVED, given the existence fact below“ (T267:67). Die Expander-Existenz ist „FROM MEMORY“ (T267:69), also EXTERN. Damit ist der Satz BEDINGT.
- Die Reichweite ist ausdrücklich eingeschränkt: „a separation for one method class … not a step toward P = NP“ (T267:99).
- Kein Lean (RECON:100, 201).
- Hier ist S tatsächlich 2^{Ω(n)}. Die Aufgabe ist aber trivial, denn bipartite Graphen sind immer 3-färbbar.

**T263–T266** (RECON:95–99). T263.6 „UB-4 ⇔ Polynomzeit“ ist BEWIESEN. T264.3 und T265.1 sind BEWIESEN, Lean LEAN_OK laut RECON:97–98. Eine Familienaussage der Form „S = 2^{Ω(n)} bei O(n^k)“ enthalten sie **nicht**.

**V26 Satz 4.1** (Expander, lineare Zeugenrekonstruktion) wird in REG:17 genannt. Er liegt nicht lokal vor und ist deshalb nicht geprüft.

Fazit: Die geboxte Aussage ist in zwei Formen belegt.
- Thm 9.13 (BEWIESEN): S ist linear (r). Exponentiell ist nur die Enumeration 2^r. Die Arbeit ist O(r²) Bitoperationen, und es geht ums Zählen.
- Thm 267.4 (BEDINGT auf EXTERN-Existenz): S = q_t = 2^{Ω(v)}. Die Entscheidung kostet O(v+\|E\|), auf einer trivialen Klasse.
- Keine der beiden ist eine Aussage über NP-schwere Teilklassen.

## Logische Grenze

- Jede Zeile oben widerlegt nur einen Schluss der Form „Struktur X ⇒ Aufwand Y“, oder sie zeigt, dass X kein Aufwandsmaß ist. Vergleiche REG:10–11: „liefert keine Hinlänglichkeit“.
- Das Scheitern der Separationsansätze **impliziert nicht P = NP**. Es impliziert auch nicht, dass einer der konstruktiven Operatoren vollständig ist.
- Die konstruktive Kette ist laut `theory/consolidation/FINAL-PROOF-CHAIN-STATUS-2026-12-05.md` nur unter einer Bedingung geschlossen:
  - „BRL (Blocked-Residual Lemma), OFFEN“ (Z. 63);
  - „Ohne BRL ist VIII nicht ziehbar“ (Z. 73);
  - Vollständigkeit „BEDINGT auf BRL“ (Z. 49);
  - „Auswertung blockierter Reste OFFEN“ (Z. 51).
- Bekannte Hindernisse gegen BRL stehen dort in Z. 75–79: retract3 ist blockiert, Annahme (A) ist WIDERLEGT.
- Literaturfolgen (ETH/SETH, Relativierung) sind EXTERN (REG:34–39).

## Nicht gefunden

- **„D-013 … Horn-SAT“ in den Dateien vom 19./20./22.11.:** Horn erscheint dort nur als Kontrollforderung (v0.24:237, 629). Den Nicht-Port-Nachweis für Horn gibt es nur in T46:21–22 vom 18.11., als Rechnung.
  - Suche: `grep -rn -i 'Horn'` über contracts/PNP-001*, manuscript/, theory/.
  - Die Behauptung zu 2-SAT ist dagegen als Satz belegt (v0.24:211).
- **Konstruktiver Nachfolger für Zeile 3 (PC/CP):** nicht im Register. Suche: `grep -n -i 'cutting\|Lauria\|degree'` in REG und T363:595–620.
- **Konstruktiver Nachfolger für Zeile 5 (Streaming):** nicht im Register. Suche: `grep -n -i 'stream'` in REG und T363.
- **Lean für Thm 44, M9b, Prop 14 (v0.25), Prop 6.5, Thm 9.13, T267:** nicht gefunden. Suche: `grep -n -i 'Lauria\|Theorem 44\|M9b\|P_Psi\|streaming\|Prop.* 6\.5\|9\.13\|T267'` in LEAN-RESULT-*.md und DEPGRAPH-FORMAL-*.md, ohne Treffer. BB4:383–384 bestätigt, dass Prop 6.5 nicht formalisiert ist.
- **Belegtes Umgehen der Streaming-Barriere durch einen nichtlinearen Algorithmus:** nicht gefunden. Es gibt nur die Scope-Aussage v0.25:514 und die ungeprüfte Modellreview in inventory-table:180.
- **„Universal Blow-Up“ als wörtlicher Titel in den Dateien vom 19.–22.11.:** nicht gefunden. Suche: `grep -rn -i 'Universal Blow'`. Das Papier heißt „Every Basis Sees the Blow-Up: A Universal Subgraph Theorem“ (BB4:3–5).
- **Primärstelle „Koeffizientenrang null auf dem Würfel“ vom 19./20./22.11.:** nicht gefunden. Der Beleg stammt vom 21.11. (OPCR:22–26). Suche: `grep -rn -i 'boolean cube\|identically\|formal.*rank\|coefficient rank'`.
- **V26 (Zenodo 24747741), V22-PDF-Text, Skript `recursive_hyperedge_test.py`:** nicht lokal gelesen bzw. nicht vorhanden (RECON:28, 200; REG:17).
