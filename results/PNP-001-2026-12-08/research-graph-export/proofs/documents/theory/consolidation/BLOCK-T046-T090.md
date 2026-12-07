# BLOCK T046–T090 — Konsolidierung vorhandener Berichte (reine Sammlung, keine neue Mathematik)

Quelle: /root/fruits/research/PNP-001/theory/T<N>-*.md, Owner-Mandate /root/contracts/T76-REPAIR-OWNER-2026-11-29.md, T88-…, T89-….
Statusvokabular wie im Auftrag; "CLAIMED" = Bericht-Kopfstatus "CLAIMED (Claude family only)". Skript-Verifikation = VERIFIED-Skript.
Lean-Bestand T<=272 geprüft: /root/fruits/research/PNP-001/formal/** (acc0l3, cutrank, uliccl, temporal/*, wstar/*, exactone). Zeilennummern = Zeilen der jeweiligen Berichtsdatei.
Lean-Kandidat: decide = endliche Entscheidbarkeit; kurz = kurzer Beweis; schwer = langer/abhängiger Beweis; n.a. = nicht formalisierbar (Meta/extern/Literatur).

## T46 — Learning from a refutation: what the matroid-port property actually measures (theory/T46-learning-from-a-refutation-port-vs-affine-2026-11-18.md)

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| T46 §1 | Ursprüngliche Aussage (K, implizit seit D-011): "failure to be a matroid port (D-013 obstruction) indicates computational hardness" | WIDERLEGT (durch §3) | 6 | — | n.a. |
| T46 §3 (D-020) | 2-SAT n=3 hat P4-Minor, ist Nicht-Port für alle n>=3, liegt aber in P | Gegenbeispiel (BEWIESEN lt. Bericht-Tabelle: P4-Zertifikat; nicht weiter ausgewiesen: unklar ob Skript) | 7, 20 | — | decide (P4-Minor endlich) |
| T46 §5 H_aff "if" | Für Boolesche Sprache G mit nichttrivialem UNSAT: sind alle Relationen GF(2)-affin (abgeschlossen unter x^y^z), so ist UNSAT_n(G) für alle n ein Matroid-Port (UNSAT = GF(2)-Inkonsistenz = ideales GF(2)-monotones Span-Programm) | BEWIESEN lt. Bericht ("proved") | 14-15 | — | kurz |
| T46 §5 H_aff "only if" | Nicht-affine Relation => UNSAT_n(G) nicht für alle n Port | OFFEN (Vermutung) | 15 | — | schwer |
| T46 §5 | 1-in-3: GF(3)-affine Beschreibung exakt für n<=5 <=> Port für n<=5 | lt. Bericht (D-012, T44) – Status nicht eigens markiert: unklar | 16 | — | decide |
| T46 §6 Tabelle | XOR-3/XOR-2 (n=4) kein P4; 2-SAT, Horn, dual Horn (n=3) P4; 1-in-3 Port n<=5, P4-Typ n>=6 (D-013); NAE-3 kein P4 bei n=5, n=6 unklar (428 minimale UNSAT-Mengen, alle Größe 10); C0/C1/NAND3 P4 bei n=3 (Kandidat widerlegt) | VERIFIED-Skript (Skripte lab/transfer/p4_control.py, port_vs_polymorphism.py, nand3_candidate.py, lab/ports/nae6_port.py); Zeile 3-4 | 17-25 | — | decide |
| T46 §7 | Matroid-Port-Eigenschaft ist algebraischer Affinitätsdetektor, orthogonal zur P/NP-c-Trennung (Schaefer); Relevanz für P!=NP "NEGATIVE but precise" | Interpretation lt. Bericht; H_aff "survives every test" | 29-31 | — | n.a. |

- Schranken: keine quantitativen.
- Gegenbeispiele: 2-SAT n=3 (P4-Minor, P-Problem, Nicht-Port); NAND3-Kandidat (Referee) durch P4 bei n=3 widerlegt (Zeile 25).
- Korrekturen/Rücknahmen: "Port-Failure => Härte" (K, seit D-011, D-013 Programm) zurückgenommen (Z. 6-8). Gemma-Behauptung "port preserved under pp-definitions" als UNSUPPORTED verworfen (Z. 27-28).
- SAT-Tabellen/Zählgesetze: Tabelle §6 (Z. 18-25); 428 minimale UNSAT-Mengen NAE-3 n=6 alle Größe 10.
- Vorgänger: D-011..D-013, D-008, D-012, D-020, T44. Nachfolger: nicht genannt.
- DO-NOT-RE-ATTACK: nicht wörtlich vermerkt; implizit "Port-Failure als Härtemaß" aufgegeben.

## T47 — Escalating graph vs computation graph: "What if it is not a stream?" (theory/T47-graphs-what-if-not-a-stream-2026-11-21.md)

Kopf: Z. 5-6 "Nothing here is PROVED. P != NP is not claimed." Labels [Q] Quelle gelesen, [G] Erinnerung, [E] Direktor-Inferenz.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| T47 §1 S1-S4 | Vier Berechnungsformen für search-MCSP^A[s]: S1 Pfad/lex (MMW Thm 1.3/1.5 => P!=NP), S2 eskalierender Graph (=S1 bis auf poly, [E,CLAIMED] EGC-001), S3 TISP (CJW Thm 1.2 => NP not in Circuit[n^k], NICHT P!=NP), S4 DAG (MMW Thm 1.4) | EXTERN ([Q]) / CLAIMED (S2) | 9-14 | — | n.a. |
| T47 §1 | Untere Schranken gegen stärkere Form implizieren gegen schwächere: S4 >= S3 >= S1 | [E] | 15-18 | — | n.a. |
| T47 §2 | Stream-Reihenfolge nicht wesentlich: MMW Thm 1.2/1.3 sollten für jede feste uniforme poly-Zeit-Ordnung gelten | [E] ("should hold"), nicht bewiesen | 19-25 | — | n.a. |
| T47 §3 | Eskalierender Graph mit Random-Access = CJW-Modell; für 2^{n^beta}-sparse NP-Sprachen ÄQUIVALENT zu NP not in Circuit[n^k] für alle k | [E] auf [Q] CJW Thm 1.2 | 27-31 | — | n.a. |
| T47 §4 G1 | Sparse Diagonalisierung (CJW Thm 1.3): Kopplung Sparsity-Exponent = Advice-Exponent; No-Go für black-box-Diagonalisierung fehlt | OFFEN | 34-38 | — | n.a. |
| T47 §4 G2 | SAT->search-MCSP^A[s] quasi-lineare lokale Reduktion; (a) für s=poly(n) in 2^{polylog N} lösbar [E, elementary]; (b) Murray-Williams: MCSP nicht NP-hart unter O(N^{1/2-eps})-Zeit-Projektionen (unbedingt) [Q abstract] | OFFEN (lokale Reduktionen ungedeckt) | 39-47 | — | n.a. |
| T47 §4 G3 | Graphtopologie allein gibt keine superlinearen Schranken (Superconcentrators, Valiant/Pippenger [G]); Lokalitätsbarriere (T26, CHOPRS Prop. 63): MMW-Merge-Tree-Schaltungen erfüllen jede Graph-Invariante, die nicht in Knoten schaut | [G]/[Q] | 48-53 | — | n.a. |
| T47 §5 C1-C4 | C1 Stream-Ordnung irrelevant; C2 Esc.-Graph = CJW-TISP; C3 alles reduziert sich auf Circuit-Min-Merge^A[s]; C4 Ziele: G1 No-Go, G2(b) Murray-Williams für lokale Reduktionen | [E] | 57-65 | — | n.a. |
| T47 §7 | MMW Thm 1.7 [Q]; Kontrollen [E, owner]: kubische bipartite Expander w*(F(G)) = 2 tw(G)+1 = Omega(v), Färbung aber O(v+|E|) per BFS; XOR-DAG auf Expander tw(D_C)=Omega(v), Größe O(v), lineare Funktion; MMW-Merge-Graph ist Baum (tw 1) | [E, owner] | 73-78 | — | n.a. |
| T47 §7 Cut lemma | Schaltung mit kappa Kreuzkanten unter Gate-Split: DCC(f) <= kappa+1, log rank M_f <= kappa+1; EQ_m: Einzelcuts höchstens linear | [E, owner] | 79-80 | cutrank/CutRank.lean (verwandt: rank-Schranken, kein DCC-Satz): unklar | kurz |
| T47 §8 K1-K3 | Owner-Korrekturen, jetzt DISPUTES K9-D1..D5: K1 FB1 äquivalent nur unter Kostenmodell; K2 Valiant-Lemma ist Obergrenze der entfernbaren Drähte, kein Zwang; K3 rein graphentheoretische Argumente nicht allgemein widerlegt, "Übertragung auf Orakel-Gates" nicht gerechtfertigt | OFFEN (Disputes; "weaker statement holds until settled") | 85-98 | — | n.a. |

- Schranken: Branching-Programm Länge T, Breite W = O(TW)-Gate-Schaltung; W=2^S bei S Zustandsbits (Z. 99-100).
- Gegenbeispiele: Expander-Kontrollen (Z. 75-78).
- Korrekturen: K2: früherer Satz zu G3/Valiant jetzt "LIMITATION_OF_THIS_TRANSFER, not IMPOSSIBILITY_OF_DEPTH_REDUCTION; no STOP" (Z. 93). K1: FB1 tötet Feedback als Härteinvariante, nicht dynamische Graphen (Z. 89-90).
- Vorgänger: EGC-001, T26, T27/T31, FEEDBACK-NOTE-2026-11-20 (FB1). Nachfolger: /root/contracts/PNP-001-K9-NONSTREAM-COMPUTATION-GRAPHS-CONTRACT-2026-11-21.md (Z. 100).

## T48 — Gate algebra over GF(2): simultaneous linearization, cancellation, limit for Q-BD (theory/T48-gate-algebra-simultaneous-linearization-cancellation-2026-11-27.md)

Kopf Z. 3: "CLAIMED (Claude family only). Cross-family review pending", rein symbolisch (Z. 6).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Lemma 1.1 | Auf Stück P=p+W ist a·b affin gdw alpha|W, beta|W linear abhängig; über F2: alpha|W=0 oder beta|W=0 oder (alpha+beta)|W=0 (letzter Fall nutzt a·a=a, Boolesche Identität) | BEWIESEN lt. Bericht (Beweis ausgeführt, "checked") | 24-31 | — (TEOSCAffine.lean:Aff verwandt: unklar) | kurz |
| Thm 1 | Min. Anzahl Stücke, auf denen alle g_i=a_i b_i affin sind, ist exakt 2^{r_*}, r_* = min über ℓ_i ∈ {alpha_i,beta_i,alpha_i+beta_i} von dim span{ℓ_i}; minimale Überdeckung als Partition wählbar | BEWIESEN lt. Bericht ("owner's statement, independently checked") | 18-37 | — | kurz |
| Prop 2.1 | Lokale Rekursion: Layer-Cover hat Σ_P 2^{r_*(t,P)} Stücke; Greedy nicht als optimal behauptet | lt. Bericht | 46-50 | — | kurz |
| Prop 2.2 | deg Q<=2: Q affin auf p+W gdw B_Q(u,v)=0 für u,v∈W, unabhängig von p; deg Q>=3 hängt vom Coset ab (Q=x1x2x3, W=span(e1,e2)) | BEWIESEN lt. Bericht | 52-59 | — | kurz |
| Prop 2.3 | Tiefe 1 (Q = L + Σ a_i b_i): SAT und #SAT in poly(n,m) (Dickson, "stated from memory") | klassisch/EXTERN (aus Gedächtnis) | 63-65 | — | schwer |
| Thm 3a | Formale Kürzung C=0 in F2[x] in coRP (deg C<=2^s, t=s+2, Fehler <=1/4) | BEWIESEN lt. Bericht | 70-71 | — | n.a. (Schwartz-Zippel) |
| Thm 3b | C ∈ I (NF(C)=0) ist coNP-vollständig (= Circuit-UNSAT) | BEWIESEN lt. Bericht | 72 | — | n.a. |
| Thm 3c | Koeffizient von x_1..x_n in NF(C) = ⊕SAT(C); NF ist ⊕P-hart (Möbius: c_S = Σ_{x<=1_S} C(x)) | BEWIESEN lt. Bericht | 73-74 | — | kurz |
| Thm 3d | deg NF(C|P) <= k ist coNP-hart (C' = C·y_1..y_{k+1}) | BEWIESEN lt. Bericht | 75-76 | — | kurz |
| Thm 4 | Es gibt c und explizite Circuits C_n poly-Größe (unerfüllbar, C_n = E ∧ ¬E), auf denen jeder A2-Algorithmus >= 2^{n-2c·log n-2} Stücke braucht; Zutat Li ECCC TR23-023 Thm 1.7 (Affine-Disperser, eps=1/4, d=c·log n) | BEWIESEN lt. Bericht (bedingt auf Li 2023, "verified at the source"); nur für affine Stücke; Hybrid-Stücke (17919) offen | 91-107 | — | schwer |
| Prop 5.1 | Q-BD (propagation-vollständige Backdoors) <=> Circuit-SAT in 2^n/n^{ω(1)}·poly(s) (Williams-Hypothese) | BEWIESEN lt. Bericht | 110-114 | — | kurz |
| Prop 5.2 | P=NP => NEXP not in P/poly (Meyer/Karp-Lipton, Zeit-Hierarchie; zweiter Beweis über IKW, Z. 155-157) | BEWIESEN lt. Bericht (Literatur "from memory") | 117-119, 155-157 | — | n.a. |
| §6 | A2-Simulationsprämisse S ("jeder poly-Circuit-SAT-Algorithmus liefert poly-große A2-Covers") ist äquivalent zu P!=NP: kein Weg | Bericht: "equivalent formulation, forbidden transfer" | 132-137 | — | n.a. |
| Thm 8.1 | D²-D = Σ Q_i (x_i²-x_i) formal in F2[x], Q_i gemeinsam durch Schaltung Größe O(s) (e(c)=e(a)+e(b) XOR; e(c)=e(a) NOT; e(c)=b²e(a)+a e(b) AND; Rückwärtsgewichte) | BEWIESEN lt. Bericht ("owner derived, PI checked"); = IPS-Zertifikat linear (Novelty nicht beansprucht) | 159-176 | — | kurz |
| Cor 8.2 | C_n = E(1+E) = E²-E, O(s)-Zertifikat für C_n ∈ I; A2-Gegenbeispiel kein Hindernis für "A2 + formale Identität + Defekt-Zertifikate" | lt. Bericht | 178-181 | — | kurz |
| Prop 8.3 | Für C' = E ∧ E~ (strukturell anderes ¬E) braucht Zertifikat Äquivalenz; uniforme Barriere "Stücke+IPS" wäre IPS-Schranke => VP!=VNP | Klassifikation, kein Resultat | 188-192 | — | n.a. |
| Thm 9.1 | Abweichungspropagation: z_o - f(X) = Σ_v R_v g_v, R_v=w_v, gemeinsame Größe O(s); AND: E_v=g_v+z_a E_b+f_b E_a; XOR: E_v=g_v+E_a+E_b; NOT: E_v=g_v+E_a; über jedem Körper | BEWIESEN lt. Bericht (owner, checked) | 201-211 | — | kurz |
| Cor 9.2 | Aus f=ΣQ_i(x_i²-x_i): 1 = (1-z_o)+ΣR_v g_v+ΣQ_i(x_i²-x_i), IPS-Widerlegung, Zusatzkosten O(s) | BEWIESEN lt. Bericht | 213-214 | — | kurz |
| Prop 9.3 | Rückrichtung: Zertifikatsgrößen "f ∈ I" und "Gate-System unerfüllbar" stimmen bis additiv O(s) überein (gemeinsamer Lauf von Thm 8.1 mit Anfangsgewichten D_v; getrennt O(s²)) | BEWIESEN lt. Bericht (PI) | 216-224 | — | schwer |
| Prop 9.4 | Zertifikatsgrößen für C und R(C) (konstante funktionale Gadgets, endliche Domäne, Axiome pi_S) stimmen bis additiv O(#gadgets); deckt Lemma B (pos. 1-in-3) und Gadget-GF(3)-Färbung; p-Äquivalenz U_G<->U_H (17913) NICHT gedeckt | BEWIESEN lt. Bericht (Nullstellensatz-Zitat aus Gedächtnis) | 226-247 | — | schwer |
| Prop 9.5 | (a) P=NP => PIT in P; Zertifikat <=k per Self-Reduktion findbar falls existent; (b) alle UNSAT-Circuits mit poly-IPS-Zertifikaten => coNP ⊆ MA; (c) Existenz poly-großer IPS-Zertifikate folgt nicht aus P=NP | BEWIESEN lt. Bericht (a,b); (c) = Nichtfolge bekannt | 249-257 | — | n.a. |

- Schranken: Thm 1: Stückzahl = 2^{r_*}, r_*<=min(m,d), Beispiel Paarprodukte x_j x_k: r_*=d-1 (Z. 41-43). Thm 4: >= 2^{n-2c·log n-2} Stücke, jedes Stück <=2^{2d+1} Punkte, d=c·log n (Z. 91-101). Thm 8.1/9.1: O(s). Prop 9.3: additiv O(s).
- Gegenbeispiele: Q=x1x2x3 (Prop 2.2); C_n=E∧¬E (Thm 4); x_jx_k (r_*=d-1).
- Korrekturen/Rücknahmen: (2026-11-28) explizite minimale Überdeckung NICHT in poly-Zeit berechenbar, nur Beschreibung + Per-Coset-Anfragen (Z. 126-127). §9.6 (2026-11-28): Transfer eines vorhandenen Zertifikats != Konstruktion; "Zertifikatsgrößen stimmen überein" nur bedingt auf gegebenes Zertifikat (Z. 260-263; Abhängige: T49 §6, T59 §5-§6, T61 §5/§7). Owner-Korrektur: Q-BD als direkter Weg zum P=NP-Widerspruch ausgeschlossen (Z. 155-157). Bericht T50 §2 (Korrektur 2026-11-28): Defekt-Propagation 8.1/9.1 konstruiert NICHT g-f=Σh_i(x_i²-x_i) für zwei Schaltungen.
- Vorgänger: Proofbook 17917, 17919, 17920, 17925, 17929, 17938, T43 §3-§5. Nachfolger: T49, T50, T51, T52 (QE), T60.
- DO-NOT-RE-ATTACK: nicht wörtlich; Williams-Route (Prop 5.2) und "Thm 4 + Simulation in A2" ausdrücklich als nicht tragfähig (Z. 120-121, 132-137).

## T49 — The global correctness relation of a hypothetical solver (theory/T49-global-correctness-relation-2026-11-27.md)

Kopf Z. 3: CLAIMED (Claude family only).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Lemma 1 | Einseitige Identität R(G,x)(1-A(G))=0 sagt nur "R=1 => A=1" und wird von A≡1 erfüllt | BEWIESEN lt. Bericht | 11-13 | — | kurz |
| Lemma 2 | Unter P=NP (Self-Reducibility, poly-Zeit W mit A(G)=R(G,W(G))): Korrektheit <=> (*) Φ_W(G,x) := R(G,x)·(1-R(G,W(G)))=0 für alle Booleschen (G,x); uniformes W <=> P=NP, Schaltungsfamilie W_n <=> NP ⊆ P/poly | BEWIESEN lt. Bericht | 15-22 | — | kurz |
| Lemma 3 (korrigiert 2026-11-28) | Über jedem Körper F und jede polynomiale Abbildung W, die auf Booleschen Eingaben Boolesch-wertig ist: Φ_W ≠ 0 in F[G,x]. Ohne Hypothese FALSCH für |F|>2 (F_3, q(u)=(u²-u)/2) | BEWIESEN (korrigierte Fassung); Originalfassung WIDERLEGT | 26-35 | — | kurz |
| Lemma 4 | Eigenschaft K aus P=NP via (*), die W nur als Black-Box und R nur über Low-Degree-Extension nutzt, gilt in der AW-Welt (17590) => algebrisierend, kein Widerspruch; Widerspruch braucht White-Box-Eigenschaft Π; nur für nichtuniforme Variante korrekt (T51 §0) | lt. Bericht (Argument); durch T51 §0 eingeschränkt | 37-47 | — | n.a. |
| §6 | Kein bekanntes White-Box-Gesetz "W poly-Schaltung mit (*) => Π(W)" mit bewiesenem ¬Π | OFFEN (Lücke wie 17920/17929) | 49-56 | — | n.a. |
| §7 | Externer Lean-Beweis (OAI) `vp_ne_vnp` via `separation_lower_bound`; nur Namenslesung, Build läuft | EXTERN, kein Urteil | 58-69 | — | n.a. |

- Korrekturen/Rücknahmen: Lemma 3 Originaltext (Z. 28) zurückgenommen (2026-11-28); abhängige Aussagen T49 §5-§6, T54 §5, T59 §5, T61 §5 mit W Boolesch-wertig zu lesen (Z. 31). T51 §0: T49 §5 nur für nichtuniforme Variante korrekt.
- Schranken: Prüfen von (*) für gegebenes W coNP-vollständig (T48 Thm 3b, Z. 33).
- Vorgänger: T48 §3, §9; Nachfolger: T50, T51.

## T50 — Contradiction mechanism of the external VP≠VNP proofs and where it meets the Boolean world (theory/T50-external-vpvnp-mechanism-and-boolean-transfer-2026-11-27.md)

Kopf Z. 3: Analyse UNVERIFIED externer Arbeit (OpenAI vp23.txt, Anthropic ant.txt), nur Überblicke gelesen; "nothing goes into the proofbook as a result" (Z. 62).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | Gemeinsames Muster beider externer Arbeiten: Dichotomie flach/Rigidität (Rangschranke, log L >= ℓ·k^{3/2}/16) oder Kontraktion/Diagonalisierung (Accelerator v^H -> v^{H-16}, thm_noacc) | EXTERN | 10-26 | — | n.a. |
| B1 | Transfer scheitert an Gradierung: F[x]/I hat nur Filtration; Beispiel (x_{1,1}²-x_{1,1})x_{2,1}..x_{k,1} ∈ I, Block-linearer Teil -x_{1,1}..x_{k,1} | lt. Bericht (Argument) | 29-38 | — | n.a. |
| B2 | Selbst MT (Multilinearisierungs-Transfer) erreicht nicht NP: ⊕#HC ist ⊕P/poly-vollständig (Valiant-Kriterium aus Gedächtnis); MT+externer Satz gäbe nur ⊕P not in P/poly | lt. Bericht (Skizze, aus Gedächtnis) | 43-47 | — | n.a. |
| B3 | Kontraktionsfall: P=NP liefert NTIME(t) ⊆ DTIME(t^c), c>=1, Ersparnis in falsche Richtung; T27-Weg (Owner geschlossen) | lt. Bericht | 48-52 | — | n.a. |
| §4 Korrektur | MT <=> VP=VNP (nichtuniform, über F2): (=>) f_m = Σ_H Π X_e Π(1-X_e), Grad-m-Komponente = HC_m in jeder Charakteristik, Strassen-Homogenisierung; (<=) NF(C) liegt in VNP. Hrubeš ECCC TR15-067 (vom PI nicht gelesen) | BEWIESEN lt. Bericht (Owner-Korrektur, vom PI geprüft); Literatur ungelesen | 65-71 | — | n.a. |
| §4 Folge | Bedingung "MT + externer Satz => ⊕P not in P/poly" logisch korrekt aber nutzlos (Prämissen unvereinbar); MT als Brücke entfernt | lt. Bericht | 73-74 | — | n.a. |

- Korrekturen/Rücknahmen: T50 §2/§3 Brücke MT zurückgenommen (§4). (2026-11-28) Korrektur zu T48 8.1/9.1 (Z. 35-38).
- Vorgänger: T48, T49. Nachfolger: T51.
- DO-NOT-RE-ATTACK: nicht wörtlich; "Result transfer VP≠VNP -> P≠NP remains closed" (Z. 69).

## T51 — Transfer tests: external contradiction mechanism vs. hypothetical selector S (theory/T51-transfer-tests-external-mechanism-2026-11-27.md)

Kopf Z. 3: CLAIMED (Claude family only); externe Werke UNVERIFIED; nur symbolisch.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §0 (Owner) | Widerlegung aller poly-Schaltungsfamilien W mit (*) beweist NP not in P/poly; Nutzung uniformer Erzeugung von S beweist nur P!=NP; T49 §5 nur nichtuniform korrekt | Korrektur zu T49 Lemma 4 | 10-12 | — | n.a. |
| T-A | formal -> Funktion auf Boolescher Domäne scheitert an E3 (Zählen): f_n(b) = Teilwürfelsumme; effiziente Konstruktion arithmetischer Circuits für F_C => F_C(1)=⊕SAT(C) => ⊕P=P | lt. Bericht | 28-33 | — | n.a. |
| T-B | Zählungen -> kanonische Pfade: nackte Diagonale D(x)=¬Circ(x) überlebt nur gegen Größe < n/log n, relativisiert; Gegenbeispiel PERM_m (Träger in P, Erzeugungsfunktion = PERM_m) | lt. Bericht | 35-42 | — | n.a. |
| Prop C1 | Kommutativer Semiring K mit 1+1=1: kein p ∈ K[x] mit p(0)=1 und p(1)=0, außer 1=0 (Monotonie über a<=b :<=> a+b=b); im Ring erzwingt 1+1=1 schon 1=0 | BEWIESEN lt. Bericht ("proved", "presumably folklore", Neuheit nicht beansprucht) | 45-49, 87-88 | — | kurz |
| T-D | Kontraktionsmechanismus direkt auf B_n scheitert an E2: Grad nicht additiv (x·x=x), Frontier-Argument bricht; B_n-Analogon mit VSBR-Parametern gäbe P/poly ⊆ NC/poly ("generally considered false", Skizze) | lt. Bericht (Skizze) | 57-69 | — | n.a. |
| §3 | Keine der T-A..T-D liefert Kette (benutzt P=NP, uniform, nicht-relativierend, Widerspruch) | Ergebnis lt. Bericht | 73-84 | — | n.a. |

- Korrekturen: Owner-Korrektur T50 §4 (MT entfernt, Z. 71). §0 Korrektur zu T49 Lemma 4.
- Offen: Fortschrittsmaß auf B_n additiv entlang Gate-Pfaden, poly(n)-beschränkt (Z. 91-93; "not a small step").
- Vorgänger: T48, T49, T50. Nachfolger: T59 (Integration).
- "P ≠ NP has not been proved" (Z. 94).

## T52 — Functional quantifier elimination and degree reduction over F3 (theory/T52-functional-qe-degree-reduction-2026-11-27.md)

Kopf Z. 3: CLAIMED (Claude family only), symbolisch; "Corrected 2026-11-28: §1(a), §3, §4 now carry input-only rows (§1')". Z. 3-8 Voraussetzungen T41 Thm T, Proofbook 1895, T48 9.4, T51.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Thm 1(a) | Q(x,z)=Π_{i=1}^m (y_i-2), F(x)=Σ_{z∈F3^d}Q: bei höchstens einer Booleschen Erweiterung ist F(x)=Q(x,z*)=(-1)^{#ones} oder 0; F(x)≠0 <=> Erweiterung existiert (Domänenfaktor über ALLE internen Variablen inkl. z_j, Korrektur PI) | BEWIESEN lt. Bericht, aber nur auf {x: r(x)=0} gültig (siehe §1') | 17-19 | — | kurz |
| Thm 1(b) | deg_x F <= m-2d (Chevalley-Warning-artig; Σ_t t^k = -1 für k>0 gerade, sonst 0); Neuheit nicht geprüft | BEWIESEN lt. Bericht | 20-22 | — | kurz |
| §1' | Input-only-Zeilen r_j(x)=0: (a) gilt nur auf {r=0}; Gegenbeispiel x1+x2+y=1, x3+x4+y=1: F≠0 auf 7 von 16 unerfüllbaren Eingaben. (a') F_corr=Π_j(1-r_j²)·Σ_z Q: F_corr(x)≠0 <=> Erweiterung existiert; (b') deg F_corr <= (m-2d)+2r =: e*(φ) | BEWIESEN lt. Bericht (verified by full enumeration 16-Input-Beispiel) | 24-29 | — | decide (16 Eingaben) / kurz |
| §1' | Drei zu trennende Dinge: (1) funktionale Eindeutigkeit, (2) effiziente Zeugenberechnung, (3) Propagationsvollständigkeit; (1) impliziert weder (2) noch (3) | lt. Bericht (mit Gegenbeispiel a+b+c=1, a+b+d=1, a+c+d=1…, Zeile gekürzt) | 31 | — | n.a. |
| Prop 2.1* | Komposition: e*(φ)=m-2d+2r <= e1*+e2*, Gleichheit gdw die input-only-Zeilen unabhängig sind (Terme ±2c heben sich) | BEWIESEN lt. Bericht (rewritten 2026-11-28) | 33-38 | — | kurz |
| Prop 2.2 | e*_12 = e*_1 + e*_2 - 2·dim(U1 ∩ U2) (exakte Rangform; recalculated and checked) | BEWIESEN lt. Bericht | 42-44 | — | kurz |
| Prop 3.1* | F_corr≠0 genau auf C^{-1}(1), deg F_corr<=e*(φ): (i) e*(φ) >= wdeg_3(C); (ii) satisfiable C hat erfüllende Eingabe mit Hamming-Gewicht <= e*(φ) | BEWIESEN lt. Bericht | 46-50 | — | kurz |
| Prop 3.1† | P(x)=Π_j(1-r_j²); F_corr=P·Σ_zQ auf Würfel; verfeinerter Eingangsbeitrag (Zeile gekürzt) | "valid, 2026-11-28" | 51 | — | unklar |
| Referenzbsp. §3 | φ: x1+x2+y=1, x3+x4+y=1 alle Boolesch: wdeg_3=3=e* (scharf); Tabelle dim Polynome ≤ Grad 0..4: 0,0,1,4,5 (verschwindend auf unerfüllenden Eingaben) bzw. 0,0,0,10,32 (exakter Träger, von 81) | VERIFIED (Enumeration; analytischer Beweis Z. 60) | 52-62 | — | decide |
| §3 Beispiel | AND_n: e*(φ) >= n für jede funktionale Kodierung; m >= wdeg_3(C)-2r+2d >= wdeg_3(C)-2N; "m >= wdeg_3" nur für r=0 | BEWIESEN lt. Bericht | 63 | — | kurz |
| Thm 7.1 | Selektor-Gradsatz: σ:=G_1=F_corr; σ∈{±1} auf D, 0 sonst; σ·G_w=1_D·w(x,S(x)), σ²=1_D; deg ML(G_w)<=e**+deg w; deg ML(σG_w)<=2e**+deg w; deg ML(1_D)<=2e** | BEWIESEN lt. Bericht ("proved") | 76-78 | — | kurz |
| Cor 7.2 | e**(φ)=0 und D≠∅ => m=2d, P≡1, σ konstant ±1, D={0,1}^N, S_i ∈ {0,1,x_j,1-x_j}; Schärfe: y1=z, y2=z+1+x_j | BEWIESEN lt. Bericht | 80-82 | — | kurz |
| Thm 8.2 | Hereditäre 2-Sparsität: gibt es x0 mit genau einer Booleschen y*, dann |J|<=2r(J) für alle J | BEWIESEN lt. Bericht | 90-91 | — | kurz |
| Cor 8.3 | |J|<=2r(J) ∀J <=> Spalten zerlegen sich in zwei unabhängige Mengen (Edmonds Matroid-Partition, k=2) | BEWIESEN lt. Bericht (Zitat Edmonds) | 92 | — | schwer |
| Thm 8.4 | Saturierte Blockeliminierung (|J|=2h): ∃y_J,y_R:... <=> ∃y_R: π(A_R)y_R+π(B)x=π(c); Eindeutigkeit erhalten; m'=m-2h, d'=d-h | BEWIESEN lt. Bericht | 93-96 | — | schwer |
| Thm 8.5 | Eindeutige maximale straffe Menge J* (f submodular, ≥0, abgeschlossen unter ∪,∩); poly-Zeit via Matroid-Partition | BEWIESEN lt. Bericht | 97-99 | — | schwer |
| Thm 9.1-9.3 | Maximaler Block per Partitionstests; strikter Rest 2r̄(J')>|J'|; |J*|=2h, |J*|<=2d (Gleichheit gdw d_core=0); Floor m_core>=rank A_int,core>=e_int:=m-2d | BEWIESEN lt. Bericht (Status Z. 111) | 104-108 | — | schwer |
| §9 Gegenbsp. | (H) nicht durch Rangbedingung ersetzbar: Spalten (0,1),(1,0),(1,1),(1,2) über F3 (k=2): partitionierbar, straff (4=2·2), D_J≡0, Würfel erreicht nur 8 von 9 Bildpunkten, Block NICHT eliminierbar | Gegenbeispiel, lt. Bericht geprüft | 109 | — | decide |
| §9 Design | Exakte Suche affiner Gadgets über F3: AND/XOR haben KEIN Gadget mit t=1 (k=2,3); mit t=2 (Zeile gekürzt, siehe Z. 110) | VERIFIED-Skript/Suche "exact within stated bounds" | 110-111 | — | decide |
| §9 Status | Existenz von Kreis-Kodierungen mit e_int << s (cancelnde Interfaces) | OFFEN | 111 | — | n.a. |
| Thm 10.1/Cor 10.2 | Affine Rekonstruktion eliminierter Blöcke: deg_v M_i<=1, L:=c^{-1}M affin; (b) L(v)=z* bei eindeutiger Faser; (c) A_J L(v)=v; (d) L_i(v+a_i)-L_i(v)=-1; (e) A_J H=I_h, diag(HA_J)=-1; y_J=L(b(x)-A_R y_R) auf D | BEWIESEN lt. Bericht ("proved and checked as stated"); numerisch geprüft an 594 Zufallsblöcken (k<=3,h<=2), 980 Blöcke (k=2,|J|=4): 0 Verletzungen | 115-125 | — | schwer |
| §10 | Effiziente Konstruktion von L: Constraints bestimmen L nicht (h=2 freier Parameter); nur Teilkonstruktionen (parallele Paare {a,±a}; Interpolation) | OFFEN | 122-125 | — | n.a. |
| §11 | Globales Rangkriterium e*=2·rank(A_full)-m; e*<<s braucht rank~m/2; Existenz funktionaler Kodierung nicht entschieden; Zählbemerkung 3^(m/2)~1.73^m<2^m heuristisch | OFFEN, kein neuer Satz | 127-132 | — | n.a. |

- Schranken: deg_x F <= m-2d (F); deg F_corr <= e*=m-2d+2r; e* <= m+2N (Z. 69); |J*|<=2d; e*>=wdeg_3(C); e*_12=e1*+e2*-2dim(U1∩U2).
- Gegenbeispiele: x1+x2+y=1,x3+x4+y=1 (Z. 27, 52); Spalten (0,1),(1,0),(1,1),(1,2) (Z. 109); AND_n (Z. 63, e*>=n).
- Korrekturen/Rücknahmen: §1(a) Domänenfaktor muss alle internen Variablen umfassen (Z. 14); §1' Input-only-Zeilen (2026-11-28); alte Prop 2.1 / §6 mit e=m-2d, e=e1+e2+2c SUPERSEDED (Z. 40); Referenzrechnung "wdeg=2", "P=1-(x1+x2-x3-x4)² hat den geforderten Träger", "F_corr durch P ersetzbar" zurückgenommen (Z. 52, 56). Abhängige Aussagen alle durch e*=m-2d+2r ersetzt (Z. 30).
- SAT-Tabellen: Gradtabelle Z. 53-59; exakte Gadgetsuche Z. 110.
- Vorgänger: T41 Thm T, T48 9.4, T51; Nachfolger: T53, T55, T60.
- Z. 70: "No contradiction" (P=NP nicht benutzt).

## T53 — Formal vs. existential QE (theory/T53-formal-semantic-existential-qe-2026-11-27.md; Datei nicht UTF-8)

Kopf Z. 3: CLAIMED (Claude family only). §1 Owner-Konstruktion (PI geprüft), §2-§4 PI.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | Formale funktionale QE ist VNP-vollständig (nichtuniform, über F3): F_C(X)=ε·Π_i(-1-X_i)·Σ_{u:C(u)=1}Π_i(1-(X_i-u_i)²); Grad-h-Komponente = ±HC_h; "alle formalen QE-Polynome poly-großer funktionaler 1-in-3-Kodierungen in VP" <=> VP=VNP | BEWIESEN lt. Bericht (Owner, step by step checked) | 9-38 | — | schwer |
| §1 Note | Auf Booleschem X: F_C|Boolean=±Π(-1-X_i)·C(X) in P, formal VNP-hart: Formal/Boolean-Lücke (T48 §3, T49 L3, T50 B1/§4) | lt. Bericht | 40-41 | — | n.a. |
| §2(ii) | (korrigiert 2026-11-28) Φ(R)(x)=N_even(x)-N_odd(x) (mod 3), NICHT ±#fib mod 3 (Bsp.: ein freies Boolesches y: Σ_{y∈F3}(y-2)=0 trotz 2 Erweiterungen) | BEWIESEN lt. Bericht | 52-55 | — | decide |
| §2(i)/(i') | Satz "gesamte VNP-Härte aus §1 liegt in der Idealkomponente" ZURÜCKGENOMMEN (2026-11-28), siehe §2a | WIDERLEGT/zurückgenommen | 50-51 | — | n.a. |
| Prop E1 | Existenzprojektion als Funktion von 2^d Werten ist OR_{2^d}; multilineare Darstellung 1-Π_z(1-v_z), Grad 2^d; jedes übereinstimmende Polynom hat Grad >= 2^d | BEWIESEN lt. Bericht | 56-58 | — | kurz |
| §2a | Multilineare Darstellung M_h des gerichteten Hamilton-Zyklus-Indikators C_h ist VNP-hart (c_S=Σ_{T⊆S}(-1)^{|S|-|T|}C_h(T); Grad-h-Komponente=HC_h) und in VNP, also VNP-vollständig (nichtuniform) | BEWIESEN lt. Bericht (owner, "verified 2026-11-28"); HC VNP-vollständig char≠2 (Valiant; Zeile gekürzt) | 62-68 | — | schwer |
| Prop E2 | Unter P=NP hat der Graph jeder NP-Menge E ein poly-großes eindeutiges Netz; Kontraktion über 𝔹=ℕ=ℚ; existentielle Netze werden zu Zählnetzen über Körper | BEDINGT (auf P=NP) | 76-81 | — | n.a. |
| §3 | Erster fehlschlagender Schritt: externe Sätze widerlegen VP-Circuits, nicht kleine Netze; Gegenbeispiel PERM-Träger (T51 T-B) | lt. Bericht | 82-87 | — | n.a. |
| F1 | Deterministische Uniquifizierung R'(x,z)=R∧"kein lexikographisch kleinerer Zeuge", ∨_zR=Σ_zR' über ℤ (unbedingt nur randomisiert, Valiant-Vazirani) | BEDINGT (P=NP) | 90-92 | — | n.a. |
| F2 | E∈P, NP ⊆ SPP | BEDINGT (P=NP) | 93 | — | n.a. |
| F3 | Für jedes NP-E und p: G_E=Σ_{x∈E}Π(1-(X_i-x_i)²) ∈ VNP_p; unbedingt äquivalent NP ⊆ Mod_pP/poly (Valiant-Kriterium aus Gedächtnis); NP ⊆ Mod_pP unbekannt | BEDINGT; Zitat aus Gedächtnis | 94-96 | — | n.a. |
| Kontrolltest | F1-F3 relativisierend (AW-Welt 17590); ¬F3 wäre VNP-Schranke für G_E, nicht verfügbar: "No contradiction" | lt. Bericht | 97-104 | — | n.a. |

- Korrekturen: §2(i) Satz zurückgenommen (Z. 50); §2(ii) Zählkorrektur (Z. 52). Propagation (Z. 69): T50, T51, T59 §1 unverändert; "T59 §5/(a)" konsistent (Zeile gekürzt).
- Vorgänger: T41 §6/§7, T48 §3, 9.4, T49, T50 §4, T51 (C1, T-B), T52, 17590; Nachfolger: T59.

## T54 — Graded deformation (Rees algebra) of Boolean and ternary existential algebra (theory/T54-graded-rees-deformation-boolean-ternary-2026-11-27.md)

Kopf Z. 3: CLAIMED (Claude family only); symbolisch.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Thm 1.1 | R=F_p[t,X]/J (J=(x_i²-t x_i) p=2; (x_i³-t²x_i) p=3): J homogen, Gröbner-Basis, R frei über F_p[t]; ρ:R->B[t], x_i↦t x_i injektiv, R≅Rees(B,F); R/(t-1)≅B, R/(t)≅gr_F B=F_p[X]/(x_i^p) | BEWIESEN lt. Bericht ("standard material and not new"; Literatur aus Gedächtnis) | 15-21 | — | schwer |
| Lemma 1.2 | Sättigung: g^h = t^{deg g-deg f̄}·f̄^h in R; I^h=J; Φ_W ∈ I <=> Φ_W^h=0 in R | BEWIESEN lt. Bericht | 23-28 | — | kurz |
| Lemma 2.1 / Thm 2.2 | ev_a: z↦t·a wohldefiniert; Σ_{a∈F3^d}ev_a(Q)=(-t²)^d·C_Q, C_Q:=Q_{(2,...,2)} | BEWIESEN lt. Bericht ("verified") | 31-36 | — | kurz |
| Cor 2.3 | C_{Q^h}|_{t=0}≠0 => T52-Schranke deg F<=e scharf; Umkehrung FALSCH (Gegenbsp. Q=x³z², d=1: formaler Grad 3=e, aber C_Q=x³=t²x≡0 bei t=0; reduziertes F=-x) | BEWIESEN lt. Bericht (korrigiert 2026-11-28) | 46-50 | — | decide |
| Prop 3.1 | Frobenius-Paarung T(Q):=-[z²]Q, Gram-Matrix M(t)=[[0,0,-1],[0,-1,0],[-1,0,-t²]], det M=1; perfekt für jedes t; n Variablen Kronecker; t=1 Zählpaarung, t=0 Sockelpaarung; p=2 Gram [[0,1],[1,t]] det=-1=1 | BEWIESEN lt. Bericht; "instance of a known structure" | 56-66 | — | decide (det) / kurz |
| Thm 4.1 | Transfer E.4/K.2/hpoly bricht: Boolesche Schaltung induziert in R^{(k)} nur ungehomogenisiertes Lift ĝ (Inhomogenität wandert von (x²-x) nach (t-1)) oder ĝ^h=t^κ f^h mit κ_b bis 2^s; Komponente 1_{[k]} ist 0 außer κ=0; Tracking aller Gradvektoren Π(D_b+1)=2^{Θ(sk)} | BEWIESEN lt. Bericht (Quellen ant.txt E.4/K.2 gelesen) | 83-94 | — | n.a. |
| Thm 4.2 | (a) Homogener F2[t,X]-Circuit Größe O(s²) für ĝ^h, Grad bis 2^s; (b) R-Circuit Größe σ für saturiertes f^h mit deg f<=n => F2-Circuit formaler Grad <=n, Größe O(σ n²); (c) "jedes f∈P/poly hat poly saturierte R-Circuits" => P/poly ⊆ NC/poly (VSBR, aus Gedächtnis), unbewiesen; (d) rank(top form f̄)<=rank(f̄) | BEWIESEN lt. Bericht (a,b,d); (c) bedingt/Folgerung; Hinweis Z. 103: f^h|_{t=0} enthält ⊕_x f(x) (⊕P-hart) | 98-107 | — | schwer |
| §5 | Unter P=NP: (*) wird Φ_W^h=0 in R (äquivalente Umformulierung, kein neuer Satz); Korrektur 2026-11-28: Homogenisierung gibt nur Zertifikat für t^k f^h, nicht f^h; "No contradiction" | lt. Bericht | 109-117 | — | n.a. |

- Korrekturen: Cor 2.3 (Umkehrung falsch, 2026-11-28); Prop 2.1 (iv) Komposition korrigiert (e* subadditiv, T52 Prop 2.1*); F_red=(-1)^d C_{Q^h}|_{t=1} gilt nur für reduziertes F (Z. 41, 49); §5 Zertifikat-Korrektur (Z. 113).
- Gegenbeispiel: Q=x³z² (Z. 48).
- Schranken: deg F_red <= m-2d (Z. 42); deg F_corr <= m-2d+2r.
- Vorgänger: T48 §3/§9, T49, T50, T51, T52, T53; Nachfolger: T55.

## T55 — Autoencoder geometry of the solution bundle and the fibre-symmetry obstruction (theory/T55-autoencoder-geometry-fibre-symmetry-2026-11-27.md)

Kopf Z. 3: CLAIMED (Claude family only), symbolisch.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | A^T A=diag(N(x)), rank A=|X|, Singulärwerte sqrt(N(x)); ||L_S||=1, L_S A=id; Projektor A L_S Norm sqrt(max N); L_S=A^+ <=> N≡1 auf X | VERIFIED (Owner-Rechnung, elementare lineare Algebra) – Art der Verifikation unklar | 11-17 | — | kurz |
| §2 Korollar | G=Π_x Sym(Z_x): für beliebige Selektoren S1,S2 ∃U∈G: L_{S2}=L_{S1}U, A L_{S2}=U^{-1}(A L_{S1})U; kein G-invariantes Funktional (Spektren, Normen, Ränge) unterscheidet Selektoren | BEWIESEN lt. Bericht ("verified, sharpened") | 19-25 | — | kurz |
| §3 | Koordinatengebundene Geometrie (Flattening-Ränge, Strassen-Spektralpunkte, "Preise") ist nicht G-invariant; Γ_S=Σ_x e_x⊗e_{S(x)}: leichte Selektoren (S(x)=x; z=IP(x)) erreichen maximalen Flattening-Rang; "missing theorem" instanziiert = E.4 für Boolesche Schaltungen (T54 Thm 4.1) | lt. Bericht | 27-35 | — | n.a. |
| Ergebnis | G-invariante Geometrie komplexitätsblind; koordinatengebundene reduziert sich auf E.4; kein Widerspruch | lt. Bericht | 37 | — | n.a. |

- Vorgänger: T49 L2, T54 Thm 4.1, T53 E2; Nachfolger: T56. Korrekturen: keine.

## T56 — Sparsity of isolation weights; factorized measures (theory/T56-isolation-weight-sparsity-2026-11-27.md)

Kopf Z. 3: CLAIMED (Claude family only), symbolisch.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 (Owner) | R(x,z)=[z<=x] über F2: für x=1_S ist Σ_{z<=1_S}z^T=2^{|S|-|T|}[T⊆S], mod 2 gleich 1 gdw T=S; jedes korrekte Λ hat spar_z(Λ)=2^m; Λ=Π(1+z_i)=[z=0] korrekt mit O(m) Gattern | BEWIESEN lt. Bericht ("verified", Möbius) | 7-10 | — | kurz |
| §2 (PI) | Faktorisierte Sparsität mit freien Koeffizienten komplexitätsblind: Λ_S(x,z)=Π_i(1+z_i+S_i(x))=[z=S(x)] korrekt mit B_n-Circuit-Größe O(m) | lt. Bericht | 16-19 | — | kurz |
| §3 | Gemeinsame Circuit-Größe von Λ in (x,z): Obergrenze O(m+size(S)); superpolynomiale Schranke für alle korrekten Λ => NP ⊄ P/poly (Zirkelschranke); Bemerkung "O(n²) Kopien" aus Gedächtnis, ungeprüft -> durch §4 ersetzt | lt. Bericht / Gedächtnis ersetzt | 21-25, 30 | — | n.a. |
| §4(a) | Über K=F_{2^r}, r=n+⌈log₂(m+1)⌉+1: Schwartz-Zippel+Union-Bound (2^n·m/2^r<1) liefert festes a∈K^m mit P_x(a)≠0 für jedes erfüllbare x; Λ_a(z)=Π(1+(a_i+1)z_i) mit Σ_zRΛ_a≠0 <=> ∃z; nichtuniform (Advice a) | BEWIESEN lt. Bericht ("verified, unconditionally") | 31-34 | — | schwer |
| §4(b) | Exakte Normalisierung mit r Kopien: E(x)=Σ_{z_0..z_{r-1}}Π_jR(x,z_j)Λ_a(z_j)^{2^j}; W(z⃗)=Tr(βΠΛ_a(z_j)^{2^j}), Tr(β)=1; NP ⊆ ⊕P/poly (bekanntes Resultat, Neuheit nicht beansprucht); r=O(n+log m) | BEWIESEN lt. Bericht | 35-41 | — | schwer |
| §4(c) | Offen: exakt normalisierte F2-Gewichte auf dem ursprünglichen Zeugenraum; offener Teil ist Eliminationskosten (P_x(a) exponentielle Summe in K), nicht das Gewicht; unter P=NP kollabiert der ⊕P/poly-Ausdruck, widerspricht nichts (⊕P ⊄ P/poly unbewiesen, T50 B2) | OFFEN | 42-46 | — | n.a. |

- Vorgänger: T55, T53 E2/F2. Nachfolger: T57 (NP ⊆ ⊕P/poly erwähnt, C5).
- Rücknahme: "O(n²) Kopien"-Bemerkung §3 durch §4 ersetzt (Z. 30).

## T57 — OpenAI family 379: source record, extracted mathematics, transfer test (theory/T57-oai-family379-synthesis-2026-11-28.md)

Kopf Z. 3: CLAIMED (Claude family only); externe Werke UNVERIFIED; "no Lean build"; nur Abstracts/Einleitungen gelesen (Z. 23-24). Quellenhashes Z. 11-21; HEAD 3344da59991ed94f9ba711217b29c1d760badfa6.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| E1 | Euklidische Geometrie im asymptotischen Spektrum von Tensoren (Thm 1.1) | EXTERN (nicht geprüft; Lean nur für Teilfall: konvexer Chart in CAT(0)) | 28-30 | — | n.a. |
| E2 | ω_F=9/4 über jedem Körper, Modell formale arithmetische Schaltungen; >= ⌈n^{9/4}/2⌉ Gatter | EXTERN; Lean-Statement (formalOmega F 1 1 1=9/4) gelesen, NICHT von uns gebaut; ⌈n^{9/4}/2⌉-Schranke unformalisiert | 32-35 | — | n.a. |
| E3 | Mechanismus von E2 (Kompression Tensorpotenzen, Volumen List-Distinctness, Sorting-Netzwerk) | EXTERN | 37-44 | — | n.a. |
| E4 | HC/Per: Gradkomponenten-Border-Größe >= exp(c(log N)²/(loglog N)²) | EXTERN (Lean nur "exceeds N^C", exp-Schranke unformalisiert) | 46-47 | — | n.a. |
| E5/E5' | VF ⊊ VBP ⊊ VP ⊊ VNP über jedem Körper; exp(Ω((log n)^{5/4})) | EXTERN (Lean: 3 Separationen) | 49-50 | — | n.a. |
| E6-E9 | Fourier-Exponent; Tapes-Multiplikation (Ω(n√log n) nur unter variable-count Weak ETH); Sunflower B_r^k; ETH-ist-falsch (#k-SAT in 2^{n/(log n)^{1/2+o(1)}}) | EXTERN | 52-58 | — | n.a. |
| §3 | Proofbook-Zählung: Einträge seq>=17926: 353=18278-17926+1; eine Doppelnummer 5309 in alter Historie | lt. Bericht | 60 | — | n.a. |
| §4 | research_graph.duckdb: 28 Obligationen alle OPEN; 13 established_results: 3 PROVED, 6 REFUTED_TRANSFER (R11-SYM, R10-PNPXOR, R11-CW, R6-FORMULA, U1-TW, U1-MINOR), 1 restriction | lt. Bericht (read-only Abfrage 2026-11-27) | 63-66 | — | n.a. |
| C1 | BEDINGT auf E4 über F3: jede arithmetische Schaltung (Border) für F_C hat Größe >= exp(c(log h)²/(loglog h)²); formale funktionale QE nicht in VP | BEDINGT (auf externes E4) | 69-71 | — | n.a. |
| C2 | Boolesche Zeugenschaltung W Größe s liefert trivalentes Bit-Tensor-Netz Volumen O(s) über jedem Körper (nur obere Preisgrenze) | BEWIESEN lt. Bericht ("proved, standard") | 72-73, 95 | — | n.a. |
| C3 | T55-G-Invarianz-Obstruktion gilt nicht für lokale-GL-Spektralpunkte; auf zwei Sites ist Spektralpunkt = Rang, rank(Γ_S)=|X| komplexitätsblind | lt. Bericht | 74-75 | — | n.a. |
| C5-C7 | Richtung des MM-Mechanismus verkehrt (Kontraktion ⊕P-vollständig; P=NP gibt ⊕P ⊆ P nicht); C7 Weak ETH => P!=NP, daher keine unabhängige Schranke | lt. Bericht | 77-80 | — | n.a. |
| §8 | Stärkste Kette: P=NP => uniforme Schaltungen W_n [proved] => Tensor-Netz Volumen O(|W_n|) [proved] => obere Preisgrenze [von E1 nicht verifiziert] => Widerspruch [ERSTE UNBEWIESENE IMPLIKATION: keine bekannte superpolynomiale Preisschranke für Γ_S eines NP-Suchproblems] | OFFEN | 92-100 | — | n.a. |
| §7 | Keine Obligation geschlossen | lt. Bericht | 89-90 | — | n.a. |

- Korrekturen/Rücknahmen: Correction (2026-11-28, Z. 107-108): T57 durchsuchte nur theory/*.md; Proofbook 17584/17585/17879 enthalten Projektion/Transfer; HC_h=ρ_h(U_G) dort abgeleitet (siehe T58). Correction 2 (Z. 110-111, T58 v2): zurückgenommen (1) unpinned Polynom U in Char 2 (verschwindet), (2) "formal upper bound => Boolean-semiring/finite-field computation" (falsch; nur F⇒E⇒B(F_p)), (3) HC-Gadget-Größe O(h⁴ log h) -> O(h² log h), (4) 17584 AND-Gadget berechnet XNOR (Erratum Proofbook 18279), (5) Schranke exp((c/4-o(1))(log n)²/(loglog n)²) ist arithmetische Schranke auf pinned Polynom, keine Boolesche; §9 nächster Schritt: Thm 2.2 mit k=F_2 gibt nur n·polylog-Volumenschranken im Boolean-input F_2-Summenmodell.
- Vorgänger: T50, T51, T53, T55, T56; Nachfolger: T58.

## T58 — HC projection of the colouring polynomial, model transfer, quantitative bound, MM mechanism ("T58 v2", korrigiert) (theory/T58-hc-projection-vnp-and-mm-mechanism-2026-11-28.md)

Kopf Z. 1-3: v1 enthielt Fehler (unpinned Farb-1-Faktor, "formal => Semiring", O(h⁴ log h)); Korrekturen in Proofbook 18279-18283; Labels [P] hier bewiesen, [EXT] extern/ungeprüft, [OPEN]. (Datei 24 Zeilen mit sehr langen Zeilen; Details teils nur gekürzt gelesen.)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §A | Vollgewichtetes W(G;X)=Σ_{c:V→{0,1,2} proper}Π_v X_{v,c(v)} (monomial-injektiv); pinned P_j; ungepinntes U=Σ_σP_σ verschwindet in Char 2 (0<->2-Vertauschung fixpunktfreie Involution), Aussage "U_G VNP-vollständig über jedem Körper" nur für pinned/vollgewichtetes W gültig; W ∈ VNP | [P] (BEWIESEN lt. Bericht) | 5-11 | — | kurz |
| §B | Modelle F (formal), E (Evaluation auf {0,1}-Eingaben), S (Boolescher Semiring), B (Boolesche Schaltungen): F⇒E⇒B(F_p); Schranken in Gegenrichtung LB(B)⇒LB(E)⇒LB(F); F-Upper ⇒ S-Upper ungültig | [P] | 13-15 | — | n.a. |
| §C | HC-Gadget-Konstruktion: HC_h(y)=Σ_p Π_{a≠b}(1-s_ab+s_ab y_ab), O(h² log h) Gatter (Proofbook 18281) | [P] | 17-18 | — | n.a. |
| §D | Quantitativer Transfer aus externem OpenAI Thm 1.1: L(W_G) >= exp((c/4-o(1))(log n)²/(loglog n)²) im F-Circuit-Modell, n=Θ(h² log h) | EXTERN/BEDINGT (Beweis nicht geprüft; Lean nur superpolynomial exakt) | 20-21 | — | n.a. |
| §E | MM-Mechanismus (mm94 §2-27): unbedingt: hamperm Thm 12.1, D_w-Tests, Lemma 4.1; bedingt auf ω<9/4: Thm 2.1 Kompression, Lemma 23.1 (Zeile gekürzt) | EXTERN | 23-24 | — | n.a. |

- Korrekturen/Rücknahmen: v1-Fehler (Z. 3, 10); gegenüber T57: Boolesche Modelltransfer-Fehler (T57 Correction 2). 
- Vorgänger: T57, T53, Proofbook 17584/17585/17879/18279-18283. Nachfolger: T59.

## T59 — Exact consequences of P = NP, integrated with T48–T56 (theory/T59-p-eq-np-consequences-and-integration-T48-T56-2026-11-28.md)

Labels Z. 2: [U] ohne P=NP, [PN] erzwungen von P=NP, [REL] relativierend/algebrisierend, [NEW] hier abgeleitet, [OPEN]. Kein Lower-Bound-Feldzug.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| C1-C4 | [PN] Skolem-Form (*) (T49 L2); kanonische Uniquifizierung R'=R∧[x=W(G)] ∈ P, ∨_xR=Σ_xR' über ℤ; PH=P, E∈P, NP⊆SPP, G_E∈VNP_p (äquivalent NP⊆Mod_pP/poly); T_S∘L_R=M_E | BEDINGT (P=NP) | 6-10 | — | n.a. |
| §1 nicht erzwungen | FP=#P, P=⊕P, VP=VNP, effiziente formale Elimination werden von P=NP nicht erzwungen; kanonische Selektion macht formales Polynom des Graphen von W nicht zu VP (multilineare Erweiterung von [U=W(G)], in VNP; VP-Mitgliedschaft = MT) | [NEW verified] | 11 | — | n.a. |
| NEW-1 | Excess-Sandwich (mit e*=m-2d+2r): wdeg_3(f) <= e*(φ) <= m+2r-2d <= m+2N und wdeg_3(f) <= N | BEWIESEN lt. Bericht (T52 Prop 3.1*) | 17 | — | kurz |
| NEW-2 | wdeg_3 linear für ¬3COL: Einschränkung auf Kantenmenge eines 4-kritischen Graphen Γ gibt AND_{|E(Γ)|}, wdeg_3(AND_k)=k | [NEW] BEWIESEN lt. Bericht (Zeile gekürzt) | 18 | — | kurz |
| NEW-3 | Selbstreferenz-Buchhaltung (Cook-Levin Overhead polylog, exakt-lineare Zeit blockiert; Zeile gekürzt, korrigiert nach zwei Prüfungen) | [NEW]; Details unklar (gekürzt) | 19 | — | n.a. |
| §5 | Erste unbewiesene Implikation: "P=NP ⇒ ∃ White-Box-Eigenschaft Π jedes poly-W mit (*), ¬Π beweisbar" (T49 §6). Behauptete Äquivalente (a) MT, (b) E.4 für Boolesche Schaltungen, (c) κ≈1 in NEW-3: ZURÜCKGENOMMEN in §11 | OFFEN; Äquivalenzbehauptung zurückgenommen | 24-25, 51 | — | n.a. |
| §7 R1-R4 | R1 [U] Realisierung als Substitutionshom. T_S für jedes korrekte S; R2 [PN, lexmin] triangulär telescopisch, Λ(x,z)=[z=S(x)]; R3 [NEW, saturation] gradtreue graduierte Realisierung erfordert affine S_j (R3 wird in T60 §0 (C-a) korrigiert); R4 Kompatibilität | lt. Bericht; R3 Teil-Rücknahme | 30-36 | — | n.a. |
| §8 | Gewichtete Rees-Fortsetzung z_j↦t^{d_j-deg S̄_j}S̄_j^h, graded Hom. R^w_{p,n+m}→R_{p,n} | "checked 2026-11-28" (Owner/Grok-Aussage) | 38-40 | — | kurz |
| §10 [NEW, proved] | Q_S als Substitution: für g multilinear in z (jede Char) Q_S(g):=Σ_{z∈{0,1}^m}Λ_S g=g(x,S(x)) identisch in F[X], Λ_S=Π_i((1-S_i)(1-z_i)+S_i z_i); Literatur (Orzel-Srinivasan-Tavenas-Yehudayoff arXiv 2502.02442) nur auf Abstract-Ebene | BEWIESEN lt. Bericht ("[NEW, proved]"); Literaturzahlen ungeprüft; Status CLAIMED | 45-49 | — | kurz |

- Korrekturen/Rücknahmen (Z. 51 §11, T60 §0): (C-a) "s·N"-Valuationsschranke falsch für voll substituierte Elemente (Squaring-Kette); (C-b) "affines S̄ ⇒ Q_S ist Projektion der Kosten 0" FALSCH (x1+x2 keine Projektion); (C-c) §5 "equivalent forms" zurückgenommen; NEW-1 schließt nur Excess-/Weak-Degree-Argumente; (C-d) "Q_S hat einen Term" nur punktweise. Auch T49 §5/T52-Formulierung e=m-2d (superseded durch e*, Z. 22).
- Überlebende Hypothesen (Z. 22): T48 Dichotomie; T49 L1-L4; T52 (a),(b) und korrigiertes 2.1; T53 §1, F1-F3; T54 1.1-2.2; T55; T56 §1-§4. Geschlossen: e=m-2d; T52 §5 "low-excess für alle Circuits" (falsch, AND_n).
- Vorgänger: T48-T56; Nachfolger: T60.

## T60 — Gate-ideal saturation, elimination, and the canonical selector (theory/T60-gate-ideal-saturation-and-canonical-selector-algebra-2026-11-28.md)

Labels Z. 2: [P] hier bewiesen (maschinengeprüft auf winzigen Fällen), [EXT], [CL] claimed (user-derived), [OPEN]. Regel: Ideal-Saturation != Multilinearisierung (MT); keine Äquivalenz MT/E.4/Exponent behauptet.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §0 Korrekturen zu T59 | (C-a)-(C-d), siehe T59 | Rücknahmen | 5-9 | — | n.a. |
| Thm §1 | Gate-Ideal-Sättigung (F2): H_jP_C=0; t^{2s}-P_C=Σ_jH_j t^{2(j-1)}Π_{i>j}(t²-H_i)∈J_C; J_C:t^∞=J_C:t^{2s}=Ann_R(P_C)=ρ^{-1}((G_1..G_s)B[t]); Exponent 2s Obergrenze (Maschinencheck 3-Gatter: k=1<=2s=6) | [P] BEWIESEN lt. Bericht + Maschinencheck | 11-17 | — | kurz |
| §2 | F3/allgemeines p: D=Σ_j d_j k_j <= (p-1)Σd_j, J_C:t^∞=J_C:t^D=Ann(P_C); Maschinencheck an 2 ternären Booleschen Variablen | [P] | 19-22 | — | kurz |
| §3 | (a) (*) <=> P_CΦ^g=0 <=> Φ^g∈J_C:t^{2s}; (b) E:t^∞=E:t^{2s} (Sättigungsexponent überlebt Elimination); (c) Decoder L̃ gradtreu; (d)-(e) was nicht überlebt; kein neuer Widerspruch | [P] unless marked | 24-30 | — | kurz |
| §4 | Hrubeš-Transfer: affine Boolesche Selektoren über F2, Λ=Π(1+z_j+ℓ_j(x)); Nutzung nur über Hrubeš Thm 7(ii) (Zeile 50: Gleichung ML(Λ)|_{z=1}=ML(Πℓ_j) ist EIGENE Herleitung) | [CL] (checked mechanics only) | 32-33, 48-50 | — | n.a. |
| §6 Range-Avoidance | (1) LexAvoid(C)=lexmin{y∉Im C} ist FP^{Σ2}-vollständig [P, korrigiert]; (2) Widerspruch bräuchte Avoid(G)∉FP für festes uniformes G, impliziert P!=NP, offen, nicht relativierend; (3) Diagonalisierung: S ≥ S^κ unmöglich für κ>1 | [P]/OFFEN | 38-43 | — | n.a. |
| §7 | Affines Graph-Ideal hat Sättigungsexponent 0: (S_j^h)²=tS_j^h in R_{2,n} (Char 2; maschinengeprüft für alle 8 affinen Formen in 2 Variablen) | "user, verified 2026-11-28" | 45-46 | — | decide (8 Formen) / kurz |
| §8 | Quellenprüfung Hrubeš TR15-067 (Thm 1, Cor 2, Thm 7) und Orzel et al. (Theorem 4 in v2; α_perm(2)<=3, α_det(2)=∞ Border-Variante ungeprüft) durch Subagent; PI hat nicht nachgelesen | EXTERN, Subagent-Lesung | 48-51 | — | n.a. |

- Schranken: Sättigungsexponent D=Σ_j d_jk_j <= (p-1)Σ_j d_j; F2 quadrisch: 2s.
- Vorgänger: T54, T59; Nachfolger: T61/T62 (Zeile 5: kein Äquivalenzanspruch). Rücknahme: T59 §10(1),(4), §5, §7 R3.

## T61 — Connected proof attempt from uniform P = NP: architectures, closures, first unproved implication (theory/T61-uniform-proof-attempt-architectures-2026-11-28.md)

Kopf Z. 3: Status ATTEMPT; kein Widerspruch; Labels [U], [H], [?], [R] (Gedächtnis), [V] (Proofbook-Zeile verifiziert). Hypothese H: deterministischer SAT-Such-Algorithmus in n^κ (κ unbekannt).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §0 | [U] Levin-Suche findet Zeugen auf jeder erfüllbaren Instanz; Unerfüllbarkeit braucht Clock; [U] globale Korrektheit von poly-Zeit-Suchprogrammen unentscheidbar (W_M, 18324); [H] Pre-Check per Länge Π_2 ⊆ P | lt. Bericht ([V]-Zeilen 18325, 18324) | 9-12 | — | n.a. |
| Arch A | Σ2∩Π2=P (unter H), Kannan, Pippenger-Fischer: Instanz des Lösers hat Größe >= Härte, die sie bezeugt: GESCHLOSSEN | [V-type reasoning] | 14-19 | — | n.a. |
| Arch B | 18301 [V]: poly-große Schaltungen für ganze Rechentafel eines EXP-vollständigen Problems würden EXP ⊆ Σ2=P ergeben, widerspricht Hierarchie; unter H existieren solche kompakten Tableaus nicht: GESCHLOSSEN | [V] | 21-23 | — | n.a. |
| Arch C | Selbstzertifizierung: Kosten s^{κ_2}>s, kein Widerspruch, Pich-Santhanam [R] | lt. Bericht | 25-27 | — | n.a. |
| Arch D | Per-Länge-Auswahl (κ,c): Levin-Optimalität, kein Gewinn: GESCHLOSSEN | lt. Bericht | 29-30 | — | n.a. |
| Arch E | Algebraisch (18308-18325): semantische Identitäten, gültig in jeder Orakelwelt, nur als Glieder zulässig; OFFEN, kein Mechanismus | OFFEN | 32-35 | — | n.a. |
| Arch F | [R] IKW: unter H, NEXP ⊆ P/poly ⇒ NEXP=P, widerspricht Hierarchie; also H ⇒ NEXP ⊄ P/poly (nichtrelativierend); konsistent mit allem Bekannten | lt. Bericht ([R]) | 37-40 | — | n.a. |
| §7 | Erste unbewiesene Implikation: (i) unbedingte kompakte Beschreibung einer EXP/NEXP-Berechnung für alle Eingaben, oder (ii) Aufruf von A auf Instanz kleiner als die widersprochene Härte (succinct SAT NEXP-vollständig, H gibt nur EXP) | OFFEN | 42-46 | — | n.a. |
| §8 | [KORRIGIERT 2026-11-28 siehe T62 §7] o(T) reicht nicht; Anforderung: Instanzgröße T^{o(1)}, Reduktionszeit o(T/log T), alle Rekomputation berechnet | korrigiert | 49-51 | — | n.a. |

- Verweise: T48 §5-§9, T49, T59 §5/§7 (Abhängigkeiten, Z. 3 in T48 genannt: "T61 §5/§7").
- Vorgänger: T49-T60; Nachfolger: T62, T63.

## T62 — Williams' computation-block architecture (STOC 2025) vs. our algebra: exact cost accounting (theory/T62-williams-computation-blocks-cost-accounting-2026-11-28.md)

Kopf Z. 3: Derivation; P!=NP nicht behauptet; Labels [U], [H], [R] (Originalarbeit people.csail.mit.edu/rrw/time-vs-space.pdf §3.1, App. A gelesen), [S] Skizze.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | Rekonstruktion: TreeEvaluation/Cook-Mertz-ADD über Körper Char 2, m=|F|-1 ungerade, Identität (5): Σ_{i=1}^m P(ω^i x̂+v_u)=P(v_u) für jedes P mit deg P<m | [R] (gelesen) | 7-14 | — | n.a. |
| Lemma W1 (2026-11-28) | Vier getrennte Anforderungen: Interpolations-Identität (5) braucht nur deg P<m (auch nicht-Boolesch); Korrektheit nur P(a)=f(a) auf {0,1}^N; Charakteristik nur für Registerwiederherstellung; Katalysator-Verhalten unabhängig. Zulässige P existieren gdw deg M_f<m | [U] BEWIESEN lt. Bericht | 16-22 | — | kurz |
| Thm W2 | Zeit kann nie direkte Simulation schlagen: #interne Aufrufe >= (2m)^B >= 6^B (m>=3, B=T'/b), time(ADD) >= b·6^{T'/b} >= 6T' für jedes b<=T' (x↦6^x/x wachsend x>=1); unabhängig von Extensions-Evaluationskosten | [U] BEWIESEN lt. Bericht (aus Pseudocode [R]) | 34-40 | — | kurz |
| Prop W6 | Skalar-Charakter-Maskierung braucht deg P+1 Masken: G endliche abelsche Gruppe mit Charakteren θ_i, Mittel annulliert Monome 0<|α|<=D ⇒ |G|>=D+1 | [U] BEWIESEN lt. Bericht (eingeschränkte Klasse) | 43-48 | — | kurz |
| Prop W3 | (i) Char 2: M_g(a,..,a)=Σ_y g(y)a^{|y|}(1+a)^{k-|y|}, Koeffizient von a^k=(#g^{-1}(1)) mod 2; (iii) [S, Annahme M' universell] poly(b)-Zeit-Evaluation von M_{f_u} an allen Punkten ⇒ ⊕P ⊆ P | [U] für Reduktion; [S] für Einbettung (Korrektur: über F_3 #HC mod 3, nicht mod 2) | 51-59 | — | schwer |
| §7 | Korrigiertes Kriterium: τ_R=o(T/log T) und n'<=T^{1/κ-ε} für jedes feste κ, d. h. n'=T^{o(1)}; Williams-Instanz explizit 2^{Θ(T'/b)} und Zeit >=6T' scheitert an beiden Klauseln | [U] (Owner-Korrektur akzeptiert) | 64-69 | — | n.a. |
| §8 | Konstruiert: W1, W2, W6, W3, §7. Nicht konstruiert: Architektur mit Arbeit <T'. Kein Widerspruch aus H. Nächster Kandidat (Vektorregister) nicht gestartet | lt. Bericht | 71-76 | — | n.a. |

- Schranken: time(ADD) >= b·6^{T'/b} >= 6T' (m>=3 kleinste zulässige F_4); Masken >= deg_F(f_u)+1.
- Korrekturen: Korrektur des T61 §8-Kriteriums (§7); Z. 58 Korrektur "F_3: #HC mod 3".
- Vorgänger: T61; Nachfolger: T63.

## T63 — Williams blocks after the seven-point audit: corrected inputs, shortcut question, repair attempts (theory/T63-williams-repair-attempt-after-audit-2026-11-28.md)

Kopf Z. 3: derivation; P!=NP nicht behauptet.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 Audit-Tabelle | Sieben Korrekturen angewendet: T54 Cor 2.3; T50 B1 (T48 8.1/9.1 geben nicht g-f∈I für zwei Schaltungen); T53 §2(ii) (F=N_even-N_odd mod 3); T48 §6 (nur Rang+kompakte Beschreibung polynomial); T49 L3 (W Boolesch-wertig); T54 §5 (t^k f^h); T58 §D (formale LB ⇒ nur F). T40, T42 Gegenbeispiele geprüft, Dokumente korrigiert; Owner-berichtet, ungeprüft und nicht genutzt: T4, T35, T6, T44 | lt. Bericht | 5-16 | — | n.a. |
| §2 | Kein exakter Shortcut für die Arbeit: Anzahl Aufrufe >=(2m)^B nicht reduzierbar durch F3-QE, Zertifikatstransfer, Idealkürzung, Spektralmaskierung | Ergebnis lt. Bericht | 18-25 | — | n.a. |
| §3 R1-R5 | Reparaturversuche: R3 (stückweise Erweiterung) REJECTED; R4 (andere Blockgröße): Minimum von b·6^{T'/b} bei b=T', REJECTED; R5 (F3-QE-Erweiterung) kein Gewinn; R1, R2 (Vektorregister: braucht g, Katalysator darf nicht subtrahieren) in gekürzten Zeilen (Z. 28-29) – Ergebnis unklar/abgeschnitten | lt. Bericht | 27-32 | — | n.a. |
| §4 | Exakter Grund, warum Williams-Kompression Raum, nicht Arbeit spart: Rekursionsmultiplizität (2m)^B ≈ Grad (5b)^B der komponierten Arithmetisierung; T62-§7-Kriterium bleibt unerfüllt; kein Widerspruch aus P=NP | lt. Bericht | 34-37 | — | n.a. |

- Vorgänger: T62; Nachfolger: T64 (Audit-Register).

## T64 — Audit register (rounds 1–3) and the verification gate (theory/T64-audit-register-and-verification-gate-2026-11-28.md)

Z. 3 Regel: Befund/Behauptung nur akzeptiert nach (1) exakte Stelle lokalisiert, (2) Gegenbeispiel/Beweisschritt von Hand/exakter Mini-Rechnung geprüft, (3) … (gekürzt).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| T28 | Lemma G Folgerung: Obergrenze als Untergrenze benutzt | WIDERLEGTE Inferenz; nur "guarantee insufficient" bewiesen | 8 | — | n.a. |
| T36 Thm F | Scope nur μ1-μ4; "alle anderen Maße länge-artig" UNBEWIESEN; 2^{V_e} nicht durch K·n beschränkt | zurückgenommen/eingeschränkt | 9 | — | n.a. |
| T38 O4 | Attainability WIDERLEGT (4 Klassen, Fasern {1,2,3},{4}: Schranke 1 Bit, nötig 2); untere Schranke bleibt | WIDERLEGT | 10 | — | decide |
| T38 CLOSE cost | fehlender Faktor M_D: BESTÄTIGT (nach Neurechnung; früheres "NOT CONFIRMED" war selbst Fehler) | korrigiert | 11 | — | n.a. |
| T41 §3 | ∀p∃A_p vs ∃A∀p: fehlende Hypothese (Uniformität) | korrigiert | 12 | — | n.a. |
| T43 C3 | Ursachenlokalisierung UNBEWIESEN, zurückgezogen | zurückgenommen | 13 | — | n.a. |
| T45 §3 | 2-SAT lineare Schaltungsgröße UNBEWIESEN; "not even super-linear" unbelegt | zurückgenommen | 14 | — | n.a. |
| SYN-cc1f… | Beweisdefekt: {e}∪r_S abhängig ⇔ e∈span(r_S) (Gegenbsp. r1=(1,0,0), r2=(0,1,0), r3=(1,1,0), e=(0,0,1)); Satz gilt mit Minimalität | CONFIRMED Beweisdefekt | 19 | — | decide |
| SYN-e12a, d74a, 0cd3, 3aa6, cbdc | Wortlaut-/Randfall-Fehler (Nullvektor ist Zirkel/Loop; gleiche Länge falsch bei leeren Residuen; "256 Familien" = 256 Einzelfunktionen, 256·511=130816; s=0 braucht ⌈log2 n⌉ Bits; Entfernen von Gleichungen kann Faser nur VERGRÖSSERN) | CONFIRMED | 20-24 | — | n.a. |
| SYN-0c07… (+4) | REFUTED_BY_DEPENDENT_REVIEW; Scope-Frage offen | OFFEN | 25 | — | n.a. |

- Prozessversagen Z. 27-28: Graphstatus/Agent-Reviews unkritisch übernommen (T49 L3, T52 §1, T53 §2, T62); Aussagen ohne Scope-Satz; Proofbook vor aktiven Dokumenten korrigiert. Nicht getan: Zeilenprüfung 1502 Beweisdateien; übrige 32 frühere Widerlegungen noch nicht re-auditiert (Z. 29) -> in T65.
- Vorgänger: T59-T63; Nachfolger: T65.

## T65 — Audit of the 32 refutations, early hypotheses (26,27,35,36,37,52), the 42 syntheses, the 90 unconfirmed closures (theory/T65-negative-results-and-review-audit-2026-11-28.md)

Z. 4: "No refutation among the 32 is a general impossibility theorem of a research direction, except the one marked [R]." Klassen [T] Theorem widerlegt, [C] Konstruktion scheitert, [I] Implementierungsfehler, [E] Evidenz unzureichend, [S] Zwischenanforderung, [R] bedingt.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| A seq 46 | "#F gerade ⇔ alle Modelle monochromatisch" (weak-model) | WIDERLEGT (gültige Gegenbeispiele x1; x1∧x2), [T] | 9 | — | decide |
| A seq 91 | SOSA-gepaarte Reduktion ⇒ vorzeichenfreier Kern ⇒ Cancellation entscheidet SAT; repariert (T4): Überlebende nicht alle +1 (11/6), zweite Involution ι(x,S)=(x,S△{min V(x)}) hinterlässt SAT(φ) mit Vorzeichen + (5/0) | [C]+[E], REPAIRED | 10 | — | decide |
| A seq 103 | T6 "intrinsic padding obstruction" | zurückgezogen [S] | 11 | — | n.a. |
| A 139,146,151 | permanent Hessian-Rang-Behauptungen | [T] (Zwischenbehauptungen); Satz T9-B unberührt | 12 | — | n.a. |
| A 172-212 | T11/T13 GCT; Padding-floor-Äquivalenz durch zertifiziertes Gegenbeispiel widerlegt, ≤-Richtung bleibt | [S]/[T] | 13 | — | n.a. |
| A 443-456 | erfundene SAT-Prozeduren (nemotron/qwen) unsound | [C] | 15 | — | decide |
| A 947 | 2-SAT als Kontrolle für Port-Kriterium: widerlegt "non-port ⇒ superpolynomial"; "linear circuit size" unbelegt (T45 korrigiert) | [T]+[E] | 16 | — | n.a. |
| A 1143,1153,6193 | GF(3)-blind / mod-9 / cov=rank3+1 Vermutungen | WIDERLEGT (explizite Gegenbeispiele) [T] | 17 | — | decide |
| A 11359 | Lemma D1 (one-step drop): Lean-Gegenbeispiel (AND-NOT-Gate ist Output-Gate); gilt, wenn g nicht Output-Gate (oder Schranke s) | WIDERLEGT, reparierbar (Randfall) | 18 | — (Lean-Gegenbeispiel außerhalb formal/**: unklar wo) | decide |
| A 16761,16839,6193… | CJW20 pseudozufällige Restriktion "für jede De-Morgan-Schaltung": Parity-Baum/Window-Gate-Gegenbeispiele widerlegen universale Schranke; nicht eingeschränkte Gap-MCSP-Version | WIDERLEGT (universal) [T] | 19 | — | n.a. |
| A 18279 | AND-Gadget berechnet XNOR | Erratum [I]/[C] | 20 | — | decide |
| A 18292 | T59 §5/§7/§10-Aussagen | eigene Korrektur [T] | 21 | — | n.a. |
| A 18299 | Kopplung "Gate-Ideal-Saturation/kanonischer Selektor erzwingt kleinen Raum": bedingt auf P=L (offen); als Abschluss formuliert, Formulierung zurückgenommen | [R] bedingt | 22, 54 | — | n.a. |
| B 26 | "Contraction-state entropy ∝ log #F": schlecht definiert | ILL-DEFINED | 27 | — | n.a. |
| B 27 | Klausel-Tensor-Symmetrie bleibt bei Variablenelimination: falsch in natürlicher Lesart ((a∨b∨c) gegen (c∨d) ergibt 1+[a∨b]d, nur a↔b-symmetrisch) | WIDERLEGT/ill-defined | 28 | — | decide |
| B 35 | cut rank = minimale Klauselmenge, die Belegung impliziert: F=Π(x_i∨y_i) hat Cut-Rang 2^m (m=2: Rang 4), keine Klauselmenge impliziert Belegung | WIDERLEGT (Gegenbeispiel) | 29 | cutrank/CutRank.lean (Rang-Lemmata allgemein; das konkrete Gegenbeispiel nicht): unklar | decide |
| B 36 | durch 46 widerlegt | WIDERLEGT | 30 | — | n.a. |
| B 37 | Quantor mehrdeutig: "every cut" falsch, "some cut" trivial ((x1∨y1)(x2∨y2), Rang 4) | ILL-DEFINED/trivial | 31 | — | decide |
| B 52 | Gruppierung der Inklusions-Exklusions-Terme braucht genau r_i Klassen: korrekt nur für exakte Darstellung von f_F (T1 Satz 1); keine untere Schranke für Skalar #F (F=Π(x_i∨y_i): Cut-Rang 2^m, #F=3^m); T1-Kopf/Scope korrigiert | eingeschränkt | 32 | — | n.a. |
| C | 42 Synthesen: Zählschranken von Hand rederiviert korrekt (SYN-04cf M<=(s+1)(n+s)(3(n+s)²)^s, SYN-0fa5 2^k(h+1)-1, SYN-8525 q_t<=min(K,2^t,2^{2^{N-t}}), G0176/S0513 2^{d+1}-4+q(2^d-1), ...); Defekte SYN-cc1f, e12a, d74a, 0cd3, 3aa6, cbdc; SYN-421a Widerlegung gültig (Zähler 0..N braucht n+1 Bits); SYN-440d gültig (F={x=0,y=0,y=1}); Streaming-/Zähler-Familie: Verhalten auf Strömen länger als N=2^n außerhalb Scope | lt. Bericht | 35-38 | — | n.a. |
| D | 90 unconfirmed closures: nicht neu bewiesen, Status UNCONFIRMED | UNCONFIRMED | 40 | — | n.a. |
| R4-1 | CJW20/D6-Aggregat: Rechnung der Zeile 16770/16839/16840: p²d_g²/2<=2N^{2ε/5-2η}; Union-Bound nutzlos; reparierte Schwelle D*≈N^{(1-β)/2-η-7ε/10} (Quadratwurzel-Reichweite) | VERIFIED (unabhängig geprüft lt. Bericht) | 47-51 | — | n.a. |
| R4-2 | Folgerung "jeder PRG/Korrelationsmechanismus braucht Seed >= γ" folgt nicht aus D5; Row 17150 (SEED-FLOOR): log₂M >= log₂(1/δ)-1 | Korrektur | 52 | — | kurz |
| R4-3 | Lemma D1 Reparatur (Fälle: g nicht Output) | repariert | 53 | — | decide |
| R4-4 | Selektor-Kopplung: Wortlaut "refuted as a route" zurückgenommen; "wenn Struktur FL-Konstruktion erzwänge, dann P=L" zeigt Kopplung wäre stark, nicht widerlegt | Rücknahme | 54 | — | n.a. |

- Nicht getan (Z. 42-43): 1502 Beweisdateien, ~11000 APPROACH/NUMERICAL-Zeilen, externe Sätze (Kannan, IKW, Pich-Santhanam, PPST aus Gedächtnis; Williams STOC 2025 §3.1/App. A gelesen).
- DO-NOT-RE-ATTACK: nicht wörtlich; Z. 4: keine der 32 Widerlegungen ist ein allgemeines Unmöglichkeitstheorem außer [R].

Konvention ab T66 (Berichte T66-T72 nutzen Labels): [U] = unbedingt hergeleitet (nur PI geprüft) -> hier "BEWIESEN lt. Bericht (nur PI)"; [V] = endlicher Skript-Check (verify-T6x/T7x) -> VERIFIED-Skript; [D] = derived, braucht unabhängige Prüfung -> CLAIMED; [H] = unter H (uniformes P=NP) -> BEDINGT; [R] = erinnert, nicht geöffnet -> EXTERN; [?] = OFFEN.

## T66 — Computation compression through composition algebras Phi(F2∘F1)=Phi(F2)*Phi(F1) (theory/T66-compression-by-composition-algebras-2026-11-28.md)

Kopf Z. 3-4: ATTEMPT / construction space; kein Widerspruch; Zielbedingung α·k<1, Reduktionszeit o(T/log T).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | Affiner Schritt x↦Ax+b, d-dim: F^T per Quadrieren in O(d^ω log T) Operationen; allgemein linear rekurrente Folge Ordnung d <=> Hankel-Rang d, y_T in O(d^ω log T) (Fiduccia) | [U] | 11-14 | — | kurz |
| §2 | Hierarchie erzwingt großen Hankel-Rang: hierarchie-hartes L hat Hankel-Rang d >= (T/polylog)^{1/ω}, sofern Setup nicht die Arbeit tut | [U] | 16-17 | — | kurz |
| §3 | Relationale Komposition (Savitch/Williams): unter H: SAT in DTIME(n^k) ⇒ DTISP(T,S) in DTIME((T·S)^{k²/2}·polylog); für S=T^β Exponent k²(1+β)/2 <1 gdw k²<2/(1+β); j-Level: Zeit N'^{k^{2j}} | [D] (nicht unabhängig geprüft; "to be recomputed exactly [?]" für j-Level) | 21-26 | — | schwer |
| §4 | Scheitern für Ziel: diagonale Sprache muss Maschinen mit Raum ~T simulieren, N'~T, keine Kompression; Hindernis = Information über Zeitschnitte | [D] | 29-32 | — | n.a. |
| Thm 6.1 | Linearer Fall: dim V_g=r mit Basis ⇒ g(F^T x) in O(r^ω log T) Körperoperationen | [U] | 42 | — | kurz |
| Thm 6.2 | Nilpotent (K-I)^r g=0: g(F^T x)=Σ_{j<r}C(T,j)((K-I)^j g)(x) in jedem Ring; mod p über Lucas in O(r log T) | [U] | 43 | — | kurz |
| §6 Bsp. | p=ab, y'=y+p, z'=z+y über F2: z_T=z_0+T y_0+C(T,2)ab (alle 16 Anfangszustände, T<40) | VERIFIED-Skript/Enumeration | 44 | — | decide |
| §6 | Binärzähler c'=c+1 auf m Bits: Nilpotenzindex des Top-Bits 2^{m-1}+1 (m=2..5: 3,5,9,17) | VERIFIED (m=2..5) | 46 | — | decide |
| Thm 7.1a/b, 7.2, 7.2a | Trajektorie rein periodisch mit p-Potenz-Periode <=> c_j(x)=0 für große j; Periode exakt p^⌈log_p r_x⌉; global: max_x r_x=r_g, Periode p^⌈log_p r_g⌉; Zyklusstruktur: K unipotent auf allen Funktionen gdw F Permutation mit Zykluslängen p-Potenzen; beobachtungsabhängige Form | [U]; VERIFIED-Skript (verify-T66/per.py, syn.py: 41000+ Trajektorien p=2,3, 0 Verletzungen) | 54-59 | — | schwer |
| §7 Folge | Nilpotente Kompression = nur Reduktion von T modulo Trajektorienperiode; echte Kompression braucht nicht-nilpotentes K (LFSR; 16-Bit LFSR Periode 65535 geprüft) | [U] | 61-63 | — | n.a. |
| Thm 8.1 | Symmetrisches-Quadrat-Lift: W=span({1}∪{fg:f,g∈V}), d<=1+r(r+1)/2, K W⊆W, Rekurrenz der Ordnung d | [U; verified] (1500 Zufallsfälle über F3, verify-T66/syn.py) | 67-70, 74 | — | schwer |
| Cor 8.2/8.4 | Verletzungsfolgen v_i=1-σ_i² ∈ W; affine Dynamik über F3: Raum P_{2D} K-invariant | [U; verified]; Konstruktion von V nicht gezeigt (Kosten Z. 75-81) | 71-82 | — | schwer |
| Thm 9.1 | Rekonstruktion aus 2r Beobachtungen via Berlekamp-Massey/Bostan-Mori (Promise rank(a)<=r nötig) | [U] gegeben zitierte Algorithmen | 87-93 | — | n.a. |
| Thm 9.2 | Kein freies Promise: hierarchische Buchhaltung (Hierarchiesatz [R]) | [U] modulo Hierarchie | 94 | — | n.a. |
| Thm 9.3 / 9.3a | Halting-Beobachtung a_t=[t>=τ] hat Hankel-Rang exakt τ+1 über jedem Körper (τ=∞: Rang 0); 9.3a: a_t=c für t>=τ, a_{τ-1}≠c ⇒ Rang τ+1 (c≠0) bzw. τ (c=0) | [U; verified] (200 Zufallsfälle) | 95-98 | — | kurz |
| Thm 10.1 | Shear-Entkopplung: u_{t+1}=Au_t, v_{t+1}=Bv_t+h(Au_t)-Bh(u_t); w_t:=v_t-h(u_t), w_{t+1}=Bw_t | [U; verified] | 101 | — | kurz |
| Prop 10.2/10.3, Thm 10.4 | Türme; kohomologische Form; Trennung Hankel-Rang vs. Rechenkosten (primitives A∈GL_n(F2), Ordnung 2^n-1, h(u)=[u=e]) | [U]; 10.4 "exact" | 102-104 | — | schwer |
| Thm 10.6 | Darstellung (Φ,G,Ψ) der Größe s: Hierarchie lässt keine Flucht durch Darstellung allein; Schranke (c) H-bedingt | [U] mod Hierarchie; (c) [H] | 106-108 | — | n.a. |

- Schranken: §3 DTISP(T,S) ⊆ DTIME((TS)^{k²/2} polylog) unter H (Gültigkeit: SAT in n^k); Thm 8.1(a) d<=1+r(r+1)/2.
- Gegenbeispiele/Grenzen: Binärzähler (Nilpotenzindex 2^{m-1}+1); Zyklus 3 bei p=2 (Z. 58).
- Korrekturen: Z. 52 (Korrektur 2026-11-28): erste Fassung von Thm 7.1 mit globalem Index r als Trajektorienperiode war FALSCH; ersetzt durch 7.1a/7.1b. T66 Thm 10.6 / §10: Quelle alpo.ge/remark.pdf (RH-Behauptung nicht beurteilt; nur Methode benutzt; Z. 6).
- Verweise: T61/T62 (Kompression), T52 (signierte Zählungen), T38; Nachfolger T67.

## T67 — Counterexample-driven construction of exact observable spaces under H (theory/T67-counterexample-driven-observable-space-construction-2026-11-28.md)

Kopf Z. 3-4: derivation; P!=NP nicht behauptet; nur PI geprüft (gleiche Modellfamilie), unabhängige Verifikation steht aus; Skripte theory/verify-T67/.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Thm A | Mit Äquivalenzorakel EQ(C) (unter H ein SAT-Such-Aufruf): Algorithmus findet Φ=(f_1..f_r), Φ∘F=MΦ exakt, r=d, genau d+1 EQ-Aufrufe; Kosten (d+1)·N_c^κ+O(d³); entspricht Multiplicity-Automata-Lernen (Beimel et al. J. ACM 2000, [R]) | [U] gegeben Orakel; [H] Orakel existiert | 11-20 | — | schwer |
| §2 Fakt | log_q N<=d<=N; d kann exponentiell sein für triviale Dynamik (Zähler-MSB: 2^{n-1}+1; T38 O1/O2) | [U] | 8-9 | — | kurz |
| §3.1-3.3 | Grenzen: Existenz (iteriertes F^{2^n} PSPACE-vollständig), global vs. Trajektorie, Hierarchie: unter H haben hierarchie-harte Familien KEINE kleine Struktur jeder Σ2-prüfbaren Klasse (aus T66 Thm 10.6 [H]) | [U] | 24-27 | — | n.a. |
| §4 Q1-Q5 | Forschungsfragen (Ringe/Überträge, gemischte Ringe, Σ2-Suche für π, Selbstreferenz, T52/T55/T60) | OFFEN | 29-34 | — | n.a. |
| §4 Q1 | Zähler F(x)=x+1 über Z/2^w, g=x: freier Modul Rang 2, 2 Anfragen für w=4,5,6; MSB ist billige Ausgabe π=x>>(w-1) | VERIFIED-Skript (verify-T67/ring_counter.py) | 30 | — | decide |
| Prop 6.1 | Modulgeneratoren über R=Z/2^w, Anfragenschranke (|C| halbiert sich; <=w·r+1) | [U, checked] | 40-43 | — | kurz |
| §6 [V] | module_ring.py: Zähler über Z/2^w (w=2,3,4), g=x,2x,4x+1: Generatoren 2,2,1; max. Anfragen 3; Φ=(2x,2), M=[[1,1],[0,1]] über Z/16 gibt g(F^T x)=2x+2T (T<40) | VERIFIED-Skript | 44 | — | decide |
| Prop 6.2 | Gemischte Breiten: ι_i:Z/2^{w_i}→Z/2^W, x↦2^{W-w_i}x injektiver Gruppenhom.; Kopplung wohldefiniert gdw 2^{w_j}a≡0 (mod 2^{w_i}) | [U, checked] | 45 | — | kurz |
| Prop 7.1 | Universelle Schrittfunktionen haben exponentielle globale Dimension (Maschine mit Counter-to-j-Programm, g=[acc]) | [U, checked] | 51 | — | kurz |
| §7 Folge | Klasse C_r berechenbarer Dinge mit globaler Dimension <=r enthält die diagonale Maschine D für kein polynomiales r (Abgeschlossenheit unter Ausgabekomplement scheitert) | [U] | 52 | — | n.a. |
| §6 (ii) | Existenz kleiner ℓ(V) für hierarchie-harte Familien NICHT bewiesen (T68 Cor 3: jede Herleitung aus H beweist not-H) | OFFEN | 48 | — | n.a. |

- Korrekturen: §6 Update (Owner, 2026-11-28): Modulgeneratoren über Z/2^w beseitigen Obligation O1 (keine Einheits-Pivots nötig).
- Verweise: T38 (O1/O2), T61, T66 Thm 10.6, T68, RUSTEDDUCK spec Thm 4.1 (ledger 18797, Z. 31). Nachfolger: T68.

## T68 — Compact accepting-subgraph certificates (theory/T68-structural-certificate-architecture-2026-11-28.md)

Kopf Z. 3-4: derivation; P!=NP nicht behauptet; nur PI geprüft; Skripte verify-T67/.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Prop 1 | Soundness/Vollständigkeit: C erfüllt (1)-(4) ⇒ Wurzel akzeptiert, C ⊆ W (Gewinnmenge); W selbst erfüllt (1)-(4) | [U] Induktion über Restlänge; VERIFIED-Skript certificate_soundness.py (300 zufällige AND/OR-DAGs) | 11 | — | kurz |
| Prop 2 | "C ist Zertifikat" ist Π_1; "∃C Größe<=s(n) Zertifikat für x" daher Σ2 | [U] | 12 | — | kurz |
| Cor 3 | P* := "jedes x∈L hat Zertifikat poly. Größe"; P* ⇒ L∈Σ2P; H ⇒ Σ2P=P; H∧P* ⇒ L∈P, Widerspruch zu L∉P: die offene Verbindung IST der ganze Satz (zirkulär) | [U]+Hierarchie | 13 | — | kurz |
| Prop 4 | Relativierungsbarriere (BGS, PSPACE-vollständiges Orakel: P^A=NP^A=PSPACE^A; CKS und Props 1-2 relativieren) | [U] mod BGS [R] | 14 | — | n.a. |
| §3.2 | Nichtrelativierender Hebel: Lauf von A auf coNP-Instanz ist poly-großes Zertifikat der Unerfüllbarkeit | lt. Bericht | 18 | — | n.a. |
| §3.3 | Value Iteration W_{t+1}=Φ(W_t): s_{t+1}<=2s_t+O(1) | lt. Bericht | 19 | — | kurz |
| O1-O4 | Forschungsobligationen (kleine Alternationsspiel-Familie mit Sandwich-Invariante; Local-to-Global-Komposition; nicht-relativierende Nutzung von H; Prior Art) | OFFEN | 21-25 | — | n.a. |

- Verweise: T61/T62, T66 Thm 10.6, T67, T69-T71. Nachfolger: T69.

## T69 — Masked relational invariants (theory/T69-masked-relational-invariants-2026-11-28.md)

Kopf Z. 1: Tags [U] [H] [?] [R] [V] (verify-T69/masked_hull.py). Repräsentation: Partition M_1..M_k, affine Mengen H_i, C(z)=OR_i[m_i(z) AND A_i z=b_i], Zertifikatsgröße Σ|m_i|+k·n².

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Thm 1 | Feste Partition: kleinste induktive darstellbare Überapproximation; jede Erweiterung hebt dim H_j um genau 1; <=k(n+1) Erweiterungen; <=k(n+1)+1 Orakelaufrufe (je Σ1/SAT) | [U, V] (n=3, k=2,3; 25+3 Instanzen; 52^k Tupel; max. Erweiterungen 6<=k(n+1)) | 6-7 | — | schwer |
| Limit | C ⊇ Reach im Allgemeinen strikt (Karr-Verlust); Minimalität nur innerhalb der Klasse | [U] | 8 | — | n.a. |
| Prop 2 | Fester Selektor σ: Thm 1 gilt wörtlich; kleinstes Fixpunkt nicht monoton in σ, keine gierige Wahl (alle 256 Selektoren bei n=3 aufgezählt) | [U, V] | 12 | — | decide |
| Prop 3 | Klasse enthält jede poly-Schaltungsinvariante I (m_1=I, A_1=0, m_2=¬I, H_2=∅): kleines masked-affines Zertifikat existiert gdw poly-Schaltungsinvariante (T68-Sandwich R⊆C⊆W); Zählung s^{O(s)}: meiste Invarianten brauchen exponentiell viele Masken | [U] | 15-16 | — | kurz |
| §4 | Maskenfindung: mod-L-Zähler dyadische Zerlegung ≤ n+1 Blöcke; counterexample-getriebene Bisektion fand sie NICHT (23, 36, 49 Masken für n=6,7,8 vs. 6-7) | [V] | 18-21 | — | decide |
| Prop 5 | Exakte stückweise-affine Komposition: Stücke (i,j), Maske m_i(z)∧m'_j(A_i z+c_i), Abbildung z↦A'_jA_i z+A'_jc_i+c'_j | [U], Zählungen [V] | 24 | — | kurz |
| Prop 6 | Zähler F(x)=x+1 mod 2^n stückweise affin mit n+1 Stücken; dyadischer Block F^{2^t}=+2^t hat genau n-t verschiedene affine Abbildungen | [U + V] | 25 | — | decide |
| Elim.-Hindernis | Komposition exakt für funktionale Schnittstellen; für relationale Schnittstelle ∃y(R_1∧R_2) Projektion einer Maske nicht von Mask-and-affine-Form | [U] | 26 | — | n.a. |
| §6 | Nichtrelativierender Zutat (Gate-lokale Relationen, XOR affin, AND affin unter Maske): [?] nicht bewiesen, dass Invariante in poly viele Masken faktorisiert | OFFEN | 28-30 | — | n.a. |
| §8 Addendum | Maskenklasse entscheidet alles (T70 §1): Schaltungsmasken = COMPRESS; affine Masken/Würfel haben bewiesene >=2^n-Schranke für Inner-Product-Graph (T70 Prop 1); Φ-Chart-Klasse hebt sie auf (T70 Prop 3) | Verweis | 36 | — | n.a. |

- Vergleich Z. 33 [R]: Karr 1976, abstrakte Interpretation (nicht neu verifiziert).
- Vorgänger: T68; Nachfolger: T70.

## T70 — Algebraic residual conservation and the mask-class dependence of T69 (theory/T70-algebraic-residual-conservation-2026-11-28.md)

Kopf Z. 1: Tags wie T69; Skript verify-T70/residual.py. Z. 2: Provenienz: Fable (externer Text, Owner-geliefert); affine Relationen + Masken: Owner; Fixed-Partition-Algorithmus: T69.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Prop 1 | Jede affine Teilmenge S⊆G_n={(x,y,x·y)} hat |S|<=2^n; Überdeckung von G_n durch affine Teilmengen in G_n braucht >=2^n Stücke (bent-/isotrop-Schranke, bekannter Typ) | [U, V n=1,2,3] | 8-9 | — | schwer |
| Thm 2 | Residuum-Erhaltung: r=b+x·y; bei Schritt x'=x+a, y'=y+c, b'=b+a·y+x·c+a·c gilt b'+x'·y'=b+x·y (Char 2) | [U, V] (n=3 erschöpfend; 2000 zufällige 12-Schritt-Folgen) | 12-14 | — | decide |
| Prop 3 | Φ-Chart Φ(x,y,b)=(x,y,b+x·y) Involution, bildet G_n auf {r=0} ab, konjugiert Schritt in Translation; Zertifikat 1 Stück, 1 lineare Gleichung, Größe O(n); aber Chart war geliefert (Verifikation der Erhaltungsregel, nicht Entdeckung) | [U, V] | 15-16 | — | kurz |
| Prop 4 | Residuumstransport: Boolesche Matrix M_i mit q_{i+1}(F_i z)=M_i(z)q_i(z) existiert gdw F_i(V_i)⊆V_{i+1}; Kozykel q_{i+2}(F_{i+1}F_i z)=M_{i+1}(F_i z)M_i(z)q_i(z) | [U, V] | 19-21 | — | kurz |
| Honest status | Für Solver-Schaltung S natürliche Residuen q_g=w_g+gate_g(w_a,w_b); Φ_S(x,w)=(x,w+S(x)) konjugiert Graph von S zu {q=0}; NICHT konstruiert: (gekürzt) | OFFEN | 22 | — | n.a. |

- Verweis: T67 §7 (Rang-Phänomene beider Schranken verglichen, Z. 10); T69 Prop 3.
- Nachfolger: T71.

## T71 — Recursive SAT certificates and uniform subroutine composition (theory/T71-recursive-sat-certificates-and-subroutine-composition-2026-11-28.md)

Kopf Z. 1: Tags [U] [H] [V] [?]; verify-T71/sat_recursion.py.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Prop 1 | (R) S(F,p)=S(F,p0)∨S(F,p1) (über F2: q=S+S0+S1+S0S1=0); (B) p vollständig: S(F,p)=F(p); (R)+(B) bestimmen S eindeutig | [U, V] (n<=5, 200 zufällige 3-CNF; jede Einzelwert-Störung verletzt lokale Identität) | 5-6 | — | kurz |
| Prop 2 | Jede unter (B),(E),(U) abgeschlossene Relation C ⊆ {S(F,p)=b}; größte abgeschlossene Relation = {S=b}; kompakte uniforme Zertifikate existieren gdw SAT-poly/poly-artige Schaltungen existieren (unter H ja) | [U, V] | 10-12 | — | kurz |
| Thm 3 | Semantische Äquivalenz: Exists gewinnt expandiertes Spiel E von z gdw Exists gewinnt O von z | [U, V] | 16 | — | schwer |
| Thm 4 | Invariantentransport: I'=I∪{(z,F,b):I(z)∧[S(F,∅)=b]}∪{check states C} ist induktive akzeptierende Invariante von E | [U, V] | 17 | — | schwer |
| §4 | Trennung outer vs expanded echt, aber trennt nichts über Härte (unter H SAT in P); verbleibende Obligation: poly-große induktive akzeptierende Invariante I_D für äußere Kontrolle von D; keine Nicht-Relativierung (alles gilt für SAT^A) | lt. Bericht | 20-23 | — | n.a. |
| Kandidat | Gate-level-Mechanismus: Residuum q(F,p)=0 als Polynomidentität in drei Kopien der Schaltung S (Φ_S-Chart) | OFFEN [?] | 23 | — | n.a. |

- Verweise: T68 (C für M_D), T70 (Φ_S-Chart). Nachfolger: T72.

## T72 — REGEX-001: formal language algebra against the registered proof chains (theory/T72-formal-language-algebra-REGEX-001-2026-11-28.md)

Kopf Z. 1: Tags; verify-T72/language_algebra.py. Z. 2: Wiederverwendung: Myhill-Nerode/Live-Dead-Präfixe bereits etabliert (QE-STAR-REPORT, T38 Lemma O4); OBL-UNIFORM-QE bereits als Update-Zeit-Obligation formuliert.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | Wörterbuch: Nerode-Klasse D_u(L), D_uv=D_v∘D_u; Brzozowski-Ableitungen kommutieren mit Booleschen Operationen; L_s={tt(C): C Schaltung Größe<=s} endliche Sprache <=2^{O(s log s)} Wörter | [U] | 4-6 | — | kurz |
| (a) | Arden-Lemma: X=AX∪B, ε∉A hat eindeutige Lösung X=A*B (60 Zufallsinstanzen) | [U, V] | 9 | — | kurz |
| (b) | Ring: x_T=A^T x_0+S_T b, S_{2k}=S_k+A^k S_k | [U, V] | 10 | — | kurz |
| (d) | Kleene-Matrix-Elimination = Zustandselimination, O(n³) | [U, V] | 12 | — | kurz |
| Folge | Arden entfernt Rekursion, nicht Duplikation (Kreis vs. Formel) | lt. Bericht | 13 | — | n.a. |
| Prop 3 (KORRIGIERT 2026-11-28, Owner) | Frühere Kriterium "affin in v" falsch (jede Boolesche Funktion ist semantisch affin in einer Variablen: f(x,v)=f(x,0)⊕v(f(x,0)⊕f(x,1))); entscheidend sind die KOSTEN des Koeffizienten | korrigiert | 17 | — | kurz |
| Prop 6.1 | Affine Regionen: w=Aw+Bu+c, A streng untere Dreiecksmatrix, nilpotent, w=(I+A)^{-1}(Bu+c) | [U, V] | 27 | — | kurz |
| Prop 6.2/6.3 | Layered-Form exakte Kosten; Merge-Bäume (log N Ebenen): affiner Merge ⇒ gesamte Komposition eine lineare Abbildung, jedes Ausgabebit read-once Parität | [U, V] | 28-29 | — | schwer |
| Korrekturen zu §6 (§7, Owner) | (i) "Cancellation ändert den Exponenten nicht" FALSCH: für d-äre Bäume K^{log_d N}=N^{log_d K}; (ii) Basiszählung {XOR,AND,NOT} vs De Morgan | Rücknahme | 33 | — | n.a. |
| Thm 7.1 | Gewichteter XOR-Baum: L=Σ2^{d_i}w_i, mit W=Σ√w_i, d_i=⌈log₂(W/√w_i)⌉ Kraft-Schranke 2(Σ√w)²; Prior-Art-Notiz: Greedy-Merge a,b→2(a+b) bekannt (Hu-Kleitman-Tamaki 1979, Humblet 1981, Parker 1980; Volltexte nicht gelesen) (T76 §10) | [U, V] (weighted_reconstruction.py); Neuheit nicht beansprucht | 34-35 | — | schwer |
| De-Morgan-Kosten | Affiner Merge (S=4): 4, 40, 52, 928, 1024 Blätter für Ebenen 1-5 (Ebene 5: Parität von 32 Trägern = 32², konsistent mit Khrapchenko) | [V] | 37 | — | decide |
| Prop 7.2 | Entfaltungskriterium des Merge-Baums: De-Morgan-Formelgröße F_m(ℓ) ⇒ Kosten F_m^{log_d N}=N^{log_d F_m}; ℓ=s^c, d≈ℓ^{1-1/c}, F_m=ℓ^a gibt N^{a·c/(c-1)} | [U] | 39 | — | kurz |
| Beob. | Håstad-Tal (Andreev-Typ) De-Morgan-Größe ℓ^{3-o(1)} [R]; wenn Circuit-Min-Merge^A so etwas berechnet, F_m>=ℓ^{3-o(1)}>ℓ^{2+β} für β<1 und direkte Entfaltung (Zeile gekürzt) | OFFEN [?], EXTERN | 40 | — | n.a. |

- Relativierung (Z. 24): alles in §1-§4 relativiert. Nachfolger: T73, T76 §10 (Prior-Art-Notiz).

## T73 — Constructive merge-level elimination (theory/T73-constructive-merge-level-elimination-2026-11-28.md)

Kopf Z. 3: Tags [U] auf Papier bewiesen, [V] Skript (verify-T73/direct_block.py, register.py, architecture.py), [?], [R]; Quelle MMW19 (McKay-Murray-Williams) Lemma 3.1. Codex-Audit-Block C73 (Z. 73-77).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Lemma 1.1 | Direkter Block: Multiplexerbaum auf niedrigen k Bits, b=2^k, 3(b-1)<s; B_j(x)=T(x) für x∈[jb,(j+1)b); Gate-Liste/Verdrahtung hängt nur von k ab | [U,V] | 11 | — | decide (kleine k) / kurz |
| Prop 1.2 | MMW-Induktion überlebt Ersatz der Blätter durch N/b Blöcke; Bottom-Merge-Ebenen (Intervall <=b) exakt eliminierbar (Erfolgsbits ≡ 1) | [U] | 13-18 | — | kurz |
| Zeile 20 (Rundung) | "d'=2^{⌈(n-k)/h⌉}<=d_max mit d'^h=N/b exakt" | WIDERLEGT (Codex-Audit 2026-11-28, Z. 20, 74): d' kann d_max überschreiten; Reparatur nichtuniforme Arität (Konstanten, Z. 75) | 20, 74-75 | — | decide |
| Prop 2.1 | F=ℓ^a: F^h=(100 s log s)^{ah}(N/b)^a; Gewinn b^a bei gleichem h, ≈aε im Exponenten von N; Beispiele (n=200,ε=0.1,c=6,a=2): 2.939→2.759; (n=400,ε=0.05): 2.774→2.699 | BEDINGT (auf Reparatur, "author-checked only"); numerisch VERIFIED-Skript | 26-27, 77 | — | n.a. |
| Prop 4.1 | Zählung: höchstens (3(s+n)²)^s Größe-s-Schaltungen; Fenster B>C·s·log(s+n) hat nichtrealisierbares Muster; verbleibende Tiefe >= log_d(N/(C s log s)); Gewinn gedeckelt bei (C s log s)^a | [U, V numerics] | 37-38 | — | kurz |
| §6.1 | Khrapchenko: XOR_n De-Morgan-Formel >= n² Blätter; Gleichheit für n Zweierpotenz (4,16,64,...); für allgemeines n nicht bewiesen, scheitert bei n=3 (XOR_3=10, exhaustive DP) | [R]/[V] | 46 | — | decide (n=3) |
| §6.1 Korr. | 2026-11-28 (T76 §10): gewichtete XOR-Baum-Optimierung mit Merge a,b→2(a+b) ist PRIOR ART (Hu-Kleitman-Tamaki 1979; Humblet 1981; Parker 1980) | Korrektur | 47 | — | n.a. |
| §6.2 | Prop 7.2 von T72 ist nur ausreichend (Entfaltung Gate für Gate), nicht notwendig und kein "iff" für CJW20 | Korrektur | 49 | — | n.a. |
| §6.3 T07 | Graph-Zeile T07-LEMMA "L(C)<=2^r(2S+1) für jede De-Morgan-Schaltung mit r Gates Fan-out>1" (ASSESSOR_UNVALIDATED): auf Entfaltungsebene FALSCH [V] (C=AND_j(z∨y_j)...); Lemma 6.1 (Pfad): in Einzelquellen-DAG mit r'=E-V+1 gibt es <=2^{r'} Wurzel→v-Pfade, Formel <=2^{r'}(S+1) Blätter | alte Form WIDERLEGT (Entfaltung); Lemma 6.1 [U,V] | 50-51 | — | kurz |
| §6.4 | Greedy gewichteter XOR-Baum (analytisch): Kosten C=Σw_i 2^{d_i}; Merge der zwei Kleinsten a<=b zu 2(a+b) | [U,V] (aber Prior Art) | 52 | — | schwer |
| §8 Status | Weitere Merge-Ebenen entfernbar: keine etabliert; Merge-Formel klein genug für CJW20: OFFEN, keine Annahme | OFFEN | 66, 71 | — | n.a. |

- Schranke: Gewinn <= (C s log s)^a (Z. 38); Gewinn b^a bei gleichem h.
- Gegenbeispiele: Zeile 20 Rundung (nichtuniforme Arität behebt); T07 C=AND_j(z∨y_j); XOR_3=10.
- Vorgänger: T72 Prop 7.2, T52/T48/T72 (Z. 42); Nachfolger: T85 (Statusledger), T76 (§10).

## T74 — Observational Factor Algebra (OFA): compatibility derived, not postulated (theory/T74-observational-factor-algebra-2026-11-28.md)

Kopf Z. 3: CLAIMED (Claude family), nur PI-verifiziert (verify-T74/ofa.py, F_5 exhaustiv/zufällig); Neuheit NICHT beansprucht (Kohlas, KMW, Hankel-Rang).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Prop 1 | Lineares T:F_X→F_Y induziert Abbildung F_X/O_X^⊥→F_Y/O_Y^⊥ gdw T(O_X^⊥)⊆O_Y^⊥ gdw T*(O_Y)⊆O_X | BEWIESEN lt. Bericht + VERIFIED-Skript (400 Zufallsfälle); später: BEKANNT (GRS 2000; T38; KMW 2017), Z. 44 | 12-14, 44 | — | kurz |
| Prop 2 | Bilineares B descendet gdw B(O_X^⊥,F_Y)⊆O_Z^⊥ und B(F_X,O_Y^⊥)⊆O_Z^⊥ | [U]; später ersetzt (siehe Korrektur) | 19-21 | — | kurz |
| Lemma 4 | Tensor/disjunkte Variablen: f⊗g kompatibel mit O_Z=O_X⊗O_Y immer | [U, verified] | 24 | — | kurz |
| Lemma 3 | Hadamard/geteilte Variablen: B(U,F_X)⊆U gdw U Koordinatenideal {f: f|_S=0}; keine Kompression außer Koordinaten-Fallenlassen (alle 64 Unterräume von F_5^3 erschöpfend) | [U, verified] | 25-28 | — | decide (F_5^3) / kurz |
| §5 | Minimales O = Rückwärtsabschluss, Dimension = Hankel-Typ-Rang; effiziente Konstruktion kleiner O: OFFEN | OFFEN | 32-35 | — | n.a. |
| §7 Korrektur (T75) | Prop 2 (total F_Y) hinreichend aber zu stark; Arbeitsbedingung reachable-relativ B(O_X^⊥,⟨R_Y⟩)⊆O_Z^⊥; Lemma 3 nur für totale Faktorräume; effiziente Konstruktion poly unter Unit-Cost über Q (KMW), PIT-hart im Bitmodell, über Semiringen PSPACE-hart | korrigiert | 44-46 | — | n.a. |

- Nachfolger: T75 (Literatur); keine Lean-Datei.

## T75 — OFA-001: literature composition of OFA (theory/T75-ofa-literature-composition-2026-11-28.md)

Kopf Z. 3, Bottom line Z. 5: "OFA contains no new mathematics beyond a re-assembly of known results; no PNP-001 obligation is discharged or reduced." Status CLAIMED, PI-verified (verify-T75/ofa_literature.py).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1-§5 | Kohlas-Bewertungsalgebren; GRS-Backward-Completeness: O* vollständig, kleinste, stabilisiert in <=n Schritten (30 Zufallsfamilien; Test A); KMW: minimale Dim = rank Hankel = rank(F·B) (Test B; 40 Bäume × 300 Kontexte); Test B2: 64 Unterräume von F_5^3 erfüllen relative Bedingung vs. 8 unter totalem F_Y; Test C: erreichbarer Raum quadratischer Spalten {1,i,C(i,2)} Dim 7 für N=12,40,200; Lovász (C5: Rang 1,3; K4 gewichtet 2,8,16); FAQ (Test E: 3 Ordnungen gleich, max. Zwischentabelle 9 vs 27; sum/max-Vertauschung 18 vs 12) | EXTERN (Literatur) + VERIFIED-Skript (alle Sektionen bestanden) | 6-38 | — | decide (Tests) |
| Test F | 1-dim Automat μ(x,y)=2xy auf DAG mit h Knoten: Wert > 2^h Bit (10588 Bit bei h=12, Baumgröße 8191); arithmetische Kosten h, Bit-Kosten exponentiell | VERIFIED-Skript | 27 | — | decide |
| §7 | ETABLIERT: Prop 1, minimale Dim=Hankel-Rang, Verbindungsrang=Orbitzahl, Variablenelimination; NEU (bescheiden): reachable-relative Form (Korrektur C75: nur hinreichend, nicht notwendig); SUPERSEDED: T74 Prop 2 total; kein T74-Anspruch falsch gefunden | lt. Bericht | 44-48, 53-54 | — | n.a. |
| §8 | OBL-UNIFORM-QE, OBL-R10-CJW-BRIDGE, OBL-W-C, OBL-W-FG, OBL-READJUDICATE: NICHT erledigt, nicht reduziert | lt. Bericht | 49-51 | — | n.a. |

- Korrekturen: Block C75 (Codex-Audit 2026-11-28): "reachable-relative" ist nur hinreichend (Z. 23, 46, 53).

## T76 — OFA + RSC + ATRC: recursive compression, decisive transfer to MMW19, structural rank-to-formula transfer (theory/T76-ofa-rsc-recursive-compression-2026-11-28.md; Owner-Mandat /root/contracts/T76-REPAIR-OWNER-2026-11-29.md)

Kopf Z. 3: Tags [C] klassisch, [U], [V] (verify-T76/{rsc,atrc,chain}.py, keine unabhängige Prüfung), [H], [?], [R]. Formal INCOMPLETE bis Codex-Check (Mandat, Addendum).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §2b | Relative Nerode-Abschluss: Rückwärtsabschluss relativ zu erreichbarer Spanne R ist kleinster kompatibler Beobachtungsraum auf R | [U,V] (rsc.py V1-V7) | 13 | — | kurz |
| §2d | Hadamard-Quadrierung von 1·1ᵀ+uvᵀ hat Rang 2^k+1 (kein Kollaps); skalares Quadrieren Dim 1 aber 2^k Bit | [U,V] (V3) | 15 | — | decide |
| §3 | Entscheidender Transfer auf MMW19: Merge Circuit-Min-Merge^A[s] ist nicht bilinear/affin; Fehlerstellen: (1) Interface=Nerode-Quotient >=2^{Ω(s log s)} Klassen (Zählgrenze T73), (2) gemeinsame Komponente u = globaler Zeuge, (3) Entfaltungsexponent N^{a·c/(c-1)} unabhängig von ε; CJW20 braucht a <= (2+β-ε)(c-1)/c. Ergebnis: "nothing closes" | [U,V]; Ergebnis negativ | 20-26 | — | n.a. |
| §4 ATRC | Reduziertes Interface: dim Q=rank(VᵀU) (Rang-Nullität); Hadamard r(A⊙B)<=r(A)r(B) scharf (2^k+1); über Char 2 ist Hadamard-Quadrieren entrywise Frobenius ⇒ Rang nicht wachsend (GF(8), 300 Zufall, atrc.py) | [C,U,V] | 29-31 | — | kurz |
| §5A | Breite-r-Kette über F2, balancierter Split: W(1,2,3,4,8,16)=1,4,10,16,64,256 (W(2^m)=r²; XOR_3=10); Exponent 1+2log₂r | [U,V] (chain.py) | 35 | — | decide |
| §5B | Affin z'=az+b: L_b(2^k)=2N²-N exakt (verifiziert N=2,3,4; N=3 gibt 18); untere Schranke N² (Khrapchenko) ⇒ Θ(N²) (Faktor <=2) | [U,V] | 36 | — | decide |
| §5C | Gegenbeispiel "niedriger Rang ⇒ simultan triangularisierbar": swap [[0,1],[1,0]] und Transvektion [[1,1],[0,1]] über F2: beide Rang 2, M+I verschiedene Kerne (1,1) vs (1,0) | Gegenbeispiel [U,V] | 37 | — | decide |
| §6 Thm | Unitriangular M_1..M_N, konstante Eintragsformeln: Eintrag Abstand d hat Formelgröße N²(log N)^{2(d-1)}-Typ | BEDINGT/INCOMPLETE → Anhang A (Autor-geprüft, nicht unabhängig) | 40-47 | — | schwer |
| §6(iii) | Hindernis für echten Merge: unitriangular ⇒ unipotent ⇒ M^{2^k}=I, det=1; Koopman-Linearisierung des Merge hat 0/1-Funktionsmatrizen, singulär | [U] | 46 | — | kurz |
| App. A Thm A | F_d(m)<=C_d m² λ^{2(d-1)}, C_1=2, C_d=2(2(d-1)√C_{d-1}+1)²; C_1..C_6=2, 29.3, 1027, 7.5e4, 9.6e6, 1.9e9; F_r(N)=O_r(N²(log N)^{2(r-2)}) | Autor-geprüft, numerisch geprüft bis N=2^16; NICHT unabhängig verifiziert | 139-142 | — | schwer |
| §10.1/10.2 | Prior Art: Huffman-exponentiell (HKT 1979, Humblet 1981, Parker 1980 [R]); Lee 2007: L(PARITY_n)=n²+k·2^l-k² für n=2^l+k, 0<=k<2^l (Aussage nicht gelesen); BST 1990 Thm 6 gelesen (nilpotent NUDFA ⇔ Polynom Grad m) | EXTERN / BEKANNT | 63-68 | — | n.a. |
| D1-D5 (§10.3) | Lemma D1: deg((M_1⋯M_L)_{ij})<=(j-i)δ<=(r-1)δ unabhängig von L; D2 (Reed-Muller) |supp f|>=2^{N-D} (N=4 exhaustiv 65535, N=9 zufällig); D3 Zählung Schaltungen <=(n+s)(16(n+s)²)^s; Cor D4/D5 unitriangulare Kette mit F2-linearer Ausgabe berechnet Gap-MCSP-Funktion nur wenn (r-1)δ>=N-O(t log(t+n)) | [U,V] (degree.py); D1 Spezialfall BST Thm 6 | 70-77 | — | schwer |
| §10.4 | Lokale Rekursion Exponenten: r=2: 2.000 (L_b=2N²-N); r=3: 2.589(≈log₂6); r=4: 2.733; r=5: 2.875; r=6: 3.025; r=7: 3.206 (exakte Greedy-Werte N=2^12,2^13); nur r=2 erreicht 2 | numerisch [V] | 85 | — | decide |
| §10.5 | MMW19-Merge im CJW20-Regime: Interface-Dimension d>=⌈log_q K⌉=Ω(s log s) (Korrektur: nur Ein-Hot-Linearisierung gibt d>=|Nerode|-1); Singularität; "No genuine missing implication found" | [U]; Korrektur 2026-11-28 | 88-94 | — | n.a. |
| §11/§11b | Multiway-Dreiecks-Formelrekonstruktion: F_r(L)=O_r(S L²(1+log L)^{r(r-1)-2}); Verfeinerung (log-Potenz 4(r-2)) | INCOMPLETE (Codex-Audit, Ableitungslücke, NICHT widerlegt; C76/C76b) | 102-126, 132 | — | schwer |
| §11b Satz N_k | N_k:=C(B,k)C(d-1,k-1)<=B^k | WIDERLEGT (d=5,k=2: N_2=4C(B,2)=2B(B-1)>B² für B>2); korrekt N_k<=c_{d,k}B^k, c_{d,k}=C(d-1,k-1)/k! ; Konstanten c_1=3, c_2≈84, c_3≈5.7e3 INVALID | 124, 152 | — | decide |
| C76b / Mandat | Reparierte Rekurrenz A_d(Bm)<=(1+1/B)A_d(m)+D_dΣ_{k=2}^d B^{2k-1}Ā_{d-k+1}(m)+D_d S B^{2d}/m; Ergebnis A_d(L)=O_d(S B^{4(d-1)}), F_r(L)=O_r(S L²(1+log L)^{4(r-2)}) | CLAIMED (Owner-Reparatur, NICHT unabhängig verifiziert); Autorprüfung dreier Punkte (B_j-Wachstum, Normalisierung, Basisfall) bestanden; Codex-Check offen | 152-160; Mandat 1-5, Addendum A-C | — | schwer |
| Mandat 1 | Exakte Ungleichung log_B(A_d/S)<=4(d-1) ohne Präfaktor: FALSCH (nested_bound.py: 5.0,4.6,4.4,4.3 für d=2; 9.2..8.4 für d=3); asymptotische Schranke A_d=O_d(S B^{4(d-1)}) nicht widerlegt | WIDERLEGT (exakte Fassung ohne Präfaktor) / OFFEN (asymptotisch) | Mandat Z. 3-5; T76 Z. 161 | — | decide (numerisch) |
| Mandat 2 | bary_bound.py: eps(m)=log2(g/m^2)/log2(m); Tabelle (Zeilen log2 m=16, 63, 252; Spalten d=1,2,3): 0.656 1.181 1.694 / 0.386 0.598 0.811 / 0.171 0.263 0.356; fallend in m, vereinbar mit eps->0 (weder bewiesen noch widerlegt) | VERIFIED-Skript (numerisch), kein Beweis | Mandat Z. 6 | — | n.a. |
| Mandat Addendum A-C | Blockgröße B=2^{⌈log2 log2 L⌉} konstant über Ebenen, h<=B; Basisfall F_1(2m)<=4F_1(m)+4Sm, A_1(L)<=3S; Induktionsschluss 2k+4(d-k)<=4(d-1) (k>=2), 2d<=4(d-1) (d>=2) | CLAIMED, NICHT unabhängig verifiziert; PI-Rechnung nur für Arithmetik der Basis/Exponenten; Summationsschritt C und Rekurrenz selbst nicht neu hergeleitet | Mandat Addendum | — | schwer |

- Schranken: F_r(L)=O_r(S L²(1+log L)^{4(r-2)}) (CLAIMED, INCOMPLETE; Gültigkeit: Fixed r, obere dreieckig über F2, Eintrags-Formeln <=S Blätter, B=2^{⌈log2 log2 L⌉}, L groß); Thm A (unitriangular) F_d(m)<=C_d m² λ^{2(d-1)}.
- Gegenbeispiele: swap/Transvektion (§5C); d=5, k=2 für N_k<=B^k; fehlendes Präfaktor-freie Log-Ungleichung.
- Korrekturen/Rücknahmen: §6 Thm → Anhang A (CONDITIONAL); §10 Prior-Art-Korrektur (HKT/Humblet/Parker; T72 Thm 7.1, T73 §6.1/§6.4 als bekannt eingestuft); §10.5 Punkt 1 Interface-Dimension korrigiert; §11/§11b INCOMPLETE; N_k REFUTED.
- Verweise: T74, T75, T66 §1/§9, T67, T72 §6-7, T73, T78 §10-§11 (Gap-Multiway, verify-T78/weights.py, Z. 128), T85.
- Hinweis: Mandat- und Berichtsstatus: formal INCOMPLETE bis Codex-Prüfung (Mandat "stays formally INCOMPLETE until the Codex check").

## T77 — HAC-001: Heterogeneous Algebraic Composition (theory/T77-hac-heterogeneous-algebraic-composition-2026-11-28.md)

Kopf Z. 3: Tags [C], [R], [U], [V] (verify-T77/hac.py, eigenes Skript); "Nothing here is independently verified; novelty is NOT claimed"; keine Obligation berührt. Audit-Block C77 (Z. 73-75).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §0 | Q=ΣΠF_iΠK_e; Q=FᵀKG; K=UVᵀ ⇒ Q=(FᵀU)(VᵀG) | [C,V H1] | 5 | — | kurz |
| Prop 4.1 | Unabhängige Variation F=Pa, G=Rb: jede exakte bilineare Faktorisierung braucht m>=rank(PᵀKR), m=ρ genügt | [U/C, V H1-H3] | 18 | — | kurz |
| Prop 4.2 | K=UVᵀ: M=(PᵀU)(VᵀR) ohne Materialisierung von K; Kosten O(k·dp·n₁+k·dr·n₂) | [U] | 19 | — | kurz |
| Prop 4.3 | Korrelierte erreichbare Paare S⊆A×B: minimale exakte bilineare Dimension = min{rank M′: M′∈M+W^⊥} | [U,V H2] | 20 | — | schwer |
| §5 | Tucker global exakt (Ränge 2,2,2 vs 5); Gegenbeispiel lokal ≠ global: geteilte Koordinate x in K₁(x,y),K₂(x,z) (Hadamard) | [U/C, V H4] | 24-25 | — | decide |
| §8 | Semiring-Homs N→B, N→F2, N→Z_m; keine Homs: B→N, F2→B; Zählen→Parität verfälscht "2 Wege" (count 2, parity 0, exists 1) | [C, V H5] | 35 | — | decide |
| §9 | Azyklisch: paarweise ⇒ global konsistent (200 Pfadinstanzen; Beeri-Fagin-Maier-Yannakakis [R]); zyklisch: drei ≠-Constraints auf 3-Zyklus paarweise konsistent aber global unerfüllbar | [C, V H6] | 38 | — | decide |
| §10 | CJW20-Parameter (ECCC TR20-065 lokale Kopie): Thm 1.6 MCSP[N^α] keine probabilistischen De-Morgan-Formeln N^{2+α-ε}; Fragmenttabelle des Merge: Mux-Blöcke exakt O(b); Agreement-Test affin; lex. Min Ordnungs-Kopplung (strikt dreieckig Rang m-1 [V H7], aber F2-Grad m, nicht fast quadratisch nach T76 §6); H-Circuit C_H Darstellung unbekannt; finales AND linear | [U] | 41-49 | — | n.a. |
| §10 Ergebnis | Keine vorher fehlende Implikation gegen CJW20-Schwelle; OBL-UNIFORM-QE, OBL-W-C, OBL-W-FG, OBL-R10-CJW-BRIDGE, OBL-READJUDICATE unberührt | lt. Bericht | 51 | — | n.a. |
| §13 | Synthese: F1 Mux eliminierbar, F2 Universal-Circuit-Auswertung (Boolesches DAG mit Sharing, Tiefenreduktion), F3 Äquivalenz-Kopplung, F4 H-implementierte Suche (unstrukturiert), F5 AND-Baum | [U]; Synthese-Caveat Codex: NICHT als "keine Fragmentzerlegung liefert Schranke" lesen (C77 (E)) | 59-69, 75 | — | n.a. |

- Korrekturen: C77 (A): "Kopplungsrang >= Nerode-Zahl" nur für Ein-Hot/Koopman-Linearisierung; allgemein ρ>=⌈log_q K⌉. Identifikator-Korrektur Z. 12: arXiv 1609.05382 ist Fongs DPhil-Thesis, nicht "Decorated corelations".
- Verweise: T25, T38, T48, T52, T66/T67, T69, T70, T73, T76 §6/§11, T78 §10-§11 (Z. 71).

## T78 — GIC-001: Graph Interface Compression, promise-aware (theory/T78-gic-graph-interface-compression-2026-11-28.md)

Kopf Z. 3: Tags [C] [R] [U] [V] (verify-T78/gic.py, eigenes Skript); keine Neuheit; keine Obligation berührt. Audit-Block C78 (Z. 61).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | Ein-Weg-Nachrichtenzahl (ohne Promise) = #verschiedene Zeilen (Nerode-Quotient); Rang <= #Zeilen; D>=⌈log₂ rank⌉ (Mehlhorn-Schmidt; Quelle nicht verifiziert) | [C,V]; Zitat unverifiziert | 8-10 | — | kurz |
| Thm 2.1 | Promise-bewusst: minimale deterministische Ein-Weg-Nachrichtenzahl = χ(Konfliktgraph) | [U,V] | 12 | — | kurz |
| §3 | Patch-Lemma: C(f)<=C(g)+c_b mit c_b<=(n-β-1) (f,g unterscheiden sich in einem ausgerichteten Block); für CJW20 (plain MCSP[s(N)]) ist das Gap-Budget 0: keine Promise-Elimination verfügbar; Promise hilft bei multiplikativen Lücken t>2s+c | [U; V exhaustiv in Miniatur] | 14-16 | — | decide (Miniatur) |
| §6 | MMW-Interface hat <=2^{O(s log s)} Klassen (Zählung) | [U] | 22 | — | kurz |
| §7 | Kleines χ ist kein effizienter Update-Algorithmus (Klasse bestimmen ist schwer; χ NP-hart); keine Obligation berührt | lt. Bericht | 24 | — | n.a. |
| §9 | Gap-Multiway-Zerlegung f=⋁_j f_j: akzeptiere gdw jeder Block exakten lokalen Test C(f_j)<=s+c besteht; Gegenzählung (Lupanov): Block der Größe b≈s log s kann jede Funktion tragen; im CJW20-Regime (plain MCSP): d<1, kein Block eliminierbar | KNOWN_COROLLARY, Neuheit ungeprüft | 28-31 | — | n.a. |
| §10 | max_j C(f_j)<=C(f)<=Σ_jC(f_j)+c(d-1)+O(k) | [U,V] (KNOWN_COROLLARY) | 36 | — | kurz |
| §10 "δ-unabhängig" | Behauptung "unabhängig von δ" | SUPERSEDED/zurückgenommen durch §10a (gilt nur für Gap-relaxiertes Variantenmodell, nicht für AND_j MCSP_s(f_j)) | 38 | — | n.a. |
| §10a | Exaktes lokales MCSP_s: lokale Länge M=N^{1-δ}, β=(α-η)/(1-δ); CJW20 Thm 5.5 ⇒ F_loc>=M^{2+β-o(1)}=N^{2+α-η-2δ}; Defizit zum Ziel N^{2+α-5η}: 4η-δ>=2η | [U,V]; "premise small local formulas refuted by CJW20" | 52-54, 58 | — | n.a. |
| §10b(b) | Skaliertes lokales Gap-MCSP[s,s′]: CONDITIONAL (Codex): braucht Gap-MCSP-Formel-Schranke mit angegebenem Fenster, die CJW20 Thm 1.6/5.5 nicht aussagt | CONDITIONAL | 59, 62 | — | n.a. |
| §11 | Gewichtete Entfaltungskosten L=cᵀ(I-B)^{-1}a=Σ_v w_v a_v; MMW-Instanz: Kopien Tiefe k = F_m^k; Zahlentabelle (α=0.1, η=0.01, c=6): a=1.5: orig/T73 N^{2.52} (verfehlt +0.47), T73+gap N^{1.73}; a=2: N^{3.33} (+1.28); Verdikt: erfüllt nur für a(F_m)≲1.5 mit Gap-Rundung, unerreichbar für echten Merge, a unbekannt | [U,V] (weights.py); Scope Codex: nur OBERE Schranken der betrachteten syntaktischen Entfaltung | 45-48, 61-62 | — | decide (Zahlen) |

- Korrekturen: §10 "δ-independent" → §10a/§10b; §11 Skop-Einschränkung (C78 (E)); Z. 9 Mehlhorn-Schmidt-DOI falsch geraten.
- Verweise: T72, T73, T76 §10, T79 §4; Nachfolger T79.

## T79 — F2 closure attempt (theory/T79-f2-closure-attempt-2026-11-28.md)

Kopf Z. 2: Tags [R] [U] [V] (f2mux.py, gic.py, weights.py) [?]; alles CLAIMED, eigene Familie; T77/T78 vom Owner nicht auditiert. Block C79 (Z. 35-36).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §0.1 | "F2 hat bekannte Formelgröße s^{O(log s)}" | ZURÜCKGENOMMEN (RETRACTED; unbegründet für beliebige Beschreibungen; F2 für erreichbare Beschreibungen OFFEN; Proofbook 19032/19039/19040) | 5 | — | n.a. |
| §0.2 | "Interface-Rang >= Nerode-Zahl / exponentielle Interface-Barriere" | ZURÜCKGENOMMEN: ⌈log_q K⌉<=rank<=K; Zustandszahl exponentiell (skizziert), algebraische Dimension unbestimmt (>=Ω(s log s)) | 6 | — | n.a. |
| §0.3 | T78 §10 "δ-unabhängige lokale Schranke" | KORRIGIERT (nur Gap-relaxiertes Modell, nur bedingt; exakt: Defizit 4η-δ) | 7 | — | n.a. |
| §0.4 | T77 §13 / T78 §11-Verdikt: F2/F4 sind Fragmente UNSERER Zerlegung, nicht von MMW erzwungen | Korrektur | 8 | — | n.a. |
| §2 Lemma (Slack) | Nichtkanonischer Selektor: "irgendeine Schaltung Größe <=s′ konsistent mit Eingaben", s<=s′<t-(slack): YES ⇒ gültiger Kandidat (Vollständigkeit) | [U] bewiesen lt. Bericht | 17 | — | kurz |
| §2 Evaluator | L←2+4w(1+L) gibt L_D(w)=(4w)^D(1+O(1/w)) nur als Wachstumsaussage (C79 (F2): kein exakter Zähl-Satz; f2mux.py nur kleine Instanzen) | [V] klein; korrigiert | 19, 36 | — | decide (kleine w,D) |
| §3 | Tseitin: gültige Beschreibung hat eindeutige Lösung z (azyklisch); Verifikation gegebenes z kostet O(s²) Blätter pro Punkt | [U] | 22 | — | kurz |
| §4 | Evaluationsmatrix E[c,x]=c(x) hat VOLLEN Rang N über jeden Körper (Delta-Funktionen haben Größe O(n)); Interface-Matrix M[g,ctx]: ⌈log_q K⌉<=rank<=min(K,#ctx,2^b), dazwischen unbestimmt | [U] | 25-26 | — | kurz |
| §4 | T76 §6-Konsequenz: selbst Rang Ω(s log s) gibt (1+log N)^{2(d-1)}=2^{Ω(N^α log N loglog N)} ≫ Budget für unitriangulares Kettenmodell | [U] | 27 | — | n.a. |
| §6 | Weder Akzeptanz-Ergebnis erreicht; kein konstruktiver Schluss für OBL-R10-CJW-BRIDGE (unberührt); Fehlerstellen P1: Zertifikatserzeugung = F2 (Zirkularität) | OFFEN | 33 | — | n.a. |

- Verweise: T73, T76 §10, T77 §13, T78 §10-§11; Nachfolger T80.

## T80 — Joint F2/F4: exact candidate-compatibility rank, bounded-depth correction, joint/top-down analysis (theory/T80-joint-f2f4-compat-rank-2026-11-28.md)

Kopf Z. 2: Tags [U] [V] (compat_rank.py, f2mux.py) [R] [?]; CLAIMED, eigene Familie, NICHT unabhängig verifiziert.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Thm 1 | Kompatibilitätsmatrix M[g,C]=[C|_I=g], K=#{g: ∃ zulässiges C mit C|_I=g}: rank(M)=K über jeden Körper (jede Spalte genau eine 1; K×K-Identität auf C_g) | [U,V] BEWIESEN lt. Bericht | 6-7 | — | kurz |
| Thm 2 | Mux-Baum realisiert jede Funktion auf β′ Bits mit <=3(2^{β′}-1) Gattern (exhaustiv β′<=4: max 0,3,9,21,45); jede exakte lineare Faktorisierung von M hat Innendimension >=K=2^{Ω(min(b,s))} | [U,V] | 8-9 | — | decide (β′<=4) |
| Tabelle | Evaluationsmatrix voller Rang N; M Rang genau K; Φ[g,ctx]: offen (<=#Zeilen); beobachtungsabhängige Komposition, nichtlineare Darstellung: offen | lt. Bericht | 10-17 | — | n.a. |
| Lemma 2.1 | C(g_1⊔…⊔g_d)<=Σ_kC(g_k)+3(d-1) (Mux-Baum über hohe Bits); Erfolgsbit 1 wenn ΣC(g_k)<=s-3(d-1) | [U] | 20 | — | kurz |
| Thm 4.1 | Unbedingt: keine Klasse von Fan-in-2-Schaltungen konstanter Tiefe D stellt alle Funktionen mit Schaltungsgröße <=s dar (Parität: Größe O(n), Tiefe-D hängt von <=2^D Eingaben ab ⇒ D>=log₂n) | [U,V] (BEWIESEN lt. Bericht) | 29 | — | kurz |
| §4 | Evaluator bei Tiefe ⌈log₂n⌉: CONDITIONAL auf Extrapolation (L≈(4w)^D asymptotisch, f2mux.py klein); Controlled-Reference-Klassen: Formeln in ALOGTIME/NC1 (Buss 1987 [R] nicht beschafft) | korrigiert | 30-31 | — | n.a. |
| Anhang 2026-11-29 | Zwei-Block-Erfolgsmatrix M[f,g]=1[CC(h_{f,g})<=s], h_{f,g}(b,x)=b?g(x):f(x), s=(1+δ)s0; Rang = Anzahl unterscheidbarer Zustände 2^{Θ(s0 log s0)} (entspricht trivialer oberer Schranke); Zuordnung zu Φ[g,ctx] ungeprüft | CLAIMED (Owner-Herleitung, PI-Logikcheck, nicht unabhängig geprüft) | 44-46 | — | schwer |

- Auditumfang T73-T79 Z. 33-39: Retractions s^{O(log s)}, rank-vs-Nerode, T78 §10→§10a-b; Ergebnis Z. 42: "No constructive implication and no obstruction for the actual MMW merge matrix".
- Vorgänger: T79; Nachfolger: T81.

## T81 — Uniform state collision / constructive refutation (theory/T81-constructive-refutation-state-collision-2026-11-28.md) und Wiederholungsprüfung (theory/T81-T83-rerun-with-CJSW-source-2026-11-29.md)

Kopf Z. 2: Tags [R] [S] [U] [?]; CLAIMED, eigene Familie, NICHT unabhängig verifiziert (Codex-Audit ausstehend).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §0 | Route bereits untersucht (OBL-W-D, OBL-W-D-COLLIDE; CJ1-CJ4 16800-16803, 16814, 16843, 17195-17197, 17684; T5 U1; T26); Owner-Kollisionsbedingung äquivalent zur Update-Kosten-Obligation O* | lt. Bericht | 5 | — | n.a. |
| §1 | CJSW (Chen-Jin-Santhanam-Williams, arXiv 2203.14379, lokal) Thm 1.4; MMW19 Thm 1.2 (unbedingt, Streaming Õ(s) Raum, Σ3SAT^A-Orakel) | EXTERN [R] | 8-10 | — | n.a. |
| §2 | Korrekter Algorithmus ist injektiv auf kompakten Eingaben (CJ4); unbedingte Pigeonhole-Kollisionen bei Zustand S Bits für Eingaben Größe <=S/(c log S) | [U] | 14-17 | — | n.a. |
| §4 | A^S (MMW-Baum mit SAT-Solver S): unter H korrekt auf kompakten Eingaben, daher injektiv | [U] | 23 | — | n.a. |
| §5 | Unbedingt: jeder korrekte deterministische Streaming-Algorithmus für search-MCSP[s] hat Zustand >=⌈log₂K′⌉=Ω(min(N,s)) Bits, K′>=2^{(s′/3+1)/2}, s′=s-O(n) (benutzt T80 Thm 2) | [U] | 25 | — | schwer |
| §6 F1-F5 | Konstruktionsversuche scheitern präzise (Prism/SCC/T52/OFA/HAC/GIC/RSC wirken nur auf gegebene Struktur; F2 Uniformität; F3 Zählung; F4 Enumerator A*; F5 A_H-spezifisch) | OFFEN/negativ | 29-34 | — | n.a. |
| §8 | Route schon im Bestand; Owner-Bedingung = O*/MMW-Prämisse (kompakte Eingaben), mindestens so stark wie P!=NP; Implikation bewiesen, Konstruktion/Existenz offen; keine Obligation berührt | lt. Bericht | 44 | — | n.a. |
| Rerun §T81/T82 §2 | CJSW Thm 1.4 Beweisstruktur wie in T82 behauptet; Einschränkung: Thm 1.4 verlangt polylogtime-uniforme AC0-Konstruktion der Gegenbeispiele, T82 ersetzt durch bloße Existenz (E); C=>E nachgerechnet | bestätigt mit Einschränkung (Prüfung durch Agent gleicher Familie, früheres Verdikt INCOMPLETE beruhte auf Snapshot ohne CJSW-Quelle) | Rerun 5-9 | — | n.a. |

## T82 — Uniform state-collision theorem: statement, MMW chain check, DISJ bridge, fingerprint control, oracle counter-model (theory/T82-state-collision-target-controls-2026-11-28.md)

Kopf Z. 2: Tags [R] [S] [U] [V] (verify-T78/fingerprint.py) [?]; CLAIMED, eigene Familie, nicht unabhängig verifiziert (kein fähiger Fremd-Familien-Reviewer erhalten).

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 Ziel C | Für jeden deterministischen uniformen orakelfreien Ein-Pass-Algorithmus A mit Raum/Update <=s(n)^{c_A} gibt es Kollision; Kette: s(n)=2^{⌈log₂n⌉²}, MMW Thm 1.3 kontrapositiv | [U] | 4-6 | — | n.a. |
| §3 Fingerprint | P_f(a)=Σf_i a^i; bad a<=(K²/2)(N-1); für m>n+2log₂K gibt es gutes a; Horner z←az+f_i: Zustand m Bit, KEINE Kollision auf F_{n,s}; strukturierte Punkte scheitern [V] (a=x mod x^28+x^3+1, N=64: Vielfaches mit Koeffizienten 3 Intervallindikatoren ⇒ Größe O(n)) | [U,V] (fingerprint.py) | 11-14 | — | decide (N=64) |
| §4 Orakel-Gegenmodell | Güte von a in PSPACE prüfbar; relativ zu PSPACE-vollständigem Q: P^Q=NP^Q; blockiert universellen Satz; Toolbox (Universalgraph, Prism, OFA, ATRC, HAC, GIC, T52) relativisierend | [U] verified (Rerun: Schranke bad a<=(K²/2)(N-1)<2^m für m>n+2log₂K nachgerechnet) | 16-18; Rerun 11-14 | — | n.a. |
| §5 (i) | C ⇒ P≠PSPACE (mindestens so stark); C = OBL-W-D-COLLIDE; Empfehlung: ersetze C durch E (Dekodierung/Entscheidung auf kompakten Eingaben, = OBL-W-D / O*) | [U] | 21-25 | — | n.a. |
| §5 (iii) | Randomisiert: zufälliges a kollisionsfrei whp, C für randomisierte Algorithmen FALSCH | [U] | 23 | — | n.a. |
| §7.1-7.4 | C_s (schwächer, korrekt); Fingerprint ⇒ explizite untere Schranke C(h_n)>s; Relativisierungskriterium; Owner-Tabelle | [U]; Literatur aus Gedächtnis | 32-35 | — | n.a. |
| §8.1-8.2 | Korrekturen Kontrollfälle: X^{2^d}-X hat Grad 2^d; für a≠0 mit deg μ_a=d<=n: X^{2^d-1}-1; Multi-Punkt-Kriterium σ(f)=σ(g) ⇔ M | P_{f⊕g}, M=lcm(μ_i) | [D, V] | 38-39 | — | kurz |
| §9.0 | Gleichmäßig QP-konstruierbarer kollisionsfreier Fingerprint ⇒ QP ⊄ i.o.-SIZE(n^{c log n}) ⇒ QP ⊄ P/poly | [D] | 44 | — | n.a. |
| §10.1 | Linear A:F_2^N→F_2^S: Kollision ⇔ ker A ∩ (F_{n,s}⊕F_{n,s}) ≠ {0}; C(f⊕g)<=2s+1, Umkehrung falsch | Korrektur (Owner) | 52 | — | kurz |
| §10.3 | Zufälliges A∈F_2^{S×N}, S=⌈(2+ε)s log₂s⌉: erwartete Anzahl h∈ker A mit C(h)<=2s+1 ist <=2^{(2+o(1))s log s-S}<1: für die meisten A keine Kollision | [D] | 54 | — | n.a. |

- Korrektur NOTE 2026-11-28 (Owner F1; Z. 60-61): die "[CORRECTED]"-Zeilen §9.2/§9.4 (Ersatz der "s^c"-Behauptung) betreffen nur persistente Randkonfiguration (Õ(s) Bits), nicht gesamten Arbeitsraum; siehe T84 §10.
- Scope-Notiz Z. 57-58 (T84): §3-§10 sind PROMISE-Ziel C_s^{promise}; MMW-Problem ist total, daher auch C_s^{total} gültiges Ziel.

## T83 — Graph Maps: generating compact colliding inputs from a common computation graph (theory/T83-graph-map-collision-generation-2026-11-28.md)

Kopf Z. 3: CLAIMED (Claude family), NOT independently verified (Codex-Audit ausstehend); [V] graphmap.py, [P] bewiesen, [D], [M] aus Gedächtnis, [O]. Z. 6: Kein Satz "Graph Maps" im Bestand.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Def. | Produktgraph (i,p,q); Interface (p,q,p′,q′,d) = 4m+1 Bit, 2^{4m+1} mögliche Interfaces; Intertwining φ_i; SLP-Generierung; Ziel Hyp(A,R_0): 8nR_0<=s ist STÄRKER als C_s | Definition | 14-20 | — | n.a. |
| P1 | SLP mit R Knoten, Wurzel-Länge <=N=2^n hat Schaltung für f_G(x) Größe <=8nR+O(R) über B_2, OHNE Entfaltung | [P]; im Rerun: "nicht neu geprüft" | 23; Rerun 21 | — | schwer |
| P2 | #SLPs mit R Knoten <=2^{2R log₂R(1+o(1))}; bei R=s/(8n): Faktor ~4n im Exponenten kleiner als K=|F_{n,s}|; schwächer als Präfixroute | [P] (Lupanov/Shannon aus Gedächtnis); Rerun: arithmetisch nachgerechnet, korrekt | 24; Rerun 17 | — | kurz |
| P3 | Zufälliger Paritätscheck: Zahlen 1.218/1.151/1.085 (Verhältnis) und 2.16/2.11/2.06 | [P]/[V]; Rerun: nachgerechnet, korrekt | 25; Rerun 18 | — | decide |
| P4 | Kontrolle A_OBDD(R): einpassiger Builder des reduzierten OBDD (MSB-first); keine Kollision in der Familie; |Familie|=294/4502/31096 für R=3,5,7 (n=4) | [P+V]; Rerun: unabhängig neu gezählt, identisch | 26; Rerun 19 | — | decide |
| P5 | Zeitabhängige Übergänge ohne Intertwining: Interfaces der N/2^k Blöcke paarweise verschieden (Startzustand enthält Zeit), R>=N; Ones-Count 2^k+1 Typen (2, 9, 65) | [P]; Rerun: korrekt | 27; Rerun 20 | — | decide |
| P6 | Lineares A: Grammatikwert val_v=val_a+a^{ℓ_a}val_b: poly(m,n,R) | [P] | 28 | — | kurz |
| §3 Kontrollen (n=6, N=64) | Zufälliges lineares A, S=52/56/60 Zeilen: min. OBDD über Kern-Wörter 16/15/19 (typisch 22-26); Horner mit μ Grad 52/56: 18/19; strukturiertes a Ordnung 21 (μ=X^21+1): 6 (Kollision mit 0 kompakt); μ=X^63+1: 11 | VERIFIED-Skript (graphmap.py) | 30-41 | — | decide |
| §4 | Fehlerstellen F1-F2, (c) Suche unter H exponentiell für allgemeines A, (d) Doubling/Thue-Morse, (e) relativierend ⇒ durch Q-Gegenmodell blockiert | lt. Bericht | 43-47 | — | n.a. |
| §6 | Graph Maps kontrollieren Schaltungskomplexität erzeugter Eingaben (P1), nicht Existenz von Kollisionen; universal geblockt durch Zählung (P2), A_OBDD, random-linear/Horner/Q-Welt, Stärke-Lücke | Verdikt lt. Bericht | 53-55 | — | n.a. |

- Rerun Z. 24: "Keine Obligation ändert sich. P!=NP nicht bewiesen." Rerun Z. 22: Graph Maps relativierend, durch Q-Gegenmodell blockiert. Nicht neu geprüft: P1, Konstante 4m+1.
- Verweise: T47, EGC-001, T38, T78, T76/T77, T31, T82, T84 §10; Nachfolger T84.

## T84 — Singleton isolation, totality and decoder interaction (T84-singleton-isolation-decoder-closure-2026-11-28.md)

| ID im Bericht | Aussage (≤2 Zeilen, Formeln exakt) | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 | MMW19 search-MCSP ist TOTAL (Ausgabe "oder keine Schaltung"); zwei Ziele getrennt: C_s^promise (f,g kompakt) und C_s^total (g beliebig) | CLAIMED ([Q]/[P]; Codex-Audit offen) | 4-9 | — | n.a. |
| Thm 1 | A total und exakt: (a) σ_A^{-1}(σ_A(f))={f} für f∈F_{n,s}; (b) für p∈Pref_i(F) und jedes i-Bit-Präfix p′≠p: σ_i(p′)≠σ_i(p) | CLAIMED ([P]); Audit: CONDITIONAL (Q1) | 10-11 | — | kurz |
| Cor 2 | m_i ≥ log₂(Z_i), Z_i=\|Pref_i(F)\|+1; bei i=N: log₂(K+1)=(1±o(1)) s log₂ s (untere Seite aus Gedächtnis) | CLAIMED, [P+V] totality.py (Spielzeug) | 12 | — | decide (Spielzeug); Asymptotik schwer |
| Thm 3 | σ_A=ψ∘L, L linear/affin F_2^N→F_2^S, S<N: A nicht total-exakt | CLAIMED ([P]); Audit: Linear-Kernel-Kollision VERIFIED (T86 Z.171) | 13 | — | kurz |
| §4 | Übergang auf lebenden Zuständen muss Erweiterbarkeit E_i entscheiden (Σ₂-Typ-Test) | CLAIMED ([D]) | 14-15 | — | n.a. |
| §5 R1-R3 | Anforderungen getrennt berechnet; Relativierung: jede Aussage C^total/C^promise ⇒ P≠NP falsch relativ zu Q mit P^Q=NP^Q (Q PSPACE-vollständig, Σ₃SAT∈P^Q) | CLAIMED ([D]) | 17-18 | — | n.a. |
| §0′ KORREKTUR | früheres "m=s^c, c>1" ersetzt: MMW Thm 1.2 hat Platz Õ(s), Update Õ(s²); persistenter Zustand ≈ 1 Schaltung | Korrektur (author-checked) | 36 | — | n.a. |
| §9.2 | Z_i=P_i+[P_i<2^i]; erreicht nur an abgeschlossenen Blockgrenzen | CLAIMED, korrigiert | 39 | — | n.a. |
| §9.3 | R1: C^total ⇒ ¬(Hyp. von MMW Thm 1.3) ⇒ P≠NP; R2: Isolations-LB ⇒ C^total; "exakte Äquivalenz" | Äquivalenz ZURÜCKGENOMMEN (RETRACTED, overstated); R1/R2 CONDITIONAL | 40 | — | n.a. |
| §10 (F1) | persistente Randkonfiguration ≠ Gesamt-Arbeitsspeicher; Retraktion "m=s^c" betrifft nur den persistenten Zustand | CLAIMED ([D], author-checked) | 44-48 | — | n.a. |
| §11 (F3) | Ziel "Extension-Prädikat Ext_E nicht in orakelfreier quasipoly-Zeit" WIDERLEGT durch E′(u)=(E(u),e_0(u),e_1(u)); neues Ziel: gesamter Übergang U | WIDERLEGT (elementar, [P] für Gegenbeispiel) | 49-51 | — | kurz |
| §12 R1-R5, MT | Zerlegung in R1-R5; Missing Theorem MT: für unendlich viele (n,s), s=n^{Θ(log n)}, kein Paar (E,U) orakelfreier uniformer Maschinen mit 4 gleichzeitigen Eigenschaften | MT: OFFEN (Ziel, kein Resultat); R1-Zählschranke und R2 CLAIMED | 53-64 | — | n.a. |
| §13 | Fail-fast: extensionales Φ ⇒ (b) ist P≠Σ₃P-artige Trennung; C^total und MT falsch relativ zu Q; nicht-relativierende Zutat nicht gefunden; "Universal Structural Complexity Conservation Law" nicht im Bestand lokalisiert | CLAIMED ([D], negativ) | 65-70 | — | n.a. |

- Schranken: log₂ Z_i ≤ m_i, Z_i=\|Pref_i(F)\|+1, gültig an jedem Schnitt i für totale exakte Algorithmen (Z_i exakt nur an Blockgrenzen für MMW-Algorithmus); MMW Thm 1.2: Platz Õ(s), Update Õ(s²), Zeit 2^n·Õ(s) (Z. 41).
- Gegenbeispiele: E′-Gadget (§11); Q-Welt (Q PSPACE-vollständig) gegen C^total und MT (§13); Horner/zufällig-lineare Zustände sind Gegenbeispiele nur zu C^promise (§6, Z. 21).
- Korrekturen/Rücknahmen: §0′ ersetzt "m=s^c" aus T82 §9.2/§9.4, T83 P4; §9.3 "exakte Äquivalenz" zurückgenommen; §9.4(ii) Ext-Prädikat-Ziel widerlegt durch §11; T82 §7.2/§8 "collision-free ⇒ explicit LB" nur C^promise (Z. 22).
- SAT-Tabellen/Zählgesetze: Z_i=\|Pref_i(F)\|+1; log₂K=(1±o(1)) s log₂ s; keine SAT-Tabelle.
- Vorgänger: T73-T83; Nachfolger: T85, T86, T87, T88, T89.

## T85 — Status ledger T73–T84 (T85-status-ledger-T73-T84-2026-11-28.md)

| ID im Bericht | Aussage (≤2 Zeilen, Formeln exakt) | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| Taxonomie | VERIFIED nur bei unabhängiger Fremdfamilien-Prüfung: keine Zeile trägt sie | Ledger lt. Bericht | 2 | — | n.a. |
| T73 L20/Prop 2.1/L56 | exakte Rundung d′=2^{⌈(n−k)/h⌉}, d′^h=N/b | WIDERLEGT (wie formuliert); Reparatur CONDITIONAL | 7 | — | n.a. |
| T73 L63 | Bottom-Mux-Elimination, Erfolgsbits ≡1 auf Blöcken ≤ b | CONDITIONAL | 8 | — | n.a. |
| T75 L23/L46 | reachable-relative Kriterium | hinreichend nur: CONDITIONAL | 9 | — | n.a. |
| T76 §3/§6 | rank ≥ Nerode-Zahl nur one-hot; allgemein ⌈log_q K⌉; K-Untergrenze | CONDITIONAL / INCOMPLETE | 10 | — | n.a. |
| T76 App. A | F_d(m) ≤ C_d m² λ^{2(d−1)} (unitriangular) | CONDITIONAL | 11 | — | schwer |
| T76 §11/§11b | triangular mit Diagonalen polylog 4(r−2) | INCOMPLETE (nicht widerlegt) | 12 | — | n.a. |
| T77, T78 §10b/§11, T79 L19, T80 | Kopplungsrang, lokales MCSP-Defizit, L_D(w)≈(4w)^D, F2/F4 | CONDITIONAL / OPEN (je Zeile) | 13-18 | — | n.a. |
| T81-T82, T82 §9.2/§9.4, T83 | Fingerprint/Kollision, s^c-Retraktion nur persistenter Zustand, Graph-Map; A_OBDD injektiv n=4 exhaustiv | CONDITIONAL (author-checked); "log₂K=(1+o(1))s log₂ s" untere Seite INCOMPLETE | 19-21 | — | decide (A_OBDD n=4) |
| T84 §1-2/§9.2/§9.3/§10/§11/§12/§13 | Totalität, Isolation, Z_i; R1/R2; E′; MT | CONDITIONAL; MT OPEN-Ziel; E′ CONDITIONAL bis unabhängig gelesen | 22-28 | — | n.a. |
| Update T76 §11b | N_k ≤ B^k | WIDERLEGT (d=5,k=2: N_2=2B(B−1)>B²); korrekt N_k ≤ c_{d,k}B^k, c=C(d−1,k−1)/k! | 31 | — | decide (Gegenbeispiel) |
| Update T76 Konstanten | c_1=3, c_2≈84,… | INCOMPLETE/INVALID | 32 | — | n.a. |
| Update T76 prefaktorfrei | log_B(A_d/S) ≤ 4(d−1) | WIDERLEGT (nested_bound.py: 5.0, 4.6, 4.4, 4.3 für d=2) | 33 | — | n.a. |
| Update T76 repariert | F_r(L)=O_r(S L²(log L)^{4(r−2)}) | owner-geliefert, INCOMPLETE bis Codex-Prüfung; nicht VERIFIED | 34 | — | schwer |

- Schranken: T76 repariert F_r(L)=O_r(S L²(log L)^{4(r−2)}), nur fixes r, F_2, unitriangular (Z. 34).
- Gegenbeispiele: T76 N_k≤B^k (d=5,k=2); prefaktorfreie Log-Ungleichung (d=2).
- Korrekturen/Rücknahmen: siehe Tabelle (T73 L20, T76 §11b x3).
- Vorgänger: T73-T84; Nachfolger: T86 (Codex-Audit-Relabeling).

## T86 — Mathematical overall synthesis (T86-mathematical-overall-synthesis-2026-11-29.md)

| ID im Bericht | Aussage (≤2 Zeilen, Formeln exakt) | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0a | Pauschales "VERIFIED (Prämissen P1-P9)" | WIDERLEGT (T85: kein unabhängiger Prüfer) | 5 | — | n.a. |
| §0a P1-P4, P8, P9 | relabelt VERIFIED scoped (Codex-Audit 3, Snapshot 026017d); P5 CONDITIONAL | VERIFIED scoped lt. Audit (nicht VERIFIED im T85-Sinn) | 6 | — | n.a. |
| §0a T76 | repariertes A_d(L)=O_d(S B^{4(d-1)}), F_r(L)=O_r(S L²(1+log L)^{4(r−2)}) | "VERIFIED scoped" (Audit 3) — Widerspruch zu T85 Z. 34 | 8 | — | schwer |
| S0 | AND-Gatter-Lemma: E mit g AND-Gattern: \|E^{-1}(E(f))\| ≥ 2^{N−g−S}; Volldomänen-Isolation ⇒ g ≥ N−S | CLAIMED, PI-geprüft; eingeschränkte Domäne VERIFIED; Transfer auf totale Isolation CONDITIONAL (Q1), liefert nur g(i) ≥ i−m_i | 17-21; 111 | — | kurz |
| S0 eingeschr. | F⊆F_2^N, τ_f(F)=max dim W mit (f+W)∩F={f}: g ≥ N−S−τ_f(F) | CLAIMED (PI, gleiche Familie) | 20 | — | kurz |
| S1 | lineares/R_w-affines σ mit S<N hat Kernvektor g∈{0,1}^N mit σ(g)=σ(0) | CONDITIONAL (Q1) | 22; 111 | — | kurz |
| S2 | Prädikat-only-Schluss REFUTED (E′); nur Gesamtübergangs-Schranke verträglich; MT OFFEN | S2 CLAIMED (Folge von P8); MT OFFEN | 23; 111 | — | n.a. |
| S3 | F2/F4 und CJW-Brücke: rank M=K, d ≥ ⌈log_q K⌉, one-hot d ≥ K | INCOMPLETE (Q4, I6) | 24; 111 | — | n.a. |
| S4 | C^total negiert Hyp. von MMW Thm 1.3 und impliziert P≠NP (R1); Isolations-LB ⇒ C^total (R2); Umkehrungen nicht gezeigt | CONDITIONAL | 25 | — | n.a. |
| S5 | Breite ≠ Kosten: K_{n,n} (tw 2n+1, O(n) Operationen); Col3-Zählung 6(2^n−1) n≤4 | CLAIMED (gleiche Familie, elementar) | 26 | — | decide (K_{n,n} n≤4) |
| S6 | OBL-W-C, OBL-W-FG, OBL-READJUDICATE: keine Implikation | unberührt | 27 | — | n.a. |
| §2 | Conservation Law (17585, 17920, 17924) erfüllt keines der 4 Kriterien; nur Darstellungsbreiten-Invariante μ(G K_2) | Verdikt lt. Bericht | 29-37 | — | n.a. |
| §3 | Obligationstabelle: keine Obligation geschlossen | lt. Bericht | 39-47 | — | n.a. |
| §4.1 OBL-W-C | R, D, λ, μ, Rate NOT-FOUND-IN-SOURCE; MS 4n−O(log n); CDJ1/CDJ2 | INCOMPLETE; CDJ-Wortlaut in §0b als REFUTED (overstated) korrigiert | 151-160; 181-182 | — | n.a. |
| §4.2 OBL-W-FG | F1=seq 16780 (P=NP ⇒ CanMCSP streambar), G1=seq 16778 | INCOMPLETE | 161-166 | — | n.a. |
| §4.3 OBL-READJUDICATE | 40=29 eligible + 11 not eligible; wiedergewonnene Schritte S0032, S0473, S0601, S0012, S0035 (CLAIMED, CONDITIONAL); S0601: alle 8 Koordinaten von SC_{3,1} (38 Tabellen) essentiell, S ≥ 8 (exhaustiv) | INCOMPLETE | 167-179 | — | decide (S0601 exhaustiv) |
| §0b | Gesamtstatus T86: INCOMPLETE (Codex-Audit 4) | lt. Bericht | 181 | — | n.a. |
| Anhang | MMW Thm 1.2/1.3 im Wortlaut (Quelle: stoc19.pdf gelesen); Circuit-Min-Merge; Zielparameter s=n² | EXTERN/ZITAT (Primärquelle gelesen) | 183-189 | — | n.a. |

- Schranken: g ≥ N−S (Volldomäne, F_2^N, linear in N, keine Uniformität); g(i) ≥ i−m_i (totale Isolation, CONDITIONAL); d ≥ ⌈log_q K⌉.
- Gegenbeispiele: E′ (S2); K_{n,n} (S5); T76 N_k≤B^k (Z. 8).
- Korrekturen/Rücknahmen: §0a (blankes VERIFIED widerlegt); §0b (CDJ-Wortlaut §4.1 REFUTED als overstated); T73 exakte Uniform-Arity-Formel, T76 N_k≤B^k, prefaktorfreie Ungleichung (Z. 8).
- SAT-Tabellen/Zählgesetze: Col3 6(2^n−1) (n≤4); 40=29+11.
- Vorgänger: T84, T85; Nachfolger: T87.

## T87 — Algebraic register machine transfer (T87-algebraic-register-machine-transfer-2026-11-29.md)

| ID im Bericht | Aussage (≤2 Zeilen, Formeln exakt) | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| L1 | Top-Summenbit der w-Bit-Addition: R_w-Grad 1, F_2-Grad genau w (w≤6 per Skript, ANF) | author-checked (finit, Skript) = VERIFIED-Skript | 9 | — | decide (w≤6) |
| L2 | Abhängigkeitsgraph eines Straight-Line-Programms mit T Instruktionen, S Bit Register: Pathwidth ≤ S+O(w), unabhängig von T | PROVED elementar, same family (nicht VERIFIED) → CLAIMED | 10 | — | kurz |
| L3 | AND_n, Parität_n: F_2-Grad n bei n−1 Ein-Bit-Instruktionen; Summe von n w-Bit-Zahlen: R_w-Grad 1 vs F_2-Grad w | author-checked | 11 | — | decide (kleine n) |
| L4 | Zählgesetz: Registerdatei+Speicher ≥ log₂ Z_i Bit an jeder Blockgrenze: S ≥ log₂(P_i+1) ≈ Θ(s log s) | PROVED elementar (T84 Cor 2), same family | 12 | — | n.a. |
| L5 | Word-RAM(w≥log m) mit T Instruktionen ⇒ Schaltkreis der Größe T·poly(w) (Speicher: Mux/oblivious, O(log T)); umgekehrt; MT-Äquivalenz bis poly(w) | PROVED bis poly(w), same family | 13 | — | n.a. |
| L6 | R_w-affines Update ψ∘L mit wS<N: Kernel/Taubenschlag aus T84 Thm 3 gilt wörtlich | author-checked | 14 | — | kurz |
| L7 | unter H Modulgeneratoren über Z/2^w: exakte Orbit-Kompression, nur Obergrenzen (T67 §6) | wie T67 (author-checked dort) | 15 | — | n.a. |
| L8 | AND-Gatter-Lemma (T86 S0), g ≥ N−S; unter Q1: g(i) ≥ i−m_i | CLAIMED, PI-geprüft; bedingter Transfer | 17 | — | kurz |
| §3 Tabelle | width(H_B) ≤ #Instruktionen: WIDERLEGT (L2/L3, K_{n,n}: 2n+1 vs O(n)); USCCL auf Instruktionskosten: WIDERLEGT als Transfer; log₂ Z_i ≤ Registerbits: PROVED (L4); MT: INCOMPLETE/OPEN | je Zeile | 20-25 | — | n.a. |
| §4 | (a) keine neue unbedingte quantitative Schranke; (b) nur L4 und L2; (c) keine konstruktive Implikation; Orakel-Instruktion relativiert alle Argumente (Q-Welt) | lt. Bericht | 29; 26 | — | n.a. |

- Schranken: S ≥ log₂(P_i+1) (L4); Pathwidth ≤ S+O(w) (L2); Zeit T·poly(w) (L5).
- Gegenbeispiele: K_{n,n}; AND_n/Parität (L3); Q-Welt.
- Korrekturen/Rücknahmen: keine; Transfer-Vorschläge width≤cost, USCCL→Instruktionskosten als widerlegt (Z. 22-23).
- Zählgesetze: L4 (Z_i); regcheck.py exit 0 (Z. 2).
- Vorgänger: T67 §6, T84, T86; Nachfolger: T88, T89.

## T88 — Upper-triangular matrix-product states: degree argument (T88-triangular-state-degree-2026-11-29.md; Mandat /root/contracts/T88-TRIANGULAR-STATE-DEGREE-OWNER-2026-11-29.md)

| ID im Bericht | Aussage (≤2 Zeilen, Formeln exakt) | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §2 Thm | k=⌈8 ln(4rN)⌉, r≤N: falls r(r+1)(r+2) < 3N/k, existiert für jedes obliviöse P (obere Dreiecksmatrizen über F_2, variable Diagonalen) ein a mit Anteil ≥1/7 und g≠f_a mit P(g)=P(f_a); äquivalent: Isolation aller f_a ⇒ (r+2)³ ≥ 3N/k | CONDITIONAL-as-derived (PI Zeile für Zeile); Codex-Audit 4: VERIFIED innerhalb des Modells (obliviöse obere Dreiecksprodukte über F_2, Einträge affin in einem Eingabebit) | 8-9; 249-251 | — | schwer |
| Step 6/7 | deg P_ij ≤ k(d+1)−1 für j−i=d; deg I_f ≤ Σ_d (r−d)(k(d+1)−1) ≤ k·C(r+2,3) (Identität Σ(r−d)(d+1)=C(r+2,3)) | PI-Rechnung; Skript | 17-18 | — | decide (kleine r) |
| Step 5 | Pr[alle Fenster ok ∧ \|free\|≥N/2] ≥ 1/4; Pr_a[q(a)≥1/8] ≥ 1/7 | PI-Rechnung | 16 | — | kurz |
| Finite Checks | Mandat: 317 Instanzen, 0 Gradverletzungen; PI tri_degree.py (N=12, r∈{2,3}, k=2): 3388 Instanzen, 0 Verletzungen | VERIFIED-Skript | 21 | — | decide |
| §4 Korollar | totaler exakter Streaming-Algorithmus mit Endzustand obere r×r F_2-Matrix, s≥C·k·n²: Isolation ⇒ (r+2)³ ≥ 3N/k | CONDITIONAL auf Q1 und C(f_a)≤s | 24-25 | — | n.a. |
| §5 (a)-(e) | (a) Fensterabhängigkeit: INCOMPLETE; (b) nicht-dreieckig: Schritt 6 scheitert (Grad bis N), Transfer WIDERLEGT; (c) zustandsabhängig (MMW): Gegenkonstruktion One-hot r ≥ Z; (d) F_q: Diagonalargument im Allgemeinen nicht | siehe Zeilen | 27-32 | — | n.a. |
| §6/§7 | Theorem orakel-unabhängig (Einträge nur von (t,x_t)); Neuheit NICHT geprüft | lt. Bericht | 34-38 | — | n.a. |
| Mandat | kompakte Eingabe f(t)=l(Σ a_j t^j), k-wise unabhängig, C(f)=O(k n²); deg I_f ≤ k·C(r+2,3); Neuheit ungeprüft | CLAIMED (Owner-Kandidat) | Mandat | — | n.a. |

- Schranken: (r+2)³ ≥ 3N/k, k=⌈8 ln(4rN)⌉, r≤N; gültig nur für obliviöse obere Dreiecksprodukte über F_2 (Z. 9).
- Gegenbeispiele: One-hot-Automat r=ΣZ_i mit Einheitsdiagonale (Z. 20, 30); nicht-dreieckige Matrizen (Z. 29).
- Korrekturen/Rücknahmen: Statusnotiz Codex-Audit 4 hebt auf VERIFIED im Modell, Korollar bleibt CONDITIONAL (Z. 250-251) — Hochstufung durch Audit, nicht durch mich.
- Vorgänger: T76 §10.2, T84, T86, T87; Nachfolger: T89.

## T89 — Local light-cone isolation (T89-lightcone-isolation-2026-11-29.md; Mandat /root/contracts/T89-LOCAL-LIGHTCONE-ISOLATION-OWNER-2026-11-29.md)

| ID im Bericht | Aussage (≤2 Zeilen, Formeln exakt) | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| Claim | 2D-Gitter, N Zellen, Signalgeschwindigkeit ≤ v, S Zustandsbits, T Schritte: S(2vT+1)² ≥ N, also T ≥ (√(N/S)−1)/(2v) | CLAIMED, elementar (Thompson/Brent-Kung-Typ, Literatur nicht geprüft) | 3; 7 | — | kurz |
| (a) | Eingabebit außerhalb aller Kegel ⇒ Zustand gleich ⇒ (Q1) Ausgabe gleich, Widerspruch zur Abhängigkeit | PI-Check | 4 | — | kurz |
| (b) | Prämisse nur: Ausgabe hängt von jedem Eingabebit ab und Q1; schwächer als T84-Isolation | PI-Check; Korrektur Codex-Audit 4 | 5; 262 | — | n.a. |
| (c) | Thompson-Schnitt: w·T ≥ I; I ≥ log₂ Z_i | PI-Check | 6 | — | n.a. |
| Addendum | temporale Entfaltung C(f) ≤ O(A_g T): korrekt, Standard, kein neuer LB | PI-Check | 8 | — | n.a. |

- Schranken: S(2vT+1)² ≥ N (nur nichttrivial für S<N; trivial bei S≥N), Mandat.
- Gegenbeispiele: keine.
- Korrekturen/Rücknahmen: Codex-Audit 4 ersetzt die "T84 Volldomänen-Isolation incl. Q1"-Formulierung von (b) (Z. 262).
- Vorgänger: T84, T87; Nachfolger: T90. Keine Relativierungs-/P≠NP-Aussage, keine Obligation geschlossen (Z. 7).

## T90 — MCSP threshold gap CHMY (T90-mcsp-threshold-gap-CHMY-2026-11-29.md)

| ID im Bericht | Aussage (≤2 Zeilen, Formeln exakt) | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| (a) Thm 1 | ∃ kleines μ>0: MCSP[2^{μn}] ∉ DTIME_1[N^{1.01}] ⇒ P≠NP (Korollar aus MMW Thm 1.3, Anhang A) | EXTERN (ECCC TR20-103, Owner-zitiert, nicht von PI geprüft) | 3 | — | n.a. |
| (b) Thm 2/3 | ∃ 0<μ<1: MCSP[2^{μn}] ∉ BPTIME_1[N^{1.99}]; Thm 3 (Orakel): ∀ 1/2<μ<1 : ∉ BPTIME_1^O[N^{1+μ′}] | EXTERN | 4 | — | n.a. |
| GAP | Zeitexponent kein Hindernis (1.99 > 1.01); Hindernis ist Größenschwelle: (a) μ klein, (b) μ nahe 1 | EXTERN (Wortlaut des Papiers) | 5 | — | n.a. |
| Mechanismus | kein lokaler Mechanismus gefunden, der eine Schwelle verschiebt; T84/T87/S0098 sind Platz-am-Schnitt-Schranken, kein One-Tape-Zeit-Crossing-Argument; T76 INCOMPLETE; Barrieren: natürliche Beweise, Relativierung, Algebrisierung | CLAIMED (negativ, kein Neuheitsanspruch) | 6-8 | — | n.a. |

- Schranken: μ-Fenster (a) μ klein / (b) μ nahe 1; Zeit N^{1.01} vs N^{1.99}.
- Gegenbeispiele/Korrekturen: keine. Vorgänger: T84, T87, T88, T89; Nachfolger: keine (Blockende).

---

## Abschlussliste A — WIDERLEGT / zurückgenommen im Block T046-T090 (aus Bericht-Aussagen; Details je Abschnitt oben)

Aus T46-T83 siehe Abschnitte (Retraktionen u.a. T49, T52, T53, T59, T76, T78, T79). Aus T84-T90:
- T73 L20/Prop 2.1/L56 exakte Rundung d′=2^{⌈(n−k)/h⌉} WIDERLEGT wie formuliert (T85 Z. 7).
- T76 §11b N_k ≤ B^k WIDERLEGT (d=5,k=2) (T85 Z. 31); Konstanten c_1=3, c_2≈84 INVALID (Z. 32); prefaktorfreie log_B(A_d/S) ≤ 4(d−1) WIDERLEGT (Z. 33).
- T84 §9.3 "exakte Äquivalenz" zurückgenommen (T84 Z. 40); T84 §9.4(ii) Extension-Prädikat-Ziel WIDERLEGT durch E′ (Z. 50); frühere "m=s^c"-Aussage (T82 §9.2/§9.4, T83 P4) korrigiert (Z. 36).
- T86 §0a pauschales "VERIFIED (P1-P9)" WIDERLEGT (Z. 5); T86 §4.1 CDJ-Wortlaut REFUTED als overstated (Z. 182); Prädikat-only-Schluss S2 REFUTED (Z. 111).
- T87 §3: width(H_B) ≤ #Instruktionen und USCCL→Instruktionskosten WIDERLEGT (Z. 22-23).
- T88 §5(b): Transfer auf nicht-dreieckige Matrizen WIDERLEGT (Z. 29).
- Relative zu PSPACE-vollständigem Orakel Q sind C^total und MT falsch (T84 Z. 82; T87 Z. 26) — Gegenmodell, keine Rücknahme.

## Abschlussliste B — DO-NOT-RE-ATTACK

Im Block T84-T90 wurde keine Notiz mit dem Wortlaut "DO-NOT-RE-ATTACK" gefunden (rg-/Leseprüfung der Berichte T84-T90). Für T46-T83 siehe Abschnitte. Der Sache nach als gesperrt benannt (nicht als DO-NOT-RE-ATTACK etikettiert, unklar ob verbindlich): Extension-Prädikat-Ziel (T84 §11); Transfer width/USCCL zu Kosten (T87 §3); relativierende Beweise für C^total/MT (T84 §13); blankes VERIFIED-Label (T86 §0a).
