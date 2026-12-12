# Cross-Layer B — Tensor/Cut-Rang, Algebra, Körper/Charakteristiken, XOR/Phasenraum, SAT, UNSAT (INTERN)

Stand 2026-12-05. Nur Wiederverwendung vorhandener Ergebnisse. Keine Neuherleitung, keine Experimente, kein Code, keine neuen T-Nummern.

**Ergänzt, ersetzt nicht:** `STRUCTURAL-NOT-NECESSITY-REGISTER-2026-12-05.md` (= REG) und `FAILED-SEPARATION-TO-CONSTRUCTION-2026-12-05.md` (= FSC).
- Steht eine Zeile dort schon vollständig, wird hier nur darauf verwiesen (REG:#).
- Neu sind die Zeilen aus T1, T4, T25, T31, T32, T48, T60, T199, T212, T270, T271, der Proofbook-Gradfolge (F16, Lauria–Nordström) und T363 §1/§16/§21.

**Quellen und Kurzformen**
- Proofbook = Research-Graph, read-only Kopie `scratchpad/rg/rg.duckdb`, Tabelle `graph_nodes`. „PB seq N“ heißt `json_extract(structure,'$.seq') = N` bei `node_id LIKE 'PB:%'`.
- V17 = `manuscript/PNP-001-V17-2026-12-02.md`.
- V26 = `scratchpad/v26.txt` (Session-Scratchpad, sha256 `d7b845fee200943f…`, 1406 Z.; **nicht im Repo**). Dort direkt gelesen: Thm 4.1 (Z. 410–428), Thm 6.2 (Z. 679–700), Thm 6.3 (Z. 720–735). Status deshalb: „Owner-geprüft; lokal nur Scratch-Kopie gelesen, nicht im Repo abgelegt“.
- Lean-Namen sind gegen den Baum geprüft (`grep`; jeweils `sorry`-Zähler 0): `lean/T363_Quot.lean` (`sub_char` Z. 28, `coset_sum` Z. 47), `lean/T363_Select.lean`, `lean/T363_H21.lean`, `lean/T363_Pack.lean`, `lean/consolidation/C_T001|C_T010|C_T065|C_T199|C_T212|C_T270.lean`, `formal/cutrank/CutRank.lean`.

**Statuslabels** wie in `/root/.claude/CLAUDE.md`: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, EXTERN.

**Familienform:**
- ja = echte unendliche Familie mit struktureller Größe S = 2^{Ω(n)} und Auswertezeit T = O(n^k);
- bedingt = nur unter genannter Annahme oder nur mit randomisierter bzw. parametrisierter Zeit;
- nein = Einzelinstanz, endliche Menge, oder S nicht exponentiell.

**Logische Reichweite.**
- Jede Zeile widerlegt höchstens den Schluss „Struktur X ⇒ Aufwand Y“.
- Keine Zeile ist ein Hinlänglichkeitssatz für eine NP-schwere Klasse.
- Das offene Glied BRL/MI-21 (`FINAL-PROOF-CHAIN-STATUS-2026-12-05.md`; T363 §21.5, §21.10) bleibt offen.

## 1. Haupttabelle

Spalten: (1) Behauptung mit Quantoren | (2) Quelle | (3) Gegenbeispiel + Beweisort | (4) Umgehungsmechanismus | (5) S / T | (6) Status, Lean, Restannahmen | (7) Verbindungen | Familienform

| # | Schicht | (1) behauptete Notwendigkeit | (2) Quelle | (3) Gegenbeispiel, Beweisort | (4) Mechanismus | (5) S / T | (6) Status, Lean, Rest | (7) Verbindung | Fam. |
|---|---|---|---|---|---|---|---|---|---|
| B1 | Cut-Rang | ∀ CNF F, ∀ Schnitt: Cut-Rang r_i = min. Größe einer Klauselmenge, die eine Belegung erzwingt | PB seq 35 (HYPOTHESIS); T65:23 | F_m = ∧_{i≤m}(x_i∨y_i): r = 2^m, keine Klauselmenge erzwingt eine Belegung (T65:23) | – (die Gleichsetzung ist falsch) | S = 2^m (Rang); T = O(m²) Bitop. für #F = 3^m | WIDERLEGT. Lean `C_T065.B35_cut_rank_four`, `B35_no_clause_set_forces` (m = 2); allgemeines m auf Papier (Kronecker) | = REG:18 | ja (trivial erfüllbar) |
| B2 | Cut-Rang/Zählen | ∀ F, ∀ Schnitt i: das Gruppieren der IE-Terme von #F braucht genau r_i Klassen, also ist r_i eine Untergrenze für #F | PB seq 52 (PROOF_STEP, T1 §1); T65:26 | dieselbe F_m: r = 2^m, #F = 3^m (T1:25 Scope-Korrektur; T65:26). Zweites Beispiel (a∨y1)(¬a∨y2): 3 Gruppen, r = 2 (T1:39–41) | drei getrennte Operationen: Partition, Basisreduktion, Skalarauswertung (T1:37) | S = 2^m; T = O(m) Mult. | WIDERLEGT als Untergrenze für #F; BEWIESEN nur als Minimalität der exakten Darstellung (T1 Satz 1, EXTERN Oseledets/Fliess). Lean `C_T001.ie_identity`, `pairwise_nonproportional`, `cut_rank_two` | B1, B3; REG:18 | ja (trivial) |
| B3 | Tensor/Cut-Rang | ∀ lineare Ordnung, ∀ Baumzerlegung: Bond-Dim. ≥ 2^{hn/(4Δ²)} bzw. 2^{hn/(6Δ²)} auf F_G, G Expander (Satz 4) | T1:102–125; PB seq 60 (Separatorlemma, gültig) | **kein Gegenbeispiel; Satz gilt.** Er ist eine Methodenschranke (T1:127–132) | Entscheidung: F_G ist monoton, x = 1 erfüllt (trivial). Zählen: kein Umgehungsmechanismus gefunden (#IS ist #P-vollständig, T1:130, EXTERN Greenhill) | S = 2^{Ω(n)}; T(Entscheiden) = O(1); T(Zählen) offen | Satz 3/4 BEWIESEN (Papier), Prüfschritte endlich (T1 §6). Kein Lean | Satz 3 = Kern von B1/B2; T267/V26 4.1 (Zeile B21) | Entscheidung: ja (trivial); Zählen: nein |
| B4 | Tensor-Kontraktion | Hohe Kontraktionsbreite ⇒ exaktes Zählen hart | T31:58–70 (Thm C2) | Tseitin-Formeln auf 3-regulären Expandern: jede Kontraktionsordnung hat Breite Ω(n), aber #F = 0 oder 2^{\|E\|−rank} (T31:66–67) | Gauß über GF(2); Basiswechsel (Hadamard auf jedem Bein) macht Paritätstensoren zu δ-Tensoren (T31:70) | S = 2^{Ω(n)} (Kontraktionskosten); T = O(n³) | BEDINGT: Breitenschranke über EXTERN zitierte Sätze (Grohe–Marx, Markov–Shi). Review „ausstehend“ (BLOCK-T000-T045). Kein Lean | B5, B20; REG:10 | **ja**, mit nichttrivialer Entscheidung (UNSAT bei ungerader Parität) |
| B5 | Tensor-Kontraktion | Breite des Liniengraphen (Markov–Shi) ist für Zählen notwendig | T25:25–27 | F_m = ∧(x∨a_i∨b_i∨c_i): tw(L(G)) ≥ m−1, tw_inc = 1, #F_m = 8^m+7^m | Konditionieren auf die eine Variable x (Cutset 1) | S: nur tw(L) ≥ m−1 (linear) bewiesen; 2^{tw} ist eine **Obergrenze** der Methode, keine Untergrenze (T25 Korrektur Z. 21–30); T = O(m) Arithmetik | BEWIESEN (exakte Zählung). Kein Lean | B4 | nein (S nicht als exponentiell bewiesen) |
| B6 | XOR/Phasenraum | Clustering, eingefrorene Variablen oder Overlap-Gap ⇒ hart für jeden Algorithmus | T32:49–55 (E1) | zufälliges k-XORSAT, k ≥ 3: Clusterschwelle unter der Erfüllbarkeitsschwelle (EXTERN MPZ 2003, IKKM 2015, Achlioptas–Molloy 2015) | Gauß über GF(2) | S: Clusterzahl, EXTERN; T = O(n³) | WIDERLEGT als allgemeines Prinzip; Zutaten EXTERN. Kein Lean | B4 | bedingt (EXTERN; Zufallsensemble) |
| B7 | Algebra/Linearisierung | Jede Überdeckung, auf der alle Gatter affin sind, muss bearbeitet werden: A2 braucht ≥ 2^{n−2c·log n−2} Stücke auf C_n = E∧¬E (T48 Thm 4) | T48:84–107 | – (Thm 4 gilt für A2) | Thm 8.1 / Kor. 8.2: IPS-Zertifikat der Größe O(s) für E²−E; geprüft wird nur eine formale Identität (coRP). Kein Stück, keine Normalform (T48:159–180) | S ≥ 2^{n−2c log n−2} Stücke; T = O(s) Zertifikat + PIT (coRP) | Thm 4 BEWIESEN unter EXTERN Li 2023 (an der Quelle geprüft). Thm 8.1 BEWIESEN (Papier). Prop 8.3: nur die syntaktische Form E(1+E); für E∧Ẽ braucht man Äquivalenzzertifikate (OFFEN). Kein Lean | REG:19 (Dickson), B8 | bedingt (randomisierte Prüfung; nur syntaktische Familie) |
| B8 | Algebra/Sättigung | Global substituierte Gatterelemente haben Exponenten der Größe 2^s, deshalb ist die Sättigung exponentiell | T60:6 (C-a) und §1 | Quadrierkette g_{j+1} = g_j²: g_s = t^{2^s−1}x in R (geprüft s = 1..3), aber J_C:t^∞ = J_C:t^{2s} (T60 §1) | Teleskop-Identität t^{2s}−P_C ∈ J_C; Kofaktoren als Schaltkreis der Größe O(s) | S = 2^s−1 (Exponent); T = O(s) Ringop. | BEWIESEN (T60 §1, kleine Maschinenprüfung). **Grenze:** P_C·f = 0 ist eine coNP-artige Identität, ihr Zertifikat ist unkontrolliert (T60:30). Kein Lean | B7; T60 §3(b): die Schranke überlebt Elimination | bedingt (nur Exponent, kein Entscheidungsgewinn) |
| B9 | Algebra/Kopplung | Gate-Ideal-Sättigung bzw. kanonischer Selektor erzwingt kleinen Raum (PB seq 18299) | T65:19, R4-4 | **keine Widerlegung:** Die Zeile ist [R]: würde die Kopplung gelten, folgte P = L | – | – | OFFEN (an P = L gebunden); Wortlaut „refuted as a route“ zurückgenommen | B8 | nein |
| B10 | Körper F₃ | Jede Boolesch unerfüllbare Exact-One-Instanz hat ein lineares Zertifikat über einem Körper | T199:16 | Zeilen a+e+f…: ganzzahlige Lösung (−1,0,0,0,1,1), keine Boolesche Lösung, kein lineares Zertifikat über irgendeinem Körper | Boolesche Axiome x²−x: 1 = Σλr + Σμ(x²−x) (T138/T183-Form) | Einzelinstanz | BEWIESEN. Lean `C_T199.xi_solves`, `no_boolean`, `no_linear_certificate` | B11, B12, B14 | nein |
| B11 | F₃ vs ℤ/9 | GF(3)-Konsistenz erfasst jede modulare Obstruktion (Primpotenz 9 bringt nichts) | PB seq 1143 (REFUTATION) | n = 7: S = {036,045,026,124,456,235,016}, Boolesch UNSAT, mod 3 lösbar (3 Lösungen), mod 9 unlösbar. Zufällig 6/300 (n=7), 9/300 (n=8), 11/300 (n=9) | Smith-Normalform über ℤ/9 | Einzelinstanzen | WIDERLEGT (exakt, PB). Lean: UNKLAR (LEAN-RESULT-T000-T090:89) | B12 | nein |
| B12 | F₃ vs ℤ | Minimale GF(3)-Lückenkerne haben eine Variable vom Grad 1, bzw. cov = rank₃+1 | PB seq 1153, 6193 | n = 6: 180 Kerne mit Gradfolge (2,2,2,3,3,3) sind ℤ-blind; F = {012,013,045,145,236}: cov 7, rank₃ 5 | – | Einzelinstanzen | WIDERLEGT (PB). Lean UNKLAR | **Die ℤ-Schicht hilft hier nicht** (ℤ-blind) | nein |
| B13 | UNSAT/PC | Iterierter Grad-2-Polynomialkalkül (mod x² = x, XOR/Carry-Kodierung über GF(2)) widerlegt jeden GF(3)-blinden Kern | PB seq 3849 (n ≤ 10 erschöpfend: alle 47 088 NS2-resistenten Einträge durch iteriertes PC2 widerlegt) | F16 (16 Var., 11 Klauseln): PC-Grad = NS-Grad = 3 (PB seq 3778, zweimal geprüft seq 3851). Lauria–Nordström-Transfer: PC-Grad Ω(n), Größe exp(Ω(n)) auf expliziten GF(3)-blinden Familien (PB seq 3822, 3860) | **kein Umgehungsmechanismus innerhalb von PC.** Außerhalb von PC für diese Familien: keiner im Korpus belegt | PC-Größe 2^{Ω(n)}; T(Algorithmus) unbekannt | Hier gilt die Notwendigkeit für PC tatsächlich: F16 ist EMPIRISCH zweimal geprüft; LN-Transfer „argument complete, formal check pending“ = BEDINGT (LN 2017 EXTERN; Atserias–Ochremiak EXTERN). Kein Lean | B14, B19; T212 §3 | nein (echte Untergrenze für ein Beweissystem) |
| B14 | F₂/F₃/ℝ-Zeugen | UNSAT-Zeugen brauchen exponentielle Größe | T212 §1–2; T199:15 | Fano: ⊕f_i ≡ 1 auf A (7×1 bzw. 1×7 verletzte Klauseln). Ungerade Räder: lineare F₂-Identität m mod 2 = Σ(…) (geprüft m = 3..9) | F₂ sieht Parität, F₃ sieht mod-3-Widersprüche, ℝ-Überdeckung sieht Zählen (T212 §2) | Fano: Einzelinstanz; Räder: Zeugengröße linear | BEWIESEN. Lean `C_T212.witness_F2`, `witness_Q`; `C_T199.fano_viol1`, `fano_viol7`. Vollständigkeit auf allen UNSAT-Instanzen NICHT gezeigt | B13 (LN: dort lineare Gradschranke erwartet), B22 | nein (Räder sind ohnehin in P) |
| B15 | Ringaufhebung/Auslöschung | Exponentiell viele formale Summanden müssen einzeln ausgewertet werden | T270:36–44 (Bsp 270.1), Thm 270.2/270.3 | H = [[1,1],[1,−1]]^{⊗t}, f = g = (1,1): formal 2^t Terme, effektiver Träger 1. Thm 270.3: in angepasster Basis ist der minimale Träger ≤ 1 für **jede** Kontraktion | Effective-Support-Gesetz: Arbeit = Konstruktion von H plus H^{−T}g (T270:54, 68) | S = 2^t; T = O(t)·poly(b) | BEWIESEN. Lean `C_T270.H_inv`, `Hf_tensor`, `dual_tensor`, `Z_eq` (alle t). **Grenze:** Thm 270.4 Boolesche Starrheit (Lean `C_T270.boolean_rigidity`): im Entscheidungs-Halbring gibt es keine exakte Auslöschung. Die Notwendigkeit eines Ring-Lifts gilt also tatsächlich | = REG:4; B16, B17 | ja (trivial) |
| B16 | XOR/Zählen | #F für m variablendisjunkte k-Klauseln braucht 2^m IE-Terme bzw. 2^n Belegungen (Owner-Zähltafel #F = 2^{n−mk}(2^k−1)^m) | Formel wörtlich **nicht gefunden** (§4); Sachstelle: V17:1671–1682 (Thm 9.55), T271:49–64 | – (die Formel stimmt) | Primal-duale Kontraktion: für d_D = 0 hat die Dualsumme genau einen Term, #F = 2^{d−k}·Π_j(2^{c_j}−1). Mit d = n, c_j = k, k_tot = mk ist das die Owner-Formel. Zeuge blockweise über Lz = u | S = 2^m IE-Terme bzw. 2^n Belegungen; T = poly(N) | BEWIESEN (V17 Thm 9.55, T271 Thm 271.2, VERIFIED 95/95). Kein Lean | B17, B18; V17 Thm 9.21 (Δ = 0) | ja (trivial erfüllbar) |
| B17 | XOR/Phasenraum | Die Gleichungsliste (2^m Defekt-Teilmengen) muss expandiert werden | V26 Thm 6.2 (v26.txt:679–700); T363 §21.1 | – | Phasenquotient: #F = 2^{d−ρ−h}·Σ_{q∈Q}Σ_t(−1)^{q(t)}; jede Charaktersumme polynomiell über die Polarform-Normalform. Rang-0-Schicht exakt herausgeteilt: #Sol = \|Q/Q₀\|^{−1}·Σ G_Z (T363 §21.2) | S = 2^m → 2^h → \|Q/Q₀\|; T = O*(2^h), h ≤ 1+ρ+C(ρ,2) | Thm 6.2: Owner-geprüft, lokal nur Scratch-Kopie gelesen (Repo: nein). §21.2 BEWIESEN, Lean `T363Q.sub_char`, `T363Q.coset_sum` (rc=0, kein sorry) | = REG:4, 9(b), 10; B18 | bedingt (poly nur bei h = O(log n)) |
| B18 | XOR/Phasenraum | Hoher Polarrang verhindert polynomielle Entscheidung bzw. Zählung | T363 §21.3, §21.6, §21.9 | – (positive Klassen) | Rang ≤ 2: höchstens 8 lineare Systeme. Rang ≤ 2k: Codimension ≤ 2ks². Packungszahl ν₀: Entscheidung **und Zählung** in 3^{ν₀}·poly | T = 3^{ν₀}·poly; poly bei ν₀ = O(log n) | BEWIESEN. Lean `H21.h21`, `h21_gf` (T363_H21), `linearize`, `branches_card`, `nu_mono`, `nu_contraction`, `nu_drop_iff`, `trivial_core` (T363_Pack). Grenze: Kern C\* kann trivial sein, dann senkt kein Einzel-Commit ν\* (`trivial_core`) | MI-21 OFFEN (T363 §21.10) | bedingt (ν₀ = O(log n)) |
| B19 | UNSAT/affin | Jede solide Regel, die nur affine Gleichungen hinzufügt, entscheidet 1-in-3 (Hull-Exaktheit von Cl) | T363 §16.4 | **34 SAC-Gegenbeispiele**, z.B. `r13-n300-m195-13`: Sol = ∅, aber Cl ≠ ∅ (forced = 0, δ = 138, ein Kernblock aus 184 Defekten, Spannrang 46) (T363:413) | (a) Kullmann-Härte genau 3: SAC₂ = r₃ widerlegt alle 34 (T363 §0–§1). (b) `r13-n300-m195-13`: UNSAT nach nur zertifizierten Commits (PHASE+RETRACT) bzw. PHASE+FORCE2 (T363:468) | Einzelinstanzen n ≤ 300; T(r₃) = O(ℓ^q·n^{6}) nach K99 Lemma 3.7 (EXTERN) | Affine Barriere BEWIESEN, Lean `T363S.affine_barrier`, `free_commit`, `uv_forces`. „Härte genau 3“ BEWIESEN modulo EXTERN GK/K99 (T363:37). UNSAT-Labels per DPLL; MUS-Baum nur für 3 Instanzen zertifiziert (Export-Notiz) | Grenze: zufällige 1-in-3 nahe der Schwelle, n = 600: 31/55 nicht durch SAC + endliche Stellen (T306:770) | nein (34 endliche Instanzen) |
| B20 | Graphgesetze | Graphwachstum zerstört die Entscheidungssemantik | T189 §2 (Z. 52–66) | Erweiterungsgesetz (notwendig und hinreichend), (B)-Substitution, Kontraktion, Umordnen | Projektionskomposition | – | = REG:20. Lean nur Tabellen `C_T189.*_tab`. „Die Gesetze erhalten Exaktheit, nicht Größe“ (T189:79) | B21 | nein |
| B21 | Schnittstelle/RGB | Exponentielle Schnittstelle ⇒ exponentielle Entscheidung | V26 Thm 4.1 (v26.txt:410–428); T267 Thm 267.4 | bipartite 4-reguläre Expander: ≥ ¼·2^{η\|V\|/(15(1+η))} Partitionen, Zeuge in O(\|V\|+\|E\|) | „Entscheidung auf der versprochenen Familie ist immer positiv“ (v26.txt:418) | S = 2^{Ω(v)}; T = O(v+\|E\|) | Owner-geprüft; Scratch-Kopie gelesen; Expander-Existenz EXTERN; kein Lean | = REG:2, 22; B3 | ja, aber triviale Klasse |
| B22 | Auslöschung (ℤ) | Nach der ersten Auslöschungsrunde sind die Überlebenden vorzeichenfrei, also entscheidet Auslöschung SAT (PB seq 91) | T4:47; T65:13 | 11/6 gemischte Vorzeichen | zweite Involution ι(x,S) = (x, S△{min V(x)}): Überlebende = SAT(φ), Vorzeichen +1 (5/0) | – (die Summe läuft weiter über 2^n; T4:47–48 NK-T4-1: „no shortcut by itself“) | Reparatur BEWIESEN (T4). Lean UNKLAR (LEAN-RESULT-T000-T090:21) | = REG:13; B17 (iterierte Cl) | nein |
| B23 | Matroid/F₂-Port | Nicht-Port (P4-Minor) ⇒ superpolynomiell (PB seq 947, D-013) | T46:6–21 | 2-SAT, n = 3: P4-Minor, kein Port für alle n ≥ 3, liegt in P | Implikationsgraph | linear | WIDERLEGT (klassisch). Kein Lean | = REG:14, FSC:1 | nein |
| B24 | Algebra/Elimination | Exakte Elimination braucht eine funktional bestimmte Variable; Kontrollierte Elimination nur affin; hoher Polarrang muss erst sinken | REG:6, 7, 8 | siehe REG | AND-Elimination, polare Kontraktion, Davis–Putnam-Existenzelimination | siehe REG | BEWIESEN, Lean `T363AR.*`, `T363P.*`, `REG8.exists_elim`. Grenze: Lösungszahl bleibt bei Existenzelimination nicht erhalten | = REG:6–8 | nein |
| B25 | Rang-Barrieren (VP/VNP) | Lineare Rangmaße (SPD, Tensor-, Waring-Rang) können perm vs det trennen | T10 | ELSW 2016 Thm 1.5 (SPD gedeckelt bei O(m²)); EGOW 2018 (Tensor-/Waring-Rang) | – (Methodenbarriere, kein Rechenhindernis) | – | EXTERN (ELSW an der Quelle gelesen). Rechenzeuge Lean `C_T010.D_span_dim`, `P_span_dim` | gehört nicht zur Rechenseite | nein |

## 2. Historische SAT/UNSAT-Zeilen (T001–T099 und Proofbook) → gelöst / ungelöst

„Gelöst“ heißt: Die behauptete Notwendigkeit ist durch einen späteren Operator oder Satz umgangen oder widerlegt. „Ungelöst“ heißt: Die Notwendigkeit besteht weiter, oder es gibt keinen Umgehungsbeleg.

| Historische Zeile (Quelle) | Inhalt | Urteil | durch (Datei:Zeile, Lean) |
|---|---|---|---|
| PB seq 35 | Cut-Rang = minimale erzwingende Klauselmenge | GELÖST (widerlegt) | T65:23; Lean `C_T065.B35_*` (B1) |
| PB seq 37 | ∃ F mit Rang > 2 „across any cut“ | GELÖST (mehrdeutig: „every“ falsch, „some“ trivial) | T65:25; Lean `C_T065.B37_two_rows` |
| PB seq 52 / T1 §1 | IE-Gruppierung braucht r_i Klassen ⇒ Untergrenze für #F | GELÖST | T1:25, 37; T65:26; Lean `C_T001.*` (B2) |
| PB seq 60 / T1 Satz 4 | Separatorlemma, Expander-Barriere für TT/Baumzerlegungen | UNGELÖST für Zählen (#IS #P-vollständig, EXTERN); für die Entscheidung gegenstandslos (monoton) | T1:127–132 (B3) |
| T1 §6 (ii) Tabelle | Satz 2 (Clause-inkrementelles TT mod p), #F korrekt auf 10 Instanzen inkl. 1 UNSAT | Evidenz, keine Notwendigkeitsaussage | T1:151 |
| T4 / PB seq 91 | Überlebende nach erster Auslöschung vorzeichenfrei | GELÖST (Reparatur durch zweite Involution) | T4:47 (B22) |
| PB seq 46 | „#F gerade ⇔ alle Modelle monochromatisch“ | GELÖST (widerlegt: x1; x1∧x2) | T65:12 |
| T25 | Liniengraph-Breite nötig für Zählen; #F_m = 8^m+7^m | GELÖST | T25:25–27 (B5) |
| T31 C2 | Kontraktionsbreite Ω(n) ⇒ hart; Tseitin #F = 0 oder 2^{\|E\|−rank} | GELÖST (BEDINGT auf EXTERN Grohe–Marx/Markov–Shi) | T31:58–70 (B4) |
| T32 E1 | Clustering ⇒ hart | GELÖST (EXTERN) | T32:49–55 (B6) |
| T44 Tabelle | n = 6: 1350 GAP von 988 837 UNSAT, 900 minimale Kerne; n = 7: 62 370 Kerne; Hypothese „starre Gerade“ | Hypothese WIDERLEGT (n = 7, dim 2); die Zählungen sind Evidenz, keine Notwendigkeitsaussage | BLOCK-T000-T045 T44 |
| T46 §6 Tabelle (D-013) | Nicht-Port ⇒ hart; 428 minimale UNSAT-Mengen NAE-3 (n = 6, alle Größe 10) | GELÖST (2-SAT) für die Implikation; die NAE-Zählung ist Evidenz | T46:6–21 (B23) |
| T48 Thm 4 | A2 braucht 2^{n−O(log n)} Stücke | GELÖST für „A2 + IPS-Zertifikat“ bei der syntaktischen Form E∧¬E; UNGELÖST für E∧Ẽ (Prop 8.3) | T48:159–196 (B7) |
| T48 / REG:19 | vollständige Linearisierung nötig (q_s) | GELÖST nur für eine einzelne Gleichung (Dickson) | T48:64 |
| T60 (C-a) | exponentielle Exponenten ⇒ exponentielle Sättigung | GELÖST (Exponent 2s) | T60 §1 (B8) |
| T60 / PB seq 18299 | Sättigung erzwingt kleinen Raum | UNGELÖST (an P = L gebunden; keine Widerlegung) | T65 R4-4 (B9) |
| PB seq 1143, 1153, 6193 | modulare bzw. Kern-Vermutungen über F₃, ℤ/9, ℤ | GELÖST als Widerlegungen. Die zugrunde liegende UNSAT-Blindheit bleibt UNGELÖST (ℤ-blind, F₃-blind) | B11, B12 |
| PB seq 3849 → 3778 → 3822/3860 | iteriertes PC2 widerlegt alle blinden Kerne (n ≤ 10) | **UNGELÖST:** Die Notwendigkeit hohen Grades gilt für PC (F16 Grad 3; LN-Transfer Ω(n), BEDINGT) | B13 |
| T199 §1 | lineares Körperzertifikat reicht | GELÖST (widerlegt; Boolesche Axiome nötig, Lean) | B10 |
| T199 R3 | Kontraktion auf zwillingsfreien Matrizen (3COL-Kodierung) inert | UNGELÖST (das Hindernis gilt; Ausweg nur über zwillingserzeugende Transformationen, K OFFEN) | T199 §2–3 |
| T212 | UNSAT-Zeugen über F₂/F₃/ℝ | GELÖST für Fano und ungerade Räder; UNGELÖST für Vollständigkeit (LN-Familien) | B14 |
| T270 | 2^t formale Summanden | GELÖST (effektiver Träger; Lean). Notwendigkeit eines Ring-Lifts **gilt** (Boolesche Starrheit) | B15 |
| T271 / V17 9.55 | Owner-Zähltafel #F = 2^{n−mk}(2^k−1)^m | GELÖST als Spezialfall d_D = 0. Allgemein T ≤ 2^{min(d_P,d_D)}·poly: UNGELÖST für d_P, d_D = ω(log N) | B16 |
| T271 Thm 271.6 | Entscheidung = 2-SAT, Zählen = #2-SAT | Entscheidung GELÖST; Zählen UNGELÖST (#P-hart, EXTERN Valiant) | T271:111–113 |
| V26 Thm 6.2 | 2^m → 2^h | teilweise GELÖST: Rang-0 exakt (Lean T363Q), Rang ≤ 2k bzw. ν₀ = O(log n) polynomiell; allgemein O*(2^h), MI-21 OFFEN | B17, B18 |
| T363 §16 / 34 SAC | Hull-Exaktheit von Cl | Instanzen GELÖST (r₃; #13 zusätzlich durch zertifizierte Commits); Klasse UNGELÖST (Zufallsinstanzen n = 600: 31/55; MI-21) | B19 |
| T189 Gesetze | Wachstum zerstört Semantik | GELÖST (Erweiterungsgesetz); Größe UNGELÖST (T189:79) | B20 |

**Zählung:** 27 historische Zeilen.
- GELÖST: 13 (seq 35, 37, 52, 46, 1143/1153/6193; T4, T25, T31, T32, T46, T60 (C-a), T199 §1, T270).
- Nur Evidenz, keine Notwendigkeitsaussage: 2 (T1 §6, T44).
- Teilweise gelöst: 8 (die Instanz oder Entscheidung ist gelöst, die Klasse oder das Zählen nicht): T48 Thm 4, T48/REG:19, T189, T212, T271/V17 9.55, T271.6, V26 6.2, T363 §16.
- UNGELÖST: 4 (PB seq 60 für Zählen, PB 18299, PB 3849→3822, T199 R3).

## 3. Stärkste Familienbelege (S = 2^{Ω(n)}, T = O(n^k))

1. **B4 (T31 C2, Tseitin auf Expandern).**
   - Einzige Familie dieser Schicht mit **nichttrivialer** Entscheidung (SAT oder UNSAT je nach Parität).
   - Kontraktionskosten 2^{Ω(n)}; exaktes Zählen in O(n³).
   - Status BEDINGT: Die Breitenschranke stützt sich auf EXTERN zitierte Sätze (Grohe–Marx, Markov–Shi).
2. **B7 (T48, C_n = E∧¬E).**
   - ≥ 2^{n−O(log n)} A2-Stücke, aber ein IPS-Zertifikat der Größe O(s).
   - Status bedingt: Die Prüfung ist eine coRP-Identität, und es gilt nur die syntaktische Form.
3. **B1/B2, B15, B16, B21.**
   - Echte Familien, aber trivial erfüllbar oder auf trivialen Klassen.
4. **Nicht als Familie belegt:** B5 (S nur linear bewiesen), B19 (34 Einzelinstanzen), B17/B18 (nur parametrisiert).

## 4. Nicht gefunden (Suchprotokoll)

- **Owner-Zähltafel „#F = 2^{n−mk}(2^k−1)^m“:** wörtlich nicht gefunden.
  - Suche: `grep -rn -E 'n ?[-−] ?mk|\(2\^k ?[-−] ?1\)\^m'` über `theory/`, `manuscript/`, `/root/contracts/`. Regex-Suche in `graph_nodes.statement` und `raw_events.content`: 0 Treffer.
  - Sachgleich: V17:1682, T271:64 (Π(2^{c_j}−1)).
- **„Vier Graphgesetze“ als benannte Vierergruppe:** nicht gefunden. Suche: `graph law|Graphgesetz|four laws` in theory/manuscript/rg: 0 Treffer.
  - T189 §2 nennt fünf Operationen (B-Substitution, Kontraktion, Umordnen, Neuverknüpfen als B-Substitution, Erweiterung) und das Erweiterungsgesetz.
  - V17 §9.35–9.37 („evolutionary hypergraph laws“, laut T291:78) wurde nicht gelesen.
- **„Iterierter Polynomial Calculus“:** in `theory/*.md`, `manuscript/` und `contracts/` nicht gefunden.
  - Einziger Fundort: Proofbook seq 3849 (NUMERICAL_EVIDENCE, CLAIMED, NOT_REVIEWED, Mission `director/review-T41-T46`, Skripte `lab/review-2026-11-19/cores_deg.py`, `shrink_pc2.pc2_refutes`), dazu seq 3778, 3851, 3860, 3822.
- **Historische SAT/UNSAT-Tabellen T001–T099 als eigene Tabellendatei:** nicht gefunden.
  - Die Tabellen stehen verstreut, nachgewiesen über das Feld „SAT-Tabellen/Zählgesetze“ der BLOCK-Dateien: T1, T4, T9, T15, T25, T29, T31, T42, T44, T46, T52, T84, T86.
  - Davon gehören T9, T15, T29, T42, T52, T84 und T86 nicht zu den Schichten dieser Datei und sind nicht ausgewertet.
- **Lean für T1 Satz 3/4, T25, T31 C2, T32, T48, T60, T271, V26:** in den LEAN-RESULT-Dateien nicht gefunden.
- **Umgehung für LN-Familien (B13) oder für #IS auf Expandern (B3):** im Korpus nicht gefunden.

## 5. Abweichungen gegenüber den Owner-Angaben

1. **V26 liegt lokal vor, aber nur als Session-Scratch-Kopie** (`scratchpad/v26.txt`), nicht im Repo.
   - Thm 4.1 und Thm 6.2 wurden dort gelesen und stimmen mit REG:2 und REG:9(b) überein.
   - T363 §21 Z. 526 meldet „Original text read: V26 §6.2“. Die Angabe „V26 nicht lokal“ stimmt also nur für das Repo.
2. **„T60“:** Die Datei T60 (Gate-Ideal-Sättigung) und Proofbook seq 60 (T1-Separatorlemma, PROOF_STEP) sind verschiedene Einträge. Beide sind ausgewertet (B8/B9 und B3).
3. **Proofbook 52** ist ein PROOF_STEP, keine REFUTATION. Seine Folgerung wurde erst in T65 (2026-11-28) eingeschränkt, nicht im Proofbook selbst.
4. **34 SAC-Gegenbeispiele:**
   - Sie widerlegen SAC₁ = r₂ und die Hull-Exaktheit von Cl.
   - Sie sind keine Gegenbeispiele gegen ein Berechnungshindernis. Durch r₃ werden sie polynomiell widerlegt.
   - Zertifizierte UNSAT-Bäume liegen nur für 3 der 34 vor.
5. **„Iterierter PC für UNSAT“ ist kein Erfolg, sondern das Gegenteil:**
   - Die n ≤ 10-Evidenz wird durch F16 (Grad 3) und den LN-Transfer (Ω(n), BEDINGT) überholt.
   - Für PC ist die Notwendigkeit hohen Grades **echt**.
6. **REG:4:** Der dort genannte „Phasenquotient 2^m → 2^h“ ist laut V26 Thm 6.2 nur O*(2^h), also nicht polynomiell.
   - Polynomiell ist er nur bei h = O(log n), bzw. über T363 §21.9 bei ν₀ = O(log n).
   - Die Rang-0-Schicht ist exakt (Lean T363Q), aber im Allgemeinen keine polynomielle Auswertung.

## 6. Reproduce

- Repo `/root/fruits/research/PNP-001`, 2026-12-05.
- Werkzeuge: nur `grep`, `sed` und `wc`, dazu DuckDB read-only über `$S/ddb/bin/python -I` (S = Session-Scratchpad), mit Abfragen auf `graph_nodes` (`json_extract(structure,'$.seq')`).
- Keine Datei außer dieser wurde geändert.
