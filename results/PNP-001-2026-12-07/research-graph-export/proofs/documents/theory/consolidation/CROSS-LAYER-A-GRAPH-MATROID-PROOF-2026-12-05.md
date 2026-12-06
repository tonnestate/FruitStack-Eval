# Schichtübergreifende Konsolidierung A: Graph · Hypergraph · Matroid/Port · Beweiskomplexität · Tensor/Quanten (INTERN)

Stand 2026-12-05. Reine Konsolidierung vorhandener Ergebnisse: nichts neu hergeleitet, keine Experimente, kein Code, keine neuen T-Nummern.

**Grundlage, zuerst gelesen:**
- `STRUCTURAL-NOT-NECESSITY-REGISTER-2026-12-05.md` (= REG)
- `FAILED-SEPARATION-TO-CONSTRUCTION-2026-12-05.md` (= FSC)
- `RECON-EVOLUTIONARY-GRAPH-2026-12-05.md` (= RECON)
- `LEAN-RESULT-*.md` (= LR)
- `DEPGRAPH-FORMAL-T000-T272-2026-12-05.md` (= DG)

Die Belege daraus sind übernommen. Die Kernzeilen wurden an der Primärquelle stichprobenartig nachgelesen; das ist in Spalte (2) mit „geprüft“ markiert.

**Kurzformen:**

| Kürzel | Datei |
|---|---|
| v0.24 | `/root/contracts/PNP-001-MANUSCRIPT-v0.24.md` |
| BB4 | `/root/contracts/PNP-001-PAPER-BASIS-BLOWUP-v4.0.md` |
| V17 | `manuscript/PNP-001-V17-2026-12-02.md` |
| OPCR | `/root/contracts/PNP-001-OWNER-PROOF-CHAIN-REVIEW-2026-11-21.md` |
| DR | `protocol/DISCOVERY-REGISTER.md` |
| PB:xxxxxxxx | Knoten in `graph_nodes` der read-only Kopie `rg.duckdb` (Hash-Präfix der node_id) |

Statuslabels richten sich nach `/root/.claude/CLAUDE.md`.

**Logische Reichweite.** Jede Zeile widerlegt nur einen Schluss „Struktur X ⇒ Aufwand Y“, oder sie zeigt, dass X auf einer Familie kein Aufwandsmaß ist.
- Keine Zeile ist ein Hinlänglichkeitssatz.
- Keine Zeile betrifft eine NP-schwere Teilklasse im Sinne einer Entscheidung in Polynomialzeit.
- Das offene Glied BRL (`FINAL-PROOF-CHAIN-STATUS-2026-12-05.md`:63, 73) bleibt unberührt.

## Tabelle

Spaltenschlüssel:

| Spalte | Inhalt |
|---|---|
| (1) | ursprüngliche Behauptung mit Quantoren |
| (2) | Quelle |
| (3) | Gegenbeispiel und Ort des Beweises |
| (4) | konstruktive Umgehung |
| (5) | S = strukturelle Größe, T = Auswertezeit |
| (6) | Status, Lean, Restannahmen |
| (7) | Verbindungen |
| Fam. | Familienform: S = 2^{Ω(n)} und T = O(n^k)? |

### Schicht Graph

| # | (1) | (2) | (3) | (4) | (5) | (6) | (7) | Fam. |
|---|---|---|---|---|---|---|---|---|
| G1 | „Für jede Familie mit linearer (primaler) Baumweite braucht die Entscheidung Zeit 2^{Ω(n)}“ (implizite Transferannahme) | v0.24:242–244, Prop 20 (geprüft) | F_n = ∧_{i<j}(x_i∨x_j): erfüllbares 2-SAT, Primalgraph K_n, tw = n−1. Beweis v0.24:243 | Implikationsgraph von 2-SAT; Baumweite wird nie benutzt | S = tw = n−1 (linear); T = poly, linear in der Eingabe mit Θ(n²) Klauseln (2-SAT klassisch, EXTERN) | BEWIESEN (Papier, elementar); kein Lean (LR: 0 Treffer für „Prop 20“) | Gleiche Aussageform wie „log-tw hinreichend, nicht notwendig“ (Markov–Shi 2008, EXTERN). Der Korpus nutzt Markov–Shi aber nur als Werkzeug (T31:16, 65; T24:45), nicht als zitierte Nicht-Notwendigkeit. → P1, Q1 | **nein**: S linear; exponentiell ist nur die generische 2^{tw}-Schranke |
| G2 | „Unbeschränkte Baumweite einer unerfüllbaren, GF(3)-blinden, zusammenhängenden Formel erzwingt Härte“ | v0.24:245–247, Prop 21 (geprüft); Owner-Gegenbeispiel D_r, PB:98b9c4e5 (2026-11-19) | F_r = F ∪ {EXACT1(x_a,y_i,y_j)}_{i<j}: tw ≥ r, blind, mit festem unerfüllbarem Kern F konstanter Größe. Beweis v0.24:246 | Widerlegung aus einem Teilformelkern konstanter Größe; Resolution beschränkter Breite (PB:98b9c4e5) | S = tw ≥ r; Widerlegungsgröße O(1); T = n^{O(w)} mit w = O(1), also poly | BEWIESEN (Papier); kein Lean | → G3/P1 (gleicher Mechanismus: konstanter Kern). Lokshtanov–Marx–Saurabh bleiben unberührt (v0.24:247, EXTERN) | **nein**: S linear |
| G3 = P1 | „Hohe minimale Überlappungs-Baumweite min_B tw(H_B) erzwingt große Resolution-Widerlegungen“ (jede unbeschränkte Funktion von min tw) | BB4:326–336, Prop 6.5 (geprüft); REG 21; FSC 2 | F(K_n), n ≥ 4: min_B tw(H_B) = 2n−1 (Cor 6.2); die K_4-Widerlegung fester Größe gilt für alle n. Beweis BB4:331–335 | Konstanter unerfüllbarer Kern F(K_4) ⊂ F(K_n) | S = 2n−1 (linear); Widerlegungsgröße O(1); T = poly (Resolution fester Breite) | BEWIESEN (Papier). Lean: Cor 6.2/6.3 über F₃ `wstar_eq_iff`, `wstar_le_two_tw_add_one` (formal/wstar/WStarLower.lean:580, 252). Prop 6.5 ausdrücklich **nicht formalisiert** (BB4:383–384). Restannahme: Vollständigkeit von Resolution (klassisch) | Universal Blow-Up (REG 1) beweist nur, dass die Überlappung unvermeidbar ist. T272 Thm 4.3(iii) bindet λ = 2\|S\| an die Blow-up-Blöcke, BEDINGT auf Robertson–Seymour aus dem Gedächtnis (T272:185–198) | **nein**: S linear |
| G4 | „Primale Baumweite und minimale OBDD-Breite hängen monoton zusammen“ | PB:934f7fbd (Experimente cm-ac0ab1c4…, cm-08f2c922…) | n=5, erschöpfend über 1024 Klauselmengen: {012} (tw 2, OBDD_min 3) gegenüber {012,013,023} (tw 3, OBDD_min 2); ein weiteres Paar bei n=6 | – (reiner Messbefund) | endliche Daten, keine Asymptotik | **empirische Evidenz** (Rechnung, n=5 erschöpfend); kein Lean | → G1 | **nein** |
| G5 | „Exponentieller Cut-Rang erzwingt Variablenbelegungen bzw. verhindert exaktes Zählen“ (Proofbook seq 35, 52) | T65:29–33 (geprüft); REG 18 | F_m = ∧_{i≤m}(x_i∨y_i): Cut-Matrix über {x}\|{y} ist [[0,1],[1,1]]^{⊗m}, Rang 2^m; #F = 3^m | Produktformel (Kronecker-Faktorisierung) | S = 2^m (nur über dem festen Schnitt {x}\|{y}); T = O(m²) Bitoperationen | WIDERLEGT als Notwendigkeit. Lean `C_T065.B35_cut_rank_four`, `B35_no_clause_set_forces` (lean/consolidation/C_T065.lean:58, 63) **nur für m=2**; allgemeines m auf Papier | T134 P1/P4 (Rang 2^k nach k Operationen; Lean `lower_bound_not_slowdown`, formal/cutrank/CutRank.lean:493, aber mit anderer Aussage: Rang steigt, Zeit sinkt). → Q4 | **bedingt**: S = 2^{Ω(n)} gilt nur für einen festen Schnitt; bei verschränkter Ordnung ist der Rang klein (vgl. v0.24:251) |

### Schicht Hypergraph (Kompositionsbäume, Hyperkanten-Relationen)

| # | (1) | (2) | (3) | (4) | (5) | (6) | (7) | Fam. |
|---|---|---|---|---|---|---|---|---|
| H1 | „Exponentiell viele realisierte Schnittstellensignaturen auf **jeder** vollen kantenbasierten Zerlegung erzwingen exponentielle Entscheidung“; „max q̂ ≤ poly ist notwendig“ | T267:67–99, Thm 267.4 (geprüft); REG 22, REG 2 | Bipartite 4-reguläre Vertex-Expander G_v. (a) Jede Zerlegung hat einen Knoten mit q_t ≥ 2^{εv/5}/4, ε = h/(3(1+h)). (b) 3-Färbbarkeit wird in O(v+\|E\|) entschieden. Beweis T267:84–86 mit Lemmata 267.1–267.3 | BFS-2-Färbung; die Bipartitheit ist ein symbolischer Auswerter (T267:91–96) | S = q_t ≥ 2^{εv/5}/4; T = O(v+\|E\|) = O(v) | BEDINGT: die Expander-Existenz ist „FROM MEMORY“ (T267:69, EXTERN). Referee VALID. Kein Lean (RECON:201). Die Klasse ist trivial, die Antwort immer JA | T262.4/T264.3 (q̂ ≤ poly ist hinreichend, RECON:92, 97); Prop 11.8 (UB-4 ⇔ poly, RECON:68). **V26 Satz 4.1** (\|R_S\| ≥ ¼·2^{ηn/(15(1+η))}, T_witness = O(n)): Owner-geprüft, lokal nicht verifiziert (REG 2) | **ja, bedingt**: S = 2^{Ω(v)}, T = O(v). Bedingt auf EXTERN-Existenz; nur triviale Entscheidungsklasse |
| H2 | „Exponentielle Feature-/Linearisierungsräume müssen enumeriert werden“ | V17:822–869, Thm 9.13; REG 3; FSC (geboxte Aussage) | F_r auf n = 4r−1 Variablen (EXACT1-Hyperkettenfamilie): minimale linearisierende Feature-Dimension genau r, Greedy 2r. Exakte Zählung über eine Zwei-Zustands-Rekursion | Transfermatrix-Rekursion statt globaler Enumeration | S_feature = r (linear); Enumeration 2^r optimal bzw. 2^{2r} greedy; T = O(r) Ganzzahl- bzw. O(r²) Bitoperationen (V17:836) | BEWIESEN (Papier); kein Lean (RECON:199); Skript `recursive_hyperedge_test.py` nicht lokal (RECON:200) | REG 18 gibt die Zeit falsch an, siehe FSC. → M3 (gleicher Transfermatrix-Mechanismus) | **bedingt**: exponentiell ist nur die Enumeration, nicht S; Aufgabe ist das Zählen |

### Schicht Matroid / Port / Rang

| # | (1) | (2) | (3) | (4) | (5) | (6) | (7) | Fam. |
|---|---|---|---|---|---|---|---|---|
| M1 | „Für jedes n ist der Minterm-Clutter von UNSAT_n kein Matroid-Port (D-013) ⇒ superpolynomielle unbeschränkte Schaltkreiskomplexität“ (T46:6, „implicit since D-011“) | D-013-Satz: DR:35; v0.24:198 Thm 16 (geprüft). Kontrolle: **D-020** (DR:61; T46:8); T45:43–49 (geprüft); v0.24:211, 217–218 Prop 18 (geprüft); Proofbook seq 947 (T65:16, geprüft) | 2-SAT auf 3 Variablen mit festen Klauseln: UNSAT = ab ∨ bc ∨ cd, also ein P4-Minor. Per Restriktionslemma ist Q_n für alle n ≥ 3 kein Port. Beweis T45:43–47 (Handprüfung) und v0.24:211 | Implikationsgraph und starke Zusammenhangskomponenten; T363 Satz 21.3 (Rang ≤ 2 polynomiell entschieden, T363:547) | S: keine Größe, ein qualitatives Merkmal (Nicht-Port ∀n ≥ 3); T = poly (2-SAT ∈ NL ⊆ P). **Korrektur T45:49:** „lineare Schaltkreisgröße“ ist nicht hergeleitet | Schluss WIDERLEGT. D-013 bleibt BEWIESEN als Satz über ideales Secret Sharing (T45:49; v0.24:219). Lean `C_T045.P4_witness` (lean/consolidation/C_T045.lean:23, `decide`, n=3) LEAN_OK_TEIL (LR-T000-T090:76; DG:48). Das Restriktionslemma ist kein Lean | PB:6c6f6042 „CLOSED ROUTE“. Transfer auf Slices annulliert (D-019). → M2 | **nein**: Port-Eigenschaft ist kein Größenmaß |
| M2 | Wie M1, erweitert: „Nicht-affin + Nicht-Port ⇒ schwer“ | T46:13–27, Tabelle (geprüft); DR:63 (D-021) | Horn (x, ¬x∨¬y, ¬x∨y) und dual Horn haben bei n=3 einen P4-Minor und liegen in P. Kandidat NAND3 widerlegt | Horn-Unit-Propagation (klassisch) | wie M1 | Horn/dual Horn: **empirische Evidenz** (lab/transfer/p4_control.py). Lean nur `C_T046.P4_witness_NAND3` (C_T046.lean:16); „übrige Tabellenzeilen nicht formalisiert“ (LR-T000-T090:78). H_aff, Richtung „nur wenn“: OFFEN (Vermutung) | Die Port-Eigenschaft ist ein Detektor für Affinität und orthogonal zu P/NP-vollständig (T46:27) | **nein** |
| M3 | „Große Parity-Nullität bzw. ein affiner Kandidatenraum der Größe 2^{nullity} erzwingt exponentielle Entscheidung oder Zählung“ (REG 5 „große globale Nullität“; T272 §8 „width or phase parameters necessary“) | V17:1059–1072, Prop 9.20 (geprüft); T272:107–113, Cor 3.1 (geprüft); T363:605 | Zyklusfamilie E(u_i,v_i,v_{i−1}), 2h Variablen, h Klauseln: Parity-Rang h, Nullität h = n/2 (scharf, kein Occupancy-Kollaps). SAT ⇔ keine zwei zyklisch benachbarten v_i = 1. Zählung: Lucas-Zahl L_h = tr[[1,1],[1,0]]^h | Matching- bzw. Transfermatrix-Zählung in der Extremalklasse n = 2r, unabhängig von der Breite | S = 2^{n/2} affine Parity-Kandidaten; T = O(n) Ganzzahloperationen auf O(n)-Bit-Zahlen, also O(n²) Bitoperationen | BEWIESEN (Papier). Lean: `C_T272.trace_lucas` (alle ℓ) und `trace_eq_matchings` (ℓ=3..12), LEAN_OK_TEIL (LR-T181-T272:102). Prop 9.20 selbst kein Lean. V22 Thm 4.1 nicht lokal (T272:288) | REG 5 (Occupancy, Prop 9.16), H2. T271:81 Owner-Korrektur: Matroid-Komponenten sind keine Rechenkomponenten; das ist eine Grenze der Hinlänglichkeit, keine widerlegte Notwendigkeit | **ja** (S = 2^{n/2}, T = O(n²)). Die Entscheidung ist trivial (immer erfüllbar), substanziell ist das Zählen |

### Schicht Beweiskomplexität (Resolution, PC, NS, Cutting Planes)

| # | (1) | (2) | (3) | (4) | (5) | (6) | (7) | Fam. |
|---|---|---|---|---|---|---|---|---|
| P1 | siehe G3 (Resolution; Überlappungsbreite) und G2 (Resolution beschränkter Breite) | | | | | | | |
| P2 | „Lineare PC-Gradschranke bzw. PC-Größe 2^{Ω(N)} macht die Familie hart“ (als Kandidat für Untergrenzen in stärkeren Systemen) | v0.24:518–534, Thm 44 und Table 5 (geprüft, 535–548); v0.24:693; FSC 3 | Färbungsfamilie F_{G_t}: PC-Grad Ω(N_t), PC-Größe 2^{Ω(N_t)}. Cutting-Planes-Länge N_t^{O(1)} [26, Prop 4.3]; Frege und IPS N_t^{O(1)} per Simulation [17], [18] | Ganzzahliges Zählen bzw. Schubfach in CP (v0.24:533) | S = PC-Größe 2^{Ω(N_t)}; T = CP-Beweislänge N_t^{O(1)}. Das ist **Beweislänge, keine Laufzeit** | Transfer Thm 44(1) BEWIESEN (Papier). Gradschranke EXTERN (Lauria–Nordström CCC 2017, [26], v0.24:761, im Korpus zitiert). CP-Polynomialität EXTERN plus lokale Übersetzung: BEDINGT; „not independently checked proof scripts“ (v0.24:534). Kein Lean (LR: 0 Treffer „Theorem 44“) | Thm 37 (CG-Rang 1 für n ≤ 8) ist unabhängig (v0.24:548). T213:38 und TVM:116–120 planen LN-Instanzen, als Hypothese OFFEN | **bedingt**: die Familienform gilt für Beweisgrößen zwischen Systemen, nicht für die Entscheidungszeit; die Familie ist nach Konstruktion UNSAT |

Cutting Planes und Nullstellensatz haben keine weitere Zeile mit widerlegter Notwendigkeit. Siehe den Abschnitt „nicht gefunden“.

### Schicht Tensor- und Quantendarstellungen

| # | (1) | (2) | (3) | (4) | (5) | (6) | (7) | Fam. |
|---|---|---|---|---|---|---|---|---|
| Q1 | „Hohe Kontraktionsbreite des Tensornetzes ⇒ hartes (exaktes) Zählen“; T1 Satz 4: Cut-Rang ≥ 2^{hn/(4Δ²)} in **jeder** linearen Ordnung bzw. Bond ≥ 2^{hn/(6Δ²)} in jeder Baumzerlegung | T1:102–112 (geprüft); T31:57–70, Thm C2 (geprüft); BLOCK-T000-T045:609 | Tseitin-Formeln auf 3-regulären Expandern: jede Kontraktionsordnung hat Breite Ω(n), aber #F_n ∈ {0, 2^{\|E\|−rank}} | GF(2)-Gauß-Elimination; Hadamard-Basiswechsel macht Paritätstensoren zu Deltatensoren (T31:69–70) | S = Zwischentensor 2^{Ω(n)} für jede Ordnung; T = O(n³) | BEWIESEN laut Bericht, Review ausstehend (BLOCK-T000-T045:609). Restannahmen EXTERN: Grohe–Marx (tw von Expandern linear), Markov–Shi 2008 (Kontraktionsbreite vs. tw des Liniengraphen), explizite Expander. Kein Lean | Gleiche Aussageform wie Markov–Shi „hinreichend, nicht notwendig“, aber als Werkzeug zitiert. T1:158 bzw. 173: Bova–Capelli–Mengel–Slivovsky (Expander-CNFs mit exponentieller DNNF-Größe; „Knowledge compilation meets communication complexity“ 2016), EXTERN, gleiche Form (Kompilatgröße ≠ Entscheidung). → G5, H1 | **ja, bedingt**: S = 2^{Ω(n)}, T = O(n³), bedingt auf EXTERN-Sätze |
| Q2 | „Exponentielle Tensor- bzw. Darstellungsgröße (2^m Summanden) ⇒ Härte“ (V0.14–V0.21) | T363:538–541 (21.2, geprüft); T363:604; REG 4, 10 | Phasenquotient: #Sol = \|Q/Q₀\|^{−1} Σ_{[q]∈Q/Q₀} G_Z(q\|_Z); affine Anteile Q₀ löschen exakt aus | Exakter Quotient nach einer linearen Charaktergruppe | 2^m → 2^h → \|Q/Q₀\| Terme; T = \|Q/Q₀\|·poly | BEWIESEN. Lean `T363Q.sub_char`, `T363Q.coset_sum` (lean/T363_Quot.lean:28, 47; rc=0, kein sorry laut T363:538). V26 Thm 6.2: Owner-geprüft, lokal nicht verifiziert | Q5 (T346: genau dort versagt der Quotient) | **bedingt**: polynomiell nur, wenn \|Q/Q₀\| ≤ poly. Eine explizite Familie mit S = 2^{Ω(n)} und \|Q/Q₀\| = poly steht im gelesenen Material nicht als Satz |
| Q3 | „Exponentieller Koeffizientenrang von P_Ψ über Variablenpartitionen (ACC0-Bericht Thm 16) trägt eine Untergrenze“ | OPCR:20–25 (geprüft); FSC 4 | Ψ ist unerfüllbar, also ist P_Ψ ≡ 0 auf dem Würfel. Das formale Polynom hat hohen Rang **und** einen arithmetischen Schaltkreis polynomieller Größe (Produkt kleiner Klauselpolynome) | Produktdarstellung; Boolesche Reduktion | S = Koeffizientenrang 2^{Ω(n)}; T = poly (Schaltkreisgröße) | Owner-Argument, Papier, elementar; kein Lean | Die Schranke bleibt im Beweis- bzw. Zertifikatsmodell (OPCR:25) | **ja**, aber trivial: die Boolesche Funktion ist 0 |
| Q4 | „Großer Flattening-Rang über einer festen Partition ⇒ Schaltkreis-Untergrenze“ | v0.24:249–251, Prop 22 (geprüft); T29-Owner-Beispiel „equality“ (BLOCK-T000-T045:595) | EQ_n: M_n = Identität, Rang 2^n; O(n) Boolesche Operationen; 2-CNF mit perfektem Matching als Primalgraph | Lokale Variablenordnung (x_i, y_i nebeneinander) | S = 2^n (fester Schnitt); T = O(n) | BEWIESEN (Papier, trivial); kein Lean | → G5 (gleiche Form) | **bedingt**: nur für die feste Partition, verschwindet bei Umordnung (v0.24:251) |
| Q5 | „Ein vom Tensor-Train gelieferter Zustandsraum der Größe 2^n erzwingt Aufwand 2^n“ | V17:1273–1280, Thm 9.30; V17:1326–1328 (geprüft) | Ein *gelieferter* exakter TT wird in poly(n·Rang) ausgewertet (MI-7) | Multilineare Interpolation über die TT-Kerne | S = 2^n Zustände; T = n·r^{O(1)} bei TT-Rang r | BEWIESEN (Papier) **unter Voraussetzung eines gelieferten TT**; die Konstruktion ist ausdrücklich getrennt (V17:1328). Kein Lean gefunden | T266.1: polynomielle TTs für alle Instanzen ⇒ FP = #P (BEWIESEN bedingt auf #P-Vollständigkeit aus dem Gedächtnis; MI-1 LEAN_OK laut RECON:99). V17 Thm 9.29: Pfad mit 2^t Kanten per t Quadrierungen | **bedingt**: polynomiell nur bei gegebenem TT mit Rang poly |

## D-020 vs. D-013: korrekte Bezeichnung

- **D-013** ist der *Satz*: Für jedes n ≥ 6 ist der MUS-Clutter von positivem 1-in-3 kein Port irgendeiner Matroide (DR:35; v0.24:198). Er bleibt als Satz über ideales Secret Sharing bzw. monotone Span-Programme BEWIESEN (T45:49; v0.24:219).
- **D-020** ist die *Port/2-SAT-Kontrolle*, also die Widerlegung des Schlusses „Nicht-Port ⇒ superpolynomiell“. Belege: DR:61 („refutation of the matroid route; director T45“), T46:8 („Counterexample (D-020)“), BLOCK-T046-T090:13, PB:6c6f6042.
- Der Schluss lief im Korpus unter dem Namen „D-013 obstruction“ (T45:43; T46:6). Daher kommt die Verwechslung.
- Proofbook-Sequenz der Kontrolle: seq 947 (T65:16). T363:608 ordnet sie T65 zu.
- **Korrekt ist:** „Kontrolle D-020 widerlegt den Transfer aus D-013“.
- In FSC Zeile 1 heißt es „Matroid-Port-Obstruktion D-013“. Das ist korrekt für die Obstruktion, die Kontrolle sollte aber D-020 heißen.
- Horn und dual Horn gehören zu D-021 (DR:63).

## Gelöst vs. ungelöst: frühere Gegenbeispiele und Obstruktionen

**Gelöst** heißt hier: Auf der Familie wurde ein konstruktiver Umgehungsmechanismus belegt. Es heißt nicht, dass das Problem allgemein gelöst ist.

| Obstruktion | Umgehung | Beleg |
|---|---|---|
| Nicht-Port | Implikationsgraph; T363 21.3 (Rang ≤ 2) | M1 |
| Überlappungs- bzw. Primal-tw | konstanter Kern, Resolution fester Breite | G2, G3 |
| Cut-Rang bzw. Flattening | Produktformel, Umordnung | G5, Q4 |
| Kontraktionsbreite | Gauß, Basiswechsel | Q1 |
| RGB-Signaturen | BFS | H1 |
| Parity-Nullität | Transfermatrix | M3 |
| Feature-Enumeration | Zwei-Zustands-Rekursion | H2 |
| affine Phasenanteile | Quotient Q/Q₀ | Q2 |

Alle diese Umgehungen leben auf polynomiellen bzw. trivialen Klassen oder betreffen das Zählen auf Spezialfamilien.

**Ungelöst** (konstruktiv nicht umgangen, Stand der gelesenen Quellen):
1. **T346 (3-Färbung, Phasenformen):** Die Abbildung z ↦ M(z) ist injektiv. `count_phases` braucht genau 2^{\|S\|} = 2^{n+\|E\|} Gauß-Summen. Es gibt keine 2-adische Abkürzung. Die Härte steckt ganz in der z-Summe (T346:58–80; Lean `lean/T346_CoherentPhaseCompression.lean`, 17 Sätze, rc=0, nur für die Bausteine). Der nächste Schritt (nicht-injektives Formsystem S′) ist OFFEN und nicht implementiert.
2. **T266.1:** Universelle polynomielle TTs würden FP = #P liefern. Die TT-Route ist für alle Instanzen damit stärker als das Ziel.
3. **Einheitlicher RGB-Kompositionsbaum mit max q̂_H ≤ poly auch auf Expandern** (RECON:165) und **T262 §4, symbolische Klasse 𝒞** (RECON:163): OFFEN. H1 zeigt, dass explizite Signaturen dafür nicht genügen.
4. **T263 §4, Δ ≥ 1 außerhalb von Kegel und Matching** (RECON:164): OFFEN.
5. **PC/NS:**
   - Thm 44 hat innerhalb von PC keine Umgehung; es gibt nur den Systemwechsel zu CP, und der ist EXTERN.
   - NS-Grad der Tutte-Barrierenfamilie: Das Plateau bei Grad 3 hält nicht. Bei k=17 brauchen drei Blöcke Grad 4 (PB:e7102489, empirische Evidenz).
   - Ob die Familie linearen Grad hat, ist OFFEN.
6. **BRL** (FINAL-PROOF-CHAIN-STATUS:63): OFFEN. Keine Zeile dieser Datei berührt es.

## Externe Bezugspunkte (EXTERN, nur Einordnung)

| Bezug | Fundstelle im Korpus | Einordnung |
|---|---|---|
| Markov–Shi 2008 | T31:16, 65; T24:45; T31:114 (Kritikauftrag) | Im Korpus Werkzeug für die Kontraktionsbreite. Die Form „hinreichend, nicht notwendig“ tragen G1 und Q1, im Korpus aber nicht als Markov–Shi-Aussage zitiert |
| Bova et al. 2016 | T1:158–159 (Expander-CNFs, DNNF; OBDD-Version Bova–Slivovsky); T1:173 („Knowledge compilation meets communication complexity“, 2016, ohne Venue; Liste „to complete“); T3:45–46; Vertrag REPRESENTATION-COMBINATIONS:27 (seq 49) | Gleiche Form wie Q1/H1: Kompilatgröße 2^{Ω(n)} bei 2-CNF bzw. Entscheidung in P. „IJCAI“ steht nicht im Korpus |
| Lauria–Nordström CCC 2017 | v0.24:517, 530, 533, 761; T213:38; T251:10; TVM:116–120 | P2: Gradschranke und CP-Kurzwiderlegung |
| Arvind–Guruswami 2021/22 | T272:80–87 (Volltext arXiv:2108.05914 geprüft), T272:293; T271:81; V17:1736 | Algorithmus für 2-Sub-SAT (φ^r, 1.5^r). Das ist eine Hinlänglichkeits- bzw. Laufzeitaussage und widerlegt keine Notwendigkeit |
| Bürgisser–Ikenmeyer–Panova | T35:99; T34:81; T7:112; T18:31 | GCT-Schicht, außerhalb dieser Schichten. Gleiche Form („Occurrence-Obstruktionen tragen nicht“), aber eine Routen-Widerlegung, keine Familie |

## Nicht gefunden

- **Quantenschicht:** keine widerlegte Notwendigkeit. T272 §6 (T272:236–256) vergleicht nur obere Schranken; „no general statement of quantum advantage or its impossibility“. Suche: `grep -n -i quantum` in T272 und T363:545.
- **Cutting Planes und Nullstellensatz:** keine eigene Zeile „X notwendig ⇒ widerlegt“ außer P2. Gelesen: CG-Rang Thm 37 (v0.24:439) und T151 UW4-CP (nur via FSC 3). Der research graph liefert für PC/NS nur Evidenz-Knoten (PB:e7102489, PB:7c22d895), keine Notwendigkeitsbehauptungen.
- **Lean für** Prop 20/21/22 (v0.24), Prop 6.5 (BB4), Prop 9.20, Thm 9.13, Thm 44, T267, T31 C2, T1 Satz 4: nicht vorhanden. Suche in LR-*.md mit 0 Treffern, siehe Reproduce.
- **Hypergraph-Notwendigkeiten jenseits von H1 und H2:** nicht gefunden. T271 (Hypergraph über Matroid-Komponenten) ist eine Hinlänglichkeitskorrektur.
- **Lokal nicht vorhanden**, daher als „Owner-geprüft, lokal nicht verifiziert“ geführt:
  - V26 (Satz 4.1, Thm 6.2)
  - V22-PDF (Thm 4.1, Prop 6.5, Prop 8.2)
- **Proofbook-Sequenznummern** im graph_nodes-Schema: kein Feld `seq`. Zitiert wird daher per Hash-Präfix; seq 35, 52 und 947 stammen aus T65.

## Reproduce

Stand 2026-12-05, read-only.
- `sed -n` auf die oben genannten Zeilen.
- `grep -c '<Muster>'` über `theory/consolidation/LEAN-RESULT-*.md` für die Muster „9\.20“, „RB-5“, „Prop.* 2[012]“, „T31“, „Theorem 44“, „T267“, „Satz 4“: jeweils 0 Treffer.
- Lean-Namen per `grep -rn` in `lean/consolidation/C_T045.lean`, `C_T046.lean`, `C_T065.lean`, `lean/T363_Quot.lean`, `formal/wstar/WStarLower.lean` und `formal/cutrank/CutRank.lean`.
- Graph-Abfrage:
  - Werkzeug: `$S/ddb/bin/python -I` auf die read-only Kopie `rg.duckdb`, Tabelle `graph_nodes`.
  - Bedingung: `regexp_matches(lower(statement), '(treewidth|cut.rank|…|flattening)')` AND `'(not necessary|…|refut|counterexample)'`.
  - Treffer übernommen: PB:6c6f6042, PB:934f7fbd, PB:98b9c4e5, PB:e7102489.

**Konfidenz:**
- 0.9 für Zeilen mit direkt gelesener Primärzeile.
- 0.7 für Zeilen, die nur über Konsolidierungsdateien laufen (T151, LR-Status).
- Residuum: nicht gelesene V22/V26-Texte und nicht ausgeführte Lean-Builds (Status aus LR übernommen).
