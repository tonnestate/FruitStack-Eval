# Lean-Ergebnis T000–T090 (decide-Kandidaten aus LEAN-WORKLIST-DECIDE.md), 2026-12-05

Bereich: alle 102 Zeilen der Arbeitsliste, die mit `BLOCK-T000-T045.md` (58) oder `BLOCK-T046-T090.md` (44) beginnen.
Lean-Dateien: `/root/fruits/research/PNP-001/lean/consolidation/C_T<NNN>[x].lean` (Namespace = Dateiname; C_T009, C_T040, C_T042, C_T076
wegen Speicher in Teildateien a…f bzw. b getrennt).
Toolchain: Lean 4.35.0, Mathlib aus `/opt/lean-mathlib`; Befehl je Datei (eine Datei nach der anderen, gemeinsame Sperre):
`flock <lock> systemd-run --scope -p MemoryMax=6G -p MemorySwapMax=0 bash -c "cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH timeout 900 lake env lean -j1 <datei>"`.
Nur Dateien mit rc=0 zählen. Kein `sorry`/`admit`/`native_decide`/`axiom`/`ofReduceBool`; `decide +kernel` für endliche Prüfungen.
Axiome je Satz laut `#print axioms` am Dateiende; ausschließlich Teilmengen von {propext, Classical.choice, Quot.sound} (= „A3“).

Lesart: „LEAN_OK (Teil: …)“ = der genannte Teil der Zeile ist formalisiert, der Rest ist ausdrücklich nicht formalisiert.
Bei Zeilen, die selbst ein Gegenbeispiel/eine Widerlegung sind, heißt LEAN_OK: Gegenbeispiel bzw. Widerlegung in Lean bestätigt.
LEAN_FALSE: Lean beweist die Negation der Berichtsaussage. Keine Aussage wurde umformuliert oder „repariert“.
Status-Einordnung (Wissenschaftliche Methode): LEAN_OK = bewiesener Satz für genau die formalisierte Fassung; alles andere
bleibt beim Status des Berichts. Verbleibende Formalisierungsannahmen stehen in der jeweiligen Zeile („Annahme: …“).

| Bericht/Zeile | Aussage (kurz) | Ergebnis | Axiome |
|---|---|---|---|
| T1 §1 Korrektur | 3 Operationen (Partition / Basisreduktion / Skalarauswertung) | LEAN_OK (Teil: konkrete IE-Identität, paarweise Nicht-Proportionalität, Schnittmatrix Rang 2; C_T001:ie_identity, pairwise_nonproportional, one_eq_sum, cutM_eq, cut_rank_two) | A3 |
| T2 Remark | Schnittrang ≥1 ⇔ erfüllbar (Matrix 0 ⇔ F unerfüllbar) | LEAN_OK (Teil: Matrix = 0 ⇔ unerfüllbar, C_T002:cut_zero_iff_unsat; Effizienz-/Strukturteil nicht formalisierbar) | A3 |
| T4 Zeile-91-Behauptung | nach rogue-Kürzung Überlebende vorzeichengleich | UNKLAR (keine konkrete Instanz; Kürzungsverfahren nur informell beschrieben) | — |
| T6 Z2 Finitcheck | Abstände 6.25e-2, 8.94e-3, 1.276e-… | NICHT_DECIDE (Gleitkomma-Abstände komplexer Nullstellen; kein exakter Wortlaut) | — |
| T6 §7 exakte Rechnung | Z_{F_t}(λ)=8λ(7+λ)^t; Nullstellen 0, −7; Abstand ≥7 von [0,1] | LEAN_OK (C_T006:ZF0–ZF3, roots, dist_m7) | A3 |
| T7 Gegenbeispiel (L) | K_{3,3}: keine der 2⁹ Signierungen pfaffsch | LEAN_OK (C_T007:K33_no_pfaffian_signing; Kontrolle K22_signing_exists, K22_signing_pppm) | A3 |
| T8 §2 Gegenbeispiel | A(x,y): Pf = xy, A(0,0) Rang 2, Tangenz | LEAN_OK (C_T008:pf_eq_xy, A0_eq, A0_rank_two, A0_kernel, pf_partials, grad_at_A0, affine_decomp, tangency) | A3 |
| T8 §7 M_4-Suche | 167 408 Matrizen über {−1,0,1}, 873 singulär, max. Rang 10 | NICHT_DECIDE (Enumeration 3^16 Matrizen mit 16×16-Hesse-Rang je Kandidat; Bericht gibt keinen Beweis, nur Skript) | — |
| T9 §0 Zulässigkeitsgate | „F_4, F_5 have perm = 0 but ∇perm ≠ 0 … only F_6 is singular, rank Hess(F_6) = 16“ | **LEAN_FALSE** für „perm(F_5) = 0“: C_T009p:permanent_F5 (Mathlib `Matrix.permanent` der Fourier-Matrix (ζ^{jk}), jede primitive 5. Einheitswurzel ζ in einem Integritätsbereich) = −5; C_T009p:permanent_F5_complex für ζ = exp(2πi/5); Kontrollrechnung C_T009a:F5_perm_val (ℤ[C_5]: (20,25,25,25,25)). Übrige Teile LEAN_OK: F_4: perm = 0, ∂_{00} = −2 (C_T009b:F4_perm, F4_d00, Kodierung ℤ[i]); ∇perm(F_5) ≠ 0 (C_T009a:F5_grad00_ne); F_6 singulär (C_T009b:F6_singular, Kodierung ℤ[ω], ζ_6 = 1+ω). NICHT_DECIDE: Rang Hess(F_6) = 16 (72×72-Realifizierung, Kernel > 13 min). Annahme (nur F_4/F_6/∇F_5): Auswertung ℤ[i], ℤ[ω], ℤ[C_5] → ℂ ist Ringhomomorphismus (Standard, nicht in Lean) | A3 |
| T9 T9-A Beispiele | diag(B,B): Rang 10 = n²−r−s+c (scharf); Zeile 3 genullt: Rang 6 ≤ 11 | LEAN_OK (C_T009c:X4_sing, X4_c, X4_rank, X4z3_sing, X4z3_rank). Annahme: Hesse-Eintrag = Komplement-Subpermanente (Standardidentität, als Definition) | A3 |
| T9 Gegenbeispiel Hilfsbehauptung | „rechteckiges c=2 (1,3)+(3,1): Hessian verschwindet“ ist FALSCH | LEAN_OK (C_T009d:Xr_sing, Xr_c, Xr_entry (Eintrag 1 ≠ 0), Xr_rank = 9). Annahme wie oben | A3 |
| T9 Allg. Obergrenze M_n ≤ n²−⌈3n/2⌉ | WIDERLEGT/zurückgenommen (n=5) | LEAN_OK (Teil: X = diag(1,B,B) singulär, c = 3 > ⌊5/2⌋, Rang 10; C_T009e:X5_sing, X5_c, X5_rank). Befund: Beispiel widerlegt nur den Schritt c ≤ ⌊n/2⌋; Rang 10 ≤ 25−8 = 17 verletzt die Schranke selbst nicht (X5_not_above_withdrawn_bound) | A3 |
| T9 §3a V_{2,3} | Zeuge X_A = diag(B_0,C_0), det G = −2 / 64, Rang 14, dim 11 | LEAN_OK (Teil: C_T009f:GB0, GC0, GB0_det, GC0_det, perm_B0_C0, XA_sing, XA_rank, XA_dimT; Irreduzibilität von V_{2,3} nicht formalisiert) | A3 |
| T10 Rechenzeuge | span{∂⁴D} Dim 15 = dim Sym²(ℂ⁵); span{∂⁴P} Dim 6 | LEAN_OK (C_T010:D_span_dim, P_span_dim, monomials_deg2). Annahme: Rang über ℚ = Rang über ℂ (Standard); ∂^α per Termliste definiert | A3 |
| T13 (3,4,4)-Beobachtung | δ_λ(det) = p_λ für alle 28 λ | NICHT_DECIDE (Höchstgewichtsvektor-Multiplizitäten; Plethysmus-Rechnung nur im Skript) | — |
| T11P p_λ | p_(6,6,6,4,2)=1, p_(6,6,4,4,4)=1 (N(λ)=76 288 / 133 366) | NICHT_DECIDE (Weyl-Alternierungssumme über S_5 mit Partitionszählungen ~10^5 Terme; zu groß für Kernel, kein Beweis im Bericht) | — |
| T15 §2 Check K(n,h) | K(n,h) = Σ C(n,a)C(n−1,b)C(h,b); = Entwicklung für n ≤ 5; Schranke | LEAN_OK (C_T015:K_eq_expansion (n ≤ 5), K_bound (1 ≤ n ≤ 7), K_zero_iff) | A3 |
| T16 Korrektur Thm C | früherer Wortlaut „kann nie (m²+1)/2 zertifizieren“ falsch | NICHT_DECIDE (Aussage über Dualvarietäten-Invarianten allgemeiner m) | — |
| T17 Prop 3.1 | per_m(A(X)) = a0·G_D(X), a0 = (−2)^{2k}((k−q)!)⁴ | NICHT_DECIDE (symbolische Permanente der Größe m = 11k−2q; Konstruktion A(X) nur im Skript) | — |
| T17 Lemma 7.1, Prop 7.2, 7.3 | char 2 → char 0; Schnittglattheit; k=128 | LEAN_OK (Teil: Parameterarithmetik k = 128, C_T017:params_k128; geometrische Teile nicht formalisiert) | A3 |
| T19 §3 FALSIFIZIERTE Route | r_q(z·per_3) = 1155 = r_q(generische Kubik) | NICHT_DECIDE (Koszul-Flattening-Rang einer Matrix in Dimension ~10^4) | — |
| T20 Syzygien-Beobachtung | n=3: β_{2,4}=1, β_{3,5}=2, β_{4,5}=2 | NICHT_DECIDE (Betti-Zahlen erfordern freie Auflösung; nicht in Mathlib) | — |
| T20 Korrektur §4 | „Permanent-Kegel nicht torus-invariant“ falsch: per(D1 X D2) = … | LEAN_OK (C_T020:per_torus allgemein, per_torus_m3) | A3 |
| T20 §5 Boson/Fermion | Eigenschaft fermionischer Interferenz, erhalten unter Projektionen/Limit | UNKLAR (keine formale Definition der Eigenschaft im Bericht) | — |
| T29 Result 3 | PI-Erweiterung auf Kühlpläne FALSCH (F_10: 0 heiße Schritte) | NICHT_DECIDE (stochastische Dynamik; Messwerte aus Simulation) | — |
| T29 Zeitregularitäts-Gegenbeispiel | y′ = cos(2π2^n t): Lipschitz 0, ∫\|y′\| ≤ 1, y(1) = 0; Euler mit 2^k Schritten = 1 für k ≤ n, 0 ab k = n+1 | LEAN_OK (C_T029:euler_eq_one, euler_succ_eq_zero, y_zero, y_one, y_deriv, lipschitz_zero, int_abs_deriv_le_one; „analytisch“ nicht formalisiert) | A3 |
| T36 Addendum 2 Grok C(S) | Θ(2^{m/2}) behauptet; tatsächlich C(S) = 2^{m+1}−1 | LEAN_OK (Teil: m = 1,2,3, C_T036:CS_1, CS_2, CS_3; allgemeines m nicht formalisiert) | A3 |
| T36 Addendum 2 Grok Block-Nerode | Gegenbeispiel L_m, b = 2: N_b = 1, N ≥ 2^m | LEAN_OK (C_T036:L_odd, nerode_distinct, num_prefixes) | A3 |
| T37 Gegenbeispiel (owner) | W=(1,1,1,1,2,2,2,2,2), t=4, c_t = 41: Charaktersumme ≡ 0 trotz Lösung | LEAN_OK (C_T037:c4, charsum_zero, solution_exists_but_sum_zero) | A3 |
| T37 Multi-Prim-Satz (owner) | verschiedene p_j > D+1, Πp_j > 2^n ⇒ … | NICHT_DECIDE (allgemeiner Satz über alle Primzahlfamilien; nicht endlich) | — |
| T38 Gegenbeispiel Checksum | X={0,1,2,3}, δ, F=[x=3], h verschmilzt 1 und 2 | LEAN_OK (C_T038:concrete_rejects, abstract_accepts) | A3 |
| T38 Zähler-Beobachtung | F∘δ ⊕ F = x_0⋯x_{n−2} (Grad n−1) | LEAN_OK (Teil: n ≤ 10, C_T038:counter_xor) | A3 |
| T40 A1/A2 | E q_{k+1} = (E q_k)² + Var q_k; E q_k ≥ (1−1/n)^{2^k}; strikt n≥3, k≥2 | LEAN_OK (Teil: Gruppen ℤ/2…ℤ/6, (ℤ/2)², (ℤ/2)³, kleine k; C_T040:thmA_holds, A1_holds, A2_holds, A2_strict) | A3 |
| T40 Theorem E | (ℤ/2)^r: P(R_k=G) = Π_{j<r}(1−2^{j−k}); ½(s−s²/2) ≤ E q_k ≤ D-Schranke | LEAN_OK (Teil: r ∈ {2,3}, k ≤ 4; C_T040c:thmE_law, C_T040d:thmE_bounds_hold) | A3 |
| T40 Lemma G | R_k(S) = ⟨S⟩ für jede Folge ⇔ exp(G) ≤ 2 | LEAN_OK (allgemein, beide Richtungen, beliebige abelsche Gruppe, Beweis wie im Bericht: C_T040f:lemmaG; zusätzlich endliche Prüfungen C_T040e:lemmaG_exp2_c2, lemmaG_exp2_z2r2, lemmaG_exp_ge3) | A3 |
| T41 D1 | C(φ) = 2^{n−3m} Σ_{ω∈ker B} Π(3−2\|ω_j\|) | NICHT_DECIDE (allgemeine Identität für alle Formeln; Beweis im Bericht über Fourier-Analyse, Formalisierung nicht in vertretbarem Aufwand) | — |
| T41 D3 | C ≡ (−1)^n N₃(φ) (mod 3) | NICHT_DECIDE (allgemeine Identität; wie D1) | — |
| T41 D4 | read-twice: C = #PM(G_φ); C mod 2 = det über 𝔽₂; planar FKT | NICHT_DECIDE (allgemeiner Satz + FKT-Algorithmus nicht in Mathlib) | — |
| T41 §5 ANF | ANF x+y+z+xyz; #SAT mod 2 = [x_1⋯x_n]Πf_j | LEAN_OK (Teil: ANF der 1-in-3-Indikatorfunktion, C_T041:anf_1in3; Zählidentität nur stichprobenartig im Bericht) | A3 |
| T41 Gadgets §6 | Konstanten, Komplement, Implikation, AND, OR | LEAN_OK (C_T041:gadget_const, gadget_compl, gadget_impl, gadget_and, gadget_or; Lesart nach Korrektur 2026-11-18) | A3 |
| T41 Thm T | C = #{x ∈ 𝔽₃^n : Ax = 1, x_i ≠ 2} | NICHT_DECIDE (allgemeine Identität; nicht endlich) | — |
| T41 §7 Formeln | mod 7/13/19-Formel; Kosten ≤ 1.732^n | NICHT_DECIDE (Stichprobe 250/250 + Laufzeitschranke; kein endlicher Wortlaut) | — |
| T41 §8 ML | C = 2^n·ML(F)(½,…,½) | NICHT_DECIDE (allgemeine Identität, Stichprobe 200/200) | — |
| T41 Thm S | Translationssymmetrie der Wortzählungen | NICHT_DECIDE (allgemeiner Satz) | — |
| T41 §9 | C = (W₀−W₁)/3^r; O*(1.5296^n) | NICHT_DECIDE (allgemeine Identität + Laufzeit) | — |
| T41 D5 (Owner) | Vorkommen ≤ 2: #SAT mod 2 = det B über 𝔽₂ | NICHT_DECIDE (allgemeiner Satz) | — |
| T41 D6 (Owner) | #SAT mod 2 = Σ_S det B[V∖U(S)] | NICHT_DECIDE (allgemeiner Satz) | — |
| T41 §10c | C mod 2 = (Π_h(1+D_h))P(z)\|_{z=0}; sympy 120/120 | NICHT_DECIDE (Stichprobe, Operatorkalkül nicht formalisiert) | — |
| T41 Thm PI (Owner) | #SAT mod 2 = [z_1⋯z_m] det(I+diag(z)B)Π(1+z_{E_h}) | NICHT_DECIDE (allgemeiner Satz) | — |
| T41 Thm FP (Owner) | 2-Gruppe: #SAT ≡ #Fix_G ≡ #SAT(φ/G) mod 2 | NICHT_DECIDE (allgemeiner Satz über Gruppenwirkungen) | — |
| T41 Lemma TW / Thm TW-class | identische Inzidenzspalten ⇒ Automorphismus; Prozedur | NICHT_DECIDE (Prozedur + allgemeiner Satz) | — |
| T41 §14b | EQ₄ verletzt Grassmann–Plücker; Würfel #SAT = 0, 9 Matchings | LEAN_OK (C_T041:EQ4_even, EQ4_violates_GP, cube_unsat, cube_degrees, cube_matchings, fusion_support; externer 18-…-Teil nicht formalisiert) | A3 |
| T41 §13c AUT-2 / MOD-P | Aut polynomiell (Luks, Kantor) | NICHT_DECIDE (Komplexitätsaussage, Literaturzitat) | — |
| T41 §14d Gleichheitsregel | E(a,b,c)∧E(a,b,d) ⇔ E(a,b,c)∧(c=d); Zählwert erhalten | LEAN_OK (C_T041:equality_rule) | A3 |
| T41 Propagation | lokale Regeln SOUND aber INCOMPLETE (x_0 = 0 Gegenbeispiel) | LEAN_OK (Teil: Gegenbeispiel, C_T041:prop_three_solutions, prop_x0_forced_zero, prop_no_pair_shares_two, prop_no_unit_and_read3) | A3 |
| T42 Thm I | SEP ⇔ ∃x ∈ E^n: Σx_i w_i ≡ t (mod M); JOINT ⇔ x ∈ {0,1}^n | LEAN_OK (Teil: M ∈ {6,10,15,30}, n ≤ 3 bzw. 2, Gewichte < 8, alle t; C_T042b:thmI_23, thmI_25, thmI_35, thmI_235; C_T042:trivial_idem. Allgemeiner CRT-Satz nicht formalisiert) | A3 |
| T42 Gegenbeispiel | w=(1,4), t=2, {2,3}, M=6 > 5: SEP gilt, JOINT/EXACT nicht | LEAN_OK (C_T042:counterexample, idempotents_mod6, witness) | A3 |
| T45 §3 (e) Kontrolle | 2-SAT auf 3 Variablen enthält P4-Minor | LEAN_OK (Teil: Zeuge, C_T045:P4_witness) | A3 |
| T46 §5 | 1-in-3: GF(3)-affine Beschreibung exakt n ≤ 5 ⇔ Port n ≤ 5 | UNKLAR (Port-Begriff nur im Bericht D-013 informell) | — |
| T46 §6 Tabelle | XOR (n=4) kein P4; 2-SAT, Horn, dual Horn P4; … | LEAN_OK (Teil: P4-Zeuge, C_T046:P4_witness_NAND3; übrige Tabellenzeilen nicht formalisiert) | A3 |
| T52 Referenzbsp. §3 | φ: wdeg_3 = 3 = e*; Tabelle dim Pol | NICHT_DECIDE (Minimalgrad über Polynomräumen; Tabelle nur im Skript) | — |
| T52 §9 Gegenbsp. | (H) nicht durch Rangbedingung ersetzbar: Spalten (0,1),(1,0),(1,1),(1,2) über F3 | LEAN_OK (C_T052:partitionable, tight, cube_hits_8_of_9) | A3 |
| T52 §9 Design | AND/XOR haben KEIN affines Gadget mit t=1 (k=2,3) | NICHT_DECIDE (exakte Suche über affine Gadgets; nur Beispiel geprüft: C_T052:and_gadget) | A3 |
| T53 §2(ii) | Φ(R)(x) = N_even − N_odd (mod 3), nicht ±#fib | LEAN_OK (C_T053:example_sum, weights_are_signs, two_extensions_nonzero, neven_minus_nodd) | A3 |
| T54 Cor 2.3 | Umkehrung FALSCH (Gegenbsp. Q = x³z…) | LEAN_OK (C_T054:sum_z_sq, F_formal, F_formal_degree, F_reduced, t0_fibre) | A3 |
| T64 T38 O4 | Attainability WIDERLEGT (4 Klassen, Fasern {1,2,3},{4}: 1 Bit vs. 2) | LEAN_OK (C_T064:avg_bound_one_bit, fibre_needs_two_bits, no_injective_one_bit, injective_two_bits) | A3 |
| T64 SYN-cc1f… | {e}∪r_S abhängig ⇔ e ∈ span(r_S): Gegenbeispiel | LEAN_OK (C_T064:dependent, e_not_in_span) | A3 |
| T65 A seq 46 | „#F gerade ⇔ alle Modelle monochromatisch“ | UNKLAR (Gegenbeispiel im Bericht nicht angegeben) | — |
| T65 A seq 91 | SOSA-gepaarte Reduktion ⇒ Cancellation entscheidet SAT | UNKLAR (keine Instanz angegeben) | — |
| T65 A 443-456 | erfundene SAT-Prozeduren unsound | UNKLAR (Prozeduren nicht im Bericht) | — |
| T65 A 1143,1153,6193 | GF(3)-blind / mod-9 / cov-Vermutungen WIDERLEGT | UNKLAR (Gegenbeispiele nicht im Bericht) | — |
| T65 A 11359 | Lemma D1 one-step drop: Lean-Gegenbeispiel | UNKLAR (Gatterdefinition nicht im Bericht) | — |
| T65 A 18279 | AND-Gadget berechnet XNOR | UNKLAR (Gadget nicht im Bericht) | — |
| T65 B 27 | Klausel-Tensor-Symmetrie bleibt bei Elimination: falsch | LEAN_OK (C_T065:B27_elim, B27_sym_ab, B27_not_sym_ad, B27_not_sym_bd) | A3 |
| T65 B 35 | F = Π(x_i∨y_i): Cut-Rang ≠ minimale Klauselmenge | LEAN_OK (C_T065:M_is_cut_matrix, B35_cut_rank_four, B35_no_clause_set_forces) | A3 |
| T65 B 37 | „every cut“ falsch, „some cut“ trivial (Rang 4) | LEAN_OK (C_T065:B37_two_rows, B35_cut_rank_four) | A3 |
| T65 R4-3 | Lemma D1 Reparatur (Fälle) | NICHT_DECIDE (allgemeiner Satz über Schaltkreise; Definitionen nicht im Bericht) | — |
| T66 §6 Bsp. | z_T = z_0 + T y_0 + C(T,2)ab (16 Zustände, T < 40) | LEAN_OK (C_T066:z_formula; large_T nur Formelauswertung) | A3 |
| T66 §6 | Binärzähler: Nilpotenzindex Top-Bit 2^{m−1}+1 (m=2..5: 3,5,9,17) | LEAN_OK (C_T066:nilpotency_index, values) | A3 |
| T67 §4 Q1 | Zähler x+1 über ℤ/2^w, g = x: freier Modul Rang 2 | LEAN_OK (Teil: C_T067:orbit_in_span, x_one_independent (allgemeines w), intertwining, readout; „2 Anfragen für w=4,5,6“ über diese Sätze) | A3 |
| T67 §6 [V] | module_ring.py: Generatoren 2,2,1; max. Anfragen | NICHT_DECIDE (Skriptausgabe für g = 2x, 4x+1 ohne Definition der Anfragezählung) | — |
| T69 Prop 2 | fester Selektor σ: Thm 1 gilt wörtlich; Fixpunkt nicht monoton | UNKLAR (Thm 1 und Selektorbegriff nicht formal genug) | — |
| T69 §4 | Maskenfindung ≤ n+1 Blöcke; counterexample-getrieben | NICHT_DECIDE (Algorithmusaussage) | — |
| T69 Prop 6 | F(x) = x+1 mod 2^n stückweise affin mit n+1 Stücken; F^{2^t} | LEAN_OK (Teil: n ≤ 10, C_T069:prop6_pieces, prop6_dyadic) | A3 |
| T70 Thm 2 | Residuum-Erhaltung b′ + x′y′ = b + xy | LEAN_OK (C_T070:residual_conservation, allgemein in Charakteristik 2) | A3 |
| T72 De-Morgan-Kosten | Affiner Merge (S=4): 4, 40, 52, 928, 1024 Blätter | UNKLAR (Merge-Konstruktion nicht im Bericht definiert) | — |
| T73 Zeile 20 (Rundung) | „d′ = 2^{⌈(n−k)/h⌉} ≤ d_max mit d′^h = N/b exakt“ WIDERLEGT | LEAN_OK (C_T073:refutation, repair_example) | A3 |
| T75 Test F | μ(x,y) = 2xy auf DAG mit h Knoten: Wert > 2^h Bit (10588 Bit bei h=12) | LEAN_OK (C_T075:closed_form, tree_size, bits_h12_x3, at_least_2h_bits). Annahme: Startwert x = 3 aus der Bitzahl 10588 rekonstruiert (Bericht nennt ihn nicht) | A3 |
| T76 §2d | Hadamard-Quadrierung von 1·1ᵀ+uvᵀ hat Rang 2^k+1 | LEAN_OK (Teil: u = v = (0,…,5), k = 1, 2: Rang 3, 5; C_T076b:hadamard_k1_rank, hadamard_k2_rank) | A3 |
| T76 §5A | W(1,2,3,4,8,16) = 1,4,10,16,64,256 | LEAN_OK (C_T076:W_values, W_formula) | A3 |
| T76 §5B | L_b(2^k) = 2N²−N (N = 2,3,4; N=3 gibt 18) | LEAN_OK (C_T076:Lb_closed) | A3 |
| T76 §5C | Gegenbeispiel „niedriger Rang ⇒ simultan triangularisierbar“ | LEAN_OK (C_T076:both_invertible, kernels, no_common_eigenvector, generates_S3) | A3 |
| T76 §10.4 | Exponenten r=2: 2.000; r=3: 2.589; r=4: 2.73 | NICHT_DECIDE (numerische Exponenten aus Rekursionsfit) | — |
| T76 §11b Satz N_k | N_k ≤ B^k WIDERLEGT (d=5,k=2) | LEAN_OK (C_T076:Nk_d5_k2, Nk_refuted, choose_le) | A3 |
| T77 §5 | Tucker global exakt (Ränge 2,2,2 vs 5); lokal ≠ global | UNKLAR (Tensor nicht im Bericht angegeben) | — |
| T77 §8 | Semiring-Homs N→B, N→F2, N→Z_m; keine B→N, F2→B | LEAN_OK (C_T077:N_to_B, N_to_Zm, no_hom_B_to_N, no_hom_F2_to_B, two_paths) | A3 |
| T77 §9 | azyklisch: paarweise ⇒ global konsistent; Zyklus-Gegenbeispiel | LEAN_OK (Teil: Zyklus-Gegenbeispiel C_T077:cycle_pairwise_consistent, cycle_values_occur, cycle_global_unsat; azyklischer Satz (Beeri–Fagin–Maier–Yannakakis) nicht formalisiert) | A3 |
| T83 P3 | Zufälliger Paritätscheck: Verhältnisse 1.218/… | NICHT_DECIDE (Zufallsexperiment) | — |
| T83 P4 | Kontrolle A_OBDD(R): keine Kollision | NICHT_DECIDE (Builder nur im Skript) | — |
| T83 P5 | Interfaces der N/2^k Blöcke paarweise verschieden | UNKLAR (Übergangsfamilie nicht spezifiziert) | — |
| T83 §3 Kontrollen | Zufälliges lineares A, S = 52/56/60 | NICHT_DECIDE (Zufallsinstanzen) | — |
| T88 Finite Checks | 317 Instanzen, 0 Gradverletzungen | NICHT_DECIDE (Instanzen nur im Skript, Zufallsauswahl) | — |

## Zählung (102 Zeilen)

| Ergebnis | Anzahl |
|---|---|
| LEAN_OK (davon viele „Teil“) | 53 |
| LEAN_FALSE | 1 |
| NICHT_DECIDE | 35 |
| UNKLAR | 13 |

## Alle LEAN_FALSE

1. **BLOCK-T000-T045, T9 §0 Zulässigkeitsgate** (T9-singular-locus-extremal-2026-11-17.md, Z. 9–12): „F_4, F_5 have perm = 0“.
   Für F_5 falsch: `C_T009p.permanent_F5` beweist mit Mathlib `Matrix.permanent`, dass für jede primitive 5. Einheitswurzel ζ
   (Integritätsbereich) perm((ζ^{jk})_{j,k<5}) = −5; `C_T009p.permanent_F5_complex` für ζ = exp(2πi/5). Beweis: Verteilung von
   Σ_i σ(i)·i mod 5 über alle 120 Permutationen = (20,25,25,25,25) (`fibre_counts`, decide) und 1+ζ+…+ζ⁴ = 0. Keine Zusatzannahme.
   Folge für den Bericht: F_5 ist schon wegen perm ≠ 0 kein Punkt von V(perm_5); die Schlussfolgerung „NOT singular“ bleibt richtig.
   Der Teil „F_4: perm = 0, ∂_{00} = −2“ und „F_6 singulär“ ist bestätigt (Kodierungsannahme siehe Zeile).

## Anmerkungen

1. **T9 Obergrenze.** Das n=5-Beispiel (X = diag(1,B,B), c = 3) widerlegt nur den Beweisschritt c ≤ ⌊n/2⌋; sein Rang 10 liegt
   unter n² − ⌈3n/2⌉ = 17 (C_T009e.X5_not_above_withdrawn_bound). Die Zurücknahme der Schranke ist damit begründet (Beweis fehlt),
   eine Widerlegung der Schranke selbst liefert das Beispiel nicht.
2. **Speichergrenze 6 GB.** C_T009 (früher eine Datei, rc=124 durch Swapping) in a–f und p geteilt; C_T040 in C_T040/c/d/e/f; Thm-I-Prüfung
   von C_T042 nach C_T042b (je Instanz ein Satz). Lemma G auf (ℤ/2)³ brauchte > 6 GB (rc=137) und ist durch den allgemeinen
   Beweis C_T040f.lemmaG ersetzt. Aussagen unverändert; nur Beweise, Imports und Aufteilung.
3. **Verbleibende Annahmen** (nur wo in der Zeile genannt): Auswertung der exakten Kodierungen ℤ[i], ℤ[ω], ℤ[C_5] → ℂ als
   Ringhomomorphismus (T9 F_4/F_6/∇F_5); Hesse-Eintrag = Komplement-Subpermanente (T9-A, Hilfsbehauptung, Obergrenze, §3a);
   Rang über ℚ = Rang über ℂ (T10); rekonstruierter Startwert x = 3 (T75). Der F_5-Befund hängt von keiner davon ab.
4. **NICHT_DECIDE wegen Ressourcen** nur: T9 Rang Hess(F_6) = 16 (72×72, Kernel > 13 min) und T8 §7 (3^16 Matrizen). Alle anderen
   NICHT_DECIDE sind allgemeine Sätze, Zufalls-/Gleitkommadaten oder skriptdefinierte Objekte ohne Definition im Bericht.

## Reproduktion

Dateien mit rc=0 (letzter Lauf, 2026-12-05, MemoryMax=6G, timeout 900, -j1): C_T001, 002, 006, 007, 008, 009a, 009b, 009c, 009d, 009e, 009f,
009p, 010, 015, 017, 020, 029, 036, 037, 038, 040, 040c, 040d, 040e, 040f, 041, 042, 042b, 045, 046, 052, 053, 054, 064, 065, 066, 067,
069, 070, 073, 075, 076, 076b, 077 (44 Dateien). Rang-Zertifikate (A·H·B = d·1, d·H = U·V) wurden außerhalb erzeugt und werden in Lean
vollständig per `decide +kernel` geprüft; ihre Herkunft ist für die Gültigkeit unerheblich.
