# Structural Complexity Is Not Computational Necessity — Register (INTERN)

Stand 2026-12-05. Entwurf für den Abschnitt des Abschlussmanuskripts.

- Jede Zeile: ursprüngliche Notwendigkeitsbehauptung | Gegenkonstruktion | Gesetz | Landau | Status | Quelle.
- Zeilen 1–9: Owner-Liste. Zeilen 10–17: T363 §22 (Z. 595 ff.).
- Jede Zeile wurde an der lokalen Primärquelle geprüft. Wo das nicht ging, steht es ausdrücklich da.

**Logische Reichweite.**
- Eine widerlegte Notwendigkeit zeigt nur, dass der Schluss „Struktur X ⇒ Aufwand Y“ unzulässig ist.
- Sie liefert keine Hinlänglichkeit.
- Das offene Glied der Beweiskette (BRL, siehe `FINAL-PROOF-CHAIN-STATUS-2026-12-05.md`) wird durch dieses Register nicht geschlossen.

| # | Behauptete Notwendigkeit | Gegenkonstruktion | Gesetz / Landau | Status | Quelle (geprüft) |
|---|---|---|---|---|---|
| 1 | Unvermeidbare Graphüberlappung erzwingt hohen Aufwand | Universal Blow-Up beweist die Überlappung (∀B: GK₂ ↪ H_B). Dass sie nicht verarbeitet werden muss, zeigt erst die Familie aus Thm 9.13 (Zeile 3). | – | Blow-Up BEWIESEN (Papier), Lean nur tw über F₃. **Gegenzeuge nur familienweise**, keine allgemeine Aussage | BB4:263–267, V17:162–172; `formal/wstar/` |
| 2 | Exponentielle Schnittstellen erzwingen exponentielle Entscheidung | V26 Satz 4.1, bipartite 4-reguläre Expander (Existenz: Marcus–Spielman–Srivastava 2015, EXTERN). Gilt nur für diese Familie | \|R_S\| ≥ ¼·2^{ηn/(15(1+η))}, T_witness = O(n) | BEWIESEN (Papier) laut Owner-Prüfung von V26 §4.2; **am 2026-12-05 vom PI gegen die Textkopie `scratchpad/v26.txt` (sha256 d7b845fe…, Z. 410–420) nachgelesen**: Wortlaut stimmt, Schranke ¼·2^{η\|V\|/(15(1+η))}; kein Lean | V26 §4.2 (Owner) |
| 3 | Exponentielle Feature-Räume müssen enumeriert werden | Thm 9.13, Familie F_r: minimale linearisierende Feature-Dimension genau r, Greedy 2r. Exponentiell ist nur die Enumeration (2^r bzw. 2^{2r}), die strukturelle Größe S = r selbst ist linear. Zweizustands-Rekurrenz | vollständige Zeugenzahl in O(r) Ganzzahl- und **O(r²) Bitoperationen** | BEWIESEN (Papier), kein Lean. **Korrekturen:** eingeführt in V5 (nicht V6); vorher stand hier fälschlich „O(n) Bitoperationen“ | V17:836 (geprüft), 2366 |
| 4 | Exponentiell viele Summanden einzeln auswerten | T270 (Effective-Support-Gesetz, exakte Auslöschung); Phasenquotient 2^m → 2^h → \|Q/Q₀\| | exakt, ohne Approximation | Phasenquotient BEWIESEN (Lean `T363Q.sub_char`, `coset_sum`). T270: Status laut Bericht, Prüfskript in Python (Altbestand) | T270 Z. 1–12; T363 §21.2 |
| 5 | Große globale Nullität verhindert effiziente Entscheidung | Occupancy-Quotienten (Prop 9.16, exakte Kompression gleicher Inzidenzspalten) | exakte Reduktion | BEWIESEN (Papier). **Einschränkung:** In der Rang-Kodierung gibt es keine Zwillinge; die Kompression ist dort leerlaufend (T264 Prop 264.6) | V16 §9.17 Z. 987–989; T264:121 |
| 6 | Hoher Polarrang muss vor effizienter Entscheidung sinken | AND-Elimination: k bleibt 2, während n 5→4 und h 4→2 sinken | k−1 ≤ k' ≤ k; Runde O(m²·N^c) | BEWIESEN, Lean `T363AR.rank_law`, `cex_pivot`, `cex_killed`, `cex_count`. ν\*-Form BEDINGT (Lovász) | T363 §23.20 (2)(3) |
| 7 | Nur affine Transformationen erlauben kontrollierte Elimination | Polare Kontraktion: graderhaltend genau unter B_s∧c = 0 | Suche O(m²)·poly, vollständig über alle Richtungen (hull-closed) | BEWIESEN, Lean `T363P.*`, `T363AR.search_complete` | T363 §23.19–23.20 |
| 8 | Exakte Elimination braucht eine funktional bestimmte Variable | Existenzielle Elimination nach Davis–Putnam (Eén–Biere 2005, EXTERN): ∃p (p·x_i = 0 ∧ (1+p)·y_j = 0) ⇔ ∀i,j x_i·y_j = 0. Bei x = y = 0 sind beide p zulässig | Grad bleibt ≤ 2, die Constraint-Zahl wächst auf \|I\|·\|J\| | BEWIESEN, Lean `REG8.exists_elim`, `instance2` (`lean/T363_ExistElim.lean`, rc=0). **Grenze:** Die Projektion bleibt erhalten, die **Lösungszahl nicht**. Für SAT reicht das, für exaktes Zählen nicht | Owner 2026-12-05 |
| 9 | Strukturelles Wachstum bedeutet rechnerisches Wachstum | (a) T134 P1: D_{k+1} = D_k ⊗ d₂, Rang 2^k nach k Operationen. P4: ein Eintrag von L_k (Rang 2^k−1) kostet ein AND aus k Bits. (b) V26 Thm 6.2: die Gleichungsliste wird durch eine Basis des Phasenraums ersetzt, h ≤ 1+ρ+C(ρ,2), die Nullstellenmenge bleibt gleich. (c) Thm 11.5 bezahlt Zwischenwachstum über UB-4 | (a) k Operationen bei Rang 2^k; (b) h = O(ρ²) | (a) BEWIESEN laut T134; `lower_bound_not_slowdown` BEREITS_FORMAL (formal/cutrank/CutRank.lean); `Dm_rank` im Lean-Baum nicht gefunden. (b) laut Owner (V26 nicht lokal); die Gleichheit der Nullstellenmengen ist trivial (gleiche Spanne). (c) BEDINGT | T134:40–44 (geprüft); V26 Thm 6.2 (Owner); V17:2098–2125 |
| 10 | Exponentielle Tensor-/Darstellungsgröße ⇒ Härte | linearer Phasenquotient | 2^m → 2^h → \|Q/Q₀\| | BEWIESEN (Lean T363Q) | T363 §22 Z. 604 |
| 11 | Breite oder Phasenparameter sind notwendig | exaktes Zählen in der Extremalklasse ohne Breite | – | laut T272 §8, V22 Thm 4.1 (PDF, nicht gelesen) | T363 §22 Z. 605 |
| 12 | Einwertiger projizierter Wert nötig für Soundness | mengenwertige Zeugen, Fallsplit | – | laut T189 (2) | T363 §22 |
| 13 | Überlebende nach einer Auslöschungsrunde vorzeichenfrei (seq 91) | iterierte Auslöschung = Cl | – | laut T65 | T363 §22 |
| 14 | Nicht-Port ⇒ superpolynomiell (seq 947) | 2-SAT ohne Port-Struktur | linear | klassisch | T363 §22 |
| 15 | Eine einzelne zertifizierte Richtung ist nötig | Fallsplit mit zweiglokalen Richtungen | – | BEWIESEN (`T363R.split_commit`) | T363 §20.2/20.4 |
| 16 | Hull-Closure muss unter Elimination erhalten bleiben | Gegenbeispiel {p(1+u), (p+v)u, (p+u+1)v}: Kontraktion erzeugt die neue affine Gleichung v = 0 | – | BEWIESEN (Lean `T363HC.*`). **Kein Hindernis:** Es eröffnet die nächste Cl-Runde | T363 §23.21 |
| 17 | Bei Retraktion muss jeder Knoten einen retract3-Commit besitzen (Annahme A) | – | – | **Umgekehrt: A ist WIDERLEGT** (`cex_no_retract3`). Diese Notwendigkeit gilt tatsächlich für retract3 allein | T363 §23.16 |
| 18 | Exponentieller Cut-Rang erzwingt Variablenbelegungen / verhindert exaktes Zählen (Proofbook 35, 52) | F_m = ∧(x_i∨y_i): Cut-Matrix [[0,1],[1,1]]^{⊗m} hat Rang 2^m, keine Klauselmenge erzwingt eine Belegung, #F_m = 3^m | #F in O(m²) Bitoperationen (m Multiplikationen mit 3 auf O(m)-Bit-Zahlen) | WIDERLEGT als Notwendigkeit; Lean `C_T065.B35_cut_rank_four`, `B35_no_clause_set_forces` (für m=2); allgemeines m auf Papier (Kronecker-Rang) | T65:29, 32 (geprüft) |
| 19 | Vollständige Linearisierung ist nötig (T48) | q_s = ⊕x_i y_i: Polarrang 2s. Jede Überdeckung durch affine Räume, auf denen q affin ist, braucht ≥ 2^s Räume (isotrope Räume haben Dimension ≤ s; Herleitung Claude, nicht in T48 gefunden). Trotzdem #\{q_s = 0\} = 2^{2s−1} + 2^{s−1} (Dickson) | Auswertung poly(s); Linearisierung 2^{Ω(s)} | Zählformel: Dickson (T48:64, EXTERN klassisch). **Nur für eine einzelne Gleichung**, keine Übertragung auf Systeme | T48:64 (geprüft) |
| 20 | Graphwachstum zerstört die Entscheidungssemantik (T189 Graphgesetze) | Erweiterungsgesetz: X erhält R_G\|_O für jeden Zustand ⇔ π_I(X) ist total (notwendig und hinreichend). Neuverknüpfen: Gleichheit der Schnittstellenrelationen. Kontrahieren: exakte Projektion/Substitution | – | BEWIESEN (Papier, T189:63); Lean nur Tabellenteile (`C_T189.*_tab`). **Vierergruppe:** In T189 sind die Gesetze einzeln belegt, eine benannte Vierergruppe wurde nicht gefunden (vgl. RECON) | T189:63, 126 (geprüft) |

| 21 | Hohe Überlappungsbreite erzwingt große Widerlegungen | BB4 Prop 6.5: minimale Überlappungs-tw 2n−1, trotzdem eine Resolution-Widerlegung konstanter Größe | O(1) Widerlegungsgröße | BEWIESEN (Papier), nicht formalisiert | BB4:328–336 (laut FAILED-SEPARATION-Datei) |
| 22 | Exponentielle Schnittstelle ⇒ exponentielle Entscheidung (zweiter Beleg) | T267 Thm 267.4: realisierte RGB-Signatur q_t ≥ 2^{εv/5}/4, Entscheidung in O(v+\|E\|) | linear | BEDINGT (Expander-Existenz aus dem Gedächtnis zitiert, T267:69); die Klasse ist trivial (bipartit) | T267 (laut FAILED-SEPARATION-Datei) |
| 23 | Exponentielle DNNF-Größe ⇒ schwere Entscheidung | H_G (Exact-One-Transfer der monotonen 2-CNF auf Expandern): DNNF 2^{Ω(n)}, Zeuge z=0, s=1 | O(n+\|E\|) | Zeuge/Retraktion/Polar-Unabhängigkeit BEWIESEN (Lean `T363_DnnfFamily`); DNNF-Schranke + Projektion EXTERN; Entscheidung trivial | T363 §23.22 |

**Folgen eines vollständigen Beweises** (Literatur EXTERN, nur für die Einordnung; nichts davon ist gezeigt)
- Ein Polynomialzeit-Algorithmus für Positive 1-in-3-SAT widerlegt ETH und SETH (Impagliazzo–Paturi).
- Er schließt Einwegfunktionen aus.
- Untergrenzen für eingeschränkte Beweissysteme (Resolution usw.) und eingeschränkte Schaltkreisklassen bleiben gültig, weil sie Aussagen über diese Systeme sind.
- Relativierung (Baker–Gill–Solovay: es gibt ein Orakel B mit P^B ≠ NP^B) und Algebrisierung (Aaronson–Wigderson) widerlegen nichts. Sie verlangen aber, dass ein Beweis von P = NP nicht relativiert und nicht algebrisiert.
- Natural Proofs betreffen nur Untergrenzen und sind hier nicht einschlägig.

**Offene Pflichten vor Übernahme ins Manuskript**
1. Zeilen 2 und 9(b): Satz 4.1 und 6.2 am 2026-12-05 gegen `scratchpad/v26.txt` (sha256 d7b845fe…) gelesen; die Kopie liegt nur im flüchtigen Scratchpad, also V26 dauerhaft als Quelle ablegen. Präzisierung zu 9(b): Thm 6.2 zählt in O*(2^h) mit polynomiellem Speicher (V26 Z. 679–700); polynomiell nur bei h = O(log n). Die Erhaltung der Nullstellenmenge bei Basiswechsel ist exakt.
2. Erledigt am 2026-12-05: Zeile 8 (Davis–Putnam, Lean) und Zeile 9 (T134).
3. T134 `Dm_rank`: Die Lean-Datei mit diesem Namen wurde im Baum nicht gefunden; T134 nennt sie.
4. Zeilen 11–13: Primärquellen (V22-PDF, T189, T65) lesen; bisher nur über T363 §22 übernommen.
