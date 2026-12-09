# CROSS-LAYER C — Evolution/Graphgesetze · Verifikation/Selbstvervollständigung · Kontraktion/Elimination · Diagonalisierung/Uhren (INTERN, 2026-12-05)

Owner-Auftrag: schichtübergreifende Konsolidierung der etablierten Gegenbeispiele gegen behauptete **notwendige** Berechnungshindernisse.
Reine Wiederverwendung: keine Neuherleitung, keine Experimente, kein Code, keine neuen T-Nummern. Statuslabels nach `/root/.claude/CLAUDE.md`.

**Logische Reichweite (bindend für jede Zeile).**
- Eine widerlegte Notwendigkeit zeigt nur: der Schluss „Struktur X ⇒ Aufwand Y“ ist unzulässig. Sie ist **kein Hinlänglichkeitssatz**.
- Das offene Glied bleibt **BRL** (`FINAL-PROOF-CHAIN-STATUS-2026-12-05.md`, Z. 63–73). Keine Zeile dieser Datei schließt es.
- „zirkulär?“ = JA, wenn der Gegenbeweis für eine *Zeit*schranke P = NP, ein NP-Orakel oder BRL voraussetzt; „≡Ziel“, wenn die Restannahme zum Ziel äquivalent ist.
- „Familienform“: ja = unendliche Familie mit Beweis; bedingt = Familie nur unter EXTERN-Fakt; nein = Einzelinstanz.
- Spalte (1): **Z** = Behauptung im Korpus wörtlich belegt; **R** = Notwendigkeitsform aus dem Kontext rekonstruiert (keine wörtliche Fundstelle).

Abkürzungen: V17 = `manuscript/PNP-001-V17-2026-12-02.md`; T363 = `theory/T363-recursive-branch-contraction-2026-12-05.md`; REG = `STRUCTURAL-NOT-NECESSITY-REGISTER-2026-12-05.md`; RECON = `RECON-EVOLUTIONARY-GRAPH-2026-12-05.md`; FSC = `FAILED-SEPARATION-TO-CONSTRUCTION-2026-12-05.md`; FPC = `FINAL-PROOF-CHAIN-STATUS-2026-12-05.md`; Tnnn = `theory/Tnnn-*.md`.

## 1. Haupttabelle

### 1a. Schicht E — Evolutionäre Berechnung / Graphgesetze

| # | (1) Behauptete Notwendigkeit (Quantoren) | (2) Quelle | (3) Gegenbeispiel + Beweisort | (4) Umgehung | (5) Landau S / T | (6) Status + Restannahmen | (7) Verbindungen | Familie | zirkulär? |
|---|---|---|---|---|---|---|---|---|---|
| E1 | Z: CRGDL-7 „T*_C ≥ f(sprout) for every algorithm class C containing implicit ops“: ∀ Algorithmenklasse C ∀k: Stufenkosten ≥ Rangzuwachs a_ρ(k) | T134 §2 Z. 30 | P1: D_{k+1} = D_k ⊗ d₂, ρ = 2^k nach k Ops; P4: Eintrag von L_k (Rang 2^k−1) = ein AND aus k Bits; P3 `lower_bound_not_slowdown` (ρ = 0,5,6; T = 5,1) | implizite Tensor-Op / geschlossene Form | S: Cut-Rang 2^k · T: k Ops (P1), O(k) (P4) | WIDERLEGT für C = {tensor, closed forms} (BEWIESEN); Lean `formal/cutrank/CutRank.lean` `lower_bound_not_slowdown` (BEREITS_FORMAL, DEPGRAPH N090); `Dm_rank` lokal nicht gefunden (REG Pflicht 3). Exakt gilt T*_R1 = rank Δ_k nur im Modell R1 | REG #9(a); T127.B(b) (allgemeine Untergrenze OFFEN) | ja | nein |
| E2 | R: Rang misst Kosten (∀ Stufe: Kosten ≈ Rangzuwachs) | T134 §2 L12/CRGDL-9 | J_d (all-ones), ρ ≤ 1, EF-Kosten d²; DuckDB-Join 4 194 304 Zeilen bei Rang 1 (Evidenz) | Ausgabegröße statt Rang | S: ρ ≤ 1 · T: d² | BEWIESEN; Lean `allOnes_rank_le` | Umkehrung von E1 | ja | nein |
| E3 | Z: „width ⇒ time“ (USCCL-COST): ∀ Funktion: große Breite in geeigneter Basis ⇒ große Zeit | T127 Z. 25, 89 (F01) | PARITY, IP: kleine Schaltkreise, große Breiten | Basiswahl | S: Breite groß · T: poly (Schaltkreisgröße) | WIDERLEGT (BEWIESEN, klassisch); „Information/state-count routes … REFUTED for general algorithms“ (T127:71) | REG #1, #21 (BB4 Prop 6.5) | ja | nein |
| E4 | Z/R: V17 §13 „Rekursive Kontraktion is not required to decrease the raw global feature dimension“ – widerlegt wird: ∀ Familie: exakte Auswertung braucht Enumeration des globalen Feature-Raums (2^{dim}) | V17:2237; Thm 9.13 V17:822–869 | F_r auf n = 4r−1 Var.; min. Linearisierungsdim. r, Greedy 2r; Zweizustandsrekursion [[2,2],[1,0]] | rekursive Kontraktion RC-1/2 statt globaler Enumeration | S: dim W* = r (linear), Enumeration 2^r bzw. 2^{2r} · T: O(r) Ganzzahl-, **O(r²) Bit**-Ops | BEWIESEN (Papier), kein Lean; Tabellen-Skript `recursive_hyperedge_test.py` fehlt (RECON:200). Aufgabe ist **Zählen** auf erfüllbarer Familie (Entscheidung trivial) | REG #3; FSC „geboxte Familienaussage“ | ja | nein |
| E5 | Z: Prop 11.4: „global enumeration considers 2^{Σd_i}“ – widerlegt: ∀ unabhängige Faktoren muss global enumeriert werden | V17:2084–2094 | unabhängige Faktoren: Σ_i 2^{d_i} lokale Fälle | Faktorzerlegung; überlappend: memoisierter azyklischer Plan (UB-3) | S: 2^{Σd_i} · T: Σ2^{d_i}+Konstruktion; überlappend T ≤ T_constr+T_out+Σ_H q_H 2^{d_H} p_H(N) | BEDINGT („proved under stated evaluation conditions“, V17:2281); Rest: Schranke für q_H im Überlappungsfall OFFEN (T262 §4 ≡ Ziel) | T262.4 (UB-4 geschärft, q̂_H ≤ 2^{min(|S_H|,d_H)}); E6 | ja (unabh.) | nein |
| E6 | Z: „max q̂ ≤ poly“ als **notwendige** Bedingung für poly Entscheidung (Suche danach) | T267:90–91 | Thm 267.4: bipartite 4-reguläre Expander, jede kantenbasierte Zerlegung hat q_t ≥ 2^{εv/5}/4, ε = h/(3(1+h)) | Entscheidung ohne Signaturen (BFS-2-Färbung) | S: q_t = 2^{Ω(v)} · T: O(v+|E|) | BEWIESEN gegeben Expander-Existenz (EXTERN, „FROM MEMORY“, T267:69) ⇒ BEDINGT; kein Lean; Klasse trivial (bipartit ⇒ immer 3-färbbar) | REG #2, #22; T262 Prop 262.5 / T264.3 (Methodenuntergrenze T ≥ max q_H bleibt gültig) | bedingt | nein |
| E7 | Z: T186 §3 „includes the nonlinear … types“: ∀ kompakte (auch nichtlineare) Darstellung ausgeschlossen | T189 §1 (ii), T189:41–46 | kein Gegenbeispiel; **Beweislücke**: ausgeschlossen sind nur unbedingt explizit konstruierbare Darstellungen | (a) kompakt, aber schwer konstruierbar; (b) schnell nur unter P = NP | – | Notwendigkeitsbehauptung zurückgenommen (GAP, Codex CONFIRMED T189 §6) | Lemma K (lineare Komplexität, BEWIESEN) | – | – |
| E8 | Z: T188 (2) „Single-valuedness of the projected value PROVED necessary for soundness“ | T189 §6 Korr. 4 | mengenwertige Zeugen mit Junk-Komponenten | Fallsplit / Zeugenmengen | – | WIDERLEGT als Notwendigkeit, nur hinreichend (akzeptiert nach Codex-Review) | REG #12; T363 §22 Zeile 3 | ja (logisch) | nein |
| E9 | R: Graphwachstum (Erweitern/Umordnen/Neuverknüpfen/Kontrahieren) zerstört die Entscheidungssemantik (∀ Wachstumsfolge) | T189 §2; T187 §2 | Erweiterungsgesetz: X erhält R_G|_O ∀ Zustand ⇔ π_I(X) total; (B)-Substitution ist Kongruenz | totale Anhänge + (B)-Schritte | – („laws preserve exactness, not size“, T189 §3) | BEWIESEN (Papier, Codex CONFIRMED); Lean nur Tabellen `C_T189.*_tab` (LEAN_OK_TEIL); (S)-Gegenbsp. Diamant Lean `C_T187.diamond_*` | REG #20; RECON 1d; Vierergruppe als Satz **nicht gefunden** | ja | nein |

### 1b. Schicht V — Verifikation / Selbstvervollständigung

| # | (1) Behauptete Notwendigkeit | (2) Quelle | (3) Gegenbeispiel + Beweisort | (4) Umgehung | (5) Landau S / T | (6) Status + Restannahmen | (7) Verbindungen | Familie | zirkulär? |
|---|---|---|---|---|---|---|---|---|---|
| V1 | R: Fixpunkt-Selbstvervollständigung über V(Ω) braucht Erweiterungsschritte ~ \|V(Ω)\| bzw. ~ T (exponentiell viele Zustände) | T227 §1 Z. 2 (Gegenaussage); Notwendigkeitsform **nicht gefunden** | K ≤ Σd_i Erweiterungsschritte, „independent of \|V(Ω)\| and T“ (dim W_i ≤ d_i+1); Kontrollfall F₂/F₃ (4 Ext., 16 Zustände) | reduziertes Produkt affiner Hüllen (Karr/Cousot, EXTERN) mit Least-Fixpoint | S: Zustandsmenge bis 2^{Σd_i} · **Schritte** K ≤ Σd_i · **Zeit** (2+Σd_i)·O(L^c) **nur unter P = NP** | Schrittzahl BEWIESEN (unbedingt). Zeit BEDINGT (P = NP: jeder Schritt eine NP-Suche nach verletzender Kante, via T208 Positive 1-in-3). Vollständigkeit (trennende Invariante existiert) OFFEN; auf D_U unter P = NP diagonal ausgeschlossen (183.65). Lean nur Kontrollfall `C_T227.wt_le, mod_q, crt, crt_exact` (LEAN_OK_TEIL), nicht K | V2; T225; T183 Lemma 183.65; Cor 190.3 | ja (Schritte) | **JA (Zeit)** |
| V2 | R: dito für ℤ-Gitter / Primzahlpotenzen | T230 §1 Z. 2–3, 10 | K ≤ d + ⌊d·log₂(√d·H)⌋; boolesch H = 1: K = O(d log d); Bitlänge b: O(d(b+log d)) (Hadamard-Index) | Gitter-Selbstvervollständigung (Index-Kette) | Schritte O(d log d) · Zeit O(d(b+log d)+Σ\|D_j\|)·poly(L) **nur unter P = NP** (HNF-Test poly, Suche NP) | wie V1; Lücke im Augmentationsschritt geschlossen (T230 §1). Lean: Mod-4-Fall `C_T230.six_states…`, Kette `C_T230.chain` (LEAN_OK), nicht K | V1; CVP-Form (Lückenfaktor √(1+8/N) → 1, keine Härte/Algorithmus) | ja (Schritte) | **JA (Zeit)** |
| V3 | Z: exponentieller Zertifikatsträger ⇒ exponentielle CertCost (∀ akzeptiertes x) | T183 §10–11 (Z. 186–204) | Owner-Kette c_g = c_{g−1}², Träger G = 2^{n²}, jedes Gatter sensitiv, CertCost poly(n) | implizite uniforme Beschreibung statt Liste | S: Träger 2^{n²} · T: poly(n) | BEWIESEN lt. T183 („Not independently reviewed“, T183:190). Gegenrichtung bleibt: **explizit gelistete** Träger für D_U WIDERLEGT (Lemma 183.10) | B4 FSC; OBL-Ω | ja | nein |
| V4 | Z (seq 91): Überlebende nach **einer** Auslöschungsrunde vorzeichenfrei ⇒ Auslöschung entscheidet SAT | T65 A, seq 91 | 11/6 Vorzeichen nach Runde 1 | zweite Involution ι(x,S)=(x,S△{min V(x)}) bzw. iterierte Cl | – | REPARIERT (T4); Notwendigkeit „eine Runde“ WIDERLEGT | REG #13; T363 §22 | nein (Instanz) | nein |
| V5 | Z (Proofbook 35): Cut-Rang = min. Klauselmenge, die eine Belegung erzwingt; (52): Gruppierung braucht r_i Klassen für #F | T65 B (35, 52) | F_m = Π(x_i∨y_i): Cut-Rang 2^m, keine Klauselmenge erzwingt Belegung, #F = 3^m | skalare Zählung statt Darstellung | S: Rang 2^m · T: O(m²) Bit | WIDERLEGT; Lean `C_T065.B35_cut_rank_four`, `B35_no_clause_set_forces` (m = 2), allg. m Papier | REG #18 | ja (Papier) | nein |
| V6 | Z: Faktorselektion braucht eine Auswahlregel (globale Konsistenz ohne Enumeration) | T363 §16.3–16.4 (Z. 405–413) | an hull-exakter Closure ist **jede** Einzelfestlegung erfüllbarkeitserhaltend | freie Festlegung (`T363S.free_commit`) | ≤ n Festlegungen, je poly | BEWIESEN (Lean `T363S.free_commit`, `affine_barrier`); Rest: Hull-Exaktheit von Cl = „SAT itself, in inference form“ | 34 SAC (Cl ≠ ∅, Sol = ∅); FPC III | ja | **≡Ziel** |
| V7 | Z: eine einzelne zertifizierte Richtung ist für Fortschritt nötig | T363 §20.4, §22 | §20.4-Rest (6 Lösungen, Hüll-Dim. 4): keine Ein-Richtungs-Retraktion | Fallsplit mit zweiglokalen Richtungen (`T363R.split_commit`, bedingte Autarkie) | – | BEWIESEN (Lean); Selbsttest 600/600 entschieden (Evidenz, n ≤ 18) | REG #15; §20.3: Retraktion verlagert Schwierigkeit in den Richtungsraum | nein (n ≤ 18) | nein |

### 1c. Schicht K — Kontraktion / Elimination

| # | (1) Behauptete Notwendigkeit | (2) Quelle | (3) Gegenbeispiel + Beweisort | (4) Umgehung | (5) Landau S / T | (6) Status + Restannahmen | (7) Verbindungen | Familie | zirkulär? |
|---|---|---|---|---|---|---|---|---|---|
| K1 | Z/R: hoher Polarrang muss **bei jedem Fortschrittsschritt** sinken (MI-21 je Schritt: ν\* fällt) | REG #6; T363 §21.5/MI-21 (T363:587) | q₁ = p(1+u), q₂ = (p+v)u, q₃ = uw, q₄ = vt; Pivot p := uv; n 5→4, h 4→2, **k = ν\* = 2 bleibt**, #Sol 9 = 9 (T363 §23.20(3)) | AND-Elimination; Potential Φ = (ν\*, h, n) lexikographisch | S: Rang 4 vorher/nachher · T: Runde O(m²·N^c) | Lean `T363AR.cex_pivot`, `cex_killed`, `cex_count`; **Ränge des Beispiels nur von Hand**. Allg. Gesetz `T363AR.rank_law`: k−1 ≤ k' ≤ k (BEWIESEN Matrixebene). ν\*-Form BEDINGT (Lovász, EXTERN) | REG #6; führt zu MI-21′; FPC IV | nein (n = 5) | nein |
| K2 | R: nur affine Substitutionen erlauben kontrollierte (graderhaltende) Elimination | REG #7 | polare Kontraktion x = y + q⋆(y)d, graderhaltend ⇔ B_s∧c = 0; Klassifikation dim C_d ≤ 2 ⇒ rank B_s ≤ 2 | nichtlineare Substitution vom Grad 2 | Suche: O(m²) Kandidaten × poly (vollständig, hull-closed); n' = n−1, h' ≤ h−1 | BEWIESEN; Lean `T363P.contract`, `contract_witness`, `third_diff`; `T363AR.search_complete`, `two_kernels`, `pivot_exists` (Kandidatenliste: Prosa). Ränge in V' können steigen | K1, K5; AKL Prop 2.3 (EXTERN) | ja | nein |
| K3 | Z: exakte Elimination braucht eine funktional bestimmte Variable | REG #8 | ∃p (p·x_i = 0 ∧ (1+p)·y_j = 0) ⇔ ∀i,j x_i·y_j = 0 | Davis–Putnam-Existenzelimination (EXTERN Eén–Biere) | S: Constraints wachsen auf \|I\|·\|J\| · Grad ≤ 2 | BEWIESEN, Lean `REG8.exists_elim`, `instance2`; **Lösungszahl nicht erhalten** (nur SAT) | §23.18 (E) lösungsbijektiv als Spezialfall | ja | nein |
| K4 | Z: Hull-Closure muss unter Elimination erhalten bleiben | REG #16; T363 §23.21(1) | {p(1+u), (p+v)u, (p+u+1)v}: hull-closed, nach p := uv neue Gleichung v = 0 | erneute Cl-Runde im Zyklus | – | BEWIESEN, Lean `T363HC.no_affine_member`, `pivot`, `subst`, `new_affine`; **kein Hindernis**, wird vom Zyklus absorbiert | FPC Instanziierung | nein (n = 3) | nein |
| K5 | Z: exponentiell viele Summanden/Tensorgröße müssen einzeln ausgewertet werden | REG #4, #10; T363 §22 Z. 604 | linearer Phasenquotient 2^m → 2^h → \|Q/Q₀\|; T270.8 Möbius-Träger | exakte Auslöschung | T: W ≤ poly(N)·(\|{U: c_U≠0}\| + T_supp) | BEWIESEN (Lean `T363Q.sub_char`, `coset_sum`; T270.4 LEAN_OK); **keine** Schranke für \|{U: c_U≠0}\| auf allen F (T270:122) | E5; zählwertige Route ⇒ FP = #P (T270.5a, T266.1) | ja | nein |
| K6 | Z (seq 11359): Lemma D1 „one-step drop“ gilt immer | T65 A; R4-3 | AND-NOT-Gatter als Ausgabegatter (Lean-Gegenbeispiel) | Ausnahme Ausgabegatter | – | WIDERLEGT als universell, reparierbar (gilt abseits des Ausgabegatters) | T363 §22 | nein | nein |
| K7 | Z (seq 947): Nicht-Port ⇒ superpolynomiell | T65 A; FSC Zeile 1 | 2-SAT (Implikationsgraph) ohne Port-Struktur | Entscheidung auf Niedrigrangklasse | T: linear | WIDERLEGT (klassisch); „linear circuit size“-Teil unbelegt | REG #14 | ja | nein |
| K8 | R: Zwillings-/Occupancy-Kompression ist ein notwendiger Reduktionsschritt bzw. trägt im Allgemeinen | REG #5; T264 Prop 264.6; T199 R3 | RGB-Kodierung zwillingsfrei; Kontraktion inert auf zwillingsfreien Matrizen | – (Grenze, keine Widerlegung) | – | BEWIESEN als **Grenze** des Operators | E9 | ja | nein |

### 1d. Schicht D — Diagonalisierung / Uhren

| # | (1) Behauptete Notwendigkeit | (2) Quelle | (3) Gegenbeispiel + Beweisort | (4) Umgehung | (5) Landau S / T | (6) Status + Restannahmen | (7) Verbindungen | Familie | zirkulär? |
|---|---|---|---|---|---|---|---|---|---|
| D1 | R: Zeitpunkt t erfordert t Schritte (Uhren nicht überspringbar) | T134 §2 CRGDL-6/8; T133; T186 (r) | zertifizierte Krylov-Closure: X^t mod p per Quadrieren; 5-Zyklus t = 2^60 in 61 Mult. | Fast-Forwarding linearer Läufer | T: O(r² log t) arithmetisch, **Bitkosten wachsen** (Fibonacci t = 2^16: 45 498 Bit) | BEDINGT (T133; Krylov.lean OFFEN). **Grenze:** universelle Schrittabbildung ist kein Tensor-/Läuferprodukt (T186 (r)); für D_U ergäbe Sprung DTIME(2^{o(n²)}) – Hierarchie-Widerspruch | E1; T155 drei Uhren | ja (lin. Rekurrenzen) | nein |
| D2 | Z: Expansion/Kontraktion/Umordnen/Neuverbinden/Wiederverwendung können die Diagonalzeit unterbieten | T187 §1, §4; T189 §6 Korr. 3 | **keine Widerlegung, Bestätigung**: Speicheroperationen der RAM-Simulation | – | T_total = O((W+S_graph)·polylog S_graph) | BEWIESEN (elementar, Codex CONFIRMED) | Abschnitt 3 (bestätigte Hindernisse) | ja | nein |
| D3 | Z (seq 18299): Gate-Ideal-Sättigung/kanonischer Selektor erzwingt kleinen Raum „refuted as a route“ | T65 A, R4-4 | – | – | – | **[R]**: keine Widerlegung, bedingt auf P = L (OFFEN); Wortlaut zurückgenommen | – | – | – |

## 2. Owner-Prüfpunkte (explizit)

**T227 „K ≤ Σd_i“ / T230 „K = O(d log d)“ als Gegenbeweis zu „exponentiell viele Zustände“ bzw. „unbeschränkte Erweiterungsschritte“.**
- Gültig und **nicht zirkulär** ist nur die *Schrittzahl*: die Anzahl der Erweiterungen ist durch die Dimension (bzw. den Gitterindex) beschränkt, unabhängig von \|V(Ω)\| und T. Das widerlegt „unbeschränkte Erweiterungsschritte sind nötig“.
- Die *Kosten* pro Schritt sind eine NP-Suche nach einer verletzenden Kante (T227 §1: „each step one NP search … Positive 1-in-3 via T208“). Polynomiell ist das nur unter P = NP.
- **Für unser Ziel (poly-Entscheider für Positive 1-in-3) ist die Zeitform zirkulär**: sie setzt genau das voraus, was gezeigt werden soll. Als Zeitargument gegen „exponentiell viele Zustände ⇒ exponentielle Zeit“ ist sie unbrauchbar.
- Zusätzlich doppelt negativ im Ursprungskontext D_U: Vollständigkeit (Existenz einer trennenden Invariante der Form I_W) ist OFFEN und unter P = NP auf der Diagonale unendlich oft ausgeschlossen (T227 §2 Z. 3, Lemma 183.65).
- Konfidenz 0.9 (direkter Wortlaut T227:16, T230:21).

**T363 AND-Elimination als Gegenbeweis zu „notwendige Rangabsenkung“.**
- Widerlegt ist nur: „jeder produktive Schritt muss ν\* bzw. den Polarrang senken“ (MI-21 je Schritt). Das Beispiel (n = 5) senkt n und h ohne Rangänderung; `rank_law` zeigt allgemein k−1 ≤ k' ≤ k.
- **Nicht** widerlegt: dass am Ende ν₀ = O(log N) erreicht werden muss, damit die Auswertung 3^{ν₀}·poly polynomiell ist. Genau das ist BRL. Die Kette verlagert die Rangforderung vom Einzelschritt (MI-21) auf den Endzustand (MI-21′/BRL).
- Lean-Umfang: `cex_pivot`, `cex_killed`, `cex_count` (#Sol 9/9) und `rank_law` sind kernel-geprüft; die konkreten Ränge 4/4 des Beispiels sind **von Hand** (T363 §23.20(3)). Familienform: nein.
- Konfidenz 0.85.

## 3. Bestätigte Hindernisse (nicht widerlegt, Gegenrichtung)

| Hindernis | Quelle | Reichweite |
|---|---|---|
| Methodenuntergrenze T ≥ max_H q_H für explizite Relationen | T262 Prop 262.5; T264.3 | nur explizite Signaturmethode (T267 zeigt: nicht notwendig für Entscheidung) |
| Retraktion verlagert die Schwierigkeit in den Richtungsraum (Meta-Instanz gleicher Klasse) | T363 §20.3 | alle affinen Retraktionen |
| Moment-Obstruktion σ(C+d) = σ(C) | T363 §23.16, Lean `moment_invariant`, `cex_no_retract3`, `cex_no_retract1` | alle Translationsretraktionen; Annahme (A) WIDERLEGT |
| Affine Barriere: affine Regeln stehen bei S = aff(Sol) still | T363 §16.2, Lean `T363S.affine_barrier` | alle nur-affinen Inferenzen |
| V12-Operatoren decken Δ ≥ 1 nicht ab | T263 §2 | Prop 11.6 Schritt 4 ≡ Ziel |
| Speicheroperationen ändern die Zeitschranke nicht | T187 §1/§4 | jedes explizit spezifizierte Eskalationsschema |
| Zertifikatsformate fester Quantorentiefe sind auf eigener Diagonale unvollständig; relativiert | T257 §5; Cor 190.3 | Separationsroute; Umkehrung (W) ≡ Ziel |
| Zählwertige exakte Route ⇒ FP = #P | T266.1; T270.5(a) | nur Zählen, nicht Entscheiden |
| ν₀ an Cl-Stalls ≈ 0.3·dim S (n300: ν₀ = 32 ≫ log₂ n) | T363 §23.13 (Evidenz, 6 Stalls, Konfidenz 0.7) | **gegen BRL gerichtete Evidenz**, gemessen am ersten Cl-Stall *ohne* AND-Pivots; in FPC Z. 75–79 **nicht aufgeführt** |

## 4. Frühere Gegenbeispiele: gelöst / ungelöst

| Gegenbeispiel | blockiert | Status | durch welchen Operator | Beleg |
|---|---|---|---|---|
| §20.4-Rest (6 Lösungen, Hüll-Dim. 4, n ≤ 18) | Forcing, PHASE, FORCE2, jede Ein-Richtungs-Retraktion | **gelöst** im Selbsttest | Fallsplit `split_commit` (§20.2); AND-Pivot dort **ungeprüft** | T363 §20.4, §23.20(5) Z. 1115–1117 (nächste Probe nicht ausgeführt) |
| §23.16 Momenten-Gegenbeispiel (d = 5, \|Sol\| = 12) | retract3, retract1, T_{a,b} | **ungelöst** in der Translationsklasse; H-23b OFFEN | polare Kontraktion/AND-Pivot darauf: **nicht gefunden** (kein Text prüft es) | T363 §23.16–23.17; Lean `cex_no_retract3` |
| Hull-Closure-Gegenbeispiel (T363HC) | Erhalt der Hull-Closure | **absorbiert** (kein Hindernis) | erneute Cl-Runde im Zyklus §23.21(3) | Lean `T363HC.new_affine` |
| 34 SAC-Instanzen (UNSAT) | SAC₁, Cl (nicht hull-exakt), level-1 ℤ₂/ℤ₃-Proben (0/34) | **teilweise**: FORCE2 8 widerlegt, 7 Stall, 4 Timeout, 15 nicht gelaufen | Forcing (sound, Lean `uv_forces`); externe Odd-Circuit-Zeugen 68/68 von uns verifiziert (Produzent EXTERN, kein Operator der Kette); Polar-Zyklus §23.21 darauf: **nicht gelaufen** | T363 §20.6, Z. 379–383, §16.4 |
| Annahme (A) (§23.15) | – | WIDERLEGT | – | `cex_no_retract3` |

## 5. Zeitlinie Separation → Konstruktion

| Datum | Datei:Zeile | Ereignis | Grund der Aufgabe / Folge | entstandener Operator/Satz |
|---|---|---|---|---|
| 2026-11-18…22 | FSC Zeilen 1–6 | Port-Obstruktion D-013, Blow-Up-Breite, PC-Grad, Koeffizientenrang, Streaming, Transfer | je eine belegte Grenze (2-SAT-Kontrolle, BB4 Prop 6.5, Lauria–Nordström CP, P_Ψ ≡ 0 auf dem Würfel, nur lineare Updates, nur Beweissysteme) | siehe FSC (nicht wiederholt) |
| 2026-11-28 | T65 A/B | Audit der 32 REFUTATION-Zeilen | „0 of 32 prove a general impossibility“ (T65 A, Schlusssatz) | Reparaturen seq 91 (Involution), 11359 (D1) |
| 2026-11-29 | T134:3; T127:74, 109 | CRGDL und Zustands-/Informationsrouten WIDERLEGT für allgemeine Algorithmen | kleinste offene Pflicht T127.B(b) | Krylov-Closure (T133), Sprungoperatoren |
| 2026-11-30 | T187 §6 („TERMINATE, return to OBL-Ω“); T189 §5 Pkt. 7 | Eskalationsgraphen ändern Diagonalzeit nicht; Gesetze erhalten Exaktheit, nicht Größe | fehlende Größenschranke = OBL-Ω | (B)-Substitution, Erweiterungsgesetz (E9) |
| 2026-11-30 | T190 §5; Cor 190.3 | Direktroute ≡ (B), muss nichtrelativierend sein | keine Korpus-Gesetze liefern (B) | – |
| 2026-11-30 | Memory `feedback_pnp_witness_principle_2026-11-30.md` | Owner: P = NP als Zeugenquelle | reine „schneller rechnen“-Lesart ergab keinen Widerspruch (T183, T138, T124) | Zeugenkombination |
| 2026-12-01 | Memory `feedback_pnp_1in3_only_attack_2026-12-01.md`; T208 | Uhren-Diagnosen eingestellt; Positive 1-in-3 einziger Angriff | drei Uhren-Diagnosen ohne Schnittmenge | Portierung von Beweissystem-Schranken (T208) |
| 2026-12-01 | T227, T229, T230 | Selbstvervollständigung: Schrittzahl beschränkt, Zeit nur unter P = NP, keine D_U-Übertragung | Vollständigkeit OFFEN, diagonal ausgeschlossen (183.65) | V1, V2 |
| 2026-12-01 | T257 §4–5 | Synthese: bedingter Diagonalsatz, (W) ≡ Ziel, relativiert | **letzte Separationssynthese**; alle Routen der Routenkarte stoppen an L2/L4 | – |
| 2026-12-01 | T258:1, T259 §8, T260 | Owner-P0: additive Wachstumsgesetze, evolutionäre Selbstvollständigkeit, Operatorbibliothek | Levin: unter P = NP ist universelle Suche polynomiell (zirkulär, Konstante 2^{\|A\|}) | Stabilisator-Quotient über F₃ |
| 2026-12-02 | T261 §0 | Akzeptanzkriterium: ein fester deterministischer D, T_D(N) ≤ N^k (Cook) | Wechsel von Suche/Separation zu Konstruktion eines Entscheiders | Rangschranke r ≥ ⌈n/2⌉ (Thm 261.1) |
| 2026-12-02 | T262–T264; V17 Prop 11.8 | UB-4 durch strukturelle Induktion; UB-4 ⇔ Polynomzeit | Thm 11.5 ist Zertifikatsformat, keine Quelle von Polynomialität | Operatoren B, J, P, Q, X, M |
| 2026-12-02 | T267:90–91 | Suche nach „max q̂ ≤ poly“ als notwendiger Bedingung **eingestellt** | Expander-Trennung (E6) | Forderung: uniformer **symbolischer** Auswerter |
| 2026-12-02 | T268–T272 | Kompositionsgesetz, Effective-Support, primal–dual, Fibonacci O*(1.2720^n) | (EVAL) ⇔ CSP({0x16}) ∈ P (≡ Ziel) | XOR-Kompensation, Möbius-Träger |
| 2026-12-05 | T363 §16–§23.21 | Hull-Exaktheit ≡ SAT; Retraktionen; polare Kontraktion; Zyklus | Coverage/BRL einziges offenes Glied | Cl/PHASE, split_commit, retract3, AND-Pivot, polare Kontraktion, Zyklus O(N^{c+3}) |

## 6. Nicht gefunden (Suchlog)

- Wörtliche Notwendigkeitsbehauptung „Selbstvervollständigung braucht exponentiell viele/unbeschränkte Schritte“: nicht gefunden. `grep -i "exponentially many (states|steps)|unbounded (extension|number of)"` in T225–T234 → 0 Treffer. V1/V2 sind daher R-Zeilen.
- T275-Theoriebericht: nicht vorhanden (nur `lean/T275_RootEvaluation.lean`, `cost_certificate`: Ψ = 0, cost+N ≤ 2^{m+1}N, exponentiell; `cost_lower` ≥ 2^m·#constraints nur für *diesen* Auswerter).
- Prüfung von AND-Pivot/polarer Kontraktion auf §20.4-Rest, §23.16-Instanz und den 34 SAC: nicht gefunden (Owner-Regel: keine Experimente).
- Lean für Thm 9.13, Prop 11.4, Thm 11.5, Thm 267.4, K ≤ Σd_i, K = O(d log d), `Dm_rank`: nicht gefunden (RECON:199–201; DEPGRAPH N144–N146).
- Eine benannte Vierergruppe „Umsortieren/Neuverknüpfen/Erweitern/Kontrahieren“: nicht gefunden (RECON §5).

## 7. Reproduce

- Datum 2026-12-05; read-only; Basis `/root/fruits/research/PNP-001`.
- Gelesen: T134, T187, T189, T227, T230 (vollständig); T65; T262–T264, T267:67–100, T268:36–50, T270:105–125, T257:100–125, T259:115–130, T261:6–20, T186:82–96, T183:186–204, T190:42–95; T363:397–414, 491–523, 595–640, 795–812, 828–1168; V17:2084–2094, 2181–2187, 2197–2203; `lean/T363_AndRank.lean`, `T363_HullCex.lean`, `T363_Retr3.lean`, `T275_RootEvaluation.lean` (Theoremnamen).
- Befehle: `sed -n`, `grep -n -E`, `cut -c1-300` (rg/Python nicht benötigt).
- Nicht unabhängig geprüft (REFUTE-first durch frischen Kontext ausstehend): Zuordnungen „R“ in Spalte (1) und die Zeitlinie ab 2026-12-01.
