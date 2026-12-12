# RECON — Evolutionary Universal Blow-Up Hypergraph: Rekonstruktion des Bestands (2026-12-05)

Owner-Auftrag: Rückkehr zur ursprünglichen Architektur „Evolutionary Universal Blow-Up Hypergraph“.
Das hier ist eine reine Rekonstruktion. Es gibt keine neuen Experimente, keine neuen T-Nummern, keine neuen Hypothesen und keine Statushochstufung.
Status-Labels: BEWIESEN / BEDINGT / WIDERLEGT / OFFEN / EXTERN / ZITAT (CLAUDE.md, Wissenschaftliche Methode).
Spalte „Status“ gibt den Status im Original wieder, in der Wortwahl des Originals und in Klammern das gemappte Label.
„Beweis vorhanden“ heißt: Im zitierten Text steht ein Beweis (vollständig / Skizze / nur Verweis). Das ist keine unabhängige Prüfung.

Abkürzungen:
- V17 = `manuscript/PNP-001-V17-2026-12-02.md` (Titel Z. 1: „Evolutionary Universal Blow-Up Hypergraphs: XOR Algebra and Recursive Exact Decision“)
- BB4 = `/root/contracts/PNP-001-PAPER-BASIS-BLOWUP-v4.0.md` (Textauszug „Every Basis Sees the Blow-Up“ v4.0; PDF/TXT unter `theory/basis-blowup/`)
- BLK = `theory/consolidation/BLOCK-*.md`
- LR = `theory/consolidation/LEAN-RESULT-T181-T272.md`
- REG = `theory/consolidation/REGISTER-T000-T272-2026-12-05.md`
- T363 = `theory/T363-recursive-branch-contraction-2026-12-05.md`

## 0. Lokal vorhandene Manuskriptfassungen

| Fassung | Datei | vorhanden |
|---|---|---|
| BB v4.0 (Every Basis Sees the Blow-Up) | BB4; `theory/basis-blowup/basis_blowup-v4.0.{pdf,txt}` | ja |
| V5–V9, V11 | — | **nicht gefunden** (weder `manuscript/` noch `/root/contracts/` noch Git-Historie). Inhalt ist nur über die Versionsnotizen in V17 Z. 2366–2382 rekonstruierbar. |
| V10 | `manuscript/PNP-001-V10-rank-bound-boundary-2026-12-02.md` (205 Z., anderer Titel: „Parity Residuals, Symbolic Contraction and Positive 1-in-3-SAT“) | ja |
| V12, V13, V14 (owner) | `manuscript/PNP-001-V1{2,3,4}-owner-2026-12-02.md` | ja |
| V13/V14 Claude-Entwürfe | `…-claude-draft-SUPERSEDED-…` | ja, SUPERSEDED (T265 Z. 14, T266 Z. 4) |
| V15, V16, V17 | `manuscript/PNP-001-V1{5,6,7}-2026-12-02.md` | ja |
| V22 | `manuscript/PNP-001-V22-owner-2026-12-02.pdf` | nur PDF, nicht gelesen |
| V24/V26 | — | nicht lokal. V26 wird in `lean/T273–T275*.lean` und T363 zitiert (Zenodo 24747741). |

Versionsherkunft laut V17 §15 (ZITAT, Z. 2366–2382):
- **V5** fügt Prop 9.11, Cor 9.12 und **Theorem 9.13** hinzu (Z. 2366).
- **V8** fügt §§9.16–9.18 und §11.2.1 hinzu (Z. 2376).
- **V9** fügt §5.1 (unbounded-system argument) sowie „recursive work and input-relative amortization in Section 11.4“ hinzu (Z. 2379). Prop 11.4 und Thm 11.5 stehen in §11.4.
- **V10** fügt Thm 9.18, Cor 9.19, Prop 9.20 und §11.5 hinzu (Z. 2382).
- Die Theorem-Nummern 9.13, 11.4, 11.5 und 11.8 sind in V12–V17 identisch. Fundstellen: V12 Z. 836/1403/1417; V15 Z. 836/1843/1857/1940; V17 Z. 836/2084/2098/2181.

## 1. Aussagentabelle

### 1a. Universal Blow-Up (Original-Preprint und V17 §2)

| Aussage (Wortlaut gekürzt) | Quelle Datei:Zeile | Status im Original | Beweis vorhanden | Lean |
|---|---|---|---|---|
| Main Theorem 5.4: Für jeden Körper F und jede endliche aufspannende Familie B von K_G(F) ist G[K₂] isomorph zu einem Teilgraphen von H_B; für eine Basis aufspannend; H_{B_nat} ≅ G[K₂] | BB4:44–46, 263–267; V17:162–172 | „Main Theorem“; V17: „Established result from the original preprint“ (BEWIESEN, Papierbeweis) | ja, via Thm 4.1 + Lemma 5.2 + Prop 5.3 (BB4:267) | **nein** als Teilgraph-Aussage (BB4:383 „Not formalised are Theorem 4.1, the Hall selection, Theorem 5.4 as a subgraph statement“) |
| Thm 4.1 (Abstract embedding): unter (R), (L), (E) existiert ι: V×{1..d} ↪ J, die Kanten von G[K_d] auf H_B abbildet | BB4:197–200; V17:176–198 | BEDINGT auf (R), (L), (E) (V17:2264 „Established conditional on rank and support-intersection hypotheses“) | ja (Hall) | nein (BB4:383) |
| Lemma 2.2: tw G[K_d] = d(tw G + 1) − 1, pw analog | BB4:121–123 | BEWIESEN (Papier) | ja | Teil: `twLe_blowup` (obere Schranke d = 2), `formal/wstar/Blowup.lean:30`, `WStarLower.lean:41` |
| Cor 6.2: min_B tw(H_B) = 2tw(G)+1, min_B pw(H_B) = 2pw(G)+1, min\|E\| = \|V\|+4\|E\|, ω = 2ω(G), χ = χ₂(G) | BB4:301–310; V17:204–220 | BEWIESEN (Papier) | ja (Thm 6.1 + Lemma 2.2) | tw über F₃: **ja** (`wstar_le_two_tw_add_one`, `tw_le_of_coeff_tw`, `wstar_eq_iff`; BB4:368–381; `formal/wstar/WStarLower.lean:252`). pw: **nein** (BB4:384) |
| Cor 6.3 (Schwellenform) tw(H_B) ≤ 2k+1 ⇔ tw(G) ≤ k | BB4:317–319 | BEWIESEN; „Over F₃ … formalised“ | ja | ja (`wstar_eq_iff`). Kompilierlauf 2026-12-05: alle `formal/**` ohne Fehler und ohne sorry (REG:76) |
| Prop 5.5: direkte q ≥ 4-Verallgemeinerung falsch (Basis e₁−e₂,… ergibt P_{q−1}) | BB4:272–288; V17:200 | WIDERLEGT (Gegenbeispiel behalten) | ja | nein |
| Prop 6.5: overlap-tw liefert keine Resolution-Schranke | BB4:328–337 | BEWIESEN | ja | nein |
| Rekursiver Blow-up G^{(t)} ≅ G[K_{2^t}], \|E\|-, tw-, pw-Formeln | V17:232–252 | „Exact graph identities“ (V17:2266) (BEWIESEN) | ja (Assoziativität) | nein |
| Additive Kernerweiterung K_{G'} ≅ K_G ⊕ T_F^{V'∖V}, Δdim K = 2\|V'∖V\| | V17:254–262 | „Exact under the specified encoding and canonical splitting“ (BEWIESEN) | ja | nein |
| Clique-Blow-up G[K_s] ≠ unabhängiger Blow-up G[K̄_s]; „Blow-up erzeugt Zwillinge, Q gibt G₀ zurück“ | BLK-T226-T272:970ff (T270 §1); T268.4 / T269 §1 | T268.4: WIDERLEGT/zurückgenommen; T270 §1: BEWIESEN (je Objekt) | ja | ja, Instanz s = 2 (LR:98, `C_T270:clique_blowup_not_3col` …) |
| T272 Thm 4.3(iii): (tw(G[K₂])+1)/3 ≤ w_alg ≤ tw(G[K₂])+1 | BLK-T226-T272 (T272 Thm 4.3) | BEWIESEN lt. Bericht (Robertson–Seymour aus Gedächtnis) | ja | nein |

### 1b. Rekursive Kontraktion, Thm 9.13 und Abschnitt 11

| Aussage | Quelle | Status | Beweis | Lean |
|---|---|---|---|---|
| Prop 9.11 (RC-1/RC-2): H_{A∪B}(x,z) = ∨_y H_A ∧ H_B; C_{A∪B} = Σ_y C_A C_B | V17:800–816 | „Exact, under the stated interface conditions“ (V17:2290) (BEWIESEN) | ja, kurz | Analogon `T273.support_contraction` (`lean/T273_Contraction.lean:27`, V26-Fassung) |
| Cor 9.12: Kontraktion in O(L·2^w·poly(N)); bei w = O(log N) polynomiell | V17:818 | BEDINGT (effektiv konstruierte Zerlegung mit Breite w) | ja | nein |
| **Thm 9.13**: F_r auf 4r−1 Variablen; Paritätsraum 2r; minimale globale Linearisierungsdimension **r**; Greedy wählt r Ebenen, Feature-Dimension **2r**; Zählung über **Zweizustandsrekursion** in O(r) Ganzzahl- und O(r²) Bitoperationen | V17:822–869; Rekursion (RC-4) V17:858–864: (A,B)_{i+1} = [[2,2],[1,0]]·(A,B)_i | „Theorem 9.13; proved; finite checks rerun“ (V17:2291) (BEWIESEN) | ja, vollständig. Selbstprüfung: A₁ = 2, B₁ = 1 ⇒ Z₂ = 8, stimmt mit Z. 867 überein | nein |
| Tabelle zu Thm 9.13: n = 999, r = 250, Parität 500, Greedy-Ebenen 250, **Greedy-Feature-Dim 500**, 2 rekursive Zustände, 363 Bit | V17:875–882 | empirische Evidenz (Skript `recursive_hyperedge_test.py`, Brute Force nur r ≤ 5) | — | — ; Skript lokal **nicht gefunden** |
| §9.14: k_enum(F_r, D_RC) = 0 bei k(F_r) = Θ(n) | V17:895–912 | „Separated by Theorem 9.13 and Section 9.14“ (BEWIESEN als Trennung) | ja | nein |
| §13: Rekursive Kontraktion „is not required to decrease the raw global feature dimension“ | V17:2237 (identisch V12:1548, V15:1996, V16:2079) | Diskussion; folgt aus Thm 9.13 (BEWIESEN als Gegenbeispiel zur Notwendigkeit) | via Thm 9.13 | nein |
| **Prop 11.4**: unabhängige Faktoren: 2^{Σd_i} global vs. Σ2^{d_i} lokal; überlappend: memoisierter azyklischer Plan, T_D ≤ T_constr + T_out + Σ_H q_H 2^{d_H} p_H(N) (UB-3) | V17:2084–2094 | „proved under stated evaluation conditions“ (V17:2281) (BEDINGT) | ja (Ladungsargument) | nein |
| **Thm 11.5** (Input-relative amortized termination and work), Wortlaut siehe §2 | V17:2098–2125 | „conditional on local potential inequalities“ (V17:2282) (BEDINGT) | ja, vollständig (Teleskopsumme, V17:2115–2121) | **nein**. Lean-Instanz nur für ein konkretes Verfahren: `lean/T275_RootEvaluation.lean` 275.4 `cost_certificate` (V26 Prop 8.1, Ψ = 0, u₀ = 2^{m+1}−1 exponentiell) |
| Prop 11.6/11.7: deterministischer Plan; UB-4 verifiziert auf Extremal- und Kegelzweig (u_j = L(N)−j, Ψ = 0, B = 0) | V17:2150–2179 | „proved on the indicated branches; fallback remains exponential“ (BEWIESEN auf den Zweigen) | ja | nein |
| **Prop 11.8**: UB-4 auf jedem Lauf ⇔ T_D(N) ≤ poly(N) (für festes totales deterministisches D) | V17:2181–2187; T263.6 (BLK-T226-T272, T263 Z. 105–111) | „proved“ (BEWIESEN) | ja | nein |
| §11.1 Bedingtes Evolutionsraten-Kriterium: W_g ≤ CN^k(R_g+1) ⇒ O(N^{k+1}) | V17:1956–1972 | „Conditional theorem; sufficient rate not established in general“ (BEDINGT) | ja | nein |
| (AA) / H6 automatische polynomielle Erreichung | V17:1986–1990, 2223 | „Author’s asserted conclusion; general uniform derivation not established“ (OFFEN) | nein | nein |
| Bounded-domain attainment (Trie) | V17:2034–2046 | „Established for fixed finite domains“ (BEWIESEN); ⇏ uniform | ja | nein |
| H3 Recursive self-application | V17:2197 | OFFEN (Hypothese, „provided … established“) | nein | nein |
| H4 Algebraic acceleration (starke Form: uniform poly) | V17:2199 | OFFEN („General efficient hyperedge construction and evaluation (H4/H5) — Open“, V17:2287) | nein | nein |
| H5 Exponential compensation (dim Y_S ≤ k log₂N, T_constr ≤ cN^d) | V17:2201–2221 | OFFEN; „sufficient route, not a necessary characterization“ | nein (nur Folgerung T = O(N^{d+k})) | nein |

### 1c. Theorieberichte

| Bericht / Aussage | Quelle (Bericht-Z. laut BLK) | Status lt. Bericht | Beweis | Lean |
|---|---|---|---|---|
| T60 Thm §1: Gate-Ideal-Sättigung über F₂: t^{2s} − P_C = Σ_j H_j t^{2(j−1)} Π_{i>j}(t²−H_i) ∈ J_C; **J_C:t^∞ = J_C:t^{2s}** = Ann_R(P_C) | BLK-T046-T090:309 (T60 Z. 11–17) | [P] BEWIESEN lt. Bericht + Maschinencheck (3 Gatter) | ja (Bericht) | nein (keine T60-Zeile in LEAN-RESULT) |
| T60 §2: F₃/allg. p: J_C:t^∞ = J_C:t^D, D ≤ (p−1)Σd_j | BLK-T046-T090:310 (Z. 19–22) | [P] | ja | nein |
| T60 §3(b): E:t^∞ = E:t^{2s} (Exponent überlebt Elimination) | BLK-T046-T090:311 (Z. 24–30) | [P] | ja | nein |
| T199 §1 Kontraktion (Spaltenkontraktion): v_j = ±v_i ⇒ {z_i v_i + z_j v_j} = span(v_i), rekursiver Quotient | BLK-T181-T225:333 (T199 Z. 20) | BEWIESEN (Lauf mit 1500 Instanzen nur Evidenz) | ja | nein (nur §1 Fano/Gegenbeispiel/Exact-One mod 3: LEAN_OK, LR:22–24) |
| T199 R3: Kontraktion inert auf twin-freien Matrizen (3COL-Kodierung nie aktiv) | BLK-T181-T225:335 (Z. 26–31, 51–67) | BEWIESEN (Codex CONFIRMED) | ja | nein |
| T212 §1: quadratisches Überdeckungszertifikat Σ_{x∈A}(1−Σc_i f_i)², Wert 0 ⇒ UNSAT; Residuum 0 ⇔ 1_A ∈ span{f_i} | BLK-T181-T225:521 (T212 Z. 9–12) | BEWIESEN | ja | Fano-Instanz LEAN_OK (LR:35) |
| T212 Verdikt: Vollständigkeit/poly-Größe für alle UNSAT | BLK-T181-T225:528 (Z. 50) | OFFEN; Läufe „NOT REPRODUCED“ (REG:72) | — | — |
| T227 §1 Z.2: **K ≤ Σ d_i** Erweiterungsschritte, unabhängig von \|V(Ω)\| und T | BLK-T226-T272:36 (T227 Z. 12) | BEWIESEN | ja, kurz | nein; Mechanismus T227 §2 Z.1 teils LEAN_OK (LR:45) |
| T227 §1 Z.5: Kosten (2+Σd_i)·O(L^c) **unter P = NP** | BLK-T226-T272:39 | BEDINGT (P = NP) | ja | nein |
| T230 §1 Z.2/Z.3: K ≤ d + ⌊d·log₂(√d·H)⌋; boolesch **K = O(d log d)** | BLK-T226-T272:101–102 (T230 Z. 12–13) | BEWIESEN | ja (Hadamard-Abschätzung) | nein; Mod-4-Fall und Kette LEAN_OK (LR:49–50) |
| T230 §1 Z.10: Kosten unter P = NP | BLK-T226-T272:109 | BEDINGT (P = NP) | ja | nein |
| T262 Thm 262.1: Korrektheit per struktureller Induktion über Operatoren B, J, P, Q, X, M | BLK-T226-T272:806–807 (T262 Z. 19–47) | BEWIESEN | ja | nein |
| T262 Thm 262.4: T(F) ≤ T_construct(𝒟) + poly(N)·Σ_H q̂_H, q̂_H ≤ 2^{min(\|S_H\|,d_H)} | BLK-T226-T272:808 (Z. 64–70) | BEWIESEN | ja | nein |
| T262 Prop 262.5: für explizite Relationen gilt polynomiell ⇔ uniforme Konstruktion mit max q̂_H ≤ poly | BLK-T226-T272:809 (Z. 72–78) | BEWIESEN | ja | nein |
| T262 §4: max q̂_H ≤ poly für alle F; symbolische Klasse 𝒞 | BLK-T226-T272:810–811 | OFFEN (äquivalent zum Ziel) | — | — |
| T263.6: UB-4 ⇔ Polynomzeit | BLK-T226-T272:833 | BEWIESEN | ja | nein |
| T263 §2/§4: V12-Operatoren decken Δ ≥ 1 nicht ab | BLK-T226-T272:828, 835 | BEWIESEN (Befund); Folgerung OFFEN | ja | nein |
| T264.3: RGB-Form von UB-4, q̂_H ≤ K(\|S_H\|) = (3^{\|S_H\|}+3)/6 | BLK-T226-T272:850 | BEWIESEN | ja | Thm 264.1 LEAN_OK (LR:95) |
| T265.1: Dominationszweig K(\|D\|)·poly(N) | BLK-T226-T272:874 | BEWIESEN + Skript | ja | Prop 9.23 LEAN_OK (LR:96) |
| T266.1: exakte poly-TTs für alle Instanzen ⇒ FP = #P | BLK-T226-T272:893 | BEWIESEN (bedingt auf zitierte #P-Vollständigkeit) | ja | MI-1 LEAN_OK (LR:97) |
| T267 Thm 267.4: Expander-Trennung (exponentielle Signaturen, lineare Entscheidung) | BLK-T226-T272 (T267) | BEWIESEN (Referee VALID, Konstante korrigiert) | ja | nein |
| T268 Thm 268.1/268.3: exakte Kompositionsgesetze; Erhaltung (EVAL) ⇔ CSP({0x16}) ∈ P | BLK-T226-T272 (T268) | BEWIESEN | ja | nein |
| T268.4 Blow-up = Zwillinge | ebd. | WIDERLEGT (T270 §1) | — | — |
| T269.1/269.3/269.4: XOR-Defekt-Identität, Bonferroni, derandomisierter Zeuge | BLK-T226-T272 (T269) | BEWIESEN + Skript | ja | nein |
| T270.2–270.4, 270.6: Effektiver-Träger-Gesetz, angepasste Basis, boolesche Starrheit | BLK-T226-T272 (T270) | BEWIESEN | ja | 270.4 und Bsp. 270.1 LEAN_OK (LR:99–100) |
| T271.1–271.6: Prozedur R, primal–dual d_P+d_D = k, Blockfaktorisierung, Kodim-2-Klasse | BLK-T226-T272 (T271) | BEWIESEN (+ Erratum Kodimension ≤ 2) | ja | nein |
| T272 Thm 2.2/2.3: Fibonacci-Verzweigung O*(φ^ρ); kombiniert O*(1.2720^n) | BLK-T226-T272 (T272) | BEWIESEN + Skript | ja | Cor 3.1 teils LEAN_OK (LR:102) |

### 1d. Graphoperationen und „Graphgesetze“

| Aussage | Quelle | Status | Beweis | Lean |
|---|---|---|---|---|
| Expansion, Kontraktion, Umordnen, Neuverbinden und Wiederverwendung sind Speicheroperationen der Simulation (RAM-Simulation in O(W)) und ändern die Zeitschranke nicht | `theory/T187-…-2026-11-30.md`:23 | BEWIESEN (elementar; EGC-001 selbst CLAIMED) | ja | nein |
| (B) Randrelationserhaltende Substitution R_X = R_Y ist eine **Kongruenz** | T187:28; BLK-T181-T225 T187 §2(B) | BEWIESEN (+ Skript exakt) | ja | nein |
| (S) Erfüllbarkeitserhaltende Substitution ist **keine** Kongruenz (Diamant K4−e) | T187:29–31 | WIDERLEGT (die Kongruenzbehauptung) | Gegenbeispiel | **ja**: LEAN_OK `C_T187:diamond_*` (LR, Zeile 10) |
| „Reconnection preserves semantics only when it is a (B)-substitution“ | T187:35 | BEWIESEN (als Folgerung aus (B)/(S)) | ja | nein |
| Wachstum, Umordnen oder Neuverbinden nach dem Entscheidungszeitpunkt sind harmlos, wenn es (B)-Substitutionen sind | `theory/T188-…`:57 | lt. T187 §2 | Verweis | nein |
| Kosten expliziter Eskalationszyklen (expansion → validation → compilation → contraction → reorganisation → reuse): Θ(W+S_graph) | T187:68 | BEWIESEN, korrigiert zu O((W+S_graph)·polylog) (T189 §6.3) | ja | nein |
| Thm 11.5 erlaubt als Übergänge: Hypergraph wachsen lassen, neue Hyperkanten beliebiger Arität, verifizierte Operatoren anwenden, neue Operatoren erzeugen, Fehlschläge | V17:2098 | Bestandteil von Thm 11.5 (BEDINGT) | ja | nein |

## 2. Hypothesen von Theorem 11.5 (V17:2098–2125, wörtlich zerlegt)

| Nr | Hypothese | Zeile |
|---|---|---|
| (U) | eine **uniforme deterministische** Implementierung | 2098 |
| (I) | Anfangszustand s₀(F) in **Polynomialzeit** konstruiert | 2098 |
| (T) | an jedem nichtterminalen Zustand ein effektiver Übergang s_i → s_{i+1} mit Arbeit **w_i ≥ 1**, der die **Entscheidungssemantik erhält**. Alle Arbeit wird gezählt (Wachstum, neue Hyperkanten, neue Operatoren, Fehlschläge). | 2098 |
| (P) | Fortschrittszähler **u_i ∈ {0,…,p(N)}**, p ein festes Polynom, **u_{i+1} ≤ u_i** | 2100 |
| (Ψ) | Potential **Ψ_i ≥ 0** auf erreichbaren Zuständen, **Ψ₀ ≤ B(N)** | 2100–2103 |
| (UB-4) | **w_i + Ψ_{i+1} − Ψ_i ≤ Q(N)(u_i − u_{i+1})** mit festen Polynomen B, Q | 2104–2105 |
| (Tot) | **jeder nichtterminale Zustand hat einen nächsten Übergang** (Totalität) | 2108 |
| (Out) | ein terminaler Zustand liefert das **exakte Entscheidungsbit** mit polynomieller Ausgabearbeit | 2108 |
| Schluss | Terminierung und T_D(F) ≤ T_init + B(N) + Q(N)·p(N) + T_output (UB-5) | 2110–2112 |

Präzisierungen aus dem Text (ZITAT):
- **Fortschrittsmaß:** u ist ein beliebiger polynomiell beschränkter, monotoner Zähler. Vorgeschlagen ist u₀ = n unaufgelöste Originalvariablen, aber „its validity and the potential inequalities must be derived for the implemented constructors, rather than imposed as a search horizon“ (V17:2125).
- **Amortisierung:** „A transition that does not decrease u must pay its work by a decrease in potential. An increase in potential must be paid for by a corresponding progress decrease.“ (V17:2125)
- **Kosten:** Alle Arbeit zählt, auch erfolglose Versuche, Konstruktion, Adaption und terminale Auswertung (V17:2098, 2125, 2140).
- **Der Name im Original** lautet „Input-relative amortized termination and work“. Der Owner-Titel „amortisierte evolutionäre Fortschrittsordnung“ ist **nicht gefunden**.
- **Rolle von Prop 11.8 (V17:2181–2187, BEWIESEN):** Die Existenz von (p, B, Q, u, Ψ) mit UB-4 ist für ein festes totales D *äquivalent* zu Polynomzeit. Thm 11.5 ist damit ein **Zertifikatsformat, keine Quelle von Polynomialität**. Der Text sagt außerdem: „Extending (UB-4) to step 4 of Proposition 11.6 is the same problem as deciding the inputs that reach step 4 in polynomial time.“ (V17:2187)

### 2.1 Kann ein neuer Operator als Instanz eingesetzt werden? (nur aus den Texten)

Ein Operator ist in Thm 11.5 ein Übergang. Damit er als Instanz zählt, muss er im Text (T) erfüllen, also uniform, deterministisch und semantikerhaltend sein, mit gezählter Arbeit. Im Gesamtverfahren müssen außerdem (P)+(Ψ)+(UB-4) gelten, und **(Tot)** muss am jeweiligen Zustand gelten. Die Texte selbst ordnen die T363-Operatoren so ein:

| Operator | (T) Semantikerhaltung / Determinismus | Fortschritt (P) | Kosten je Schritt | was fehlt laut Text |
|---|---|---|---|---|
| H-21 (bounded-rank linearization) T363 §21.6, Z. 623ff | BEWIESEN, Lean `lean/T363_H21.lean` (`H21.h21`, `H21.h21_gf`) | kein Zähler-Abstieg pro Schritt. Es ist ein **Blatt**-Entscheider: 2^{g(k)} affine Systeme, g(k) = 2ks² | 2^{g(k)}·poly, „polynomial only for bounded k, and does not by itself give MI-21“ (T363:591) | Voraussetzung „all of V rank ≤ 2k“. Erfüllt (Out) nur auf dieser Klasse. |
| Dreiwert-Translationsretraktion `retract3` T363 §23.14, Z. 828 | Soundness BEWIESEN (Lean `retract3`, `sat_iff_commit`), equisatisfiable | ν* − 1 je Commit, wenn j0 in einem Optimum liegt (`pair_drop`) | 2·cost(Cl) + O(m·d²) je Versuch (T363 §23.14 Kostenschranke) | Annahme (A) „in jedem Knoten existiert ein Paar j0 … für die (C1)+(C2) lösbar sind“ (§23.15, BEDINGT). WIDERLEGT als universelle Aussage durch §23.16 (Lean `cex_no_retract3`). Das ist genau (Tot). |
| AND-Definition-Elimination (E) T363 §23.18, Z. 946 | BEWIESEN (`elim_and`), lösungsbijektiv. Grad ≤ 2 unter (D) | n' = n − 1. ν*-Abstieg **nicht** gezeigt („follows from (E) only if ν* also drops“) | nicht angegeben | „existence and efficient discoverability of an AND-definition in every residual system“: OFFEN |
| Polare Kontraktion T363 §23.19, Z. 962 | BEWIESEN (`contract`, `contract_witness`; #Sol = #Sol') | n' = n−1, h' ≤ h−1 (`phase_drop`). Rang/ν* nicht gezeigt, kann steigen | Suche über d = e_i: n Gauß-Systeme, polynomiell und vollständig; über alle d OFFEN | globale Existenz auf hull-closed Residuen mit ν* = ω(log n): OFFEN (T363:1034) |
| Portfolio-Satz T363 §23.17, Z. 920–944 | (i) SAT-Erhaltung + Zeugenrückführung, (ii) Maß μ ≤ poly sinkt strikt | μ | μ·k·poly | „Voraussetzung ist **Coverage**: An jedem erreichbaren Nicht-Blatt greift mindestens ein Operator.“ Nachtrag: Spezialfall von V17 Thm 11.5 mit Ψ = 0, u = μ |
| Lexikographisches Potential Φ = (ν*, h, n) T363 §23.20(5), Z. 1105 | Monotonie BEWIESEN für zertifizierte affine Restriktion und AND-Elimination | Φ sinkt lexikographisch, ≤ n+m Schritte ohne Verzweigung | — | MI-21′ und Coverage: OFFEN |

**Hypothese, die ein neuer Operator erfüllen muss (aus dem Text):** Semantikerhaltung und Fortschritt sind für die genannten Einzeloperatoren bewiesen. Offen ist bei allen die Hypothese **(Tot) zusammen mit (P)**: An *jedem* nichtterminalen erreichbaren Zustand muss ein Übergang existieren, der den polynomiell beschränkten Zähler senkt oder durch Potential bezahlt ist, und er muss polynomiell findbar sein. In der Sprache von T363 heißt das **Coverage** (§23.17) bzw. **MI-21 / MI-21′** (§21.5, §23.20(5)). Lexikographische Potentiale wie Φ = (ν*, h, n) müssen dafür auf einen Zähler u ∈ {0..p(N)} abgebildet werden. Das gelingt, weil n+m Schritte genügen (T363:1108). Prop 11.8 verbietet außerdem, das Problem dadurch zu „lösen“, dass Verzweigung als exponentielles u₀ gezählt wird. T275 275.5 zeigt genau das für reine Elimination: u₀ = 2^{m+1}−1.

## 3. Exakt fehlende Implikationen laut Texten (Wortlaut / ZITAT)

1. **Thm 11.5 für die vorhandenen Operatoren:** „The remaining question is whether the existing Exact-One/XOR, matching, occupancy and recursive contraction operators, including evolved compositions of them, supply an effective uniform strategy satisfying (UB-3) with polynomial total cost or (UB-4) with a polynomial initial potential. … it does not assert that such an inequality has been established for all inputs.“ (V17:2127) — OFFEN
2. **Schritt 4 (Fallback):** „It does not verify a polynomial (UB-4) bound for step 4.“ (V17:2179); „Extending (UB-4) to step 4 … is the same problem as deciding the inputs that reach step 4 in polynomial time.“ (V17:2187) — OFFEN, äquivalent zum Ziel
3. **(AA)/H6:** „H6 is an open sufficient proof route, not a consequence of the finite byte algebra.“ (V17:2223) — OFFEN
4. **H5 / Rekursive Schnittstellen:** „No such general construction is proved here. H5 and H6 remain open, and the rate criterion of Section 11.1 is conditional on a bound that must be established separately.“ (V17:2241) — OFFEN
5. **Evolutionsrate:** „The theorem isolates the exact constructive obligation. It is not a proof that the required rate exists.“ (V17:1972) — OFFEN
6. **Explizite Relationen (T262 §4):** „max_H q̂_H ≤ poly(N) für alle F“ nicht abgeleitet. Symbolische Klasse 𝒞 mit Abschluss unter J, P, Q, X, M und polynomiellem Leerheitstest ist äquivalent zu Positive 1-in-3 ∈ P (BLK-T226-T272:810–811). — OFFEN (äquivalent zum Ziel)
7. **Δ ≥ 1 nicht abgedeckt:** uniforme Transformation für Eingaben mit Δ ≥ 1 außerhalb von Kegel/Matching (T263 §4, Z. 128–131). — OFFEN
8. **RGB-Form:** uniforme Wahl eines Kompositionsbaums mit max q̂_H ≤ poly auf jedem Graphen, die auch auf beschränkt-Grad-Expandern gelten muss (T264 §6, Z. 133–136). — OFFEN
9. **(EVAL), (PD), (CANCEL):** V17:2343–2346 — OFFEN. (EVAL) „equivalent to CSP({0x16}) ∈ P“.
10. **Coverage (Existenz eines Fortschrittsschritts in jedem Zustand):** „Das Verfahren erreicht genau dann Polynomialzeit, wenn das Portfolio Coverage hat. Die gesamte offene Frage ist Coverage.“ (T363 §23.17, Z. 937). Ebenso „What remains open: Coverage. Every such residual must admit at least one of the operators.“ (T363:1114). Gegenbeispiel zur Coverage der Translationsoperatoren: T363 §23.16 (WIDERLEGT (A), Lean `cex_no_retract3`, `cex_no_retract1`). — OFFEN
11. **MI-21:** „For every hull-closed (S, Q|_S) whose polar space V contains an element of rank ≥ 4, there is a polynomially findable, equisatisfiable affine restriction … that strictly lowers a well-founded rank measure of V.“ (T363:587) — OFFEN; „Whether the proofs compose into the general construction is exactly MI-21“ (T363:621)
12. **T363 §16:** Die fehlende Implikation ist Hüll-Exaktheit, „It is SAT itself, in inference form“ (T363:412). — Reformulierung, BEWIESEN als Äquivalenz
13. **Universal-Blow-Up-Formalisierung:** Thm 4.1, Hall-Auswahl, Thm 5.4 als Teilgraph-Aussage, beliebige Körper, pw-Identität, Prop 5.5, Prop 6.5 sind nicht formalisiert (BB4:383–384).
14. **Blow-up ⇏ Berechnungsobstruktion:** „This illustrates the difference between a structural invariant and a universal computational obstruction“ (V17:230, K_{r,r}). Ebenso: „no complexity separation“ (BB4:431). Das ist ausdrücklich keine Untergrenze.

## 4. Wo die Texte Zwischenwachstum („Erweitern“) erlauben, mit Kostenschranke

| Stelle | erlaubtes Wachstum | Kostenschranke im Text |
|---|---|---|
| V17 Thm 11.5 (2098, 2125) | Hypergraph wächst, neue Hyperkanten beliebiger Arität, neue Operatoren, Fehlversuche | jede Erhöhung von Ψ muss durch Abstieg von u bezahlt werden (UB-4). Gesamt ≤ B(N)+Q(N)p(N)+T_init+T_out |
| V17 §11.1 (1931–1972) | „The materialized computational graph and its symbolic feature space may grow at the same time“ | W_g ≤ CN^k(R_g+1); auch erfolglose Generationen kosten |
| V17 §11.2 (1976ff) | „The graph may grow exponentially, generate new hyperedges of arbitrary finite arity“ | tatsächliche Berechnung ≤ CN^k je entferntem Koordinatenschritt (bedingter Satz, V17:2024) |
| V17 §2.5 (254–262) | additive Kernerweiterung bei Grapherweiterung G ⊆ G' | Δdim K = 2\|V'∖V\| (exakt) |
| V17 Cor 9.12 (818) | Zwischentabellen bis Breite w | O(L·2^w·poly(N)), Zählwerte ≤ n+1 Bit |
| V17 Prop 11.4 (2084–2094) | unbeschränktes Hyperkanten-Universum | Σ_H q_H·2^{d_H}·p_H(N) (UB-3); q_H = tatsächlich ausgewertete Kontexte |
| T262 Lemma 262.2/262.3 | Join J: Zwischenrelation R₁⋈R₂ | cost(J) ≤ (\|R₁\|+\|R₂\|+\|R₁⋈R₂\|)·poly(N), q_H ≤ 2^{min(\|S_H\|,d_H)} |
| T227 §1 Z.2 / T230 §1 Z.2–3 (Anti-Join-Erweiterung, D_U-Kontext) | Erweiterungsschritte der Invariante | K ≤ Σ d_i bzw. K ≤ d + ⌊d·log₂(√d·H)⌋, boolesch O(d log d). Kosten je Schritt nur **unter P = NP** polynomiell (BEDINGT) |
| T187 §1, §4 (D_U-Kontext) | Expansion/Kontraktion/Umordnen/Neuverbinden | O((W+S_graph)·polylog). Ändert die Zeitschranke nicht. |
| T363 §23.19(D) | polare Kontraktion: n' = n−1, h' ≤ h−1, Ränge in V' können steigen | Suche n Gauß-Systeme (d = e_i) |

## 5. Nicht gefunden (mit Suchlog)

| Owner-Angabe | Ergebnis |
|---|---|
| „V6 Satz/Theorem 9.13“ | **Abweichung:** Laut V17:2366 wurde Thm 9.13 in **Version 5** eingeführt. Eine V6-Datei ist nicht vorhanden. |
| „999 Variablen, Feature-Dimension 500“ | gefunden (V17:880). **Präzisierung:** 500 ist die *Greedy*-Feature-Dimension (= 2r = Paritätsdimension). Die *minimale* globale Linearisierungsdimension ist r = 250 (V17:836). |
| „2 rekursive Zustände, Rekursion [[2,2],[1,0]]“ | gefunden (V17:858–864, 880) |
| „Theorem 11.5 (amortisierte evolutionäre Fortschrittsordnung), V17 Z. ~2098“ | Zeile stimmt (V17:2098). **Titel nicht gefunden.** Originaltitel: „Input-relative amortized termination and work“. Eingeführt in V9 (V17:2379). |
| „V9-Aussage ‚rekursive Auswertung muss globale Feature-Dimension nicht reduzieren‘“ | Sinngemäß gefunden in V17:2237 („not required to decrease the raw global feature dimension“) und wortgleich in V12–V16 §13. Eine V9-Datei fehlt, deshalb ist die Herkunft aus V9 **nicht verifizierbar**. |
| „Vier Graphoperationen Umsortieren, Neuverknüpfen, Erweitern, Kontrahieren“ als definierter Satz mit „Graphgesetzen“ | **Als Vierergruppe nicht gefunden** in V10–V17, BB4 und `/root/contracts`. Nächste Fundstellen: T187:23 (fünf Operationen „Expansion, contraction, reordering, reconnection and reuse“), T187 §2 (Gesetze (B)/(S)/(A), Reconnection nur als (B)-Substitution), T188:57, T187:68 (Eskalationszyklus). Diese Stellen gehören zum D_U-/Oracle-Elimination-Kontext, nicht zum Exact-One-Manuskript. „The four operations“ in V17:1326 meint Interpolation/Transfer/TT, nicht diese vier. |
| „Universal Blow-Up Theorem min tw/pw = 2tw(G)+1 bzw. 2pw(G)+1“ | gefunden (BB4:301–310, V17:213–214). pw ist **nicht** formalisiert (BB4:384). |
| Lean-Formalisierung von Thm 11.5 / Thm 9.13 / Prop 11.4 | **nicht gefunden.** Nur die Instanz `T275.cost_certificate` (V26 Prop 8.1, exponentielles u₀). T273–T275 haben keinen Theoriebericht unter `theory/`. |
| Skript `recursive_hyperedge_test.py` (Thm-9.13-Tabelle) | lokal **nicht gefunden** (`ls checks`, `pnp001/` nicht vorhanden). |
| T60/T227/T230/T262–T272 in LEAN-RESULT | T60, T262, T263, T267–T269, T271: keine Lean-Einträge. Teil-Einträge siehe Tabelle 1c. |

Suchlog (2026-12-05, alle read-only):
- `ls manuscript/`; `rg -l -i "Every Basis Sees|Evolutionary Universal|Universal Blow-Up" . /root/contracts`
- `find / -xdev -iname "*PNP*V[4-9]*"` → nur `PNP-001-PAPER-BASIS-BLOWUP-v4.0.md` (+ Kopien in `/var/lib/pnp001-graph-sync`, Scratchpad)
- `git log --all --name-only | grep manuscript/.*V[0-9]` → keine Treffer
- `rg -n "^#" V17`; `rg -n "\*\*(Theorem|Proposition|…)" V17`; `sed -n` für Z. 147–270, 796–913, 1886–2245, 2257–2400
- `rg -n "\bH[3456]\b" manuscript/PNP-001-V1*.md`
- `rg -l -i "umsortier|neuverknüpf|Graphgesetz|graph law" . /root/contracts` → nur Fremdtreffer (TE-UI-Verträge, Literatur-Lean)
- `rg -n -i "reorder.{0,80}(relink|rewir|reconnect)" -g '*.md'` → T187:23, T188:57
- REG/BLK/LR: `rg -n "^## T(60|199|212|227|230|26[2-9]|27[0-2])"`, Bereiche `sed -n`
- `rg -n "21\.6|MI-21|Coverage" T363`; `sed -n` 584–640, 828–1125
- `rg -l "UB-4|Psi|Ψ" lean formal`; Kopf von `lean/T27[3-5]*.lean`; `formal/wstar/*.lean` Theorem-Namen

Konfidenz der Rekonstruktion: Für Fundstellen mit Zeilenangabe ist die Konfidenz hoch (0.9), weil jede direkt gelesen wurde. Für die BLK-basierten Zeilen der T-Berichte liegt sie bei 0.8. Diese Einträge übernehmen die Konsolidierung, die Originalberichte außer T187, T262 Kopf, T263 §3 und T363 wurden nicht erneut gelesen. Residuum: V5–V9 fehlen, sodass Versionszuordnungen nur aus den V17-Versionsnotizen stammen.
