# Lean-Ergebnis T091–T180 (decide-Kandidaten aus LEAN-WORKLIST-DECIDE.md), 2026-12-05

Bereich: alle 122 Zeilen der Arbeitsliste, die mit `BLOCK-T091-T135.md` (72) oder `BLOCK-T136-T180.md` (50) beginnen.
Lean-Dateien: `/root/fruits/research/PNP-001/lean/consolidation/C_T<NNN>.lean` (Namespace = Dateiname).
Toolchain: Lean 4.35.0, Mathlib aus `/opt/lean-mathlib`; Befehl je Datei:
`cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH timeout 1500 lake env lean -j2 <datei>`.
Kein `sorry`/`admit`/`native_decide`/`axiom`/`ofReduceBool`; `decide +kernel` (reiner Kernel-Check) wo die Elaborator-Reduktion zu tief ist.
Axiome je Satz laut `#print axioms` am Dateiende; ausschließlich Teilmengen von {propext, Classical.choice, Quot.sound}.

Lesart: „LEAN_OK (Teil: …)“ = der genannte Teil der Zeile ist formalisiert, der Rest ist ausdrücklich nicht formalisiert
(Grund in Klammern). Keine Aussage wurde umformuliert oder „repariert“; wo eine Definition im Bericht fehlt, steht UNKLAR.
Status-Einordnung (Wissenschaftliche Methode): LEAN_OK = bewiesener Satz für genau die formalisierte Fassung; alles andere
bleibt beim Status des Berichts.

| Bericht/Zeile | Aussage (kurz) | Ergebnis | Axiome | offene Annahmen |
|---|---|---|---|---|
| T93 rank-degree Sec.3 Z.15–24 | N=6 Brute Force über alle affinen V: min(codim+deg)-Tabelle | NICHT_DECIDE (Enumeration aller affinen Unterräume von F₂⁶ × Minimalgradberechnung; Funktionsdefinitionen nur im Skript) | — | Tabelle rein rechnerisch (kein allgemeiner Beweis im Bericht); Minimalgrad-Funktion nur im Skript |
| T93 bingo §1.1 Z.10–11 | #Lösungen = #{u∈{0,1}^d: Pivots ∈{0,1}}, 600/600 | NICHT_DECIDE (allgemeine Aussage; Prüfung an 600 Zufallssystemen, kein endlicher Fall) | — | Bericht nennt die Aussage „elementar“, enthält aber keinen Beweis; nur 600 Zufallssysteme |
| T94 Z.11 | D(L_h)=h+1 (N≤10); B2-Familie n=3: D=1,1,3,5 | NICHT_DECIDE (Minimalgrad über F₂ auf 2^8/2^10 Punkten + BFS über Gattermengen; zu groß, Gatterfamilie nur im Skript) | — | Werte rein rechnerisch, kein allgemeiner Beweis im Bericht; Gatterfamilie nur im Skript |
| T97 Sec.3 Z.7 | 147 Zufallsmatrizen F_p bis 256×256 | NICHT_DECIDE (Zufallsinstanzen) | — | nur Zufallsprüfung; Bericht enthält keinen vollständigen Beweis |
| T98 Addendum §1 Z.24–29 | Exact-One-Gadgets: Konstanten (1,0,0,0); AND 13/9, NOT 6/4, OR 13/9, XOR 23/17, Volladdierer 55/42, je genau eine Lösung | LEAN_OK (Teil: Konstanten, AND 13/9, NOT 6/4 — C_T98.lean: constants, and_gadget, not_gadget; OR/XOR/Volladdierer nicht, Komposition im Bericht nicht wörtlich festgelegt) | propext | — |
| T99 §1 Z.6 | Gadgetfaktor Σ w(c_w) = 1 − c_u c_v auf 4 Eingaben | LEAN_OK (C_T99.lean: gadget_factor) | propext | — |
| T99 §1 Z.6–8 | n=2 volle Enumeration = faktorisierte Summe; Monome 7 (n=2), 34 (n=3) = Σ C(n,k)²k!; Maximalgrad n; Grad-n-Anteil = per | LEAN_OK (Teil: C_T99.lean: full_n2 = Polynomidentität n=2 über ℤ für alle X; monomials = 7/34, Rookformel, kein Monom vom Grad >n, n! Monome vom Grad n; Grad-n = per(X) für n=3 nicht als Polynomidentität) | PCQ (full_n2), propext (monomials) | — |
| T99 §1 Lemma 6 Z.9 | G_2: 258 Boolesche Lösungen = eigentliche 3-Färbungen, y eindeutig | LEAN_OK (C_T99.lean: lemma6) | propext | — |
| T100 P1 Z.5 | per_n(X) = 2^(n²) f̂_n(X,½·1), f_n=[Y Permutationsmatrix, Y≤X] (n=2,3) | LEAN_OK (Teil n=2: C_T100.lean: p1_n2, Polynomidentität über ℚ für alle X, f_2 und f̂ wörtlich wie in P1; n=3 nicht) — siehe Bemerkung 1 | PCQ | — |
| T100 P4 Z.8 | Z_{G_n} = partielle Permanente, 7/34 Monome = Turmzahlen; Gewichte −1,0,1 verhindern Parsimonie | LEAN_OK (Teil: Monomzahlen = C_T99.monomials; Parsimonie-Aussage nicht formal) | propext | — |
| T100 P5 Z.9 | Über F₃: UBIT_2(x) = −x(x−1) = 1−(x−2)², χ = (x−2)² | LEAN_OK (C_T100.lean: p5_values, p5_poly (Polynomidentität in jedem Ring der Char. 3), denom_inv) | PCQ / PQ | — |
| T101 (L4) §1 Z.5 | „T52 ⇒ Ein-Vorkommen“ FALSCH (direkter Compile AND(x0,x1), AND(¬x0,x1): x0 in 3 Klauseln) | UNKLAR (der „direkte Compile“ ist nur im Skript definiert; Klauselmenge aus dem Wortlaut nicht bestimmbar) | — | Definition fehlt im Bericht (siehe Ergebnis) |
| T101 (L4) §1 Z.6 | Entry-Gadget-Compile: jede Eingabe in 1 Klausel; Volladdierer 55 Var/45 Klauseln eindeutig | UNKLAR (Compile nur im Skript; Klauselzahl 45 widerspricht T98 „55/42“, siehe Bemerkung 3) | — | Definition fehlt im Bericht (siehe Ergebnis) |
| T101 (L4) §3 P3 Z.11–12 | f_n als variableninjektive Einschränkung: n=2 135/111 …, n=3 425/347 | NICHT_DECIDE (Compile nur im Skript; n=3 2^18 Eingaben, im Bericht selbst nur partiell) | — | benötigte Definition/Instanz nur im Skript |
| T101 (Z6) C1 Z.3 | Thm 1 über Z₆ = über F₃; K4-Instanz Boolesch-UNSAT, mod 2 affin lösbar, mod 3 nicht | LEAN_OK (Teil: K4-Instanz — C_T101.lean: c1_instance; allgemeiner Satz nicht formalisiert) | — (keine) | — |
| T101 (Z6) C3 Z.5 | BBR-Grad symmetrisch: mod2 1..5; mod3 2,2,6,7,8; mod6 5,8,27,36,53 | LEAN_OK (C_T101.lean: c3_mod2, c3_mod3, c3_mod6; a₀=0, alle a₁..a_d ∈ Z_q, Nullstellensuche bis s=100) | — (keine) | — |
| T103 A.1 Z.7 | Q_B = ∏(z_i−2)² Indikator „alle z_i Boolesch“ auf F₃^k, auf dem Würfel ≡ 1 | LEAN_OK (C_T103.lean: qb_indicator, qb_cube; jedes k) | PCQ | — |
| T103 C (P5) Z.15 | UBIT_2 = 2x(x−1) = 1−(x−2)²; UBIT_0+UBIT_1 = (x−2)² | LEAN_OK (C_T103.lean: p5, ubit_is_indicator) | PCQ | — |
| T104 (c) Z.11 | Thm 1 über Z₆: n=4 (16), n=5 (1024), 400 Zufall n=6: Boolesch = F₃ = Z₆; mod 2 allein auf 549 UNSAT erfüllt | LEAN_OK (Teil: n=4 Boolesch = F₃ = Z₆ alle 16; n=5 Boolesch = F₃ alle 1024 — C_T104.lean: n4_all, n5_f3; n=5 Z₆, n=6 Zufall, Zahl 549 nicht) | propext | — |
| T105 V1 Z.3 | n=3,4,5: 0 blinde Mengen; n=6: 1350 blind, 900 minimal | LEAN_OK (Teil n=3,4,5 — C_T105.lean: v1_n3, v1_n4, v1_n5; n=6 nicht: 2^20 Teilmengen × 3^6, zu groß für Kernel-decide) | propext | — |
| T105 V2 Z.4 | 5-Klausel-System Boolesch-UNSAT, F₃-Lösung (0,0,2,2,2,1), Z₆-Lösung (3,3,5,5,5,1) | LEAN_OK (C_T105.lean: v2_bool_unsat, v2_f3, v2_z6) | PCQ / PQ | — |
| T105 V4 Z.6 | x²=x mod 6 ⇔ x ∈ {0,1,3,4} | LEAN_OK (C_T105.lean: v4) | PCQ | — |
| T106 R1 Z.3 | D_V eingeschränkt = I_n(b) = [supp(b) unabhängig im Turmgraph], n=2,3 alle b | LEAN_OK (C_T106.lean: r1_n2, r1_n3; Fixing-Klausel in der korrigierten Form von CAVEAT-1) | propext | — |
| T107 L3 Z.7 | k≥4: Dreieck+K_{l,r}, B(k,m) ≤ k+2 für jedes m; k=4: z=(1,1,1,4,−2,−2) | LEAN_OK (Teil: k=4-Beispiel ganzzahlig lösbar ⇒ lösbar mod jedem m, Boolesch unerfüllbar; Identität k·a+(l−r)d=1 für alle geraden/ungeraden k — C_T107.lean: int_solution, sol_every_m, bool_unsat, identity_even, identity_odd; Graphkonstruktion für k≥5 nicht) | PCQ / PQ | — |
| T107 L6 Z.10 | 20 Fälle (k,m) erschöpfend: B(3,3)=B(3,6)=B(3,9)=6, B(4,2)=B(4,4)=B(4,6)=6, B(5,5)=7 | NICHT_DECIDE (je Fall alle Klauselfamilien bis n≤6/7 × alle z ∈ Z_m^n, z.B. 2^21 Familien bei k=5,n=7; nach Laufzeitmessung von C_T105 nicht im Kernel machbar) | — | Zählwert ohne allgemeinen Beweis im Bericht (Klassifikations-Handbeweis T109/T116 bzw. MABL L1–L5 nicht formalisiert); Kernel-Enumeration zu groß |
| T108 D3 Z.9 | k=4,n=6: blind/minimal je m (70/60, 26324/171, …) | NICHT_DECIDE (2^15 Familien × Z_m^6 bis m=12) | — | Zählwert ohne allgemeinen Beweis im Bericht (Klassifikations-Handbeweis T109/T116 bzw. MABL L1–L5 nicht formalisiert); Kernel-Enumeration zu groß |
| T108 D4 Z.10 | zusätzliche 10 = zwei disjunkte Dreiecke; lösbar mod 2,6, nicht mod 4,8,12; blind für ungerade m; nicht minimal | LEAN_OK (Teil: C_T108.lean: sol_mod2, sol_mod6, cert (4T=6), unsolvable_of_four_dvd, unsolvable_4_8_12, solvable_odd, bool_unsat_2K3, bool_unsat_TP3, sub_int_solution, count10; dass die 10 Zusatzmengen genau diese sind, nicht) | PQ / PCQ | — |
| T108 D5 Z.11 | minimale Kerne k=4,n=6: 60+15+90+6=171 | NICHT_DECIDE (Enumeration 2^15 Familien × Z_m^6) | — | Zählwert ohne allgemeinen Beweis im Bericht (Klassifikations-Handbeweis T109/T116 bzw. MABL L1–L5 nicht formalisiert); Kernel-Enumeration zu groß |
| T108 D6 Z.12 | k=5,n=7: 882 / 875 minimale Kerne | NICHT_DECIDE (2^21 Familien) | — | Zählwert ohne allgemeinen Beweis im Bericht (Klassifikations-Handbeweis T109/T116 bzw. MABL L1–L5 nicht formalisiert); Kernel-Enumeration zu groß |
| T109 M1 Z.4,15 | erschöpfend bis Isomorphie n=6..9 (geng): 4,4,7,8 Klassen | NICHT_DECIDE (Graphenumeration bis n=9, 262322 Graphen) | — | Zählwert ohne allgemeinen Beweis im Bericht (Klassifikations-Handbeweis T109/T116 bzw. MABL L1–L5 nicht formalisiert); Kernel-Enumeration zu groß |
| T109 M2 Z.5 | gcd-Bedingungen = Kriterium D2 für m=2..40 | LEAN_OK (C_T109.lean: m2_gcd_eq_d2; alle Familieninstanzen n=6..9, D2 wörtlich (a)/(b) aus T108) | PCQ | — |
| T109 M3 Z.6–7 | Zählformeln n!/abs(Aut): 6+90+15+60=171; 7+420+315+140=882; 5153 | LEAN_OK (Teil: Formelauswertung n=6,7,8 (+n=9: 32895) — C_T109.lean: m3_counts; Aut-Ordnung per Automorphismen-Enumeration nicht) | — (keine) | — |
| T109 M4 Z.8 | C_blind(4,m)=70 für m≡2 (4), 60 für m≡0 (4) | NICHT_DECIDE (Zählung über 2^15 Familien × Z_m^6) | — | Zählwert ohne allgemeinen Beweis im Bericht (Klassifikations-Handbeweis T109/T116 bzw. MABL L1–L5 nicht formalisiert); Kernel-Enumeration zu groß |
| T110 S4 Z.5 | Zählformeln k=4..10, m=6: (60,1),(882,4),(2520,1),(32895,8),(188580,6),(1615185,10),(12227787,14) | LEAN_OK (C_T110.lean: s4_table; Formelauswertung, Klassifikation für n≥10 nicht) | — (keine) | — |
| T110 P2 Z.14 | n=4: nur K_{1,3}; n=5: K_{1,4}, K3+K2, C5, Bull | LEAN_OK (C_T110b.lean: p2_n4, p2_n5; jeder minimal-unerfüllbare beschriftete Graph isomorph zu einem Repräsentanten, Repräsentanten minimal-unerfüllbar und paarweise nicht isomorph) | propext | — |
| T110 P4 Z.16 | unfiltrierte Summen k=4..10: 171, 882, 5153, 32895, 224185, 1660406, 13183479 | LEAN_OK (C_T110.lean: p4_totals; Formelwerte) | — (keine) | — |
| T111 V1 Z.3 | 0 Boolesche Lösungen von 256; 16 Lösungen mod 2; 0 mod 4 (von 65536) | LEAN_OK (C_T111.lean: v1_bool, v1_mod2, v1_mod4) | propext / PQ | — |
| T111 V2 Z.4 | Zertifikat 2E1+E2+3E3+3E4+E5: Koeffizienten (4,4,4,8,8,4,4,4), RHS 10, 0=2 mod 4 | LEAN_OK (C_T111.lean: v2_coeffs, v2_cert, v1_mod4) | propext / PQ | — |
| T111 V3 Z.5 | minimal: jede Klausellöschung Boolesch erfüllbar | LEAN_OK (C_T111.lean: v3_minimal) | propext | — |
| T111 V4 Z.6 | konsistent mod m ⇔ 4∤m (m=2..40) | LEAN_OK (C_T111.lean: v4_spectrum für alle m ∈ ℕ, v4_range) | PCQ | — |
| T111 V6 Z.8 | kein primpotenz-sensitiver minimaler Kern n=7,k=4 (37751), n=7,k=3 (98567), n=8,k=4 (420) | NICHT_DECIDE (Enumeration von >10^5 Kernen mit Spektrumprüfung) | — | Zählwert ohne allgemeinen Beweis im Bericht (Klassifikations-Handbeweis T109/T116 bzw. MABL L1–L5 nicht formalisiert); Kernel-Enumeration zu groß |
| T112 (a) Z.12 | Bit-sliced: T_a = 2^(n−b)(m(3k−1)+2)+n; 24 Instanzen | NICHT_DECIDE (Messung von Instruktionszahlen eines Programmmodells, das nur im Skript existiert) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T112 (b) Z.17 | Ryser: T_b-Formel, n=1..5 gemessen | NICHT_DECIDE (wie (a)) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T112 (c1) Z.22–23 | D2-Kriterium: T_c1-Schranke, 8320 Paare | NICHT_DECIDE (wie (a)) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T112 (c2) Z.25–26 | Enumeration Z_m^n: T_c2-Formel | NICHT_DECIDE (wie (a)) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T112 (d) Z.31–32 | T_d-Formel; n=2: 120, n=3: 1664 | NICHT_DECIDE (wie (a)) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T112 (e) Z.35–39 | CEL: #Lösungen ≤ k·2^d; T_e; 21 Systeme | NICHT_DECIDE (wie (a)) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T113 Rechenprobe Z.18–20 | r=2,3,4,5: q=3,7,10,21; n=3,35,210,20349; r=6,12 nur gcd(m,r) teilt q | LEAN_OK (Teil: Arithmetik q, n=C(q,r), q≡a (mod r), Spektrum gcd(m,r) teilt q ⇔ v_p(m)≤h_p für m<200 inkl. r=6 (n=736281), r=12 — C_T113.lean: single_q, single_n_small, n_big, spectra; Matrixteil (Smith-Invarianten, Minimalitätsdeckung) nicht) | propext / keine | — |
| T114 Kompression Z.3, 8–9 | n=q(b−1), k=r(b−1): r=4:20, 5:84, 6:155, 8:144, 9:342 | LEAN_OK (Teil: Arithmetik — C_T114.lean: table; Gittergleichheit/SNF nicht) | — (keine) | — |
| T115 Tabelle Z.10 | (k,q): p=2: (4,5),(6,8),(10,13),(18,24); p=3: (6,6),(12,14); p=5: (10,9) | LEAN_OK (C_T115.lean: table; Werte von k ≥ p^h+p, q ≥ ⌈(4p^h+6)/3⌉) | — (keine) | — |
| T115 Brute Force Z.11 | q≤4: kein minimaler Kern mod 2 konsistent / mod 4 inkonsistent | NICHT_DECIDE (alle Spaltenmengen über 2^q−1 Teilmengen, bis 2^15 Mengen × Lösbarkeit mod 4 in bis zu 15 Variablen) | — | Zählwert ohne allgemeinen Beweis im Bericht (Klassifikations-Handbeweis T109/T116 bzw. MABL L1–L5 nicht formalisiert); Kernel-Enumeration zu groß |
| T115 B Z.13–17 | q=(s+1)(r−1)+1; (4,2): q10 n20 k8; (8,4): q36 n144 k32; (9,3): q33 n99 k27; (12,2): q34 n68 k24; (16,8): q136 n1088 k128; „477→261“: altes q 495 | LEAN_OK (Teil: Arithmetik inkl. gcd(r,q)=s und 495≠477 — C_T115.lean: optB, row477; Optimalität im r-regulären Spaltenmodell und SNF nicht) | — (keine) | — |
| T116 Task 1 Z.11–12 | D2 gegen Brute Force aller z und 2^15/2^21 Familien; n=7 blind 1882328 … | NICHT_DECIDE (2^21 Familien × Z_m^7) | — | Zählwert ohne allgemeinen Beweis im Bericht (Klassifikations-Handbeweis T109/T116 bzw. MABL L1–L5 nicht formalisiert); Kernel-Enumeration zu groß |
| T116 Task 1 Stress Z.13 | D2 == SNF auf allen Klassen n=6,7,8 (976+7104+90416 Paare) | NICHT_DECIDE (SNF über alle Graphklassen; Klassenliste aus geng) | — | Zählwert ohne allgemeinen Beweis im Bericht (Klassifikations-Handbeweis T109/T116 bzw. MABL L1–L5 nicht formalisiert); Kernel-Enumeration zu groß |
| T116 Task 3 Z.52–55 | n=8: 7 Klassen, 5153; n=9: 8 Klassen, 32895; Formeln gegen SNF n=6..12, m=2..40 | NICHT_DECIDE (Klassenzahl via geng; SNF-Vergleich 2730 Paare). Formelsummen 5153/32895 selbst: C_T110.p4_totals, C_T109.m3_counts | — | Zählwert ohne allgemeinen Beweis im Bericht (Klassifikations-Handbeweis T109/T116 bzw. MABL L1–L5 nicht formalisiert); Kernel-Enumeration zu groß |
| T117 Globale Minimalität | kein (mod 2 konsistent, mod 4 inkonsistent) Kern n≤7; Summe 42731 | NICHT_DECIDE (Enumeration ~4·10^4 Kerne mit Spektrumprüfung) | — | Zählwert ohne allgemeinen Beweis im Bericht (Klassifikations-Handbeweis T109/T116 bzw. MABL L1–L5 nicht formalisiert); Kernel-Enumeration zu groß |
| T119 L5 Z.24–28 | fest linear kombinierte det M(X,z) braucht alle K_m balancierten z (m≤7) | NICHT_DECIDE (Modell det M(X,z) im Bericht nicht vollständig definiert; m≤7 Enumeration über Graphen) | — | benötigte Definition/Instanz nur im Skript |
| T122 Transkript-Lemma Z.6–9 | Produktmenge in der Gleichheitsrelation überdeckt ≤1 Diagonalpunkt (B=3); Σ_α 2^{w_α} ≥ 2^{2B} | LEAN_OK (Teil: Rechteckaussage allgemein für jeden Typ — C_T122.lean: rectangle; Summenschranke im [EG]-Modell nicht) | — (keine) | — |
| T122 Syndrom-Lemma Z.17–20 | wt(d)≤r: d=0 ⇔ s_0..s_{r−1}=0 (Vandermonde); 96748 Vektoren; Kollision {0,1,2,3} bei r=2 | LEAN_OK (allgemein: C_T122b.syndrome_lemma, Vandermonde über beliebigem Körper K ⊇ GF(2^k), verschiedene Lokatoren; Kollision: C_T122.collision; Zählung 96748 durch den allgemeinen Satz ersetzt) | propext, Classical.choice, Quot.sound / propext (collision) | keine; Verbesserung „s_0 und ungerade s_j genügen“ nicht Teil der Zeile |
| T125 Skript Z.3–8 | 400 Zufallsinstanzen m≤12 | NICHT_DECIDE (Zufallsinstanzen) | — | nur Zufallsprüfung; Bericht enthält keinen vollständigen Beweis |
| T127 §2 Z.20–25 | tw(G[K_m]) = m(tw(G)+1)−1, 22 Fälle | NICHT_DECIDE (Baumweitenberechnung; allgemeine Aussage aus der Literatur) | — | Literatursatz (EXTERN), Beweis nicht im Bericht |
| T128 H128.1 Z.60–70 | max_C L(C) ≤ poly(s), Test n=3,4 | NICHT_DECIDE (offene Hypothese, asymptotisch) | — | offene Hypothese, kein Beweis im Bericht |
| T130 1–5 Z.11 | G=E(a,b,1)=NOR; ANF; NOT/OR/AND/XOR via G; Gadget eindeutig | BEREITS_FORMAL (formal/temporal/TEOSC.lean: G_eq_nor, G_anf, not_via_G, or_via_G, and_via_G, xor_via_G, gadget_unique) | (nicht neu geprüft) | — |
| T133 Check Z.10 | 14 Familien, Hankel-Rang = r_obs = BM-Komplexität | NICHT_DECIDE (Familien nur im Skript) | — | benötigte Definition/Instanz nur im Skript |
| T133 Feldabhängigkeit Z.12 | Krylov-Rang über ℚ ≠ über F₂ (M=[[0,1,0],[1,1,1],[1,0,0]], b=e0: 3 vs 2) | LEAN_OK (C_T133.lean: krylov_Q (det=−2), krylov_F2 (M²b=b, b,Mb unabhängig)) | PCQ | — |
| T134 Überlappungsfamilie Z.27 | exakte R1-Kosten 2^(k+1)−1 (k≤10) | NICHT_DECIDE (R1-Kostenbegriff und Familie nur im Skript; kein allg. Beweis) | — | benötigte Definition/Instanz nur im Skript |
| T134 L11 CRGDL-4 Z.29 | untere Schranke erzwingt keine Verlangsamung | BEREITS_FORMAL (formal/cutrank/CutRank.lean: lower_bound_not_slowdown) | (nicht neu geprüft) | — |
| T135 OR-Gegenbeispiel Z.9 | OR-Aggregation kann F₂-Rang erhöhen (Aor → Aor') | BEREITS_FORMAL (formal/cutrank/CutRank.lean: Aor'_is_or, Aor'_rank, Aor_rank_le, or_aggregation_raises_rank) | (nicht neu geprüft) | — |
| T135 OR-Merge-Zensus Z.12 | 4×3: Δ{0:17196,−1:7056,−2:108,+1:216}; 4×4: …; jedes +1 überlappend; Δ≤1 | LEAN_OK (Teil: 4×3 vollständig inkl. „jedes +1 überlappend“ — C_T135.census_4x3, neue Zählschleife, rc=0, 86 s; „Δ≤1 immer“ allgemein: formal/cutrank/CutRank.lean or_merge_le; 4×4 nicht: 2^16·6 Fälle, Hochrechnung ≈1400 s > 900-s-Grenze) | propext | 4×4-Zensus offen (nur Skript); kein allgemeiner Beweis der Zählwerte im Bericht |
| T135 überlappende Zellen Z.14 | Exaktheit ⇔ gemeinsame Knoten in B: 0/400 vs 10/400 | NICHT_DECIDE (400 Zufallsgraphen) | — | nur Zufallsprüfung; Bericht enthält keinen vollständigen Beweis |
| T135 URMGL-10 Z.16 | Cut-Rank 1, aber 2 Interface-Knoten nötig (Zeuge) | UNKLAR (Zeugengraph nur in T135_urmgl_results.json, im Bericht nur Distanzen) | — | Definition fehlt im Bericht (siehe Ergebnis) |
| T135 C5[K_d] Z.19 | Cut-Rank 2 für alle d | NICHT_DECIDE (Aussage für alle d; Schnitt nur im Skript festgelegt) | — | benötigte Definition/Instanz nur im Skript |
| T138 §1 Instanzen Z.8–9 | n=12: dim W₂=6, 1∉W₂; n=28: dim W₂=18, dim W₃=64, 1∈W₃ | NICHT_DECIDE (Instanzen nur im Skript; Rangrechnung über F₂ in Monomräumen) | — | benötigte Definition/Instanz nur im Skript |
| T138 §2 Gadget Z.13–14 | Klausel-/Komplement-/Konstantengadgets äquierfüllbar; N=2n+6m+4, M=n+4m+3 | LEAN_OK (Teil: lokale Gadgetprüfungen — C_T138.lean: constants, complement, clause_gadget; globale Äquierfüllbarkeit und Zählformeln nicht) | — (keine) | — |
| T138 (p.4) Z.330 | alle Graphen n≤4: max dim L = max cc(G[D]) ≤ α | NICHT_DECIDE (L, D nur im Skript definiert) | — | benötigte Definition/Instanz nur im Skript |
| T140 §2 Z.14 | Identität 200/200 Zufallspunkte GF(2⁸); P_m=0 an 8 Würfelpunkten | NICHT_DECIDE (Zufallspunkte; P_m nur im Skript) | — | nur Zufallsprüfung; Bericht enthält keinen vollständigen Beweis |
| T140 §3 Z.18 | P_m an 197/200 Zufallspunkten ≠ 0 | NICHT_DECIDE (Zufallspunkte) | — | nur Zufallsprüfung; Bericht enthält keinen vollständigen Beweis |
| T141 §1 Z.14–18 | ∃a∀i q_i=0 ⇔ (∀u_i=0)∨(∀v_i=0) ⇔ ∀i,j u_iv_j=0; Identität in F₂[a,y] | LEAN_OK (C_T141.lean: projection (beliebige Indexmenge), identity (jeder Ring der Char. 2); Gatterzahl 2k+1 nicht) | PCQ / PQ | — |
| T141 §2 Z.26–31 | F=∏(1+x_i+y_i)=[x=y]; OBDD-Breite 2ⁿ; 3ⁿ Monome; 3n−1 Gatter | LEAN_OK (Teil: F=[x=y] für jedes n — C_T141.lean: eq_indicator; OBDD-Breiten, Monomzahl, Gatterzahl nicht) | PCQ | — |
| T141 §4 Z.53–76 | Tabelle w(Y)/w(X)/w(EXT), n=3..12 | NICHT_DECIDE (Messung) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T144 §2 | n=28: Läufe des Selbstvervollständigungsverfahrens | NICHT_DECIDE (Algorithmuslauf/Messung) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T145 §1 Z.13–15 | h_U=∏(1+u) basisunabhängig, h_U²=h_U; x_ax_b = h_⟨1+x_a,1+x_b⟩; 21 Klauseln ⇒ 18 Unterräume | LEAN_OK (Teil: C_T145.lean: h_indicator, basis_indep, idempotent, xaxb; Instanz 21→18 nicht) | PCQ / PQ | — |
| T145 §3 | Läufe n=28 (linear, Kopplung, bedarfsgesteuert) | NICHT_DECIDE (Algorithmuslauf/Messung) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T146 Zählung Z.4 | 18→57→375; 36; 56 Widerspruchstripel | NICHT_DECIDE (Instanz/Regel nur im Skript) | — | benötigte Definition/Instanz nur im Skript |
| T147 Messungen | owner28/12, Gadgets REFUTED … | NICHT_DECIDE (Algorithmuslauf/Messung) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T148 Messungen | k-Zentren-Kopplung … | NICHT_DECIDE (Algorithmuslauf/Messung) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T149 Messungen | Gadgets n6..10, Skalierung … | NICHT_DECIDE (Algorithmuslauf/Messung) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T149 Fixpunkt Z.30–31 | CNT2_p36 echter Fixpunkt | NICHT_DECIDE (Algorithmuslauf, n=104) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T150 Fixpunkte | T149-Fixpunkte ohne Widerlegung … | NICHT_DECIDE (Algorithmuslauf/Messung) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T150 Lemma S Z.44 | A(neu) ⊆ A(R1) ∪ A(R2); 441 Zufallsresolventen | LEAN_OK (allgemein: C_T150.lemma_S, Beweis des Berichts: f1(x)+f2(x)=1 ⇒ ein F_i verschwindet an x) | propext, Classical.choice, Quot.sound | keine (Affinität der Funktionen wird nicht benötigt) |
| T150 Ergebnis | CNT2_p36_s0: 300 Relationen … SATURATED | NICHT_DECIDE (Algorithmuslauf/Messung) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T150 §6 Grad | PC über F₂, Macaulay: D=2 keine Widerlegung, D=3 widerlegt | NICHT_DECIDE (Macaulay-Matrizen mit 6580/52956 Monomen; Instanz nur im Skript) | — | benötigte Definition/Instanz nur im Skript |
| T151 F₃-Äquivalenz Z.10–11 | s≡1 (mod 3) nur für s=1 ⇒ Ax≡1 (mod 3) ∧ x²=x ⇔ positive 1-in-3-SAT | LEAN_OK (C_T151.lean: clause_sum, bool_iff, clause_local, f3_equiv) | PCQ | — |
| T151 §5 Z.25–29 | F₃-Zertifikat per Gauß, 144/144 CNT-Instanzen | NICHT_DECIDE (Instanzen nur im Skript) | — | benötigte Definition/Instanz nur im Skript |
| T151 §10 Z.36–38 | UW_t(p,k) unerfüllbar: Σ_P−Σ_N=…=t, Block ⇒ x_u=1; t=4: 3S=2+2x_w | LEAN_OK (Teil: arithmetischer Schluss aus den beiden Identitäten — C_T151.lean: uw4_unsat; die Identitäten selbst hängen an CNT_t(p), nicht formalisiert) | PQ | — |
| T151 Tabelle | UW4-Instanzen: Fixpunkte allein, gekoppelt REFUTED | NICHT_DECIDE (Algorithmuslauf/Messung) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T155 A Tabelle | 50 Zufallsfunktionsgraphen je N | NICHT_DECIDE (Zufall) | — | nur Zufallsprüfung; Bericht enthält keinen vollständigen Beweis |
| T156 Tabelle UGR-Quotient | Regel 90/30/110: Q-Werte | NICHT_DECIDE (Messung; Quotientenbegriff im Skript) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T157 Tabelle OBDD | OBDD-Größen 1D-CA, Zufallsseed | NICHT_DECIDE (Zufallsseed/Messung) | — | nur Zufallsprüfung; Bericht enthält keinen vollständigen Beweis |
| T158 §4 Check | adv(9,…) = Simulation; Memo-Größen | NICHT_DECIDE (einzelner Sanity-Lauf, Definitionen im Skript) | — | Messwert eines Skriptlaufs, keine beweisbare Aussage |
| T159 ANF-Tabelle Z.140–147 | exakte F₂-ANF der Zentralzelle nach k Schritten (Grad, #Monome) | LEAN_OK (Teil: k=1 und k=4 für Regeln 90/30/110 — C_T159.lean: k1, k4; k=7, 10 nicht (2^15/2^21 Tafeleinträge)) | propext | k=7, 10: reine Rechenwerte, kein Beweis im Bericht; 2^15/2^21-Tafel nicht im Kernel versucht |
| T160 §0 Z.26 | Ax≡1 (mod 3) ∧ x²=x ⇔ positive 1-in-3 | LEAN_OK (= T151 §1: C_T151.lean: f3_equiv) | PCQ | — |
| T161 §1 Def | Gatter-Graph G_x, Beschriftung L, LocalForce … | UNKLAR (Definition, keine prüfbare Aussage) | — | Definition fehlt im Bericht (siehe Ergebnis) |
| T162 §1 RFC | Zertifikat = Schaltkreis C_R … | UNKLAR (Definition, keine prüfbare Aussage) | — | Definition fehlt im Bericht (siehe Ergebnis) |
| T162 Prop 162.3 | XOR(c,c) via xor_via_G: z = NOR(¬c,c); RFC mit 3 Zeilen | LEAN_OK (Teil: Gatteridentität z = NOR(¬c,c) = 0 und die RFC-Zeilen u+c=1, v+c=0, z=0 — C_T162.lean: xor_cc, rfc_rows; LFC-Aussage nicht) | — (keine) | — |
| T167 §1 Basis | B_j ≡ binom(t,j) mod 2; Hockey-Stick; S B_j = B_{j+1}; B_{2^m}=0; B_iB_j=B_{i OR j}; Zähler | LEAN_OK (für m=5: alle t,i,j < 32 — C_T167.lean: lucas, hockey, S_B, B_top, B_mul, counter) | propext / keine | Papierbeweis (Blockmatrix N_i(b)) vorhanden, aber TT-Formalismus (S, M_i(b), Rang) nicht formalisiert — offen |
| T167 §1 TT-Integration | N_i(b)-Konstruktion ⇒ rank(S f) ≤ 2r; zufällige F₂-TTs | NICHT_DECIDE (allgemeine Rangaussage; Prüfung an Zufalls-TTs) | — | Papierbeweis (Blockmatrix N_i(b)) vorhanden, aber TT-Formalismus (S, M_i(b), Rang) nicht formalisiert — offen |
| T172 §1 Z.20–21 | r_e + c r_d + (a+1) r_c + b(a²+a) + (c²+c) = e in F₂[a..e]; e konstant 0 | UNKLAR (r_c, r_d, r_e im Bericht nicht definiert; unter der Rekonstruktion r_c=c+ab, r_d=d+a+c, r_e=e+cd gilt die Identität in jedem Ring der Char. 2 und e≡0: C_T172.lean: three_gate, e_const) | propext / keine | Rekonstruktion r_c=c+ab, r_d=d+a+c, r_e=e+cd (im Bericht nicht definiert) |
| T173 §1 Filter Z.15 | (z−2)²=1,1,0; Boolesche Lösungen von x+y+w≡1 = Exact-One; Q_G Indikator | LEAN_OK (C_T103.lean: p5 (Werte), qb_indicator; C_T151.lean: clause_local, f3_equiv) | PCQ | — |
| T174 Selektor Z.16–17 | W=χ(a)χ(b)(1−(c−ab)²) auf F₃³ mit LP-Gadget; 27/27 | LEAN_OK (Lesart: W ist auf ganz F₃³ der Indikator von a,b∈{0,1}, c=ab — C_T174.lean: selector; siehe Bemerkung 4) | PCQ | — |
| T174 Elimination Z.18 | 1−(c−ab)² = δ(c,ab) ⇒ Σ_c δ(c,ab)F(c) = F(ab) | LEAN_OK (C_T174.lean: elimination, elimination_sum, alle F: F₃→F₃) | PCQ | — |
| T174 Triangulare Kontraktion | D(x)=o(c*), 200 Zufallsschaltkreise | NICHT_DECIDE (allgemeine Aussage; Zufallsschaltkreise) | — | nur Zufallsprüfung; Bericht enthält keinen vollständigen Beweis |
| T174 Zwei-Gatter-Merge Z.21 | ab − a²b + a²b² = ab unter a²=a, b²=b | LEAN_OK (Teil: Algebra — C_T174.lean: merge; Einordnung RFC/Farbsymmetrie nicht formal) | PQ | — |
| T174 Lemma 174.1 | Teilkontraktion Σ_{c_T}∏δ = 1 | LEAN_OK (allgemein: C_T174b.lemma_174_1, Induktion über die Gatter in umgekehrter topologischer Ordnung; Gatterfunktion a_g b_g als beliebige Funktion der früheren Werte und der festen Außenwerte) | propext, Classical.choice, Quot.sound | Wertebereich endlich und nichtleer (im Bericht F_3) |
| T175 §0 Z.6–14 | F_g−F_{g−1}=(c_g−h_g)L_g; o(c)−D_U(x)=Σ(c_g−h_g)L_g | LEAN_OK (Teil: lokale Identität für jede Funktion F: F₃→F₃ und Teleskopsumme — C_T175.lean: local_identity, telescope; Soundness bei c* nicht) | PCQ | — |
| T176 §1 | 1−E² Indikator von E=0; ∏(1−E_g²)=1 ⇔ ∀g E_g=0; ∏B_j = AND, B_j = OR | LEAN_OK (Teil: C_T176.lean: indicator, prod_indicator, aggregation (B_j als 1−∏_v(1−R_jv) angesetzt); Intervallgesetz nicht) | PCQ | — |
| T178 §1 V exakt Z.17–20 | V über F₃ exakt, Werte in {0,1}, 16 Fälle | LEAN_OK (C_T178.lean: v_exact) | PQ | — |
| T178 §1 Binärsuche Z.23 | B monoton ⇒ Binärsuche O(n³); 946 Zufallsinstanzen | LEAN_OK (allgemein: C_T178b.binary_search, B monoton, B(H)=1 ⇒ Binärsuche mit log₂H+1 Auswertungen liefert das kleinste t mit B(t)=1) | propext, Classical.choice, Quot.sound | H = 2^{O(n³)} aus dem Bericht nicht formalisiert (nur dadurch O(log H)=O(n³)); Monotonie als Voraussetzung (laut Bericht Folge der bestandenen Prüfung) |
| T179 §1 | Blockcheck-Formeln; 2752 Prüfungen | NICHT_DECIDE (E_H, δ-Rückpropagation nur im Skript definiert) | — | benötigte Definition/Instanz nur im Skript |
| T179 Add. Δ_b Z.66–69 | Δ_b vollständig, orthogonal, idempotent; Δ_b=1 ⇔ z=b; nicht-Boolesch alle 0 | LEAN_OK (C_T179.lean: delta_ind, eq_one_iff, idempotent, orthogonal, nonbool_zero, complete; jedes k) | PCQ | — |
| T180 §1 Z.16–23 | Projektion korrekt; Sicherheitskriterium ⇔ Transversale ⇔ F₃-Identität (3^8 × 8 = 52488) | LEAN_OK (allgemein für jedes n statt n=3 — C_T180.lean: exists_projection, disjoint_iff_transversal, J_selector, safety_identity) | PCQ | — |
| T180 Add. §5 Owner | Invariante I_t, Zertifikat, Schrittselektor V_t; 524288 Systeme | NICHT_DECIDE (Systeme und A_t, U_t nur im Skript definiert) | — | benötigte Definition/Instanz nur im Skript |

## Zählung

| Ergebnis | Anzahl |
|---|---|
| LEAN_OK | 57 (davon 24 „Teil“: nur der genannte Teil formalisiert) |
| LEAN_FALSE | 0 |
| BEREITS_FORMAL | 3 (T130, T134 L11, T135 OR-Gegenbeispiel) |
| NICHT_DECIDE | 56 |
| UNKLAR | 6 (T101 L4 §1 ×2, T135 URMGL-10, T161 Def, T162 RFC-Def, T172) |
| Summe | 122 |

Kompilierte Dateien (rc=0, je ein Lauf, nacheinander): C_T98, C_T99, C_T100, C_T101, C_T103, C_T104, C_T105, C_T106, C_T107, C_T108,
C_T109, C_T111, C_T113, C_T114, C_T115, C_T122, C_T133, C_T138, C_T141, C_T145, C_T151, C_T162, C_T167, C_T172, C_T174, C_T175,
C_T176, C_T178, C_T179, C_T180, C_T110, C_T110b, C_T159, C_T135, C_T150, C_T174b, C_T122b, C_T178b.
C_T110 (ohne P2), C_T110b (P2, ausgelagert), C_T159: rc=0. C_T135 (neue Kodierung): rc=0 (86 s, vorher rc=137 OOM).
Owner-Auftrag 2026-12-05 (allgemeine Beweise statt Rechenprüfung): C_T150, C_T174b, C_T122b, C_T178b rc=0 (je < 10 s nach Import). Nachlauf 2026-12-05 je Datei mit
`flock …/lean.lock systemd-run --scope -p MemoryMax=6G -p MemorySwapMax=0 … lake env lean -j1` (Laufzeiten 89 s, 32 s, 37 s, 117 s).
Ein früherer Versuch mit `ulimit -v` brach mit rc=134 ab (mmap der Mathlib-.olean); das ist kein Beleg und wird nicht gewertet.

## LEAN_FALSE

Keine. Lean hat für keine der formalisierten Aussagen die Negation bewiesen.

## Befunde und Bemerkungen (ohne Umformulierung der Berichte)

1. **T100 P1 vs. T106-Korrekturnotiz.** Mit f_n wörtlich wie in T100 P1 definiert ([Y Permutationsmatrix ∧ Y ≤ X]) und f̂ als
   gemeinsame multilineare Erweiterung gilt per_2(X) = 2^4·f̂_2(X, ½·1) als Polynomidentität über ℚ (C_T100.p1_n2). Die
   Korrekturnotiz in T106 nennt die Identität „falsch“ für den Indikator „enthält perfektes Matching“ und sagt, f_n sei „nirgends
   definiert“; P1 definiert f_n jedoch. Kein LEAN_FALSE; Hinweis für das Register (n=3 nicht formalisiert).
2. **T110 S5 vs. T111 V7 (Register §2).** C_T111 beweist für den Fünf-Klausel-Kern (n=8, k=4): Boolesch unerfüllbar, minimal,
   konsistent mod m ⇔ 4∤m für ALLE m (v4_spectrum). Damit existiert ein primpotenz-sensitiver minimaler Kern; die Vermutung aus
   T110 S5 (nur Evidenz) ist formal widerlegt, wie T111 V7 sagt.
3. **T98 vs. T101 (Volladdierer).** T98: 55 Variablen/42 Klauseln; T101 (L4) §1 (Entry-Gadget-Compile): 55/45. Vermutlich
   verschiedene Compile-Varianten; beide nur im Skript definiert, daher hier nicht entscheidbar (UNKLAR).
4. **T174 Selektor.** W = χ(a)χ(b)(1−(c−ab)²) ist auf ganz F₃³ der Indikator von (a,b ∈ {0,1}, c = ab) (C_T174.selector).
   Das Produkt ∏χ(p_ij) der LP-Parametrisierung stimmt mit W nur auf 26/27 Punkten überein; Abweichung bei (a,b,c) = (2,2,1),
   wo alle p_ij = 1 sind (C_T174.lp_compare). Der Bericht nennt die rechte Seite von „27/27“ nicht; falls ∏χ(p_ij) gemeint
   war, wäre die Aussage dort falsch. Nicht als LEAN_FALSE gezählt (Lesart offen).
5. **T115 „477“ vs. T117 „495“ (Register §2).** Mit r=27, a=9 liefert die alte T113-Formel q = 495, nicht 477; neues q = 261
   (C_T115.row477). Bestätigt die Register-Korrektur.
6. **T108 Kriterium D2.** C_T109.m2_gcd_eq_d2: D2 (wörtlich (a)/(b)) = Owner-gcd-Bedingung für alle Familieninstanzen n=6..9,
   m=2..40. Das ist keine Prüfung von D2 gegen die Lösbarkeit selbst.
7. **T172.** r_c, r_d, r_e fehlen im Bericht. Unter der Rekonstruktion r_c=c+ab, r_d=d+a+c, r_e=e+cd gilt die Identität
   (C_T172.three_gate); die Rekonstruktion ist von mir, nicht aus der Quelle.
8. **T113 Mehrprimzahlfall r=12:** a=2, q=122; Spektrum gcd(m,12)|122 ⇔ 4∤m ∧ 3∤m für m<200 (C_T113.spectra).
