# Konsolidierung PNP-001, Block T0–T45 (nur Bestandsaufnahme, Stand 2026-12-05)

Reine Zusammenführung vorhandener Berichte; keine neue Mathematik, keine Hochstufung. Status = Selbstangabe des Berichts (bei Unklarheit „unklar“).
Statuskürzel: BEWIESEN = Bericht gibt vollständigen Beweis an, ohne dass ein Prüfwerkzeug es bestätigt (Handbeweis; nirgends maschinengeprüft); VERIFIED-Skript = nur Skript/Finitprüfung; BEDINGT; WIDERLEGT; OFFEN; EXTERN (fremde Aussage, nicht selbst geprüft); CLAIMED.
Lean-Bestand: Ein rg über `/root/fruits/research/PNP-001/formal/**` (12 Dateien) findet für T0–T45 keine formalisierte Aussage; Lean-Kommentare nennen nur T126–T135 (Temporal/Jump/Counting/TEOSC*/CutRank) und T130. Spalte Lean daher überall „—“ (außer ausdrücklich vermerkt).
Zuordnung lt. `CONSOLIDATION-INVENTORY-T001-T272-2026-12-05.md`: T12 steht in `T0-barrier-synthesis` (Z. 6–18); T14 nie angelegt; T5 und T13 haben je eigene Berichte und zusätzlich Abschnitte in T0. T011 wird im Inventar auf `T11P-tableau-witness-2026-11-17.md` gelegt (nicht Teil der Glob-Liste `T11-*`; dort gibt es zusätzlich `T11-gct-multiplicity-obstructions`). In `/root/contracts/` existiert für T0–T45 kein Mandat (`ls | rg '^T0*N-'` leer).

## T0 (inkl. T12, T5, T13-Abschnitte) — Barrier synthesis for P vs NP / VP_ws vs VNP
Datei: `/root/fruits/research/PNP-001/theory/T0-barrier-synthesis-2026-11-17.md` (72 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| T12 / Oliveira–Santhanam FOCS 2018 | N^{1+o(1)}-Schranke für (Gap)MKtP magnifiziert zu EXP⊄P/poly (NP⊄P/poly bei Gap-Varianten) | EXTERN (bedingt; Prämisse OFFEN) | 9–10 | — | n.a. |
| T12 / McKay–Murray–Williams STOC 2019 | near-lineare AC⁰-mit-wenigen-XOR/THR-Orakel-Schranken für MCSP/MKtP ⇒ NP⊄P/poly | EXTERN (bedingt) | 11 | — | n.a. |
| T12 / Chen–Jin–Williams FOCS 2019 | Sparse NP-Sprachen: De-Morgan-Formeln N^{3+ε} für Search-MCSP ⇒ ⊕P⊄NC¹; AC⁰[6] N^{1+ε} ⇒ NEXP⊄P/poly / NP⊄NC¹ | EXTERN (bedingt) | 12 | — | n.a. |
| T12 NO-GO Lokalitätsbarriere (CHOPRS) | lokale Techniken (Zufallsrestriktionen, Polynomapproximation, Diskriminatoren) überschreiten die Magnifikationsschwelle nicht; MCSP[2^{o(n)}] hat nur 2^{2^{o(n)}} ≪ 2^N kleine Schaltkreise | EXTERN (bekanntes No-Go) | 13–16 | — | n.a. |
| T12-A | OBLIGATION: nicht-lokale untere Schranke (N^{1+ε} für AC⁰, N^{3+ε} für De-Morgan-Formeln) | OFFEN | 17–18 | — | n.a. |
| T12-B | selbst dann nur nicht-uniform (NP⊄P/poly); Schritt zu P≠NP über T5 | OFFEN | 18 | — | n.a. |
| T5 | P ⊆ P/poly, also NP⊄P/poly ⇒ P≠NP | EXTERN (als PROVEN bezeichnet, Standard) | 21 | — | n.a. |
| T5 / Karp–Lipton 1980 | NP ⊆ P/poly ⇒ PH = Σ₂ᵖ (= S₂ᵖ, Sengupta) | EXTERN (PROVEN lt. Bericht) | 22 | — | n.a. |
| T5 / Williams 2011/14 | Nicht-triviales (2ⁿ/n^{ω(1)}) SAT-Verfahren für Klasse C + IKW-Kollaps ⇒ NEXP⊄C; für ACC⁰ ausgeführt | EXTERN (PROVEN lt. Bericht) | 23–24 | — | n.a. |
| T5-A | Circuit-SAT bei 2ⁿ/n^{ω(1)} würde NEXP⊄P/poly geben | OFFEN | 24 | — | n.a. |
| T5-B | Abstieg NEXP→NP braucht nicht-relativisierenden Zeugenkompressionssatz für NP unter NP⊆P/poly jenseits Σ₂ᵖ | OFFEN („missing“) | 25 | — | n.a. |
| T13 Äquivalenz (GKSS arXiv:1701.01717, FSV arXiv:1701.05328) | Kein 𝒟-natürlicher Beweis gegen C existiert ⇔ C ist 𝒟-succinct hitting set | EXTERN (PROVEN lt. Bericht) | 31–33 | — | n.a. |
| T13 / FSV 2018 | explizite C-succinct hitting sets (sparse, ROABP, multilinear) ⇒ natürliche Beweise dagegen unmöglich | EXTERN | 34 | — | n.a. |
| T13 / CKRST FOCS 2020; KRST 2023 (GRH) | VP-natürliche Beweise existieren für VP mit beschränkten Koeffizienten / über 𝔽_q; unter GRH: entweder VP-natürliche Beweise oder succinct hitting sets für VP | EXTERN | 35–37 | — | n.a. |
| T13-A | char-0-Lücke: über ℂ/ℚ ohne Koeffizientenschranke ist offen, ob VP-natürliche Beweise gegen VP existieren | OFFEN | 38 | — | n.a. |
| T13-B | Gleichungen P_N der det-Orbitabschluss (T11) müssen außerhalb VP liegen (γ_λ statt Matrixränge) | OFFEN | 39–40 | — | n.a. |
| Tabelle „Net“ | jede bekannte Methode ist auf PROVEN-Barriere und präzise offene Obligation abgebildet; keine Obligation erfüllt; „negative/structural knowledge, not progress“ | Bericht-Fazit | 42–57 | — | n.a. |
| Baseline-Update (OpenAI 2026-09-24, Thm 1.1) | m ≥ 1408: border dc(per_m) ≥ m³/(5 529 600 e) | EXTERN (unaudited benchmark; Lean-Dateien „inspected, not compiled“; keine unabhängige Bestätigung) | 59–62 | — | n.a. |
| Baseline / Sheshadri arXiv:2606.15970 Cor. 7.11 | jede nach dortigem Thm 7.7 ableitbare Schranke für dc(per_n) ist O(n³); methodenspezifisch | EXTERN | 66–67 | — | n.a. |
| Baseline / arXiv:2611.06658 | dc(per_4)=15 über ℂ; nur exaktes dc | EXTERN | 70 | — | n.a. |

Schranken: Siehe Zeilen oben (N^{1+o(1)}, N^{3+ε}, 2ⁿ/n^{ω(1)}, m³/(5 529 600 e) für m ≥ 1408 über ℂ). T11-Klammer 6 ≤ d_min^sep(3,4) ≤ 24 laut Bericht „unaffected“ (Z. ~72).
Gegenbeispiele: keine. Korrekturen/Rücknahmen: keine. SAT-Tabellen: keine.
Verweise: Vorgänger T11, T5 (Bericht T5), T13; Dependenzgraph Z. 42–48 verbindet T11→T13→PIT und T12→T5→P≠NP. Nachfolger: T15 (Kubik-Audit der Baseline).

## T1 — Compressing the inclusion–exclusion sum along variable cuts: a law and a barrier
Datei: `/root/fruits/research/PNP-001/theory/T1-ie-compression-and-barrier.md` (177 Z.)
Kopf (Z. 3–6): „written proofs by Fable, to be checked line by line. No proof tool has checked them“; Neuheit nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §0 Formel | #F = Σ_{S⊆{1..m}} (−1)^{|S|} N(S), N(S)=2^{n−|V(S)|} falls S konsistent, sonst 0 | BEWIESEN (Standard-Sieb) | 14–17 | — | kurz |
| §1 Scope-Korrektur 2026-11-28 | r_i ist minimale Innendimension der exakten Tensordarstellung von f_F, KEINE untere Schranke für den Skalar #F; Beispiel F=Π(x_i∨y_i): Schnittrang 2^m, #F=3^m | Korrektur (BEWIESEN am Beispiel) | 24–25 | — | decide (Kleinfall) |
| §1 Korrektur 3 Operationen | Partition vs. lineare Basisreduktion vs. Skalarauswertung; „r_i Gruppen der Originalsummanden genügen“ ist NICHT impliziert; Beispiel F=(a∨y1)(¬a∨y2): 3 Gruppen, r=2 | Korrektur | 37–40 | — | decide |
| §1 Kosten | r_i ≤ 2^{c_i}, Reduktion in Zeit 2^{O(c_i)}·poly (c_i = Zahl kreuzender Klauseln) | BEWIESEN (Skizze) | 41 | — | kurz |
| Satz 1 | f_F(x)=G_1[x_1]…G_n[x_n] mit r_k = rank_K M_k(F), minimal; #F = Π_k(G_k[0]+G_k[1]) in O(nR²) | „known“ (Oseledets, Fliess, Carlyle–Paz; = Nisan 1991 lt. T2); Beweis zitiert | 43–56 | — | schwer |
| Satz 2 | R*_p = max_{j,k} rank_{GF(p)} M_k(F_j); #F mod p in O(m n (R*_p)³), exakt per CRT mit O(n/log n) Primzahlen | BEWIESEN (Handbeweis, ungeprüft); Finitcheck VERIFIED-Skript | 58–80 | — | schwer |
| Satz 3 | rank_K M_{L,R}(F_G) ≥ 2^{μ(L,R)} (μ = größtes induziertes Matching über den Schnitt), F_G = ∧_{uv∈E}(x_u∨x_v), jeder Körper K | BEWIESEN (Handbeweis); VERIFIED-Skript | 82–100 | — | kurz (Kronecker-Potenz von [[0,1],[1,1]]) |
| Satz 4(a) | jede lineare Ordnung hat einen Schnitt mit rank ≥ 2^{h n/(4Δ²)} | BEWIESEN (Handbeweis); „bekannt in Substanz“ | 104–109 | — | schwer |
| Satz 4(b) | jede baumförmige exakte Zerlegung hat Bond-Dimension ≥ 2^{h n/(6Δ²)} | BEWIESEN (Handbeweis) | 110–116 | — | schwer |
| Konsequenz | Kompression der IE-Summe entlang Variablenschnitten/Baumzerlegungen braucht 2^{Ω(n)} Klassen auf Expander-F_G; sagt nichts über P vs NP | BEWIESEN (auf Methodenklasse beschränkt) | 127–133 | — | n.a. |
| §6 Check (i) | Satz 3: 0 Verletzungen auf 4 038 Bipartitionen (Petersen 637, 3×3-Gitter 255, kubisch n=10 637, n=12 2 509), GF(2) und GF(1000003); Schranke in 475 scharf | VERIFIED-Skript (`checks/t1_checks.py`) | 150 | — | n.a. |
| §6 Check (ii) | Satz 2: #F korrekt auf allen 10 Instanzen; R* = 2, 12, 3, 10–27, 1 | VERIFIED-Skript | 151 | — | n.a. |
| §6 Check (iii) | Satz 4 Schritt 2: 30 zufällige balancierte Schnitte kubischer Graphen n=40, greedy-Matching ≥ e/(2Δ²) | VERIFIED-Skript | 152 | — | n.a. |
| §7 Literatur | Satz 4 stärker bekannt (Bova–Capelli–Mengel–Slivovsky, Expander CNFs have Exponential DNNF Size; Bova–Slivovsky OBDD); T1 fügt höchstens Rangversion + IE-Identifikation + Satz 2 hinzu | EXTERN / Neuheit unklar | 158–168 | — | n.a. |

Schranken: Satz 2: O(m n (R*_p)³) für gegebene Variablen- und Klauselordnung; Satz 3: rank ≥ 2^μ, jeder Körper; Satz 4: 2^{hn/(4Δ²)} bzw. 2^{hn/(6Δ²)}, Gültigkeit: beschränkter Grad Δ, Kantenexpansion h>0, nur Baum-/Ordnungszerlegungen.
Gegenbeispiele: F=Π(x_i∨y_i) (Rang 2^m, #F=3^m; Z. 25); F=(a∨y1)(¬a∨y2) (3 Gruppen vs. r=2; Z. 39).
Korrekturen/Rücknahmen: Z. 24–25 „scope corrected 2026-11-28“ (r_i nicht untere Schranke für #F); Z. 37–41 „CORRECTED 2026-11-28“ (Partition ≠ Basisreduktion; r_i-Gruppen-Behauptung zurückgenommen).
SAT-Tabellen/Zählgesetze: Zählgesetz #F=Π(G_k[0]+G_k[1]); #IS auf Expandern (#P-hart, Greenhill 2000; „to be checked“, Z. 130–131).
Verweise: Nachfolger T2 (Rangmethode), T4, T15 (Kubik-Audit); T2 identifiziert Satz 1 mit Nisan 1991.

## T2 — The partial-derivative rank method cannot certify hardness of sparse counting polynomials
Datei: `/root/fruits/research/PNP-001/theory/T2-rank-method-and-sparse-counting.md` (49 Z.)
Kopf (Z. 3): „written proof by Fable… Not machine-checked. Elementary and probably folklore.“

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Satz 5 | Für zufällige balancierte Partition (A,B), mit Wkt. 1−exp(−Ω(n)): rank M_{A,B}(Z_G) ≤ 2^{n/2}(3/4)^{cn}, c=c(Δ)>0 (Z_G unabhängige-Mengen-Polynom, max. Grad Δ, m ≥ n/2) | BEWIESEN (Handbeweis, nicht maschinengeprüft) | 12–23 | — | schwer |
| Beweisschritt 2 | i(H) ≤ 2^{|V(H)|}(3/4)^ν bei Matching der Größe ν | BEWIESEN (Handbeweis) | 20–21 | — | kurz |
| Konsequenz | Rangmethode (Raz, n^{Ω(log n)}) braucht Rang 2^{n/2−o(n)}; sie kann Härte beschränkt-vorkommender Zählpolynome nicht zertifizieren | folgt aus Satz 5 | 25–31 | — | n.a. |
| Literatur | T1 Satz 1 = Nisan 1991; TT = ROABP; Kabanets–Impagliazzo 2004: PIT-Derandomisierung ⇒ NEXP⊄P/poly oder Permanent ohne poly Schaltkreise | EXTERN | 34–41 | — | n.a. |
| Remark | Ob ein Schnittrang ≥ 1 ist, ist SAT (Matrix 0 ⇔ F unerfüllbar); Struktur nicht effizient ablesbar (außer P=NP) | BEWIESEN (trivial) | 44–46 | — | decide |
| Offene Frage | „how to find orders with small R*“ ist Suchproblem über Ordnungen | OFFEN | 47–49 | — | n.a. |

Schranken: rank ≤ 2^{n/2}(3/4)^{cn}, Wkt. 1−exp(−Ω(n)), Δ-beschränkte Graphen. Gegenbeispiele: keine. Korrekturen: keine. SAT-Tabellen: keine.
Verweise: Vorgänger T1 (Satz 1–4); Nachfolger T3 (PI-Entscheidung).

## T3 — PI decision after T1/T2 (Claude, 2026-11-16)
Datei: `/root/fruits/research/PNP-001/theory/T3-PI-decision-2026-11-16.md` (367 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Greedy-Lemma | induziertes Matching μ ≥ e/(2D²) unter den kreuzenden Kanten | „Correct“ (PI-Zeilenprüfung); Ledger bleibt PROPOSED bis Werkzeugprüfung | 5–16 | — | kurz |
| §1 Satz 3/4 Prüfung | rank ≥ 2^{hn/(4D²)} (Ordnung) bzw. 2^{hn/(6D²)} (Baum) | „Correct, given expanders“ = BEWIESEN (Handprüfung) | 8–16 | — | schwer |
| §1 Verdict | T1 Satz 3/4 ist Variante bekannter Arbeit (de Colnet–Mengel KR 2021, arXiv 2110.13014, Lemma 13–15, Prop. 4; Razgon; Bova–Slivovsky; BCMS 1411.1995): „Not new“ | EXTERN/„Not new“ | 27–48 | — | n.a. |
| §2 Limitation | Schnittrang ist keine untere Schranke für allgemeine Schaltkreise: F_G hat Schaltkreise O(n), aber Schnittrang 2^{Ω(n)} in jeder Ordnung/Baumzerlegung | BEWIESEN (aus Satz 4) | 50–59 | — | n.a. |
| §2 Entscheidung | T1/T2-Linie als Route zu P≠NP geschlossen (LIMITATION_ESTABLISHED) | Entscheidung | 61–62 | — | n.a. |
| §5 | THR∘THR via Williams als Programmrichtung zurückgezogen; Chen–Tal–Wang (ECCC TR26-039) E^NP ⊄ n^{2.5−ε}-THR∘THR | Rücknahme/EXTERN | 89–95 | — | n.a. |
| §6 Lemma | rank M_h ≤ Σ_b rank M_{F(·,b)} · Π_j 2^{c_j}, c_j = min(|S_j∩X|,|S_j∩Y|), h = F(x,g_1(x_{S_1}),…,g_s(x_{S_s})) | BEWIESEN (Handbeweis, „proved here“) | 116–121 | — | kurz |
| §6 CHOPRS | Rang-/Kommunikationsmaße lokalisieren (Thm 2, Prop. 43, Lemma 45); Ausnahme Thm 49, [Oli19] | EXTERN | 126–136 | — | n.a. |
| §7 OPS Thm 1.4 | ∃c: Gap-MCSP[2^{βn}/cn,2^{βn}] ∉ Circuit[N^{1+ε}] für alle kleinen β ⇒ NP ⊄ Circuit[poly] | EXTERN (verbatim) | 148–152 | — | n.a. |
| §8 Thm-49-Mechanismus | (a) Uniformität E vs NP, (b) Schrumpfung Formeln vs Schaltkreise: zwei fundamentale fehlende Schritte; Brute force 2^{N^{1−ε/2+o(1)}} | PI-Analyse (Literaturlesung) | 172–197 | — | n.a. |
| §8 Krypto-Beobachtung | PRF + Gap-MCSP-Schaltkreis N^{1+ε} ⇒ Unterscheider; aber Annahmen implizieren P≠NP, zirkulär | Beobachtung | 208–211 | — | n.a. |
| §9 CHOPRS Thm 1 | Äquivalenz (a)–(e): approx. MCSP[(n^c,0),(2^{n^γ},n^{−c})] ∉ Circuit[N^{1+ε}] ⇔ worst-case MCSP ⇔ Circuit[n^ℓ] nicht lernbar ⇔ keine nützliche Circuit[poly(N)]-natürliche Eigenschaft ⇔ nicht-uniforme PRFs | EXTERN (verbatim) | 215–220 | — | n.a. |
| §9 Folge | Beweis der Prämisse für diese MCSP-Varianten ist genau so schwer wie unbedingte Existenz subexponentiell sicherer PRFs | PI-Folgerung | 222–228 | — | n.a. |
| §10 P1 | OWF gegen nicht-uniforme poly-Gegner ⇒ (H) für alle ε>0, β∈(0,1), sogar ∉ Circuit[N^K] für jedes K; Kette OWF ⇒ (H) ⇒ NP⊄P/poly ⇒ P≠NP | BEWIESEN (Handbeweis; Review „VALID WITH FIXES“); „known result“ (Razborov–Rudich, Kabanets–Cai) | 241–252, 273–281 | — | schwer |
| §10 Q2 | Ob (H) OWF impliziert: nicht bekannt | OFFEN | 256–267 | — | n.a. |
| §11 Cor. 61 | Anti-Checker-Hypothese [OPS19] (universelle Familie Y aus 2^{(2−ε)n} Mengen der Größe 2^{n^{1−ε}}) ist FALSCH | WIDERLEGT (CHOPRS Cor. 61, EXTERN) | 285–290 | — | n.a. |
| §11 | funktionsabhängige Anti-Checker (Lemma 27) nicht widerlegt | OFFEN (Q3) | 294–302 | — | n.a. |
| §12 O3 | „Magnifikation verlagert die Schwierigkeit“ (Linearcode-Schicht billig, Rest im Orakel-Task) | [SUPERSEDED by §13] | 304–338 | — | n.a. |
| §13 | Korrekte Parameter: Gap-MCSP ∈ [N·poly(s),poly(s),poly(s)]–Circuit[N·poly(s)] (CHOPRS Prop. 63); Orakel-Instanzen Größe N^{O(β)}, nicht N^{o(1)} | Korrektur | 343–347 | — | n.a. |
| §13 Status | Magnifikation NICHT als Route geschlossen; „LIMITATION_ESTABLISHED“ dafür zurückgenommen; Uniformitätslücke offen | Rücknahme | 366–367 | — | n.a. |

Schranken: Greedy μ ≥ e/(2D²); Lokalisierung 2^{1+k/2} pro kreuzendem Gate, 2^{s(1+k/2)} für s Gates (Z. 123, „vacuous by itself“ bei vielen Gates); Stand der Technik allgemeine Schaltkreise ≈ 3.1·N (Z. 158, „to be cited“).
Gegenbeispiele: Anti-Checker-Familie (Cor. 61, extern).
Korrekturen/Rücknahmen: §4 (THR∘THR) zurückgenommen in §5 (Z. 89); §12 komplett überholt durch §13 (Z. 304, 341–367): Punkt 1 (Linearcode/Spielman auf Thm 1.4 übertragen) zurückgezogen, Punkt 2 (N^{o(1)}) falsch; Kannan-Aussage präzisiert (je k ein L_k ∈ Σ₂P, Z. 363).
SAT-Tabellen: keine.
Verweise: Vorgänger T1/T2; Nachfolger T5 („Continues T3 §13“), T4.

## T4 — Paired cancellation (SOSA 2026, Bannach–Demaine–Gomez–Hecher): first-stage claim refuted, two-stage mechanism RECOVERED
Datei: `/root/fruits/research/PNP-001/theory/T4-paired-cancellation-2026-11-16.md` (57 Z.; Reparatur 2026-11-28)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Lemma A | ψ1, ψ2 unterscheiden sich in genau einer Unit-Klausel (e_m vs ¬e_m); Δ(F)=Σ_{β⊨Φ}(−1)^{1⊕e_m(β)}; Thm 3.8: #(φ)=#(ψ1)−#(ψ2) | VALID, nicht neu (Paper); Beispiel exakt: 232−227=5 (VERIFIED-Rechnung) | 7–9 | — | decide (Beispiel) |
| Zeile-91-Behauptung | „nach der ersten (rogue) Kürzung haben alle Überlebenden Vorzeichen +1 und biject mit SAT(φ)“ | WIDERLEGT (11 positive / 6 negative Nicht-Rogue-Modelle bleiben) | 12, 30–35 | — | decide |
| Stage 2 (REPAIR) | ι(x,S)=(x, S△{j(x)}), j(x)=min V(x): Involution ohne Fixpunkt, kehrt |S|-Parität um; einzige ungepaarte Paare (x,∅), x⊨φ; Zählungen 232/227 → 11/6 → 5/0 | BEWIESEN (Handbeweis) + VERIFIED-Skript (brute force) | 15–16 | — | kurz (Involution) |
| Transfer-Matrix | N_+(x)=(3^m 2^k+[k=0])/2, N_−(x)=(3^m 2^k−[k=0])/2, N_+−N_−=[x⊨φ] (k = Zahl verletzter Klauseln) | BEWIESEN (Herleitung) + VERIFIED-Skript (8 Zuweisungen, 12 zufällige CNFs, 0 Verletzungen; Summen 70+162=232, 65+162=227) | 17–19 | — | decide (kleine m,k) |
| Klassenkorrektur | Δ=#φ ≥ 0; „Δ>0“ ist SAT (NP-vollständig), „Δ=0“ UNSAT (coNP); PP-Argument überträgt sich nicht; P=NP folgt aus Poly-Zeit-Nulltest, P=PP nicht | Korrektur | 21 | — | n.a. |
| Ehrlicher Stand | PCZT ≡ SAT identisch; kein Mechanismus jenseits GapP/PP bekannt | Bericht-Fazit | 38–44 | — | n.a. |
| NK-T4-1 (korrigiert) | nach erster Kürzung gemischte Vorzeichen (11/6); nach ι exakt SAT(φ) mit Vorzeichen +1; sign-free core existiert, ist aber SAT(φ) | Negative Knowledge | 47 | — | n.a. |
| NK-T4-2 (korrigiert) | PP-Klassifikation nur für allgemeine GapP-Vorzeichentests; effiziente globale Auswertung von Σ_x ∏_i[c_i(x)] OFFEN, nicht ausgeschlossen | OFFEN | 48 | — | n.a. |
| T62/T63-Analogie | Williams-ADD-Identität Σ_{i=1}^m P(ω^i x̂+v)=P(v) (deg P<m) vs Vorzeichencharakter von Z/2 | „analogy, not a theorem“ | 56–57 | — | n.a. |

Schranken: keine asymptotischen; exakte Zählformel s. o. (m Klauseln, k verletzt).
Gegenbeispiele: Zeile-91-Behauptung durch 11/6-Zählung (Z. 30–31); Rogue(ψ1)=Rogue(ψ2)=221.
Korrekturen/Rücknahmen: Z. 40 „[WITHDRAWN 2026-11-28] No sign-free core exists“ (durchgestrichen); Z. 42/43 PP-Skopus korrigiert; Z. 23–35 Claims B/C (all-+1, Δ=|SAT| als Obstruktion) als superseded/zirkulär (Review). Z. 40: Aussage „difference genuinely signed at every layer“ nach Reparatur zurückgenommen.
SAT-Tabellen: Beispiel φ=c1∧c2∧c3: #ψ1=232, #ψ2=227; mit roten Klauseln 11/6.
Verweise: Nachfolger/Link T62/T63 (außerhalb Block); Rückverweis T3 §13.

## T5 — The uniformity gap: uniform magnification (MMW) and the reach of known uniform techniques
Datei: `/root/fruits/research/PNP-001/theory/T5-uniform-magnification-2026-11-16.md` (98 Z.)
Kopf Z. 4: „Nothing here is a new separation.“

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| MMW Thm 1.2 | one-pass Streaming für search-MCSP^A[s(n)] in 2^n·Õ(s) Zeit, Õ(s²) Update, Õ(s) Platz mit Σ3SAT^A-Orakel (Länge Õ(s)) | EXTERN (verbatim) | 11–13 | — | n.a. |
| MMW Thm 1.3 | search-MCSP^A[s] (A∈PH) nicht poly(s)-Platz/poly(s)-Update streambar ⇒ P≠NP | EXTERN (verbatim) | 14–15 | — | n.a. |
| [Oli19] Thm 3(ii),(iii), Thm 23 | uniform unbedingt Gap-MrKtP[n^γ,n/2] ∉ Promise-BPTIME[n^{poly(log n)}]; Magnifikation → BPEXP ⊄ SIZE[poly] | EXTERN | 20–23 | — | n.a. |
| U1 | Für jedes A∈PH und s≥n: search-MCSP^A[s] one-pass mit poly(s) Platz und Update 2^{poly(s)} lösbar | BEWIESEN (Handbeweis; Review VALID) | 30–37, 89 | — | kurz |
| Cor. U1 | MMW-Prämisse nicht-leer nur über Update-Zeit; reine Platz-/Kommunikationsschranken reichen nicht | BEWIESEN (VALID nach Fixes); „not new“ | 39–42, 89 | — | n.a. |
| Alternation trading | SAT ∉ DTISP[n^c, n^{o(1)}] für c < 2cos(π/7) ≈ 1.8019 (Williams CCC 2007); Buss–Williams: nicht darüber hinaus | EXTERN | 46–47 | — | n.a. |
| Schwellenanalyse | s=N^β fest: Prämisse = voller Poly-Zeit-Lower-Bound (PO-U war falsch gestellt) | Korrektur (Review) | 52–54, 97–98 | — | n.a. |
| U3 | A∈DTIME[2^{m^k}], R poly-many-one SAT→MCSP^A[s], N≤L^c: SAT ∈ DTIME[2^{O(σ log σ)}·L^c·σ·2^{O(σ^k)}] | BEWIESEN (Handbeweis; VALID nach Fixes), folklore | 55–60, 90 | — | kurz |
| Cor. U3 | σ(L) ≤ L^δ, δk<1 ⇒ SAT in 2^{L^{1−Ω(1)}}, widerlegt ETH (Sparsification) | BEWIESEN/folklore | 62–65 | — | n.a. |
| PO-U | Gibt es ε>0: search-MCSP^A[s] (A∈P, s=N^{o(1)}) ohne Streaming mit N^ε Platz, N^{1+ε} Zeit durch zeitsensitives Argument? | OFFEN | 73–74 | — | n.a. |
| Lokalitätsbedingung | jedes Argument, das für Streaming-Maschinen mit Small-fan-in-Orakeln gilt, ist durch Thm 1.2 widerlegt | PI-Folgerung | 76–80 | — | n.a. |
| H-U | Heuristik: Speed-up DTISP[T,S] ⊆ Σ2TIME[~√(T·S)] erzeugt Zeuge ~N^{1/2+o(1)} > poly(s) | „heuristic, NOT a proof“ | 82–85 | — | n.a. |
| §5 | Uniforme Route: OFFEN | Status | 91 | — | n.a. |

Schranken: 2^n·Õ(s) Zeit / Õ(s) Platz (MMW); c < 2cos(π/7) (Alternation); U3: 2^{O(σ log σ)}·L^c·σ·2^{O(σ^k)}, gültig für A ∈ DTIME[2^{m^k}], Reduktion mit Blow-up N ≤ L^c.
Gegenbeispiele: keine. Korrekturen: Z. 95–98 Review: „only route“ Überclaim entfernt; Oli19 uniform/nicht-uniform getrennt; PO-U ursprünglich falsch gestellt (s=N^β).
SAT-Tabellen: keine.
Verweise: Vorgänger T3 §13; Nachfolger T0 (T5-A/B), T13.

## T6 — O2: Zero-free interpolation (Lee–Yang / Barvinok) lives below the counting threshold
Datei: `/root/fruits/research/PNP-001/theory/T6-zero-free-decision-2026-11-17.md` (168 Z.; Korrekturen 2026-11-17 und 2026-11-28)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| GST Thm 1.1 | 2^{k+1}/(e(k+1)) ≤ f(k) = (2/e+O(1/√k))·2^k/k (lopsided LLL) | EXTERN (verbatim) | 10–11 | — | n.a. |
| GST Thm 1.2 | l(k) = (1/e+O(1/√k))·2^k (Fix: nicht k^{−1/3}) | EXTERN; Korrektur | 12 | — | n.a. |
| BGGGS/Moitra | FPTAS/Sampling für Δ ≤ c·2^{k/2}/k (derandomisiert /k²); approx. Zählen NP-hart für Δ ≥ c·2^{k/2} | EXTERN | 18–20 | — | n.a. |
| Schwellen-Ordnung | zero-free/zählbar ~2^{k/2}/k ≪ approx-hart ~2^{k/2} ≪ SAT-trivial f(k) ~ (2/e)2^k/k | Lesung aus EXTERN | 25–28 | — | n.a. |
| §2 | Z_F(λ)=Σ_x λ^{v(x)}; Z_F(1)=2^n, Z_F(0)=#SAT(F); Z_F(1+t)=Σ_j t^j Σ_{|S|=j} N(S) | BEWIESEN (Review VALID) | 32–35 | — | kurz |
| Z1 | Z_F(0)=#SAT; Zero-Freiheits-Zertifikat auf Region mit 0 nur für immer-erfüllbare Klassen | BEWIESEN (trivial; VALID) | 39–40 | — | kurz |
| D-threshold | komplexe-Nullstellen-Interpolation entscheidet SAT genau nur im zählbaren Bereich Δ ≲ 2^{k/2}/k, exponentiell unter f(k); „VERIFIED_KNOWN“ | VERIFIED_KNOWN (aus EXTERN zusammengesetzt, modulo NP≠RP) | 42–48 | — | n.a. |
| Z2 | Z_{F_t}=Z_{F0}·(7+λ)^t; P=Z+c hat j Nullstellen innerhalb R_t=2(c/(A0·7^t))^{1/j} von [0,1] (Rouché) | BEWIESEN als Rechnung (VALID); Interpretation als intrinsische Obstruktion ZURÜCKGENOMMEN (§7) | 50–57 | — | schwer |
| Z2 Finitcheck | F0 = alle 8 Klauseln auf 3 Variablen, j=1: Abstände 6.25e-2, 8.94e-3, 1.276e-3, 1.822e-4 (t=0..3) = 1/(16·7^t) | VERIFIED-Skript (`checks/t6_zeros.py`) | 58–59 | — | decide |
| Z3 | Barvinok-Interpolation bei gleichmäßiger Zero-Freiheit ⇒ SAT in 2^{O(log² n)}, widerspräche ETH | BEDINGT (Review „VALID WITH FIXES“; redundant) | 61–68 | — | n.a. |
| S1/S2 | O2 in „shift the polynomial“-Form durch D-threshold und Z2 geschlossen | später relativiert (§7) | 72–76 | — | n.a. |
| §4 Reopen | δ-Nachbarschaft schließt nur Zero-Free-Abstand ≥ C/log n aus, nicht 1/polylog | Korrektur (letzter Satz war INVALID) | 77–82, 93–94 | — | n.a. |
| §7 LWYZZ arXiv:2608.08616 | Zählen/Sampling LLL: 4e·p·(D+1)² ≤ 1, „tight under NP≠RP“; k-SAT D ≲ 2^{k/2}/(2√e) | EXTERN | 100–103 | — | n.a. |
| §7 Tabelle | fünf Begriffe (Entscheidung, exakt #P-vollständig, approx., Zero-Freiheit, randomisiert) getrennt; pD²-Bereich ⊊ pD-Bereich ⊊ entscheidungsschwer | Korrektur der Vermischung in §3 | 105–118 | — | n.a. |
| §7 exakte Rechnung | Z_{F_t}(λ)=8λ(7+λ)^t; Nullstellen 0 und −7; Abstand ≥ 7 von [0,1]; Z2-Kollaps nur Artefakt der additiven Verschiebung Z+c | VERIFIED-Skript (PhysalisMe cm-673ff95932cb4a11) | 120–124 | — | decide |
| N1 | P_t(λ)=λ((7+λ)/8)^t+c: Nullstelle λ_t=1+(8(log c+iπ)+o(1))/t; Abstand von [0,1] ≈ 8π/t (Hurwitz) | BEWIESEN (analytisch, 2026-11-28) + VERIFIED-Skript (t·dist = 21.2…25.12 → 8π=25.13) | 133, 135 | — | schwer |
| N2 | Q_t(λ)=8λ(1+λ/7)^t+c: (log Q_t)‴(0)=Θ(t²) ⇒ R_t=O(t^{−1/3}) | BEWIESEN (analytisch); numerisch konsistent (min|root| ≤ t^{−1/3}) | 134–135 | — | schwer |
| Sharpening [DED] | λ_t=(7/t)(log t − log log t + log(c/56)+iπ+o(1)); R_t=O(log t/t), dist ≤ (7π+o(1))/t | BEWIESEN (analytisch, 2026-11-28); Rate o(1) NICHT numerisch verifiziert | 137–146 | — | schwer |
| Reparatur | Z_{F_t}/(7+λ)^t = Z_{F0}: Faktorisierung über variablendisjunkte Komponenten hebt den Kollaps auf | BEWIESEN (exakt) | 149 | — | kurz |
| Korrigierter O2-Status | PROVEN: Z1, Rouché-Identität (Rechnung), Finitchecks; WITHDRAWN: „intrinsische Padding-Obstruktion“, „O2 universelle Unmöglichkeit (LIMITATION_ESTABLISHED)“; OFFEN: instanzabhängiges Zertifikat oberhalb f(k) ist äquivalent zu P vs NP in diesem Bereich | Bericht-Fazit | 161–168 | — | n.a. |

Schranken: Rouché R_t=2(c/(A0·7^t))^{1/j} (Konstante abhängig von j; F0 fest); N1: dist ≈ 8π/t; N2: R_t=O(t^{−1/3}); DED: |λ_t|=(7+o(1)) log t/t; Zählschwellen 2^{k/2}/k, 2^{k/2}, (2/e)2^k/k (k→∞).
Gegenbeispiele: F0 = alle 8 Klauseln auf 3 Variablen (Z=8λ) – widerlegt Nullstellenkollaps unter Normalisierung durch Abstand 7 (nur t ≤ 4); später Z. 132 „[RE-CORRECTED 2026-11-28]“: die Zeile „Dividing by 7^t (or 2ⁿ) restores a constant distance“ ist falsch; Tabelle (t ≤ 4, c=1/2) präasymptotisch.
Korrekturen/Rücknahmen: Z2-Interpretation zurückgenommen (Z. 50, 98–164); Re-Korrektur 2026-11-28 (Z. 132, 155): Rücknahme der Rücknahme teils zu stark, Kollaps polynomiell unter N1/N2; Exponent k^{−1/3}→k^{−1/2} (Z. 12); NP-Vollständigkeit-Attribution an GMSW (Z. 13–14).
SAT-/Zähltabelle: Z. 126–130 (t=0,2,4; Abstände d(Z+c), d(Z/7^t+c), d(Z/2ⁿ+c)).
Verweise: Objekt O2 des PROGRAM-CHARTER-2026-11-16; Parallele zu T4 (PCZT „no free lunch“).

## T7 — O1: Global / instance-dependent Pfaffian representations of permanent-like sums
Datei: `/root/fruits/research/PNP-001/theory/T7-pfaffian-permanent-2026-11-17.md` (186 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 RST 1999 | bipartiter Graph pfaffsch orientierbar ⇔ aus planaren bipartiten Graphen + Heawood-Graph durch 4-Summen; poly-Zeit erkennbar; Little 1975: nicht-pfaffsch ⇔ enthält nice even Unterteilung von K_{3,3} | EXTERN | 11–14 | — | n.a. |
| §1 Mignon–Ressayre 2004 | dc(perm_n) ≥ n²/2 (char 0); Cai–Chen–Li char ≠ 2; Yabe (n−1)²+1 über ℝ — „NO LONGER the frontier“ | EXTERN; überholt | 15–16 | — | n.a. |
| §1 Korrektur 2026-11-28 | superpolynomiales dc(perm) ⇔ VP_ws ≠ VNP; folgt aus VP≠VNP, impliziert es NICHT (früherer Text „VP_ws≠VNP, hence VP≠VNP“ falsch) | Korrektur | 16–19 | — | n.a. |
| §1 char 2 | in char 2: perm_n = det_n, dc(perm_n) ≤ n | BEWIESEN (trivial) | 19–20 | — | kurz |
| §1a OpenAI 2026-09-24 | dc̄(perm_n)=Ω(n³) über ℂ; glatte Hyperfläche Grad d in N Variablen: dc̄ ≥ (N−1)(d−1)/(4e) | EXTERN (unaudited) | 28–31 | — | n.a. |
| §1a Sheshadri arXiv:2610.40484 | Thm 1.1: pc_ℂ(perm_n) ≥ n³/(8.8·10⁶ e), n ≥ 1408 (exakt und border); Thm 1.2: dc_a, pc_a = Ω(n³/a), a ≤ n/72; Thm 3.1: dc ≥ (N−1)(d−1)/(4e), pc ≥ (N−1)(d−1)/(8e), jede Charakteristik | EXTERN | 32–38 | — | n.a. |
| §1a Pant–Singh arXiv:2605.21077 | Pfaffian-Zahl pf(G) ≥ (8/3)^{⌊n/6⌋}; anderes (eingeschränktes) Modell, keine Schranke für pc(perm_n) | EXTERN | 39–45 | — | n.a. |
| Gegenbeispiel (L) | alle 2⁹ Kantenvorzeichen der Tutte-Matrix von K_{3,3}: keine Signierung macht alle 6 perfekten Matchings gleichsignig; K_{2,2} dagegen schon | VERIFIED-Skript (cm-699ff19e0d48490b, Exhaustiv) | 67–70 | — | decide |
| Lemma O1-A | Pf(M)=perm_n ⇒ det(M)=Pf(M)²=perm_n²; pf-dc(perm_n) ≥ ½·dc(perm_n²) | BEWIESEN („PROVEN“, Basisfall K_{2,2} VERIFIED-Skript cm-d55440f1d9d84caf); „correct but useless“ | 72–77, 82–83 | — | kurz |
| O1-A Folgerung Ω(n²) | „pf-dc(perm_n)=Ω(n²) via Mignon–Ressayre auf perm²“ | ZURÜCKGENOMMEN (unbewiesen; Hess(perm²) hat Rang ≤ 1), durch Sheshadri Ω(n³) überholt | 78–89, 164–166 | — | n.a. |
| Lemma O1-B | Poly-Zeit-G↦B(G) schiefsymmetrisch mit Pf(B(G))=#PM(G) für alle bipartiten G ⇒ FP=#P | BEWIESEN (Handbeweis; Review VALID); „folklore in spirit“ | 91–100, 164 | — | schwer |
| O1-B Folge | instanzabhängige globale Pfaffian-Darstellung in voller Allgemeinheit ist FP=#P | BEWIESEN (aus O1-B) | 98–100 | — | n.a. |
| Proposition O1-E | Methode 𝓜 (glatte Restriktion + dc ≥ (N'−1)(d'−1)/(4e)): jede ausgebbare Schranke ≤ (n²−1)(n−1)/(4e) < n³/(4e) (Pfaffian n³/(8e)); d' ≤ n, N' ≤ n² | BEWIESEN (Handbeweis; „folklore-implicit“; Review-Schärfung 2026-11-17) | 114–127 | — | schwer |
| Lemma O1-C | pc(F) ≤ 2·dc(F) (B=[[0,A],[−Aᵀ,0]], Pf B = (−1)^{m(m−1)/2} det A); dc(F²) ≤ pc(F); verifiziert m=1,2 und K_{2,2} | BEWIESEN (Handbeweis; Review bestätigt) | 135–143 | — | kurz |
| O1-C offen | ob dc(F) ≤ C·pc(F) (lineare Rückrichtung) | OFFEN | 140–143 | — | n.a. |
| §4 S2/S3 | superpolynomiales dc(perm_n) (char ≠ 2) ⇔ VP_ws ≠ VNP; Barrieren repräsentationstheoretisch (GCT Okkurrenz-Obstruktionen, BIP JAMS 2019) | Bericht-Einordnung | 106–112 | — | n.a. |
| §1b Mechanismus 1/(4e) | Bézout d(d−1)^{N−2}; Binomialkoeffizient ~4^m/√m aus Corank-one-Kernsystem; 4 aus Binomialbasis, e aus Stirling | rekonstruiert (gpt-oss-120b) und vom PI gegen Quelle korrigiert (Catalan/Codim 4 falsch) | 170–186 | — | n.a. |

Schranken: Cap (n²−1)(n−1)/(4e) < n³/(4e) bzw. n³/(8e) für Pfaffians, nur für die glatte-Restriktions-Methode, char 0 / ungerade char (nicht char 2); Sheshadri n³/(8.8·10⁶ e) für n ≥ 1408.
Gegenbeispiele: K_{3,3} (kein Pfaffian-Signing); {perm²=0} ist überall nicht reduziert (Hessian-Rang ≤ 1).
Korrekturen/Rücknahmen: Z. 16–19 (VP_ws vs VP, 2026-11-28); Z. 78–89 Ω(n²)-Vermutung durch Sheshadri überholt; Z. 164–166 Review: O1-A-Korollar Ω(n²) von PROVEN auf CONJECTURED herabgestuft.
SAT-Tabellen: keine.
Verweise: Vorgänger T0 (Baseline-Update), T3/T5 nicht; Nachfolger T8 (Tangenz), T15 (Kubik-Audit), T9.

## T8 — O1: Tangency, the Pfaffian singular criterion, and a Hessian-rank bound for affine Pfaffian representations
Datei: `/root/fruits/research/PNP-001/theory/T8-pfaffian-tangency-2026-11-17.md` (165 Z.; char ≠ 2; Auflösung offener Frage 2026-11-28 via T9)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Singularitätskriterium | F=Pf(A(x)), A alternierend Ordnung 2m: x∈Sing ⇔ F(x)=0 und DF_x=0 ⇔ corank A(x) ≥ 4 ODER (corank 2 und u^T A_i v = 0 ∀i) | „established mathematics“ (owner-sharpened); Beweisskizze Kettenregel | 10–19 | — | schwer |
| §2 Gegenbeispiel | A(x,y)=[[0,1,x,0],[−1,0,0,−y],[−x,0,0,0],[0,y,0,0]]: Pf=xy, A(0,0) corank 2, tangency-induzierter singulärer Punkt | VERIFIED-Skript (PhysalisMe cm-bc3b5742be854b39) | 27–30 | — | decide |
| Lemma T8-B | p tangency-induziert singulär (corank 2, u^T A_i v=0 ∀i) ⇒ rank Hess_F(p) ≤ 4m−4 | BEWIESEN (Handbeweis via Pfaffian-Schur-Komplement; „elementary corollary“); VERIFIED-Skript (sympy, 6×6, m=3: rank 8 = 4m−4, scharf; Kontrolle ohne Tangenz nicht singulär) | 34–52 | — | schwer |
| §4 konditional | R = rank Hess(perm_n)(p) bei tangency-realisiertem Punkt ⇒ pc(perm_n)=2m ≥ (R+4)/2 | BEDINGT | 56–58 | — | n.a. |
| §4 Limitation | lokale Tangenz-Hesse-Methode kann Sheshadris kubische (globale) Schranke nicht erreichen | „proved limitation“ (Argument: lokal, Einzelpunkt zweiter Ordnung); corank-4-Teil „asserted, not rigorously derived“ | 60–65 | — | n.a. |
| §4 offene Frage | maximaler Hesse-Rang R an singulärem Punkt von perm_n, der in der Darstellung corank-2 erzwungen ist | OFFEN → RESOLVED 2026-11-28 (T9 §1′/§4: rank 2kℓ+2, T9-C) | 67–77 | — | n.a. |
| §5 n=4 | dc(perm_4)=15 (Nov 2026, „to be checked“); pc(perm_4) ∈ [8,30], Wert OFFEN | EXTERN/OFFEN | 81–84 | — | n.a. |
| §7 Tabelle Corank | corank 2: ≤ 4m−4 (rank 8, m=3); corank 4: ≤ 6 (rank 6, m=4, scharf); corank ≥ 6: = 0 (rank 0, m=4) | BEWIESEN (§8) + VERIFIED-Skript (sympy) | 95–100 | — | schwer |
| §7 Korollar | rank Hess_F(p) > 6 ⇒ corank A(p) = 2; also pc(perm_n)=2m ≥ (M_n+4)/2 unbedingt (M_n = max Hesse-Rang auf Sing V(perm_n)) | BEWIESEN (§8: „is a theorem, not a numerical observation“) | 102–104, 152–153 | — | schwer |
| §7 M_n-Konstruktion | X=diag(B,C), k+ℓ=n, k,ℓ≥2, perm(B)=perm(C)=0, Vollrang-Gradienten: rank Hess(perm_n)(X)=2kℓ+2; M_n ≥ ⌊n²/2⌋+2 für n ≥ 4 | BEWIESEN lt. Bericht („proven by construction“, owner + PI reproduziert; adversarial review §8 „pending“); VERIFIED-Skript n=4,5,6 → 10, 14, 20 | 106–110, 163–164 | — | schwer |
| §7 M_4-Suche | 167 408 Matrizen über {−1,0,1}, 873 singulär, max. Rang 10 | VERIFIED-Skript (nur getestet, nicht bewiesen maximal) | 116–118 | — | decide |
| §7 Konsequenz | pc(perm_n) ≥ (⌊n²/2⌋+6)/2, m ≥ (⌊n²/2⌋+6)/4: quadratisch, unbedingt, unter Sheshadris kubischer Schranke | BEWIESEN lt. Bericht; Neuheit gegenüber Literatur „NOT settled“ | 120–123 | — | n.a. |
| §8 corank 4 | Hess_F(p) = Pf(A')·Pf(H_11), faktorisiert durch k^6 ⇒ rank ≤ 6 | BEWIESEN (Handbeweis) | 142–146 | — | schwer |
| §8 corank ≥ 6 | Hess_F(p)=0 (Pf homogen Grad r ≥ 3) | BEWIESEN (Handbeweis) | 148–150 | — | kurz |
| §8 X_n-Korollar | X_n (zwei Nullzeilen): rank 2n > 6 ⇒ corank 2 ⇒ m ≥ (n+2)/2, schwächer als Gradschranke m ≥ n | BEWIESEN, „kein Fortschritt“ | 155–157 | — | n.a. |
| §8 Extremalfrage | (i) singulärer Punkt mit Hesse-Rang > ⌊n²/2⌋+2? (ii) bewiesene obere Schranke für M_n? | OFFEN | 161–165 | — | n.a. |

Schranken: pc(perm_n) ≥ (⌊n²/2⌋+6)/2 für n ≥ 4 (char ≠ 2, Konstruktion X=diag(B,C)); rank Hess ≤ 4m−4 (corank 2), ≤ 6 (corank 4), 0 (corank ≥ 6); Gradschranke m ≥ n.
Gegenbeispiele: A(x,y) mit Pf=xy (tangency-Singularität ohne corank 4).
Korrekturen/Rücknahmen: Z. 48–50 Vorzeichen des Schur-Identität-Terms Modell „minus“ → richtig „plus“ (rang-irrelevant); Z. 72 R=2n-Behauptung (gpt-oss-120b) nicht übernommen; Z. 77 offene Frage am 2026-11-28 als RESOLVED markiert; Z. 155 X_n-Familie (2n) nicht optimal; Z. 63–65 corank-4-Behauptung zunächst nur „asserted“, später in §8 bewiesen.
SAT-Tabellen: keine; Tabelle Z. 111–115 (n=4,5,6: 8/10, 10/14, 12/20).
Verweise: Vorgänger T7; Nachfolger T9 (§1′, §4, Theorem T9-C), T15.

## T9 — O1: The extremal Hessian rank on the permanent's singular locus (torus bound; M_4 = 10)
Datei: `/root/fruits/research/PNP-001/theory/T9-singular-locus-extremal-2026-11-17.md` (170 Z.; M_n := max_{X∈Sing V(perm_n)} rank Hess perm_n(X); char 0, exakte Arithmetik)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §0 Zulässigkeitsgate | X singulär nur wenn perm_n(X)=0 UND alle n² ersten Ableitungen verschwinden, in exakter Arithmetik; F_4, F_5 haben perm=0, aber ∇perm≠0 (∂perm_4/∂x_00(F_4)=−2); nur F_6 singulär mit rank 16 < 20 | Regel/VERIFIED-Skript (exakt, Zyklotomik) | 6–10 | — | decide |
| Lemma T9-A (korrigiert 2026-11-28) | rank Hess perm_n(X) ≤ n² − r − s + c (r,s = Zahl nichtnuller Zeilen/Spalten, c = Zusammenhangskomponenten des Trägergraphen ohne isolierte Knoten); r=s=n: ≤ n²−2n+c | BEWIESEN (Handbeweis, Torusinvarianz; „PROVEN & verified THREE ways“); Review pending | 14–28, 128–129 | — | schwer |
| T9-A Beispiele | diag(B,B), B=[[1,1],[1,−1]]: Kern 6, Rang 10 = n²−r−s+c (scharf); Zeile 3 genullt: Rang 6 ≤ 11 | VERIFIED-Skript (rational) | 29–30 | — | decide |
| §1′ (a)–(c) | B_k=[[−(k−1),1ᵀ],[1,I_{k−1}]]: perm B_k=0; G_k=[[1,1ᵀ],[1,J−2I]]; det G_k=(−2)^{k−1} (invertierbar für char ≠ 2) | BEWIESEN (Handbeweis 2026-11-28) | 33–39 | — | kurz |
| Theorem T9-C | perm P=perm Q=0, X=diag(P,Q), n=k+l: rank Hess perm_n(X)=2+2·rank(G_P)·rank(G_Q); =2kl+2 für P=B_k, Q=B_l (k,l≥2) | BEWIESEN (Handbeweis, Blockzerlegung) + VERIFIED-Skript (k,l)=(2,2),(2,3),(3,3),(2,4),(3,4): 10,14,20,18,26 | 41–52 | — | schwer |
| Konsequenz | M_n ≥ max_{k+l=n}(2kl+2)=⌊n²/2⌋+2 für alle n ≥ 4 | BEWIESEN (aus T9-C) | 53 | — | kurz |
| Satz T9-B | M_4 = 10 (Fallunterscheidung: Nullzeile ⇒ rank ≤ 8; sonst c ≤ 2 ⇒ rank ≤ 4²−4−4+2=10; Untergrenze X_4=diag(B,B)) | BEWIESEN (Fallanalyse; Review pending); VERIFIED-Skript erschöpfend (alle 3¹⁶ {−1,0,1}-Matrizen: 220 737 singuläre Punkte, max Rang 10) | 56–73, 79, 128–129 | — | schwer |
| Gegenbeispiel Hilfsbehauptung | „rechteckiges c=2 (1,3)+(3,1): Hessian verschwindet“ ist FALSCH; X=[[1,1,1,0],[0,0,0,1],[0,0,0,1],[0,0,0,1]] singulär, Rang 9 | WIDERLEGT (Hilfsbehauptung) | 75–79 | — | decide |
| Allg. Obergrenze M_n ≤ n²−⌈3n/2⌉ | via c ≤ ⌊n/2⌋ | WIDERLEGT/zurückgenommen (n=5: X=diag(1,B,B), c=3, Rang 10) | 83–87, 130–131 | — | decide |
| korrigierte Obergrenze | M_n ≤ n²−n−2 (n ≥ 4) | BEWIESEN (Handbeweis via T9-A, c ≤ n−2) | 89–95 | — | schwer |
| n=5 | M_5 ∈ [14,18] bewiesener Rahmen; exakter Wert OFFEN (§5 nennt [14,17], Widerspruch zwischen Z. 97 und Z. 131) | OFFEN | 97–111, 131 | — | n.a. |
| §4 Konsequenz pc | pc(perm_n) ≥ ⌈(⌊n²/2⌋+6)/2⌉ (n²/4+3 gerade, (n²+11)/4 ungerade) | BEDINGT/unbedingt „modulo T8 §3, §8“ (gelesen, nicht neu hergeleitet); Neuheit „NOT settled“ | 118–123 | — | n.a. |
| §3a Satz | Σ(perm_5) ⊂ 𝔸²⁵_ℂ nicht equidimensional (Komponenten Dim. 11 und 15, generisch glatt) | BEWIESEN lt. Bericht („verified three ways“: sympy, gpt-oss-120b, CherryMe); Neuheit zu bestätigen | 137–145 | — | schwer |
| §3a V_{2,3} | irreduzibel, dim (4−1)+(9−1)=11, ⊆Σ; Zeuge X_A=diag(B_0,C_0), G(C_0) det 64 (korrigierte Gradientenmatrix), rank 14, dim T=11 | VERIFIED-Skript (exakt) | 140–145 | — | decide |
| §3a 15-dim | Typ B (zwei Nullzeilen, linear) und Typ C (diag(0,D), perm_4 D=0, Dim 15) | EXTERN (bekannt: Bläser–Ikenmeyer–Jindal–Lysikov 2017; Xie 2609.27320) | 147–153 | — | n.a. |
| §3a Verallgemeinerung | V_{k,ℓ} (k,ℓ≥2) ist irreduzible Komponente von Σ(perm_n), dim k²+ℓ²−2; Σ(perm_n) nicht equidimensional für alle n ≥ 4 (n=4: 6 < 8) | BEWIESEN (2026-11-28 via T9-C) | 162–170 | — | schwer |

Schranken: ⌊n²/2⌋+2 ≤ M_n ≤ n²−n−2 (n≥4); M_4=10; M_5 ∈ [14,18] (Z. 97) bzw. [14,17] (Z. 131) — widersprüchlich innerhalb des Berichts; torus bound rank ≤ n²−r−s+c.
Gegenbeispiele: diag(1,B,B) (n=5); rechteckiges c=2-X (Rang 9); Fourier-Matrizen F_4,F_5 nicht singulär.
Korrekturen/Rücknahmen: Z. 14–21 Lemma T9-A Umfang korrigiert (2026-11-28, Nullzeilen); Z. 83–87 allgemeine Obergrenze zurückgenommen; Z. 75–79 Hilfsbehauptung falsch; Z. 101–102 Schluss „nur zusammenhängender Punkt kann 14 übersteigen“ zurückgenommen; Z. 142–143 G(C_0) korrigiert; Z. 113–116 corank-Obstruktion durch T8 §8 gelöst.
SAT-Tabellen: Z. 51 (Ranks), Z. 79 (3¹⁶-Suche).
Verweise: Vorgänger T8 (Lemma T8-B, §8); Nachfolger T10.

## T10 — Weg 1: Shifted Partial Derivatives and the rank-method barriers
Datei: `/root/fruits/research/PNP-001/theory/T10-rank-barriers-2026-11-17.md` (46 Z.; char 0)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| T10-A / ELSW Thm 1.5 (arXiv:1609.02103) | ∃M ∀m>M ∀n>2m²+2m, alle τ, k<n: rank((ℓ^{n−m}perm_m)_{(k,n−k)[τ]}) < rank((det_n)_{(k,n−k)[τ]}) (Fälle C1–C4) | VERIFIED_KNOWN (EXTERN; Quelle gelesen) | 9–19 | — | n.a. |
| C1 | Partielle Ableitungen von det füllen den ganzen Raum Grad-(n−k) in m²+1 Variablen (Spezialisierung diag(Y,…,Y,zI)), nicht Produkt verschiedener Permanenten | Korrektur (EXTERN) | 11–13 | — | n.a. |
| Überlappung C3/C4 | n>m²/4 und C1/C2 für n>2m²+2m ⇒ n>2m²+2m genügt | Korrektur 2026-11-28 (früheres „n>m⁴“ war eigener Rechenfehler) | 18–19 | — | n.a. |
| Offene Prüfung C4 | τ<6n³/m (TeX) vs. τ<n³/(6m) (HTML); bei n³/(6m) bräuchte man n>9m², Bereich 2m²+2m<n≤9m² neu herzuleiten | OFFEN (Quellenprüfung ungeklärt) | 20 | — | n.a. |
| Scope | gilt für m>M (nicht alle m), für SPD des gepolsterten Permanenten vs. det_n; ELSW lassen offen: allgemeinere Young-Flattening könnte ω(m²) beweisen (Z. 133 der Quelle) | EXTERN | 21–24 | — | n.a. |
| Rechenzeuge | D=(ad−bc)²z²: span{∂⁴D} Dim 15 = dim Sym²(ℂ⁵); P=z⁴(ad+bc): span{∂⁴P} Dim 6 | VERIFIED-Skript (exakt) | 25–28 | — | decide |
| Tabelle m=2,3, n=3,4,5 | Γ(gepolsterter perm) ≤ Γ(det) in jedem Fall; unterhalb der Schwelle, illustriert nur | Evidenz | 26–28 | — | n.a. |
| T10-B / EGOW ITCS 2018 (arXiv:1710.09502) | quantitative No-Go für Tensor- und Waring-Rang (Rangmaße subadditiv unter Rang-1-Additionen); NICHT für jedes Rangverfahren | EXTERN; Scope-Warnung | 30–33 | — | n.a. |
| Programmkarte | nicht ausgeschlossen: allgemeine Young-Flattenings (Landsberg–Ottaviani), GCT-Multiplizitäten, Boolesche Routen (T5) | Bericht-Einordnung | 39–41 | — | n.a. |

Schranken: SPD-Barriere im gepolsterten Modell: perm_m vs det_n, n>2m²+2m, m>M, SPD ≤ O(m²).
Gegenbeispiele: keine. Korrekturen/Rücknahmen: Z. 18–19 (n>m⁴ → n>2m²+2m); Z. 11 C1-Formulierung korrigiert.
SAT-Tabellen: keine. Verweise: Vorgänger T7–T9 (Hessian/Tangenz), Nachfolger T11 („Weg 2“).

## T11 — Weg 2: GCT multiplicity obstructions (permanent vs determinant)
Datei: `/root/fruits/research/PNP-001/theory/T11-gct-multiplicity-obstructions-2026-11-17.md` (52 Z.; char 0; Ergebnis „Option 3“: präzise begrenztes offenes Problem)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Definitionen | Y_{m,n}=Abschluss GL·(ℓ^{n−m}perm_m), D_n=Abschluss GL·det_n; γ_λ=mult_λ ℂ[Y_{m,n}]_d, δ_λ=mult_λ ℂ[D_n]_d; a_λ, k_n(λ)=g(λ,(dⁿ),(dⁿ)) Orbit-Multiplizitäten | Definition (korrigiert 2026-11-28: ⟨s_λ,h_d[h_m]⟩ kann wegen |λ|=nd nicht die gepolsterte Multiplizität sein; drei obere Schranken A^amb, A^par, a_λ) | 9–11 | — | n.a. |
| Abschluss vs Orbit | ℂ[Ȳ] ↪ ℂ[O] ⇒ γ_λ ≤ a_λ und δ_λ ≤ k_n(λ) (beide OBERE Schranken) | BEWIESEN (Argument: auf dichtem O verschwindende reguläre Funktion verschwindet auf Ȳ) | 11–15 | — | schwer |
| Obstruktion | zertifizierte Multiplizitätsobstruktion ⇔ γ_λ > δ_λ; Vergleich a_λ > k_n(λ) ist KEINE Obstruktion (erste Aufzeichnung T11-B verglich zwei obere Schranken – korrigiert) | Korrektur | 14–15 | — | n.a. |
| T11-A.1 / BIP JAMS 2019 Thm 1.4 | n ≥ m²⁵, λ⊢nd: λ kommt in ℂ[Abschluss gepolsterter perm] vor ⇒ kommt in ℂ[Abschluss det_n] vor; Okkurrenzobstruktionen können perm≠det nicht beweisen | EXTERN (EXCLUDED; Exponent 25 lose) | 19–22 | — | n.a. |
| T11-A.2 | Plethysmen: Berechnen #P-hart, Positivität NP-hart (Fischer–Ikenmeyer); Kronecker: Positivität NP-hart/C_=P-hart (Ikenmeyer–Mulmuley–Walter) | EXTERN | 23–28 | — | n.a. |
| T11-A.3 | Multiplizitätsobstruktionen OFFEN; BIP schließen sie nicht aus | EXTERN/OFFEN | 29–31 | — | n.a. |
| Extra | Ikenmeyer–Panova 2017: für n > 3m⁴ kann Verschwinden des rechteckigen Kronecker-Koeffizienten keine Obstruktion liefern; Dörfler–Ikenmeyer–Panova arXiv:1901.04576: Multiplizitäts- stärker als Okkurrenzobstruktionen (anderes geometrisches Setting) | EXTERN | 33–37 | — | n.a. |
| T11-B | OBLIGATION: finde (m,n,d,λ) und zertifizierte Schranken L ≤ γ_λ, δ_λ ≤ U mit L > U für n jenseits jeder festen Polynomschranke in m; bekannte explizite Familien geben a_λ = k_n(λ) | OFFEN | 39–47 | — | n.a. |
| Fazit | keine zertifizierte Obstruktion, keine widerlegte Konstruktion; „does NOT prove anything about P vs NP“ | Bericht-Fazit | 49–52 | — | n.a. |

Schranken: BIP n ≥ m²⁵; IP n > 3m⁴ (Verschwinden); T0 nennt zusätzlich ELSW n>2m²+2m und IP n>3m⁴, EGOW (Tensor/Waring).
Gegenbeispiele: keine. Korrekturen/Rücknahmen: Z. 14–15 (zwei obere Schranken verglichen), Z. 11 (Definitionen 2026-11-28).
Verweise: Vorgänger T10; Nachfolger T0 (T11-B-Kopplung, T13), `T11P-tableau-witness-2026-11-17.md` (Inventar-Primärquelle für T011, nicht in Glob `T11-*`).

## T13 — Algebraic natural proofs: asymptotic HWV families
Datei: `/root/fruits/research/PNP-001/theory/T13-asymptotic-natural-proofs-2026-11-17.md` (58 Z.; rein asymptotisch, kein Fixinstanz-VP-Anspruch)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| T13-1 | Uniforme Familie P_{T_n}(Z)=⟨HWV(T_n), f^{⊗d(n)}⟩ auf V_n=Sym^n(W_n), W_n=(ℂ^{n²})*, N(n)=C(n²+n−1,n); GCT-Soundness-Kandidat iff P_{T_n} verschwindet auf D_n und ≠0 auf ℓ^{n−m}perm_m für unendlich viele n | Definition | 7–12 | — | n.a. |
| T13-2 BDI21 (arXiv:2002.11594) | jede GCT-Schranke durch HWVs beweisbar; Auswertung allgemeiner HWV NP-hart; effizient bei kleiner Treewidth des Tableaus + ncABP-Kodierung; border Waring rank ≤ ABP-Breite | EXTERN (verbatim) | 14–18 | — | n.a. |
| Drei Komplexitätsmaße | Konstruktion, Repräsentation (Treewidth), Auswertung an spezifischem f_n | Taxonomie | 19–25 | — | n.a. |
| Korrektur 1 | „wachsende Tableau-Treewidth ist NOTWENDIG für GCT-Obstruktion“ NICHT bewiesen | ZURÜCKGENOMMEN (owner 2026-11-17) | 28–31 | — | n.a. |
| Korrektur 2 | „perm/det haben niedrigen (border) Waring-Rang“ FALSCH: dim span{∂^k f}=C(n,k)² exakt für det_n, perm_n (n=2,3), also border Waring rank ≥ C(n,⌊n/2⌋)²=Θ(4ⁿ/n); BDI21 Prop. 6.6: ncw(f)=max_k dim ∂^k f = C(n,⌊n/2⌋)² | WIDERLEGT (Vorbehauptung); VERIFIED-Skript (n=2,3) + EXTERN-Prop | 32–33 | — | decide (n=2,3) |
| Korrektur 3 | BDI21 Thm 7.2: Laufzeit w^{ω*(τ+1)}·poly(s,d,N,|T|), zwei Parameter; GKSS/FSV-Barriere bedingt durch succinct hitting sets für VP (offen) | Korrektur | 34–37 | — | n.a. |
| T13-4 korrigiert | Trennende HWV-Gleichung existiert IFF ker E_D ⊄ ker E_Y; γ_λ>δ_λ hinreichend, nicht notwendig; δ_λ=0<γ_λ ist Okkurrenzobstruktion (BIP n≥m²⁵ ausgeschlossen); δ_λ=rank E_D, γ_λ=rank E_Y | BEWIESEN (Handargument, Definitionsfolge) | 38–46 | — | kurz |
| (3,4,4)-Beobachtung | für alle 28 vorkommenden λ gilt δ_λ(det)=p_λ (5× p=2: rank 2; 23× p=1: rank 1) ⇒ E_D injektiv, ker E_D={0}: keine trennende HWV-Gleichung dieser Form bei d ≤ 4 | VERIFIED-Skript | 48–52 | — | decide |
| Teilziel | kleinstes (n,d,λ) mit δ_λ(det)<p_λ finden und testen, ob der Kernvektor auch auf Y_{m,n} verschwindet; vollständige asymptotische Trennfamilie bleibt OFFEN | OFFEN | 54–58 | — | n.a. |

Schranken: Waring/ncABP-Breite C(n,⌊n/2⌋)²=Θ(4ⁿ/n); BIP n≥m²⁵. Gegenbeispiele: Waring-Rang-Behauptung (Korrektur 2). Korrekturen/Rücknahmen: Z. 28–37 (drei Korrekturen, owner 2026-11-17). SAT-Tabellen: keine.
Verweise: Vorgänger T11 (HWV/γ,δ), T0 (T13-Abschnitt Z. 27–40: GKSS/FSV-Äquivalenz); Nachfolger T11P, T15.

## T11P — δ_(6,6,6,4,2)(D_4) = 1 by a direct tableau highest-weight witness (Inventar-Primärquelle für T011)
Datei: `/root/fruits/research/PNP-001/theory/T11P-tableau-witness-2026-11-17.md` (161 Z.; nicht in Glob `T11-*`, wegen Inventarzuordnung aufgenommen)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Ergebnis 1 | λ=(6,6,6,4,2)⊢24, d=6, n=4: p_λ=1, δ_λ(D_4)=1, γ_λ(Y_{3,4})=1; E_D injektiv, keine Gleichung von D_4 und keine trennende Gleichung | VERIFIED-Skript (STATUS: VERIFIED; unabhängiges Review mit eigenem C-Evaluator über 298 598 400 Zuweisungen, CRT-Rekonstruktion −37673274855121317888) | 3–14 | — | schwer |
| d_min^sep(3,4) | bleibt in [6,24]; Grad-6-Front nicht vollständig (λ_1>6 und >5 Zeilen offen) | OFFEN | 14–15 | — | n.a. |
| Konstruktion | BIMH arXiv:2110.06608 §4 Formel (†), isobares SSYT, 5!²4!²3!²=298 598 400 Terme; Tensornetz-Kontraktion mit zusammengelegten Zuständen (3 320 118 Übergänge, Peak 26 864) | VERIFIED-Skript | 17–39 | — | n.a. |
| Validierung 1–8 | Paper-Beispiel c=d=2; Kontraktion = Literalsumme (C, mod 2147483647); generisches Quartik P=−4064950608≠0; Torusgewicht; Hebeoperatoren R_kP_T=0 exakt (73 100 Monome, Gewichtsraum 76 288); Veronese P(ℓ⁴)=0; Negativkontrolle (4,4,4,4,4), d=5 liefert 0 auf ℓ·perm_3-Schnitten k=0,1 | VERIFIED-Skript | 41–58 | — | n.a. |
| Zeugen | f_k=det X_k(y); P(24F_{f_k}): k=0 −37673274855121317888, k=1 25236302950396446720, k=2 38385066924993159168, k=3 −653825577592413198336; ℓ·perm_3-Schnitte alle ≠0 | VERIFIED-Skript | 60–73 | — | decide (mod p) |
| p_λ | p_(6,6,6,4,2)=1, p_(6,6,4,4,4)=1 (Weyl-Alternierungssumme, N(λ)=76 288 / 133 366) | VERIFIED-Skript | 75–78 | — | decide |
| Regression T11-J/L | fünf p=2-Partitionen bei Grad 4: (12,4),(10,6),(10,4,2),(8,6,2),(8,4,4) mit 15,16,27,24,15 SSYT: Rang 2 generisch, auf det_4 und ℓ·perm_3-Schnitten (γ=δ=p=2); Notiz 2026-11-28: A^amb=2, A^par=7,6,4,4,4; „g-deficit interpretation withdrawn“ | VERIFIED-Skript; Interpretation ZURÜCKGENOMMEN | 89–97 | — | n.a. |
| Zertifikat 2 | λ=(6,6,4,4,4): p_λ=1, δ_λ(D_4)=1, γ_λ(Y_{3,4})=1; 50 SSYT; Literalsumme 829 440 000 Terme; det_4 k=0: −1367122445633475772416 | VERIFIED-Skript (zweites unabhängiges Review ohne Fehler) | 99–152 | — | schwer |
| Twin-colour-Lemma | zwei Symbole in denselben Spalten: Vertauschen der Teilmultimengen multipliziert Summe mit (−1)^r; Korollar: bei ungeradem Formgrad c Polynom ≡ 0 | BEWIESEN (Handbeweis; Review prüfte Beweis; 13 Tableaus, 150 Spaltensysteme, Mutationstests) | 134–139, 103–104 | — | kurz |
| Vergleich | beide Partitionen nur gerade Teile, Tableaus spaltenverdoppelt; beide HWV auf det_4 UND ℓ·perm_3 ≠ 0; Beobachtungen, keine Sätze | Beobachtung | 155–161 | — | n.a. |
| Nicht getan | keine Aussage über andere Grad-6-Partitionen; Original-Julia-Code nicht ausgeführt | Bericht | 80–87 | — | n.a. |

Schranken: d_min^sep(3,4) ∈ [6,24]; Rechenaufwand 298 598 400 bzw. 829 440 000 Terme (Literalsumme).
Gegenbeispiele: keine (beide Kandidaten trennen nicht). Korrekturen: Z. 95 Notiz 2026-11-28 (g-Defizit-Interpretation zurückgenommen). Verweise: Vorgänger T11, T13; Nachfolger T15/T16 (T11-N, T11-J/L/O/P werden hier referenziert; Quelle dort nicht in diesem Block).

## T15 — First audit of the cubic border bound and of what limits it
Datei: `/root/fruits/research/PNP-001/theory/T15-cubic-bound-audit-2026-11-17.md` (104 Z.; „first pass“; Abschnitte 3–7 des Preprints NICHT auditiert, Lean nicht kompiliert; Ledger nur Eintrag 215 EXTERNAL_UNAUDITED_BENCHMARK)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Beweiskette (OpenAI) | Prop. 2.2 (Grenzwerte affiner Determinanten = gepolstertes Orbit-Abschluss-Modell); Thm 2.3: glatte Form Grad r in d Variablen ⇒ border dc ≥ (r−1)(d−1)/(4e); Prop. 8.3: μ ≤ K(n,h)=[H^{h+1}U^{n−1}V^{n−1}](H+U)^n(H+V)^{n−1}(U+V)^h ≤ 2^h C(2n−1,h+1); Prop. 7.3: k ≥ 128, r ≥ k/4+1, d ≥ k²/200+1, m ≥ 11k−2q; Ergebnis border dc(per_m) ≥ m³/(5 529 600 e), m ≥ 1408 | EXTERN (gelesen, nicht auditiert) | 8–19 | — | n.a. |
| §2 Check K(n,h) | K(n,h)=Σ_{a+b=h+1} C(n,a)C(n−1,b)C(h,b); = Entwicklung für n ≤ 5; K ≤ 2^h C(2n−1,h+1); K=0 genau für h+1>2n−1 (n ≤ 7) | VERIFIED-Skript (`checks/t15/polar_count.py`) | 22–23 | — | decide |
| §2 Polargrade | det_3=0 in P⁸: μ_h=3,6,12,12,6,0,0,0 vs K(3,h)=3,9,16,15,6,0,0,0 (Gleichheit bei h=4 und Schwelle); per_3=0: μ_h=3,6,12,24,48,48,30,6 vs K(4,h)=4,18,52,95,108,70,20,0 schließt n=4 aus; K(5,h) schließt nichts aus ⇒ border dc(per_3) ≥ 5 | VERIFIED-Skript (Macaulay2, Z/32003, probabilistisch) | 24–31 | — | n.a. |
| §2 Scope | det_3, per_3 singulär: testen Prop. 8.3, nicht die Glattheitsannahme von Thm 2.3; glatter 4-Variablen-Schnitt von det_3: Polargrade 3,6,12 = r(r−1)^h | VERIFIED-Skript (`interface.m2`) | 33–39 | — | n.a. |
| §3 | Nur Nichtverschwinden von K(n,h) liefert n ≥ m²/2 (Mignon–Ressayre/LMR = Verschwindungsschwelle); kubische Schranke nutzt die Größe des Polargrades | BEWIESEN (Beobachtung) | 41–44 | — | n.a. |
| B1 | Hartes Bézout-Cap: affine Restriktion von per_m: ≤ m(m−1)^h isolierte einfache Nullstellen, h ≤ m²−2; Tabelle cap: m=3..12: 5,10,17,28,43,61,85,113,148,189; cap/m³≈0.11 bei m=12; Exponent kann nicht über 3 | BEWIESEN (elementar, „proved here“) | 47–59 | — | schwer |
| B2 | Cap nicht erreicht: per_3 oberster Polargrad 6, nicht 384; codim Sing(per_m) ≤ 2m ⇒ glatte Schnitte O(m) Variablen | Beobachtung/VERIFIED-Skript | 60–62 | — | n.a. |
| B3 | keine Reserve auf Determinanten-Seite (Gleichheit für det_3) | VERIFIED-Skript | 63 | — | n.a. |
| H1 | Zweite-Ordnung-Bedingungen (Hesse-Minoren) erreichen Bézout-Zahl d(d−1)^{N−3}·w(d−2) mit reduzierten Punkten auf Fermat-Form für (N,d,w)=(4,3,2),(4,4,2),(5,3,2),(5,3,3); Fermat-dc=O(dN) ⇒ H1 KEINE Route über kubisch | VERIFIED-Skript (`fermat_filter.m2`, vier Parameterfälle; kein allgemeiner Beweis) | 65–75 | — | n.a. |
| H2, H3 | polargradäquivalente Invarianten (Chern–Mather/CSM) erben B1; Konstantenverbesserung nur Kalibrierung | Hypothese (nichts verifiziert) | 76–79 | — | n.a. |
| §6 arXiv:2606.15970 | Decke: ≤ 3K·dN, K=max(48,7C_ν) für ℤ-Linearkombinationen von Profilzahlen über corank-one-Kernsysteme; nicht abgedeckt corank ≥ 2 (Rem. 7.8), eine Konstante bedingt (Rem. 6.9); außerhalb: Hilbertfunktion/Regularität der dualen Varietät (Rem. 7.14); Fermat-Form maximaler Polargrad d(d−1)^{N−2}, dc=O(dN) (Rem. 7.13) | EXTERN (gelesen) | 81–89 | — | n.a. |
| §7 Easy-maximiser-Filter | Invariante trägt nur über O(dN) hinaus, wenn sie nicht (fast) maximal auf Formen kleiner dc ist (Fermat, Potenzsummen, Produkte linearer Formen); Rangmaße bestehen, sind aber durch ELSW (T10) quadratisch gedeckelt | Arbeitskriterium (abgeleitet) | 91–96 | — | n.a. |
| §8 | Abschnitte 3–7 des Preprints auditieren; per_4 Polargrade und größter glatter Schnitt (k=3,q=0: bis 6 Variablen) begonnen, nicht beendet | OFFEN | 98–104 | — | n.a. |

Schranken: dc̄(per_m) ≥ m³/(5 529 600 e) (m ≥ 1408, extern); Cap auf Polargrad-Methode: m(m−1)^h, h ≤ m²−2, Cubic-Exponent; Grenet-Zeile der Tabelle (7,15,31,63,127,255,511,1023,2047,4095) = 2^m−1.
Gegenbeispiele: keine zur Methode; per_3: n=4 ausgeschlossen. Korrekturen: keine. SAT-Tabellen: Z. 52–55 (Cap-Tabelle).
Verweise: Vorgänger T0 (Baseline-Update), T7 §1a, T10 (ELSW); Nachfolger T16.

## T16 — Dual-variety invariants and determinant degenerations: a rigorous link, and why it stops at m²/2
Datei: `/root/fruits/research/PNP-001/theory/T16-dual-variety-hilbert-cap-2026-11-17.md` (60 Z.; STATUS REVIEWED, Review 2026-11-17: Lemma D ohne Fehler, Thm C Algebra korrekt, Überschrift um eins korrigiert; kein Gegenbeispiel in 5 Fällen)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Lemma D | f_0 ∈ D_n, h irreduzibler Faktor Vielfachheit 1 (f_0=h·u): für alle t gilt dim I(V^∨)_t ≥ dim I(Seg)_t, d.h. H_{V^∨}(t) ≤ C(n−1+t,t)² | BEWIESEN (Handbeweis; Review: kein Fehler) | 16–27 | — | schwer |
| Anwendung | f_0=z^{n−m}per_m: H_{V(per_m)^∨}(t) > C(n−1+t,t)² ⇒ border dc(per_m) > n | BEWIESEN (aus Lemma D) | 32–35 | — | n.a. |
| Theorem C | für n ≥ (m²+1)/2 gilt H_{V^∨}(t) ≤ C(n−1+t,t)² für alle t und jede Untervarietät V^∨ ⊂ P^{m²−1}; bestes zertifizierbares border dc(per_m) ≥ ⌊m²/2⌋+1 (gleich LMR für ungerade m, +1 für gerade m) | BEWIESEN (Handbeweis, Algebra von Review bestätigt); VERIFIED-Skript (exakte Rationale a ∈ [0,200) in Schritten 1/2, t<60, `dual_hilbert_cap.py`) | 37–47 | — | kurz (Ungleichung (a/2+i)²−i(a+i)=a²/4≥0) |
| Korrektur Thm C | früherer Wortlaut „kann nie (m²+1)/2 zertifizieren“ falsch; für ungerade m ja, z.B. m=3, n=4: dim V(per_3)^dual=7>6 ⇒ border dc(per_3) ≥ 5 | Korrektur | 38–41 | — | decide |
| §4 Regularität | kein nutzbarer Zusammenhang (Castelnuovo–Mumford nicht monoton unter Inklusion; keine Schranke für reg V(f)^∨, f∈D_n) | OFFEN („UNRESOLVED OBSTRUCTION“) | 49–54 | — | n.a. |
| Konsequenz | Lücke „scheme-theoretic invariants of the dual“ (Rem. 7.14 aus 2606.15970) für Hilbertfunktion auf quadratischem Niveau geschlossen; übrig: Orbitabschluss-Inklusion für Ideale (GCT-artig) | Bericht-Fazit | 56–60 | — | n.a. |

Schranken: border dc(per_m) ≥ ⌊m²/2⌋+1 als Höchstes dieser Obstruktion; Lemma D nur für Multiplizität-1-Komponenten. Gegenbeispiele: keine. Korrekturen: Z. 38–41. Verweise: Vorgänger T15, T10; Nachfolger T17/T18.

## T17 — Audit of Proposition 7.3 of the cubic-bound preprint
Datei: `/root/fruits/research/PNP-001/theory/T17-prop73-audit-2026-11-17.md` (43 Z.; „no error found“; Lean NICHT kompiliert; nicht im Ledger)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Prop. 7.3 (OpenAI) | k ≥ 128, q=⌊(k−1)/3⌋, r=k−2q, d=⌊k²/100⌋: ∃ G Grad r in d Variablen, glatt, G=per_m∘Φ_m für m ≥ 11k−2q; r−1≥k/4, d−1≥k²/200 | EXTERN (Audit: kein Fehler gefunden) | 3–8 | — | n.a. |
| Prop 3.1 | per_m(A(X))=a0·G_D(X), a0=(−2)^{2k}((k−q)!)⁴, m=11k−2q | VERIFIED-Skript (`checks/t17/prop31.py`; (k,q)=(1,0) m=11, (2,0) 22, (2,1) 20, (3,1) 31; Ryser mod 2^61−1) | 13 | — | decide |
| Lemma 4.1/4.2, Prop 4.3, 5.2 | C_X reduziert, π endlich flach vom Grad k; Formen Grad k−1 auf Z; grad G_D(X)=0 ⇒ length Z ≥ T=C(q+2,2); length Z ≤ δ(C_X) | OK (gelesen) + VERIFIED-Skript (M2 über GF(2⁸), k=4: dim I(Z)_3=4, length Z=6≥3, δ=6) | 14–17 | — | schwer |
| Prop 6.1 | codim{grad G_D=0} ≥ T−k über F̄_2 (Christ–He–Tyomkin 2005.04134, Tyomkin 1103.3180) | OK (unabhängiger Audit); nicht testbar bei kleinem k (nichtleer nur k ≥ 13) | 18 | — | n.a. |
| Lemma 7.1, Prop 7.2, 7.3 | char 2 → char 0; allgemeiner d-dim. Schnitt glatt wenn d−1<codim; k=128: q=42, r=44, T=946, T−k=818 ≥ d=163; Bedingungen für 128 ≤ k ≤ 200 000 geprüft | OK (Audit); VERIFIED-Skript (Parameter) | 19–21 | — | decide |
| Befund 2 | Lean beweist schwächere effektive Schranke ⌊C(q+2,2)/18⌋ ~ k²/324 (`critical_dimension_effective`, `spectral_effective_bound`: 18n+T ≤ 9(k+1)(k+2)), erreicht dieselbe Konstante m³/(5 470 524 e) ≥ m³/(5 529 600 e); Thm 1.1 braucht die Severi-Sätze nicht | EXTERN (Lean-Entwicklung nicht von uns kompiliert) | 26–30 | — | n.a. |
| Befund 4 | k=4: Gradientenort Dim 2 in 16 Variablen (Codim 14); k=5 nach 30 min nicht beendet | VERIFIED-Skript (Teil) | 33–35 | — | n.a. |
| Konsequenz | Thm 1.1 (border dc(per_m) ≥ m³/(5 529 600 e), m ≥ 1408) hält im Geprüften; Baseline kubisch; offen: Lean-Build, Sektion 8 | BEDINGT (auf Geprüftes beschränkt) | 37–38 | — | n.a. |
| Owner-Entscheid nötig | Lean-Kompilation (5–10 GB, Remote-Installer) von Berechtigungssystem blockiert | OFFEN | 40–43 | — | n.a. |

Schranken: m ≥ 11k−2q, k ≥ 128; r−1 ≥ k/4, d−1 ≥ k²/200. Gegenbeispiele: keine. Korrekturen: keine. Verweise: Vorgänger T15; Nachfolger T18.

## T18 — Which invariants could go past the cubic order? A three-property filter
Datei: `/root/fruits/research/PNP-001/theory/T18-invariant-filter-map-2026-11-17.md` (37 Z.; „working map“; nichts Neues als untere Schranke)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Lemma (monotone-invariant cap) | I Invariante, B nichtfallend mit I(g) ≤ B(n) wenn border dc(g) ≤ n: Argument „I(f)>B(n) ⇒ border dc(f)>n“ zertifiziert höchstens n*=max{n: B(n)<I(f)}, n* < min{border dc(g): I(g) ≥ I(f)} | BEWIESEN (Handbeweis, elementar) | 6–11 | — | kurz |
| Folge | Form mit dc O(m³) (Fermat x_1^m+…+x_{m²}^m, Formelgröße O(m³)) und I ≥ I(per_m) ⇒ Cap O(m³) | BEWIESEN (aus Lemma) | 11–12 | — | n.a. |
| (F_θ) Quantifizierung 2026-11-28 | B(n)=C·n^c: n* < D·θ^{−1/c} | BEWIESEN (aus B(n*)<I(per_m) ≤ I(g)/θ ≤ B(D)/θ) | 18 | — | kurz |
| Tabelle P/M/F | Polargrade/CM/CSM: P ja, M ja, F NEIN (Fermat), capped O(m³); zweite Ordnung: F UNPROVED (nur 4 Testfälle); Dual-Hilbertfunktion: capped (m²+1)/2 (Review pending); Regularität: unbekannt; Hessian/Dualdimension: m²/2; SPD: capped O(m²) (ELSW); Iterierte Koszul, ungepolstert: No-Go (Gesmundo–Landsberg); allgemeine Young/Koszul, gepolstert: OFFEN; Singulärort: nur exaktes dc; GCT: keine Separator bis Grad 6 bei (3,4) | Bericht-Einordnung (EXTERN + T10/T15/T16/T17) | 20–31 | — | n.a. |
| Konsequenz | jede Familie scheitert an P, M oder F oder ist nicht numerisch; einzige nicht klassifizierte numerische Familie: Young/Koszul-Flattenings gepolstert | Bericht-Fazit | 33–37 | — | n.a. |

Korrekturen: T15 H1-Zeile 2026-11-28 korrigiert („no asymptotic exclusion established“, Z. 23); Z. 18 Quantifizierung. Gegenbeispiele: keine. Verweise: Vorgänger T10, T15–T17; Nachfolger T19.

## T19 — Koszul flattenings in the padded model: reduction, a cubic cap for partial derivatives, and a failed cap
Datei: `/root/fruits/research/PNP-001/theory/T19-koszul-flattenings-padding-2026-11-17.md` (50 Z.; STATUS PAUSED 2026-11-17 durch Hypothesis Gate; kein Review)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Lemma K | f nur in Variablen von E (dim e), z.B. f=z^{n−m}g: rank KF_{p,a}(f)=Σ_q C(N−e,p−q)·rank KF^E_{q,a}(f) | BEWIESEN (Handbeweis); VERIFIED-Skript (30 Fälle N=6,e=4,n=5; `checks/t19/check_decomp.py`) | 14–20 | — | schwer |
| Proposition R | P_a(z^{n−m}ψ)=⊕_j z^{n−m−a+j}P_j(ψ), dim P_a=Σ_j dim P_j(ψ); Reznick-Formen φ_m haben maximales dim P_j ⇒ dim P_a(z^{n−m}φ_m) ≥ dim P_a(z^{n−m}per_m); dc(φ_m)=O(m³) ⇒ dimensionsbasierte Argumente zertifizieren höchstens O(m³) | BEWIESEN (verwendet Reznicks Satz nach Gesmundo–Landsberg); Scope-Korrektur 2026-11-28: nur koordinatenweise monotone Invarianten, nicht relationale (z.B. Koszul-Rang) | 23–35 | — | schwer |
| §3 FALSIFIZIERTE Route | m=3, e=10, n=4, a=1, q=3: r_q(z·per_3)=1155=r_q(z·generische Kubik) > r_q(z·φ_3)=1120 ⇒ φ_m deckelt Koszul-Flattenings NICHT | WIDERLEGT (Route) + VERIFIED-Skript (`compare_m3.py`, partielle Ausgabe) | 37–41 | — | decide |
| §4 Daten | 66 Slots (n=4 komplett, n=5 a≤1 partiell, n=6 komplett, n=7 a≤1 partiell): r_q(z^{n−3}det_3) ≥ r_q(z^{n−3}per_3) überall, Gleichheit außer n=6,a=4,q=4 (per 2194 < det 2210); φ_3 und Summen aus 2–3 Produkten fallen in vielen Slots unter per_3 | VERIFIED-Skript (partiell, bei Pause abgebrochen); „no conclusion drawn“ | 43–50 | — | n.a. |

Schranken: dim-basierte Argumente: ≤ dc(φ_m)=O(m³). Gegenbeispiele: m=3 Koszul 1155 vs 1120. Korrekturen: Z. 28–35 (Scope 2026-11-28). Offen: Gesmundo–Landsberg Question 6.7 (Z. 41). Verweise: Vorgänger T18; Pausiert; Nachfolger T20.

## T20 — Degeneration stability of dual and conormal data (main question, flank 1/2)
Datei: `/root/fruits/research/PNP-001/theory/T20-degeneration-stability-2026-11-17.md` (82 Z.; STATUS REVIEWED 2026-11-17: §1–§3 kein Fehler nach Korrekturen; Begründung in §4 war falsch und ersetzt)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Hypothesis Gate | H1 (Dual-Daten, Hilbert/Syzygien/Regularität) REFUTED (kein Hebel: keine containment-abgeleitete Invariante schließt n ≥ (m²+1)/2 aus; best ⌊m²/2⌋+1); H2 (Konormal-Daten) PROCEED nur analytisch, offene Obligation O1 | WIDERLEGT (H1) / OFFEN (H2) | 11–17 | — | n.a. |
| Theorem C′ | in(I(Seg)) squarefree Stanley–Reisner-Ideal der Staircase-Triangulierung, V(in I)=Vereinigung von C(2n−2,n−1) Koordinatenlinearräumen der Dimension 2n−2 (Flat Limit von t^{−w}·Seg); jede Untervarietät Y mit span-Dim ≤ 2n−2 liegt in g·V(in I); Dual von V(per_m) liegt für n ≥ (m²+1)/2 in einem Flat Limit von GL-Translaten von Seg | BEWIESEN (Handbeweis; Review ohne Fehler); VERIFIED-Skript n=2,3,4 (`segre_groebner.m2`: squarefree, 2/6/20 Komponenten, Dim 2n−2, Hilbertpolynom erhalten) | 19–35 | — | schwer |
| Syzygien-Beobachtung | n=3: zusätzliche β_{2,4}=1, β_{3,5}=2, β_{4,5}=2, gleiche Regularität 2 | VERIFIED-Skript | 32–33 | — | decide |
| Lemma D″ | Con(V) ist irreduzible Komponente (Dim N−2) des Flat Limit L der Con(g_s·det_n); Polargrade δ_i(V) ≤ δ_i(det_n) slotweise; H_{Con(V)}(a,b) ≤ H_{Con(det_n)}(a,b) | BEWIESEN (Handbeweis, Review) | 37–47 | — | schwer |
| Proposition Q | klassenweise notwendige Bedingung ⇔ δ(V) ≤ δ(det_n) slotweise; Zyklenebene enthält nichts über Polargrad-Dominanz hinaus (cap O(m³), T15) | BEWIESEN (Handbeweis); Realisierbarkeit als Limes nicht behauptet | 49–58 | — | schwer |
| Obligation O1 | Invariante I einer Komponente C eines Flat Limits von GL_N-Translaten von Con(det_n) mit (i) I(C) ≤ B(n), nicht durch [C] bestimmt, (ii) I(Con(Kegel über V(per_m))) > B(n) für n=ω(m³), (iii) nicht fast maximal bei Formen kleiner dc | OFFEN | 60–73 | — | n.a. |
| Korrektur §4 | frühere Begründung „Permanent-Kegel nicht torus-invariant“ falsch: per(D1 X D2)=det D1 det D2 per X (geprüft m=3) | Korrektur | 68–69 | — | decide |
| §5 Boson/Fermion | Eigenschaft fermionischer Interferenz, erhalten unter Projektionen und Limits, verletzt durch per_m: Border-Gültigkeit BLOCKED (GCT wieder); Schmidt-Rang beider Zustände für k|n−k-Schnitt = C(n,k) | BLOCKED (Entscheidung); Schmidt-Rang: owner-Rechnung | 75–82 | — | decide |

Schranken: Cap n ≥ (m²+1)/2 (Dual-Containment). Gegenbeispiele: keine. Korrekturen: Z. 68–69. Verweise: Vorgänger T16, T15, T18; T21 Target-Map.

## T21 — What would each line prove? Target map and gate for Williams' algorithmic method
Datei: `/root/fruits/research/PNP-001/theory/T21-target-map-and-algorithmic-method-gate-2026-11-17.md` (31 Z.; „literature-based classification; no new theorem“)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Target-Map | Haupt-Frage (border dc(per_m)): kein bekannter Schluss auf P≠NP (Bürgisser nur andersherum, GRH); Williams (NEXP/NQP ⊄ C): nein, Aussage für NEXP/NQP, nicht NP; Range avoidance (Chen–Hirahara–Ren, Z. Li STOC 2024; S_2E braucht Schaltkreisgröße 2^n/n): nein, relativiert; Magnifikation: JA (NP ⊄ P/poly ⇒ P≠NP), aber lokal blockiert | EXTERN-Klassifikation | 7–14 | — | n.a. |
| Gate Williams | Entscheidung: KEIN direkter Hebel für P≠NP; nur kombiniert mit Magnifikation (T12), Rückkehr zu T12 | Entscheidung | 17–24 | — | n.a. |
| Konsequenz | Hauptfrage bleibt aktiv, als „algebraic analogue“, nie als Schritt zu P≠NP | Bericht-Fazit | 26–31 | — | n.a. |

Schranken/Gegenbeispiele/Korrekturen: keine. Verweise: Vorgänger T20, T12 (T0); Nachfolger T22/T23.

## T22 — One-way functions via meta-complexity: bounded primary-source check
Datei: `/root/fruits/research/PNP-001/theory/T22-owf-meta-complexity-check-2026-11-17.md` (58 Z.; Literaturprüfung, kein Ledger-Eintrag)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Liu–Pass FOCS 2020 Thm 1.1 (arXiv 2009.11514) | ∃ t(n) ≥ (1+ε)n, p: jeder uniforme PPT-Algorithmus (zweiseitig) scheitert bei K^t(x) auf ≥ 1/p(n)-Anteil der x; ⇔ OWF existieren; keine der beiden Seiten bewiesen | EXTERN (OFFEN) | 6–9 | — | n.a. |
| Sicherheitsnotion (owner-Korrektur) | OWF gegen uniforme PPT ⇒ NP ⊄ BPP ⇒ P≠NP; NP ⊄ P/poly braucht Sicherheit gegen nichtuniforme Schaltkreise | Korrektur | 10–11 | — | n.a. |
| Stärke | impliziert P≠NP; Umkehrung unbekannt (Heuristica/Pessiland nicht ausgeschlossen); Ziel soweit bekannt STRIKT stärker | Bericht-Einordnung | 12–13 | — | n.a. |
| Verfeinerungen | Liu–Pass CCC 2022; Hirahara STOC 2023; Liu–Pass ITCS 2026 (OWF ⇔ boundary-MINrK^poly ∉ ioBPP, plain K^t nur unter E ⊄ ioSIZE[2^{εn}]); Goldberg et al. arXiv:2610.19162; Couteau–Melissaris–Sajith arXiv:2611.04680 (konditional, fine-grained, kein kryptographisches OWF) | EXTERN (gelesen) | 15–26 | — | n.a. |
| Hindernisse | alle P≠NP-Barrieren; Natural Proofs (Scope korrigiert); Relativierung (Impagliazzo CCC 2011, Wee TCC 2006: Snippets, nicht gelesen); Grenzen NP-Härte von MCSP/K^t | EXTERN | 28–36 | — | n.a. |
| Stärkste unbedingte Teilresultate | Hirahara FOCS 2022 (partial MCSP randomisiert NP-hart); FOCS 2018; Huang–Ilango–Ren STOC 2023 (Snippet); Golovnev et al. 2019 (Snippet) | EXTERN | 38–42 | — | n.a. |
| Vergleich algebraisch vs Meta-Komplexität | Entscheidung: kein neuer Auftrag (owner) | Entscheidung | 44–51 | — | n.a. |

Schranken: keine neuen. Gegenbeispiele/Korrekturen: Z. 10–11, 30–33 (owner). Verweise: Vorgänger T21, T3 §10 (P1); Nachfolger T23.

## T23 — Main obligation: does the claimed ETH refutation transfer to circuit lower bounds?
Datei: `/root/fruits/research/PNP-001/theory/T23-eth-refutation-to-circuit-lower-bounds-2026-11-17.md` (58 Z.; konditional auf externe ETH-Behauptungen; §3 PI-eigene Herleitung ungeprüft)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 externe Eingabe | OpenAI lean/docs/378.md: deterministisches Zählen erfüllender Belegungen eines k-CNF in (L+1)^{O_k(1)}·2^{O_k(n(log log n)²/√log n)} (formalisiert); Manuskript 25.10.2026: 2^{O_k(n log log n/√log n)}, 2^{O_{k,D}(n/√log n)} für ≤ D·n Klauseln; Anthropic formal-math/eth: #3-SAT in 2^{O(n log log n/√log n)}, `ETHIsFalse`, `MainTheorem` | EXTERN, unreviewed; nicht von FruitStack reproduziert | 7–15 | — | n.a. |
| §2 Jahanjou–Miles–Viola ICALP 2015 Cor. 2/3 | SAT linearer Schaltkreise in 2^n/n^{ω(1)} ⇒ ∃ f ∈ E^NP ohne Schaltkreise der Klasse; ETH falsch ⇒ (1); „5n-Schranke für E^NP nicht bekannt“ | EXTERN (gelesen) | 19–26 | — | n.a. |
| Konsequenz | bedingt auf §1: 3SAT in 2^{εn} ∀ε ⇒ ∃ f ∈ E^NP ohne Schaltkreise der Größe c·n ∀c; SETH falsch | BEDINGT | 28–31 | — | n.a. |
| Korrektur (owner) | Folge NICHT neu: OpenAI Cor. 1.4 (paper.txt l.122–128): ∃ L ∈ E^NP, c>0: C_L(n) > c·n·√log n i.o. | Korrektur | 32–34 | — | n.a. |
| §3 Verfeinerung | E^NP ⊄ SIZE(δ·n·√log n/(log log n)²), mit klausellinearem Manuskript-Bound E^NP ⊄ SIZE(δ·n·√log n) | BEDINGT; PI-Herleitung, ungeprüft; SUPERSEDED (identisch zu OpenAI Cor. 1.4, i.o.) | 36–44 | — | n.a. |
| §4 Bruchstellen | Poly-Größe: Tseitin n+s Variablen, 2^{o(n+s)} spart nichts; Circuit-SAT poly-Größe in 2^n/n^{ω(1)} folgt NICHT; Log-Tiefe linear (n^α-SAT) nicht erhalten; NE/NEXP braucht lineares IKW (offen); kein P vs NP | OFFEN | 46–51 | — | n.a. |
| §5 Gate | beantwortet bei linear/leicht superlinear; blockiert jenseits n·√log n | Entscheidung | 53–58 | — | n.a. |

Schranken: E^NP ⊄ SIZE(δ·n·√log n) (konditional, i.o.); beste unbedingte Schranken c·n mit c knapp über 3 (JMV „between 3n and 5n“, nicht neu geprüft). Gegenbeispiele: keine. Korrekturen: Z. 32–36. Verweise: Vorgänger T22; Nachfolger T24.

## T24 — Which compressions of circuits into fixed-width CNF can exist at all?
Datei: `/root/fruits/research/PNP-001/theory/T24-compression-map-circuits-to-fixed-width-cnf-2026-11-17.md` (47 Z.; elementare Lemmata + Literatur, nicht reviewt, nicht im Ledger)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Ziel | ∀k exaktes #SAT/SAT für n-Eingabe-Schaltkreise der Größe n^k in 2^n/n^{ω(1)} (Hypothese des Williams-NEXP⊄P/poly-Satzes; offen, folgt nicht aus den Okt-2026-Papieren) | OFFEN | 8–9 | — | n.a. |
| K1 | existenzielle Kodierung durch w-CNF auf N ≥ n Variablen: höchstens (2N+1)^w Klauseln ⇒ ≤ 2^{(2N+1)^w} kodierbare Funktionen; jedes Größe-n^k-Schaltkreis hat Kodierung nur wenn (2N+1)^w ≥ n^{k−1}/c, d.h. N ≥ Ω(n^{(k−1)/w}); N=n·polylog erzwingt w ≥ k−1 (bis auf Logfaktoren) | BEWIESEN (Zählargument, owner, verallgemeinert; nicht reviewt) | 13–23 | — | kurz |
| K2 | Dell–van Melkebeek STOC 2010: Erfüllbarkeit von n-Variablen d-CNF mit Protokollkosten O(n^{d−ε}) ⇒ coNP ⊆ NP/poly; poly-Zeit-satisfiability-erhaltende Reduktion auf w-CNF mit N=n·polylog braucht w ≥ k, außer coNP ⊆ NP/poly | BEDINGT (EXTERN, nur Abstract-Ebene) | 25–30 | — | n.a. |
| Positive Kodierungen | Tseitin (w=3, N=n+s, parsimonious); lineare Series-Parallel-Schaltkreise (Valiant/Calabro, JMV): N=n+n/d; lineare Log-Tiefe: Breite n^ε; OpenAI Cor. 1.4 ersetzt T23 §3 | EXTERN | 32–37 | — | n.a. |
| Schluss | für jedes feste k nötig: Kodierung in w-CNF mit w ≥ k−1 (K1)/w ≥ k (K2), N ≤ n√log n/(C_w(log log n)²), im Zeitbudget; nichts schließt es aus; Konstante C_w muss kontrolliert werden | OFFEN | 39–47 | — | n.a. |

Schranken: N ≥ Ω(n^{(k−1)/w}); Algorithmus schlägt 2^n nur für N ≤ n√log n/(C_w(log log n)²). Gegenbeispiele/Korrekturen: owner-Korrekturen Z. 46–47 (Kontraktionsbreite statt lokaler Bonddimension; deg Z(t) ≤ Σ deg T_v). Verweise: Vorgänger T23; Nachfolger T25.

## T25 — 4-SAT: axis SWAP, rank-2 clause factorisation and contraction width — analytic comparison
Datei: `/root/fruits/research/PNP-001/theory/T25-4sat-clause-factorisation-contraction-2026-11-17.md` (60 Z.; analytisch, keine Berechnung)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | OR-Klausel auf k Literalen: T=1^{⊗k}−u_1⊗…⊗u_k hat CP-Rang exakt 2 (k ≥ 2); SWAP ändert keinen Rang; COPY-Tensor δ auf d Beinen hat CP-Rang 2 | BEWIESEN (Standardfakten) | 8–13 | — | kurz |
| §2 Kontraktion | direkt 2^{Θ(tw primal)}·poly (Markov–Shi); rank-2-Faktorisierung 2^{Θ(tw_inc)}; tw_inc ≤ tw_primal+1, tw_primal ≤ k(tw_inc+1)−1; für 4-SAT Exponentgewinn höchstens Faktor ≈ 4 | EXTERN (Kolaitis–Vardi, Szeider) | 15–19 | — | n.a. |
| Korrektur 2026-11-28 drei Graphen | tw_primal, tw_inc, Liniengraph L(G) (Markov–Shi) unterschieden; Zahlenaussagen „2^{Θ(tw)}“ sind Obergrenzen, untere nur generisch, nicht für COPY/Klausel-Tensoren | Korrektur | 21–30 | — | n.a. |
| Gegenbeispielfamilie | F_m=⋀_{i≤m}(x∨a_i∨b_i∨c_i): Inzidenzgraph Baum (tw 1), tw_primal=3, tw(L(G)) ≥ m−1; #F_m = 8^m + 7^m (x=1: 8^m; x=0: 7^m) | BEWIESEN (exakte Zählung) | 25–27 | — | decide (kleine m) |
| Korrektur Random 4-CNF | „Inzidenzgraph ist Expander w.h.p.“ FALSCH (≈ n·e^{−4α} isolierte Variablen); unter Riesenkomponenten-Schwelle α_c=1/12 [R] tw=O(log n); darüber Aussage nur für den 2-Kern; „2^{Θ(n)} für jede Kontraktionsordnung bei konstanter Dichte“ NICHT etabliert | Korrektur / OFFEN | 31–37 | — | n.a. |
| §3 OpenAI §2.1–2.2 | Φ_e=1−Π(1−L_{e,v}(X_v)); nach Sparsifikation/Variablenkopie Vorkommen ≤ 3 ⇒ Gesamtgrad ≤ 3n; Interpolation; Gewinn ist niedriger Gesamtgrad, nicht Kontraktionsbreite | EXTERN (gelesen) | 39–45 | — | n.a. |
| §4 | Hohes Fan-out kein Hindernis; Hindernis: N=n+s Variablen; Übertragung = T24-Kodierungsfrage | Bericht-Analyse | 47–54 | — | n.a. |
| Gate | SWAP/2+2-Faktorisierung: KEIN asymptotischer Hebel (Konstante ≤ k); lebende Frage T24 | Entscheidung | 56–60 | — | n.a. |

Schranken: tw_primal ≤ k(tw_inc+1)−1; α_c = 1/12 (4-uniform, [R] nicht neu gelesen). Gegenbeispiele: F_m. Korrekturen: Z. 21–37 (beide 2026-11-28). SAT-/Zählgesetz: #F_m = 8^m+7^m. Verweise: Vorgänger T24; Nachfolger T26.

## T26 — One hardness-magnification theorem worked to its blocking step
Datei: `/root/fruits/research/PNP-001/theory/T26-magnification-mmw-locality-bottleneck-2026-11-17.md` (74 Z.; Quellen gelesen; ein Neuron geantwortet; nicht im Ledger)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Step 0 | gewählt MMW19 Thm 1.4 dritter Punkt (worst-case, Suchversion, Folge NP⊄P/poly); CHOPRS Fronten A–E schließen nicht auf P≠NP; CHOPRS Thm 1(a) ist zu Nichtexistenz natürlicher Eigenschaften äquivalent | Entscheidung | 7–11 | — | n.a. |
| Step 1 Theorem (MMW19 Thm 1.4) | hat search-MCSP^A[s(n)] keine Schaltkreise der Größe N·poly(s), Tiefe poly(s), dann NP⊄P/poly | EXTERN (verbatim) | 13–21 | — | n.a. |
| Lemma 3.1 (MMW19) | ℓ ≥ s²: search-MCSP^A[s] hat uniforme AC-Schaltkreise Größe Õ(N·s/ℓ), Tiefe O(n/log ℓ), einzige nichttriviale Gatter Circuit-Min-Merge^A[s] (Fan-in ℓ, in Σ3P^A) | EXTERN | 24–34 | — | n.a. |
| Lokalität | search-MCSP^A[s] ∈ [q=O(N/poly(s)) Orakelgatter, Fan-in ℓ=poly(s), Adaptivität O(n/log s)]–Circuit[N/poly(s)] (CHOPRS Prop. 63); jede Technik, die für Orakelschaltkreise gilt, kann H(s,A) nicht beweisen | EXTERN + PI-Analyse | 35–46 | — | n.a. |
| Step 3 Review | (b) „NP⊆P/poly gibt nur PH⊆Σ2“ ABGELEHNT: NP⊆P/poly ⇒ NP/poly⊆P/poly ⇒ Σ_k⊆P/poly ∀k ⇒ PH⊆P/poly; (e) ursprüngliche Umkehr-Kandidatur FALSCH spezifiziert (succinct) und zurückgezogen | Korrektur / Rücknahme | 51–57 | — | n.a. |
| Korrigierte Analyse | Merge^A[s] ∈ P/poly ⇒ search-MCSP^A[s] hat Schaltkreise N·poly(s); also H(s,A) ⇒ Circuit-Min-Merge^A[s] ∉ P/poly ⇒ Σ3P^A⊄P/poly ⇒ PH⊄P/poly ⇒ NP⊄P/poly | BEWIESEN (Handherleitung aus Lemma 3.1; (a),(c),(f) vom Neuron bestätigt) | 59–64 | — | n.a. |
| (M*) | für ein s≥n, A∈PH: Circuit-Min-Merge^A[s] auf ℓ=Θ(s²)-Bit-Eingaben hat keine Schaltkreise der Größe poly(ℓ); impliziert NP⊄P/poly und wird von H impliziert | OFFEN (Verlagerung der Schwierigkeit) | 65–69 | — | n.a. |
| Gate | KEIN Hebel jenseits direkter superpolynomialer Schranke für explizite PH-Funktion; Dokumentierte Obstruktion | Entscheidung | 70–71 | — | n.a. |

Schranken: Größe N·poly(s), Tiefe poly(s), ℓ=Θ(s²). Gegenbeispiele: keine. Korrekturen: Z. 51–57. Verweise: Vorgänger T3 §13, T5, T0/T12; Nachfolger T27.

## T27 — Diagonalisation (owner's language D) and the reverse architecture
Datei: `/root/fruits/research/PNP-001/theory/T27-diagonalisation-and-reverse-architecture-2026-11-17.md` (59 Z.; klassische Fakten; Lemma E durch gpt-oss-120b: alle sechs Aussagen KORREKT)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| D ∉ P | x=⟨M,1^k,0^r⟩, D={x gültig: M akzeptiert x nicht in N^k Schritten} ∉ P (Zeithierarchie, relativiert) | BEWIESEN (Standard) | 7–9 | — | n.a. |
| Lemma E | U und D sind EXP-vollständig unter poly-many-one; D∈NP ⇔ EXP⊆NP ⇔ NP=EXP | BEWIESEN (Handbeweis; unabhängig bestätigt) | 10–14 | — | schwer |
| D_g-Variante | D_g ∉ P; D_g∈NP legt DTIME(N^{g(N)}) in NP — strikt stärker als P≠NP (offen) | OFFEN | 15–16 | — | n.a. |
| Lemma S (hinreichend) | ∃ festes k ∀ε>0: DTIME(t) ⊆ Σ_k TIME(t^ε); dann P=NP ⇒ DTIME(t) ⊆ DTIME(t^{1/2}) im Widerspruch zur Zeithierarchie, also S ⇒ P≠NP | BEWIESEN (Implikation); S selbst OFFEN | 21–29 | — | schwer |
| S-Stärke | S ⇒ DTIME(t) ⊆ DSPACE(t^ε) ⇒ P≠PSPACE | BEWIESEN (aus S) | 33–34 | — | n.a. |
| §3 Literatur | Alternation trading: SAT ∉ DTISP(n^c,n^{o(1)}), c<2cos(π/7)≈1.8019; Buss–Williams: bester Exponent; PPST: DTIME(t) ⊆ Σ_4 TIME(t/log* t) | EXTERN | 36–46 | — | n.a. |
| §4 Übersetzung | poly-Zeit-Abbildung f: x∈D ⇔ f(x)∈SAT existiert gdw NP=EXP; allgemein: Reduktion von hierarchie-hartem X⊋P auf SAT gdw X⊆NP | BEWIESEN (aus Lemma E) | 54–59 | — | n.a. |

Gate: D-Route äquivalent NP=EXP (KEIN Hebel); Lemma S offen. Schranken: c<2cos(π/7). Korrekturen: Z. 17–19 owner-Korrekturen (Relativierung verbietet Diagonalisierung+nichtrelativierende Argumente nicht). Verweise: Vorgänger T26, T5/T3 §13; Nachfolger T28.

## T28 — What the evaluator requires, and a lemma excluding all gate-value encodings
Datei: `/root/fruits/research/PNP-001/theory/T28-evaluator-requirements-and-gate-value-encodings-2026-11-17.md` (47 Z.; Lemma G hier bewiesen; frühere Schwachform durch gpt-oss-120b bestätigt (receipt_6709dc47…, 5 Punkte korrekt); verstärkter Beweis §2 nicht separat reviewt)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Kosteninequalität (owner) | ∀k, jeder Schaltkreis C mit n Eingaben, Größe ≤ n^k: T_encode+T_evaluate(E(C))+T_decode ≤ 2^n/n^{ω(1)} | Forderung | 9–13 | — | n.a. |
| §1 Evaluator | OpenAI Thm 1.1: k-CNF auf N Variablen, m Klauseln: exakte Zählung in (N+m)^{O_k(1)}·2^{O_k(N log log N/√log N)} (formal (log log N)²), polynomialer Platz; Bounded Occurrence wird intern erzeugt; Anforderungen (R1) feste Breite w(k), (R2) N ≤ n√log n/(C_w(log log n)²)(1−o(1)), (R3) m=2^{o(n)}, T_encode,T_decode ≤ 2^n/n^{ω(1)}, (R4) Korrektheit | EXTERN (gelesen) | 15–25 | — | n.a. |
| Lemma G | Gate-Value-Kodierung der Breite w: |S| ≥ CircuitSize(f)/2^w − 1 für JEDEN Schaltkreis C′ | BEWIESEN (Handbeweis: jede Funktion von ≤ w−1 Eingaben hat Schaltkreis < 2^w; Komposition ergibt CircuitSize(f) < (|S|+1)·2^w) | 27–34 | — | kurz |
| Folgerung | für CircuitSize(f) ≥ n^{1+ε}: N−n=Ω_w(n^{1+ε}); bekannte Evaluator-Garantie 2^{O(N/√log N)} ist dann 2^{Ω(n^{1+ε}/√log n)} > 2^n | ZURÜCKGENOMMEN (Korrektur 2026-11-28: obere Garantie als untere Laufzeitschranke gelesen) | 35–38 | — | n.a. |
| Korrektur 2026-11-28 Umfang | bewiesen: Lemma G ist nur untere Schranke für die ANZAHL der Hilfsvariablen und die allgemeine Garantie reicht nicht; NICHT bewiesen: jeder Evaluator braucht diese Zeit; NICHT ausgeschlossen: Tseitin und gruppierte Varianten | Korrektur | 37–38 | — | n.a. |
| §3 offen | Kodierungen, deren Hilfsvariablen keine Gate-Werte sind (beweisartige Zeugen y, f(x)=1 ⇔ ∃y φ(x,y), konstante Breite, |y| ≤ n√log n/polyloglog); kurze PCPs zu lang (≥ n^k); Existenz offen | OFFEN | 40–47 | — | n.a. |

Schranken: |S| ≥ CircuitSize(f)/2^w − 1; frühere Form mit C′ minimal: |S| ≥ (size(C′)−2^{2^{w−1}})/(2^{2^{w−1}}+1) (Z. 34). Gegenbeispiele: keine. Korrekturen: Z. 35–38. Verweise: Vorgänger T24 (K1/K2), T25; Nachfolger T29.

## T29 — Energy-minimising dynamics (p-bits, Ising chips, annealing): proved bounds and a falsified universal claim
Datei: `/root/fruits/research/PNP-001/theory/T29-annealing-mechanism-falsification-2026-11-17.md` (67 Z.; Beweise elementar + exakte Kleinrechnungen; kein Review; Skript scratchpad/anneal/check.py)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Lemma P | poly-große Dynamik mit poly-Präzision klassisch simulierbar; E=0 mit Wkt. ≥ 1/poly in poly Zeit auf allen erfüllbaren 3-CNF ⇒ NP ⊆ RP (Quanten: NP ⊆ BQP-Analogon) | BEWIESEN (Standard, nicht ausgeführt) | 11–13 | — | n.a. |
| Result 1 | F_n (n gerade): Klauseln (¬x_i∨x_j), i≠j, plus (x_1); E=k(n−k) für 0<k<n, E(0^n)=1, E(1^n)=0; Metropolis bei festem β, Start π_S: P(hit 1^n in t Schritten) ≤ (t+1)π(L)/π(S) ≤ (t+1)·2^n·e^{−β(n²/4−1)} | BEWIESEN (Handbeweis); VERIFIED-Skript n=8,10, β∈{0.5,1} (n=10,β=1: exakt 2.8e-7 ≤ 2.0e-6); F_n ist 2-SAT | 14–20 | — | decide (kleine n) |
| Result 2 | universelle Annealing-Ausschluss-Behauptung FALSCH: Schedule β_1=β_2=0, β_t=n (3≤t≤n²+2) auf H_n (n=2m+1): P(success) ≥ C(n,m−1)/|L|·(m+2)(m+1)/n²·(1−n²e^{−2n²}−ne^{−n}) = Ω(n^{−1/2}); n=101: 0.0468 in 10 203 Schritten | WIDERLEGT (die Behauptung; owner bewiesen, PI verifiziert, VERIFIED-Skript) | 22–28 | — | decide (n=101) |
| Result 3 | PI-Erweiterung von Result 1 auf Kühlpläne FALSCH (F_10: 0 heiße Schritte → ≈0; 10 → 0.407; 30 → 0.522; 60 → 0.535); schmalere Frage: Gilt Result 1 für β_j ≥ β_0? | ZURÜCKGENOMMEN (Retraction); schmalere Frage OFFEN | 30–33 | — | decide |
| Falsifikationsregel | ein gültiges Gegenbeispiel widerlegt genau die Behauptung, deren Quantoren es trifft | Regel | 35–38 | — | n.a. |
| Physikalische SAT-Kodierung | Π_r=Π_{j∈C_r}(I+s_rj Z_j)/2; ⟨+|^{⊗n}Π_0|+⟩^{⊗n}=#F/2^n; ż=κz verstärkt 2^{−n} in Zeit n ln2/κ; 2^{−n}-Kleinheit Artefakt der Zählauslesung | owner-verifiziert; nicht für Streuung/Ringdown hergeleitet | 40–47 | — | n.a. |
| Lemma A (wie behauptet) | klassische Dynamik ż=f(z;F), poly(n) Dim., Lipschitz K, Zeit T, Ausleserobustheit η=1/poly ⇒ Euler mit b=O(KT+log 1/η) Bit entscheidet SAT in poly Zeit | NICHT BEWIESEN (Reparatur 2026-11-28: Grönwall-Faktor e^{KT} nicht durch Schrittzahl absorbiert; N ≥ T·M(e^{KT}−1)/(2Kη) Schritte) | 48–53 | — | n.a. |
| Kawamura 2010 | skalar, g Lipschitz, h(1)=2^{−ρ}L(u): PSPACE-hart möglich; kein Gegenbeispiel zu robustem (η=1/poly) Ausleser | EXTERN (abs+§§1–4.2 gelesen, §4.3 nur Modell-Zusammenfassung) | 54–57 | — | n.a. |
| S1 | KT=O(log n), f Lipschitz in (t,z): Euler mit N=poly(n,1/η) Schritten | abgeleitet/Standard; Korrektur 2026-11-28 (Zeitregularität fehlt) | 59 | — | n.a. |
| S2 | dissipativ μ ≤ 0: Fehler ≤ T·h·M/2, N=T²M/(2η) | ZURÜCKGENOMMEN für explizites Euler (Stabilitätskorrektur 2026-11-28) | 60, 63 | — | n.a. |
| S3 | f polynomial/analytisch, polynomielle Trajektorienlänge (Bournez–Graça–Pouly) | EXTERN [R, nicht neu gelesen] | 61 | — | n.a. |
| Zeitregularitäts-Gegenbeispiel | y′=cos(2π·2^n t), y(0)=0: analytisch, Lipschitz-Konstante 0, ∫|y′| ≤ 1, y(1)=0; explizites Euler mit 2^k gleichen Schritten liefert exakt 1 für alle k ≤ n | WIDERLEGT (Behauptung S1–S3 ohne Zeitregularität); VERIFIED-Skript n=4,6,8 | 62 | — | decide |
| Konsequenz | „robuster Schwellendetektor entscheidet SAT in poly Zeit“ gilt nur unter (S1)–(S3); physikalische Ausschluss-Folgerung zurückgenommen | Korrektur | 65–67 | — | n.a. |

Schranken: Result 1: (t+1)·2^n·e^{−β(n²/4−1)}; Result 2: Ω(n^{−1/2}); Euler: N ≥ T·M(e^{KT}−1)/(2Kη). Gegenbeispiele: Result 2 (H_n-Schedule), y′=cos(2π2^n t). Korrekturen/Rücknahmen: Z. 30–33 (Result 3), 52–66 (Lemma A, S2, Zeitregularität; alle 2026-11-28). SAT-Tabellen: Z. 31–33 (F_10-Erfolgswerte). Verweise: Vorgänger T28; Nachfolger T30.

## T30 — Interface relations R_A of 3-SAT building blocks: the transition and what refuting it means
Datei: `/root/fruits/research/PNP-001/theory/T30-interface-relations-transition-2026-11-17.md` (38 Z.; elementar, hier bewiesen; Cook–Levin, TM-zu-Schaltkreis)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Lemma T1 (innerhalb T30) | 3-SAT in Zeit p(N) durch TM ⇒ R_A(b)=M(A|_{B=b}) hat Schaltkreis der Größe O(p(|A|)log p(|A|))+O(|A|); Konjunktion und Projektion bleiben in der Klasse | BEWIESEN (Standard) | 8–14 | — | schwer |
| Lemma T2 (innerhalb T30) | jedes L∈NP ist Interface-Relation: 3-CNFs A_n(x,y) mit x∈L ⇔ ∃y A_n(x,y) | BEWIESEN (Cook–Levin) | 15–17 | — | schwer |
| Korollar | „jedes R_A hat Schaltkreise der Größe poly(|A|)“ ⇔ NP ⊆ P/poly | BEWIESEN | 19–22 | — | schwer |
| Folge | Widerlegung der Konsequenz = NP ⊄ P/poly; Ansatz formuliert das Ziel neu (nicht-uniform, stärker) | Bericht-Fazit | 23–25 | — | n.a. |
| Kompositionslemma | untere Schranke für R_{A_1∧A_2} aus Teilen für allgemeine Schaltkreise: nicht bekannt; nächstes Programm Karchmer–Raz–Wigderson (Formeltiefe, würde P ⊄ NC¹ geben) | OFFEN | 30–32 | — | n.a. |
| Gate | Übergang BEWIESEN; Konsequenz äquivalent NP ⊆ P/poly; kein Hebel ohne Kompositionslemma | Entscheidung | 36–38 | — | n.a. |

Gegenbeispiele: owner-Beispiel „equality“ (voller Rang, O(m)-Schaltkreis; Z. 28–29). Korrekturen: keine. Verweise: Vorgänger T29; Nachfolger T31 (Information-Transfer-Invariante).

## T31 — Information transfer as a lower-bound invariant: formalisation, cap theorem, counterexample to the tensor transfer
Datei: `/root/fruits/research/PNP-001/theory/T31-information-transfer-invariant-2026-11-17.md` (117 Z.; PI-Herleitungen, unabhängige Verifikation (Mission req-pnp-iter04.json) ausstehend; nicht im Ledger)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §0 Invariante | Inf_L(n)=Σ_{i=1}^{n−1} D(L_n;[1..i],[i+1..n]) (deterministische Kommunikationskomplexität über Schnitte); Tensorform cw(N_F) | Definition | 7–17 | — | n.a. |
| Lemma 1 | 1-Band-TM M entscheidet L_n ⇒ ∀i: max_x |CS_M(x,i)| ≥ (D(L_n;[1..i],[i+1..n])−1)/⌈log₂|Q|⌉ | BEWIESEN (rekonstruiert aus Hennie 1965, Kushilevitz–Nisan Kap. 12) | 19–26 | — | schwer |
| Theorem C1 | ∀L, n: Inf_L(n) ≤ Σ_{i=1}^{n−1}(min(i,n−i)+1) ≤ n²/4+n | BEWIESEN (Handbeweis: D(f;A,B) ≤ min(|A|,|B|)+1) | 28–30 | — | kurz |
| C1′ | K Schnitte ≤ K·(n+1) | BEWIESEN (aus C1) | 35–36 | — | kurz |
| C1″ | Modellabhängigkeit: PAL ∈ DTIME_2tape(O(n)); nur der quadratische Deckel überlebt die 1-Band-/Mehrband-Simulation (T_1tape ≤ O(T_multi²)) | BEWIESEN (Standard) | 37–39 | — | n.a. |
| §3 Prinzip | Transportmaße ≤ poly(n)·(Anzahl Schnitte) bei unbeschränktem Platz; Re-Transfer nur bei beschränktem Platz (Borodin–Cook TS=Ω(n²/log n); SAT ∉ DTISP(n^c,n^{o(1)}), c<2cos(π/7)) | EXTERN/PI-Argument | 41–51 | — | n.a. |
| Obligation R | expliziter L∈NP mit superpolynomialer Re-Transport nicht-Eingabe-Information: Neuformulierung einer Zeit-Unterschranke, „OBSTRUCTION IDENTIFIED“ | OFFEN | 53–55 | — | n.a. |
| Theorem C2 | ∃ explizite CNF-Familie F_n (Tseitin auf 3-regulärem Expander, 4 Klauseln Breite 3 je Knoten): (a) jede Kontraktionsordnung von N_F hat Breite Ω(n), (b) #F_n in O(n³) berechenbar (GF(2)-Gauß: 0 oder 2^{|E|−rank}) | BEWIESEN lt. Bericht (zitierte Sätze Grohe–Marx, Markov–Shi, Urquhart); Review ausstehend | 57–72 | — | schwer |
| Konsequenz | „hohe Kontraktionsbreite ⇒ hart“ ist FALSCH (auch für exaktes Zählen); Darstellungsabhängigkeit | WIDERLEGT (die Implikation) | 68–70 | — | n.a. |
| §5 Tabelle | drei Maße (Kreuzungsfolgen, Kommunikation, Kontraktionsbreite): Deckel O(n²)/O(K·n)/n; trennen SAT nicht von P; nicht modellinvariant | Bericht-Zusammenfassung | 74–81 | — | n.a. |
| §6 | d-dim. Bänder polynomiell äquivalent; Bennett 1989: reversible Simulation O(t^{1+ε}); Zeitreparametrisierung ändert keine Schrittzahl; Malament–Hogarth als Evidenz ausgeschlossen | EXTERN/Regel | 83–93 | — | n.a. |
| §7 Barrieren | Inf_L natürlich (Razborov–Rudich), aber C1 tötet vorher; Algebrisation nicht anwendbar | Bericht-Einordnung | 95–101 | — | n.a. |
| §8 Entscheidung | Informationstransfer-Hypothese in jeder formalisierten Form durch O(n²)·(#Schnitte) gedeckelt; Tensorversion als Unterschranke für allgemeine Berechnung WIDERLEGT | Entscheidung | 103–111 | — | n.a. |

Schranken: Inf_L(n) ≤ n²/4+n (Theorem C1, jede Sprache); K Schnitte ≤ K(n+1). Gegenbeispiele: Tseitin auf Expander (C2); PAL (1-Band n², 2-Band n). Korrekturen: keine. SAT-/Zählgesetz: #F_n = 0 oder 2^{|E|−rank} (Z. 66–67). Verweise: Vorgänger T1/T10 (Rang über Schnitten), T27 §3, T29 Lemma R; Nachfolger T32, T35, T36.

## T32 — Identity, recoverability and emergent information: model, trichotomy, transfer to PNP-001
Datei: `/root/fruits/research/PNP-001/theory/T32-identity-recoverability-emergent-information-2026-11-17.md` (92 Z.; PI-Herleitungen; Verifikation (Mission req-pnp-iter05.json) ausstehend; nicht im Ledger)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| (P) | U bijektiv ⇒ d_TV(U^t_*μ_A,U^t_*μ_B)=d_TV(μ_A,μ_B) ∀t | BEWIESEN (elementar) | 14 | — | kurz |
| (O) | δ_π(t) ≤ d_TV(μ_A,μ_B) (Datenverarbeitung); Bayes-Fehler (1−δ_π(t))/2 | BEWIESEN (Standard) | 15–16 | — | kurz |
| Lemma W1 | mischend (ν(U^{−t}E∩F)−ν(E)ν(F)→0), μ_A, μ_B gleichverteilt auf positiv-maßigen S_A, S_B ⇒ für endliche Vergröberung π: δ_π(t)→0 bei konstantem d_TV | BEWIESEN (Handbeweis); endliches Ω: „small in range“, exakt zu berechnen (Cat-Map auf Z_p², geplant) | 18–22 | — | n.a. |
| Tracer | δ_{π′}(t) ≥ δ_π(t) (Datenverarbeitung); Tracer scheitert, wenn Tracer-Koordinaten selbst mischen | BEWIESEN (Standard) | 23–24 | — | kurz |
| Separation 1 | (O) ⇒ (P) für deterministische Dynamik; W1 zeigt (P)∧¬(O) | BEWIESEN | 27–28 | — | n.a. |
| Theorem W2 | g poly-Zeit, injektiv, ehrlich: (a) P=NP ⇒ g^{−1} poly-Zeit (Präfixsuche); (b) Grollmann–Selman 1988: ehrliche injektive Funktionen ohne poly-Zeit-Inversion existieren ⇔ P≠UP | BEWIESEN/EXTERN (Standard; GS zitiert) | 29–32 | — | n.a. |
| Konsequenz W2 | „Information erhalten, aber rechnerisch unwiederherstellbar“ = EXAKT P≠UP; P≠UP ⇒ P≠NP, Umkehrung unbekannt; Orakel für beide Seiten | BEWIESEN (aus W2); Ziel stärker oder gleich P≠NP | 33–36 | — | n.a. |
| Separation 3 | t binär in der Eingabe: Vorhersage/Inversion von U^t EXP-hart (Zeithierarchie), außerhalb NP (T27 §4) | BEWIESEN (aus T27) | 37–39 | — | n.a. |
| Lemma W3 | L=O∘Φ ⇒ Φ erhält L-Information; für Entscheidungsprobleme nur Kostenhindernis | BEWIESEN (Datenverarbeitung) | 42–47 | — | kurz |
| Theorem W4 | (i) uniforme poly-Zeit Φ_n, O_n mit SAT_n=O_n∘Φ_n ⇒ SAT∈P; (ii) „∀ poly-Zeit Φ,O: SAT≠O∘Φ“ ist wörtlich SAT∉P (Φ=id) | BEWIESEN (elementar) | 46–48 | — | n.a. |
| Gegenbeispiel E1 | zufälliges k-XORSAT (k≥3): scharfe Clusterschwelle = 2-Kern-Schwelle unter Erfüllbarkeitsschwelle, eingefrorene Variablen (MPZ 2003; Ibrahimi–Kanoria–Kraning–Montanari 2015; Achlioptas–Molloy 2015), aber GF(2)-Gauß in O(n³); „Clustering/Overlap-Gap ⇒ hart für jeden Algorithmus“ FALSCH | WIDERLEGT (Behauptung); EXTERN-zitiert | 49–57 | — | n.a. |
| §4 | Hopfield: lokales Minimum; Schäffer–Yannakakis 1991: stabile Konfiguration PLS-vollständig (gewichtet), P-vollständig (ungewichtet); Ising-Grundzustand NP-hart (Barahona 1982); ML-Dekodierung linearer Codes NP-hart (BMvT 1978); Holevo, BBBV | EXTERN (teils nicht im Original gelesen) | 60–68 | — | n.a. |
| §5 Tabelle | fünf Kandidaten (Identität, kollektive Invariante, Phasenübergang, Attraktor, Fast-Forward) jeweils Neuformulierung oder widerlegt | Bericht-Einordnung | 73–82 | — | n.a. |
| §6 Entscheidung | Rest: (a) informationstheoretisch entschieden, (b) rechnerisch äquivalent P≠UP, (c) Algorithmen/eingeschränkte Klassen; kein neuer Hebel | Entscheidung | 84–92 | — | n.a. |

Gegenbeispiele: E1 (XORSAT). Korrekturen: keine. Verweise: Vorgänger T31 (C2), T27 §4, T29 (Lemma „R“ — im T29-Text heißt es Lemma P bzw. Result-Reihe; Benennung uneinheitlich); Nachfolger T33.

## T33 — OpenAI Cross-Theorem Proof Audit: Navier–Stokes blowup × forced-fluid computation × ETH refutation vs P ≠ NP
Datei: `/root/fruits/research/PNP-001/theory/T33-openai-cross-theorem-proof-audit-2026-11-17.md` (85 Z.; Quellen lokal gelesen, nicht von uns kompiliert (Comparator-Dateien enthalten `sorry` by design); Review req-pnp-iter06.json ausstehend)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| F1 | NS-Blowup Thm 1.1: ∀ν>0 ∃ f∈C_c^∞(ℝ³×(0,∞)), kompaktes K, u(·,0)=0, sup_t‖u(t)‖_{L²}<∞, limsup_{t↑1}‖u(t)‖_{L∞}=∞; Existenzaussage ohne eingabekodierenden Parameter | EXTERN (gelesen, Lean nicht geprüft) | 15–18 | — | n.a. |
| F2 | erzwungene Fluid-Berechnung (Eintrag 376): effektives Verfahren (M,w) ↦ Kraft, Teilchen betritt 𝒪 in endlicher Zeit ⇔ M hält auf w; „no efficiency requirement“, keine Toleranz; Lean `balanced_three_stack_realization`: EffectiveFamily berechenbar, kein Komplexitätsbound, kein Zeit-Schritt-Bezug | EXTERN (gelesen) | 19–28 | — | n.a. |
| F3 | ETH-Widerlegung (Eintrag 378): deterministisches exaktes #k-CNF in (n+m)^{O_k(1)}·2^{n/(log n)^{1/2+o(1)}}, poly Platz; Lean `exact_count_and_sat`; Folge: Sprache in E^NP ohne Schaltkreise der Größe c·n√log n i.o. | EXTERN (formal schwächere Schranke) | 29–32 | — | n.a. |
| §2 | F1 und F2 teilen EINE Technik (inverse design: Kraft := Residuum), kein Lemma; keine Kompositionskante | Bericht-Analyse | 34–40 | — | n.a. |
| §3 | F2 ist Berechenbarkeitsäquivalenz, keine komplexitätserhaltende Simulation (≥ 1 Zeiteinheit/Schritt; keine einheitliche Toleranz) | Bericht-Analyse | 42–51 | — | n.a. |
| I1 | beschränkte Fluid-Erreichbarkeit FR={(M,w,t)}: EXP-hart bei binärem t nur bedingt (poly-Compiler + Zeit-Schritt-Relation fehlen); FR∈NP ⇔ NP=EXP (T27 Lemma E); unanwendbar auf P≠NP | CONDITIONAL / INAPPLICABLE | 54–57 | — | n.a. |
| I2 | Blowup+Berechnung ⇒ Zeno-Maschine | OFFEN (PDE-Ebene) / INAPPLICABLE | 58–61 | — | n.a. |
| I3 | ETH-Widerlegung+Fluid ⇒ Fluid löst SAT in Zeit 2^{n/(log n)^{1/2+o(1)}} | CONDITIONAL, trivial | 62–64 | — | n.a. |
| I4 | ETH falsch ⇒ P≠NP oder P=NP: F3 konsistent mit beiden; etablierte Folge nur E^NP ⊄ SIZE(c n√log n) i.o. | REFUTED (als Implikation zu beiden Seiten) | 65–67 | — | n.a. |
| I5 | Undecidability (F2) ⇒ Härte in NP: nur Prämissen halting-Unentscheidbarkeit + Simulation, beide relativieren (BGS) ⇒ jede solche P≠NP-Herleitung relativiert | REFUTED (als Route; Beweisskizze) | 67–71 | — | n.a. |
| I6 | robuste Fluid-Berechnung (1/poly-Toleranz, poly-Compiler, poly Zeit) ⇒ nach T29 Lemma A klassisch poly simulierbar; nur P-Richtung | INAPPLICABLE für untere Schranken; stützt sich auf „proved, T29“ | 72–74 | — | n.a. |
| §5 Antwort | F1–F3 allein oder komponiert implizieren P≠NP NICHT; stärkstes offenes Lemma: komplexitätserhaltende Fluid-Simulation (poly-Compiler, Zeit poly(T), Toleranz 2^{−poly(T)}) gäbe nur EXP-Härte | Bericht-Fazit | 76–85 | — | n.a. |

Hinweis auf Widerspruch zwischen Berichten: T33 I6 nennt T29 Lemma A „proved“; T29 stellt Lemma A am 2026-11-28 als NICHT bewiesen („AS STATED IS NOT PROVED“) und die physikalische Ausschluss-Folgerung als zurückgenommen dar (T29 Z. 52, 65). T33 trägt keinen Nachtrag. Gegenbeispiele/Korrekturen: keine in T33. Verweise: Vorgänger T23, T27, T29, T31; Nachfolger T34.

## T34 — The two ETH refutations (OpenAI, Anthropic), their common invariant, and the November transfer theorems
Datei: `/root/fruits/research/PNP-001/theory/T34-eth-refutations-joint-invariant-and-transfers-2026-11-17.md` (87 Z.; Quellen vom PI im Original gelesen; Synthese und Kandidat C1 PI-Herleitungen, NICHT unabhängig verifiziert; Review req-pnp-iter06.json; ersetzt Umfang von T33, NS-Befunde von T33 bleiben)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §0 Quellen | OpenAI (rev. 25 Okt), Anthropic/Claude 2610.00577v1 (Lean `MainTheorem`, `ETHIsFalse`), Strassle–Subercaseaux 2611.11832, Krapivin et al. 2611.05614, MIT Hardness Group 2611.02650, TR26-313, Bannach et al. SOSA 2026, Alman–Vassilevska Williams 2610.06783; „What the ETH Refutations Do Not Give“ nicht gefunden | EXTERN; Quelle 6 NOT VERIFIED | 8–19 | — | n.a. |
| Anthropic `MainTheorem` | eine Maschine M, Konstante C: ∀k ≥ 1, n ≥ 4, k-CNF φ (keine wiederholten Klauseln, m ≥ 2): #φ in 2^{C·min{k m/√log m, k² n log log n/√log n}} Schritten; dünner Fall 2^{O(kn/√log n)} | EXTERN | 22–24 | — | n.a. |
| SS Thm 2 / Lemma 1.3 / Thm 1 | circuit-CSP (Arität ≤ n^{9/10}, konstante Dichte) in 2^{O(n/√log n)}poly(|Φ|) ⇒ NTIME[t] ⊆ DTIME[2^{O(t/√log t)}] (t ≥ n), auch Zählversion | EXTERN (gelesen) | 27–31 | — | n.a. |
| §1 gemeinsame Invariante | beide Beweise: #F=Σ_x Π_e Φ_e; schlagen dieselbe Obstruktion (Ω(n) Bits über jeden balancierten Schnitt bei Expandern) durch vorzeichenbehaftete algebraische Umschreibung der Konsistenzbedingungen (Anthropic: ganzzahlige f,f′, Acht-Quadrate-Identität/Paritäts-Hyperkanten; OpenAI: Interpolationsparameter, (−1)^j-Interpolation, Rang von I−M0, Hermite-Interpolation) | PI-Formulierung („to be checked“) | 33–49 | — | n.a. |
| §2(a) | mit Arität bis N^{9/10} wird T28 Lemma G VAKUUM; T28-offen neu: jedes Größe-n^k-Schaltkreis hat Circuit-CSP-Kodierung mit N ≤ (1−o(1)) n√log n/C Variablen, konstante Dichte, Arität ≤ N^{9/10}? JA ⇒ Circuit-SAT in 2^{n−ω(log n)} ⇒ NEXP ⊄ P/poly, immer noch nicht P≠NP | OFFEN | 54–58 | — | n.a. |
| §2(b) Kandidat C1 | Valiants Tiefenreduktion + Raten der entfernten Kanten ⇒ Circuit-CSP mit N=n+O(n/log log n), Arität n^ε; E^NP ⊄ SIZE-DEPTH(c′ n√log n log log n, O(log n)) i.o. (nur logarithmische Tiefe) | CONDITIONAL (auf (i) Valiants Kantenzahl für Größe n·g, (ii) JMV-Tiefe O(log n)), Neuheit OFFEN | 59–67 | — | n.a. |
| §2(c) | NTIME[t] ⊆ DTIME[2^{O(t/√log t)}] gibt mit Hierarchiesätzen/PPST keine superpolynomiale Trennung | Bericht-Analyse | 68–69 | — | n.a. |
| §3 Korrekturen | „NE ⊄ SIZE(2^n/2n) ⇒ Konsequenzen für NP durch Padding“ FALSCHE Richtung (Padding überträgt von kleineren auf größere Klassen); TR26-313: unbedingte Disjunktion (NE braucht fast maximale Schaltkreise ODER VP⁰_ℤ ≠ VNP⁰_ℤ); SH/Weak ETH ist Hypothese; #SAT → zwei #2SAT-Aufrufe (SOSA): Härte bleibt #P-vollständig; BIP korrekt wiedergegeben | Korrektur (an der Zusammenfassung des owner) | 71–81 | — | n.a. |
| §4 Entscheidung | gemeinsame Invariante: signed factorization rank/Paritäts-Charakter-Darstellung; Lower-bound-Folgen nur Williams-artig (E^NP/NEXP gegen eingeschränkte Klassen) oder T28 neu formuliert; berührt nicht P≠NP | Entscheidung | 83–87 | — | n.a. |

Schranken: C1: g ≈ √log n·log log n/C (bedingt); NTIME[t] ⊆ DTIME[2^{O(t/√log t)}]. Gegenbeispiele: keine. Korrekturen: Z. 71–81 (Padding-Richtung). Verweise: Vorgänger T33, T28, T23, T31 C2, T32 E1; Nachfolger T35.

## T35 — PNP-001 Turing Machine Information-Transfer Theorem Audit
Datei: `/root/fruits/research/PNP-001/theory/T35-turing-machine-information-transfer-theorem-audit-2026-11-17.md` (113 Z.; integriert T27, T31, T34; Lemmata B1, U1, D1 elementar, Korrektur K1 an T31 C1; NICHT verifiziert (req-pnp-iter07.json); Legende [PUB]/[DED]/[CONJ]/[CAND])

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Inventar | Hennie 1965 (PAL Ω(n²), 1-Band); Paterson 1972 (Einband-Zeit t ⊆ Raum O(√t)); OpenAI #137 (Einband-Zeit T in Raum O(T^{2/5}polylog T)); HPV 1977 (DTIME(t) ⊆ DSPACE(t/log t), blockrespektierend mit konstantem Overhead); Williams 2025 (DTIME(t) ⊆ DSPACE(√(t log t))); Pippenger–Fischer; Bennett; PPST (DTIME(t) ⊆ Σ4TIME(t/log* t)); SS | [PUB] (teils nicht neu gelesen: P, W25) | 10–20 | — | n.a. |
| §2 Blocksimulation | b-blockrespektierende Maschine; 2^{O(t/b)} Kopfbewegungsmuster; O(t) Variablen, ≤ 2 Constraints pro Variable; Lemma 1.3 löst; b ≈ t^{9/10}; verantwortliche Operation: Verlagerung des log t-Overheads in die Constraints + Raten des groben Bewegungsmusters, nicht algebraische Kompression in der Reduktion | [PUB, 2611.11832 §2.1] | 26–36 | — | n.a. |
| Lemma U1 | blockrespektierende d-Band-Maschine, T Schritte: I_SS=Θ(d·T+(T/b)log|Q|) | [DED] | 44–46 | — | schwer |
| Lemma B1 | I*_L(n)=Θ(T*_L(n)) (Schnittstellenmaß = Zeit in Verkleidung) | [DED] (Beweis aus U1 + HPV) | 46–49 | — | schwer |
| §3 Obergrenzen | nichtdeterministische Historien: deterministische Simulationszeit ≤ 2^{O(T/b)}·2^{O(I/√log I)}·poly(T) | [DED aus SS + Lemma 1.3 + Anthropic] | 50–52 | — | n.a. |
| §4 Tabelle | T-a (Kommunikation): gedeckelt (T31 C1); T-b: Neuformulierung (B1); T-c: widerlegt (XOR-SAT, ETH-Motoren); T-d: gültig für raumharte Sprachen, erreicht SAT nicht | [DED]/[PUB+DED] | 59–63 | — | n.a. |
| Korrektur K1 | T31 C1 deckelt nur Kommunikations-/Schnittsummenargumente; mit O137 + Raumhierarchie: für L ∈ DSPACE(n)∖DSPACE(o(n)) entscheidet keine Offline-Einband-Maschine mit einem schreibbaren Band L in Zeit O(n^{5/2−ε}); mit W25: keine Mehrbandmaschine in O(n^{2−ε}) | [DED] („unconditional lower bounds above the communication cap“; Neuheit des O137-Korollars [CAND], W25-Korollar „not re-read“) | 64–71 | — | schwer |
| Lemma D1 | (a) ∀ε>0: DTIME(t) ⊆ DSPACE(t^ε) ∀ konstruktiven t ≥ n und (b) SAT ∉ DSPACE(n^δ) für ein δ>0 ⇒ SAT ∉ P (Wahl ε=δ/(2k)) | BEWIESEN ([DED], Implikation); Prämissen (a) und (b) OFFEN (a ⇒ P≠PSPACE, b ⇒ NP⊄L) | 72–79 | — | kurz |
| D1-Reparatur 2026-11-28 | W25: SAT ∈ DTIME(n^k) ⇒ SAT ∈ DSPACE(n^{k/2+o(1)}); wegen SAT ∈ DSPACE(n) vakuum für k ≥ 2; (a) kann nicht zu festem ε abgeschwächt werden (ε→0); notwendig und hinreichend: ∀k ∃ε_k, SAT ∉ DSPACE(n^{max ε_k}); SAT ∈ DTIME(n^{2−ε}) ⇒ SAT ∈ DSPACE(n^{1−ε/2+o(1)}) | [DED] (Wiederherstellung; W25 nicht neu gelesen) | 81–91 | — | n.a. |
| §5 Status früherer Hypothesen | Schnittrang/Kontraktionsbreite: nur feste Netzwerke, für allgemeine Algorithmen widerlegt; T24/T28 Lemma G: vakuum bei Arität N^{9/10} (T34 J4); ETH-bedingte Schranken obsolet; GCT-Okkurrenz ausgeschlossen, Multiplizität offen (T11); C1 korrekt, durch K1 eingeengt; Fluid: nur Berechenbarkeit | Bericht-Zusammenfassung | 93–103 | — | n.a. |
| §6 | P=NP-Richtung: k-SAT in 2^{O(n/√log n)} (dünn), NTIME[t] ⊆ DTIME[2^{O(t/√log t)}]; P≠NP-Richtung: keine unbedingte superpolynomiale Schranke; stärkste unbedingte: Einband n^{5/2−o(1)}, Mehrband n^{2−o(1)} für EINE linear-Raum-Sprache (nicht SAT, nicht NP), E^NP ⊄ SIZE(c n√log n) i.o. | Bericht-Fazit | 105–113 | — | n.a. |

Schranken: Einband n^{5/2−ε}, Mehrband n^{2−ε} (K1); Blockgröße b≈t^{9/10}; I_SS=Θ(dT+(T/b)log|Q|). Gegenbeispiele: PAL (n² vs n). Korrekturen: K1 (Z. 64–71), D1-Reparatur (Z. 81–91). Verweise: Vorgänger T34, T31 C1, T27 Lemma S, T28; Nachfolger T36.

## T36 — Information-Transfer Falsification Test
Datei: `/root/fruits/research/PNP-001/theory/T36-information-transfer-falsification-test-2026-11-17.md` (100 Z.; PI-Beweise, Verifikation FruitStack iteration 7; nicht im Ledger)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| μ1 | log₂|{π(M,x)}| für festes x: für deterministisches M genau eine Historie ⇒ μ1=0 | WIDERLEGT/FAILS (i) (owner) | 17–18 | — | n.a. |
| Lemma E1 | μ2: V_e(M,n)=log₂|{τ_e(M,x)}| ≤ n ∀e, also Σ_e V_e ≤ K·n; erzwungene Varietät nur an Eingabeschnitten, dort ≤ log₂ größte Fooling-Menge ≤ min(|A|,|B|)+1 | BEWIESEN (Handbeweis) | 19–24 | — | kurz |
| μ3 | Σ_e|τ_e|=Θ(T) für blockrespektierende Maschinen (T35 U1, B1) — ist Zeit selbst | FAILS (iii) | 25–26 | — | n.a. |
| μ4 | Σ_i D(L;…) ≤ n²/4+n; Palindrome ∈ P erreichen es | FAILS (iii) | 27–28 | — | n.a. |
| Theorem F | kein Maß der Form μ1–μ4 und keines, das durch eine Funktion der Varietät beschränkt ist, liefert Schranke > O(K·n); Maße mit (i)–(ii) sind längenartig = Zeit (B1) | BEWIESEN (E1, C1, B1); Scope-Korrektur 2026-11-28: nur die vier konkreten Maße ausgeschlossen, Funktion wie 2^{V_e} nicht erfasst | 30–33 | — | n.a. |
| Lemma N | Normalformen (HPV, Pippenger–Fischer, Bennett) sind kostenfrei: T_{M_𝒩} ≤ poly(T_M); oblivious ⇒ SAT ∉ P ⇔ SAT hat keine P-uniformen poly-Schaltkreise | BEWIESEN (klassische Fakten) | 36–43 | — | n.a. |
| Nicht-relativierende Zutat | SS-Reduktion lokal/explizit, Algorithmus (Lemma 1.3) White-Box; Lipton-Vermutung scheitert relativ zu Orakel/Zufallsorakel; Algebrisation nicht geprüft | Bericht-Analyse | 7–10, 45–51 | — | n.a. |
| Entscheidung | PNP-TRANSFER-001 (Grok) NICHT akzeptiert: μ1 trivial, μ2 gedeckelt, μ3=Zeit, μ4 gedeckelt; Restobligation: uniforme Schaltkreis-Unterschranken für SAT | Entscheidung | 53–56 | — | n.a. |
| Addendum Instanz W_m | W_m=(1,2,…,2^{m−1},1,2,…,2^{m−1}), T_m=2^m−1: Σ2^i(x_i+y_i)=2^m−1 ⇔ y_i=1−x_i; 2^m Nerode-Klassen am Schnitt x|y; Ordnung x…x y…y: 2^m, Paarordnung x_iy_i: ≤ 3 Klassen; Lösungszahl 2^m | BEWIESEN (owner, PI geprüft) + VERIFIED-Skript (knap.py, erschöpfend m=1..6) | 58–66 | — | decide (m=1..6) |
| Addendum 2 Grok C(S) | Θ(2^{m/2}) behauptet; tatsächlich C(S)=2^{m+1}−1 exakt | WIDERLEGT (die Behauptung) | 73–75 | — | decide |
| Addendum 2 Gemini | „universal information collapse“: (ℕ₀,+) ↪ (ℤ,+) Epimorphismus ohne Surjektivität; Homomorphismus bestimmt durch Kongruenz, nicht Urbild des Neutralen — Beweis ungültig | WIDERLEGT (Beweis verworfen) | 76–77 | — | n.a. |
| Addendum 2 Grok Block-Nerode | N_b ≤ N ≤ N_b·2^{O(b)}: Gegenbeispiel L_m={uu1:|u|=2m}, b=2: N_b=1, N ≥ 2^{2m} | WIDERLEGT (für diese Formalisierung) | 78–80 | — | decide |
| Addendum 2 Parity Sharing | B uniform, X uniform auf {x:⊕x=B}: I(B;X_S)=0 für alle echten S, H(B|X)=0 | BEWIESEN (klassisch, n-aus-n-XOR); exakte Endform von T32 W1 | 84–87 | — | decide (kleine n) |
| Lemma S-cap | B(F)=min_π max_i|{L_{π,i}(p)}|: Zahl der nichtleeren Fortsetzungsmengen ≤ |Sol(F)|, B(F) ≤ |Sol(F)|+1; B ≤ 2 bei eindeutiger Lösung; Valiant–Vazirani ⇒ B kein Härtemaß | BEWIESEN (Handbeweis) | 89–100 | — | kurz |

Schranken: Σ_e V_e ≤ K·n; B(F) ≤ |Sol(F)|+1. Gegenbeispiele: W_m; Grok-C(S); Block-Nerode L_m. Korrekturen: Z. 33 (Scope 2026-11-28). Verweise: Vorgänger T35 (U1, B1), T31 C1, T32; Nachfolger T37.

## T37 — Algebraic interface compression with alias correction: checks, reduction, exact question
Datei: `/root/fruits/research/PNP-001/theory/T37-algebraic-interface-compression-alias-correction-2026-11-17.md` (40 Z.; Checks vom PI (charsum.py); Verifikation iteration 8; nicht im Ledger)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Gegenbeispiel (owner) | W=(1,1,1,1,2,2,2,2,2), t=4: c_t=41; −Σ_{x∈F_41^*}x^{36}P(x) ≡ 0 (mod 41); Groks „exakte Entscheidung durch eine Charaktersumme“ ist widerlegt | WIDERLEGT (Grok-Behauptung); VERIFIED-Skript | 7–8 | — | decide |
| Identität | −Σ_{x=1}^{p−1}x^{p−1−t}P(x) ≡ c_t (mod p) erfordert p−1 > D=Σw_i (sonst Aliase) | BEWIESEN (Charakterorthogonalität) | 9–10 | — | kurz |
| Multi-Prim-Satz (owner) | verschiedene Primzahlen p_j > D+1 mit Πp_j > 2^n ⇒ [Lösung existiert] ⇔ ein Rest ≠ 0 (c_t ≤ 2^n, CRT); Kosten Θ̃(n²D), pseudopolynomial | BEWIESEN lt. Bericht („CONFIRMED“); VERIFIED-Skript (300 Zufallsinstanzen, n ≤ 9, w ≤ 12, 0 Fehler) | 11–13 | — | decide |
| OpenAI Subset Sum 2^{0.49n} | Alias = Teilmenge mit Summe t′ mod P, nicht über ℤ; „subtract the phases of a COMPLETE LIST of aliases“ | EXTERN (confirmed gelesen) | 14–16 | — | n.a. |
| Gemini M^T | Savitch ist rekursive Erreichbarkeit (O(S²) Platz), nicht wiederholtes Quadrieren | Korrektur (owner korrekt) | 17–18 | — | n.a. |
| §2 Reduktion | SS Thm 2 verlustfrei: „Alias-Korrektur auf TM-Blockübergängen“ ⇔ Verbesserung für Dichte-O(1)-Circuit-CSPs der Arität ≤ n^{9/10} jenseits 2^{O(n/√log n)} | Bericht-Reduktion | 20–23 | — | n.a. |
| §3 Folgen | NTIME[t] ⊆ DTIME[2^{t^{1−ε}}] ⇒ 3-SAT in 2^{n^{1−ε′}} (widerlegt Weak ETH ⇔ SH), nicht P=NP; Lower-Bound-Seite: Williams-Typ, nicht P≠NP | BEDINGT | 25–29 | — | n.a. |
| §4 | ETH-Motoren (Hermite-Interpolation; vorzeichenbehaftete Kantenfaktorisierungen) behandeln exakt, was Einzelprojektionen verwechseln; ob wörtlich Alias-Korrektur: zu prüfen | OFFEN | 31–34 | — | n.a. |
| §5 A1/A2 | modulare Projektion h jedes Interfaces (b Bits → Z_P); A1: Zahl/Struktur der Aliase für explizite Familien; A2: Algorithmus zur Subtraktion in 2^{o(n/√log n)} | OFFEN, „no claim“ | 36–40 | — | n.a. |

Schranken: Θ̃(n²D) (Multi-Prim, pseudopolynomial); p−1 > D. Gegenbeispiele: W=(1⁴,2⁵), t=4, p=41. Korrekturen: keine. Verweise: Vorgänger T36, T34, T35; Nachfolger T38.

## T38 — Observable spaces, exact state abstraction and alias tags: consolidated assessment with proved lemmas
Datei: `/root/fruits/research/PNP-001/theory/T38-observable-spaces-exact-abstraction-2026-11-17.md` (176 Z.; Lemmata O1–O8 vom PI; Verifikation Iteration 9 (Mission d6d314b7, 2026-11-18): CherryMe UNVERIFIED, Claims UNKNOWN; O1–O8 bleiben „PI results“; kein Ledger-Eintrag)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Setting | Koopman-Operatoren K_a f=f∘δ_a linear auch bei nichtlinearem δ_a; V_F=span{F∘δ_w}; d=dim V_F=rank O (Hankel/Carlyle–Paz–Fliess); N=|X/~| | Definition/klassisch | 9–14 | — | n.a. |
| §2 Fakten A–F | Ordnungsabhängigkeit der Zustandszahlen, Parity Sharing, Erzeugendenfunktion (ein Prim kann Zählung annullieren; Multi-Prim-CRT, p−1>Σw), Kongruenz ⇒ exakter Quotient, affine Beobachtbarkeit (N=q^{d_lin}), Savitch = rekursive Erreichbarkeit | „CORRECT and classical“ (T36 Add., T37 §1) | 16–20 | — | n.a. |
| Lemma O1 | log_q N ≤ d ≤ N | BEWIESEN (Handbeweis) | 24–25 | — | kurz |
| Theorem O2 | binärer Zähler (X={0,1}^n, δ(x)=x+1 mod 2^n, F=höchstes Bit, q=2): d=2^{n−1}+1, N=2^n | BEWIESEN (Handbeweis über 𝔽_2[y]/(y^{2^n}−1)); VERIFIED-Skript (`koopman.py`, n=2..12; Mission: n=12 d=2049, N=4096, nicht von CherryMe geprüft) | 29–36, 168–170 | — | decide (n ≤ 12) |
| Resource accounting | direkt O(n+log T) Bitoperationen; über V_F: Größe d=2^{n−1}+1 exponentiell schlechter; Linearität ist darstellungsabhängig | BEWIESEN (Rechnung) | 37–40 | — | n.a. |
| Theorem O3 | ∀ große n ∃ Bijektion φ von {0,1}^n: δ_a=φ^{−1}∘L_a∘φ, F=(φ(x))_1 hat d ≤ n+1, aber Schaltkreiskomplexität > 2^n/(4n) | BEWIESEN (Shannon-Zählung, nichtkonstruktiv); von Mission nicht geprüft | 42–48, 176 | — | schwer |
| Korollar O2/O3 | d gibt weder obere noch untere Schranke für Kosten der exakten Entscheidung („compact V_F“ und „hard decision“ unabhängig) | BEWIESEN (aus O2, O3) | 50–53 | — | n.a. |
| Lemma O4 | exakter Quotient (h,τ) verfeinert ~; |(h,τ)(X)| ≥ N; Tags ≥ log₂(N/|h(X)|) Bit; „attained by τ=behavioural class“ | Untere Schranke BEWIESEN; „attained“ KORREKTUR 2026-11-28: nicht etabliert (Mittelwert-Faser; Gegenbeispiel Fasern {1,2,3},{4}: Schranke 1 Bit, nötig ⌈log₂3⌉=2) | 55–59 | — | kurz |
| Theorem O4* (2026-11-28) | b_min=⌈log₂ max_a q_a⌉ (q_a = Zahl der ≡_h-Klassen in der Faser h^{−1}(a)); Beweis (≥) Induktion, (≤) ≡_h Kongruenz | BEWIESEN (Beweis neu hergeleitet) + VERIFIED-Skript (300 Zufallssysteme, 300/300) | 61–68 | — | decide (Kleinsysteme) |
| Gegenbeispiel Checksum | X={0,1,2,3}, δ: 0↦1,1↦1,2↦3,3↦3, F=[x=3], h verschmilzt 1 und 2: abstraktes System hat Pfad h(0)→{1,2}→3 (accept), konkret verwirft | BEWIESEN (explizit) | 69–72 | — | decide |
| O4-Folge | Alias-Block-Transition-System exakt gdw Tags tragen Nerode-Information in jedem Schritt; „exponentielle Tag-Schranke“ wahr genau wenn N/|h(X)| exponentiell, keine Komplexitätsschranke | Bericht-Folgerung | 73–75 | — | n.a. |
| Lemma O5 | einzelne Aktion, Anfangsmenge S, Horizont T: V_T=span{(F∘δ^j)|_S:0≤j≤T} hat dim ≤ T+1 und enthält F∘δ^T|_S; jede in Zeit T entscheidbare Sprache hat exakten Beobachtungsraum dim ≤ T+1 | BEWIESEN (Handbeweis); Mission: „theoretically supported“ | 77–81 | — | kurz |
| Lemma O6 | CLOSE(F,{δ_a},D) über ANF-Grad ≤ D: (i) Zeuge ∈ V_F, (ii) Ausgabebasis spannt genau V_F, (iii) ≤ M_D Einfügungen, ≤ 1+|A|·M_D Substitutionen, (iv) h(x)=(g_1(x),…,g_d(x)) erfüllt Quotientenkriterium, lineare Übergänge h(δ_a x)=C_a h(x), F=λ^T h | BEWIESEN (Handbeweis); VERIFIED-Skript (`closure.py`: Akkumulator k=3..6; Zähler: CLOSE gelingt gdw D ≥ n−1; 200 Zufallssysteme, 0 Abweichungen); Mission-Einwand (d=2 statt k+1) beantwortet: Agent modellierte anderes F, Neuberechnung k=3..8 d=k+1 | 88–111, 171–176 | — | schwer |
| O6 Gesamtkosten (Korrektur 2026-11-28) | O((1+|A|·M_D)(M_D·D·s·M_{rD}+M_D²)); die exportierte Form O(|A|·M_D(D·s·M_{rD}+M_D²)) ist inkonsistent (Faktor M_D und „1+“ fehlen) | Korrektur | 99–101 | — | n.a. |
| Zähler-Beobachtung | F∘δ⊕F=x_0x_1⋯x_{n−2} (Grad n−1) | BEWIESEN | 109–110 | — | decide |
| Lemma O7 | lineare kompositionale Abstraktion h:X→𝔽_q^k mit h(δ_a x)=C_a h(x), F=λ^T h: k ≥ d, k=d erreichbar; für Zähler ≥ 2^{n−1}+1 Koordinaten gegen n Bit nichtlinear | BEWIESEN (klassisch: Schützenberger, Fliess, Carlyle–Paz) | 124–130 | — | kurz |
| Lemma O8 | φ_0=x_0, φ_i=x_i⊕x_0x_1⋯x_{i−1}, δ=φ^{−1}Lφ (L zyklischer Shift), F=φ_{n−1}: d ≤ n, deg F=n−1, F(δ^t x)=φ_{(n−1+t) mod n}(x); Basis in O(n) auswertbar | BEWIESEN (Handbeweis); VERIFIED-Skript (`o8.py`, n=3..8) | 132–144 | — | decide (n=3..8) |
| §4 ungültige Claims | „Universal exact compression“, „Exact compression of universal computation impossible“, Alias-Block-Transition-System (Äquivalenz/Update/Exaktheit/Kosten nicht definiert) | nicht bewiesen / abgelehnt | 146–152 | — | n.a. |
| §5 Lücke | Basis von V_F mit poly Größe und poly Auswertung: für einzelne Läufe (O5, Lemma N) Frage nach kleinen Schaltkreisen, d.h. das Originalproblem | OFFEN | 154–160 | — | n.a. |

Schranken: log_q N ≤ d ≤ N; d=2^{n−1}+1 (Zähler); Tags b_min=⌈log₂ max_a q_a⌉; Kosten O6 s. o. Gegenbeispiele: Zähler (O2), Checksum-Gegenbeispiel (4 Zustände), Fasern {1,2,3},{4}. Korrekturen: Z. 58 (O4 „attained“), Z. 61–68 (O4*), Z. 99–101 (O6 Kosten); alle 2026-11-28. Verweise: Vorgänger T36, T37, T32, T29 Lemma A (sic: T38 stützt sich weiter auf „robust dynamics simulable“, vgl. Widerspruch bei T29/T33), T30, T31; Nachfolger T39.

## T39 — Transfer of an algebraic observable invariant to general bounded-depth circuits and to SAT
Datei: `/root/fruits/research/PNP-001/theory/T39-transfer-low-degree-invariant-to-sat-2026-11-18.md` (54 Z.; Komponenten klassisch (Razborov 1987, Smolensky 1987, Tseitin, Projektionen); Assemblage und explizite Projektion vom PI geprüft (proj.py); keine Neuheit; nicht im Ledger; Verifikation nach Iteration 9 angesetzt)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | invariant unter beliebiger nichtlinearer Komposition ist der approximative Grad (ε-Approximation über 𝔽_2) | Definition | 9–11 | — | n.a. |
| Theorem T39 | ∀d ∃c_d>0: jede Tiefe-d-AC⁰[⊕]-Schaltkreisfamilie, die CNF-SAT auf Kodierungen der Länge N entscheidet, hat Größe ≥ exp(c_d·(N/log²N)^{1/(2d)}) für unendlich viele N (superpolynomial) | BEWIESEN lt. Bericht (Zusammensetzung klassischer Sätze; eingeschränkte Klasse, kein NP⊄P/poly) | 13–17 | — | schwer |
| Step A (Razborov–Smolensky) | jeder Tiefe-d-AC⁰[⊕]-Schaltkreis der Größe s wird (1/10)-approximiert über 𝔽_2 durch Polynom vom Grad ≤ (C log s)^d | EXTERN-klassisch (Beweisskizze) | 21–25 | — | schwer |
| Step B (Smolensky) | MAJ_n hat keine (1/10)-Approximation über 𝔽_2 vom Grad o(√n); damit Größe für MAJ_n ≥ exp(Ω(n^{1/(2d)})) | EXTERN-klassisch | 26–28 | — | schwer |
| Step C (Projektion) | feste CNF G_n (Tseitin von Zählschaltkreis + Komparator, O(n log n) Klauseln) mit n Unit-Klausel-Slots; Φ_x ∈ SAT ⇔ MAJ_n(x)=1 | VERIFIED-Skript (`proj.py`, DPLL, alle x, n=1..9; 290 Klauseln bei n=9) | 29–32 | — | decide (n=1..9) |
| Step D | Tiefe-d-Schaltkreis der Größe S für SAT auf N=O(n log² n) ⇒ Tiefe-d-Schaltkreis der Größe ≤ S für MAJ_n | BEWIESEN (Assemblage) | 33–35 | — | n.a. |
| §4 Transfer | Invariante bleibt unter jedem Gatter der Klasse und unter Projektionen kontrolliert (SAT vollständig unter Projektionen, Immerman) | Bericht-Argument | 38–43 | — | n.a. |
| §4 Grenze | ACC⁰ (alle MOD_m-Gatter): keine bekannte Unterschranke für SAT; Williams/Murray–Williams NEXP ⊄ ACC⁰, NQP ⊄ ACC⁰; allgemeine Schaltkreise: beste explizite Schranke ≈ 3.1n−o(n) (Li–Yang 2022) | EXTERN | 41–43 | — | n.a. |
| Razborov–Rudich | jede Invariante dieser Art ist NATÜRLICH; bei exponentiell sicheren PRFs in P/poly nicht nützlich gegen P/poly; daher keine Hebung auf P/poly ohne nicht-natürliche Invariante (einzige bekannte: Williams, NEXP-artig) | EXTERN-Barriere | 44–50 | — | n.a. |

Schranken: Größe ≥ exp(c_d (N/log²N)^{1/(2d)}), Tiefe d fest, AC⁰[⊕], unendlich viele N. Gegenbeispiele/Korrekturen: keine. SAT-Tabellen: keine. Verweise: Vorgänger T38 (O6), T36 Lemma N, T23, T34 J5; Nachfolger T40.

## T40 — Single-use reachability in endlichen abelschen Gruppen: Coverage-Rekursion, exaktes Korrelationsgesetz, Exponenten-Dichotomie
Datei: `/root/fruits/research/PNP-001/theory/T40-subset-sum-coverage-correlation-exponent-dichotomy-2026-11-18.md` (194 Z.; PI-Beweise, Skriptprüfung in lab/exp5x; nicht im Ledger; adversariale Verifikation fehlt)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Theorem A | E\|R∩(R+g)\| = \|R\|²/n; E[q_{k+1}\|g_1..g_k] = q_k² | BEWIESEN (Handbeweis) + VERIFIED-Skript (exact.py, alle R in 6 Gruppen) | 34–38, 46 | — | decide (kleine G) |
| A1/A2 | E q_{k+1} = (E q_k)²+Var q_k; E q_k ≥ (1−1/n)^{2^k}; strikt für n≥3, k≥2; NICHT "Poisson-Schranke" | BEWIESEN + VERIFIED-Skript (11 Gruppen, k≤5) | 39–47 | — | decide |
| Theorem C | (S_{v_1..v_m}) gleichverteilt auf V(G^k); uniform auf G^m ⇔ Zeilen von V linear unabhängig über 𝔽_p für alle p\|exp(G) | BEWIESEN + VERIFIED-Skript (336 Fälle, 0 Abweichungen) | 49–55, 66–67 | — | decide (kleine Fälle) |
| C1 | je zwei verschiedene nichtleere Teilmengen: unabhängige uniforme Summen, jede Gruppe | BEWIESEN (Folgerung aus C) | 57–58 | — | kurz |
| C2 | Z-lineare Relationen binden in jeder Gruppe | BEWIESEN | 59 | — | kurz |
| C3 | Exponent 2: S_A+S_B=S_{A△B}; {1,2},{2,3},{1,3} abhängig genau wenn 2\|exp(G) | BEWIESEN | 60–61 | — | kurz |
| C3 (Zusatz) | "Korrelationsstruktur hängt nur von Primteilern von exp(G) ab" | WIDERLEGT / zurückgenommen 2026-11-28 (Gegenbeispiel Z/4 vs (Z/2)²: S12+S23−S13=2g_2) | 62 | — | n.a. |
| C4 | p > Hadamard-Schranke ⇒ 𝔽_p-Matroid = ℚ-Matroid; im Regime k≈log₂p versagt C4 | BEWIESEN (Bedingung) ; Lücke explizit notiert | 63–65 | — | schwer |
| Theorem D | E q_k ≤ (n−1)²/(n(2^k−1)); P(R_k≠G) ≤ (n−1)²/(2^k−1) | BEWIESEN (Chebyshev + C1) | 70–76 | — | kurz |
| Theorem E | (Z/2)^r: P(R_k=G)=Π_{j<r}(1−2^{j−k}); ½(s−s²/2) ≤ E q_k ≤ D-Schranke | BEWIESEN + VERIFIED-Skript (r=2,3, k≤5) | 77–92 | — | decide |
| E1–E3 | D bis Faktor 2+o(1) scharf; Poisson versagt um unbeschränkten Faktor in Exp. 2; Schwelle nicht universell | BEWIESEN (E1,E2) / Interpretation (E3) | 83–90 | — | n.a. |
| Ma–Tang Thm 1.2/Cor 1.3 | f(p) ≥ log₂p + (1/(2 log 2)+o(1)) log log p | EXTERN (Quelle lokal geprüft, arXiv 2602.05768v2) | 15–18 | — | n.a. |
| Erdős–Rényi 1965 | f(N) ≤ log₂N + (1/log 2+o(1)) log log N | EXTERN | 15 | — | n.a. |
| §5 Exp. 5 | 972 Zeilen, Seed 20261118; Schranken A2/D: 0 Verletzungen; (Z/2)^r 77/81 im CI; Beobachtungen zu Poisson, Small-/Digit-Basis | VERIFIED-Skript / empirische Beobachtung (kein Beweis) | 94–116 | — | n.a. |
| Lemma G | R_k(S)=⟨S⟩ für jede Folge ⇔ exp(G) ≤ 2 | BEWIESEN + VERIFIED-Skript (9 Gruppen, k≤3) | 119–123, 132 | — | decide |
| Theorem H | (Z/m)^r: m=2 in P; m≥3 NP-vollständig (X3C-3); unbeschränkte Mitgliedschaft t∈⟨S⟩ in P | BEWIESEN (Reduktion klassisch) + VERIFIED-Skript (450 Instanzen, 0 Fehler) | 124–133 | — | schwer (NP-Vollständigkeit); decide (Reduktion klein) |
| §7 Brown-Zertifikat | a_{i+1} ≤ 1+Σ_{j≤i} a_j und Σa ≥ n−1 ⇒ R_k=Z/n; Greedy-Decoder O(k) | BEWIESEN + VERIFIED-Skript (cert.py: 2507/6670 zertifiziert, 0 falsch) | 141–149 | — | kurz |
| §7 signiert | Babai-Rundung: ‖z‖₁ ≤ ½Σ‖b_i‖₁ | BEWIESEN/Skript (300 Instanzen, 0 Verletzungen); überträgt NICHT auf binär (1069 von 1196) | 150–155 | — | n.a. |
| §8 | Exakte Vorhersage ohne Enumeration: JA für Korrelationsstruktur, Momente, Exp. 2; NEIN universal; instanzspezifisch NP-vollständig bei exp(G)≥3 | Bericht-Antwort | 157–170 | — | n.a. |
| §8 offen | expliziter Poisson-Fehlerterm für Z/p im Fenster k=log₂p+O(log log p) | OFFEN | 169–170 | — | schwer |
| Verifikation It. 10 | FruitStack-Mission 80b3922a: "(A) refuted/(D) refuted" nicht bindend (kein Rechenbeleg der behaupteten Größe); Claims UNKNOWN | Bericht: Einwände nicht stichhaltig; T40 bleibt PI-Ergebnis ohne unabhängige Bestätigung | 183–194 | — | n.a. |

Schranken: A2 untere Schranke für E q_k; D obere Schranke (n−1)²/(2^k−1); Ma–Tang untere Schranke für Primzahlen. Gegenbeispiele: Z/4 vs (Z/2)² (C3-Zusatz). Korrekturen/Rücknahmen: C3-Zusatz zurückgenommen 2026-11-28. Zählgesetze: rank-Formel Theorem E. Verweise: T36 Addendum, T37, T38 (O6), T39, T41–T43.

## T41 — Modul- und Basiswechsel für positive 1-in-3-SAT-Filter; Farbfilter-Kriterium
Datei: `/root/fruits/research/PNP-001/theory/T41-modular-basis-change-1in3-and-filter-criterion-2026-11-18.md` (555 Z.; PI-Beweise + Eigentümer-Beweise mit PI-Rechenprüfung in lab/onein3; nicht im Ledger; Novelty-Vermerk Z. 354–358)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Thm CF (a–c) | ∃M: CD=MC ⇔ ker C ⊆ ker CD; Familie exakt ⇔ ker C D_a-invariant; minimale Kompression Rang d=dim span{c^T D_w} | BEWIESEN + VERIFIED-Skript (37 120 Fälle über 𝔽₂, 0 Abweichungen); = lineare Beobachtbarkeit (T38 Finding E/O7), keine neue Invariante | 8–21 | — | kurz |
| CF-Entscheidung | Farbfilter reproduzieren T38, kein Polynomialtransfer; Hypothese als eigene Richtung GESCHLOSSEN | Bericht-Urteil "DECISION: NO" | 27–28 | — | n.a. |
| D1 | C(φ)=2^{n−3m} Σ_{ω∈ker B} Π_j(3−2\|ω_j\|) | BEWIESEN + VERIFIED-Skript (400 Instanzen) ; Vorbehalt: 398/400 erfüllbar | 34–35, 52–57 | — | decide |
| D3 | C ≡ (−1)^n N₃(φ) (mod 3), NAE + Parität | BEWIESEN + VERIFIED-Skript (400) ; gleicher Vorbehalt | 37–43 | — | decide |
| Char. 5/7 | keine Vereinfachung der Gewichte | Bericht-Aussage | 44 | — | kurz |
| D4 | read-twice: C=#PM(G_φ); C mod 2 = det über 𝔽₂; planar exakt polynomiell (FKT) | BEWIESEN + VERIFIED-Skript (300); entspricht Björklund 2010 L4.2 | 46–55, 355–358 | — | decide |
| §3 Antworten 1–5 | char. 3 ändert Filter; Basiswechsel macht Kopplung affin, |ker B|=2^{3m−n}; D1/D3/D4 komponieren instanzweise; CRT braucht C mod p für ≈n/ln n Primzahlen (Uniformitätsbedingung 2026-11-28 ergänzt: ∀p∃A_p ⇏ ein Algorithmus) | Bericht-Antwort; Valiant-Verweise "from memory, check at source" = EXTERN ungeprüft | 59–75 | — | n.a. |
| §4 | fehlender Schritt: polynomielles C mod p für viele Primzahlen auf allgemeinen read≥3-Instanzen; RETAIN, narrowly; nichts folgt zu P vs NP | OFFEN | 77–86 | — | schwer |
| §5 ANF | ANF der 1-in-3-Indikatorfunktion x+y+z+xyz; #SAT mod 2=[x_1⋯x_n]Πf_j (300/300); Gadget-Suche OR: keines gefunden | VERIFIED-Skript; Härte damals OFFEN (durch §6 geklärt) | 88–102 | — | decide |
| Gadgets §6 | Konstanten, Komplement, Implikation, AND, OR (Korrektur 2026-11-18: l̄₂ → ū) | VERIFIED-Skript (gates.py, erschöpfend) | 105–113 | — | decide |
| Thm P | #pos-1-in-3 mod 2 ist ⊕P-vollständig (parsimonische Reduktion 3-CNF→1-in-3), ebenso mod jedes p; Konsequenz: det. poly. Algorithmus ⇒ ⊕P=P, NP⊆RP, PH⊆BPP | BEWIESEN (Handbeweis aus ⊕3SAT) + VERIFIED-Skript (300/300; Klarstellung 2026-11-19) | 114–129 | — | decide (kleine Instanzen); schwer (Vollständigkeit) |
| Thm T | C = #{x∈𝔽₃^n : Ax=1, x_i≠2} | BEWIESEN + VERIFIED-Skript (250) | 137–139, 132–136 | — | decide |
| §7 Formeln | mod 7/13/19-Formel 250/250; Kosten poly·3^{min(r,n−r)} ≤ 1.732^n (Dual-Reduktion bewiesen, nicht separat gerechnet) | VERIFIED-Skript / BEWIESEN (Reduktion) | 134–148 | — | decide |
| §7 offen | vollständige Gewichtsverteilung affiner ternärer Codes (0/1, Gewicht 3) zwischen den Polynomialfällen | OFFEN | 154–156 | — | schwer |
| §8 ML | C=2^n·ML(F)(½,…,½) (200/200); M1 Schwierigkeit sitzt in geteilten Variablen; M2 read-twice: Matching-Polynom (Pfaffian vs Permanente); M3 Mahajan–Saurabh–Tavenas nicht anwendbar | VERIFIED-Skript (M2: 100/100); VNP-Aussagen EXTERN ("check at source") | 158–182 | — | decide |
| Thm S | Translationssymmetrie: #Wörter ohne 2 = ohne 0 = ohne 1 = C; Wörter mit fehlendem Symbol = 3C | BEWIESEN + VERIFIED-Skript (200/200) | 192–194 | — | decide |
| §9 | C=(W₀−W₁)/3^r (300/300); O*(1.5296^n); W₀−W₁ ist MacWilliams-Bild, schließt keine Lücke | VERIFIED-Skript | 184–200 | — | decide |
| D5 (Owner) | Vorkommen ≤2: #SAT mod 2 = det B über 𝔽₂ (Caveat: nicht vorkommende Variable verdoppelt) | BEWIESEN (Eigentümer; PI-Re-check 700/700); = Björklund L4.2 | 205–212, 355–358 | — | decide |
| D6 (Owner) | #SAT mod 2 = Σ_{S⊆H, E_h disjunkt} det B[V∖U(S)] | BEWIESEN (Eigentümer; PI-Check 700/700) | 213–218 | — | decide |
| §10 read-3 reduction | ⊕P-vollständig für H-Variablen exakt 3× | UNVERIFIED (PI-Check unterbrochen) → später durch R3 ersetzt | 222–224 | — | n.a. |
| Thm R3 (Owner) | read ≤3: #P-vollständig, Parität ⊕P-vollständig, ≥4/11 Variablen genau 3× (Klarstellung 2026-11-19: d neue Kopien) | BEWIESEN (Eigentümer) + VERIFIED-Skript (150/150); zweite PI-Konstruktion read3.py: Ergebnis nicht festgehalten; Literaturverweis nicht geprüft | 226–241 | — | decide (Konstruktion) |
| §10c | C mod 2 = (Π_h(1+D_h))P(z)\|_{z=0}; sympy 120/120 | VERIFIED-Skript | 243–247 | — | decide |
| Thm PI (Owner) | #SAT mod 2 = [z_1⋯z_m] det(I+diag(z)B)Π(1+z_{E_h}) | BEWIESEN (Eigentümer) + VERIFIED-Skript (150/150) | 256–259 | — | decide |
| §11 char-2 | ∂_i²=0, Waring-Zerlegungen in Potenzen linearer Derivationen unmöglich; 𝔽₂[(ℤ/2)^m] lokaler Ring ⇒ Fourier-Weg strukturell zu | BEWIESEN (elementar) ; arXiv:2512.13805 nicht anwendbar | 261–273 | — | kurz |
| §11 abgelehnt | Waring-Rang-Schranke, "Scheitern von 4 Methoden", Gurvits, Matchgate-Dichotomie-Folgerung | WIDERLEGT/abgelehnt (externer Bericht) | 274–279 | — | n.a. |
| Lemma L | P(B+diag z)Q=B'+diag(σz) ⇒ P Permutation, Q=Pᵀ | BEWIESEN (elementar, nicht im Ledger) | 284–292 | — | kurz |
| §13 Reynolds | Vorzeichen-Reynolds-Projektion vernichtet F trotz Parität 1; über 𝔽₂ nicht definiert | WIDERLEGT (Gegenbeispiel) | 295–297 | — | n.a. |
| Thm FP (Owner) | 2-Gruppe: #SAT ≡ #Fix_G ≡ #SAT(φ/G) mod 2; Präprozessierung c_v∈{1,2,3} | BEWIESEN + VERIFIED-Skript (151/151; 124/124 D5-Pfad) ; Gruppe muss gegeben sein | 303–324 | — | decide |
| Lemma TW / Thm TW-class | identische Inzidenzspalten ⇒ Automorphismus; Prozedur (Propagation+Twin-Regel) polynomiell; Parität exakt | BEWIESEN (Eigentümer) + VERIFIED-Skript (178/178); Konfluenz NICHT bewiesen; Isolation nicht geprüft | 327–352 | — | decide |
| §14 Planarität | Moore–Robson / Cai–Fan: planar read-3 schwer; Hadamard-Signaturen EXACT1₃↦[3,1,−1,−3] (Parität verletzt) | EXTERN (nicht geprüft) ; Signaturrechnung VERIFIED-Skript | 363–372 | — | decide (Signatur) |
| §14 Heuristik | "Koeffizienten kürzen sich mod 2 im Quotienten" | WIDERLEGT (E(u,u,v) Gegenbeispiel) | 373–375 | — | n.a. |
| §14b | EQ₄ verletzt Grassmann–Plücker; Würfel-Beispiel #SAT=0, 9 Matchings; externer 18-Variablen-Prototyp nicht verwendbar | Gegenbeispiele (PI-Check ✓); Prototyp abgelehnt | 381–397 | — | decide |
| §13c AUT-2 / MOD-P | Aut polynomiell (Luks, Kantor), Sylow-2-Quotient; MOD-P für p-Gruppen | EXTERN-Literatur + VERIFIED-Skript (285/285, 81/81, 283/283); Novelty: Komposition bekannter Resultate | 409–432 | — | decide |
| §14c/§14d extern | HolographicMatchgateVerifier und Cayley-Miner: Defekte, nicht akzeptiert | WIDERLEGT/abgelehnt | 434–460 | — | n.a. |
| §14d Gleichheitsregel | E(a,b,c)∧E(a,b,d) ⇔ E(a,b,c)∧(c=d); erhält exakten Zählwert | BEWIESEN + VERIFIED (16 Belegungen) | 443–446 | — | decide |
| GL2-NoGo (Owner) | kein T∈GL₂(ℂ) macht T^{⊗4}F parität-gestützt | BEWIESEN (Eigentümer) + PI Gröbner {1} (Skript) ; Scope eng | 447–453 | — | decide (Gröbner) |
| MG-3 (Owner) | keine einheitliche GL₂-Basis macht EXACT1₃ und EQ_d (d≥3) planare Matchgates; scharf bei d=2 | BEWIESEN (Eigentümer; unabhängiger Review 2026-11-20: "proved as now stated"); Kandidat fürs Beweisregister, Ledger erst nach It. 11 oder Review | 467–505, 549–555 | — | decide (Gröbner d=3,4,5), kurz (Handbeweis) |
| Propagation | lokale Regeln SOUND aber INCOMPLETE (x_0=0 Gegenbeispiel) | Gegenbeispiel (PI ✓) | 485–488 | — | decide |
| §14f Solver | matchgate_miner.py: SOLVER-VALIDATED and CERTIFIED (mg_certify.py + mg_verify.py, Tamper-Tests) | VERIFIED-Skript ; MGI-Vollständigkeit = EXTERN (Cai–Gorenstein) | 507–547 | — | n.a. |

Schranken: Kosten O*(1.5296^n) (§9), poly·3^{min(r,n−r)} (§7), 2^{|H|}-Faktor (D6). Gegenbeispiele: Reynolds (F=x+y+z+xyz), E(u,u,v), EQ₄ (GP), Würfel-System, Propagations-Unvollständigkeit. Korrekturen/Rücknahmen: OR-Gadget ū (2026-11-18), Klarstellungen 2026-11-19 (Thm P Konstante, §10b d Kopien), CRT-Uniformität 2026-11-28, MG-3 Aussage präzisiert 2026-11-20. SAT-Tabellen: keine eigenständigen Tabellen, nur Prüfzähler (z. B. 178/178, 283/283). Verweise: T36 Lemma N, T38 (O1–O8, Finding E), T39, T40, T42–T45; protocol/NOVELTY-AUDIT-T41.md; Björklund STACS 2010.

## T42 — CRT für Subset Sum: separat vs gemeinsam vs exakt; Rolle der Idempotenten
Datei: `/root/fruits/research/PNP-001/theory/T42-crt-subset-sum-separate-joint-exact-idempotents-2026-11-18.md` (66 Z.; PI-Beweise + lab/crt/crt.py, seed 20261118; nicht im Ledger)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Def. SEP/JOINT/EXACT | EXACT ⇒ JOINT ⇒ SEP | unmittelbar (Definition/Hierarchie); VERIFIED-Skript: 0 Verletzungen | 6–10, 39 | — | kurz |
| Thm J | M > max(t, Σw−t) ⇒ JOINT ⇔ EXACT; JOINT-Falsch-Positiv ⇔ t keine Teilsumme UND ∃ Teilsumme s≠t mit M\|(s−t) (Korrektur 2026-11-28: bloße modulare Kollision ist keine Fehlentscheidung) | BEWIESEN (Handbeweis); VERIFIED-Skript (0 Falsch-Positive bei M>Σw) | 13–15, 51–52 | — | kurz |
| Thm I | SEP ⇔ ∃x∈E^n: Σx_i w_i ≡ t (mod M), E=Idempotente; JOINT ⇔ x∈{0,1}^n | BEWIESEN + VERIFIED-Skript (60 Instanzen, erschöpfend über E^n, 0 Abweichungen) | 16–21, 38 | — | decide |
| Folgerung | Lücke SEP∖JOINT = Instanzen mit nichttrivialem Idempotenten; keine Größenbedingung an M macht SEP korrekt | BEWIESEN (aus Thm I/J) | 22–24 | — | n.a. |
| Gegenbeispiel | w=(1,4), t=2, Primzahlen {2,3}, M=6>Σw=5: SEP gilt, JOINT und EXACT nicht | Gegenbeispiel (erschöpfende Suche) | 25–31 | — | decide |
| Thm K | Kosten: SEP Θ(nΣp_j), JOINT Θ(nM), EXACT Θ(nΣw); JOINT mod M ist NP-vollständig bei binär kodiertem M | BEWIESEN (Aufwand der Bitset-DP) ; NP-Vollständigkeit klassisch | 32–35 | — | n.a. |
| §3 Tabelle | 7200 Paare, n∈{8,12,16,20}: SEP-Falsch-Positive 250–266/285 je ρ; JOINT 175/285 (ρ=0.01) bis 0 (ρ≥1); bei M>Σw SEP 1097/1221 | VERIFIED-Skript / empirisch (Implementierung, keine untere Schranke) | 37–58 | — | n.a. |
| §4 | Zählwert mod p_j per CRT exakt, sobald Πp_j > C_max; gemeinsamer Zeuge exakt sobald M>max(t,Σw−t); offen: effizienter globaler Zählwert/Zeuge je Modul; nichts zu P vs NP | Bericht-Platzierung; OFFEN | 60–66 | — | n.a. |

Schranken: M>max(t,Σw−t) für JOINT=EXACT. Gegenbeispiele: w=(1,4), t=2, M=6; w=(1,2) (Z. 14, Korrektur 2026-11-28). SAT-Tabellen: Falsch-Positiv-Tabelle nach ρ=M/Σw (Z. 42–49). Verweise: T40, T41 (globaler Zählwert vs Lösungsmengen).

## T43 — Was folgt aus T40/T41 für ALLE Polynomialzeit-Algorithmen; fehlende Brücke
Datei: `/root/fruits/research/PNP-001/theory/T43-bridge-from-T40-T41-to-all-polynomial-time-algorithms-2026-11-18.md` (66 Z.; PI-Strukturanalyse, keine neue Rechnung)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §0 Korrekturen | SAT∉P/poly ⇒ P≠NP, Umkehrung unbekannt; exakt äquivalent: SAT nicht P-uniform polynomiell (T36 Lemma N); "Invariante existiert ⇔ P≠NP" stammt aus externem Text | Korrektur | 8–10 | — | n.a. |
| §0 Mishra–Santhanam | 4n−O(log n) über B₂ (ECCC 2026) | EXTERN, Eigentümer-berichtet, unverifiziert (PI fand Quelle nicht); T39/T3 unverändert | 11–13 | — | n.a. |
| §1 | Unbedingt folgt über alle Polynomialzeit-Algorithmen: nichts (T40/T41 = Identitäten, Klassen-Algorithmen, Vollständigkeitsresultate) | Bericht-Urteil | 15–20 | — | n.a. |
| C1 | Alg. für Parität pos. 1-in-3 mit ≤3 Vorkommen ⇒ ⊕P=P, NP⊆RP, PH⊆BPP | BEDINGT (aus Thm P, R3 + Valiant–Vazirani, Toda) | 23–25 | — | n.a. |
| C2 | Zählversion ⇒ FP=#P | BEDINGT | 26 | — | n.a. |
| C3 | Grenze Vorkommen 2/3 scharf; Folgerung "Algorithmus muss genau an read-3-Gadgets scheitern" | Teil WIDERRUFEN (durchgestrichen 2026-11-28; nur unterschiedliche Klassifikation bewiesen) | 27 | — | n.a. |
| Williams | wenn Circuit-SAT in 2^n/n^{ω(1)} ⇒ NEXP⊄P/poly; ACC⁰-Varianten (2011; Murray–Williams 2018 NQP⊄ACC⁰) | EXTERN (laut Bericht "verbatim at source prüfen") | 30–34 | — | n.a. |
| Lemma B | jeder fan-in-2-Schaltkreis C (n Eingänge, s Gatter) → pos. 1-in-3-Formel φ_C, poly(s), ≤3 Vorkommen, O(s) Variablen, Eingang-Menge X, genau eine Fortsetzung wenn C(x)=1 | BEWIESEN (direkte Komposition der Gadgets §6/§10b); Gadget-Korrektheit VERIFIED-Skript (T41) | 35–44 | — | decide (kleine C) |
| Brücke | Alg. für Erfüllbarkeit mit funktionalem Backdoor X in 2^n/n^{ω(1)}·poly ⇒ NEXP⊄P/poly (nicht P≠NP) | BEDINGT / OFFEN (präzise Brücke) | 45–52 | — | schwer |
| §4 | Brücke für P≠NP selbst: P-uniforme Variante der algorithmischen Methode mit Diagonalisierung in NP; keine bekannt | OFFEN | 54–58 | — | schwer |
| Q-BD | Backdoor-Frage: trivial 2^n·poly; jede ω(1)-Ersparnis in der Basis ist die Williams-Brücke | OFFEN (Hypothese, kein Beweis); T41-Werkzeuge Kandidaten, "must be proved, not tested" | 60–66 | — | schwer |

Schranken: keine neuen; Williams-Schwelle 2^n/n^{ω(1)}. Gegenbeispiele: keine. Korrekturen/Rücknahmen: C3-Satz durchgestrichen 2026-11-28. Verweise: T34 J5, T36 Lemma N, T39, T40, T41 (§6, §10b).

## T44 — Slice-Transfer und Charakteristik-3-Zerlegung von positivem 1-in-3-SAT
Datei: `/root/fruits/research/PNP-001/theory/T44-slice-transfer-and-char3-decomposition-2026-11-18.md` (123 Z.; Direktor-Untersuchung, Skripte lab/slice/; PlumMe-Kritik Z. 114–123; analytische Re-Herleitung 2026-11-28 Z. 97–104)

Lean-Hinweis: Lemma C1 trägt laut Bericht Z. 57 "FORMALLY VERIFIED – Lean 4.35, theorem one_in_three_two_value, axioms propext+Quot.sound, lab run 454de9fe…, sha256 8ae41a9d…". Die Lean-Datei liegt NICHT unter `formal/**` (nur in lab-Artefakten/Snapshot, rg-Treffer: `/root/fruits/research/PNP-001/checkpoints/snapshot-20261122-1048/…`). Spalte Lean daher: "Bericht: ja (außerhalb formal/)".

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | Evidenz (D-011..D-016) beschränkt sich auf Modell-Sätze/endliche Rechnungen; nur D-012/D-015/T41 beschreiben das Problem, alle zeigen auf Char. 3 | Bewertung | 10–18 | — | n.a. |
| Lemma S1 | Padding: n ≥ n'+3m ⇒ Gewicht-m-Eingaben enthalten jede pos. 1-in-3-Instanz mit ≤m Klauseln; {g_{n,m}} coNP-hart | BEWIESEN (elementar; analytisch re-hergeleitet 2026-11-28) | 23–25, 97–98 | — | kurz |
| Thm S2 | Berkowitz 1982: Slice: monotone und allgemeine Schaltkreisgröße polynomiell verwandt; superpolynomielle monotone Schranke für g_{n,m} ⇒ P≠NP (äquivalente Umformulierung) | EXTERN (zitiert, nicht neu bewiesen) | 27–30 | — | n.a. |
| Lemma S3 | mSP_F(g) ≤ SP_F(g)·T + 2T' für Slices; Korollar: Schranke für mSP_GF(p) ⇒ coNP ⊄ Mod_pL/poly (schwächer als P≠NP) | BEWIESEN (hergeleitet; Neuheit ungeprüft, wohl Folklore); Kompositionsschritt nach Kritik ergänzt | 32–42, 99, 115–121 | — | schwer |
| Lemma S4 | über |F|>N: SP_F(g) ≥ (mSP_F(g)−2N)/(N−1); jede mSP-Schranke O(N) (D-013: N+1; D-014f) wird vernichtet | BEWIESEN | 44–46 | — | kurz |
| Lemma S5 | Natürliche Beweise für Gal-Programm: Gal-Konstruktion in 2^{O(N)} ⇒ natürlich ⇒ unter PRF-in-NC¹ mit 2^{N^ε}-Sicherheit nicht existent | BEDINGT (konditional; Annahme Razborov–Rudich/Naor–Reingold explizit) | 48–53, 118 | — | n.a. |
| Lemma C1 (Zwei-Wert-Kriterium) | j im Kern jeder 3-uniformen Klauselmatrix über GF(3); S erfüllbar ⇔ Sol_3(S) enthält Vektor mit ≤2 verschiedenen Werten | BEWIESEN; VERIFIED-Skript (n=5 alle 1024, 3000 zufällig n=6, 1500 n=7); Lean-verifiziert lt. Bericht (2026-11-19) | 56–61 | Bericht: ja (außerhalb formal/) | decide (kleine n) |
| Cor. C2 | f_n = INCONS_n OR M_n; mSP_GF(3)(M_n) ≥ mSP_GF(3)(f_n) − N (Lokalisierung); Umkehrung NICHT behauptet (Referee-Korrektur) | BEWIESEN | 63–67, 117–119 | — | kurz |
| Lemma C3 | Klauselzeilen eines minimalen GAP-Kerns sind linear unabhängig über GF(3) | BEWIESEN | 69–71 | — | kurz |
| Cor. C4 | minimaler GAP-Kern hat ≤ n−1 Klauseln; dim Sol_3(S)=n−\|S\|≥1 | BEWIESEN | 72–74 | — | kurz |
| Tabelle exakte Daten | n=5: 0 GAP (=D-012); n=6: 1350 von 988 837 UNSAT, 900 minimale Kerne (Größe 5, dim 1; Bahnen 360/360/180); n=7: 62 370 Kerne (8 190 Größe 5, 54 180 Größe 6) | VERIFIED-Skript (gespeicherte Enumerationswerte; 2026-11-28 nur Arithmetik 360+360+180=900 und 8190+54180=62370 nachgerechnet, Zählwerte NICHT neu berechnet) | 76–81, 102–103 | — | decide (n=5,6,7 Enumeration) |
| D-013-Obstruktion | GAP_n ≠ ∅ für n ≥ 6 (GF(3)); C1–C4 sagen, WAS die Obstruktion ist | Bericht-Aussage | 81 | — | n.a. |
| Hypothese "starre Gerade" | jeder minimale Kern hat 1-dimensionale Lösungsmenge | WIDERLEGT (n=7: alle 8 190 Größe-5-Kerne haben dim 2) ; Rigidität war n=6-Artefakt | 83–84 | — | n.a. |
| §4 | Bewiesen: Slice-Umformulierung (S1,S2), S3/S4, Zerlegung C1–C4, alle PNP-001-Schranken O(N) vernichtet, generische Gal-Konstruktionen blockiert (S5 bedingt). Nicht bewiesen: jede superpolynomielle Schranke | Bericht-Bilanz | 86–95 | — | n.a. |
| Q-T44 | Gal-Matrix aus M_n-Kernen × Maxterms: Verhältnis > N bei n=6,7? Wachstum? | OFFEN (Hypothese); Kandidat-Prüfung ohne Prädiktionstabelle | 106–112 | — | decide (n=6,7) |
| §6 Kritik | Haiku: S1 gültig, S3 Kompositionsschritt ergänzt, S5 "INVALID" abgelehnt (Missverständnis), C1/C2 gültig; Gemma: S3-, C1-Einwände abgelehnt, S2 bestätigt | Kritik-Bewertung (KI-Kritik, kein Beweis) | 114–123 | — | n.a. |

Schranken: S4-Verlust (SP ≥ (mSP−2N)/(N−1)); mSP(M_n) ≥ mSP(f_n)−N; Kernklauselzahl ≤ n−1. Gegenbeispiele: "rigide Gerade" (n=7). Korrekturen: "differ by at most N" → einseitig (Referee), UNSAT coNP-vollständig (Wortlaut S1), 2026-11-28 Re-Herleitung (keine Prämisse von T44 von korrigierten e*, T6, T29, T52 abhängig). SAT-Tabellen/Zählgesetze: Kernzahlen n=5,6,7 (Z. 77–80). Verweise: D-010..D-016 (Proofbook), T41, T45, T39 (S5), Berkowitz 1982, Karchmer–Wigderson.

## T45 — Exaktes Transferlemma, D-013-Transferurteil, Bedingungen an eine Unterschranken-Invariante
Datei: `/root/fruits/research/PNP-001/theory/T45-transfer-lemma-d013-verdict-invariant-conditions-2026-11-18.md` (117 Z.; Direktor, Skript lab/transfer/p4_control.py; PlumMe-Kritik Z. 98–109; Selbstkorrektur Z. 111–117)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Lemma T1 | L={erfüllbare pos. 1-in-3-Instanzen} NP-vollständig (Schaefer 1978); Instanzen mit n≤3m Variablen → F_n, N=C(n,3)≤(3m)³; F_n(x)=1−[x∈L] | BEWIESEN (Standardbausteine zitiert) | 8–11 | — | kurz |
| Lemma T2 | P≠NP ⇔ kein Polynomialzeit-Alg. für F_n | BEWIESEN | 12–13 | — | kurz |
| Lemma T3 | P=NP ⇒ ∃c: S(F_n) ≤ N^c+c; Kontraposition: ∀c ∃n S(F_n)>N^c+c ⇒ P≠NP; "n^{log n} für alle n≥n_0" hinreichend, stärker als nötig | BEWIESEN (Pippenger–Fischer zitiert) | 14–17 | — | kurz |
| Lemma T4 | solche Schranke ⇒ coNP⊄P/poly, äquivalent NP⊄P/poly; hinreichend, NICHT notwendig für P≠NP | BEWIESEN | 18–20 | — | kurz |
| Lemma T5 | L∈P ⇔ P-uniforme poly. Schaltkreise; superpolynomielle Schranke gegen P-uniforme Schaltkreise ⇔ P≠NP | BEWIESEN | 21–22 | — | kurz |
| §2 Owner-Formel | S(f) ≥ log₂ D_k(f) − 1 wahr, aber ≤ r−1 ≤ N−1 für jedes f, k: Methode nie über linear; Nechiporuk-Analogon O(N²/log N) | BEWIESEN (Formel/Kappung); Nechiporuk-Kappung nur zitiert, nicht neu bewiesen | 24–30, 108 | — | kurz |
| §3 (a) | D-013 schließt ideale (Matroid-Port-)Schemata aus: mSP_F(F_n) ≥ N+1; nichts über Schaltkreise | Bericht-Aussage (D-013) | 33–35 | — | n.a. |
| §3 (b)–(d) | P4=ab∣bc∣cd: S=4, mSP=5; Restriktionstransfer gültig aber schwach (S(F_n)≥4); Direktsummen-Verstärkung beweisbar linear O(N) | BEWIESEN | 36–42 | — | decide (P4) / kurz |
| §3 (e) Kontrolle | 2-SAT auf 3 Variablen enthält P4-Minor ⇒ D-013-Obstruktion tritt in 2-SAT (in P) auf; UNSAT-Clutter kein Matroid-Port für n≥3 | VERIFIED-Skript (p4_control.py) + Handprüfung; PlumMe Claim C gültig (alle 16 Teilmengen) | 43–48, 103–104 | — | decide |
| VERDICT | "Nicht Matroid-Port" gilt für NL-vollständiges 2-SAT ⇒ keine superpolynomielle Schaltkreisschranke folgt; D-013 als Beweisroute zurückgezogen (Satz bleibt). Korrektur 2026-11-28: "lineare Schaltkreisgröße" für 2-SAT nicht hergeleitet (linearer Graphalgorithmus ≠ linearer Boolescher Schaltkreis) | Teil WIDERRUFEN/korrigiert 2026-11-28 | 49–51 | — | n.a. |
| §3 (f) | nur Restriktionsmonotonie von S überlebt beliebige Gatter | Bericht-Aussage | 52–54 | — | n.a. |
| R1–R5 | Bedingungen an Invariante Φ: Soundness, jenseits Zählen, jenseits fester Minoren, Kontrollen (2-SAT, XOR-SAT), natürliche Beweise | Herleitung (Definitionen) | 56–64 | — | n.a. |
| Kandidatentabelle | D_k tot; D-013 tot; Gal-Rang kein Schaltkreisweg; D-010e endliche Daten; D-016a–j tot; mSP-Slices offen; monotone Slice-Größe offen = äquivalent zum Problem | Bericht-Bewertung | 65–73 | — | n.a. |
| Conjecture K | "Nicht-Port (D-013-Obstruktion) ⇒ Berechnungshärte von UNSAT" | WIDERLEGT (2-SAT-Gegenbeispiel, P4 bei n=3) | 78–84 | — | n.a. |
| Lemma L* | T44-Zerlegung hat für 2-SAT kein exponentiell wachsendes Residuum | OFFEN → ZURÜCKGEZOGEN (Selbstkorrektur §8: Minterm-Anzahl ist kein Komplexitätsmaß, erfüllt R1 nicht) | 86–96, 111–117 | — | n.a. |
| §7 Kritik | Claims A–E gültig; Gemmas "NL⊆DET⊆Mod_pL" ABGELEHNT (DET⊆Mod_pL nicht bekannt), UL-Argument bleibt; beste Schranke ≈3n für unbeschränkte fan-in-2-Schaltkreise | Kritik-Bewertung; Literaturstand EXTERN | 98–109 | — | n.a. |

Schranken: S(f) ≥ log₂D_k−1 gekappt bei N−1; Direktsummen O(N); beste bekannte allgemeine Schranke ≈3n. Gegenbeispiele: 2-SAT P4-Witness (3 Variablen, Z. 43–48). Korrekturen/Rücknahmen: 2-SAT-Schaltkreisgröße (2026-11-28), L* zurückgezogen (§8), Conjecture K widerlegt. Verweise: T44, T36 Lemma N, T39, D-010..D-016.

---

# Schlussliste A — WIDERLEGT / zurückgenommene / korrigierte Aussagen im Block T0–T45
(Status wie im jeweiligen Bericht; Details und Zeilen in den Abschnitten oben.)

- T1: Scope-Korrekturen (Abschnitt T1).
- T3: §4, §12 und LIMITATION_ESTABLISHED zur Magnification zurückgenommen/korrigiert; Anti-Checker (extern) abgelehnt.
- T4: Zeile-91-Behauptung, "kein vorzeichenfreier Kern", PP-Argument, Claims B/C.
- T6: Z2-Interpretation; "Normalisierung stellt konstanten Abstand wieder her".
- T7: Ω(n²) über perm².
- T9: Rechteck-c=2-Behauptung, allgemeine Schranke n²−⌈3n/2⌉, Schluss "nur zusammenhängender Punkt kann 14 übersteigen".
- T13: Treewidth-Notwendigkeit; Low-Waring-Rang-Behauptungen.
- T19: Reznick-Cap für Koszul.
- T20: H1 und Torus-Invarianz-Begründung.
- T25: Random-4-CNF-Expander-Behauptung.
- T26: Umkehr-Kandidat (e).
- T28: T_evaluate-Schritt.
- T29: Result 3, universelle Annealing-Behauptung, Lemma A (NICHT bewiesen), S2, Zeitregularitäts-Gegenbeispiel.
- T31: Tensorbreite ⇒ schwer.
- T32: E1-Clustering-Behauptung.
- T33: I4 und I5.
- T36: μ1–μ4, Grok C(S), Gemini-Beweis, Grok Block-Nerode.
- T37: Grok-Charaktersumme.
- T38: O4 "attained".
- T40: C3-Zusatz "Korrelationsstruktur hängt nur von Primteilern von exp(G) ab" (Gegenbeispiel Z/4 vs (Z/2)², zurückgenommen 2026-11-28, Z. 62); FruitStack-"refuted"-Einwände gegen (A),(D) nicht bindend (Z. 183–192).
- T41: Reynolds-Projektion (Z. 295–297); Heuristik "Koeffizienten kürzen sich mod 2" (Z. 373–375); abgelehnte externe Berichtsaussagen (Waring-Rang, Gurvits, Matchgate-Dichotomie; Z. 274–279); externe Module (ALMA-Harness, HolographicMatchgateVerifier, Cayley-Miner, super_signature_certifier; Z. 298–302, 434–460, 489–490); OR-Gadget-Transkriptionsfehler (l̄₂→ū) und Klarstellungen 2026-11-19; CRT-Uniformitätsbedingung 2026-11-28 (Z. 68).
- T42: Theorem J korrigiert 2026-11-28 (bloße modulare Kollision ist kein JOINT-Falsch-Positiv, Z. 14).
- T43: C3-Folgerung "Algorithmus muss genau an read-3-Gadgets scheitern" durchgestrichen 2026-11-28 (Z. 27); Mishra–Santhanam-4n-Schranke unverifiziert (Z. 11–13).
- T44: Hypothese "jeder minimale Kern hat rigide 1-dim. Lösungsmenge" WIDERLEGT (n=7, Z. 83–84); Entwurf "differ by at most N" korrigiert (Z. 67, 117–119).
- T45: Conjecture K WIDERLEGT (Z. 78–84); L* zurückgezogen (Z. 111–117); "lineare Größe für 2-SAT" korrigiert 2026-11-28 (Z. 49); Gemma-Einwand "NL⊆DET⊆Mod_pL" abgelehnt (Z. 105–107); D-013 als Beweisroute zurückgezogen, Satz bleibt (Z. 51).
- T39 (keine Rücknahmen). T10: ELSW-C4-Diskrepanz (6n³/m vs n³/(6m)) ungelöst, keine Rücknahme.

# Schlussliste B — DO-NOT-RE-ATTACK / negatives Wissen im Block T0–T45
- T3 §8 Ledger-Aktion (teilweise durch §13 zurückgenommen).
- T4: NK-T4-1 und NK-T4-2 ("nicht ohne neue Idee erneut erkunden").
- T6: O2 zurückgestellt, nicht widerlegt (kein DO-NOT-RE-ATTACK im strengen Sinn).
- T41: Farbfilter als eigene Richtung GESCHLOSSEN (Z. 27–28); Failure of four evaluation methods ist kein Härtezertifikat (Z. 276); kein Quotient→Pfaffian-Automatismus (Z. 381–405).
- T45: D-013/Nicht-Port als Beweisroute RETIRED (Z. 49–51); Conjecture K widerlegt (Z. 83–84); Zähl-/Minterm-Kriterien (L*, D_k) nicht als Invariante (Z. 28–30, 111–117).
- Ein formal als "DO-NOT-RE-ATTACK" etikettierter Vermerk wurde in T40–T45 nicht gefunden; obige Punkte sind funktional äquivalent (Bericht verwendet "CLOSED", "RETIRED", "dead").
