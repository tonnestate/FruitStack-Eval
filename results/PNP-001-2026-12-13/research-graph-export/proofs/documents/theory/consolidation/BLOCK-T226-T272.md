# Konsolidierung PNP-001, Block T226–T272 (nur Bestandsaufnahme, Stand 2026-12-05)

Reine Zusammenführung vorhandener Berichte; keine neue Mathematik, keine Hochstufung. Status = Selbstangabe des Berichts (bei Unklarheit „unklar“).
Statuskürzel: BESTÄTIGT = Bericht-Label CONFIRMED/CHECKED gegen Korpus oder Rechnung (kein eigener Beweis; unterhalb BEWIESEN zu lesen); BEWIESEN = Bericht-Label PROVED/BEWIESEN (Handbeweis; nirgends maschinengeprüft); VERIFIED-Skript = nur Skript/Finitprüfung (REPRODUCED/VERIFIED by execution); BEDINGT; WIDERLEGT (inkl. REFUTED/zurückgenommen); OFFEN; EXTERN (Literatur aus dem Gedächtnis/NOT REVIEWED); CLAIMED. „BEWIESEN + VERIFIED-Skript“ = Handbeweis plus Finitprüfung (zählt als BEWIESEN lt. Bericht).
Lean-Bestand: Ein rg über `/root/fruits/research/PNP-001/formal/**` (12 Dateien) findet für T226–T272 keine formalisierte Aussage (kein Treffer auf Begriffe Chebyshev/Hadamard/Smith/Monoid/Moser/Nullstellensatz/Resolution/Leak/Möbius/Hall; ExactOneEquiv.lean formalisiert nur die vier Äquivalenzformen von Positive Exact-One, `sat_iff_hom` u. a., die in keinem Bericht dieses Blocks als Lean-Satz zitiert werden). Spalte Lean daher überall „—“. Ausserhalb `formal/` (nicht gezählt): `/root/fruits/research/PNP-001/lean/Diagonal183.lean` (`diagonal_incomplete`, `W_excludes_searcher`, `every_format_incomplete`; T257 §2.2 und Anhang A; Bericht: kein sorry, Axiom propext).
Hinweis T250: nie angelegt (Inventar: „NOT_CREATED“). Truth-Table-Extraction steckt in T171 Thm 171.1; Exact-One-Architektur in T199/T200/T251 (nur vermerkt).
Zuordnung lt. `CONSOLIDATION-INVENTORY-T001-T272-2026-12-05.md`: je T-Nummer genau ein Bericht in `theory/`; keine Dateien `/root/contracts/T226…T272-*.md` vorhanden. T250 fehlt.
Zeilenangaben = Zeilen der jeweiligen Berichtsdatei. Spalte „Kand.“ = Lean-Kandidat (decide / kurz / schwer / n.a.), nur grobe Einschätzung der Form der Aussage.

## T226 — Gate-increment filter: energy fails, change relation is conserved
Datei: `/root/fruits/research/PNP-001/theory/T226-gate-increment-energy-change-relation-2026-12-01.md` (27 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | U(a⊕b) = T²2^{n−1}, U(a∧b) = T²2^{n−2}; gerichtete Energie = Hälfte; für T = 2^{n²}: 2^{2n²+n−1}, 2^{2n²+n−2} | BEWIESEN + VERIFIED-Skript (15 Kombinationen, 0 Abweichungen, gate.py) | 11–12 | — | kurz |
| §1 Z.2 | Σ_f U(f) über berechnete Funktionen ist als Gate-Increment-Maß unbrauchbar (ein Gate addiert U(g), unbeschränkt) | BEWIESEN | 13 | — | kurz |
| §1 Z.3 | U(a∘b) ≤ U(a)+U(b) für ∘ ∈ {⊕,∧}; für Boolesche f gilt U(f) = T·\|D(f)\|, D(g) ⊆ D(a) ∪ D(b) | BEWIESEN | 14 | — | kurz |
| §1 Z.4 | D(𝓕 ∪ {g}) = D(𝓕) für jedes Gate g über 𝓕 (jede Boolesche Funktion von Mitgliedern) | BEWIESEN | 15 | — | kurz |
| §1 Z.5 | F₂-affine Dimension wächst pro Gate um ≤ 1 | BEWIESEN | 16 | — | kurz |
| §1 Z.6 | D ist kein superpolynomielles Untere-Schranken-Maß | „AGREED“ (Einigung, kein Beweis; unklar) | 17 | — | n.a. |
| §2 | D ist leer-aussagekräftig bei Zeit-Eingang (\|D(t mod 2)\| = T·2^n); Energie = Change-Relation-Zähler für Boolesche f, Kriterium nicht Kostenmaß | BEWIESEN | 21–22 | — | kurz |
| §2 Lit. | Khrapchenko/Wegener, Razborov 1992 (submodulare Maße ≤ O(n)), Razborov–Rudich | EXTERN (aus Gedächtnis, NOT REVIEWED) | 23 | — | n.a. |
| §3 | Kein neues Lower-Bound-Maß | OFFEN | 27 | — | n.a. |

- Schranken: U(a⊕b) = T²2^{n−1}, U(a∧b) = T²2^{n−2} (n = 2..6, T ∈ {2,4,8} geprüft; Formel allgemein lt. Bericht BEWIESEN); U(f) = T·|D(f)| (Boolesche f).
- Gegenbeispiele: keine. Korrekturen/Rücknahmen: keine.
- SAT-Tabellen/Zählgesetze: Zählgesetz U(f) = T·|D(f)|; Prüfraster `checks/T226/gate.py`.
- Verweise: Vorgänger T220/T222/T225 (Energie als Korrektheitskriterium, T220/T222); Nachfolger T227 (Selbstvervollständigung), T228 (Razborov-Klassifikation „T226 classification stands“).

## T227 — Joint self-completion over several fields: reduced product of affine hulls
Datei: `/root/fruits/research/PNP-001/theory/T227-joint-self-completion-reduced-product-affine-hulls-2026-12-01.md` (28 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | Anti-Join-Schritt: w ∈ Succ(I_W)∖I_W ⇒ ein W_i wächst im Rang | BEWIESEN | 11 | — | kurz |
| §1 Z.2 | K ≤ Σ d_i Erweiterungsschritte, unabhängig von \|V(Ω)\| und T (dim W_i ≤ d_i+1, Start 1) | BEWIESEN | 12 | — | kurz |
| §1 Z.3 | Ergebnis = kleinste induktive Relation der Form I_W mit v₀ | BEWIESEN | 13 | — | kurz |
| §1 Z.4 | Kontrollfall 4 Bit: F₂ allein (4 Ext., 16 Zustände, 0000 zugelassen), F₃ allein (4,16, zugelassen), F₂+F₃ (3, 4, ausgeschlossen) | VERIFIED-Skript (REPRODUCED exakt) | 14 | — | decide |
| §1 Z.5 | Kosten unter P = NP: (2+Σd_i)·O(L^c), je Schritt eine NP-Suche (Positive 1-in-3 via T208) | BEWIESEN (gegeben uniforme Schaltkreise) | 15 | — | n.a. |
| §1 Z.6 | Bijektive Umkodierung von A ändert S nicht (T223); eigener T223/T224-Kombinationsvorschlag zurückgezogen | akzeptiert (unklar: kein Beweis ausgeführt) | 16 | — | n.a. |
| §2 Z.1 | Kontrollfall braucht keine Kombination: ℚ, F₅, F₇ allein liefern ebenfalls (3,4,ausgeschlossen); Mechanismus: auf {0,1}⁴ ist Gewicht ≤ 4, also Σx ≡ 1 mod q ⇒ Σx = 1 für q > 4; F₂+F₃ wirkt als Modul 6 (CRT) | BEWIESEN + VERIFIED-Skript | 21 | — | decide |
| §2 Z.3 | Vollständigkeit für D_U (Existenz kompakter φ_i mit Σd_i = 2^{o(n²)} und Ausschluss) | OFFEN (Spezialfall T225) | 23 | — | n.a. |
| §2 Z.4 | u = 1 − I_W ergibt E⁺ = 0 | BEWIESEN | 24 | — | kurz |

- Schranken: K ≤ Σ d_i (unabhängig von |V(Ω)|, T). Kosten (2+Σd_i)·O(L^c) nur unter P = NP.
- Gegenbeispiele: Kontrollfall mit F₂ bzw. F₃ allein lässt 0000 zu (Gegenbeispiel zur Einzelfeld-Vollständigkeit).
- Korrekturen: Kontrollfall wird auch von einzelnem Körper der Charakteristik > 4 gelöst (Korrektur der Deutung „F₂+F₃-Effekt“; Effekt = CRT). Betrifft T223/T224 Kombinationsvorschlag (zurückgezogen).
- Zählgesetze: Kontrollfall 16 Zustände / 4 Erweiterungen u. a. (s. Tabelle).
- Verweise: Vorgänger T223, T224, T225, T151 (Kopplung {0,1}⊂ℤ), T208; Nachfolger T229, T230, T232.

## T228 — Moment bound without spectrum knowledge: U_k, mod-6 decision, Chebyshev degree
Datei: `/root/fruits/research/PNP-001/theory/T228-moment-bound-without-spectrum-chebyshev-2026-12-01.md` (32 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | #SAT ≤ Σ_{x∈A} p_k(h(x))² für jedes p_k mit p_k(0) = 1 | BEWIESEN | 11 | — | kurz |
| §1 Z.2 | Optimum U_k = m₀ − vᵀG⁺v, G_ij = m_{i+j}, v_i = m_i; #SAT ≤ U_{k+1} ≤ U_k | BEWIESEN (Kleinste Quadrate) | 12 | — | schwer |
| §1 Z.3 | 3COL-Kodierung mit ≥ 1 Kante: U_k < 6 ⇒ UNSAT (#Färbungen ≡ 0 mod 6, T214) | BEWIESEN | 13 | — | kurz |
| §1 Z.4 | Tabelle K₄…K₈ (\|A\|, \|S\|, Grad, U): K₄ 256/11/5/3.2797, K₅ 1024/14/6/2.0223, K₆ 4096/19/7/1.3790, K₇ 16384/25/8/0.9813, K₈ 65536/35/8/4.3795; Fano exakt (U₂ = 0) | VERIFIED-Skript (REPRODUCED exakt) | 14 | — | n.a. |
| §1 Z.5 | Zeilen K₉, K₁₀ | CLAIMED (nicht reproduziert wegen Zeit; „no reason to doubt“) | 15 | — | n.a. |
| §1 Z.6 | Chebyshev: positive Werte in [a,b] ⇒ U_k ≤ \|A\|/cosh²(k·arcosh((a+b)/(b−a))); k = O(√(b/a)·log\|A\|) genügt | BEWIESEN | 16 | — | schwer |
| §2 Z.1 | R_k ≤ U_k (T214-Residuum; h^i im Span der Schnittindikatoren ≤ i) | BEWIESEN | 20 | — | kurz |
| §2 Z.2 | Unbedingte Garantie: auf A liegt jeder UNSAT-Punkt in h ∈ [1,M]; a=1, b=M ⇒ U_k < 6 bei k = O(√M·log\|A\|) = O(√M·N) | BEWIESEN | 21 | — | schwer |
| §2 Z.3 | Kosten Momente: Σ_{s≤2k} C(M,s) ≈ M^{2k} = 2^{O(√M·N·log M)}, schlechter als Enumeration 2^N; polynomiell nur bei k = O(1)/O(log) | BEWIESEN (Kostenaussage) | 22 | — | n.a. |
| §2 Z.4 | K_n: M ≈ 1.5n², gemessener Grad ≈ n ≈ √(M/1.5) | VERIFIED-Skript (nur Evidenz, kein Beweis) | 23 | — | n.a. |
| §3 Z.2 | Kein kompaktes Moment-Verfahren für D_U-Kodierungen bekannt | OFFEN | 28 | — | n.a. |

- Schranken: #SAT ≤ U_{k+1} ≤ U_k; U_k ≤ |A|/cosh²(k·arcosh((a+b)/(b−a))) (Gültigkeit: positive Werte in [a,b]); k = O(√M·N) unbedingt, Kosten ≈ M^{2k}.
- Gegenbeispiele: keine. Korrekturen: keine.
- SAT-Tabellen: K₄–K₈ (s. o.) mit |A|, |S|, Grad, U; R₂(K₄) = 4.47, R₃(K₆) = 0 (Z. 20).
- Verweise: Vorgänger T214, T212, T223 (Z. 3), Razborov 1992; Nachfolger T231, T234 (Linial–Nisan-Einordnung).

## T229 — Self-completion with fill-in profile domains; multi-field control case
Datei: `/root/fruits/research/PNP-001/theory/T229-self-completion-with-fill-in-profiles-multifield-control-2026-12-01.md` (37 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §0 | Kommutierende Matrizen simultan diagonalisierbar nur, wenn jede diagonalisierbar; nicht-verschwindende Kommutatoren schließen nur simultane Diagonalisierung aus, nicht gemeinsame Blockzerlegung (Präzisierungen zu T223) | akzeptiert (unklar: kein Beweis im Bericht) | 9–10 | — | n.a. |
| §1 Z.1 | I(v) = ∧_i (1,φ_i(v)) ∈ W_i ∧ ∧_j ψ_j(v) ∈ R_j (8 Profile = Teilmengen von F₃) | BEWIESEN (Definition) | 16 | — | kurz |
| §1 Z.2 | Jede Anti-Join-Verletzung vergrößert ein dim W_i oder ein \|R_j\| | BEWIESEN | 17 | — | kurz |
| §1 Z.3 | K ≤ Σd_i + 7m; allgemein K ≤ Σd_i + Σ(\|D_j\|−1) | BEWIESEN | 18 | — | kurz |
| §1 Z.4 | Least-fixed-point-Eigenschaft übertragen (Induktion wie T227) | BEWIESEN | 19 | — | kurz |
| §1 Z.5 | Kontrollfall 7 Bit: \|I\| = 20; F₂ (6,64,nein), F₃/F₅/F₇/ℚ (7,128,nein), F₂×F₃ (7,20,ja) | VERIFIED-Skript (REPRODUCED exakt) | 20 | — | decide |
| §1 Z.6 | M_Fehler = Σ I(v)(1−I(w)) = 0 ⇔ Succ(I) ⊆ I (= \|B\|; T225 gerichtete Nullenergie) | BEWIESEN | 21 | — | kurz |
| §1 Z.7 | Unter P = NP: C ≤ (2+Σd_i+7m)·O(L^c) | BEWIESEN (gegeben kompakte φ, ψ, F) | 22 | — | n.a. |
| §1 Z.8 | Beschränkte Schrittzahl impliziert keinen trennenden Fixpunkt | „AGREED“ (unklar) | 23 | — | n.a. |
| §2 | Einzelkörper scheitern (F₃: aff meets {0,1}⁷ in 40 Punkten, 20 spurious); F₂×F₃ = affine Analyse über ℤ/6ℤ; ein ℤ-Gitter löst es ebenfalls (4·5 = 20 Punkte) | BEWIESEN + VERIFIED-Skript | 27–28 | — | decide |
| §3 | Vollständigkeit für D_U: auf der Diagonale unter P = NP ausgeschlossen (183.65), unbedingt OFFEN, nicht-relativierend | OFFEN | 33 | — | n.a. |

- Schranken: K ≤ Σd_i + Σ(|D_j|−1) (Profile mit Kettenhöhe); Kosten unter P = NP (2+Σd_i+7m)·O(L^c).
- Gegenbeispiele: Einzelfeld-Fälle (F₃: 20 Spuriosen) scheitern; Kontrollfall 7 Bit. Korrekturen: Präzisierung zu T223 (§0).
- SAT-Tabellen: Kontrollfall 7 Bit s. o.
- Verweise: Vorgänger T227, T200, T225, T223, T183.65; Nachfolger T230.

## T230 — Integral lattice self-completion and index-bounded closure
Datei: `/root/fruits/research/PNP-001/theory/T230-integral-lattice-self-completion-index-bounded-closure-2026-12-01.md` (35 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | I_Λ(v) ⇔ φ(v)−φ(v₀) ∈ Λ ⊆ ℤ^d; Anti-Join-Erweiterung Λ ← Λ+ℤ(φ(w)−φ(v₀)), jeder Schritt strikt | BEWIESEN (Definition) | 11 | — | kurz |
| §1 Z.2 | K ≤ d + ⌊d·log₂(√d·H)⌋ (H = max Differenzkoordinate); Lücke im Augmentationsschritt geschlossen (Hadamard, Gram-Determinante ≥ 1) | BEWIESEN | 12 | — | schwer |
| §1 Z.3 | Boolesche Beobachtungen: H = 1, K = O(d log d); Bitlänge b: O(d(b+log d)) | BEWIESEN | 13 | — | schwer |
| §1 Z.4 | Kombiniert mit T229-Profilen: + Σ(\|D_j\|−1) | BEWIESEN | 14 | — | kurz |
| §1 Z.5 | Least fixed point im Gitterklasse | BEWIESEN | 15 | — | kurz |
| §1 Z.6 | T229-Fall über ℤ-Gitter: 7 Ext., 20 Zustände (Schranke 16) | VERIFIED-Skript | 16 | — | decide |
| §1 Z.7 | Mod-4-Fall: 6 Zustände, det(J−I) = 4, F₂-Hülle 16, ungerade p Hülle 32, Gitter exakt (5 Ext.) | VERIFIED-Skript (Gitter); Körperhüllen folgen aus det = 4 | 17 | — | decide |
| §1 Z.8 | Rang-1-Kette 8ℤ ⊊ 4ℤ ⊊ 2ℤ ⊊ ℤ | VERIFIED-Skript | 18 | — | decide |
| §1 Z.9 | ‖z−½·1‖² = N/4 + Σ z_i(z_i−1); SAT ⇔ dist² = N/4; UNSAT mit ganzzahligen Lösungen ⇒ dist² ≥ N/4+2; relative Lücke √(1+8/N) | BEWIESEN | 19 | — | kurz |
| §1 Z.10 | Kosten unter P = NP: O(d(b+log d)+Σ\|D_j\|)·poly(L), Mitgliedschaft per Hermite-Normalform | BEWIESEN | 20 | — | n.a. |
| §2 | Gitter-Domäne fasst Primzahlpotenzen (mod 4), was Körperprodukte nicht können; CVP-Formulierung (exakt, Faktor √(1+8/N)→1), keine neue Härte/Algorithmus | BEWIESEN / EXTERN (Literatur) | 24–25 | — | n.a. |
| §3 | Vier Anthropic-Papiere 2026-11-30; OpenAI-Behauptung (2026-10-25: #k-CNF in 2^{O(N log log N/√log N)}·poly, widerlegt ETH) | EXTERN (nicht geprüft) | 29–30 | — | n.a. |
| §2 Z.3 | Vollständigkeit für D_U (kompakte trennende Gitter-Invariante) | OFFEN (unter P = NP auf Diagonale ausgeschlossen, 183.65) | 26 | — | n.a. |

- Schranken: K ≤ d + ⌊d·log₂(√d·H)⌋ (H = max |Differenzkoordinate|; Gültigkeit: ganzzahlige Beobachtungen φ: V→ℤ^d); Boolesch K = O(d log d).
- Gegenbeispiele: Mod-4-Fall (Nullzustand zulässig, misst Hüllengröße, nicht Ausschluss). Korrekturen: Lücke im Augmentationsschritt (Owner-Beweis) geschlossen.
- Zählgesetze: det(Λ'_0) ≤ (√d·H)^R, det(final) ≥ 1, jeder strikte Schritt ≥ Faktor 2 im Index.
- Verweise: Vorgänger T227, T229; Nachfolger T231 (Prüfskript `checks/T230/`), T232, T237.

## T231 — Hybrid moment/overlap bound V_k and MacWilliams truncation of moments
Datei: `/root/fruits/research/PNP-001/theory/T231-hybrid-moment-overlap-bound-macwilliams-truncation-2026-12-01.md` (27 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | V_k = span_ℚ{h^ℓ e_J : 1 ≤ \|J\| ≤ 2, \|J\|+ℓ ≤ k}; #SAT ≤ min Σ(1−f)² | BEWIESEN | 11 | — | kurz |
| §1 Z.2 | R_k ≤ V_k ≤ U_k | BEWIESEN | 12 | — | kurz |
| §1 Z.3 | K₆/K₇/K₈: Overlap-Ordnung 2: 7.782141/14.317507/29.893264; V₃ = 1.295596/2.513836/5.236626 < 6 (Symmetriereduktion: 22 Orbit-Features, Rang 14) | VERIFIED-Skript (REPRODUCED exakt) | 13 | — | n.a. |
| §1 Z.4 | Momente aus Z(z) via T217-Fourier-Formel, m_j = Z^{(j)}(0) | BEWIESEN | 14 | — | schwer |
| §1 Z.5 | Duale Codewörter vom Gewicht > k tragen zu m_0..m_k nichts bei | BEWIESEN + VERIFIED-Skript (300 Instanzen, 0 Abweichungen) | 15 | — | schwer |
| §1 Z.6 | m_j(A₀ ∪̇ A₁) = m_j(A₀) + m_j(A₁) | BEWIESEN | 16 | — | kurz |
| §1 Z.7 | „Niedriggewichts-Codewortliste braucht P = NP“ | WIDERLEGT/korrigiert: nicht nötig; Gewicht ≤ k unbedingt in O(N^k) auflistbar | 17 | — | n.a. |
| §2 | Kosten m_0..m_k: poly(N,M)·min(2^{min(r,N−r)}, N^k) unbedingt; fixes k polynomiell, k = O(√M·N) exponentiell | BEWIESEN | 21 | — | n.a. |
| §2 Z.3 | Low-Weight-Zählung L_k und nötige Ordnung k auf D_U-Kodierungen | OFFEN | 23 | — | n.a. |

- Schranken: R_k ≤ V_k ≤ U_k; Kosten poly(N,M)·min(2^{min(r,N−r)}, N^k); L_k ≤ Σ_{w≤k} C(N,w) = O(N^k).
- Gegenbeispiele: keine. Korrekturen: Behauptung „P = NP nötig für Codewortliste“ korrigiert (Z. 17, nicht nötig).
- SAT-Tabellen: K₆/K₇/K₈ s. o.; R₃(K₆) = 0 (T214) bleibt stärker.
- Verweise: Vorgänger T228, T214, T217, T227; Nachfolger T233 (T228-Obstruktion).

## T232 — Link T117 + T174 + T183 + T230: lattice closure as search for T183's missing representative
Datei: `/root/fruits/research/PNP-001/theory/T232-backward-elimination-residual-lattice-closure-link-2026-12-01.md` (32 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | δ_h(c) = 1−(c−h)² ist exakter Selektor auf F₃; Σ_c δ_{ab}(c)F(c) = F(ab) | BEWIESEN | 11 | — | decide |
| §1 Z.2 | Teleskop F_g−F_{g−1} = (c_g−h_g)L_g, Komposition C_{s,t} = C_{s,m}+C_{m,t} | BESTÄTIGT (Korpus T174/T183; Bericht „CONFIRMED“) | 12 | — | n.a. |
| §1 Z.3 | T183: Residuum 1−o−r^Tλ* = (1−D_U(x))·δ_{c*} | BESTÄTIGT (T183 Z.30, Z.404–419; 33 Fälle) | 13 | — | n.a. |
| §1 Z.4 | Smith-Normalform UBV = diag(s_i): z ∈ im_ℤ B ⇔ (Uz)_i ≡ 0 mod s_i (i ≤ r), (Uz)_i = 0 (i > r) | BEWIESEN | 14 | — | schwer |
| §1 Z.5 | Unter P = NP: log₂C ≤ a(n)+kℓ(n)+O(log(b+a(n))) für d = 2^a, L = 2^ℓ; a,ℓ ∈ o(n²) ⇒ unter Diagonalschranke | BEWIESEN als Kostenaussage, BEDINGT auf Separation | 15 | — | n.a. |
| §1 Z.6 | Kein Korpus-Satz garantiert, dass T174-Elimination via T230 in der Ressourcenschranke schließt | „AGREED“ (unklar) | 16 | — | n.a. |
| §2 | T230 = terminierendes Suchverfahren für T183s fehlenden kompakten Repräsentanten (Gitter/Profil-Klasse); K ≤ d+d·log₂√d pro Instanz | BEWIESEN | 20–22 | — | n.a. |
| §2 Z.4 | Unter P = NP scheitert die Gitter/Profil-Hülle mit polynomialem d auf unendlich vielen abgelehnten D_U-Eingaben (Leck in akzeptierende Konfigurationen); gilt auch für d = 2^{o(n²)} | BEWIESEN (bedingt auf Hierarchie; unter P = NP) | 23 | — | n.a. |
| §2 Z.5 | Direkter unbedingter Leck-Beweis wäre Per-Methode-Schranke (T47/T221), nicht P ≠ NP; Separation für D_U mit subdiagonalem d = Spezialfall (B) | OFFEN (nicht-relativierend, Cor 190.3) | 24 | — | n.a. |
| §3 | Messvorschlag: Leckmuster auf kleinen expliziten Maschinen (T155, T208) | OFFEN (Vorschlag, nicht ausgeführt) | 28 | — | n.a. |

- Schranken: K ≤ d + d·log₂√d; log₂C ≤ a(n)+kℓ(n)+O(log(b+a(n))) (nur bedingt unter P = NP/Separation).
- Gegenbeispiele: keine. Korrekturen: keine.
- Verweise: Vorgänger T117, T174, T183, T230, T225; Nachfolger T234 (Leck-Lemma erklärt T232-Leck).

## T233 — Algebraic deformation + interpolation (external ETH claim): hierarchy filter
Datei: `/root/fruits/research/PNP-001/theory/T233-deformation-interpolation-hierarchy-filter-2026-12-01.md` (29 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | OpenAI-Paper „ETH is False“ (2026-10-25) und Strassle–Subercaseaux (NTIME(t) ⊆ DTIME(2^{O(t/√log t)})); wenn wahr: ¬ETH | EXTERN (NOT REVIEWED) | 9–10 | — | n.a. |
| §1 Z.2 | P = NP ⇒ ¬ETH; ¬ETH ⇏ P = NP (2^{√N}) | BEWIESEN (Standard) | 11 | — | n.a. |
| §1 Z.3 | Substitution T = 2^{n²}: 2^{O(T/√log T)} = 2^{O(2^{n²}/n)} weit über Diagonalschranke | BEWIESEN (Rechnung) | 12 | — | n.a. |
| §2 | Hierarchiefilter: Methode ohne P = NP kann D_U nicht unter Taktschranke entscheiden; Deformation+Interpolation (Zähl-Methode) fällt unter den Filter | BEWIESEN | 15–17 | — | n.a. |
| §3 Z.1 | Unter P = NP: Approximatives Zählen (1±ε), ε = 1/poly in FP (Stockmeyer, aus Gedächtnis) | BEWIESEN (Standard, EXTERN-Zitat) | 20 | — | n.a. |
| §3 Z.2 | Interpolationsfehler ≤ ε·Σ\|w_i\|·\|H(z_i)\|; Entscheidung braucht ε·Σ\|w_i\|\|H(z_i)\| < ½, d. h. Σ ≤ poly | BEWIESEN | 21–23 | — | kurz |
| §3 Z.3 | Schranke für Σ\|w_i\|\|H(z_i)\| auf D_U | OFFEN (Spezialfall (B)) | 25 | — | n.a. |

- Schranken: ε·Σ_i|w_i||H(z_i)| < ½ (Gültigkeit: Entscheidung H(0)=0 vs ≥ 1, ≥ 6 für 3COL). Spätere Präzision (T235 §0): Budget 2^{o(n²)} statt poly für EXPTIME-Ziel.
- Gegenbeispiele: 2^{√N} (subexponentiell, superpolynomiell). Korrekturen: durch T235 §0 präzisiert/eingeschränkt (T233 §3 nur mit diesem Budget lesen; Stockmeyer-Variante für D_U nicht verfügbar wegen Zeugenlänge 2^{Θ(n²)}).
- Verweise: Vorgänger T228, T214, T212, T230; Nachfolger T235.

## T234 — Bidirectional integral self-completion
Datei: `/root/fruits/research/PNP-001/theory/T234-bidirectional-integral-self-completion-2026-12-01.md` (36 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | Rückwärtshülle B ← B ∪ Pre(B); I, B abgeschlossen und I∩B = ∅ ⇒ UNSAT (¬B induktive Invariante mit Start) | BEWIESEN | 11 | — | kurz |
| §1 Z.2 | LFSR-Familie (alle Nichtnullzustände auf einem Zyklus, verboten 0): Vorwärts-Gitterhülle mit lokalen Beobachtungen leckt nach 0, n = 3..7 | VERIFIED-Skript (Owner-Lauf, nicht wiederholt) | 12 | — | n.a. |
| §1 Z.3 | Leck-Lemma: hängt jede Komponente von φ nur von einer echten Teilmenge der n Bits ab, gilt φ(0) = Σ_{x≠0}(−1)^{\|x\|+1}φ(x), Koeffizienten Summe 1 | BEWIESEN + VERIFIED-Skript (n = 2..8, 0 Abweichungen) | 13 | — | decide |
| §1 Z.4 | F(0) = 0, B = {0} abgeschlossen; ψ = OR aller Bits als Zusatzbeobachtung schließt aus (gleiche Extensionszahl) | BEWIESEN | 14 | — | kurz |
| §1 Z.5 | C_decision ≤ O(min(C_V, C_R)) durch Verschränkung (Dovetailing) | BEWIESEN | 15 | — | kurz |
| §1 Z.6 | Polynomiale Konfigurationsgröße von D_U folgt nicht aus ihrer Definition | „AGREED“ (unklar) | 16 | — | n.a. |
| §1 Class. | Unter P = NP scheitern beide Richtungen auf unendlich vielen abgelehnten Eingaben für subdiagonale Größe (T232-Argument); unbedingt | OFFEN (Teil BEWIESEN unter P = NP) | 21 | — | n.a. |
| §2 Z.1 | H_Ω(z) = Σ_{x∈A} z^{h(x)}, H_Ω(0) = #SAT, nichtneg. ganzzahlige Koeffizienten | BEWIESEN | 27 | — | kurz |
| §2 Z.2 | Polynomielle Auswertung von H_Ω an M+1 Punkten für alle expliziten Instanzen ⇒ Positive 1-in-3 ∈ P ⇒ P = NP | BEWIESEN (Implikation; Prämisse offen) | 28 | — | n.a. |
| §2 Z.3 | Unter P = NP Rekonstruktion H_{Ω_x}(0) = D_U(x) mit 2^{o(n²)} ⇒ Widerspruch zur Hierarchie ⇒ P ≠ NP | BEWIESEN (Implikation; Prämisse (B) OFFEN) | 29 | — | n.a. |
| §2 Z.4 | H_± = ((1+z)^m ± (1−z)^m)/2: H_+ − H_− = (1−z)^m, alle Ableitungen bei z = 1 bis Ordnung m−1 gleich, H_+(0) = 1, H_−(0) = 0 | BEWIESEN + VERIFIED-Skript (m = 2..8) | 30 | — | decide |
| §2 Add. | Paar = 1-dim. Form von Linial–Nisan 1990 / Kahn–Linial–Samorodnitsky 1996; Chebyshev liefert passende Obergrenze | EXTERN (aus Gedächtnis) | 32 | — | n.a. |

- Schranken: keine neue; Kosten C_decision ≤ O(min(C_V, C_R)).
- Gegenbeispiele: LFSR-Familie (nur ODER-Beobachtung trennt, Grad n); Moment-Matching-Paar H_±.
- Korrekturen: keine (Leck-Lemma erklärt das T232-Leck).
- Verweise: Vorgänger T225, T232, T230, T228 (Z. 32); Nachfolger T235, T237.

## T235 — Pointwise separation, intersection of invariants
Datei: `/root/fruits/research/PNP-001/theory/T235-pointwise-separation-intersection-of-invariants-2026-12-01.md` (32 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §0 Z.1 | Präzision zu T233: für EXPTIME-Ziel genügt Σ\|w_i\|\|H(z_i)\| ≤ 2^{o(n²)} (nicht poly) | akzeptiert (unklar: kein Beweis) | 9 | — | n.a. |
| §0 Z.2 | Stockmeyer braucht kurzen poly-prüfbaren Zeugenraum; für D_U Zeuge 2^{Θ(n²)}, Approximationsvariante von T233 nicht verfügbar | akzeptiert (Begründung im Bericht, kein formaler Beweis) | 10 | — | n.a. |
| §1 Z.1 | Parametrisierte Beobachtungen φ_z, Einzelhüllen I_z (T230, T229), v₀ ∈ I_z, Succ(I_z) ⊆ I_z | BEWIESEN (T230) | 16 | — | kurz |
| §1 Z.2 | ∀y ∈ B ∃z: y ∉ I_z ⇒ I_* = ∩_z I_z induktiv, enthält v₀, trifft B nicht | BEWIESEN | 17 | — | kurz |
| §1 Z.3 | Ohne Materialisierung: ∀y ∈ B ∃(z,Λ,R) ∀v 𝒞(...) ist Π₃ über beschränkten Objekten | BEWIESEN | 18 | — | n.a. |
| §1 Z.4 | Unter P = NP: C ≤ O(L(n)^c); L = 2^{o(n²)} ⇒ 2^{o(n²)} (Padding) | BEWIESEN | 19 | — | n.a. |
| §1 Z.5 | Besteht T233-Filter (keine Zählung, P = NP wesentlich) | BEWIESEN | 20 | — | n.a. |
| §1 Z.6–7 | Invertierbare lineare Umkodierungen ohne Zusatzkraft; Einzelzustand-Splitting nutzlos, Adresslänge muss ins Budget | „AGREED“ (unklar) | 21–22 | — | n.a. |
| §2 | Form „∀ Ziel ∃ Zeuge ∀ Zustand“ = (B) mit k = 3; unter P = NP fallen punktweise und globale Separation bis auf Polynomgröße zusammen | BEWIESEN | 26–27 | — | n.a. |
| §2 Z.3 | Existenz für D_U mit L = 2^{o(n²)} | OFFEN (nicht-relativierend, Cor 190.3) | 28 | — | n.a. |

- Schranken: C ≤ O(L(n)^c) unter P = NP.
- Gegenbeispiele: keine. Korrekturen: Präzisierung von T233 §3 (siehe T233).
- Verweise: Vorgänger T233, T230, T229, T202 (Σ₃), T155 C1; Nachfolger T236, T237.

## T236 — Pointwise vs. global separation, brute force
Datei: `/root/fruits/research/PNP-001/theory/T236-pointwise-vs-global-separation-brute-force-2026-12-01.md` (26 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | 256 Abbildungen auf 2 Bit, 4096 affine Abbildungen auf 3 Bit, 33 792 Startfälle (4^4, 2^{9+3}, 256·4+4096·8) | BEWIESEN (Zählung) | 11 | — | decide |
| §1 Z.2 | 3-Bit-Tabelle Budget 0/1/2/3: global 576/2496/6512/14 096, punktweise 776/4510/11 700/23 147; 3-Bit-Unerreichbar-Paare 153 664 (Owner 155 488 inkl. 2-Bit) | VERIFIED-Skript (REPRODUCED exakt; eine Zahl abweichend gedeutet) | 12 | — | decide |
| §1 Z.3 | 43.02 % → 70.64 % bei Budget 3 (14 096/32 768, 23 147/32 768) | BEWIESEN (Rechnung) | 13 | — | decide |
| §1 Z.4 | F = flip x₁, v₀ = 0: globale Invariante ∧_{j≥2}¬x_j braucht Θ(n) Gatter, jedes Ziel durch ein Literal ¬x_j getrennt (1 Gatter) | BEWIESEN | 14 | — | kurz |
| §1 Z.5 | S_x(k) ist ∀∃∀; k_min(x), k_min(n) = max über abgelehnte x | BEWIESEN (Definition) | 15 | — | n.a. |
| §2 Z.1 | Unter P = NP: Auswertung S_x(k) kostet poly(k+a); T235 ⇒ I_* hat Schaltkreise poly(k+a) | BEWIESEN | 19 | — | n.a. |
| §2 Z.2 | Beweis von k_min(n)+a(n) = 2^{o(n²)} für D_U unbedingt+uniform ⇒ mit P = NP Widerspruch ⇒ P ≠ NP; (B) mit k = 3; unter P = NP falsch unendlich oft | OFFEN (nicht-relativierend, Cor 190.3) | 20 | — | n.a. |
| §3 | 3-Bit-Systeme sind affine Kontrollen, nicht D_U; endliche Reihe ergibt kein asymptotisches Gesetz | Selbsteinschränkung | 24–25 | — | n.a. |

- Schranken: punktweise Separation strikt ausdrucksstärker pro Budget; Lücke durch Adresslänge unter P = NP polynomiell in (k+a).
- Gegenbeispiele: flip-Familie (Θ(n) global vs. 1 punktweise).
- Zählgesetze/Tabellen: 3-Bit-Tabelle Budget 0..3 (s. o.): global 576/2496/6512/14 096; punktweise 776/4510/11 700/23 147; Gesamtfälle 32 768 (Nenner).
- Korrekturen: Owner-Zahl 155 488 enthält 2-Bit-Systeme (Z. 12).
- Verweise: Vorgänger T235; Nachfolger T237.

## T237 — Universal observation closure
Datei: `/root/fruits/research/PNP-001/theory/T237-universal-observation-closure-2026-12-01.md` (28 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | Φ_k(x) = (Π_{i∈J} x_i)_{\|J\|≤k}, d_k = Σ_{j≤k} C(s,j); jede ganzzahlige Beobachtung auf ≤ k Bits ist C_φ·Φ_k mit ganzem C_φ (Möbius-Inversion) | BEWIESEN | 11 | — | schwer |
| §1 Z.2 | I_k = kleinste induktive Gitterrelation auf Φ_k erfüllt I_k ⊆ I_y für jede induktive Relation aus ≤ k-Bit-Beobachtungen (Gitter-/Profilbed.) mit x₀ | BEWIESEN | 12 | — | schwer |
| §1 Z.3 | Innerhalb der Klasse: I_k ∩ B = ∅ ⇔ ∀y ∈ B ∃I_y: y ∉ I_y — unbedingt, ohne P = NP | BEWIESEN | 13 | — | kurz |
| §1 Z.4 | H = 1, K_k ≤ d_k + ⌊(d_k/2)·log₂ d_k⌋ | BEWIESEN + VERIFIED-Skript | 14 | — | schwer |
| §1 Z.5 | Leck-Lemma mit Φ_k, k < s: Φ_k(0) = Σ_{x≠0}(−1)^{\|x\|+1}Φ_k(x); Ausschluss erst bei k = s (d_s = 2^s); Check s = 2..6 | BEWIESEN (T234) + VERIFIED-Skript | 15 | — | decide |
| §1 Z.6 | Präzision zu T235: Mitgliedschaft im Schnitt aller gültigen kurzen Invarianten ist Π₂; Ausschluss aller Ziele Π₃ | BEWIESEN | 16 | — | n.a. |
| §2 | Eine Hülle über Φ_k entscheidet Separierbarkeit der ganzen ≤ k-lokalen Klasse (Gitter/Profil/Körper/Deformation) auf einmal, unbedingt; Kosten d_k = O(s^k), K_k = O(d_k log d_k) | BEWIESEN | 20–22 | — | n.a. |
| §2 Limit | Maschinen, deren erreichbare Menge alles außer einem Zustand ist, brauchen k = s, d = 2^s; globales OR liegt außerhalb jedes Φ_k, k < s | BEWIESEN | 22 | — | kurz |
| §2 Z.5 | Separation durch Φ_k mit k = O(1), s = Konfigurationsgröße für D_U | OFFEN (Spezialfall (B); unter P = NP ausgeschlossen i. o., T232-Argument) | 24 | — | n.a. |

- Schranken: K_k ≤ d_k + ⌊(d_k/2)·log₂ d_k⌋ mit d_k = Σ_{j≤k} C(s,j) (Gültigkeit: H = 1, k-lokale Beobachtungen).
- Gegenbeispiele: Vollzyklus-Maschinen (nur Nullzustand verboten) für k < s.
- Korrekturen: Präzisierung T235 (Π₂/Π₃).
- Verweise: Vorgänger T230, T234, T235; Nachfolger T240, T242.

## T238 — Address length on D_U; cell-wise invariants
Datei: `/root/fruits/research/PNP-001/theory/T238-address-length-on-D_U-cellwise-invariants-2026-12-01.md` (28 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | T171: D_U(⟨i,y⟩) = 1 ⇔ M_i akzeptiert nicht innerhalb T = n·2^{n²} | BESTÄTIGT (T171 Z.33) | 9 | — | n.a. |
| §1 Z.2 | Feste M_i: Zähler mit ⌊n²/4⌋ Bit, Raum S(n) = 2^{⌊n²/4⌋}, Zeit poly(n)·2^{n²/2} = o(T); D_U(⟨i,y⟩) = 0 für lange y | BEWIESEN | 10 | — | n.a. |
| §1 Z.3 | Explizite Volladressen: a(n) ≥ 2^{⌊n²/4⌋} auf diesen Eingaben, also k_min(n)+a(n) = 2^{o(n²)} scheitert für diese Darstellung (kein Schaltkreis-LB) | BEWIESEN | 11 | — | n.a. |
| §1 Z.4 | Zelladressen j = (t,p): O(n²) Bit | BEWIESEN | 12 | — | kurz |
| §1 Z.5 | Zeitkoordinate allein trennt nicht; Accept-Bit braucht induktive Relation | „AGREED“ (unklar) | 13 | — | n.a. |
| §2 | Zellweise induktive Relation R(t,p) ⊆ Σ; Induktivität = Π₁ über (t,p,Fenster); korrekt für Ablehnung (Induktion über t), Einwertigkeit (T155 C1) nicht nötig | BEWIESEN | 17–21 | — | n.a. |
| §2 Z.5 | Form ∃R ∀(t,p,Fenster) = (B) mit k = 2; punktweise +∀p∃R_p: k = 3; unter P = NP Kosten poly(\|R\|+n²), \|R\| = 2^{o(n²)} i. o. ausgeschlossen | OFFEN (nicht-relativierend) | 22–23 | — | n.a. |
| §2 Z.6 | Zähler-Maschine hat kleines R (Singleton-R aus Zählerwert) | BEWIESEN (Beispiel) | 24 | — | n.a. |

- Schranken: a(n) ≥ 2^{⌊n²/4⌋} für Volladressen (Gültigkeit: feste M_i, Zähler-Maschine); Zelladresse O(n²) Bit.
- Gegenbeispiele: Zähler-Maschine (Zeit poly(n)·2^{n²/2}) als Gegenbeispiel zur Volladress-Darstellung.
- Korrekturen: keine. Verweise: Vorgänger T171, T155 C1, T235, T237; Nachfolger T241, T243.

## T239 — Finite-interface obstructions, recursive witness composition
Datei: `/root/fruits/research/PNP-001/theory/T239-finite-interface-obstructions-recursive-witness-composition-2026-12-01.md` (26 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | Interface-Matrix M ∈ {0,1}^{3×3}: feste Zeugen c_A, c_B verschmelzbar durch Permutation π ⇔ M_{π(j),j} = 0 ∀j | BEWIESEN | 11 | — | decide |
| §1 Z.2 | Tabelle über alle 512 Matrizen (zyklisch/beliebig): Zeilen 3: 84/57/78, 4: 126/45/81, 5: 126/18/36, 6: 84/3/6, ≥ 7: 0 | VERIFIED-Skript (REPRODUCED exakt) | 12 | — | decide |
| §1 Z.3 | Genau 15 minimale inkompatible Muster: 3 volle Zeilen, 3 volle Spalten, 9 2×2-Rechtecke; jeder Fehler hat Zeugen ≤ 4 Kreuzkanten (Hall/Frobenius–König) | BEWIESEN + VERIFIED-Skript (15 minimal) | 13 | — | decide |
| §1 Z.4 | Drei Kreuzkanten: nur „A-Farben gleich, B-Farben alle verschieden“ oder umgekehrt inkompatibel (36 von 729) | BEWIESEN + VERIFIED-Skript | 14 | — | decide |
| §1 Z.5 | Unter P = NP: C_interface ≤ 9·poly(L)+O(1) unabhängig von Kantenzahl | BEWIESEN | 15 | — | n.a. |
| §2 | 9-Bit-Gesetz zertifiziert Kompatibilität eines festen Paares (c_A,c_B), nicht Färbbarkeit von A∪B; Randprofile bis 3^{w−1}; Weite w = Θ(N) auf Expandern | BEWIESEN (Klassifikation) | 19–22 | — | n.a. |
| §2 Z.3 | Ausschluss alternativer Teilfärbungen: Π-Aussage; unter P = NP kompakte D_U-Zertifikate i. o. ausgeschlossen; unbedingt | OFFEN ((B)) | 22 | — | n.a. |

- Schranken: Prüfkosten ≤ 9·poly(L)+O(1) (unter P = NP, kompakte Färbungen); Randprofile ≤ 3^{w−1}.
- Gegenbeispiele/Zählung: 15 minimale inkompatible Muster (3+3+9); Tabelle über 512 Matrizen.
- Korrekturen: keine. Verweise: Vorgänger T215/T221 (Weite), T237; Nachfolger T240.

## T240 — Clocked control model, unreached code, backward observations
Datei: `/root/fruits/research/PNP-001/theory/T240-clocked-control-model-unreached-code-backward-observations-2026-12-01.md` (31 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | Modell T = 2^m, Zustände (t,pc,bit); 2-Bit: 4 Codes, 30 Zustände, 6 Adressbits; 4-Bit: 16 Codes, 136 Zustände, 8 Adressbits | VERIFIED-Skript (REPRODUCED) | 11 | — | decide |
| §1 Z.2 | Prädikate bis 4 Gatter: 6 170 (m = 2), 44 790 (m = 4) | VERIFIED-Skript | 12 | — | decide |
| §1 Z.3 | 9 abgelehnte Diagonaleingaben bei m = 4; punktweise ≤ 4 Gatter: 0000, 0100, 0111; global ≤ 4: 0000 (">4" nur Untergrenzen) | VERIFIED-Skript | 13 | — | decide |
| §1 Z.4 | Unerreichter Code ändert Zeugengröße: 0000 und 1100 gleicher Start/Pfad, punktweise 4 vs > 4 | BESTÄTIGT (Paar) | 14 | — | decide |
| §1 Z.5 | Ψ_{k,r} = Φ_k ⊕ (ψ_0..ψ_r), ψ_j = [v ∉ B^{(j)}], d_{k,r} = Σ_{j≤k} C(a,j)+r+1 | BEWIESEN (T237 mit Zusatzkoordinaten) | 15 | — | n.a. |
| §2 | Rückwärtshülle B^{(j)} saturiert nach 1–4 Schritten (alle 9 Codes); Gatterstufe der größten Invariante ¬Pre*(B): 4 für 0000, > 4 für die anderen 8; ψ_0 = ¬B kostet 2 | VERIFIED-Skript (eigene Erweiterung) | 19–21 | — | decide |
| §3 Z.1 | ψ_∞ = ¬Pre*(B) allein trennt, wenn Start sicher; kompaktes ψ_∞ ist (B) selbst | BEWIESEN / OFFEN (kompakt: unter P = NP i. o. ausgeschlossen) | 25 | — | n.a. |
| §3 Z.2 | Standard-Reparatur relative Induktion (IC3/PDR) | EXTERN (aus Gedächtnis) | 26 | — | n.a. |

- Schranken: nur Gatterbudget ≤ 4; keine Asymptotik. Verweise: Vorgänger T237, T239; Nachfolger T241, T242, T243.
- Gegenbeispiele: Paar 0000/1100. Korrekturen: keine.
- Zählgesetze/Tabellen: Prädikatezahlen 6 170 / 44 790 (Zusammensetzung 8+33+165+899+5065 bzw. 10+60+464+4122+40134 laut Bericht).

## T241 — Minimal causal cell witnesses, enumeration
Datei: `/root/fruits/research/PNP-001/theory/T241-minimal-causal-cell-witnesses-enumeration-2026-12-01.md` (27 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | Hinreichende Fenster-Teilmengen J: ∀z ∈ Σ³: z_J = c_J ⇒ f(z) = f(c); exakte Elimination | BEWIESEN (Definition) | 11 | — | kurz |
| §1 Z.2 | C(t,S) = \|S\| + min_{J_p} C(t−1, ∪_p J_{t,p}), C(0,S) = \|S\|: exaktes Optimum in der Klasse „fester Symbol oder Σ“ | BEWIESEN | 12 | — | n.a. |
| §1 Z.3 | 36 Ein-Zustands- + 10 000 Zwei-Zustands-Maschinen, T = 16; 1 528 akzeptierend (6+1 522); 0 Abweichungen unabhängiger Simulator | VERIFIED-Skript | 13 | — | decide |
| §1 Z.4 | Zwei-Zustands-Tabelle (Zeit: Anzahl, Kegel, min–max Zeuge): 1: 1000, 4, 2 · 2: 400, 9, 4–5 · 3: 80, 16, 6–9 · 4: 28, 25, 11–14 · 5: 4, 36, 18–23 · 6: 10, 49, 25–33 | VERIFIED-Skript | 14 | — | decide |
| §1 Z.5 | Gesamt 10 214 Kegelzellen → 5 000 Zeugenzellen (−51.05 %) | WIDERLEGT/korrigiert: Lauf liefert 4 966 Zeugenzellen (−51.38 %); Kegelsumme 10 214 bestätigt | 15 | — | decide |
| §1 Z.6 | R(t,p) = {c_{t,p}} auf W, Σ sonst: korrekte T238-Zellrelation für die Accept-Seite; Polarität D_U(⟨i,y⟩) = 0 ⇔ M_i akzeptiert | BEWIESEN | 16 | — | kurz |
| §2 | Konstantfaktor-Ersparnis (~½ Kegel); \|W\| ≥ t+1 (Kopfkette); explizite Zeugen für Läufe 2^{Θ(n²)} sind 2^{Θ(n²)}; Rest = Kompaktheit s(n) = 2^{o(n²)} uniform für D_U ist (B) | BEWIESEN / OFFEN ((B)) | 20–21 | — | n.a. |

- Schranken: |W| ≥ t+1; explizit 2^{Θ(n²)}. Gegenbeispiele: keine.
- Korrekturen: Summe 5 000 → 4 966 (−51.05 % → −51.38 %), Owner-Zahl, Z. 15.
- Zählgesetze/Tabellen: Zeit-Tabelle (s. o.), Summe 2000+1672+576+350+82+286 = 4 966 Zeugenzellen.
- Verweise: Vorgänger T238, T240, T220 (Flow-Zeuge), T155 C1, T215; Nachfolger T243.

## T242 — Support law, exact monomial closure
Datei: `/root/fruits/research/PNP-001/theory/T242-support-law-exact-monomial-closure-2026-12-01.md` (27 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | T240-Modell (m = 4, 9 abgelehnte Codes): Ordnung 1 (d = 9) trennt 7/9, Ordnung 2 (d = 37) und 3 (d = 93) 9/9; Hüllen = erreichbare Mengen | VERIFIED-Skript (REPRODUCED exakt) | 11 | — | decide |
| §1 Z.2 | Trägergesetz: nichtnulles w auf {0,1}^a mit allen Momenten bis Ordnung k gleich 0 hat \|supp w\| ≥ 2^{k+1} | BEWIESEN (Induktion) | 12 | — | schwer |
| §1 Z.3 | r+1 < 2^{k+1} ⇒ I_k = R | BEWIESEN | 13 | — | schwer |
| §1 Z.4 | Scharf: (k+1)-Würfel minus ein Punkt, w = (−1)^{\|x\|} | BEWIESEN + VERIFIED-Skript (k = 0..3) | 14 | — | decide |
| §1 Z.5 | K = r−1 unter derselben Bedingung | BEWIESEN (matcht alle 9 Läufe) | 15 | — | kurz |
| §1 Prior | Reed–Muller-Mindestabstand (Dual von RM(k,a) hat Abstand 2^{k+1}) | EXTERN (aus Gedächtnis) | 17 | — | n.a. |
| §2 | Exakter Bereich = Memorierung (K = r−1, keine Kompression); für D_U r bis 2^{Θ(n²)}, d_k ≥ 2^{Θ(n²)}, K = 2^{Θ(n²)} oberhalb Diagonalschranke; subdiagonal braucht r ≫ d_k: (B) | BEWIESEN / OFFEN | 21–23 | — | n.a. |

- Schranken: |supp w| ≥ 2^{k+1}; exakt für r+1 < 2^{k+1}, K = r−1; für D_U d_k ≥ 2^{Θ(n²)}.
- Gegenbeispiele: (k+1)-Würfel minus Punkt (Schärfe). Korrekturen: keine.
- Verweise: Vorgänger T240, T230, T234/T237 (Leck-Lemma); Nachfolger T243, T244.

## T243 — Symbol-set cell certificates on the T240/T241 machine class
Datei: `/root/fruits/research/PNP-001/theory/T243-symbol-set-cell-certificates-2026-12-01.md` (49 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | Zertifikatklasse: Träger W im Lichtkegel der akzeptierenden Kopfzelle, Zellen außerhalb W tragen Σ; Bild-Nehmen o. B. d. A.; exakt innerhalb der Klasse | BEWIESEN (Definition + Argument) | 11–13 | — | n.a. |
| §2 Tab. | t = 1..6 (Maschinen/T241-\|W\|/Symbolmenge-\|W\|/verbessert): 1000/2000/2000/0; 400/1672/1672/0; 80/576/538/24; 28/350/279/28; 4/82/64/4; 10/286/205/10; Σ 1522/4966/4758/66 (t ≤ 3 optimal, t ≥ 4 Obergrenze) | VERIFIED-Skript (0 Abweichungen vom Owner-Lauf) | 17–25 | — | decide |
| §2 Z.1 | Ersparnis 4.2 % gesamt; je t ≥ 3: 6.6 %, 20.3 %, 22.0 %, 28.3 % (t ≥ 4 Untergrenzen, greedy 12 Ordnungen) | VERIFIED-Skript | 27 | — | decide |
| §2 Z.2 | Ziel „accept“ schlägt nie Ziel „exact“ | VERIFIED-Skript | 28 | — | n.a. |
| §3 | In der Symbolmengen-Klasse enthält jede Reihe 0..t eine eingeschränkte Zelle, \|W\| ≥ t+1 (Kopfloses Symbol (b,−1) trägt kein Accept-Tag) | BEWIESEN + VERIFIED-Skript (1480 Zertifikate, 0 Verletzungen; Minima 2, 4, 6 für t = 1, 2, 3) | 31–37 | — | schwer |
| §4 | Symbolmengen = zellweise Relationen R(t,p) von T238 im Kausalkegel; schlagen Einzelsymbole ab t = 3; Wachstum nur bis t ≤ 6, keine Ordnung ablesbar; explizit 2^{Θ(n²)}; subdiagonal braucht succinct W,R = (B) | BEWIESEN / OFFEN | 41–43 | — | n.a. |

- Schranken: |W| ≥ t+1; Ersparnis 28.3 % bei t = 6 (t ≤ 6 nur). Korrekturen: keine; Summen konsistent mit T241 (4 966).
- Verweise: Vorgänger T241, T240, T238, T220 (Flow-vs-Potential-Lücke), T183.65; Nachfolger T244.

## T244 — Time compression by sparse nonlinear residuals
Datei: `/root/fruits/research/PNP-001/theory/T244-sparse-nonlinear-residual-time-compression-2026-12-01.md` (42 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | x_{t+1} = A x_t + E_t ⇒ x_T = A^T x_0 + Σ_t A^{T−1−t} E_t über F₂ | BEWIESEN (Variation der Konstanten) | 13 | — | kurz |
| §1 Z.2 | A(z)^{2^j} = A(z^{2^j}); einzelner Koeffizient von A(z)^T per Übertrag-DP in O(log T) Schritten; 34 840 Koeffizientenprüfungen, 0 Abweichungen; T = 2^1000 Stichproben | BEWIESEN + VERIFIED-Skript (bekannt: Lucas, additive CA) | 14 | — | schwer |
| §1 Z.3 | 128 Regeln mit F(0)=0, 8 lineare Basen, 64 Schritte, 2 560 Rekonstruktionen; Histogramm (0:75, 1:8, 6:1, …) | VERIFIED-Skript (REPRODUCED, 0 Abweichungen) | 15 | — | n.a. |
| §1 Z.4 | Tabelle (18, 30, 90, 110, 126, 150, 254) | VERIFIED-Skript (REPRODUCED exakt) | 16 | — | n.a. |
| §1 Z.5 | Regel 126, Basis l+r (Regel 90): E = (l+c)(c+r); Ereignisse bei t_j = 2^j − 2, p = 0; t < 1024 (10 Ereignisse), Closed Form 4 355 Zellen, Stichprobe t = 2^100 − 1 | VERIFIED-Skript (REPRODUCED t < 1024) | 17 | — | n.a. |
| §1 Z.6 | Allgemeiner Beweis des Ereignisgesetzes | CLAIMED (Skizze; Schlüsselschritt geprüft: (1+z)(z+z^{-1})^s = z^{-s}(1+z)(1+z²)^s) | 18 | — | schwer |
| §1 Z.7 | q(T) = ⌊log₂(T+1)⌋ Ereignisse vor T; T = 2^{n²} ⇒ q = n²; Zelle in O(log² T) Übertragsschritten | BESTÄTIGT (folgt aus dem Gesetz, daher so unbewiesen wie Z.6) | 19 | — | n.a. |
| §1 Z.8 | Unter P=NP: Residuen chronologisch via Präfixanfragen, C ≤ (q+1)·poly(q+n+log T) | BEWIESEN | 20 | — | n.a. |
| §2 Z.1 | „75 Regeln brauchen kein Residuum“ ist Eigenschaft der Ein-Seed-Eingabe, nicht der Regel; Regel 18: q = 0 aus einem Seed bis T = 256, aber q = 114/152/212 bei T = 32/64/128 aus zufälliger 41-Zellen-Reihe | WIDERLEGT (Owner-Deutung „75 Regeln brauchen kein Residuum“ als Regel-Eigenschaft); Korrektur | 24 | — | n.a. |
| §2 Z.2 | Universelle/chaotische Regeln komprimieren nicht: Regel 30 q = 1 039/4 131/16 548, Regel 110 q = 335/1 278/5 093 bei T = 64/128/256, Faktor ≈ 4 pro Verdopplung, q = Θ(T²) | VERIFIED-Skript (Evidenz; Gesetz nur extrapoliert) | 25 | — | n.a. |
| §3 | Für D_U: Residualliste mit q(n) = 2^{o(n²)} ⇒ unbedingt D_U ∈ Σ₂TIME(2^{o(n²)}); unter P=NP D_U ∈ DTIME(2^{o(n²)}), Widerspruch zur Hierarchie; also (B); unter P=NP i. o. falsch (T183.65); unbedingt | OFFEN (Teil BEWIESEN) | 30–34 | — | n.a. |

- Schranken: q(T) = ⌊log₂(T+1)⌋ nur für Regel 126 (Einzel-Seed, Basis Regel 90, behauptet); q = Θ(T²) für Regeln 30/110.
- Korrekturen: „q = 0“ ist eingabespezifisch; universelle Regeln q = Θ(T²) (Z. 24–25; Verweis Owner-Behauptung).
- Gegenbeispiele: Regel 18 mit Zufallszeile; Regeln 30/110. Verweise: Vorgänger T243, T242 (dort Kompression unecht, hier real); Nachfolger T245.

## T245 — Last-write event algebra: elimination of the tape history
Datei: `/root/fruits/research/PNP-001/theory/T245-last-write-event-algebra-tape-history-elimination-2026-12-01.md` (36 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | Lauf als Ereignisfolge J(t) = (p_t,q_t,a_t,b_t,d_t); c(t,p) = b_{u(t,p)} mit u = letzter Besuch, sonst c(0,p) | BEWIESEN | 11 | — | kurz |
| §1 Z.2 | Gesetz A (kein früherer Write ⇒ a_t = c(0,p_t)) + Gesetz B (abweichender früherer Write ⇒ späteres Überschreiben) notwendig und hinreichend für Lesekonsistenz | BEWIESEN + VERIFIED-Skript (300/300 wahre Läufe; 12 000 Korruptionen) | 12 | — | schwer |
| §1 Z.3 | Mit δ(q_t,a_t) = (q_{t+1},b_t,d_t), p_{t+1} = p_t + d_t, Start/Accept ist der Lauf bestimmt (alle ∀t, lokal) | BEWIESEN | 13 | — | kurz |
| §1 Z.4 | Zeitadressen O(n²) Bit (T = n·2^{n²}) | BEWIESEN | 14 | — | kurz |
| §1 Z.5 | Konsistenzprüfung eines Schaltkreises J der Größe s ist ∀t,u ∃v, Π₂ in s+n² | BEWIESEN (Präzision: Π₁ mit Pointer-Schaltkreis L) | 15, 21 | — | n.a. |
| §1 Z.6 | Unter P=NP: C_{D_U} = poly(s(n)+n²); s(n) = 2^{o(n²)} unbedingt ⇒ Widerspruch (∃J ∀∃ ist Σ₃) | BEWIESEN (Implikation; Prämisse offen) | 16 | — | n.a. |
| §1 Z.7 | Unter P=NP Ereignisdarstellung ≡ kompaktes Tableau bis auf Polynom | BEWIESEN | 17 | — | n.a. |
| §2 | Ereigniszahl nicht komprimiert (genau T Ereignisse); nur die Erzeugungsregel muss klein sein; unbedingt nicht äquivalent zu Tableau-Schaltkreis | BEWIESEN / OFFEN | 21–23 | — | n.a. |
| §2 Prior | Offline-Memory-Checking (Blum et al. 1991), Gurevich–Shelah 1989, Robson 1991 | EXTERN (aus Gedächtnis) | 24 | — | n.a. |
| §3 | s(n) = 2^{o(n²)} für alle akzeptierenden D_U-Läufe = (B): unbedingt D_U-Accept-Seite in Σ₂TIME(2^{o(n²)}); unter P=NP i. o. falsch (T183.65); Methode relativiert (Cor 190.3) | OFFEN | 28–30 | — | n.a. |

- Schranken: Zeitadressen O(n²) Bit; Konsistenzprüfung Π₂ (Π₁ mit Pointer). Gegenbeispiele: keine. Korrekturen: Präzision Π₁/Π₂ (Z. 21), keine Rücknahme.
- Verweise: Vorgänger T244, T241, T238; Nachfolger T246, T247.

## T246 — Control trace, reset and parity: elimination of the read symbols
Datei: `/root/fruits/research/PNP-001/theory/T246-control-trace-reset-parity-read-elimination-2026-12-01.md` (54 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | Kontrollspur K(t) = (p_t,q_t,q_{t+1},d_t); partielle Symbolabbildung g_t(a) = b ⇔ δ(q_t,a) = (q_{t+1},b,d_t) | BEWIESEN (Definition) | 11 | — | kurz |
| §1 Z.2 | Genau 9 partielle Abbildungen auf {0,1} (3² partielle Funktionen) | BEWIESEN | 12 | — | decide |
| §1 Z.3 | Klassen: Identität, Negation, Reset (konstant oder bedingt) | BEWIESEN | 13 | — | decide |
| §1 Z.4 | a_t = b_{r(t)} ⊕ (Parität der NOT-Ereignisse bei p_t nach dem letzten Reset r(t)), sonst Anfangsinhalt | BEWIESEN + VERIFIED-Skript (0 Fehler über alle Lesevorgänge der 1 522 Läufe) | 14 | — | kurz |
| §1 Z.5 | 1 522 Läufe, 1 494 ohne NOT-Ereignis, 28 mit | VERIFIED-Skript | 15 | — | decide |
| §1 Z.6 | 24 552 korrumpierte Kontrollspuren, 0 unentdeckt | VERIFIED-Skript | 16 | — | n.a. |
| §1 Z.7 | Formel/Schaltkreis-Tabelle (1 032 → 937; 352 → 257, −26.99 % für t = 4..6; DAG-Summen 0/400/280/92/36/129 vs 0/400/280/128/49/175) | VERIFIED-Skript (REPRODUCED; DAG = Obergrenzen) | 17 | — | n.a. |
| §1 Z.8 | Ohne NOT: Konsistenz nur ∃/∀, keine Zählung (Π₁ mit Zeiger auf letzten Reset) | BEWIESEN | 18 | — | n.a. |
| §1 Z.9 | Mit q_NOT NOT-Ereignissen via wiederholter NP-Anfragen: C ≤ (q_NOT+1)·poly(s_K+n²) | BEWIESEN, präzisiert zu poly(s_K+n²+q_NOT·n²) | 19 | — | n.a. |
| §2 | Nur 6 der 28 Läufe nutzen die Parität; Parität kein Zählhindernis dank Zeugenbit π; Totale Abbildungen tragen keinen Lesezwang (4 von 9 Abbildungen bedingt) | BEWIESEN / VERIFIED-Skript | 23–25 | — | decide |
| §2a | Fairer Vergleich (DAG): K 92/36/129 (Σ t ≥ 4: 257), K+r+π 118/44/153 (315), J+L 128/49/175 (352); Ersparnis 352 → 315 = −10.5 % (nicht −27 %) | VERIFIED-Skript (korrigiert Owner-Zahl −27 %) | 29–38 | — | n.a. |
| §3 Z.1 | Früher: „unter P=NP: s_J ≤ poly(s_K+n²)“ | WIDERLEGT/zurückgenommen (Owner-Korrektur 2026-12-01, akzeptiert): Parität über exponentiellen Bereich ist ⊕-Zählung | 42 | — | n.a. |
| §3 Z.2 | Korrigiert: unbedingt s_J ≤ poly(s_K+s_r+s_π+n²); unter P=NP s_J ≤ poly(s_K+n²) nur ohne NOT-Ereignisse; sonst (q_NOT+1)·poly(…) | BEWIESEN | 43–45 | — | n.a. |
| §3 Z.3 | s_K(n) = 2^{o(n²)} für alle D_U-Läufe = (B) (Σ₂ mit π); unter P=NP i. o. falsch (T183.65) | OFFEN | 47 | — | n.a. |
| §3 Z.4 | Gemessene Gattersparnis −27 % (t = 4..6) | CLAIMED (Owner, nicht reproduziert; fairer Vergleich siehe §2a) | 48 | — | n.a. |

- Schranken: s_J ≤ poly(s_K+s_r+s_π+n²) unbedingt; Konsistenz Π₁ mit Zeigern r, π.
- Korrekturen/Rücknahmen: „s_J ≤ poly(s_K+n²) unter P=NP“ (Owner, Z. 42; betrifft frühere Zeile derselben Berichtslinie T245/T246); −27 % → −10.5 % (Z. 38).
- Zählgesetze: 9 partielle Abbildungen; 1 522 / 1 494 / 28 Läufe; DAG-Tabelle (s. o.).
- Verweise: Vorgänger T245, T241; Nachfolger T247, T248, T249.

## T247 — Interval composition: the 9-element partial-map monoid
Datei: `/root/fruits/research/PNP-001/theory/T247-interval-composition-partial-map-monoid-2026-12-01.md` (46 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | Die 9 partiellen Abbildungen {0,1} ⇀ {0,1} bilden ein Monoid unter Komposition | BEWIESEN + VERIFIED-Skript (Abschluss, Assoziativität über alle 9³ Tripel) | 11 | — | decide |
| §1 Z.2 | G_{u,v,p} = G_{m,v,p} ∘ G_{u,m,p} | BEWIESEN | 12 | — | kurz |
| §1 Z.3 | Ein Intervallergebnis = 4 Bit, unabhängig von der Intervalllänge (9 Elemente) | BEWIESEN | 13 | — | decide |
| §1 Z.4 | Rekonstruktion aus erstem Read a, letztem Write b und erster nicht-bijektiver Abbildung | BEWIESEN | 14 | — | decide |
| §1 Z.5 | 1 522 Läufe, 24 552 korrumpierte Spuren, 0 unentdeckt (zweifach reproduziert) | VERIFIED-Skript | 15 | — | n.a. |
| §1 Z.6 | 2 412 Besuchsintervalle, 3 110 Paare; max. Besuche/Resets je Zelle 1,1,2,2,3,3 für t = 1..6 | VERIFIED-Skript | 16–17 | — | decide |
| §1 Z.7 | Drei Gesetze (Blatt, dyadische Komposition, Wurzel definiert bei c(0,p)) mit korrektem K notwendig und hinreichend | BEWIESEN | 18 | — | kurz |
| §1 Z.8 | Zertifikat ∃K,G ∀j,i,p,t: Π₁-Prüfung, Σ₂-Suche | BEWIESEN | 19 | — | n.a. |
| §1 Z.9 | G → Lesevorgänge: a_t = G_{[0,t),p_t}(c₀) via ≤ log T dyadische Stücke; unbedingt s_J ≤ poly(s_K+s_G+n²) | BEWIESEN | 20 | — | n.a. |
| §1 Z.10 | Unter P=NP G aus kompaktem Ereigniskreis J durch Existenzanfragen | BEWIESEN | 21 | — | n.a. |
| §2 Z.1 | Paritätshindernis nur verschoben (Gruppe Z₂ = {id, NOT} im Monoid; Wortproblem aperiodisch → AC⁰, mit Z₂ braucht Parität: Barrington–Thérien 1988) | BEWIESEN / EXTERN (Literatur) | 25–26 | — | n.a. |
| §2 Z.3 | s_G ist neue Größe; Gewinn gegenüber T246 ist Einheitlichkeit, keine bewiesene Größenreduktion | unklar/OFFEN (keine Größenmessung) | 27 | — | n.a. |
| §3 | s_K+s_G = 2^{o(n²)} für alle D_U-Läufe = (B) (Σ₂); unter P=NP i. o. falsch (T183.65) | OFFEN | 31 | — | n.a. |
| §4 | Wurzeltypen über 2 062 Zellen: {0↦0} 1 482, bedingt {1↦…} 340, id 166, const 52, NOT 22 — Netto-Parität nur auf 22 Zellen nichttrivial | VERIFIED-Skript — **spätere Korrektur durch T248** (Z. 37, siehe dort) | 37 | — | decide |

- Schranken: s_J ≤ poly(s_K+s_G+n²) unbedingt. Korrekturen: Aussage „nur auf den 22 NOT-Wurzelzellen wirkt Z₂“ wird durch T248 korrigiert (versteckte NOT-Effekte in 6 Besuchsworten).
- Gegenbeispiele: keine. Verweise: Vorgänger T246, T245; Nachfolger T248, T249.

## T248 — Guarded symbol-bit certificate
Datei: `/root/fruits/research/PNP-001/theory/T248-guarded-symbol-bit-certificate-2026-12-01.md` (47 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | Zeuge β_t = geschriebenes Symbol, nur bei bijektiven Ereignissen (id, NOT) relevant; bedingte/konstante Ereignisse legen (A_t,B_t) aus K fest; leere Abbildung ungültig | BEWIESEN (Deskriptortabelle) | 13 | — | decide |
| §1 Z.2 | Akzeptierende Kontrollspur gültig ⇔ ∃β erfüllt Gesetze A/B von T245 auf (A,B) | BEWIESEN (Induktion) | 14 | — | kurz |
| §1 Z.3 | 1 522 Läufe; 5 456 β-Zuweisungen (5 120 akzeptiert) korrekt klassifiziert; 196/196 relevante Bitflips, 24 552/24 552 Kontrollmutationen (∀β) erkannt | VERIFIED-Skript | 15 | — | n.a. |
| §1 Z.4 | Gatter-Tabelle: K 937, J+L 1 032, J 984, K+β 939; lange Läufe (t ≥ 4) K 257, K+β 259, J 304, J+L 352 | VERIFIED-Skript (Owner-Metrik, DAG-Obergrenzen) | 16 | — | n.a. |
| §1 Z.5 | 6 Besuchsworte enthalten NOT mit Nicht-NOT-Wurzel, in 4 entscheidet ungerade NOT-Parität einen späteren geschützten Übergang, z. B. (1↦0)∘NOT = (0↦0) | VERIFIED-Skript; **korrigiert T247** (Z. 37 dort) | 17 | — | decide |
| §1 Z.6 | Unter P=NP: C_{D_U} ≤ poly(s_K+s_β+n²) (∃K,β ∀t,u ∃v ist Σ₃) | BEWIESEN (Implikation) | 18 | — | n.a. |
| §2 | Gleicher-Quantor-Vergleich: J+L (Π₁) 352; K+β+L (Π₁) 319; K+r+π (Π₁, T246) 315; J (Π₂) 304; K+β (Π₂) 259; Π₂: 304 → 259 = −14.8 %; Π₁: 319 ≈ 315 | VERIFIED-Skript (korrigiert Owner-Vergleich −17.8 % gegen 315) | 24–34 | — | n.a. |
| §3 | s_K+s_β = 2^{o(n²)} = (B); β entfernt Parität aus Verifikation/Entscheidung; ob β auf universellen Läufen kleinen Schaltkreis hat: offen; Gewinne Konstantfaktoren bei Läufen ≤ 6 | OFFEN | 38–40 | — | n.a. |

- Schranken: C ≤ poly(s_K+s_β+n²) unter P=NP. Korrekturen: korrigiert T247 (Z-Wurzel-Aussage); Vergleich −17.8 % → −14.8 % (Π₂)/≈0 % (Π₁) (Z. 32–33).
- Gegenbeispiele: Besuchsworte mit NOT und Nicht-NOT-Wurzel (6, davon 4 entscheidend). Verweise: Vorgänger T246, T247; Nachfolger T249.

## T249 — Universal simulator, event algebra, IKW/algebrization
Datei: `/root/fruits/research/PNP-001/theory/T249-universal-simulator-event-algebra-ikw-algebrization-2026-12-01.md` (47 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §A Z.1 | U echte Ein-Band-TM (24 Zustände, 18 Symbole); alle 1 522 akzeptierenden T241-Programme simuliert, U akzeptiert jedes, simulierte Schrittzahl = direkte Lauflänge | VERIFIED-Skript | 9–10 | — | n.a. |
| §A Tab. | U-Schritte 101 150 gesamt (id 91 512; cond 6 696; const 2 232; other 710; zellenändernd 1 420) | VERIFIED-Skript | 12–20 | — | n.a. |
| §A Z.2 | 90.5 % von U's Ereignissen sind Scan-Identitäten (gesamter Simulationsoverhead) | VERIFIED-Skript (für dieses U) | 25 | — | n.a. |
| §A Z.3 | β (T248) überträgt nicht: 91.2 % der Ereignisse (91 512 id + 710 other) nötig vs 8.8 % bei direkten Läufen (196/2 232) | VERIFIED-Skript | 26 | — | n.a. |
| §A Z.4 | G (T247) überträgt: Identitäten verschwinden aus Intervallprodukten; nicht-identische Ereignisse 9 638 = 9.5 %, ≈ 4.3 je simuliertem Schritt | VERIFIED-Skript | 27 | — | n.a. |
| §A Z.5 | Offene Größe s_G bleibt; nichts Asymptotisches gemessen (≤ 6 Schritte) | OFFEN | 28 | — | n.a. |
| §B | (B) betrifft Verlaufsschaltkreise mit O(n²)-Bit-Eingaben; (B) ⇒ DTIME(n·2^{n²}) ⊆ MATIME(2^{o(n²)}) (BFL/BFNW-Muster); unter P=NP Widerspruch; kein MA-Zeithierarchiesatz bekannt | EXTERN (Literatur aus Gedächtnis); (B) OFFEN | 32–35 | — | n.a. |
| §C | Arithmetisierung von T247 (9-Elemente-Monoid als 4-Bit-Codes, Grad-konstante Polynomkomposition) besteht Relativierung, trifft Algebrisierung (Aaronson–Wigderson); (B)-Beweis braucht Schritt weder relativierend noch algebrisierend | EXTERN (aus Gedächtnis, NOT REVIEWED) | 39–41 | — | n.a. |

- Schranken: keine neuen. Gegenbeispiele: β überträgt nicht auf universelle Maschine U.
- Korrekturen: keine. Verweise: Vorgänger T247, T248, T241; Nachfolger T254 (Algebrisierung §7), T257 (Cor 257.1).

## T250 — nie angelegt
Keine Datei. Inventar (Z. 276): „Inhalt in T171 Thm 171.1, T199, T200, T251 (Chat 2026-12-01)“; Z. 19 „weder als Datei noch im Graph referenziert“.

## T251 — Canonical kernel, Nullstellensatz transfer (JOIN001)
Datei: `/root/fruits/research/PNP-001/theory/T251-canonical-kernel-nullstellensatz-transfer-2026-12-01.md` (46 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | Kanonische Koordinaten x_{v,0} = a_v, x_{v,1} = b_v, x_{v,2} = 1+a_v+b_v über F₂: Vertex-Exact-One reduziert exakt zu a_v b_v = 0; je Kante drei Bedingungen a_u a_v = 0, b_u b_v = 0, (1+a_u+b_u)(1+a_v+b_v) = 0; 2\|V\| Variablen = dim K_G (T174); Zertifikat 1 ∈ span{x^J f_i : \|J\| ≤ d} beweist UNSAT | BEWIESEN | 12–18 | — | kurz |
| §2 | ω ∈ F₄, 1+ω+ω² = 0, z_v = x_{v,0}+ωx_{v,1}+ω²x_{v,2}: z_v³+1 = a_v b_v; z_u²+z_uz_v+z_v² = Σ_c ω^{2c}x_{u,c}x_{v,c}; F₄ → F₂ linear ⇒ Grad-d-NulLA-Zertifikat ergibt Grad-d-kanonisches | BEWIESEN + VERIFIED-Skript (alle Booleschen Punkte) | 20–26 | — | kurz |
| §3 Tab. | Grötzsch/M(C7)/M(C9): 4-Konsistenz scheitert (k = 5), kanonisch Grad 1: 165/231/297 Terme; W3–W9 (ungerade): 27/75/105/135 Terme; W4, W6 (3-färbbar): keine; Moser-Spindel (7 Knoten, 11 Kanten): Grad 1 scheitert, Grad 2: 85 Terme | VERIFIED-Skript | 30–34 | — | n.a. |
| §3 Z.2 | Soundness: keine 3-färbbare Graphen (28+35 Stichproben) widerlegt; in 122 nicht 3-färbbaren Graphen widerlegen kanonischer Grad 1 und F₄-NulLA Grad 1 genau dieselben 121 | VERIFIED-Skript | 37–38 | — | n.a. |
| §3 Z.3 | Darstellung ändert den Grad: Boolesche Exact-One-Form mit expliziter linearer Vertexgleichung braucht Grad 2 wo kanonische Form Grad 1 | VERIFIED-Skript | 39 | — | n.a. |
| §3 Z.4 | Gradleiter: Moser-Spindel trennt Grad 1 von Grad 2; Kacheln und Algebra unvergleichbar (Grötzsch schlägt 4-Kacheln, Spindel schlägt Grad 1) | VERIFIED-Skript | 40 | — | n.a. |
| §4 | Identitäten, Transfer, Messungen „PROVED (computed)“; Neuheit des Transfers | BEWIESEN / EXTERN (Neuheit NOT REVIEWED) | 44 | — | n.a. |
| §4 Z.2 | „NulLA muss irgendwo scheitern, weil polynomial“ setzt P ≠ NP voraus, nicht verwendet; unbedingtes Scheitern braucht Gradschranken | OFFEN | 45 | — | n.a. |
| §4 Z.3 | Keine Schranke für Zeugengröße s(n) von D_U; P ≠ NP-Kette ruht auf (B) | OFFEN | 46 | — | n.a. |

- Schranken: Nullstellensatz-Grad 1/2 für gemessene Graphen (s. Tabelle); Gültigkeit nur gemessene Graphen.
- Gegenbeispiele: Moser-Spindel (Grad 1 scheitert, Grad 2 genügt). Korrekturen: keine.
- Zählgesetze: Terme 165/231/297; 27/75/105/135; 85; 121 von 122.
- Verweise: Vorgänger T174 (dim K_G), T199/T200 (Exact-One), NulLA (De Loera et al., EXTERN); Nachfolger T252, T253.

## T252 — Equality inheritance, quotient, copy-chain projection (JOIN002/003)
Datei: `/root/fruits/research/PNP-001/theory/T252-equality-inheritance-quotient-copy-chain-projection-2026-12-01.md` (35 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Z.1 | Regel: u, v nicht adjazent, beide adjazent zu beiden Enden einer Kante rs (Diamant) ⇒ c(u) = c(v); in kanon. Koordinaten a_u+a_v = 0 und b_u+b_v = 0 | BEWIESEN | 12 | — | kurz |
| §1 Z.2 | G/∼ (Gleichheiten kontrahiert): G 3-färbbar ⇔ G/∼ definiert (keine Schleife) und 3-färbbar | BEWIESEN + VERIFIED-Skript (alle 5-Knoten-Graphen: 1 024, 331 Kontraktionen; 6 Knoten: 32 768, 18 759; 0 Abweichungen) | 13–14 | — | schwer |
| §1 Z.3 | Grötzsch mit einem Split-Knoten (14 Knoten, 25 Kanten): 4-Konsistenz Fixpunkt ohne Widerspruch, kanon. Grad 1 scheitert; Quotient+Grad 1 widerlegt mit 141 Termen | VERIFIED-Skript | 15 | — | n.a. |
| §1 Z.4 | Moser-Spindel: zwei Diamanten c(0)=c(7), c(2)=c(7), Kante 02 wird Schleife ⇒ UNSAT allein durch Vererbung | VERIFIED-Skript | 16 | — | decide |
| §2 | Regel braucht Dreiecke; auf dreiecksfreien Graphen (Grötzsch, Mycielski) leer; 3-Färbbarkeit auf dreiecksfreien Graphen NP-vollständig (Maffray–Preissmann, EXTERN); Familie G_m zeigt nicht, dass D_U-Zweige diese Form haben | BEWIESEN / EXTERN | 20–23 | — | n.a. |
| §3 Z.1 | ∃a,b: (x+a+b=1) ∧ (y+a+b=1) ⇔ x = y über Booleschen Werten | BEWIESEN | 27 | — | decide |
| §3 Z.2 | Encoder fügt 2(3m−v) Hilfsvariablen/Zeilen hinzu: V = 9m−2v, M = 7m−2v; Projektion liefert genau (v,m); 24 Instanzen | VERIFIED-Skript | 28 | — | n.a. |
| §3 Z.3 | 80.76 % Elimination (143 549 → 27 617 bei 2^7 Zeitschritten) macht nur die Occurrence-Splitting des Encoders rückgängig (Identität per Konstruktion, keine Rechen-Reduktion); echte Gleichheitshülle auf Rohsystem entfernt nur 0.8 % (27 617 → 27 391), erkennt falsche Ausgabe nur bei 2^2 Schritten (2 von 24) | VERIFIED-Skript (Einordnung: kein Fortschritt) | 29–30 | — | n.a. |
| §3 Z.4 | Adresskarte poly(log T+n) = poly(n²) für reguläres lokales Tableau; Tableau-Constraints bleiben exponentiell viele | BEWIESEN | 31 | — | n.a. |
| §4 | Anwendung auf D_U: Lauf deckte Zähler-Maschine, nicht U | OFFEN (P ≠ NP-Kette ruht auf (B); OBL-Ω OFFEN) | 35 | — | n.a. |

- Schranken: V = 9m−2v, M = 7m−2v (Encoder-Zählgesetz). Gegenbeispiele: keine. Korrekturen: Einordnung der 80.76 % als Encoder-Rückgängigmachung (Z. 29).
- Zählgesetze/Tabellen: Exhaustiv-Check 5/6 Knoten; Grötzsch+Split 141 Terme. Prüf-Hash: Owner-Skript SHA-256 761ba682…e467 stimmt (Z. 5).
- Verweise: Vorgänger T251, T174; Nachfolger T253 (Quotient-Typen).

## T253 — Sufficient certificate bounds on Ω; scopes of Lemma K quotients; global ANF degree
Datei: `/root/fruits/research/PNP-001/theory/T253-sufficient-certificate-bounds-and-quotient-scopes-2026-12-01.md` (107 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 (Q1)–(Q4) | Quotient-Typen: (Q1) zeitunabhängige Beobachtungskongruenz — Lemma K bindet; (Q2) First-hit-erhaltend — nur falls als (Q1) realisiert; (Q3) zeitindizierte Entscheidungskongruenz — Lemma K gilt nicht (2 Klassen je Schicht genügen); (Q4) entscheidungserhaltende Transformation Ω→Ω′ — nicht abgedeckt | BEWIESEN (Klassifikation/Definition) | 13–20, 74 | — | n.a. |
| §1 Z.3 | Beschreibungsgröße von Partition/Transformation (nicht Klassenzahl) ist die beschränkte Größe für (Q3)/(Q4); (Q4) ohne billige Konstruktion | OFFEN | 21–23 | — | n.a. |
| §2 (i) | B_max = 2^{n²/(2α^k)}, α = a+δ ⇒ B_max^{α^k} = 2^{n²/2} < n·2^{n²}; Beispiel a=2, δ=0.1, k=2: 1/(2·4.41) = 0.113379 | BESTÄTIGT (Bericht: CHECKED/Reproduced; Rechnung) | 27–28 | — | decide |
| §2 (ii) | γ_{i,S} = ⊕_{U⊆S} C_i(1_U) = F₂-Möbius-Transformation, Involution | BESTÄTIGT + VERIFIED-Skript (anf_tableau.py) | 30 | — | kurz |
| §2 (iii) | Kostenzählung: B ≤ poly(n)·M(b,d); hinreichend α^k(log₂M+O(log n)) ≤ (1−γ)n² | BESTÄTIGT (hinreichende Bedingung) | 32–34 | — | n.a. |
| §2 (iv) | d ≤ n^{3/2}, b = poly(n) ⇒ log M ≤ d·log(eb/d) = O(n^{3/2}log n) = o(n²); b < 2d ⇒ log M ≤ b | BESTÄTIGT | 36–39 | — | kurz |
| §2 (v) | W_Ω(C) ≤ 2^{o(n²)} oder Schaltkreisgröße 2^{o(n²)} genügt | BESTÄTIGT | 41 | — | n.a. |
| §2 Scope | Alle nur hinreichend, keines notwendig; Lemma 183.34 gilt nicht (Klasse verlangt explizite ∃-Liste) | BEWIESEN (Scope) | 43–47 | — | n.a. |
| §3 Tab. | ANF-Grad der Tableau-Adressfunktion: Regel 110 (Ein-Seed) 0.90b–b; Regel 110 (zufällig) 0.88b–b; Regel 30 0.94b–b; Regel 90 (lokal Grad 1) = b; Binärzähler ≈ b/2+1; b = 8–18 | VERIFIED-Skript (nur berechnete Instanzen) | 55–61 | — | n.a. |
| §3 Z.1 | Niedriger lokaler Grad überträgt sich nicht auf globalen ANF-Grad (auch lineare Regel 90 hat vollen Grad b) | BEWIESEN (für berechnete Instanzen) + VERIFIED-Skript | 63–64 | — | n.a. |
| §3 Z.2 | Regel 90 hat poly(b)-Schaltkreis (Lucas: Zelle = [s gerade] ∧ [(s/2)&~t = 0], s = t+p−c), 0 Abweichungen w = 9, t < W/2 | VERIFIED-Skript | 65 | — | n.a. |
| §3 Z.3 | ANF-Grad/Träger überschätzen Komplexität; Quelle = Binäradressarithmetik (Überträge); sinnvolles Maß = Schaltkreis-/Auswertungskosten | VERIFIED-Skript (Messung auf Analoga; kein Beweis für D_U) | 66–69 | — | n.a. |
| §4 | Transfer „lokaler Ω-Grad ⇒ kleine globale Beschreibung von C“: scheitert für ANF-Maß bereits bei Regel 90; Schaltkreismaß ungetestet | OFFEN | 76–78 | — | n.a. |
| §5 Z.1 | Implizites Resolutionszertifikat (C,R): Φ_x = succincte CNF „M_i akzeptiert x in ≤ T Schritten“; D_U(x) = 1 ⇔ Φ_x unerfüllbar; Format ∃(C,R) ∀(i,ℓ) V | BESTÄTIGT (Definition) | 87–96 | — | n.a. |
| §5 Z.2 | Soundness (Induktion über i); Vollständigkeit mit Größe ≤ explizite Widerlegung 2^{O(n²)}; D_U ∈ Σ₂TIME(poly(S_Ω)) | BEWIESEN | 99–101 | — | n.a. |
| §5 Z.3 | Unter P=NP: S_Ω(x) ≥ 2^{n²/(c(a+δ)²)} für unendlich viele x mit D_U(x) = 1 | BEWIESEN (bedingte Folgerung, „real intermediate statement“) | 102 | — | n.a. |
| §5 Z.4 | Kanonische Widerlegung (Unit-Propagation) enthält das Tableau, \|C\| ≥ Tableau-Schaltkreisgröße (Meyer-Route); kleines S_Ω braucht nicht-Unit-Klauseln | BEWIESEN | 103 | — | n.a. |
| §5 Lit. | Krajíček 2004 „Implicit proofs“; Wang „Implicit Resolution“ (arXiv 1308.5608: EF-äquivalent für explizit gegebene Formeln) | EXTERN (nur Abstracts gelesen) | 104–106 | — | n.a. |
| §5 Z.6 | Konstruktion von (C,R) der Größe 2^{o(n²)} bzw. Konstant-Exponent-Ziel aus P=NP | OFFEN | 107 | — | n.a. |

- Schranken: B_max = 2^{n²/(2α^k)}; α^k(log₂M+O(log n)) ≤ (1−γ)n² (hinreichend); S_Ω ≥ 2^{n²/(c(a+δ)²)} i. o. unter P=NP.
- Gegenbeispiele/Messungen: ANF-Grad = b bei Regel 90 (obwohl lokal linear). Korrekturen: Formulierung „entscheidungskompatible Kongruenz“ war zu breit (Z. 20), Lemma K bindet (Q1).
- Zählgesetze: ANF-Tabelle (s. o.).
- Verweise: Vorgänger T186, T196, T181, T183 §34; Nachfolger T254.

## T254 — Implicit refutation format for D_U (soundness with extension, Σ₂ collapse exponent, diagonal completeness)
Datei: `/root/fruits/research/PNP-001/theory/T254-implicit-refutation-format-diagonal-completeness-2026-12-01.md` (262 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Thm 254.1 | Soundness: ∃(C,R)∀(i,j,ℓ) V = 1 ⇒ Φ_x unerfüllbar (Erweiterungsvariablen e_i ↔ u∧v, Frischheitsprüfung) | BEWIESEN | 31–39 | — | schwer |
| §2 Kosten | Matrixzeit Õ(\|C\|+\|R\|+n²); Format Σ₂; Vollständigkeit trivial S_Ω(x) ≤ 2^{O(n²)} | BEWIESEN | 41–43 | — | n.a. |
| §3 | Kollaps-Exponent c₂(a) = (a+δ)² für jedes δ > 0 (ohne quasi-lineare Reduktion (r·a+δ)²); mit B = 2^{εn²}: D_U ∈ DTIME(c'·2^{ε·c₂(a)·n²}); Diagonale widerspricht ⇔ ε·c₂(a) < 1 | BEWIESEN (eine Zutat aus Gedächtnis: Schnorr/Pippenger–Fischer) | 45–53 | — | n.a. |
| §4 | Schwächste Vollständigkeitsbedingung: Zeuge für M_k auf x_{k,n} der Länge L hat implizite Widerlegung der Größe ≤ B = L^{1/c₂}; entspricht T183 §32/Lemma 183.45 | BEWIESEN | 57–59 | — | n.a. |
| §4 Selbstbezug | Unter P=NP: dieses Format (wie jedes uniforme korrekte Format mit Budget 2^{o(n²)} fester Quantorentiefe) ist auf seiner eigenen Diagonale unvollständig (183.60) | BEWIESEN (unter P=NP; T183 Lemmas 183.59/183.60) | 60–64 | — | schwer |
| §4 Reading | Diagonale Vollständigkeit aus P=NP ableiten ⇔ ⊥ aus P=NP ableiten; Route nicht ausgeschlossen | OFFEN (T183 §43) | 65 | — | n.a. |
| §5 (a) | Trace-Refutation (Unit-Propagation): \|C\| ≥ K_lok(Lauf); unter P=NP K_lok(H_{k,n}) > B (183.59) — Konstruktion scheitert nachweislich unter P=NP | BEWIESEN (unter P=NP) | 69–73 | — | n.a. |
| §5 (b) | Semantische Widerlegung über A's Korrektheit: Rest-Verpflichtung ist G ⇔ ¬Prov_B(G) auf demselben Budget — liefert identisches Obligat | BEWIESEN (Scheiterstelle benannt) | 75–79 | — | n.a. |
| §5 (c) | Ω-Algebra als gemeinsame Extension-Definitionen: wieder uniform, korrekt, feste Tiefe ⇒ 183.60 unter P=NP | BEWIESEN (Scope Format-Kompressionen) | 81–85 | — | n.a. |
| §5 Status | Schritt 2 (kleine Beschreibungsschaltkreise auf der Diagonale) | OFFEN | 87 | — | n.a. |
| §6 Tab. | Ausschluss-Kandidaten: Lemma K (L(x) > ℓ i. o., unbedingt; P=NP ⇒ L(x) ≤ ℓ OFFEN), Diagonal-Unvollständigkeit (183.60), E ⊄ SIZE(2^n/(2n)) (183.75), voller ANF-Grad (T253) | OFFEN (je eine nicht abgeleitete Implikation) | 91–98 | — | n.a. |
| §7 | Format relativiert; relativ zu TQBF gilt P=NP, also gilt dort Diagonal-Unvollständigkeit; jeder Beweis von Schritt 2 braucht Fakt über unrelativisiertes Φ_x (Kandidaten: konstante Axiombreite; lokale Prüfbarkeit AIV) | BEWIESEN (Barriere); Nutzbarkeit OFFEN | 102–107 | — | n.a. |
| §8 | Status: (1) Soundness PROVED; (2) kleine Beschreibungsschaltkreise OFFEN; (3) einheitliche Verifikation PROVED; (4) bedingte det. Auswertung c₂ = (a+δ)² PROVED; (5) Widerspruch gegeben Schritt 2 PROVED (T183 §32). P ≠ NP nicht etabliert | BEWIESEN / OFFEN | 111–117 | — | n.a. |
| §9 Regel | Affine Kontraktion eines Blocks e ↔ (a∧b) bei hergeleiteter Ausschlussklausel: (0,0): e ↔ a⊕b⊕1; (0,1): e ↔ b; (1,0): e ↔ a; (1,1): e ↔ 0 | BEWIESEN (alle 4 Fälle per Wahrheitstafel) | 125–134 | — | decide |
| §9 (1)–(5) | Größenneutral je Block; Verifikationskosten formatabhängig (XOR-Regionen hart für Resolution, poly in ER/Frege, aus Gedächtnis); Ausschluss = eingeschränkte Widerlegung; Kontrolltest 256.16 | BEWIESEN / EXTERN | 138–142 | — | n.a. |
| §9 Comb. | „(4) × Q4 × clock“: Tiefe ≤ n² beschränkt Größe | WIDERLEGT/zurückgenommen (Owner §10.1): Tiefe ≠ Größe, 2^{n²+1}−1 Knoten | 148 | — | n.a. |
| §10 (1) | Rekursionstiefe ≠ Rekursionsgröße (zwei Teilinstanzen je Ebene über n² Ebenen: 2^{n²+1}−1 Knoten); korrigiert §9-Kombination | BEWIESEN (Korrektur) | 156 | — | kurz |
| §10 (2)–(3) | Affine Relationen R_{a,b}(u,v) abgeschlossen unter Komposition ∃v (Gauß); Größe O(d²) Bit, Komposition O(d³) | BEWIESEN | 157–158 | — | kurz |
| §10 (4) | „Soundness erzwingt nicht-volle Gatter“ (affine Hülle des Graphen von AND ist ganz F₂³) | WIDERLEGT (§10.4 widerlegt durch §14; gilt nur für ein einzelnes Gatter) | 159 | — | decide |
| §10 (5)–(6) | Extreme sind bekannte Resultate; einziges neue Objekt: zertifizierte affine Unterräume V_t (affine Invariante) | BEWIESEN / OFFEN | 160–164 | — | n.a. |
| §11 (1)–(6) | Restriktion kostet O(n²) Bit (L_k = L_0+O(kn²)); geführter Block R_i: G_i u = h_i, v = A_i u + b_i; Komposition A₂₁ = A₂A₁, b₂₁ = A₂b₁+b₂, G₂₁ = (G₁; G₂A₁), h₂₁ = (h₁; h₂−G₂b₁); k geteilte Definitionen: Speicher O(k(d²+n²+log k)), Kompositionskosten O(kd³) (SLP); Spur-Barriere; Untergrenze k ≥ F_m(w)/m (Faktorkomplexität); einziger Ausweg relational | BEWIESEN (algebra klassisch); Korrektur §14(5) | 174–179 | — | n.a. |
| §11 Comb. | „(4)×(6)×Universalität“ | WIDERLEGT/zurückgenommen (§14): „Full-Gate-Leaf“-Zweig stützte sich auf widerlegtes §10.4 | 186 | — | n.a. |
| §12 | Kleine Dimension ≠ kleiner Raum; Uhr b_i(t) = ⌊t/2^i⌋ mod 2, Überträge < 2T, Uhr geschlossen; adressierbare Invariante z_p(t,λ) = u(t,p)⊕Σ_j v(t,p,j)λ_j; Kombination §11(4)×(6) in beiden Fällen geschlossen: (a) H_t mit SLP-Beschreibung ⇒ Spur-Decoder ⇒ L4 (183.59); (b) sonst ∃(Decoder, Pivots) ∀ uniform, korrekt, feste Tiefe ⇒ L2 (183.60) | BEWIESEN; Hauptlinie „keine weiteren Missionen, die diese Verpflichtung neu formulieren“ | 193–204 | — | n.a. |
| §13 | Pivot-Parametrisierung V_t = u_t+B_tλ, λ′ = F(u_t+B_tλ)_{P_{t+1}}⊕(u_{t+1})_{P_{t+1}}; Dichotomie §12(4) trägt unverändert | BEWIESEN | 208–213 | — | n.a. |
| §14 (1)–(4) | c = ab, d = (1⊕a)b volle AND-Gatter mit c⊕d⊕b = 0 (widerlegt §10.4 jenseits eines Gatters); aff(graph F) = {(z, c+Lz+Qw)}, ℓᵀQ = 0 ⇔ ℓᵀF affin; Zeitverschobene Kompensation G∘F = 0 (strikt); Verlustraum U = im(L₂Q₁)+im(Q₂), r_loss = rank(L₂Q₁\|Q₂) | BEWIESEN | 220–223 | — | decide |
| §14 (5) | Ledger-Korrektur: L4 liefert k·d ≥ B^{1/O(1)} mit B = 2^{⌈n^{3/2}⌉} (183.59), d. h. 2^{Ω(n^{3/2})}, nicht 2^{Ω(n²)}; L3 braucht Q1-lineare Beobachtungsdarstellung | WIDERLEGT/korrigiert (k·d ≥ 2^{Ω(n²)} aus §11 → 2^{Ω(n^{3/2})}) | 224 | — | n.a. |
| §14 Open | Grad/Darstellungsgröße symbolischer Kompositionen wächst (Grad multipliziert sich je Ebene); keine P=NP-Schranke | OFFEN | 228 | — | n.a. |
| Lemma 254.2 | Hält M_x auf x nach t_h Schritten von D_U, so L(x) ≤ t_h+1 (a_{t+1} = a_t für t ≥ t_h) | BEWIESEN (unbedingt, jeder Körper); korrigiert §8-Wortlaut | 237–239 | — | kurz |
| Lemma 254.3 | Lemma K's i. o.-Schranke stammt von einer festen Maschine A_g (BM + 2g Schritte); r(g) = O(g²+g·poly(n)+M(g)log τ); Witness-Menge auf Level g ⊆ {x : A_g(x) ≠ D_U(x)} ⊆ {x : L(x) > g}; g < L(x*_{A_g}) ≤ r(g)+1 | BEWIESEN (unbedingt) | 241–245 | — | n.a. |
| Cor 254.4 | Unter P=NP: S_V hält in s(n) = 2^{o(n²)} D_U-Schritten; L(x*_{S_V}) ≤ s+1; Zeile „Lemma K × Suchversion M_k“ als Widerspruchskomponente | WIDERLEGT (REFUTED; Scope: Größe L auf x*_{S_V}) | 247–251 | — | n.a. |
| §15 Regel | Pair-Alignment: untere Schranke aus Hierarchieargument durch Maschine A lebt auf x*_A; obere auf x*_{S_V}; nur L2, L4 teilen Eingaben mit dem Sucher, fehlende obere Schranke = (W) (T257 §3); L2 ≠ L4 | BEWIESEN (abgeleitet) | 253–260 | — | n.a. |

- Schranken: c₂(a) = (a+δ)² (P=NP, SAT ∈ DTIME(m^a); Gültigkeit: Mehrband-TM, quasi-lineare Cook–Levin); Budget B = 2^{εn²}, Widerspruch ⇔ ε·c₂(a) < 1; Lemma 254.2: L(x) ≤ t_h+1; k·d ≥ 2^{Ω(n^{3/2})}.
- Gegenbeispiele: c = ab, d = (1⊕a)b (volle Gatter mit c⊕d⊕b = 0).
- Korrekturen/Rücknahmen: §9-Kombination (4)×Q4×clock (§10.1); §10.4 (§14); §11-Kombination (§14); §11 k·d-Schranke (§14(5)); Wortlaut §8 (Lemma 254.2); Lemma-K-Zeile (Cor 254.4 REFUTED).
- Verweise: Vorgänger T183 (§31/32/37/43; 183.45, 183.58–183.60, 183.65, 183.75), T117, T128, T186, T196, T253, T255; Nachfolger T256 (f*), T257 (Synthese, (W)).
- DO-NOT-RE-ATTACK-Vermerk: „No further missions that restate this obligation“ (§12 Z. 203); „Do not pursue“-artige Schlussfolgerung für festes Format (jedes getestete Format trifft L2 auf eigener Diagonale).

## T255 — Recovered solver fragments of missions 26/27, checked
Datei: `/root/fruits/research/PNP-001/theory/T255-recovered-mission-26-27-fragments-assessed-2026-12-01.md` (28 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Zeile 1 | Explizite Lokal-Constraint-Kodierung eines L-Zellen-Tableausegments hat Größe m = Θ(L); eine SAT-Entscheidung O(L^a); Suche-zu-Entscheidung O(m^{a+1}) | BEWIESEN (Standard-Selbstreduktion) | 9 | — | n.a. |
| Zeile 2 | Ein Decoder, der ein L-Symbol-Segment explizit schreiben muss, braucht Ω(L) Schritte | BEWIESEN (explizites Ausgabemodell) | 10 | — | n.a. |
| Zeile 3 | m = Ω(L^ρ) gibt nur Ω(L^ρ); O(m^a) ist obere, keine untere Schranke | BEWIESEN (trivial); Impossibilitätstest abgelehnt | 11 | — | n.a. |
| Zeile 4 | D_U ∉ DTIME(2^{n²/2}) ⇒ D_U ∉ DTIME(2^{o(n²)}); D_U ∈ Σ_kE ⇒ P ≠ NP; unter P=NP Σ_kTIME(2^{cn}) ⊆ DTIME(2^{c(a+δ)^k n}) | BEWIESEN (bedingt auf Hierarchie-Prämisse) | 12 | — | n.a. |
| Zeile 5 | Σ_kTIME^A(2^{O(n)}) ⊆ DSPACE^A(2^{O(n)}); für A = TQBF: Σ_kE^A ⊆ E^A (Relativierungsbarriere) | BEWIESEN im Umriss (Orakeldefinitionen aus Gedächtnis) | 13 | — | n.a. |
| Zeile 6 | Koordinate s = ⌈log₂t⌉ allein definiert keine Spur-Konkatenation (Offsets verloren) | WIDERLEGT (Vorschlag wie formuliert) | 14 | — | n.a. |
| Nicht bewertet | Verlorene Reste der CUT-Ausgaben, LSD-Hypothesen (alle OFFEN, im Evidenzfile), Mission c396a20f | unklar (nicht bewertet) | 22 | — | n.a. |

- Schranken: Ω(L) für explizite Wiederherstellung von L Lauf-Symbolen (Gültigkeit: Mehrband-TM, explizite Ausgabe).
- Korrekturen/Rücknahmen: Zeile 6 (Vorschlag widerlegt); keine Rücknahme früherer T-Aussagen. Gegenbeispiele: Zeile 6 (Abbildung vielwertig, 2^{s−1} < t ≤ 2^s).
- Verweise: Vorgänger T254 §5(c)/§7(i), T183.59; Nachfolger T256 (#2: Zeile 2), T257 (L4/Ω(L)).

## T256 — Targeted route through f* (owner correction): exact form, logical status, combinations
Datei: `/root/fruits/research/PNP-001/theory/T256-targeted-hard-function-route-f-star-2026-12-01.md` (342 Z.; „NOT independently reviewed“, Z. 4)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | Korrektur akzeptiert: unbedingte obere Schranke unmöglich; P=NP ⇒ obere Schranke wäre Widerspruch, zulässig. Uniforme Aussage P=NP ⇒ DTIME(2^{c(a)n}) ⊆ SIZE(s(n)) hinreichend, nicht notwendig | BEWIESEN (elementar) | 9–13 | — | n.a. |
| §2 | Maß: B₂-Schaltkreise, Größe = Gatterzahl; s(n) = 2^n/(2n); f*_n = lexikographisch erste Wahrheitstafel der Länge 2^n mit CC > s(n); Existenz n ≥ n₀ (Shannon); Mitgliedschaft Δ₃ (183.75); unter P=NP f* ∈ DTIME(2^{c₃(a)n}) | BEWIESEN | 18–29 | — | n.a. |
| §3 | CC(f*_n) > s(n) für alle n ≥ n₀ unbedingt; daher „P=NP ⇒ CC(f*_n) ≤ s(n) für unendlich viele n“ logisch äquivalent zu P ≠ NP (Zielformulierung, keine Reduktion) | BEWIESEN (elementar) | 33–35 | — | n.a. |
| §4 #1–#5 | Kombinationen: 183.75×T171.1 (OBL-166 für M_{f*_A} i. o. genügt); f*×T254/T255-2 (explizites Tableau 2^{2c₃(a)n} ≫ s(n)); Lupanov×Extension-Definitionen; Ω-Algebra/Q4 auf M*_A; L4×L5 | Status je Zeile unklar (Tabelle nur mit „Status“-Spalte, Inhalt gekürzt); kein neuer Ausschluss/Schranke lt. §5 | 43–49, 53 | — | n.a. |
| §6 | Zählung A(n,s): log₂A(n,s) ≤ (s+1)·log₂(n+s)+O(s); ≤ N/2 − N·log₂n/(2n)+O(N/n) < N/2; f* hat Präfix 0^{N/2}; f*(0,x′) = 0, f* = x₁∧g | BEWIESEN im Umriss (DFS-Details nicht ausgeschrieben); Aussage „VERIFIED“ | 65–73 | — | n.a. |
| §6 sharper | m := ⌈log₂(A(n,s)+1)⌉: f* verschwindet auf den ersten N−m Positionen; f*(x) = [val(x) ≥ N−m] ∧ h(x), m = (N/2)(1−log₂n/n+O(1/n)) < N/2 | BEWIESEN (selbes Argument) | 74–76 | — | n.a. |
| §6 Upper | CC(f*) ≤ 1+CC(g) ≤ (1+O(log n/n))·2^{n−1}/(n−1) (Lupanov); Leitterme stimmen (n/(n−1) → 1); Lücke Θ(log n/n) zweiter Ordnung | VERIFIED (Bericht-Label); Lücke OFFEN | 78–86 | — | n.a. |
| §7 #1 | K(f*_n\|n) = O(1); unter P=NP K^{2^{cn}}(f*_n\|n) = O(1) | BEWIESEN (aus Definition bzw. 183.75/183.37) | 96 | — | n.a. |
| §7 #2 | Für jede nichtleere A ⊆ I (Einsen von f*): CC(f*⊕1_A) ≤ s | BEWIESEN | 97 | — | n.a. |
| §7 #3 | index(f*) ≤ A(n,s); Z_n ≥ N/2+N·log₂n/(2n)−O(N/n) | VERIFIED (= §6) | 98 | — | n.a. |
| §7 #4a–c | CC_{B₂}(x₁∧g) = CC(g)+1; F(n,s) = x₁∧F(n−1,s−1) genau wenn A(n,s) < 2^{N/2}; „exakte rekursive Dimensionsreduktion“ iteriert nicht (log₂A(n−1,s−1) ≈ (N/2)(1−(1+log₂n)/n) > N/4) | BEWIESEN (4a, 4b); 4c WIDERLEGT (Mehrfachiteration, T257 §2.4: „REFUTED“) | 99–101 | — | n.a. |
| §8 | Einsen-Flip: s < CC(f*) ≤ s+n; CC(g_i) ∈ (s−n, s]; Halbraum-Restriktion CC(f*\|_{x_j=b}) ≤ s−1 (Ausnahme j = 1, b = 1) | VERIFIED / BEWIESEN | 119–125 | — | n.a. |
| §8 Comb. 2 | „2 × Lupanov auf Restriktionen: ≥ s−n−2 Gatter teilen ⇒ MUX ≤ s“ | WIDERLEGT/zurückgenommen (Rechenfehler, Owner 2026-12-01; 2(s−1)+3−c ≤ s braucht c ≥ s+1) | 129 | — | n.a. |
| §9 #1 | g = F(m,r), m = n−1, r = s−1: für jede nichtleere A ⊆ I: CC(g⊕1_A) ≤ r | VERIFIED | 137 | — | n.a. |
| §9 #3 | Für i ≠ j ∈ I: g = g_i ∨ g_j, CC(g) ≤ a+b−c+1 (c = geteilte Gatter) | BEWIESEN | 139 | — | n.a. |
| §9 #4 | Unbedingt c ≤ a+b−r; Zwei-Ausgangs-Komplexität CC(g_i,g_j) ≥ CC(g)−1 ≥ r | BEWIESEN | 140 | — | n.a. |
| §9 #5 | MUX-Bedingung korrigiert: c ≥ s+1 (nicht s−2/s−n−2); Weg über Teilen allein unmöglich | WIDERLEGT/korrigiert (frühere Chat-/Datei-Werte falsch) | 141 | — | n.a. |
| §9 #6 | P=NP ⇒ ∃ i ≠ j ∈ I: CC(g_i,g_j) ≤ r−1 (Zwei-Ausgangs-Form) | OFFEN (äquivalent zum Ziel, §3) | 142 | — | n.a. |
| §10 #2, #2′ | H(x,0) = g_j, H(x,1) = g_i ⇒ g(x) = H(x,x_d), CC(g) ≤ CC(H); unbedingt CC(H) > q für jedes solche H | BEWIESEN | 158–159 | — | kurz |
| §10 #3′ | Lemma: korrekte Suche erzeugt keine Existenz — ein prüfendes Verfahren kann kein ≤ q-Schaltkreis für g liefern, da keines existiert | BEWIESEN (elementar) | 161 | — | n.a. |
| §10 #4 | T181-Koeffiziententest benötigt Grad ≤ 2 je Gatter-Schicht; Q(λ) = λ₁λ₂λ₃ verschwindet auf Gewicht ≤ 2, aber Q(1,1,1) = 1; Orakel-Gatter Arität k tragen Grad bis k nicht | BEWIESEN (Beispiel) | 163 | — | decide |
| Lemma 256.11 | Merge: Ist c(i) ≠ c(j), so φ* = φ_i außer φ*(c(i)) := φ_j(c(i)) ergibt CC(g) ≤ \|C_i\| | BEWIESEN | 179–185 | — | n.a. |
| Cor 256.12 | Unbedingt: C_i, C_j mit ≤ r Gattern, gleicher Verdrahtung, einem differierenden Gattertyp ⇒ c(i) = c(j) | BEWIESEN | 186 | — | n.a. |
| §11 Log. | „P=NP ⇒ ∃ Paar (i,j) mit ≤ r-Gatter-Schaltkreisen mit einem differierenden Gatter und c(i) ≠ c(j)“ widerspricht Cor 256.12; äquivalent zum Ziel | BEWIESEN (Äquivalenzaussage) | 189 | — | n.a. |
| §12 #1–#4 | g(x) = A(Φ₃(x)); Affine-Normalform-Transfer CC ≤ h+B·2^ℓ+(2h+1)(B+1) (B = ⌈(m+h)/ℓ⌉, ℓ = ⌊log₂(h+1)⌋); h ≤ ⅓·2^{m/2} ⇒ CC(g) ≤ q; unbedingt MC(g) > ⅓·2^{m/2} (Multiplikativkomplexität); Ziel P=NP ⇒ h ≤ ⅓·2^{m/2} äquivalent zu P ≠ NP | BEWIESEN / VERIFIED; 3′ „added“ | 204–208 | — | n.a. |
| Thm 256.13 | Trace-faithful Merge existiert ⇔ j nicht erreichbar von i im Konfliktgraphen; \|V\| ≤ 4k+2, \|E\| ≤ 16k²+8k | BEWIESEN (Owner, mit zwei Präzisierungen) | 229–245 | — | n.a. |
| Cor 256.14 | Unbedingt: je zwei Nachbarschaltkreise mit ≤ r Gattern und gleicher Verdrahtung: j von i erreichbar in K (verallgemeinert 256.12) | BEWIESEN | 247 | — | n.a. |
| §13 (a)/(b) | „k ≥ ⌈(d_K−1)/4⌉ trägt Information“; „P=NP geht in Konstruktion von K ein“ | WIDERLEGT (gelten nicht wie behauptet: Ungleichung gilt für jedes Schaltkreispaar; K deterministisch in O(k²·M·r)) | 250–251 | — | n.a. |
| §14 #1, #1′ | Kausaltransfer: CC ≤ (1+o(1))·h²/log₂h; μ(g) ≥ (1/√2−o(1))·2^{m/2} | BEWIESEN (ersetzt §12 3′, Faktor 1/3) | 268–269 | — | n.a. |
| §14 #2, #3 | \|μ(g)−μ(g_i)\| ≤ m−1; μ(g_i⊕g_j) = m−2 (m ≥ 2) | BEWIESEN | 270–271 | — | n.a. |
| §14 #4 | Gegenüberstellung: ganze Familie exponentielles μ, paarweise Differenzen lineares μ — generisch (gilt für jede Funktion mit ≥ 2 Einsen) | BEWIESEN, Einordnung „generic“ | 272 | — | n.a. |
| §15 #1 | T89 gibt eine Zeit-**untere** Schranke S(2vT+1)² ≥ N, keine obere Schranke für den nichtlinearen Kern (Korrektur der Lichtkegel-Kombination §14) | WIDERLEGT/korrigiert (§14-Kombination fehlerhaft) | 286 | — | n.a. |
| §15 #2–#3′ | Diskrete Taylor-Entwicklung d_c = z_a(0)d_b⊕z_b(0)d_a⊕d_ad_b; vier Fälle ohne neues AND; Cor 256.15 (unbedingt): μ(f) ≤ Zahl voller nicht-affiner Gatter | BEWIESEN | 287–289 | — | n.a. |
| §16 #1–#4 | Größenbuchhaltung der verschachtelten Konstruktion: N₁ = Θ̃(2^{3m}/m²), K₁ = Θ(M·q²); hinreichend N(m) = 2^{o(m)}; g ∈ Σ₃SIZE(2^{o(m)}) + CC(g) > q ⇒ NP ⊄ P/poly (3″); festes δ impliziert nicht NP ⊄ P/poly (3‴, Owner-Korrektur) | VERIFIED / BEWIESEN; 3‴ korrigiert 3″ | 309–315 | — | n.a. |
| §17 #1 | Faser-Paar-Trennung: D_v = ½(w²−Σ_u w_u²) Einspaare; Beispiel w = 8: (5,1,1,1) → 18, (3,3,2,0) → 21 | BEWIESEN (Beispielrechnung) | 332 | — | decide |
| Lemma 256.16 | Kontrolltest: Jedes Argument, das nur Eigenschaften nutzt, die auch der Auswerter für {Ψ_g ∧ y = x} hat (Ψ_h(y) = ⋀_{u:h(u)=0}(y ≠ u), SAT(Ψ_h ∧ y = x) = h(x)), kann CC(g) ≤ q nicht liefern | BEWIESEN (stehender Filter) | 333–334 | — | n.a. |
| §17 #3 | P=NP-spezifisch bleibt Universalität (ein Algorithmus, polynomiell auf allen Instanzen, inkl. Selbstbezug); Selbstbezug × Q4 auf D_U | OFFEN | 335 | — | n.a. |

- Schranken: s(n) = 2^n/(2n) (Gültigkeit: B₂-Gatter, n ≥ n₀); log₂A(n,s) ≤ N/2 − N·log₂n/(2n)+O(N/n); m < N/2; CC(f*) ≤ (1+O(log n/n))·2^{n−1}/(n−1); s < CC(f*) ≤ s+n, CC(g_i) ∈ (s−n,s]; μ(g) ≥ (1/√2−o(1))·2^{m/2}; μ(g_i⊕g_j) = m−2; |V| ≤ 4k+2, |E| ≤ 16k²+8k.
- Gegenbeispiele: Q(λ) = λ₁λ₂λ₃ (T181-Test, Grad 3); Beispiel Faserverteilungen (5,1,1,1) vs (3,3,2,0).
- Korrekturen/Rücknahmen: Eigene Antwort „für genau dieses f keine obere Schranke möglich“ (§1, zu stark); §8 Comb. 2 (Rechenfehler, MUX); §9 #5 (c ≥ s+1); §4c Mehrfachiteration der Dimensionsreduktion (WIDERLEGT, laut T257 §2.4); §13 (a)/(b); §15 #1 (T89 untere Schranke); §16 3‴ (3″ korrigiert).
- Verweise: Vorgänger T183 (183.37, 183.75), T171 Thm 171.1, T254 §2–§6, T255 Zeile 2, T128 §6, T129 Package B (Lean-Name `hard_prefix`/`hard_prefix_padded` im Bericht erwähnt, Z. 65, aber nicht in `formal/` geprüft), T130, T181, T89; Nachfolger T257.
- Hinweis zu Lean: Bericht Z. 65 nennt „Lean `hard_prefix`/`hard_prefix_padded`“ (T129 Package B). Ein rg über `formal/**` ergab dazu Treffer in `formal/temporal/Jump.lean` (`hard_prefix`, `hard_prefix_padded`, `diagonal_flip` u. a.); die Anwendung auf f* bei s = N/(2n) ist laut Bericht nicht abgelegt. In den T256-Zeilen oben wird daher keine Aussage als Lean-formalisiert gezählt.

## T257 — Synthesis: conditional diagonal theorem, formal skeleton, open statement (W)
Datei: `/root/fruits/research/PNP-001/theory/T257-synthesis-conditional-diagonal-theorem-open-statement-W-2026-12-01.md` (243 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §2.1 183.58 | Succincter Raum-Zeit-Zeuge Dec(u,t,p) + universelle lokale Prüfungen ist korrektes Format; Soundness per Induktion über t | BEWIESEN (T183) | 22 | — | n.a. |
| §2.1 183.59 | Unter (A) (fester Algorithmus SAT ∈ DTIME(m^a)): B = 2^{⌈n^{3/2}⌉}, M_k = Sucher; auf x_{k,n}: E = 0, D_U(x_{k,n}) = 1 ⇒ K_lok(H_{k,n}) > B, K(H_{k,n}) = O(log n) | BEWIESEN (unter (A)) | 23–25 | — | schwer |
| §2.1 183.60 | Dasselbe für jedes uniforme korrekte V fester Quantorentiefe, Budget 2^{o(n²)}: auf der Diagonaleingabe des eigenen Suchers unvollständig | BEWIESEN (unter (A)) | 26 | — | schwer |
| §2.1 Ext. | Drei unabhängige Reviews ohne Volltext fanden Ableitung korrekt; Neuheit: Formulierung nicht gefunden, Mechanismus Hartmanis-artig | EXTERN (Reviews, Volltext nicht gelesen) | 27–33 | — | n.a. |
| §2.2 | Lean-Skelett `lean/Diagonal183.lean`: `diagonal_incomplete` (sound E, Sucher k, code x = k ⇒ ¬E x ∧ D x = true), `W_excludes_searcher`, `every_format_incomplete`; kein sorry, Axiom propext; Quantitativer Premiss (Sucher hält in τ₂) ist Hypothese | BEWIESEN (maschinengeprüft, Skelett; Datei **außerhalb** `formal/`, hier nicht gezählt) | 35–42, 168–234 | — (außerhalb `formal/`: `lean/Diagonal183.lean`) | n.a. |
| §2.3 / Cor 257.1 | Alle Lean-Aussagen parametrisch in acc ⇒ 183.59/183.60 relativieren; Beweis von (W) muss mindestens einen nicht-relativierenden Fakt nutzen (relativ zu TQBF gilt (A), BGS) | BEWIESEN (gegeben BGS, aus Gedächtnis) | 46–51 | — | n.a. |
| §2.4 Tab. | Werkzeuge: f* = x₁∧g (CC+1), Merge 256.11–256.13, μ(g) ≥ (1/√2−o(1))2^{m/2}, Kontrolle 256.16, zertifizierte affine Kontraktion (T254 §9), Guarded-Affine-Komposition mit SLP (T254 §11), Pivotparametrisierung (T254 §12–13), aff(graph F)-Formeln (T254 §14) | BEWIESEN (Werkzeuge); „multi-level iteration REFUTED“ | 57–66 | — | n.a. |
| §2.5 L1–L5 + neu | L1: det. Zeit von D_U > τ₂ i. o. (unbedingt); L2: Budget jedes uniformen korrekten Formats > 2^{εn²} auf eigener Diagonale (unter (A)); L3: lineare Komplexität Q1-Beobachtungen > 2^{n²/2−O(log n)} (unbedingt; nur Q1); L4: K_lok(H_{k,n}) > B = 2^{⌈n^{3/2}⌉} (unter (A)); L5: ein f ∈ E braucht Schaltkreise > 2^n/(2n) (unter (A), 183.75); k ≥ F_m(w)/m; k·d ≥ 2^{Ω(n^{3/2})}; Ω(L) | BEWIESEN / BEDINGT (je nach Zeile: „unconditional“ vs „under (A)“) | 70–79 | — | n.a. |
| §2.6 | Aufgezeichnete Widerlegungen/Korrekturen: volle Gatter (T254 §10.4) einzeln; Rekursionstiefe ≤ n² (T254 §9); k·d ≥ 2^{Ω(n²)} → 2^{Ω(n^{3/2})}; MUX-Bedingung (T256 §8) c ≥ s+1 unmöglich; Lichtkegelrichtung (T256 §15); Fixed-δ-Kodierung (T256 §16 3‴) | WIDERLEGT / zurückgenommen (jeweils mit Quelle) | 83–88 | — | n.a. |
| §3 (W) | Existiert ein Sucher S_V, so ist V auf der Diagonaleingabe x* von D_U gegen S_V vollständig: Wenn S_V x* nicht innerhalb τ₂ akzeptiert, existiert ein V-Zertifikat der Größe ≤ 2^{o(n²)} | OFFEN (= das ganze Problem; äquivalent zu „kein solcher Sucher“; vakuos falls keiner, falsch nach 183.60 falls einer) | 92–95 | — | n.a. |
| §3 Notw. | Beweis von (W) muss nicht-relativierend, nicht-naturalisierend (Razborov–Rudich), nicht rein algebrisierend (Aaronson–Wigderson) sein (aus Gedächtnis) | EXTERN | 96–99 | — | n.a. |
| §4 | Routenkarte (Spur/Tableau → L4; Doubling/Ω-Widerlegung → L2; f*/g-Route braucht Σ₃SIZE(2^{o(m)}); affine Invarianten; Joint symbolic composition; 61 closed-not-reused: alle 445 Knoten CLAIMED, keiner betrifft (W); Rerun-Missionen: kein PNP-Beitrag) | BEWIESEN (Aufstellung) / CLAIMED (445 Knoten) | 107–115 | — | n.a. |
| §6 | Arithmetisierter lokaler Check: Interaktiv (r Runden) ⇒ Tiefe wächst; statische Strategietabelle ≥ \|F\|^{r−1} ≥ 2^{Ω(n²)} > B; succincter Strategieschaltkreis ⇒ Tiefe 2 ⇒ 183.60 | BEWIESEN (Fall 3 via 183.60; Fälle 1–2 elementar) | 127–133 | — | n.a. |
| §6 Add. | Forward-Kodierung 1-in-3 → TQBF exakt; n Selbstreduktionsanfragen liefern Ja-Zeugen; Nein-Seite = offene Seite von (W); AW erfasst (W) selbst (relativierender Schritt algebrisiert auch) | BEWIESEN (Standard) / BEDINGT auf AW (aus Gedächtnis) | 135–142 | — | n.a. |
| §7 | Restriktionsrekursion SAT(F\|ρ) = SAT(F\|ρ,x=0) ∨ SAT(F\|ρ,x=1); Tiefe d = n² ergibt ≤ 2^{n²} Blätter (obere Schranke); Wiederverwendung braucht Axiomabbildung; Budget global = (W) | BEWIESEN (Regel) / OFFEN (Budget) | 237–242 | — | n.a. |
| §8 | Schattengrenzen: „Gemeinsame Randrelationen statt gemeinsame Wörter“: y = c⊕ab schließt in einem Schritt; Korrektur zu T254 §11(5): k ≥ F_m(w)/m begrenzt nur den exakten SLP, relationsebene gröber, keine F_m-Untergrenze für Randrelationen | BEWIESEN / korrigiert | 144–150 | — | n.a. |
| §9 | Quantum Amplitude Amplification: eine Grover-Iteration hebt 3/8 auf 27/32 = 84.375 % (marked 0.84375, unmarked 0.15625); UNSAT: keine Widerlegung; Black-Box-Optimalität BBBV 1997 (aus Gedächtnis); kein nicht-relativierender Beitrag | BEWIESEN (Rechnung) / EXTERN (BBBV) | 154–157 | — | decide |
| §10 | Quantum-Backtracking (Montanaro): O(√(Tn)) Aufrufe; lokale Messung 2^{0.08n} Knoten (n ≤ 120, ein Löser, kein Beweis); beschränkt-Fehler-Quanten-Algorithmus für 1-in-3 zeigte NP ⊆ BQP, nicht P=NP | EXTERN / VERIFIED-Skript (Messung) ; kein Einfluss auf (W) | 161–164 | — | n.a. |

- Schranken: (A): SAT ∈ DTIME(m^a) ⇒ c₂ = (a+δ)²; B = 2^{⌈n^{3/2}⌉}; τ₂ = n·2^{n²}; L1–L5 s. o.
- Gegenbeispiele: keine neuen. Korrekturen/Rücknahmen (§2.6): T254 §10.4, T254 §9, T254 §11 (k·d), T256 §8, T256 §15, T256 §16 3‴; T254 §11(5) (§8 dieses Berichts).
- Verweise: Vorgänger T183 (183.58–183.60, §37, §43), T254, T255, T256, BOUNDS-LEDGER (L1–L5), EXCLUSION-LEDGER H; Nachfolger: spätere T-Berichte nicht auf (W) bezogen („none concerns (W)“, Z. 114).
- Hinweis: Bericht führt „Abschnitt 7“ doppelt (§6 Z.125–142 und „## 7“ Z.237–242 nach dem Anhang); Nummerierung im Bericht inkonsistent.

## T258 — Additive growth, stabilizers and quotient elimination for positive Exact-One over F₃
Datei: `/root/fruits/research/PNP-001/theory/T258-additive-growth-stabilizer-quotient-exact-one-2026-12-01.md` (127 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Thm 258.1 | Exaktes Kriterium: SAT ⇔ b ∈ R_n (Klauselsumme über ℤ in {0,1,2,3}, nur 1 ≡ 1 mod 3) | BEWIESEN | 15–16 | — (verwandt: `formal/exactone/ExactOneEquiv.lean` `sat_iff_hom`, andere Äquivalenzform, nicht dieser Satz) | kurz |
| Thm 258.2 | Stabilisator H(R) F₃-UR; R Vereinigung von H-Nebenklassen, 3^{dim H} \| \|R\|; H(R_i) ⊆ H(R_{i+1}) (≤ r Zunahmen); H(R_n) ⊆ span(A) | BEWIESEN | 18–25 | — | schwer |
| Thm 258.3 | Saturations-Quotient mit Zeugenrekonstruktion (Subfamilie S, Σ_S{0,s} = W Unterraum); Zwillinge a_i = a_j ≠ 0 geben W = {0,a,2a}, Rekonstruktion c ↦ (x_i,x_j) ∈ {(0,0),(1,0),(1,1)} | BEWIESEN | 27–31 | — | schwer |
| Lemma 258.4 | Saturierung braucht Abhängigkeit: S linear unabhängig, nichtleer ⇒ \|Σ_S{0,s}\| = 2^{\|S\|} keine Potenz von 3; allgemein \|S\| ≥ log₂3·dim W | BEWIESEN | 33–36 | — | schwer |
| Thm 258.5 | 2^{r−dim H} ≤ \|R_n/H(R_n)\|, 2^r ≤ \|R_n\| ≤ min(2^n, 3^r) | BEWIESEN | 38–41 | — | schwer |
| Cor 258.6 | Jeder exakte Algorithmus, der R_i bis auf Stabilisator speichert (beliebige Reihenfolge/Eintrittspunkt/Komposition), hält ≥ 2^{r−dim H(R_n)} Klassen; polynomiell nur bei dim H ≥ r−O(log n); Scope: Methoden, die R_n exakt darstellen | BEWIESEN (Scope eingeschränkt: Verfahren ohne Darstellung von R_n nicht erfasst) | 43–46 | — | n.a. |
| Remark (Kneser) | H(R_A)+H(R_B) ⊆ H(R_A+R_B); Kneser-Abschätzung | EXTERN (aus Gedächtnis) | 48 | — | n.a. |
| §3 Tab. | K4 (n=4, \|R\|=15, dimH 0), G10 (n=10, m=7, \|R\|=841, dimH=0; MITM 62), F16 (n=16, m=11, \|R\|=53809; MITM 512), blinde Kerne n=7 (549, alle), n=8 (400), n=9 (400), zufällig n=22/m=15 (6): \|R\| 4.5·10⁵, MITM 1856; 1179 Instanzen, Thm 258.5 0 Verletzungen; alle 47 Instanzen mit nichttrivialem H haben Zwillingsspalten | VERIFIED-Skript (endlich, nicht asymptotisch) | 50–67 | — | n.a. |
| §4 | Additive Saturierung scheitert auf harten Objekten: Saturation nur aus Zwillingen (beseitigt durch 258.3), danach dim H = 0, Kosten ≥ 2^r; bidirektional ~2^{n/2} (Horowitz–Sahni) | BEWIESEN / VERIFIED-Skript | 71–74 | — | n.a. |
| §4 Offen | Entscheidungsverfahren für b ∈ R_n ohne Darstellung von R_n (Entscheidungsdiagramme, Summe-von-Produkten, Fourier) | OFFEN | 75 | — | n.a. |
| §5 Konj. | „Keine Zwillinge ⇒ H(R_n) = 0“ | WIDERLEGT (§6: n=6 exhaustiv 129 702 Familien, 120 mit H ≠ 0; n=8 200 000 Stichprobe: 435; kleinstes Beispiel {012,034,135}, R = F₃³, \|R\|=27) | 85, 89–95 | — | decide |
| Thm 258.7 | Zyklus-Saturierung: S_G = {e_v}∪{e_u+e_v : uv∈E} ⊂ F₃^d: Σ_{s∈S_G}{0,s} = F₃^d ⇔ jede Zusammenhangskomponente enthält einen Zyklus | BEWIESEN + VERIFIED-Skript (alle 1252 Graphen d ≤ 7, 0 Abweichungen) | 97–112 | — | schwer |
| Cor 258.8 | Exakte Eliminationsregel: Klauselmenge C′ mit privater Variable je Klausel, Graph der Variablen in genau zwei Klauseln, jede Komponente mit Zyklus ⇒ C′ löschbar, Zeuge via 258.7 | BEWIESEN + VERIFIED-Skript (3000 Instanzen, Regel in 213, 0 Abweichungen) | 114–118 | — | schwer |
| Lemma 258.9 | Reines Klausel-Löschen löscht nichts aus minimal unerfüllbarer Formel; gemessen: 258.8 auf 0 von 46 606 blinden Kernen, G10, F16 nicht anwendbar, 0 % bei zufälligen/3-SAT-Reduktionen | BEWIESEN (trivial) + VERIFIED-Skript | 120–123 | — | kurz |
| Twin merge | Variablen u, v mit identischen Klauselmultimengen: z = x_u+x_v erhält Erfüllbarkeit | BEWIESEN + VERIFIED-Skript (3000 Instanzen) | 125–127 | — | kurz |

- Schranken: ≥ 2^{r−dim H(R_n)} Klassen für koset-basierte exakte Darstellungen (Cor 258.6); 2^r ≤ |R_n| ≤ min(2^n, 3^r); MITM ≈ 2^{n/2}.
- Gegenbeispiele: {012,034,135} (H ≠ 0 ohne Zwillinge; widerlegt die Konjektur aus §5); G10, F16 (blind gegenüber F₃-linear/NS₂/PC₂).
- Korrekturen/Rücknahmen: Konjektur „keine Zwillinge ⇒ H(R_n)=0“ durchgestrichen (Z. 85).
- SAT-Tabellen: §3 Tab. (s. o.). Zählgesetz: |R_n| ≥ 2^r.
- Verweise: Vorgänger T183, T151; Nachfolger T259, T260 (Restriction audit §5), T261.
- Hinweis Scope: Cor 258.6 gilt nur für exakte Koset-Darstellungen; T260 §5 nimmt die Einschränkung zurück/relativiert.

## T259 — Evolutionary self-completeness: stage transitions decided
Datei: `/root/fruits/research/PNP-001/theory/T259-evolutionary-self-completeness-stage-transitions-2026-12-01.md` (133 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §2 1→2 | Elementar → rekursiv algebraische Ausdruckskraft (Komposition von Operatoren ist Operator) | BEWIESEN (trivial) | 21 | — | n.a. |
| §2 2→3 | NP-vollständige Darstellungsfähigkeit (positive 1-in-3 NP-vollständig, Schaefer 1978 aus Gedächtnis) | BEWIESEN (EXTERN-Zitat) | 22 | — | n.a. |
| §2 3→4 | Erhaltene Ausdrucksvollständigkeit (G_{t+1} ⊇ G_t) | BEWIESEN | 23 | — | kurz |
| §2 4→5 | Selbstvollständigkeit (Kleene-Rekursionssatz, aus Gedächtnis); nur Existenz | BEWIESEN, nur Existenz | 24 | — | n.a. |
| §2 5→6 | Effiziente Systemadaptation | OFFEN („NOT DECIDED“; äquivalent zur Existenz einer Polynomzeit-Adaptionsabbildung) | 25 | — | n.a. |
| §2 6→7 | Uniforme polynomielle Entscheidung | OFFEN (⇔ P=NP, Thm 259.2) | 26 | — | n.a. |
| Thm 259.1 | Produktform = Levin-Schranke: t_U(F) ≤ 2^{\|A\|}·(t_A(F)+v(\|F\|)) für jeden Zeugen-erzeugenden Algorithmus A (nur online-Suche) | BEWIESEN (aus Levin, aus Gedächtnis) | 30–36 | — | n.a. |
| §3 Verw. | Produktgesetz „Evolution × Adaptation = Zeit“ als allgemeines Gesetz | WIDERLEGT (für offline entdeckten Algorithmus gilt T(F) = T_disc + t_A(F), additiv) | 38–40 | — | n.a. |
| §3 Korr. | „Evolution kann nur Konstanten verbessern“ als allgemeines Gesetz | WIDERLEGT/zurückgenommen (Owner-P0 2026-12-01): Bibliothek kann Algorithmen enthalten, die kein früheres Mitglied enthielt | 42–51 | — | n.a. |
| Thm 259.2 | Uniformer evolutionärer Prozess erreicht Stufe 7 für positive Exact-One-SAT ⇔ P=NP (⇐ Existenz: Levin-Suche explizit auf SAT-Instanzen, polynomiell unter P=NP; auf UNSAT hält sie nie; ⇒ feste D ist Beweis P) | BEWIESEN | 55–64 | — | n.a. |
| Thm 259.2 Korr. | Frühere Fassung behauptete explizite Entscheidung auch auf UNSAT | WIDERLEGT/zurückgenommen (CORRECTED 2026-12-01: nicht bewiesen) | 61 | — | n.a. |
| Cor 259.3 | Endliche Läufe geben empirische Geschwindigkeit; polynomielle Schranke braucht Beweis über alle F; Selbstanwendung liefert diesen Beweis nicht (Gödel, aus Gedächtnis) | BEWIESEN / EXTERN | 66–69 | — | n.a. |
| §5 | „Lightning principle“: Extension-Regel; „Abkürzung für jede UNSAT-Instanz“ = EF polynomiell beschränkt ⇒ NP = coNP (Cook–Reckhow); Automatisierbarkeit von EF unter Krypto-Annahmen nicht (Krajíček–Pudlák, aus Gedächtnis) | EXTERN / OFFEN | 73–77 | — | n.a. |
| Thm 259.4 | Selbstverbindende Schließung G_{t+1} = G_t∪(G_t+G_t): (a) C = span_{F₃}(A), erreicht nach ⌈log₂(2n)⌉ Runden; (b) b ∈ C ⇔ Ax = b lösbar über F₃ (Gauß); (c) SAT ⇒ b ∈ C, Umkehrung falsch | BEWIESEN + VERIFIED-Skript (b ∈ C auf G10, F16 und allen 28 400/28 400 blinden Kernen n = 9; alle UNSAT) | 94–102 | — | n.a. |
| Thm 259.5 | NP-Härte sitzt in „höchstens einmal“-Nebenbedingung: selbstverbindend polynomiell+inexakt oder exakt+exponentiell (für Koset-Darstellung nach 258.5/258.6) | BEWIESEN (aus 259.4, 258.5/258.6) | 104–108 | — | n.a. |
| §7 Frage | Existiert polynomgroße Invariante zwischen span(A) und R_n (Grad-d-Zertifikate, Entscheidungsdiagramme, Cutting Planes); Grad 2 (NS/PC) scheitert auf G10/F16 (T258) | OFFEN | 110–114 | — | n.a. |
| §8 | Unter P=NP via A: Levin-Suche findet Zeugen in ≤ 2^{\|A\|}(t_A+v) (polynomiell, Konstante astronomisch); Sicherheit hängt dann an der Konstante | BEWIESEN (bedingt, aus Levin) | 120–128 | — | n.a. |
| §8 Offen | (i) ob P=NP; (ii) Terminierung auf UNSAT (braucht Beweissystem mit kurzen Widerlegungen) | OFFEN | 130–133 | — | n.a. |

- Schranken: t_U(F) ≤ 2^{|A|}(t_A+v); Selbstverbindende Schließung nach ⌈log₂(2n)⌉ Runden = span(A) (polynomiell, inexakt).
- Gegenbeispiele: 28 400 blinde Kerne (n = 9), G10, F16: b ∈ span(A) aber UNSAT. Korrekturen/Rücknahmen: Produktgesetz als Allgemeingesetz (§3); „nur Konstanten“ (§3, Owner P0); Thm 259.2 UNSAT-Entscheidung.
- Verweise: Vorgänger T258 (258.5/258.6), T183; Nachfolger T260 (relativiert §3-Aussagen und 259.5 in §5).

## T260 — Dual SAT/UNSAT additive growth and a self-evolving operator library
Datei: `/root/fruits/research/PNP-001/theory/T260-dual-additive-growth-evolving-operator-library-2026-12-01.md` (194 Z.; Datum im Namen 12-01, Re-Verifikation 12-02)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Thm 260.1 | U_{i+1} = U_i∩(U_i+a_{i+1}), U_i = V∖R_i; b ∈ R_n ⇔ SAT, b ∈ U_n ⇔ UNSAT | BEWIESEN + VERIFIED-Skript (400 Instanzen, 184 SAT, 0 Verletzungen) | 9–11 | — | kurz |
| Thm 260.2 | H(U) = H(R); Fourier-Koeffizienten agree up to sign außer Nullcharakter; jede Koset-/Fourier-Invariante gleich groß für U_n und R_n | BEWIESEN + VERIFIED-Skript (alle Instanzen \|V\| ≤ 729) | 13–17 | — | kurz |
| §2 | Evolvierende Bibliothek: L_0 = Klauselgleichungen über ℤ; Evolve = alle kürzenden Kompositionen e₁·c₂(u)−e₂·c₁(u); L_{t+1} = L_t∪Verified(Evolve(L_t)); Regeln: gcd-Test, 0/1-Schranken-Test, Schranken-Fixierung; Parameter S = max. Träger | BEWIESEN (korrekt per Konstruktion) | 28–39 | — | n.a. |
| §3a Tab. | K4: UNSAT 3 Runden 22 Mitglieder; G10 UNSAT 3 Runden 47 (S=4), 107 (S=6); F16 UNSAT 6 Runden 1743 (S=4), 4 Runden 2027 (S=6); blinde Kerne n=9: 300/300 UNSAT | VERIFIED-Skript (endlich; re-verifiziert 2026-12-02) | 43–53 | — | n.a. |
| Scope-Remark | Mit Träger ≤ S, Koeffizienten ≤ B: ≤ (2B+1)^S·C(n,S) Mitglieder, jede Runde polynomiell; für festes (S,B) entweder unvollständig oder Beweis von P=NP | BEWIESEN | 62–66 | — | n.a. |
| §5 Audit | Rücknahme/Relativierung früherer Schlüsse für rekursiv evolvierende Hypergraphen: 258.5/258.6 überträgt sich nicht (Aussenbeschreibungen), 258.9 nicht (hinzufügende Regeln), 259.4/259.5 entfällt (ℤ-Komposition mit Skalaren/Kürzung), 259 §3 „nur Konstanten“ zurückgezogen, 259 §5 EF-Nichtautomatisierbarkeit nur über bewiesene Simulation | WIDERLEGT/zurückgenommen (Voraussetzungen entfernt; „Does not transfer“) | 74–84 | — | n.a. |
| §5 (U1)/(U2) | (U1) feste endliche Regelmenge mit polynomiellen Schritten: Vollständigkeit ⇔ positive 1-in-3 ∈ P; (U2) Hyperkante mit Träger s und Bitlänge β kostet Θ(s·β) | BEWIESEN (modellunabhängig) | 86–88 | — | n.a. |
| §5 Simulation | Jeder §2-Schritt ist ein Cutting-Planes-Schritt O(Träger); bekannte CP-Untergrenzen nur für Familien, die sie haben; für positive 1-in-3 keine CP-Untergrenze bekannt (nicht gelesen) | BEWIESEN (elementar) / EXTERN (Literatur NOT REVIEWED) | 97–101 | — | n.a. |
| §5 Offen | Regel-erzeugender Prozess P mit Polynom p, der jede positive 1-in-3-Instanz der Größe N in p(N) entscheidet | OFFEN | 103–106 | — | n.a. |
| Lemma 260.3 | Hat eine Instanz zwei Lösungen, die sich in u unterscheiden, erzwingt keine korrekte Fixierungsregel u; SAT-Seite braucht Wahl (Selbstreduktion, n Aufrufe); SAT-Zeugenbau polynomiell ⇔ UNSAT-Seite vollständig und polynomiell | BEWIESEN | 111–117 | — | n.a. |
| §6 Mess. | Zufällige positive 1-in-3, n=12, m/n=0.62, S=4: alle 12 SAT, Bibliothek entschied keine (8 CAP bei 200 000, 4 OPEN) | VERIFIED-Skript | 110 | — | n.a. |
| §7 Tab. | UNSAT-Seite (n: widerlegt/F₃-blind/DPLL-Beweisgröße Median/Bibliotheksgröße Median): 20: 12/12, 11, 32, 178; 30: 12/12, 12, 45.5, 245.5; 40: 12/12, 12, 64.5, 426; 50: 11/12 (1 CAP), 11, 74, 378; 60: 12/12, 12, 85.5, 821.5; 80: 5/6; 100: 3/6 (3 CAP, 51 450); 130: 2/6; 160: 1/6 | VERIFIED-Skript (endlich) | 126–146 | — | n.a. |
| §7 Folge | „Generation 1 allein entscheidet UNSAT im Maßstab“ | WIDERLEGT (endlich, REFUTED); überlebt: schließt F₃-blinde/NS₂-blinde kleine Kerne ohne Verzweigung | 148–152 | — | n.a. |
| §7 Korrektur | Spalte „DPLL proof size“ zählte erzwungene Literale mit; Verzweigungsknoten von DPLL nur 3–8 (n=60..180) — Tabelle sagt nichts über asymptotischen Vorteil | WIDERLEGT/korrigiert (Interpretation der Tabelle zurückgenommen) | 155–158 | — | n.a. |
| §8b | Gen 2 auf 3-SAT(4.26)-Reduktionen: n3 20/40/60: Knoten ohne/mit Bibliothek 15/15, 48.5/48.5, 95/95, durch Bibliothek geschlossen 0, Zeit 0.01/1.3 s, 0.03/10.2 s, 0.08/39.5 s | VERIFIED-Skript | 161–169 | — | n.a. |
| §8b Folge | „Beschränkter-Träger-ℤ-Kürzung schließt keinen Knoten auf Reduktionsgadgets“ | WIDERLEGT (endlich, REFUTED); Ursache Gadgetvariablen, Träger > 4 | 171–173 | — | n.a. |
| §9 | Evolutionäre Pipeline: CPU-s evolvierte Pipeline / klassisches DPLL: red3+K4 n3=40: 0.01/237.8, n3=50: 0.01/1057.1 (evolvierte flach) — familienspezifisch, K4 wird in der Wurzel von F₃ geschlossen; auf red3 ~2.5× langsamer; kein Genom änderte das Wachstum auf red3 | VERIFIED-Skript (endlich) | 176–194 | — | n.a. |

- Schranken: |L| ≤ (2B+1)^S·C(n,S) bei Träger ≤ S, Koeffizienten ≤ B (fixiert); Kosten Θ(s·β) je Hyperkante.
- Gegenbeispiele: Gen 1 scheitert auf Reduktionsgadgets (Träger > 4); Tabelle §7 Fehlschläge (CAP) bei n ≥ 50. Korrekturen/Rücknahmen: s. §5 (Relativierung T258/T259), §7 Korrektur, §8b.
- Verweise: Vorgänger T258, T259; Nachfolger T261.

## T261 — Universal rank bound and the asymptotic boundary for Positive 1-in-3-SAT
Datei: `/root/fruits/research/PNP-001/theory/T261-universal-rank-bound-and-asymptotic-boundary-2026-12-02.md` (97 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §0 | Akzeptanzkriterium (Cook/Clay Prop. 1(c)): ein feste deterministische D, korrekt auf jeder Instanz, ∃k: limsup T_D(N)/N^k < ∞; Entscheider antwortet SAT und UNSAT; T259.2/Lemma 260.3 betreffen das Finden, nicht Akzeptanz | Festlegung (Owner-Korrektur 6) | 6–10 | — | n.a. |
| Thm 261.1 | r ≥ ⌈n/2⌉, also d ≤ ⌊n/2⌋ (nach Zwillings-Quotient, A: m×n GF(2)-Inzidenzmatrix, Zeilen ≤ 3 Einsen) | BEWIESEN (Owner-Herleitung, unabhängig geprüft) + VERIFIED-Skript (6195 Familien: max d/n = 0.500; 3000 zufällig n ≤ 60: 0.500; 3-SAT-Reduktionen n₃ ≤ 40: 0.281) | 20–30 | — | schwer |
| Cor 261.2 | Verfahren von Thm 4.1 läuft in 2^{⌊n/2⌋}·poly(N) ≤ 2^{N/2}·poly(N) auf jeder Instanz (nicht wettbewerbsfähig, z. B. Wahlström O(1.0984^n), aus Gedächtnis) | BEWIESEN | 33–35 | — | n.a. |
| Prop 261.3 | Zyklusfamilie c_i = {p_i,e_i,e_{i−1}} (i ∈ ℤ_k): n = 2k, r = k, d = n/2 exakt (k = 3, 10, 101); Grad ≤ 2, Thm 3.2 entscheidet polynomiell — 2^d ist nicht Ausführungskosten | BEWIESEN | 37–40 | — | kurz |
| Thm 4.3 (zitiert) | d ≥ n′−m; auf Reduktionsfamilie d ≥ (n+1+M)/(2n+2+4M)·n′ ≈ 0.276 n′ bei M = 4.26n | BEWIESEN (aus früherem Bericht, nicht neu hergeleitet) | 43–44 | — | n.a. |
| Thm 261.4 | Azyklische Komposition: Join-Baum J mit Bags B_1..B_t, t ≤ poly(N), Running-Intersection ⇒ Entscheidung in T_Φ+Σ_H 2^{d_H}·poly(N) (Yannakakis 1981, aus Gedächtnis); hinreichend: max_H d_H ≤ c·log₂N ⇒ P=NP | BEWIESEN (aus Yannakakis) | 50–62 | — | n.a. |
| Prop 261.5 | Zyklische Bag-Hypergraphen: Nichtleere-Join-Entscheidung = CSP NP-vollständig; Dekomposition hilft nur azyklisch/beschränkt zyklisch; Messung RC-1 greedy auf 3-SAT-Reduktionen ≈ 2^{0.72 n₃} (eine Reihenfolge, kein Lower Bound) | BEWIESEN / VERIFIED-Skript | 64–68 | — | n.a. |
| Prop 261.6 | Unter ETH: kein Algorithmus entscheidet Positive 1-in-3-SAT in 2^{o(N)}; jede Methode; deshalb unter ETH für manche Familie max_H d_H = Ω(N) | BEDINGT (ETH; Reduktion R mit 2n+2+4M Variablen, Sparsification IPZ, aus Gedächtnis) | 70–74 | — | n.a. |
| §3 Tab. | T_{4.1}(N) ≤ 2^{⌊n/2⌋}poly(N): BEWIESEN; 2^d nicht Ausführungskosten: BEWIESEN; azyklische Dekomposition-Schranke: BEWIESEN; polynomielles T_D aus den gelisteten Mechanismen (Zwillings-/Occupancy-Quotient, globales XOR, Matching, EQ₃-Verzweigung, Inzidenzkompression, affine Quotienten, ℤ-Kürzung, RC-1, evolvierte Pipelines): NICHT ETABLIERT; polynomielles T_D für irgendein D ⇔ P=NP: OFFEN; kein D mit T_D(N) = 2^{o(N)}: BEDINGT (⇐ ETH) | gemischt (s. Zelle) | 80–87 | — | n.a. |
| §3 (U) | (U): uniforme poly-Zeit-Abbildung Φ auf Join-Baum mit Bag-Nullität d_H ≤ c·log₂N ist hinreichend, nicht notwendig; (U) ⇔ P=NP (Dekompositionsform von (★) des V9-Manuskripts) | OFFEN | 89–95 | — | n.a. |

- Schranken: r ≥ ⌈n/2⌉ (nach Zwillings-Quotient, GF(2)-Inzidenzmatrix, ≤ 3 Einsen je Zeile); T ≤ 2^{⌊n/2⌋}·poly(N); Reduktions-d ≥ 0.276 n′ (Thm 4.3; Reduktion M = 4.26n); azyklisch T ≤ T_Φ+Σ_H 2^{d_H}·poly(N).
- Gegenbeispiele: keine; Zyklusfamilie zeigt Schärfe von 261.1 (d = n/2), aber polynomiell entscheidbar.
- Korrekturen: Akzeptanzkriterium §0 (Owner-Korrektur 6). Verweise: Vorgänger T258–T260; Nachfolger T262, T263, T264, V9–V12 (Manuskripte).

## T262 — UB-4 derived by structural induction over the generating operators
Datei: `/root/fruits/research/PNP-001/theory/T262-ub4-derived-by-structural-induction-2026-12-02.md` (101 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Op-Tab. | Operatoren B (Basis: Klausel c, R = {100,010,001}), J (Join/RC-1), P (Projektion), Q (Occupancy-Quotient, Zwillinge), X (Paritätsfilter), M (Matching-Kontraktion) mit Nebenbedingungen | BEWIESEN (Definition) | 19–26 | — | n.a. |
| Thm 262.1 | Korrektheit per struktureller Induktion: (I) (a) R_H = Sol(H), (b) interne Variablen nur in Klauseln von C_H; F SAT ⇔ R_root = {()} | BEWIESEN | 32–47 | — | schwer |
| Lemma 262.2 | Lokale Kosten: cost(B) = O(1), cost(J) ≤ (\|R₁\|+\|R₂\|+\|R₁⋈R₂\|)·poly(N), cost(P) ≤ \|R\|·poly(N), Q/X/M poly(N) | BEWIESEN | 53–57 | — | n.a. |
| Lemma 262.3 | q_H := \|R_H\| ≤ 2^{min(\|S_H\|,d_H)} | BEWIESEN | 59–62 | — | schwer |
| Thm 262.4 (UB-4) | T(F) ≤ T_construct(𝒟)+poly(N)·Σ_{H∈𝒟} q̂_H mit q̂_H ≤ 2^{min(\|S_H\|,d_H)}; Knotenzahl ≤ 3\|C\|+\|V\| | BEWIESEN (aus 262.1–262.3) | 64–70 | — | n.a. |
| Prop 262.5 | T(F) ≥ max_H q_H für Auswertung mit expliziten Relationen; also für diese Methodenklasse: polynomiell auf allen F ⇔ uniforme poly-Zeit-Konstruktion von 𝒟 mit max_H q̂_H ≤ poly(N) | BEWIESEN | 72–78 | — | n.a. |
| §4 | Nicht abgeleitet: max_H q̂_H ≤ poly(N) für alle F; M-Operator wird durch explizite Relationen nicht simuliert (strenge Lücke); RC-1-greedy ~2^{0.72 n₃} (eine Reihenfolge, endlich, keine Schranke) | OFFEN | 83–86 | — | n.a. |
| §4 Symbolisch | Thm 262.1 ist repräsentationsunabhängig; Klasse 𝒞 mit (i) Abschluss unter J,P,Q,X,M in poly Größe, (ii) Exact-One O(1), (iii) polynomieller Leerheitstest wäre äquivalent zu Positive 1-in-3 ∈ P; keine bekannt | OFFEN (äquivalent zum Ziel) | 87–91 | — | n.a. |
| §5 | Ressourcenschutz (binding für das Programm): Wallzeit/RAM/Disk-Grenzen, Brute Force nur lokal | Betriebsregel (kein mathematischer Satz) | 93–99 | — | n.a. |

- Schranken: q̂_H ≤ 2^{min(|S_H|,d_H)}; T ≤ T_construct+poly(N)·Σ q̂_H; Nodes ≤ 3|C|+|V|.
- Gegenbeispiele: Zyklusfamilie T261.3 (M entscheidet ohne Relationen; Relationen 2^{n/2}). Korrekturen: keine („UB-4 derived, not assumed“).
- Verweise: Vorgänger T261; Nachfolger T263 (UB-4-Äquivalenz 263.6), T264 (RGB-Form 264.3), T268 (Komposition), V10–V12.

## T263 — Rank surplus Δ = 2r − n, coverage of V12 operators, status of UB-4
Datei: `/root/fruits/research/PNP-001/theory/T263-rank-surplus-and-ub4-equivalence-2026-12-02.md` (131 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §0 Tab. | V12-Verifikation: Thm 1.1 (mask(E) = 0x16, CSP({0x16}) NP-vollständig, Bits j=1,2,4: 2+4+16 = 22) PROVED (NP-Härte Schaefer 1978); Def 1.2 (τ_exist = 0) Rechenkonvention; Thm 9.18 (r ≥ ⌈n/2⌉) = T261.1; Thm 9.21 (n = 2r ⇒ [I\|Zyklusinzidenz], stets SAT) PROVED; Thm 9.22 (Kegel: Nullität 2(h+1), SAT ⇔ H bipartit) PROVED (Folklore für 3-Färbbarkeit des Kegels); Prop 11.6 (Schedule) PROVED als totaler korrekter Algorithmus, polynomiell auf Zweigen 1–3, Schritt 4 2^{⌊n/2⌋}·poly; Prop 11.7 PROVED (u_j = L(N)−j, Ψ = 0) | BEWIESEN (Handverifikation; Skript delta_surplus.py teils) | 8–16 | — | n.a. (Thm 1.1: kurz) |
| §0 Nov. | Thm 9.18/9.21: elementares Doppelzählen + Schnitt-Parität; Literatur zu GF(2)-Rängen 3-sparser Inzidenzmatrizen nicht geprüft | EXTERN (Neuheit NOT REVIEWED) | 18 | — | n.a. |
| T263.1 | Surplus-Zerlegung: Δ := 2r−n ≥ 0; für jede Basis 2Δ = a+b+c (a = Zeilengewicht-Defizit, b = Spaltenüberschuss, c = Basiszeilen ohne private Einheitsspalte); ER-1 = a=b=c=0 | BEWIESEN + VERIFIED-Skript (384 167 + 2000 Instanzen) | 32–40 | — | kurz |
| T263.2 | d = (n−Δ)/2; Fallback RB-4 2^{(n−Δ)/2}·poly(N); Δ ≡ n (mod 2); Additivität über disjunkte Vereinigung | BEWIESEN | 42–46 | — | kurz |
| T263.3 | Padding-Invarianz: F⊔C_h (V12-Zyklusfamilie, Δ=0) hat gleiches Δ und gleiche Erfüllbarkeit, n und d je +h; nur absolutes Δ strukturell invariant | BEWIESEN | 48–52 | — | kurz |
| T263.4 | Extremalklasse n = 2r ist entscheidungstrivial (SAT); poly-Zeit-Abbildung Φ in Δ=0, SAT-erhaltend, kann für UNSAT-Eingaben nicht existieren | BEWIESEN (aus 9.21) | 54 | — | n.a. |
| T263.5 | Reduktionsfamilie: d ≥ 0.276 n′ (Thm 4.3), Δ ≤ 0.448 n′; gemessen Δ/n ∈ [0.443,0.446], d/n ∈ [0.277,0.278] für n₃ ≤ 30; passende lineare untere Schranke für Δ nicht bewiesen | BEWIESEN (Schranke) + VERIFIED-Skript; Untergrenze OFFEN („NOT PROVED“) | 57–60 | — | n.a. |
| §2 | V12-Operatoren decken Δ = 0, parität-inkonsistent, Grad ≤ 2, Zwillinge, Kegel; Δ ≥ 1 NICHT abgedeckt; Reduktionsfamilie liegt im Band Δ, d = Θ(N) | BEWIESEN (Befund) | 64–71 | — | n.a. |
| H263 | Positive 1-in-3-SAT ist FPT in Δ: T(F) ≤ 2^{O(Δ)}·poly(N); impliziert nicht P=NP (Δ = Θ(N) auf Reduktionsfamilie, konsistent mit ETH) | OFFEN (testbar) | 73–79 | — | n.a. |
| T263.7 | N₃ := Anzahl Occupancy-Variablen vom Grad ≥ 3: T(F) ≤ 2^{N₃}·poly(N) (Verzweigung, danach alle Grade ≤ 2, Thm 3.2) | BEWIESEN | 81–88 | — | n.a. |
| T263.8 | Unabhängige-Zeilen-Fall (m = r): N₃ ≤ b ≤ 2Δ ⇒ T ≤ 2^{2Δ}·poly(N); mit RB-4 T ≤ 2^{2n/5}·poly | BEWIESEN | 90–94 | — | n.a. |
| Lemma L263 | Allgemein N₃ ≤ c·Δ | OFFEN (VERIFIED finite: N₃ ≤ 2Δ+2 für Δ ≥ 1, N₃ = 0 für Δ = 0; exhaustiv n₀ ≤ 7, m ≤ 6 und Hill-Climbing n₀ ≤ 30) | 96–100 | — | n.a. |
| T263.6 | UB-4 äquivalent zu Polynomzeit: für festes totales deterministisches D: (i) T_D(N) ≤ poly(N) ⇔ (ii) ∃ Polynome p,B,Q, Zähler u_j, Potential Ψ ≥ 0 mit UB-4 auf jedem Lauf | BEWIESEN | 105–111 | — | n.a. |
| T263.6 Folge | Erweiterung von UB-4 auf Schritt 4 ist dieselbe Aussage wie polynomieller Algorithmus für Eingaben, die Schritt 4 erreichen; Potentialmethode ist Zertifikatsformat, keine Polynomialitätsquelle; Strukturgrund: Klauselgadgets haben private Variablen a, d; Ax = 1 stets lösbar; Schritt 4 kostet 2^d·poly mit d ≥ 0.276 n′ | BEWIESEN (Strukturgrund) / OFFEN | 113–118 | — | n.a. |
| §4 | Ungelöste Folgerung: uniforme Transformation, die Eingaben mit Δ ≥ 1 außerhalb Kegel/Matching in poly. Arbeit entscheidet; nächstes Ziel H263 via „non-basis row attachment lemma“ | OFFEN | 128–131 | — | n.a. |

- Schranken: 2Δ = a+b+c; d = (n−Δ)/2; T ≤ 2^{(n−Δ)/2}·poly(N); T ≤ 2^{N₃}·poly(N); T ≤ min(2^{(n−Δ)/2}, 2^{2Δ})·poly ≤ 2^{2n/5}·poly (nur Klasse m = r).
- Gegenbeispiele: keine; Hinweis: iter30 (845 s) lieferte keine Ableitung, 0 Proofbook-Einträge; Ergebnisse von Claude als Fallback (Z. 101).
- Korrekturen: Hinweis auf eigenen älteren Entwurf (in T265 als SUPERSEDED benannt).
- Verweise: Vorgänger T261, T262, V12; Nachfolger T264, T265 (Integration V14).

## T264 — Recursive RGB-space composition
Datei: `/root/fruits/research/PNP-001/theory/T264-recursive-rgb-space-composition-2026-12-02.md` (137 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Thm 264.1 | Anzahl der S₃-Orbits von 3-Färbungen von n Knoten: K(n) = (3ⁿ+3)/6 = S(n,1)+S(n,2)+S(n,3) (Burnside: Identität 3ⁿ, 3 Transpositionen je 1, 3-Zyklen 0) | BEWIESEN + VERIFIED-Skript (n = 1..10) | 16–33 | — | decide |
| Folge | K(n) ≥ 3ⁿ/6; Quotient durch festes S₃ entfernt nur Konstantfaktor ≤ 6 | BEWIESEN | 35 | — | kurz |
| Thm 264.2 | Exakte Komposition: jede Ableitung erfüllt R_H = Sol(H) (strukturelle Induktion wie T262.1); Graph 3-färbbar ⇔ Wurzelrelation {∅-Partition}; Relative Farbpermutationen: k = 2,3: 1; k = 1: 2; k = 0: 6 Ausrichtungen | BEWIESEN + VERIFIED-Skript (300 Zufallsgraphen v ≤ 9) | 50–65 | — | n.a. |
| Thm 264.3 | RGB-Form UB-4: T(G) ≤ T_construct(𝒟)+poly(N)·Σ_H q̂_H, q̂_H ≤ K(\|S_H\|) = (3^{\|S_H\|}+3)/6; T(G) ≥ max_H q_H; polynomiell auf allen G ⇔ uniforme Konstruktion mit max_H q̂_H ≤ poly(N) | BEWIESEN | 69–77 | — | n.a. |
| Cor 264.4 | max_H \|S_H\| ≤ log₃(6·N^c−3) ⇒ T ≤ T_construct+poly(N)·N^c·\|𝒟\|; \|𝒟\| ≤ 3e+v (beschränkte Baumweite, 3^{tw}·poly aus Gedächtnis) | BEWIESEN | 79–81 | — | n.a. |
| Prop 264.5 | Schnittstellen auf Expandern: max_H \|S_H\| ≥ bw(G) ≥ (2/3)(tw(G)+1) (Robertson–Seymour, aus Gedächtnis); für beschränkt-Grad-Expander tw = Θ(v); 3-Färbbarkeit NP-vollständig auf 4-regulären Graphen | BEWIESEN (aus zitierten Fakten) | 83–87 | — | n.a. |
| Prop 264.5 Grenze | Nicht bewiesen: dass realisiertes q̂_H superpolynomiell ist (K nur obere Schranke; Kegel: XOR-Coset ≤ 2^{Rangdefizit}) | OFFEN | 89 | — | n.a. |
| Mess. | Zufällige 4-reguläre Graphen v = 8..14, BFS: max realisiertes q 30/60/127/74 (v = 8/10/12/14), max \|S\| 6/7/7/7, K(\|S\|) 122/365/365/365; realisierte Relationen 8–35 % von K; kein Wachstumsgesetz | VERIFIED-Skript (eine Reihenfolge je Größe) | 91–100 | — | n.a. |
| Prop 264.6 | Rangdaten der RGB-Kodierung (v Knoten, e Kanten, Mindestgrad ≥ 1): twin-frei, n = 3v+3e, r = v+3e, d = 2v, Δ = 3e−v ≥ v/2; trifft nie Δ = 0 (Thm 9.21); Paritäts-Fallback 4^v; Orbit-Raum ≈ 3^v/6; Occupancy-Kompression untätig; S₃ einzige Symmetrie | BEWIESEN + VERIFIED | 104–121 | — | n.a. |
| §6 | Ungelöste Folgerung: uniforme poly-Zeit-Wahl eines Kompositionsbaums mit max_H q̂_H ≤ poly(N) auf jedem Graphen; muss auf beschränkt-Grad-Expandern gelten; = (U) von T261 in RGB-Form | OFFEN | 133–136 | — | n.a. |

- Schranken: K(n) = (3ⁿ+3)/6; T ≤ T_construct+poly(N)·Σ K(|S_H|); logarithmische Schnittstellen ⇒ polynomiell; Prop 264.5: Schnittstelle ≥ (2/3)(tw+1) bei Expandern.
- Gegenbeispiele: keine. Korrekturen: keine. SAT-Tabellen/Zählgesetz: K(n) = (3ⁿ+3)/6; Mess. (s. o.).
- Verweise: Vorgänger V12/V13 §2.1, Thm 1.1, Def 1.2, Thm 9.21–9.23, Prop 11.8, T262, T263; Nachfolger T265 (Integration V14), T267 (Expander-Trennung).

## T265 — Verification of owner V13 §9.22–9.24 and the domination branch
Datei: `/root/fruits/research/PNP-001/theory/T265-owner-v13-verification-and-domination-branch-2026-12-02.md` (40 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| V13 Prop 9.23 | K(b) = (3^b+3)/6; Orbitgröße (3)_j; identisch mit T264.1 | BEWIESEN + VERIFIED-Skript (n ≤ 10) | 9 | — | decide |
| V13 Thm 9.24 | Relative-Permutations-Kontraktion, (3−k)! Ausrichtungen; identisch mit T264.2 | BEWIESEN + VERIFIED-Skript (300 Graphen) | 10 | — | n.a. |
| V13 Cor 9.25 | Clique-Schnittstellen der Größe ≤ 3: Zusammenkleben 3-färbbarer Graphen längs einer Clique erhält 3-Färbbarkeit (Standard, aus Gedächtnis); lokale Entscheidungen bleiben separate Kosten | BEWIESEN (Standard) | 11 | — | n.a. |
| V13 Thm 9.26 | Dominierendes Dreieck → 2-SAT (Listen der Größe ≤ 2; Edwards 1986/Erdős–Rubin–Taylor 1979, aus Gedächtnis); Technik Standard | BEWIESEN (Standard) | 12 | — | n.a. |
| T265.1 | Für jede dominierende Menge D wird 3-COL(G) mit Zeuge in Zeit K(\|D\|)·poly(N) entschieden (ein Vertreter je S₃-Orbit proper auf G[D], Listen ≤ 2 ⇒ 2-SAT) | BEWIESEN + VERIFIED-Skript (400/400 Graphen) | 18–20 | — | n.a. |
| T265.1 Folge | Thm 9.26 = Fall \|D\| = 3, Dreieck; Ore: γ ≤ v/2 ⇒ T ≤ 3^{v/2}·poly (bekannte Algorithmen schneller: Beigel–Eppstein O(1.3289^n), aus Gedächtnis; keine Neuheit); beschränkter Grad: γ ≥ v/(deg+1), Zweig exponentiell auf Expandern; ETH sagt 2^{o(v)} unmöglich | BEWIESEN / EXTERN | 22–25 | — | n.a. |
| Integration | V14 §9.25/Thm 9.27 (T263), §9.26/Thm 9.28 (T264.3–264.6), Thm 9.29 (T265.1), Prop 11.8 (T263.6); Einleitung unverändert | Verwaltungsangabe | 29–34 | — | n.a. |
| Abschluss | Ungelöste Folgerung unverändert: realisierte RGB-Signaturen oder Schritt-4-Arbeit müssen auf beschränkt-Grad-Expandern und 3-SAT-Reduktionsbildern polynomiell sein; dort Δ, d, Schnittstellenweite und γ linear | OFFEN | 40 | — | n.a. |

- Schranken: T ≤ K(|D|)·poly(N) für dominierendes D (Gültigkeit: G ohne isolierte Knoten); T ≤ 3^{v/2}·poly (Ore).
- Gegenbeispiele: keine. Korrekturen/Rücknahmen: eigener früherer Entwurf `PNP-001-V13-claude-draft-SUPERSEDED-2026-12-02.md` (Z. 14) wegen konfligierender Theorem-Nummern ersetzt.
- Verweise: Vorgänger T263, T264, V13; Nachfolger T266, V14.

## T266 — Verification of owner V14 §9.25–9.29 and counting strength of exact tensor trains
Datei: `/root/fruits/research/PNP-001/theory/T266-owner-v14-verification-and-tt-counting-2026-12-02.md` (34 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| V14 Prop 9.27 (MI-1) | Drei One-Hot-Produkte summieren zu a+b+c−2(ab+ac+bc)+3abc; mod 2 = a⊕b⊕c⊕abc | BEWIESEN (von Hand) | 10 | — | decide |
| V14 (MI-3) | Zentrum des Würfels liefert 2⁻ⁿ·#F | BEWIESEN | 11 | — | kurz |
| V14 Prop 9.28 (MI-4) | Bedingung auf geteilte Variablen | BEWIESEN | 12 | — | kurz |
| V14 Thm 9.29 (MI-5) | A = J−I = 2P−Q mit komplementären Idempotenten P = J/3, Q = I−J/3 | BEWIESEN | 13 | — | kurz |
| V14 Thm 9.30 (MI-7, MI-8) | Standard-TT-Kontraktion | BEWIESEN | 14 | — | n.a. |
| Gleichheits-TT-Rang | Rang 2ᵏ in sequentieller Ordnung, ≤ 2 in verschränkter Ordnung | BEWIESEN | 15 | — | kurz |
| V14 Prop 9.31 | χ(G[K̄_s]) = χ(G) | BEWIESEN | 16 | — | kurz |
| T266.1 | Exakte polynomielle TTs für jede Instanz ergäben polynomielle Berechnung von #F (MI-8); #Positive-1-in-3-SAT ist #P-vollständig (Creignou–Hermann 1996, aus Gedächtnis) ⇒ FP = #P, stärker als P=NP | BEWIESEN (bedingt auf zitierte #P-Vollständigkeit) | 22–24 | — | n.a. |
| Mess. | Zufällige positive 1-in-3-Instanzen n ∈ {10,12,13}, alle Schnitte der natürlichen Ordnung: Rang über GF(2³¹−1) = Zahl der verschiedenen nichtnullen Zeilen = expliziter Relationsgröße q; keine rationale Kompression über explizite Relationen beobachtet; TT-Gewinne kommen aus der Variablenordnung | VERIFIED-Skript (endlich) | 28–30 | — | n.a. |
| Abschluss | Ungelöste Folgerung unverändert (polynomielle realisierte Signaturen oder TT-Ränge in gleichmäßig berechenbarer Ordnung auf Expandern/Reduktionsbildern) | OFFEN | 34 | — | n.a. |

- Schranken: keine neuen. Gegenbeispiele: keine. Korrekturen: eigener V14-Entwurf (`…-V14-claude-draft-SUPERSEDED…`) ersetzt, in V15 §9.30–9.31/Prop 11.8 umnummeriert (Z. 4).
- Verweise: Vorgänger T265; Nachfolger T267, V15.

## T267 — Expander separation: exponential realised RGB signatures, polynomial decision
Datei: `/root/fruits/research/PNP-001/theory/T267-expander-separation-signatures-vs-decision-2026-12-02.md` (108 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Unabh. Prüfung | Frischer Referee-Agent prüfte den Beweis von Hand: VERIFIED für Lemmas 267.1–267.3 und q_t-Schranke; Korrekturen angewandt (Konstante, q ≥ i/4, Zitat Morgenstern statt LPS, Scope des Arbeitsanspruchs) | VERIFIED (unabhängiger Agent, von Hand; nicht maschinell) | 5–7 | — | n.a. |
| Lemma 267.1 | G bipartit ⇒ für jedes E′ ⊆ E mit Mittelmenge S: q ≥ i_G(S)/4 (i_G(S) = Zahl der unabhängigen Mengen von G in S); Beweis via c_I; lokal geprüft an 2218 Paaren; auf /4 geschärft (vorher /6) | BEWIESEN + VERIFIED-Skript | 21–36 | — | schwer |
| Lemma 267.2 | Max-Grad Δ_G: jede S ⊆ V enthält unabhängige Menge ≥ \|S\|/(Δ_G+1), also i_G(S) ≥ 2^{\|S\|/(Δ_G+1)}; Δ_G = 4: ≥ 2^{\|S\|/5} | BEWIESEN | 38–44 | — | kurz |
| Lemma 267.3 | d-regulär auf v Knoten, Vertex-Expander h > 0: jede volle kantenbasierte Branch-Dekomposition hat Baumkante t mit \|S_t\| ≥ ε·v, ε := h/(3(1+h)) | BEWIESEN (Referee: VALID, Konstante korrigiert) | 46–65 | — | schwer |
| Thm 267.4 | Für unendlich viele bipartite 4-reguläre Vertex-Expander mit konstantem h > 0 (zufällig, Morgenstern q = 3, MSS; LPS keine 4-regulären — Referee-Korrektur): (a) jede volle kantenbasierte Kompositionsbaum-Dekomposition hat Knoten mit q_t ≥ 2^{εv/5}/4 — jeder explizit schreibende Evaluator hat Arbeit ≥ 2^{Ω(v)}; (b) 3-Färbbarkeit jedes bipartiten Graphen in O(v+\|E\|) entscheidbar (BFS), Antwort JA | BEWIESEN (gegeben Existenzfakt aus Gedächtnis) | 67–84 | — | n.a. |
| Folge 1 | Kardinalität expliziter Signaturen ist keine untere Schranke für Entscheidungskomplexität; „max q̂ ≤ poly“ hinreichend, nicht notwendig; Suche nach polynomieller expliziter Signaturkardinalität als notwendige Bedingung wird eingestellt | BEWIESEN (Konsequenz); Programmentscheidung: eingestellt (**DO-NOT-RE-ATTACK-artig**, Owner-Order 2026-12-02) | 88–91 | — | n.a. |
| Folge 2–3 | Übrig: uniformer **symbolischer** Evaluator (Darstellung der realisierten Signaturmengen mit poly Kosten); für alle Eingaben äquivalent zu P=NP (Prop 11.8); Thm 267.4 ist Trennung für eine Methodenklasse, kein Schritt zu Untergrenze oder P=NP | OFFEN | 92–99 | — | n.a. |
| Ausführung | iter31 (mission 2788c376) nach Verifikation auf Owner-Order beendet, kein Ergebnis geschrieben; in V15 Lemmas 9.36–9.37, Thm 9.38 integriert | Verwaltungsangabe | 105–108 | — | n.a. |

- Schranken: q_t ≥ 2^{εv/5}/4, ε = h/(3(1+h)) (Gültigkeit: bipartite 4-reguläre Vertex-Expander; Arbeit ≥ 2^{Ω(v)} nur für Evaluatoren, die jede realisierte Signatur über einen kantenbasierten Kompositionsbaum ausschreiben).
- Gegenbeispiele: Trennung selbst (exponentielle realisierte Signaturen bei linearer Entscheidungszeit auf bipartiten Graphen).
- Korrekturen: Konstante /6 → /4; Zitat LPS → Morgenstern; Scope des Arbeitsanspruchs.
- Verweise: Vorgänger T264 (Prop 264.5), T262.5 (Arbeit ≥ max q); Nachfolger T268 (Thm 9.38 zitiert), V15.

## T268 — General composition law for CSP({0x16}) and its exact algebraic boundary
Datei: `/root/fruits/research/PNP-001/theory/T268-general-composition-law-and-algebraic-boundary-2026-12-02.md` (125 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Thm 268.1 | Exaktheit: Contract(H₁,H₂;Y) := ∃Y(H₁∧H₂) (J gefolgt von P aus T262); Basis, Invariante, Rekursionsschritt unabhängig von Klasse 𝒞; F SAT ⇔ Sol(root) = {()} | BEWIESEN | 18–23 | — | n.a. |
| Lemma 268.2 | Syntaktische Klasse 𝒞_syn ist zulässig mit linearer Größe (Wurzel O(m+n), Prop 1.3) | BEWIESEN | 32–36 | — | n.a. |
| Thm 268.3 | Erhaltung: T_D(F) ≤ T_construct+T_{Empty_𝒞}(root)+T_output; äquivalent: (a) CSP({0x16}) ∈ P; (b) zulässiges 𝒞 mit poly Leerheitstest auf polynomgroßen Wurzeln; (c) Empty_{𝒞_syn} ∈ P | BEWIESEN | 38–50 | — | n.a. |
| Folge | Komposition ist Umformulierung des Ziels, keine Reduktion; Schwierigkeit konzentriert in der Wurzel-Auswertung | BEWIESEN (Einordnung) | 52–60 | — | n.a. |
| Prop 268.4 | Blow-up G₀[K_{2^t}] ersetze Variablen durch 2^t Zwillinge, Occupancy-Quotient Q gibt G₀ zurück | WIDERLEGT/zurückgenommen (T270 §1: verwechselt Cliquen-Blow-up mit Variablenzwillingen) | 64–68 | — | n.a. |
| Prop 268.5 | Involutive Basiswechsel M mit (M^{⊗t})² = I erhalten Interface-Summen: Σ_y f(y)g(y) = Σ_s (M^{⊗\|Y\|}f)(s)·((M^{⊗\|Y\|})^{−T}g)(s) | BEWIESEN, aber nur Wert und formale Termzahl (T270 §2 präzisiert: effektiver Träger kann kollabieren 2^t → 1) | 72–78 | — | n.a. |
| Prop 268.6 | D(F) = 1[F̃(½,…,½) > 0]; Entscheidung via Zentrumswert braucht Exaktheit auf Auflösung 2^{−n−1} | BEWIESEN (aus MI-3, MI-4) | 82 | — | n.a. |
| Prop 268.7 | Jedes Polymorphismus von R_E ist eine Projektion (endlich additives {0,1}-Maß μ(A) = f(1_A)); algebraischer Gehalt der bekannten NP-Vollständigkeits-Klassifikation; keine untere Schranke; Bulatov–Zhuk schließt P=NP nicht aus; ändert (EVAL) nicht; Prüfskript auf Owner-Order gelöscht | BEWIESEN (endliche Additivität; keine Suche) | 93–105 | — | n.a. |
| (EVAL) | Es gibt zulässige Repräsentationsklasse 𝒞 ⊇ {0x16}, abgeschlossen unter Contract (und Q, X, M) in poly Größe, mit poly Leerheitstest auf jeder Wurzel | OFFEN (äquivalent zu CSP({0x16}) ∈ P; kandidatenspezifische Scheiterstellen benannt) | 115–123 | — | n.a. |

- Schranken: keine neuen. Gegenbeispiele: keine neuen. Korrekturen/Rücknahmen: Props 268.4, 268.5 (korrigiert durch T270, Kopfvermerk Z. 64–66).
- Verweise: Vorgänger V15 (Def 1.2, Prop 1.3, Thms 9.24, 9.29–9.38, Prop 11.8), T262–T267; Nachfolger T269, T270 (Korrektur), T271.

## T269 — XOR-compensated defect representation: interpolation, Bonferroni hierarchy, Möbius compensation
Datei: `/root/fruits/research/PNP-001/theory/T269-xor-compensated-defect-representation-2026-12-02.md` (95 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Hinweis | „Der Blow-up erzeugt nur Zwillinge“ (Nebenbemerkung zu Q) | WIDERLEGT/zurückgenommen (T270 §1 Korrektur im Text, Z. 9) | 9 | — | n.a. |
| Thm 269.1 | XOR-Defekt-Identität: Sol(F) = A∖⋃_j B_j (A = {x : Ax ≡ 1 mod 2}, B_j = {x∈A : x_a = x_b = x_c = 1}); jedes B_S affin, Größe per Gauß in poly(N) | BEWIESEN + VERIFIED-Skript (300/300) | 15–19 | — | kurz |
| Prop 269.2 | F̃(½,…,½) = #F/2ⁿ = (\|A\|/2ⁿ)·Pr_{x∼U(A)}[x ∉ ⋃_j B_j] (MI-3 + 269.1) | BEWIESEN | 23–25 | — | n.a. |
| Prop 269.3 | Bonferroni: für ungerades k, gerades k′: \|A\|−S₁+S₂−…−S_k ≤ #F ≤ \|A\|−S₁+S₂−…+S_{k′}; Level-K-Entscheider O(m^K·poly(N)) korrekt (SAT/UNSAT/UNDECIDED), exakt bei K = m | BEWIESEN + VERIFIED-Skript (k ≤ 2) | 33–44 | — | kurz |
| Prop 269.4 | Derandomisierter Zeuge: ist \|A\|−S₁ > 0, wird Zeuge deterministisch mit n·O(m) Eliminationen gefunden (pessimistischer Schätzer φ := \|A_fix\|−Σ_j\|B_j∩A_fix\|) | BEWIESEN + VERIFIED-Skript (119 Instanzen) | 46–50 | — | n.a. |
| Hinr. Bed. | Σ_j 2^{−c_j} < 1 ⇒ SAT mit polynomiellem Zeugen (c_j Kodimension von B_j in A, ≤ 3; c_j = 0 ⇒ UNSAT); auf dichten Instanzen (m ≫ 8) fehlschlagend | BEWIESEN (Hinweis: „c_j ≤ 3“ später durch Erratum auf ≤ 2 korrigiert, siehe T271) | 52–54 | — | n.a. |
| Prop 269.5 | Möbius-Kompensation: #F = Σ_{U∈𝓛} c_U·\|A∩{x_U=1}\|, c_U = Σ_{S:V(S)=U}(−1)^{\|S\|} (im Allgemeinen nicht ±1); Stützgröße \|{U : c_U ≠ 0}\| nicht durch m^k beschränkt | BEWIESEN | 60–66 | — | n.a. |
| §5 | (A; Liste gepinnter Tripel) abgeschlossen unter Konjunktion linear, nicht unter ∃-Projektion; Wurzel: Affine Pin Cover (APC): Gegeben affines A ⊆ GF(2)ⁿ und Tripel T₁..T_m, entscheide A ⊆ ⋃_j {x_{T_j} = 111}; APC = (EVAL) für diese Klasse, äquivalent CSP({0x16}) | BEWIESEN (Äquivalenz) | 70–78 | — | n.a. |
| §6 | Ungelöste Folgerung: APC ∈ P, äquivalent uniforme Schranke für das Bonferroni-Level K(F) oder die Möbius-Stütze \|{U : c_U ≠ 0}\| (nicht abgeleitet) | OFFEN | 91–95 | — | n.a. |

- Schranken: Bonferroni-Level K: Zeit O(m^K·poly(N)) (korrekt, evtl. UNDECIDED); Σ_j 2^{−c_j} < 1 ⇒ SAT.
- Gegenbeispiele: keine. Korrekturen/Rücknahmen: Nebenbemerkung Blow-up/Zwillinge (Z. 9, durch T270 §1); „c_j ≤ 3“ (T271-Erratum: Kodimension ≤ 2).
- Verweise: Vorgänger T268, MI-3 (T266), V12 Thm 9.18; Nachfolger T270 (Korrektur), T271, V17 Thm 9.44.

## T270 — Exact algebraic cancellation of interface sums: the effective-support law
Datei: `/root/fruits/research/PNP-001/theory/T270-effective-support-and-exact-cancellation-2026-12-02.md` (143 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Korrektur | Clique-Blow-up G[K_s] (Kopien paarweise adjazent = geschlossene Zwillinge) vs unabhängiger Blow-up G[K̄_s] (Kopien nicht adjazent = falsche Zwillinge, χ erhalten); „G₀[K_{2^t}] ersetzt jede Variable durch 2^t Zwillinge, Occupancy-Quotient liefert G₀“ — zurückgenommen: konfundierte Clique-Blow-up, Variablenzwillinge, unabhängige-Faser-Blow-up; für s ≥ 2 und E(G) ≠ ∅ enthält G[K_s] K_{2s}, χ ≥ 4 | WIDERLEGT/zurückgenommen (korrigiert V15 Prop 9.42.1, T268.4, ersten Satz T269 §1); BEWIESEN + VERIFIED (s = 2 am Dreieck) für Korrektur | 11–30 | — | decide |
| §1 Gültig | (a) Universal Blow-Up Theorem für G[K_{2^t}] als strukturelle Invariante; (b) Prop 9.31 für G[K̄_{2^t}]; (c) Occupancy-Quotient für Exact-One-Variablen mit identischer Inzidenzspalte | BEWIESEN (je Objekt, keine Übertragung) | 23–26 | — | n.a. |
| §2 | Z = Σ_y f(y)g(y) = (Hf)ᵀ(H^{−ᵀ}g) bewahrt Wert und formale Indexmenge, nicht Zahl der nichtnullen Produkte/Arbeit; korrigiert V15 Prop 9.42.2 / T268.5 | BEWIESEN | 34–44 | — | kurz |
| Bsp 270.1 | H = [[1,1],[1,−1]], f = g = (1,1): Hf = (2,0), H^{−ᵀ}g = (1,0); t-fache Tensorpotenzen: Hf^{⊗t} = 2^t e₀, Dual e₀; Schnittträger 2^t → 1, Z = 2^t exakt | BEWIESEN + VERIFIED-Skript (t ≤ 6) | 36–40 | — | decide |
| Thm 270.2 | Effektiver-Träger-Gesetz: H = ⊗H_y (2×2 rational invertierbar, Bitgröße O(1)); mit f̂ als expliziter dünner Liste (Länge L_f, Zeit T_f) und ĝ per Punktauswertung (τ_g) oder dünner Liste: W = T_f+min(L_f·τ_g, T_g+O((L_f+L_g)log(L_f+L_g)))·poly(b); b ≤ b₀+O(\|Y\|) | BEWIESEN | 48–58 | — | n.a. |
| Thm 270.3 | Angepasste Basis: für jedes f ≠ 0 ∈ ℚ^k existiert H mit Hf = e₁; dann s ≤ 1, einziger Koeffizient (H^{−ᵀ}g)₁ = fᵀg = Z; minimaler effektiver Träger ≤ 1 für jede Kontraktion (Arbeit wandert in die Konstruktion von H) | BEWIESEN + VERIFIED-Skript (100 Instanzen) | 64–68 | — | kurz |
| Thm 270.4 | Boolesche Starrheit: über 𝔹 = ({0,1},∨,∧) ist jede invertierbare Matrix Permutationsmatrix; 𝔹 und ℝ_{≥0} nullsummenfrei; Entscheidungssemiring ohne exakte Kürzung | BEWIESEN + VERIFIED-Skript (k = 3) | 72–76 | — | decide |
| Prop 270.5 | Exakte Ringlifts: (a) über ℚ mit positiven Gewichten: D = 1[Z_w > 0] exakt, uniforme poly-Auswertung für alle F ergäbe FP = #P (Creignou–Hermann, Dyer–Goldberg–Jerrum, Cai–Lu–Xia, aus Gedächtnis); (b) über GF(p) kann Z_w mod p auf erfüllbaren F verschwinden, ⊕Exact-One ⊕P-vollständig (Faben), Isolation (Valiant–Vazirani) | BEDINGT (auf zitierte Vollständigkeitsresultate) | 78–88 | — | n.a. |
| Lemma 270.6 | Interne Transformationen kürzen sich: H_e auf einem Port und H_e^{−ᵀ} auf dem anderen jeder kontrahierten Kante e lässt Netzwerkwert unverändert | BEWIESEN | 92–96 | — | n.a. |
| Prop 270.7 | WHT von E = 1[\|x\|=1]: Ê(z) = 3−2\|z\|, überall nichtnull (Träger 8/8); E = P_odd−δ₁₁₁ exakt; gemischte Basis: Paritätsteile affin (Gauß), δ-Teile pinnen, Kreuzentwicklung = Möbius-Entwicklung #F = Σ_U c_U\|A∩{x_U=1}\| (Prop 9.46) | BEWIESEN + VERIFIED | 98–107 | — | decide |
| Thm 270.8 | Gemischte-Basis-Evaluator berechnet D(F) in W(F) ≤ poly(N)·(\|{U : c_U ≠ 0}\|+T_supp(F)); polynomiell auf: parität-inkonsistent (A = ∅), Δ = 0 (Thm 9.21), Σ_j 2^{−c_j} < 1, beschränkt viele Tripel; keine bewiesene Schranke für \|{U: c_U ≠ 0}\| auf allen F; Zählroute unter FP ≠ #P nicht uniform polynomiell | BEWIESEN (Schranke); Gesamtschranke OFFEN | 109–124 | — | n.a. |
| (CANCEL) | Polynomialzeit-berechenbare Familie von Randtransformationen oder entscheidungserhaltender Ringlift, so dass jede komponierte Hyperkante jedes Exact-One-Systems polynomgroßen symbolischen effektiven Träger mit polynomieller Summationsregel hat | OFFEN (Form von (EVAL) für Kürzungsdarstellungen; keine bewiesene Implikation); „P=NP=coNP nicht gezogen“ | 137–143 | — | n.a. |

- Schranken: W = T_f+min(L_f·τ_g, T_g+O((L_f+L_g)log(L_f+L_g)))·poly(b); b ≤ b₀+O(|Y|); W(F) ≤ poly(N)·(|{U: c_U ≠ 0}|+T_supp(F)).
- Gegenbeispiele: Bsp 270.1 (Träger 2^t → 1).
- Korrekturen/Rücknahmen (T270 korrigiert): V15 Prop 9.42.1/9.42.2, T268.4, T268.5, erster Satz T269 §1. Komposition 268.1/9.39 und Erhaltungssatz 268.3/9.40 nicht wieder geöffnet.
- Verweise: Vorgänger T268, T269; Nachfolger T271 (Thm 9.47–9.53 zitiert), V17 (Thm 9.44–9.46), iter33.

## T271 — Primal–dual XOR compensation
Datei: `/root/fruits/research/PNP-001/theory/T271-primal-dual-xor-compensation-2026-12-02.md` (153 Z.)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Lauf | Einmaliger Lauf n ≤ 11, 200 Zufallsinstanzen, k ≤ 15: 105 UNSAT durch Elimination allein (stimmt mit Brute Force); 95 Instanzen mit allen Identitäten exakt; max min(d_P,d_D) = 5 | VERIFIED-Skript | 10–13 | — | n.a. |
| Thm 271.1 | Prozedur R (R0: c_j = 0 ⇒ UNSAT; R1: c_j = 1 ⇒ A ∩ {x_v = 0}, Klausel löschen; R∅: B_j = ∅ ⇒ Klausel löschen; R2/R3 bleiben): jede Regel erhält Sol(F) exakt; Stopp nach ≤ m+d Runden, je Runde poly(N) Eliminationen | BEWIESEN + VERIFIED-Skript | 21–35 | — | n.a. |
| Thm 271.2 | Primal–Dual-Kontraktion: #F = 2^{d−ρ}Σ_{u∈im L}Π_j g_j(u_j) (primal), #F = 2^{d−k}Σ_{λ∈ker Lᵀ}Π_j ĝ_j(λ_j) (dual); d_P+d_D = k; T(F) ≤ 2^{min(d_P,d_D)}·poly(N) ≤ 2^{k/2}·poly(N) | BEWIESEN + VERIFIED-Skript (95/95) | 49–61 | — | n.a. |
| Sofort polynomiell | d_D = 0: dualer Summand Π(2^{c_j}−1) > 0 ⇒ SAT, Zeuge primal; d_P = O(log N) oder d_D = O(log N): Polynomzeit | BEWIESEN | 63–65 | — | n.a. |
| Thm 271.3 | Blockfaktorisierung: ρ = Σρ_i ⇒ #F = 2^{d−ρ}Π_i(Σ_{u∈im L_{J_i}}Π_{j∈J_i}g_j(u_j)); W ≤ poly(N)·Σ_i 2^{min(d_{P,i},d_{D,i})}; SAT ⇔ jeder Faktor positiv | BEWIESEN + VERIFIED-Skript | 69–79 | — | n.a. |
| Owner-Korrektur | Matroid-Komponenten allein sind keine Rechenkomponenten (Beispiel L = I₂, g = 1−xy) | akzeptiert (Korrektur Owner, 2026-12-02) | 81 | — | n.a. |
| Thm 271.4 | Separator-Identität: Teilung X⊔Y, V_X,V_Y Zeilenräume, I = V_X∩V_Y, s = dim I = r_X+r_Y−ρ: primal Σ h_Xh_Y = Σ_{w∈𝔽₂^s} P_X(w)P_Y(w), dual Σ ĥ_Xĥ_Y = Σ_{w∈I} D_X(w)D_Y(w); beide Separatoren derselbe Raum I der Größe 2^s | BEWIESEN + VERIFIED-Skript (zufällige Splits) | 85–95 | — | n.a. |
| Cor 271.5 | Rekursive Primal–Dual-Kompensation: W ≤ poly(N)·Σ_t 2^{λ_L(X_t)}, minimiert durch bw(M_L); Matroid-Branch-Decomposition-DP (Hliněný, aus Gedächtnis); lokale Wahl primal/dual senkt Interface nicht (λ_{M*} = λ_M); Entscheidung ohne Zählung: Primal über Boolesches Semiring genügt | BEWIESEN (Trennung) / EXTERN (DP) | 97–109 | — | n.a. |
| Thm 271.6 | Neue polynomielle Entscheidungsklasse: alle Rest-Defekte Kodimension 2 und verschiedene Zeilen von L linear unabhängig ⇒ Defekte sind 2-Klausel-Constraints nach Basiswechsel (Entscheidung polynomiell; Zählung #2-SAT #P-schwer, Valiant, aus Gedächtnis) | BEWIESEN | 111–113 | — | n.a. |
| §5 RGB | In der §2.1-Kodierung: d = 2v, jeder Anfangsdefekt Kodimension genau 2, R1 feuert nie; 3v verschiedene Zeilen x_{v,c} in 2v-dimensionalem Raum mit v linearen Abhängigkeiten, Thm 271.6 greift nicht (konsistent mit 3-COL NP-vollständig) | BEWIESEN | 121–125 | — | n.a. |
| §6 | Keine uniforme Schranke etabliert; stärkste: T(F) ≤ poly(N)·(2^{min(d_P,d_D)} ∧ Σ_t 2^{λ_L(X_t)}) ⇒ W ≤ 2^{bw(M_L)}·poly(N); polynomiell auf: R0-geschlossen, d_D = 0, min(d_P,d_D) = O(log N), bw(M_L) = O(log N), Kodim-2-unabhängige-Zeilen-Klasse | BEWIESEN (Klassen) / OFFEN (uniform) | 129–141 | — | n.a. |
| (PD) | Für jedes reduzierte Exact-One-System: entweder bw(M_L) = O(log N), oder eine exakte entscheidungserhaltende Operation (weder lineare Basiswechsel noch Primal/Dual), die Separatoren V_X∩V_Y linearer Dimension auf logarithmische senkt; punktweise existent (Thm 9.48), Konstruktionskosten unbeschränkt | OFFEN | 147–149 | — | n.a. |
| Erratum (V22 §5.1) | Klauselzeile gibt x_a+x_b+x_c = 1: höchstens zwei unabhängige Restriktionen; jeder nichtleere Defekt hat Kodimension ≤ 2; Kodimension 3 tritt nie auf; Kodim-3-Bemerkungen hier und in V17 §9.38 (7^{ρ/3}-Zweig) leer; k = 2m stets | BEWIESEN (Erratum, korrigiert frühere Aussagen: c_j ∈ {0,1,2,3}, T269 „c_j ≤ 3“, T271 §1/§2 „c_j = 3“) | 153 | — | kurz |

- Schranken: T ≤ 2^{min(d_P,d_D)}·poly(N) ≤ 2^{k/2}·poly(N); W ≤ 2^{bw(M_L)}·poly(N). Gültigkeit: reduzierte Exact-One-Systeme nach Q, M (Occupancy-/Matching-Quotient).
- Gegenbeispiele: L = I₂ mit g = 1−xy (Matroid-Komponenten keine Rechenkomponenten).
- Korrekturen/Rücknahmen: Erratum Kodimension ≤ 2 (korrigiert T271 §1 „c_j ∈ {0,1,2,3}“, T269 §3 „c_j ≤ 3“, V17 §9.38); Owner-Korrektur zu Matroid-Komponenten.
- Verweise: Vorgänger T269 (V17 Thm 9.44), T270 (Thm 9.47–9.53), V12 Thm 9.18, T264.6; Nachfolger T272.

## T272 — Mathematical integration for Version 24
Datei: `/root/fruits/research/PNP-001/theory/T272-v24-mathematical-integration-2026-12-02.md` (299 Z.; Basis: Owner-V22, nicht V23/Astra-Bericht; Labels BEWIESEN/BEDINGT BEWIESEN/WIDERLEGT/OFFEN lt. Z. 15)

| ID | Aussage | Status lt. Bericht | Z. | Lean | Kand. |
|---|---|---|---|---|---|
| Prop 1.1 | Normalisierung N (gezwungene Variablen, Nullen entfernen, wiederholte Variable ⇒ 0, E(x,x,x) UNSAT, unäre Klauseln): polynomielle Zeit, ≤ n Runden; Ausgabe UNSAT oder F′ auf verschiedenen Variablen Arität 2/3; Lösungen von F ↔ Lösungen(F′)×{0,1}^R, #F = 2^{\|R\|}·#F′; Zeuge-Lift linear | BEWIESEN + VERIFIED-Skript (400/400) | 46–53 | — | kurz |
| Lemma 2.1 | Kodimension ≤ 2 ist erblich: für jedes affine A′ ⊆ A hat jeder Defekt Kodimension ≤ 2 | BEWIESEN (Behauptung in jedem Knoten geprüft) | 59–61 | — | kurz |
| Thm 2.2 | Fibonacci-Verzweigung: {u ≠ a} ⊔ {u = a, v ≠ b}; L(ρ) ≤ L(ρ−1)+L(ρ−2), L(0)=L(1)=1 ⇒ L(ρ) ≤ F_{ρ+1} ≤ φ^ρ, T(F) ≤ O*(φ^ρ), φ = (1+√5)/2; deterministisch, polynomieller Raum | BEWIESEN + VERIFIED-Skript (300/300, Blätter ≤ F_{ρ+1}); **bekannt** [AG21 §1.2.1], keine Priorität | 63–87 | — | schwer |
| Lit. AG21/AG22 | Arvind–Guruswami: det. O*(3^{r/2}), O*(φ^r), randomisiert O*(1.5^r), det. O*(Σ_{i≤t}C(n,i)), randomisiert O*(1.4312^n) für 2-Sub-SAT | VERIFIED (aus Volltext arXiv:2108.05914 gelesen, Bericht Z. 80) | 80–85 | — | n.a. |
| Thm 2.3 | Kombinierte Schranke: T(F) ≤ O*(min{2^{⌊n/2⌋}, φ^ρ, 2^{2m−ρ}, 2^h}) = O*(min{φ^ρ, 2^{2m−ρ}, 2^h}) (2^{⌊n/2⌋} redundant, da ρ ≤ d ≤ ⌊n/2⌋); in n: O*(φ^{n/2}) = O*(1.2720^n) = O*(2^{0.3471n}); schlechtester Fall γ = 2·log₂φ/(1+log₂φ) = 0.81954… ≈ 0.8195 (Astra bestätigt; alter Wert 0.8842 überholt); BMS03 Exact-3-SAT O(2^{0.1379n}) besser | BEWIESEN | 89–105 | — | n.a. |
| Cor 3.1 | Extremalklasse n = 2r: #F′ = Π_{Zyklen} L_ℓ·3^{#Dreiecke} (L_ℓ = Lucas-Zahl = tr[[1,1],[1,0]]^ℓ; Dreieck mit Singleton-Klausel: Z = 3; Duplikatzeilen Faktor 1); O(n) ganzzahlige Operationen | BEWIESEN + VERIFIED-Skript (60/60) | 109–120 | — | decide |
| Cor 3.2 | Gewichtete Zählung vor Kompression: Z_w(C_ℓ) = tr Π[[w_{s_i},w_{e_i}],[1,0]]; Dreieck Z_w = Σ_i w_{e_i}·w_{s_{opp(i)}}; Gesamt ×2^{#unused} und ×2^{\|R\|}; Einträge ≤ n, Bitlängen O(n log n) | BEWIESEN + VERIFIED | 122–129 | — | n.a. |
| Thm 4.1 | Rang- und Phasenidentitäten der Färbungskodierung: (1) Kompression untätig (keine gleichen Spalten); (2) r = \|V\|+3\|E\|, d = 2\|V\|; (3) Elimination untätig; (4) ρ = 2\|V\|; (5) h = m = \|V\|+3\|E\| (Phasen q_v = a_vb_v, q_{uv,0} = a_ua_v, q_{uv,1} = b_ub_v, q_{uv,2} = (1+a_u+b_u)(1+a_v+b_v)); (6) 2m−ρ = 6\|E\|, h = m, Thm 2.3 ergibt φ^{2\|V\|} = 2.618^{\|V\|} (schlechter als Beigel–Eppstein O(1.3289^{\|V\|}), aus Gedächtnis) | BEWIESEN + VERIFIED-Skript (40/40) | 139–160 | — | schwer |
| Thm 4.2 | Exakte algebraische Schnittstelle: Kantenpartition E = E_A⊔E_B, Mittelmenge S; Kanten-Bündel (drei Defekte einer Kante) als Blattfaktor; Vertexfaktor auf Seite mit Kante bei v (Homing-Regel); U_A∩U_B = ⊕_{v∈S}T_v*, λ(A,B) = 2\|S\| | BEWIESEN + VERIFIED-Skript (200 Splits) | 167–174 | — | schwer |
| Thm 4.2 Pkt | Homing-Regel notwendig: ohne sie λ = 2\|S\|+2; Basisinvarianz von λ; Einzel-Defekt-Blätter: \|S′\| ≤ λ ≤ 2\|S′\| | WIDERLEGT ohne Homing (Beispiel); BEWIESEN | 177–183 | — | n.a. |
| Thm 4.3 (i)–(v) | w_alg: (i) Kantenbündel mit Homing: min max λ = 2·bw(G) (Gleichheit); (ii) allgemein bw(G) ≤ w_alg ≤ 2·bw(G); (iii) Universal Blow-Up: tw(G[K₂]) = 2·tw(G)+1 [T] ⇒ (tw(G[K₂])+1)/3 ≤ w_alg ≤ tw(G[K₂])+1 (Robertson–Seymour bw ≤ tw+1 ≤ ⌊3bw/2⌋ aus Gedächtnis); (iv) ρ, h globale Größen, keine Weiten; (v) Arbeit O*(2^{2·2bw(G)}) = O*(16^{bw(G)}) für 3-COL, schwächer als RGB-Tabellen und 3^{tw}-DP | (i),(ii),(iv),(v) BEWIESEN; (iii) BEDINGT BEWIESEN (auf RS-Ungleichung aus Gedächtnis) | 185–200 | — | n.a. |
| Tab. §4 | λ vs 2\|S\| Gleichheit BEWIESEN; w_alg vs bw(G): bw ≤ w_alg ≤ 2bw BEWIESEN (Schranken); w_alg vs tw(G[K₂]): (tw+1)/3 ≤ w_alg ≤ tw+1 BEDINGT; ρ, h, d = 2\|V\|, \|V\|+3\|E\|, 2\|V\| BEWIESEN; tatsächliche Arbeit vs w_alg: O*(2^{2w_alg}) obere Schranke, keine untere (hinreichend, nicht notwendig) | gemischt (s. Zelle) | 204–210 | — | n.a. |
| Prop 5.1 | Hybrider Knotenauswertung: Tabelle R_t ⊆ I_t* entweder (a) Kinder-Tabellen mergen, Kosten 2^{2w_t}·poly, oder (b) direkt: je 2^{w_t} Werte ω einschränken, Elimination exakt, entscheiden per Thm 2.3; Arbeit je Knoten 2^{w_t}·min(2^{w_t}, φ^{ρ_t}, 2^{2m_t−ρ_t}, 2^{H_t})·poly; Speicher 2^{w_t} | BEWIESEN | 216–224 | — | n.a. |
| Prop 5.1 lokal | Lokale Version (Schranke 2^{O(min(w_t,h_t))} je Knoten, h_t ≤ 4 bei Kantenbündel-Bäumen) würde 3-COL polynomiell entscheiden und P=NP geben; keine bekannte Schranke für Zahl verschiedener Randterme; **Empfehlung: nicht weiterverfolgen ohne neue Idee** | OFFEN (so stark wie das Ziel; DO-NOT-PURSUE-Vermerk) | 226–234 | — | n.a. |
| §6 Quanten | T_Q = O*(2^{ρ/2}) (BHMT02, beschränkter Fehler); T_C ≤ T_Q genau wenn ρ ≥ 4m/3 oder h ≤ ρ/2; φ^ρ nie (log₂φ ≈ 0.694 > ½); Färbungskodierungen: T_Q = 2^{\|V\|} < T_C = φ^{2\|V\|} ≈ 2^{1.388\|V\|}; beides über direkter Grover-Suche über Färbungen 3^{\|V\|/2} = 2^{0.792\|V\|}; keine allgemeine Aussage zu Quantenvorteil | BEWIESEN (Vergleich von Schranken, aus zitierten Primitiven) | 238–255 | — | n.a. |
| §7 Tab. | Priorität: Normalisierung folkloristisch; Rang-Schranke/Extremalklassifikation (V22 Thms 3.2/3.3) **nicht gegen Literatur geprüft**; Extremalzählung klassisch; Expander-Trennung (V22 Thm 4.1) Zutaten Standard, Priorität unklar; Fibonacci-Verzweigung bekannt (AG21); kombinierte Schranke elementare Kombination bekannter Algorithmen; Thm 4.1 elementar; Thm 4.2/4.3 Wert in der Integration; Prop 5.1 direkte Kombination | BEWIESEN (je Zeile) / Neuheit unklar (nicht geprüft) | 257–269 | — | n.a. |
| §8 | Empfehlung für V24: adoptieren Prop 1.1, Thm 2.2 (attribuiert [AG21]), Thm 2.3 (γ = 0.8195), Cor 3.1/3.2, Thm 4.1–4.3, Prop 5.1, §6 als Kurzbemerkung; **nicht verfolgen**: lokale 2^{w_t} → 2^{h_t}-Ersetzung (§5), weitere deterministische Verzweigungskonstanten für 2-Sub-SAT (AG21 hat randomisiert 1.5^r), Quantenvorteils-Claims, Weite/Phase als **notwendige** Bedingungen (widerlegt durch V22 Thm 4.1) | Empfehlung; **DO-NOT-PURSUE-Vermerke** | 273–287 | — | n.a. |
| §8 Abschl. | Allgemeines offenes Problem bleibt wie in V22 Prop 8.2 abgegrenzt | OFFEN | 289 | — | n.a. |

- Schranken: T(F) ≤ O*(φ^ρ), φ = (1+√5)/2 (Gültigkeit: nach Elimination, Rest-Defekte Paare unabhängiger Formen, Rang ρ); T(F) ≤ O*(1.2720^n) = O*(2^{0.3471n}) (n = komprimierte Variablenzahl); T(F) ≤ O*(2^{γm}), γ ≈ 0.8195; λ(A,B) = 2|S| (nur Färbungskodierung mit Homing-Regel); w_alg ∈ [bw(G), 2bw(G)].
- Gegenbeispiele: Homing-Regel verletzt (λ = 2|S|+2); isolierter Knoten (drei gleiche x-Spalten) widerlegt Kompression-untätig ohne Hypothese Mindestgrad ≥ 1 (Z. 146).
- Korrekturen/Rücknahmen: alter Wert γ = 2·log₂3/(2+log₂3) ≈ 0.8842 überholt durch 0.8195 (Z. 101); Term 2^{⌊n/2⌋} redundant (Z. 93).
- Zählgesetze: #F′ = Π L_ℓ·3^{#Dreiecke}; r = |V|+3|E|, d = 2|V|, ρ = 2|V|, h = m.
- Verweise: Vorgänger T271 (primal_dual_xor.py wiederverwendet), V22 (Thm 3.2, 3.3, 4.1, 5.1, 6.1–6.3, Prop 6.5, 7.2, 8.2), V12–V17; Nachfolger: V24 (Empfehlung), kein weiterer T-Bericht in diesem Block.

---

## Schlussliste A — WIDERLEGT / zurückgenommene / korrigierte Aussagen im Block (nach Bericht)

- T227 Z. 21: Deutung „F₂+F₃ nötig für Kontrollfall“ korrigiert (ℚ, F₅, F₇ allein genügen; Effekt = CRT). Betrifft T223/T224-Kombinationsvorschlag (zurückgezogen, Z. 16).
- T231 Z. 17: „Niedriggewichts-Codewortliste braucht P = NP“ korrigiert (nicht nötig).
- T233 → T235 §0: T233 §3 (Approximationsbedingung poly) präzisiert auf Budget 2^{o(n²)}; Approximationsvariante für D_U nicht verfügbar (Zeugenlänge 2^{Θ(n²)}).
- T241 Z. 15: Owner-Summe 5 000 Zeugenzellen/−51.05 % korrigiert zu 4 966/−51.38 %.
- T244 Z. 24: „75 Regeln brauchen kein Residuum“ als Regel-Eigenschaft widerlegt (nur Ein-Seed-Eingabe; Regel 18 q = 114/152/212 bei T = 32/64/128 aus Zufallszeile); Z. 25: universelle Regeln q = Θ(T²) (Messung).
- T246 Z. 42: „unter P = NP s_J ≤ poly(s_K+n²)“ widerrufen (⊕-Zählung); Z. 38: −27 % → −10.5 % beim fairen Vergleich.
- T247 Z. 37 → T248 Z. 17: Aussage „Z₂ wirkt nur auf den 22 NOT-Wurzelzellen“ durch T248 korrigiert (6 Besuchsworte mit versteckter NOT-Wirkung, 4 entscheidend).
- T248 Z. 32–33: Owner-Vergleich −17.8 % → −14.8 % (Π₂)/≈0 % (Π₁).
- T251/T252: keine Rücknahme; T252 Z. 29: Deutung der 80.76 % als Encoder-Rückgängigmachung (kein Rechenfortschritt).
- T253 Z. 20: Formulierung „entscheidungskompatible Kongruenz“ zu breit; Lemma K bindet nur (Q1).
- T254: §9-Kombination (4)×Q4×clock (Z. 148, zurückgenommen §10.1); §10.4 „Soundness erzwingt nicht-volle Gatter“ (Z. 159, widerlegt §14: c = ab, d = (1⊕a)b); §11-Kombination (4)×(6)×Universalität (Z. 186, zurückgenommen §14); §11 k·d ≥ 2^{Ω(n²)} → 2^{Ω(n^{3/2})} (Z. 224); §8-Wortlaut „konstanter Rest begrenzt Präfix nicht“ durch Lemma 254.2 korrigiert (Z. 239); Cor 254.4 (Z. 247–251): Zeile „Lemma K × Suchversion M_k“ als Widerspruchskomponente REFUTED.
- T255 Z. 14: Vorschlag „s = ⌈log₂t⌉ definiert Spur-Konkatenation“ widerlegt.
- T256: §1 (Z. 9–11) eigene Aussage „keine obere Schranke für genau dieses f möglich“ zu stark, zurückgenommen; §7 4c (Z. 101) Mehrfachiteration der Dimensionsreduktion widerlegt; §8 Kombination 2 (Z. 129) Rechenfehler zurückgenommen; §9 #5 (Z. 141) MUX-Bedingung korrigiert (c ≥ s+1); §13 (a)/(b) (Z. 250–251) gelten nicht wie behauptet; §15 #1 (Z. 286) T89-Lichtkegelrichtung korrigiert (untere Schranke); §16 3‴ (Z. 314) Fixed-δ-Kodierung impliziert nicht NP ⊄ P/poly.
- T257 §2.6 (Z. 81–88): Zusammenfassung obiger Rücknahmen; Z. 148 (§8): Korrektur T254 §11(5) (F_m-Schranke nur für exakten SLP).
- T258 Z. 85, 89–95: Konjektur „keine Zwillinge ⇒ H(R_n) = 0“ durch Gegenbeispiele {012,034,135} etc. widerlegt.
- T259 Z. 38–51: Produktgesetz „Evolution × Adaptation = Zeit“ für offline entdeckte Algorithmen widerlegt; „nur Konstanten verbessern“ zurückgenommen; Z. 61: Thm 259.2 UNSAT-Entscheidungsbehauptung zurückgenommen.
- T260 Z. 74–84: T258 258.5/258.6, 258.9, T259 259.4/259.5, 259 §3, 259 §5 für evolvierende Hypergraphen relativiert/zurückgenommen („Does not transfer“); Z. 148–152 „Gen 1 entscheidet UNSAT im Maßstab“ widerlegt (endlich); Z. 155–158 Tabelle §7 Interpretation zurückgenommen; Z. 171 „beschränkter-Träger-ℤ-Kürzung schließt Knoten auf Reduktionsgadgets“ widerlegt (endlich).
- T265 Z. 14: eigener V13-Entwurf SUPERSEDED. T266 Z. 4: eigener V14-Entwurf SUPERSEDED.
- T267: Korrekturen der Beweisdetails (Konstante /6 → /4, Zitat LPS → Morgenstern, Scope Arbeitsanspruch).
- T268 Z. 64–68 (Prop 268.4) widerlegt durch T270 §1; Prop 268.5 präzisiert (T270 §2). T269 Z. 9: Nebenbemerkung zu Blow-up/Zwillingen zurückgenommen.
- T270 §1: V15 Prop 9.42.1 / 9.42.2 zurückgenommen (Blow-up-Verwechslung; formale Termzahl vs effektiver Träger).
- T271 Z. 153: Erratum Kodimension ≤ 2 (korrigiert „c_j ∈ {0,1,2,3}“, T269 „c_j ≤ 3“, V17 §9.38); Z. 81 Owner-Korrektur Matroid-Komponenten.
- T272 Z. 101: γ = 0.8842 überholt durch 0.8195; Z. 93: Term 2^{⌊n/2⌋} redundant.

## Schlussliste B — DO-NOT-RE-ATTACK- bzw. „nicht weiterverfolgen“-Vermerke im Block (wörtlich im Bericht; kein Bericht verwendet die Formel „DO-NOT-RE-ATTACK“)

- T254 Z. 203 (§12): „No further missions that restate this obligation.“ (Hauptlinie: jedes getestete feste Format — Trace, Doubling, Ω-Widerlegung, adressierbare affine Invariante — trifft L2 auf eigener Diagonale.)
- T267 Z. 91: „The search for polynomial explicit signature cardinality as a necessary condition is discontinued.“
- T272 Z. 234: „Do not pursue the local replacement without a new idea“ (lokale 2^{w_t} → 2^{h_t}-Ersetzung); Z. 283–287 „Do not pursue“: lokale Ersetzung §5, weitere det. Verzweigungskonstanten für 2-Sub-SAT, Quantenvorteil-Claims, Weite/Phase als notwendige Bedingungen.
- Implizit/sinngemäß (nicht als Verbot formuliert): T257 Z. 114 „61 closed-not-reused candidates: none concerns (W)“; T257 §2.3 Cor 257.1 (jede Formatänderung relativiert, kann (W) allein nicht beweisen).

## Schlussliste C — Auffällige Widersprüche / Unstimmigkeiten zwischen Berichten

- Inventar `CONSOLIDATION-INVENTORY…` (Z. 312) sagt „`lean/` enthält ausschließlich T273–T363“; T257 verweist auf `lean/Diagonal183.lean` (183.59/183.60) und diese Datei existiert (zusammen mit `lean/SAC_Soundness.lean`): Diagonal183 gehört inhaltlich zu T183/T257 (≤ T272), liegt aber nicht in `formal/`.
- T257: „Abschnitt 7“ kommt doppelt vor (Z. 125 und Z. 237); Nummerierung inkonsistent.
- T258 §5 Konj. „keine Zwillinge ⇒ H = 0“ wird in §6 desselben Berichts widerlegt; T259 Thm 259.5 und Folgerungen aus 258.5/258.6 werden von T260 §5 für evolvierende Hypergraphen zurückgenommen/relativiert (innerhalb des Blocks aufeinander aufbauend, nicht gegeneinander).
- T260: Dateiname-Datum 2026-12-01, Inhalt mit Re-Verifikation 2026-12-02 (Z. 43, 74).
- T268 Prop 268.4/268.5, T269 Z. 9: von T270 korrigiert; V15/V17-Verweise im Bericht (nicht im Block) bleiben für V15 Prop 9.42 betroffen.
- T271 §1/§2 („c_j ∈ {0,1,2,3}“, „7^{ρ/3}“) vs Erratum Z. 153 (Kodimension ≤ 2): der Haupttext des Berichts widerspricht dem Erratum, ohne im Text geändert zu sein.
- T236 vs Owner-Zahl 155 488 (inkl. 2-Bit) und T241 Owner-Summe 5 000 (korrekt 4 966): Owner-Zahlen weichen von reproduzierten Werten ab (beide Berichte vermerken die Differenz selbst).
- T246/T247/T248: gestaffelte Korrekturen derselben Frage (Rolle der NOT-Parität; −27 % → −10.5 % → −14.8 %/≈0 %).
- T244: Aussage „q(T) = ⌊log₂(T+1)⌋“ hängt am nicht bewiesenen Ereignisgesetz (nur Skizze); trotzdem als „CONFIRMED (folgt aus dem Gesetz)“ geführt (Z. 19).
