# Abhängigkeitsgraph der formal verifizierten Sätze T000–T272 (2026-12-05)

Erzeugt von `DEPGRAPH-FORMAL-T000-T272-2026-12-05.gen.py` (gleiches Verzeichnis); maschinenlesbar: `DEPGRAPH-FORMAL-T000-T272-2026-12-05.json`.
Nur Lesen: keine neuen Experimente, keine T-Nummern, keine Neukompilierung, Satzaussagen unverändert. Status nach Wissenschaftlicher Methode:
LEAN_OK = BEWIESEN für genau die formalisierte Fassung; LEAN_OK_TEIL = BEWIESEN nur für den genannten Teil, Rest behält Berichtsstatus;
LEAN_FALSE = Berichtsaussage WIDERLEGT (Teile BEWIESEN); BEREITS_FORMAL = rc=0 laut REGISTER §4, `#print axioms` dort nicht einzeln geprüft.

**Zählung.** 185 Knoten aus LEAN-RESULT (112 Berichte; BEREITS_FORMAL 3, LEAN_FALSE 2, LEAN_OK 123, LEAN_OK_TEIL 57), 522 Lean-Namen per grep in ihrer Datei gefunden, 4 nicht gefunden (Parserreste: N059:C_T100.Polynomidentität, N059:C_T100.f_2, N087:C_T122b.Vandermonde, N112:C_T178b.B); + 14 Knoten formal/** bzw. lean/ (T≤272) + 15 T363-Knoten (nur für §5). Kanten: 36 Bericht-Kanten (davon JA 7, TEIL 5, NEIN 24), 7 Lean-Kommentar-Verweise, 0 Lean-`import`-Kanten im Bereich, 7 Kombinations-Befunde.

**Kernbefund Kantenstruktur (BEWIESEN durch grep, Reproduce unten).** Keine Datei unter `lean/consolidation/`, `formal/**`, `lean/Diagonal183.lean` importiert eine andere Projektdatei; alle formalen Abhängigkeiten im Bereich T000–T272 sind daher Bericht-Ebene oder Duplikate. Formale `import`-Kanten gibt es nur außerhalb des Bereichs: T281→T279, T282→T281, T283→T281, T288→T287, T296→T294, T297→T294, T297→T296 (lean/T2xx_*.lean, `import`).

## 1. Knotenliste

### 1a. Konsolidierungsdateien `lean/consolidation/C_T*.lean` (rc=0 laut LEAN-RESULT-Kompilierlisten)

| ID | T | Quelle | Lean (Datei.Satz, grep-geprüft) | Aussage kurz | Status | offene Annahmen |
|---|---|---|---|---|---|---|
| N001 | T1 | LR-T000-T090.md:19 | C_T001.ie_identity, C_T001.pairwise_nonproportional, C_T001.one_eq_sum, C_T001.cutM_eq, C_T001.cut_rank_two | T1 §1 Korrektur: 3 Operationen (Partition / Basisreduktion / Skalarauswertung) | LEAN_OK_TEIL | — |
| N002 | T2 | LR-T000-T090.md:20 | C_T002.cut_zero_iff_unsat | T2 Remark: Schnittrang ≥1 ⇔ erfüllbar (Matrix 0 ⇔ F unerfüllbar) | LEAN_OK_TEIL | — |
| N003 | T6 | LR-T000-T090.md:23 | C_T006.roots, C_T006.dist_m7 | T6 §7 exakte Rechnung: Z_{F_t}(λ)=8λ(7+λ)^t; Nullstellen 0, −7; Abstand ≥7 von [0,1] | LEAN_OK | — |
| N004 | T7 | LR-T000-T090.md:24 | C_T007.K33_no_pfaffian_signing | T7 Gegenbeispiel (L): K_{3,3}: keine der 2⁹ Signierungen pfaffsch | LEAN_OK | — |
| N005 | T8 | LR-T000-T090.md:25 | C_T008.pf_eq_xy, C_T008.A0_eq, C_T008.A0_rank_two, C_T008.A0_kernel, C_T008.pf_partials, C_T008.grad_at_A0, C_T008.affine_decomp, C_T008.tangency | T8 §2 Gegenbeispiel: A(x,y): Pf = xy, A(0,0) Rang 2, Tangenz | LEAN_OK | — |
| N006 | T9 | LR-T000-T090.md:27 | C_T009p.permanent_F5, C_T009p.permanent_F5_complex, C_T009a.F5_perm_val, C_T009b.F4_perm, C_T009b.F4_d00, C_T009a.F5_grad00_ne, C_T009b.F6_singular | T9 §0 Zulässigkeitsgate: „F_4, F_5 have perm = 0 but ∇perm ≠ 0 … only F_6 is singular, rank Hess(F_6) = 16“ | LEAN_FALSE | Annahme (nur F_4/F_6/∇F_5): Auswertung ℤ[i], ℤ[ω], ℤ[C_5] → ℂ ist Ringhomomorphismus (Standard, nicht in Lean) |
| N007 | T9 | LR-T000-T090.md:28 | C_T009c.X4_sing, C_T009c.X4_c, C_T009c.X4_rank, C_T009c.X4z3_sing, C_T009c.X4z3_rank | T9 T9-A Beispiele: diag(B,B): Rang 10 = n²−r−s+c (scharf); Zeile 3 genullt: Rang 6 ≤ 11 | LEAN_OK | Annahme: Hesse-Eintrag = Komplement-Subpermanente (Standardidentität, als Definition) |
| N008 | T9 | LR-T000-T090.md:29 | C_T009d.Xr_sing, C_T009d.Xr_c, C_T009d.Xr_entry | T9 Gegenbeispiel Hilfsbehauptung: „rechteckiges c=2 (1,3)+(3,1): Hessian verschwindet“ ist FALSCH | LEAN_OK | Annahme wie oben |
| N009 | T9 | LR-T000-T090.md:30 | C_T009e.X5_sing, C_T009e.X5_c, C_T009e.X5_rank | T9 Allg. Obergrenze M_n ≤ n²−⌈3n/2⌉: WIDERLEGT/zurückgenommen (n=5) | LEAN_OK_TEIL | — |
| N010 | T9 | LR-T000-T090.md:31 | C_T009f.GB0, C_T009f.GC0, C_T009f.GB0_det, C_T009f.GC0_det, C_T009f.perm_B0_C0, C_T009f.XA_sing, C_T009f.XA_rank, C_T009f.XA_dimT | T9 §3a V_{2,3}: Zeuge X_A = diag(B_0,C_0), det G = −2 / 64, Rang 14, dim 11 | LEAN_OK_TEIL | — |
| N011 | T10 | LR-T000-T090.md:32 | C_T010.D_span_dim, C_T010.P_span_dim, C_T010.monomials_deg2 | T10 Rechenzeuge: span{∂⁴D} Dim 15 = dim Sym²(ℂ⁵); span{∂⁴P} Dim 6 | LEAN_OK | Annahme: Rang über ℚ = Rang über ℂ (Standard); ∂^α per Termliste definiert |
| N012 | T15 | LR-T000-T090.md:35 | C_T015.K_eq_expansion | T15 §2 Check K(n,h): K(n,h) = Σ C(n,a)C(n−1,b)C(h,b); = Entwicklung für n ≤ 5; Schranke | LEAN_OK | — |
| N013 | T17 | LR-T000-T090.md:38 | C_T017.params_k128 | T17 Lemma 7.1, Prop 7.2, 7.3: char 2 → char 0; Schnittglattheit; k=128 | LEAN_OK_TEIL | — |
| N014 | T20 | LR-T000-T090.md:41 | C_T020.per_torus, C_T020.per_torus_m3 | T20 Korrektur §4: „Permanent-Kegel nicht torus-invariant“ falsch: per(D1 X D2) = … | LEAN_OK | — |
| N015 | T29 | LR-T000-T090.md:44 | C_T029.euler_eq_one, C_T029.euler_succ_eq_zero, C_T029.y_zero, C_T029.y_one, C_T029.y_deriv, C_T029.lipschitz_zero, C_T029.int_abs_deriv_le_one | T29 Zeitregularitäts-Gegenbeispiel: y′ = cos(2π2^n t): Lipschitz 0, ∫\\|y′\\| ≤ 1, y(1) = 0; Euler mit 2^k Schr… | LEAN_OK | — |
| N016 | T36 | LR-T000-T090.md:45 | C_T036.CS_1, C_T036.CS_2, C_T036.CS_3 | T36 Addendum 2 Grok C(S): Θ(2^{m/2}) behauptet; tatsächlich C(S) = 2^{m+1}−1 | LEAN_OK_TEIL | — |
| N017 | T36 | LR-T000-T090.md:46 | C_T036.L_odd, C_T036.nerode_distinct, C_T036.num_prefixes | T36 Addendum 2 Grok Block-Nerode: Gegenbeispiel L_m, b = 2: N_b = 1, N ≥ 2^m | LEAN_OK | — |
| N018 | T37 | LR-T000-T090.md:47 | C_T037.c4, C_T037.charsum_zero, C_T037.solution_exists_but_sum_zero | T37 Gegenbeispiel (owner): W=(1,1,1,1,2,2,2,2,2), t=4, c_t = 41: Charaktersumme ≡ 0 trotz Lösung | LEAN_OK | — |
| N019 | T38 | LR-T000-T090.md:49 | C_T038.concrete_rejects, C_T038.abstract_accepts | T38 Gegenbeispiel Checksum: X={0,1,2,3}, δ, F=[x=3], h verschmilzt 1 und 2 | LEAN_OK | — |
| N020 | T38 | LR-T000-T090.md:50 | C_T038.counter_xor | T38 Zähler-Beobachtung: F∘δ ⊕ F = x_0⋯x_{n−2} (Grad n−1) | LEAN_OK_TEIL | — |
| N021 | T40 | LR-T000-T090.md:51 | C_T040.thmA_holds, C_T040.A1_holds, C_T040.A2_holds, C_T040.A2_strict | T40 A1/A2: E q_{k+1} = (E q_k)² + Var q_k; E q_k ≥ (1−1/n)^{2^k}; strikt n≥3, k≥2 | LEAN_OK_TEIL | — |
| N022 | T40 | LR-T000-T090.md:52 | C_T040c.thmE_law | T40 Theorem E: (ℤ/2)^r: P(R_k=G) = Π_{j<r}(1−2^{j−k}); ½(s−s²/2) ≤ E q_k ≤ D-Schranke | LEAN_OK_TEIL | — |
| N023 | T40 | LR-T000-T090.md:53 | C_T040f.lemmaG, C_T040e.lemmaG_exp2_c2, C_T040e.lemmaG_exp2_z2r2, C_T040e.lemmaG_exp_ge3 | T40 Lemma G: R_k(S) = ⟨S⟩ für jede Folge ⇔ exp(G) ≤ 2 | LEAN_OK | — |
| N024 | T41 | LR-T000-T090.md:57 | C_T041.anf_1in3 | T41 §5 ANF: ANF x+y+z+xyz; #SAT mod 2 = [x_1⋯x_n]Πf_j | LEAN_OK_TEIL | — |
| N025 | T41 | LR-T000-T090.md:58 | C_T041.gadget_const, C_T041.gadget_compl, C_T041.gadget_impl, C_T041.gadget_and, C_T041.gadget_or | T41 Gadgets §6: Konstanten, Komplement, Implikation, AND, OR | LEAN_OK | — |
| N026 | T41 | LR-T000-T090.md:70 | C_T041.EQ4_even, C_T041.EQ4_violates_GP, C_T041.cube_unsat, C_T041.cube_degrees, C_T041.cube_matchings, C_T041.fusion_support | T41 §14b: EQ₄ verletzt Grassmann–Plücker; Würfel #SAT = 0, 9 Matchings | LEAN_OK_TEIL | — |
| N027 | T41 | LR-T000-T090.md:72 | C_T041.equality_rule | T41 §14d Gleichheitsregel: E(a,b,c)∧E(a,b,d) ⇔ E(a,b,c)∧(c=d); Zählwert erhalten | LEAN_OK | — |
| N028 | T41 | LR-T000-T090.md:73 | C_T041.prop_three_solutions, C_T041.prop_x0_forced_zero, C_T041.prop_no_pair_shares_two, C_T041.prop_no_unit_and_read3 | T41 Propagation: lokale Regeln SOUND aber INCOMPLETE (x_0 = 0 Gegenbeispiel) | LEAN_OK_TEIL | — |
| N029 | T42 | LR-T000-T090.md:74 | C_T042b.thmI_23, C_T042b.thmI_25, C_T042b.thmI_35, C_T042b.thmI_235, C_T042.trivial_idem | T42 Thm I: SEP ⇔ ∃x ∈ E^n: Σx_i w_i ≡ t (mod M); JOINT ⇔ x ∈ {0,1}^n | LEAN_OK_TEIL | — |
| N030 | T42 | LR-T000-T090.md:75 | C_T042.counterexample, C_T042.idempotents_mod6, C_T042.witness | T42 Gegenbeispiel: w=(1,4), t=2, {2,3}, M=6 > 5: SEP gilt, JOINT/EXACT nicht | LEAN_OK | — |
| N031 | T45 | LR-T000-T090.md:76 | C_T045.P4_witness | T45 §3 (e) Kontrolle: 2-SAT auf 3 Variablen enthält P4-Minor | LEAN_OK_TEIL | — |
| N032 | T46 | LR-T000-T090.md:78 | C_T046.P4_witness_NAND3 | T46 §6 Tabelle: XOR (n=4) kein P4; 2-SAT, Horn, dual Horn P4; … | LEAN_OK_TEIL | — |
| N033 | T52 | LR-T000-T090.md:80 | C_T052.partitionable, C_T052.tight, C_T052.cube_hits_8_of_9 | T52 §9 Gegenbsp.: (H) nicht durch Rangbedingung ersetzbar: Spalten (0,1),(1,0),(1,1),(1,2) über F3 | LEAN_OK | — |
| N034 | T53 | LR-T000-T090.md:82 | C_T053.example_sum, C_T053.weights_are_signs, C_T053.two_extensions_nonzero, C_T053.neven_minus_nodd | T53 §2(ii): Φ(R)(x) = N_even − N_odd (mod 3), nicht ±#fib | LEAN_OK | — |
| N035 | T54 | LR-T000-T090.md:83 | C_T054.sum_z_sq, C_T054.F_formal, C_T054.F_formal_degree, C_T054.F_reduced, C_T054.t0_fibre | T54 Cor 2.3: Umkehrung FALSCH (Gegenbsp. Q = x³z…) | LEAN_OK | — |
| N036 | T64 | LR-T000-T090.md:84 | C_T064.avg_bound_one_bit, C_T064.fibre_needs_two_bits, C_T064.no_injective_one_bit, C_T064.injective_two_bits | T64 T38 O4: Attainability WIDERLEGT (4 Klassen, Fasern {1,2,3},{4}: 1 Bit vs. 2) | LEAN_OK | — |
| N037 | T64 | LR-T000-T090.md:85 | C_T064.dependent, C_T064.e_not_in_span | T64 SYN-cc1f…: {e}∪r_S abhängig ⇔ e ∈ span(r_S): Gegenbeispiel | LEAN_OK | — |
| N038 | T65 | LR-T000-T090.md:92 | C_T065.B27_elim, C_T065.B27_sym_ab, C_T065.B27_not_sym_ad, C_T065.B27_not_sym_bd | T65 B 27: Klausel-Tensor-Symmetrie bleibt bei Elimination: falsch | LEAN_OK | — |
| N039 | T65 | LR-T000-T090.md:93 | C_T065.M_is_cut_matrix, C_T065.B35_cut_rank_four, C_T065.B35_no_clause_set_forces | T65 B 35: F = Π(x_i∨y_i): Cut-Rang ≠ minimale Klauselmenge | LEAN_OK | — |
| N040 | T65 | LR-T000-T090.md:94 | C_T065.B37_two_rows, C_T065.B35_cut_rank_four | T65 B 37: „every cut“ falsch, „some cut“ trivial (Rang 4) | LEAN_OK | — |
| N041 | T66 | LR-T000-T090.md:96 | C_T066.z_formula | T66 §6 Bsp.: z_T = z_0 + T y_0 + C(T,2)ab (16 Zustände, T < 40) | LEAN_OK | — |
| N042 | T66 | LR-T000-T090.md:97 | C_T066.nilpotency_index, C_T066.values | T66 §6: Binärzähler: Nilpotenzindex Top-Bit 2^{m−1}+1 (m=2..5: 3,5,9,17) | LEAN_OK | — |
| N043 | T67 | LR-T000-T090.md:98 | C_T067.orbit_in_span, C_T067.x_one_independent | T67 §4 Q1: Zähler x+1 über ℤ/2^w, g = x: freier Modul Rang 2 | LEAN_OK_TEIL | — |
| N044 | T69 | LR-T000-T090.md:102 | C_T069.prop6_pieces, C_T069.prop6_dyadic | T69 Prop 6: F(x) = x+1 mod 2^n stückweise affin mit n+1 Stücken; F^{2^t} | LEAN_OK_TEIL | — |
| N045 | T70 | LR-T000-T090.md:103 | C_T070.residual_conservation | T70 Thm 2: Residuum-Erhaltung b′ + x′y′ = b + xy | LEAN_OK | — |
| N046 | T73 | LR-T000-T090.md:105 | C_T073.refutation, C_T073.repair_example | T73 Zeile 20 (Rundung): „d′ = 2^{⌈(n−k)/h⌉} ≤ d_max mit d′^h = N/b exakt“ WIDERLEGT | LEAN_OK | — |
| N047 | T75 | LR-T000-T090.md:106 | C_T075.closed_form, C_T075.tree_size, C_T075.bits_h12_x3, C_T075.at_least_2h_bits | T75 Test F: μ(x,y) = 2xy auf DAG mit h Knoten: Wert > 2^h Bit (10588 Bit bei h=12) | LEAN_OK | Annahme: Startwert x = 3 aus der Bitzahl 10588 rekonstruiert (Bericht nennt ihn nicht) |
| N048 | T76 | LR-T000-T090.md:107 | C_T076b.hadamard_k1_rank, C_T076b.hadamard_k2_rank | T76 §2d: Hadamard-Quadrierung von 1·1ᵀ+uvᵀ hat Rang 2^k+1 | LEAN_OK_TEIL | — |
| N049 | T76 | LR-T000-T090.md:108 | C_T076.W_values, C_T076.W_formula | T76 §5A: W(1,2,3,4,8,16) = 1,4,10,16,64,256 | LEAN_OK | — |
| N050 | T76 | LR-T000-T090.md:109 | C_T076.Lb_closed | T76 §5B: L_b(2^k) = 2N²−N (N = 2,3,4; N=3 gibt 18) | LEAN_OK | — |
| N051 | T76 | LR-T000-T090.md:110 | C_T076.both_invertible, C_T076.kernels, C_T076.no_common_eigenvector, C_T076.generates_S3 | T76 §5C: Gegenbeispiel „niedriger Rang ⇒ simultan triangularisierbar“ | LEAN_OK | — |
| N052 | T76 | LR-T000-T090.md:112 | C_T076.Nk_d5_k2, C_T076.Nk_refuted, C_T076.choose_le | T76 §11b Satz N_k: N_k ≤ B^k WIDERLEGT (d=5,k=2) | LEAN_OK | — |
| N053 | T77 | LR-T000-T090.md:114 | C_T077.N_to_B, C_T077.N_to_Zm, C_T077.no_hom_B_to_N, C_T077.no_hom_F2_to_B, C_T077.two_paths | T77 §8: Semiring-Homs N→B, N→F2, N→Z_m; keine B→N, F2→B | LEAN_OK | — |
| N054 | T77 | LR-T000-T090.md:115 | C_T077.cycle_pairwise_consistent, C_T077.cycle_values_occur, C_T077.cycle_global_unsat | T77 §9: azyklisch: paarweise ⇒ global konsistent; Zyklus-Gegenbeispiel | LEAN_OK_TEIL | — |
| N055 | T98 | LR-T091-T180.md:21 | C_T98.constants, C_T98.and_gadget, C_T98.not_gadget | T98 Addendum §1 Z.24–29: Exact-One-Gadgets: Konstanten (1,0,0,0); AND 13/9, NOT 6/4, OR 13/9, XOR 23/17, Voll… | LEAN_OK_TEIL | — |
| N056 | T99 | LR-T091-T180.md:22 | C_T99.gadget_factor | T99 §1 Z.6: Gadgetfaktor Σ w(c_w) = 1 − c_u c_v auf 4 Eingaben | LEAN_OK | — |
| N057 | T99 | LR-T091-T180.md:23 | C_T99.full_n2 | T99 §1 Z.6–8: n=2 volle Enumeration = faktorisierte Summe; Monome 7 (n=2), 34 (n=3) = Σ C(n,k)²k!; Maximalgra… | LEAN_OK_TEIL | — |
| N058 | T99 | LR-T091-T180.md:24 | C_T99.lemma6 | T99 §1 Lemma 6 Z.9: G_2: 258 Boolesche Lösungen = eigentliche 3-Färbungen, y eindeutig | LEAN_OK | — |
| N059 | T100 | LR-T091-T180.md:25 | C_T100.p1_n2 | T100 P1 Z.5: per_n(X) = 2^(n²) f̂_n(X,½·1), f_n=[Y Permutationsmatrix, Y≤X] (n=2,3) | LEAN_OK_TEIL | — |
| N060 | T100 | LR-T091-T180.md:26 | C_T99.monomials | T100 P4 Z.8: Z_{G_n} = partielle Permanente, 7/34 Monome = Turmzahlen; Gewichte −1,0,1 verhindern Parsimonie | LEAN_OK_TEIL | — |
| N061 | T100 | LR-T091-T180.md:27 | C_T100.p5_values, C_T100.p5_poly | T100 P5 Z.9: Über F₃: UBIT_2(x) = −x(x−1) = 1−(x−2)², χ = (x−2)² | LEAN_OK | — |
| N062 | T101 | LR-T091-T180.md:31 | C_T101.c1_instance | T101 (Z6) C1 Z.3: Thm 1 über Z₆ = über F₃; K4-Instanz Boolesch-UNSAT, mod 2 affin lösbar, mod 3 nicht | LEAN_OK_TEIL | — |
| N063 | T101 | LR-T091-T180.md:32 | C_T101.c3_mod2, C_T101.c3_mod3, C_T101.c3_mod6 | T101 (Z6) C3 Z.5: BBR-Grad symmetrisch: mod2 1..5; mod3 2,2,6,7,8; mod6 5,8,27,36,53 | LEAN_OK | — |
| N064 | T103 | LR-T091-T180.md:33 | C_T103.qb_indicator, C_T103.qb_cube | T103 A.1 Z.7: Q_B = ∏(z_i−2)² Indikator „alle z_i Boolesch“ auf F₃^k, auf dem Würfel ≡ 1 | LEAN_OK | — |
| N065 | T103 | LR-T091-T180.md:34 | C_T103.p5, C_T103.ubit_is_indicator | T103 C (P5) Z.15: UBIT_2 = 2x(x−1) = 1−(x−2)²; UBIT_0+UBIT_1 = (x−2)² | LEAN_OK | — |
| N066 | T104 | LR-T091-T180.md:35 | C_T104.n4_all, C_T104.n5_f3 | T104 (c) Z.11: Thm 1 über Z₆: n=4 (16), n=5 (1024), 400 Zufall n=6: Boolesch = F₃ = Z₆; mod 2 allein auf 549 … | LEAN_OK_TEIL | — |
| N067 | T105 | LR-T091-T180.md:36 | C_T105.v1_n3, C_T105.v1_n4, C_T105.v1_n5 | T105 V1 Z.3: n=3,4,5: 0 blinde Mengen; n=6: 1350 blind, 900 minimal | LEAN_OK_TEIL | — |
| N068 | T105 | LR-T091-T180.md:37 | C_T105.v2_bool_unsat, C_T105.v2_f3, C_T105.v2_z6 | T105 V2 Z.4: 5-Klausel-System Boolesch-UNSAT, F₃-Lösung (0,0,2,2,2,1), Z₆-Lösung (3,3,5,5,5,1) | LEAN_OK | — |
| N069 | T105 | LR-T091-T180.md:38 | C_T105.v4 | T105 V4 Z.6: x²=x mod 6 ⇔ x ∈ {0,1,3,4} | LEAN_OK | — |
| N070 | T106 | LR-T091-T180.md:39 | C_T106.r1_n2, C_T106.r1_n3 | T106 R1 Z.3: D_V eingeschränkt = I_n(b) = [supp(b) unabhängig im Turmgraph], n=2,3 alle b | LEAN_OK | — |
| N071 | T107 | LR-T091-T180.md:40 | C_T107.int_solution, C_T107.sol_every_m, C_T107.bool_unsat, C_T107.identity_even, C_T107.identity_odd | T107 L3 Z.7: k≥4: Dreieck+K_{l,r}, B(k,m) ≤ k+2 für jedes m; k=4: z=(1,1,1,4,−2,−2) | LEAN_OK_TEIL | — |
| N072 | T108 | LR-T091-T180.md:43 | C_T108.sol_mod2, C_T108.sol_mod6, C_T108.cert | T108 D4 Z.10: zusätzliche 10 = zwei disjunkte Dreiecke; lösbar mod 2,6, nicht mod 4,8,12; blind für ungerade … | LEAN_OK_TEIL | — |
| N073 | T109 | LR-T091-T180.md:47 | C_T109.m2_gcd_eq_d2 | T109 M2 Z.5: gcd-Bedingungen = Kriterium D2 für m=2..40 | LEAN_OK | — |
| N074 | T109 | LR-T091-T180.md:48 | C_T109.m3_counts | T109 M3 Z.6–7: Zählformeln n!/abs(Aut): 6+90+15+60=171; 7+420+315+140=882; 5153 | LEAN_OK_TEIL | — |
| N075 | T110 | LR-T091-T180.md:50 | C_T110.s4_table | T110 S4 Z.5: Zählformeln k=4..10, m=6: (60,1),(882,4),(2520,1),(32895,8),(188580,6),(1615185,10),(12227787,14) | LEAN_OK | — |
| N076 | T110 | LR-T091-T180.md:51 | C_T110b.p2_n4, C_T110b.p2_n5 | T110 P2 Z.14: n=4: nur K_{1,3}; n=5: K_{1,4}, K3+K2, C5, Bull | LEAN_OK | — |
| N077 | T110 | LR-T091-T180.md:52 | C_T110.p4_totals | T110 P4 Z.16: unfiltrierte Summen k=4..10: 171, 882, 5153, 32895, 224185, 1660406, 13183479 | LEAN_OK | — |
| N078 | T111 | LR-T091-T180.md:53 | C_T111.v1_bool, C_T111.v1_mod2, C_T111.v1_mod4 | T111 V1 Z.3: 0 Boolesche Lösungen von 256; 16 Lösungen mod 2; 0 mod 4 (von 65536) | LEAN_OK | — |
| N079 | T111 | LR-T091-T180.md:54 | C_T111.v2_coeffs, C_T111.v2_cert, C_T111.v1_mod4 | T111 V2 Z.4: Zertifikat 2E1+E2+3E3+3E4+E5: Koeffizienten (4,4,4,8,8,4,4,4), RHS 10, 0=2 mod 4 | LEAN_OK | — |
| N080 | T111 | LR-T091-T180.md:55 | C_T111.v3_minimal | T111 V3 Z.5: minimal: jede Klausellöschung Boolesch erfüllbar | LEAN_OK | — |
| N081 | T111 | LR-T091-T180.md:56 | C_T111.v4_spectrum, C_T111.v4_range | T111 V4 Z.6: konsistent mod m ⇔ 4∤m (m=2..40) | LEAN_OK | — |
| N082 | T113 | LR-T091-T180.md:64 | C_T113.single_q, C_T113.single_n_small, C_T113.n_big, C_T113.spectra | T113 Rechenprobe Z.18–20: r=2,3,4,5: q=3,7,10,21; n=3,35,210,20349; r=6,12 nur gcd(m,r) teilt q | LEAN_OK_TEIL | — |
| N083 | T114 | LR-T091-T180.md:65 | C_T114.table | T114 Kompression Z.3, 8–9: n=q(b−1), k=r(b−1): r=4:20, 5:84, 6:155, 8:144, 9:342 | LEAN_OK_TEIL | — |
| N084 | T115 | LR-T091-T180.md:66 | C_T115.table | T115 Tabelle Z.10: (k,q): p=2: (4,5),(6,8),(10,13),(18,24); p=3: (6,6),(12,14); p=5: (10,9) | LEAN_OK | — |
| N085 | T115 | LR-T091-T180.md:68 | C_T115.optB, C_T115.row477 | T115 B Z.13–17: q=(s+1)(r−1)+1; (4,2): q10 n20 k8; (8,4): q36 n144 k32; (9,3): q33 n99 k27; (12,2): q34 n68 k… | LEAN_OK_TEIL | — |
| N086 | T122 | LR-T091-T180.md:74 | C_T122.rectangle | T122 Transkript-Lemma Z.6–9: Produktmenge in der Gleichheitsrelation überdeckt ≤1 Diagonalpunkt (B=3); Σ_α 2^… | LEAN_OK_TEIL | — |
| N087 | T122 | LR-T091-T180.md:75 | C_T122b.syndrome_lemma, C_T122.collision | T122 Syndrom-Lemma Z.17–20: wt(d)≤r: d=0 ⇔ s_0..s_{r−1}=0 (Vandermonde); 96748 Vektoren; Kollision {0,1,2,3} … | LEAN_OK | keine; Verbesserung „s_0 und ungerade s_j genügen“ nicht Teil der Zeile |
| N088 | T130 | LR-T091-T180.md:79 | formal/temporal/TEOSC.lean.G_eq_nor, formal/temporal/TEOSC.lean.G_anf, formal/temporal/TEOSC.lean.not_via_G, formal/temporal/TEOSC.lean.or_via_G, formal/tempor… | T130 1–5 Z.11: G=E(a,b,1)=NOR; ANF; NOT/OR/AND/XOR via G; Gadget eindeutig | BEREITS_FORMAL | — |
| N089 | T133 | LR-T091-T180.md:81 | C_T133.krylov_Q | T133 Feldabhängigkeit Z.12: Krylov-Rang über ℚ ≠ über F₂ (M=[[0,1,0],[1,1,1],[1,0,0]], b=e0: 3 vs 2) | LEAN_OK | — |
| N090 | T134 | LR-T091-T180.md:83 | formal/cutrank/CutRank.lean.lower_bound_not_slowdown | T134 L11 CRGDL-4 Z.29: untere Schranke erzwingt keine Verlangsamung | BEREITS_FORMAL | — |
| N091 | T135 | LR-T091-T180.md:84 | formal/cutrank/CutRank.lean.Aor'_is_or, formal/cutrank/CutRank.lean.Aor'_rank, formal/cutrank/CutRank.lean.Aor_rank_le, formal/cutrank/CutRank.lean.or_aggregat… | T135 OR-Gegenbeispiel Z.9: OR-Aggregation kann F₂-Rang erhöhen (Aor → Aor') | BEREITS_FORMAL | — |
| N092 | T135 | LR-T091-T180.md:85 | C_T135.census_4x3 | T135 OR-Merge-Zensus Z.12: 4×3: Δ{0:17196,−1:7056,−2:108,+1:216}; 4×4: …; jedes +1 überlappend; Δ≤1 | LEAN_OK_TEIL | 4×4-Zensus offen (nur Skript); kein allgemeiner Beweis der Zählwerte im Bericht |
| N093 | T138 | LR-T091-T180.md:90 | C_T138.constants, C_T138.complement, C_T138.clause_gadget | T138 §2 Gadget Z.13–14: Klausel-/Komplement-/Konstantengadgets äquierfüllbar; N=2n+6m+4, M=n+4m+3 | LEAN_OK_TEIL | — |
| N094 | T141 | LR-T091-T180.md:94 | C_T141.projection | T141 §1 Z.14–18: ∃a∀i q_i=0 ⇔ (∀u_i=0)∨(∀v_i=0) ⇔ ∀i,j u_iv_j=0; Identität in F₂[a,y] | LEAN_OK | — |
| N095 | T141 | LR-T091-T180.md:95 | C_T141.eq_indicator | T141 §2 Z.26–31: F=∏(1+x_i+y_i)=[x=y]; OBDD-Breite 2ⁿ; 3ⁿ Monome; 3n−1 Gatter | LEAN_OK_TEIL | — |
| N096 | T145 | LR-T091-T180.md:98 | C_T145.h_indicator, C_T145.basis_indep, C_T145.idempotent, C_T145.xaxb | T145 §1 Z.13–15: h_U=∏(1+u) basisunabhängig, h_U²=h_U; x_ax_b = h_⟨1+x_a,1+x_b⟩; 21 Klauseln ⇒ 18 Unterräume | LEAN_OK_TEIL | — |
| N097 | T150 | LR-T091-T180.md:106 | C_T150.lemma_S | T150 Lemma S Z.44: A(neu) ⊆ A(R1) ∪ A(R2); 441 Zufallsresolventen | LEAN_OK | keine (Affinität der Funktionen wird nicht benötigt) |
| N098 | T151 | LR-T091-T180.md:109 | C_T151.clause_sum, C_T151.bool_iff, C_T151.clause_local, C_T151.f3_equiv | T151 F₃-Äquivalenz Z.10–11: s≡1 (mod 3) nur für s=1 ⇒ Ax≡1 (mod 3) ∧ x²=x ⇔ positive 1-in-3-SAT | LEAN_OK | — |
| N099 | T151 | LR-T091-T180.md:111 | C_T151.uw4_unsat | T151 §10 Z.36–38: UW_t(p,k) unerfüllbar: Σ_P−Σ_N=…=t, Block ⇒ x_u=1; t=4: 3S=2+2x_w | LEAN_OK_TEIL | — |
| N100 | T159 | LR-T091-T180.md:117 | C_T159.k1, C_T159.k4 | T159 ANF-Tabelle Z.140–147: exakte F₂-ANF der Zentralzelle nach k Schritten (Grad, #Monome) | LEAN_OK_TEIL | k=7, 10: reine Rechenwerte, kein Beweis im Bericht; 2^15/2^21-Tafel nicht im Kernel versucht |
| N101 | T160 | LR-T091-T180.md:118 | C_T151.f3_equiv | T160 §0 Z.26: Ax≡1 (mod 3) ∧ x²=x ⇔ positive 1-in-3 | LEAN_OK | — |
| N102 | T162 | LR-T091-T180.md:121 | C_T162.xor_cc, C_T162.rfc_rows | T162 Prop 162.3: XOR(c,c) via xor_via_G: z = NOR(¬c,c); RFC mit 3 Zeilen | LEAN_OK_TEIL | — |
| N103 | T167 | LR-T091-T180.md:122 | C_T167.lucas, C_T167.hockey, C_T167.S_B, C_T167.B_top, C_T167.B_mul, C_T167.counter | T167 §1 Basis: B_j ≡ binom(t,j) mod 2; Hockey-Stick; S B_j = B_{j+1}; B_{2^m}=0; B_iB_j=B_{i OR j}; Zähler | LEAN_OK | Papierbeweis (Blockmatrix N_i(b)) vorhanden, aber TT-Formalismus (S, M_i(b), Rang) nicht formalisiert — offen |
| N104 | T173 | LR-T091-T180.md:125 | C_T103.p5, C_T151.clause_local, C_T151.f3_equiv | T173 §1 Filter Z.15: (z−2)²=1,1,0; Boolesche Lösungen von x+y+w≡1 = Exact-One; Q_G Indikator | LEAN_OK | — |
| N105 | T174 | LR-T091-T180.md:126 | C_T174.selector | T174 Selektor Z.16–17: W=χ(a)χ(b)(1−(c−ab)²) auf F₃³ mit LP-Gadget; 27/27 | LEAN_OK | — |
| N106 | T174 | LR-T091-T180.md:127 | C_T174.elimination, C_T174.elimination_sum | T174 Elimination Z.18: 1−(c−ab)² = δ(c,ab) ⇒ Σ_c δ(c,ab)F(c) = F(ab) | LEAN_OK | — |
| N107 | T174 | LR-T091-T180.md:129 | C_T174.merge | T174 Zwei-Gatter-Merge Z.21: ab − a²b + a²b² = ab unter a²=a, b²=b | LEAN_OK_TEIL | — |
| N108 | T174 | LR-T091-T180.md:130 | C_T174b.lemma_174_1 | T174 Lemma 174.1: Teilkontraktion Σ_{c_T}∏δ = 1 | LEAN_OK | Wertebereich endlich und nichtleer (im Bericht F_3) |
| N109 | T175 | LR-T091-T180.md:131 | C_T175.local_identity, C_T175.telescope | T175 §0 Z.6–14: F_g−F_{g−1}=(c_g−h_g)L_g; o(c)−D_U(x)=Σ(c_g−h_g)L_g | LEAN_OK_TEIL | — |
| N110 | T176 | LR-T091-T180.md:132 | C_T176.indicator, C_T176.prod_indicator, C_T176.aggregation | T176 §1: 1−E² Indikator von E=0; ∏(1−E_g²)=1 ⇔ ∀g E_g=0; ∏B_j = AND, B_j = OR | LEAN_OK_TEIL | — |
| N111 | T178 | LR-T091-T180.md:133 | C_T178.v_exact | T178 §1 V exakt Z.17–20: V über F₃ exakt, Werte in {0,1}, 16 Fälle | LEAN_OK | — |
| N112 | T178 | LR-T091-T180.md:134 | C_T178b.binary_search | T178 §1 Binärsuche Z.23: B monoton ⇒ Binärsuche O(n³); 946 Zufallsinstanzen | LEAN_OK | H = 2^{O(n³)} aus dem Bericht nicht formalisiert (nur dadurch O(log H)=O(n³)); Monotonie als Voraussetzung (laut Bericht Folge der bestandenen Prüfun… |
| N113 | T179 | LR-T091-T180.md:136 | C_T179.delta_ind, C_T179.eq_one_iff, C_T179.idempotent, C_T179.orthogonal, C_T179.nonbool_zero, C_T179.complete | T179 Add. Δ_b Z.66–69: Δ_b vollständig, orthogonal, idempotent; Δ_b=1 ⇔ z=b; nicht-Boolesch alle 0 | LEAN_OK | — |
| N114 | T180 | LR-T091-T180.md:137 | C_T180.exists_projection, C_T180.disjoint_iff_transversal, C_T180.J_selector, C_T180.safety_identity | T180 §1 Z.16–23: Projektion korrekt; Sicherheitskriterium ⇔ Transversale ⇔ F₃-Identität (3^8 × 8 = 52488) | LEAN_OK | — |
| N115 | T184 | LR-T181-T272.md:10 | C_T184.C5_card, C_T184.C5_Q, C_T184.K222_card, C_T184.K222_Q, C_T184.K333_card, C_T184.K333_Q, C_T184.strip8_card, C_T184.strip8_Q, C_T184.K4_none, C_T184.W5_n… | 2 T184 Q-Tabelle: Q-Werte C5, K33, Petersen, zwei-K4−e, K222, K333, Streifen; K4/W5/C4[K2]/Grötzsch keine | LEAN_OK_TEIL | K₃,₃/Petersen: Q-Werte nur Skriptwerte, kein Beweis im Bericht (kein Ressourcen-Ersatzbeweis möglich); zwei-K4−e im Bericht nicht definiert; Streifen… |
| N116 | T185 | LR-T181-T272.md:11 | C_T185.det_M, C_T185.det_M_F3, C_T185.det_M_F2, C_T185.collapse_F2, C_T185.image_Z, C_T185.not_unimodular | 3 T185 H0: 5N=2N+3N; det −2, invertierbar über Q/F₃, nicht F₂ | LEAN_OK | — |
| N117 | T185 | LR-T181-T272.md:12 | C_T185.det_A3_Q, C_T185.A3_F2_image, C_T185.A3_F3_image, C_T185.A6_F2_image, C_T185.A6_F3_image, C_T185.eigen, C_T185.QP, C_T185.ker_A6 | 4 T185 H2: A₆=A₃⊗J₂; Ränge; Spektrum; ker A₆ | LEAN_OK | — |
| N118 | T186 | LR-T181-T272.md:14 | C_T186.det_T, C_T186.T_F2_image, C_T186.T_F3_image, C_T186.TA, C_T186.points, C_T186.quadric | 6 T186 §1 LUV: T, det 6, nur über Q invertierbar | LEAN_OK | — |
| N119 | T186 | LR-T181-T272.md:15 | C_T186.J_sq, C_T186.A_pow, C_T186.bpow_ge_two, C_T186.walks, C_T186.A_cube_F3 | 7 T186 §1 F₃: J²=0, A^t=(−1)^t(I−tJ) (t≤12), A^{⊙t}=J (t≥2) | LEAN_OK | — |
| N120 | T186 | LR-T181-T272.md:16 | C_T186.comp_law, C_T186.nonabelian, C_T186.all_bij_affine, C_T186.aff_injective_params | 8 T186 §1 S₃ vs Z₆: AGL(1,3)≅S₃ nichtabelsch, 36 Paare | LEAN_OK | — |
| N121 | T186 | LR-T181-T272.md:17 | C_T186.iterate_succ, C_T186.obs_independent, C_T186.card_obs, C_T186.unipotent | 9 T186 §2 Zähler: F(z)=z+1 mod 3^b, d_h=3^b (b≤4), unipotent | LEAN_OK | — |
| N122 | T187 | LR-T181-T272.md:18 | C_T187.diamond_colourable, C_T187.diamond_rel_I, C_T187.diamond_rel_I_full, C_T187.diamond_ctx_unsat, C_T187.isolated_ctx_sat | 10 T187 §2 (S): Substitution keine Kongruenz, Gegenbeispiel Diamant | LEAN_OK | — |
| N123 | T189 | LR-T181-T272.md:19 | C_T189.K1_tab, C_T189.E3_tab, C_T189.K2_tab, C_T189.K3_tab, C_T189.K3K1_tab, C_T189.K3K2_tab, C_T189.K3K3_tab, C_T189.P3_tab | 11 T189 §1: Q(G)≤(3/4)^m, Gleichheitsfall; Tabelle | LEAN_OK_TEIL | Allgemeiner Teil im Bericht „PROVED from M5 + M6“ (T184), d. h. stützt sich auf externe Lemmata und den nicht formalisierten Mal'tsev-Abschluss Q |
| N124 | T191 | LR-T181-T272.md:20 | C_T191.ext_iff_not_surj, C_T191.d1, C_T191.d2, C_T191.d3, C_T191.d4, C_T191.d5 | 12 T191 9: Fill-in-Freiheit widerlegt (Grad d) | LEAN_OK | — |
| N125 | T199 | LR-T181-T272.md:22 | C_T199.fano_parity_card, C_T199.fano_viol1, C_T199.fano_viol7, C_T199.fano_minE | 14 T199 §1 Fano: 7× 1 verletzt, 1× 7; min E | LEAN_OK | Energie E = Σ(Σx−1)² angenommen (im Bericht nicht ausgeschrieben) |
| N126 | T199 | LR-T181-T272.md:23 | C_T199.xi_solves, C_T199.no_boolean, C_T199.rows_at_xi, C_T199.no_linear_certificate | 15 T199 §1 Gegenbeispiel: (−1,0,0,0,1,1), keine Boolesche Lösung, kein lin. Zertifikat | LEAN_OK | — |
| N127 | T199 | LR-T181-T272.md:24 | C_T199.exact_one_mod3, C_T199.bool_iff_pm1, C_T199.shift_row | 16 T199 §1 Exact-One: Ax≡1 mod 3 auf {0,1}^N; z=x+1 ∈{±1} | LEAN_OK | — |
| N128 | T200 | LR-T181-T272.md:25 | C_T200.S2, C_T200.S3, C_T200.admissible_formula, C_T200.k_formula, C_T200.k3_meaning | 17 T200 §2: 3^k−3!·S(k,3)=3·2^k−3 | LEAN_OK | — |
| N129 | T201 | LR-T181-T272.md:26 | C_T201.six_colourings, C_T201.u_eq_v, C_T201.identification, C_T201.adjacent_unsat | 18 T201 Diamant: c(u)=c(v) in allen 6 Färbungen | LEAN_OK | — |
| N130 | T201 | LR-T181-T272.md:27 | C_T201.triangle_not_linear, C_T201.identification_not_linear | 19 T201 §2: Diamant-Identifikation nichtlinear | LEAN_OK | — |
| N131 | T206 | LR-T181-T272.md:28 | C_T206.reading_R, C_T206.whole_range_exponent | 20 T206 §2(b): Rest/Variablen 0.8/2.2/3.3/3.8 %; Restwachstum ×7, ×3.7, ×2.8; Variablen ×2.7, ×2.5, ×2.4; „re… | LEAN_FALSE | Bezugsgröße des Rests im Bericht nicht definiert (Tabelle gibt Spannen); Lesart R (Mitte, T=64: 2 364 aus Reduktionskette) ist die einzige, die alle … |
| N132 | T207 | LR-T181-T272.md:29 | C_T207.absorbing_iter, C_T207.obs_triangular, C_T207.obs_rank | 21 T207 Lemma 207.1: Q absorbierend ⇒ r_Q ≥ H_max | LEAN_OK | — |
| N133 | T210 | LR-T181-T272.md:31 | C_T210.sum_lines, C_T210.occurrences, C_T210.fano_no_F3_solution, C_T210.arc_consistent | 23 T210 Tab 4: Fano 3Σx=7 ⇒ 0≡1 mod 3; Arc-Konsistenz Fixpunkt | LEAN_OK | — |
| N134 | T211 | LR-T181-T272.md:32 | C_T211.per_point_triangle, C_T211.tree_ie_not_exact | 24 T211 §5 Unvollständigkeit: drei paarweise überlappende, gemeinsam punktfreie Mengen | LEAN_OK | Naiman–Wynn EXTERN |
| N135 | T211 | LR-T181-T272.md:34 | C_T211.card_A, C_T211.forces_aef, C_T211.E_aef_covers | 26 T211 Korrektur: Eigentümerinstanz \\|A\\|=2, \\|E_aef\\|=2 | LEAN_OK | — |
| N136 | T212 | LR-T181-T272.md:35 | C_T212.card_A, C_T212.card_E, C_T212.cap_point, C_T212.witness_Q, C_T212.witness_F2 | 27 T212 §1 Fano: \\|A\\|=8, \\|E_i\\|=2, Schnitt 1111111, Zeugen | LEAN_OK | — |
| N137 | T213 | LR-T181-T272.md:36 | C_T213.p_in_A, C_T213.p_delta, C_T213.rank7, C_T213.order1_fails, C_T213.order2_witness, C_T213.order1_F2, C_T213.blind_A_card, C_T213.blind_order1 | 28 T213 Fano/GF(3)-blind: k_min^ℚ=2 (Rang 7/8, 8/8); GF(3)-blind k=1 | LEAN_OK | — |
| N138 | T214 | LR-T181-T272.md:38 | C_T214.comparisons, C_T214.order2_growth | 30 T214 Zahlen: K₄/K₅/K₆ Schranken | LEAN_OK_TEIL | Ordnungszahlen nur aus Skript-Enumeration, kein Beweis im Bericht |
| N139 | T215 | LR-T181-T272.md:39 | C_T215.floor_diamond | 31 T215 K₄-Diamant: Boden-Schranke C ≤ 0 | LEAN_OK | Kodierung (x,y) ↔ z kanonisch; L, R aus checks/T215 |
| N140 | T215 | LR-T181-T272.md:40 | C_T215.factorised_law, C_T215.inner_zero | 32 T215 Beispiel: ⟨L^{⊗m},R⊗L^{⊗(m−1)}⟩=0; Lösungen 3^m, 4·3^{m−1} | LEAN_OK | Kodierung (x,y) ↔ z kanonisch; L, R aus checks/T215 |
| N141 | T217 | LR-T181-T272.md:41 | C_T217.vertex_states, C_T217.profile_counts, C_T217.no_zero | 33 T217 K_n: \\|A\\|=4^n; Profile C(n+3,3); kein Profil mit E… | LEAN_OK_TEIL | allgemeine Gewichtsformel ohne vollständigen Beweis im Bericht |
| N142 | T223 | LR-T181-T272.md:42 | C_T223.spectrum, C_T223.rank_zero | 34 T223 Tab Fano: Fano S={1,7} rank 0; Vergleichsinstanz S={7} rank 3 | LEAN_OK_TEIL | Vergleichsinstanz im Bericht nicht angegeben |
| N143 | T223 | LR-T181-T272.md:43 | C_T223.matrix_unit | 35 T223 Tab: D_aX_{a⊕b}D_b=\\|a⟩⟨b\\|; 340 Matrixeinheiten | LEAN_OK | — |
| N144 | T227 | LR-T181-T272.md:45 | C_T227.wt_le, C_T227.mod_q, C_T227.crt, C_T227.crt_exact | 37 T227 §2 Z.1: ℚ, F₅, F₇ allein genügen | LEAN_OK_TEIL | Kontrollfall nur im Skript definiert |
| N145 | T230 | LR-T181-T272.md:49 | C_T230.six_states, C_T230.states_desc, C_T230.det_JI, C_T230.lattice_iff, C_T230.F2_hull, C_T230.F2_hull_card, C_T230.odd_hull | 41 T230 §1 Z.7: Mod-4: 6 Zustände, det(J−I)=4, F₂-Hülle 16, ungerade p 32 | LEAN_OK_TEIL | Extensionszahl hängt an Skriptinstanz |
| N146 | T230 | LR-T181-T272.md:50 | C_T230.chain | 42 T230 §1 Z.8: 8ℤ⊊4ℤ⊊2ℤ⊊ℤ | LEAN_OK | — |
| N147 | T232 | LR-T181-T272.md:51 | C_T232.selector, C_T232.select_sum | 43 T232 §1 Z.1: δ_h(c)=1−(c−h)² exakter Selektor | LEAN_OK | — |
| N148 | T234 | LR-T181-T272.md:52 | C_T234.sgn_eq, C_T234.alt_sum_zero, C_T234.leak | 44 T234 §1 Z.3: Leck-Lemma | LEAN_OK | — |
| N149 | T234 | LR-T181-T272.md:53 | C_T234.diff, C_T234.Hp_zero, C_T234.Hm_zero, C_T234.derivs_agree | 45 T234 §2 Z.4: H_± , H_+−H_−=(1−z)^m, Ableitungen | LEAN_OK | — |
| N150 | T236 | LR-T181-T272.md:54 | C_T236.maps2, C_T236.affine_params, C_T236.affine_injective, C_T236.start_cases | 46 T236 §1 Z.1: 256 / 4096 / 33 792 | LEAN_OK | — |
| N151 | T236 | LR-T181-T272.md:56 | C_T236.pct_global, C_T236.pct_pointwise | 48 T236 §1 Z.3: 43.02 % → 70.64 % | LEAN_OK | — |
| N152 | T237 | LR-T181-T272.md:57 | C_T237.leak, C_T237.leak_Phi, C_T237.d_s, C_T237.top_monomial | 49 T237 §1 Z.5: Leck-Lemma mit Φ_k, k<s; d_s | LEAN_OK_TEIL | Ausschlussaussage bei k = s hängt am Modellkontext (nicht im Bericht definiert) |
| N153 | T239 | LR-T181-T272.md:58 | C_T239.merge_iff, C_T239.perms_are_all | 50 T239 §1 Z.1: Verschmelzbarkeit über Interface-Matrix | LEAN_OK | — |
| N154 | T239 | LR-T181-T272.md:59 | C_T239.table | 51 T239 §1 Z.2: Tabelle über 512 Matrizen | LEAN_OK | — |
| N155 | T239 | LR-T181-T272.md:60 | C_T239.fifteen_minimal | 52 T239 §1 Z.3: genau 15 minimale inkompatible Muster | LEAN_OK | — |
| N156 | T239 | LR-T181-T272.md:61 | C_T239.three_edges, C_T239.three_edges_count | 53 T239 §1 Z.4: drei Kreuzkanten | LEAN_OK | — |
| N157 | T241 | LR-T181-T272.md:69 | C_T241.witness_total, C_T241.percentages | 61 T241 §1 Z.5: 10 214 → 5 000 (korrigiert 4 966) | LEAN_OK | — |
| N158 | T242 | LR-T181-T272.md:71 | C_T242.moments_vanish | 63 T242 §1 Z.4: scharf: (k+1)-Würfel minus Punkt | LEAN_OK | — |
| N159 | T243 | LR-T181-T272.md:73 | C_T243.savings | 65 T243 §2 Z.1: Ersparnis 4.2 %, 6.6/20.3/22.0/28.3 % | LEAN_OK | — |
| N160 | T246 | LR-T181-T272.md:74 | C_T246.card_PM | 66 T246 §1 Z.2: genau 9 partielle Abbildungen | LEAN_OK | — |
| N161 | T246 | LR-T181-T272.md:75 | C_T246.classes, C_T246.reset_iff | 67 T246 §1 Z.3: Klassen id/NOT/Reset | LEAN_OK | — |
| N162 | T246 | LR-T181-T272.md:77 | C_T246.card_conditional, C_T246.card_total | 69 T246 §2: 6 der 28 Läufe nutzen Parität | LEAN_OK_TEIL | 6/28: Messdaten nur im Skript |
| N163 | T247 | LR-T181-T272.md:78 | C_T247.comp_assoc, C_T247.comp_id, C_T247.card_PM | 70 T247 §1 Z.1: 9 partielle Abbildungen bilden Monoid | LEAN_OK | — |
| N164 | T247 | LR-T181-T272.md:79 | C_T247.four_bits | 71 T247 §1 Z.3: Intervallergebnis = 4 Bit | LEAN_OK | — |
| N165 | T247 | LR-T181-T272.md:80 | C_T247.step, C_T247.reconstruction | 72 T247 §1 Z.4: Rekonstruktion aus a, b, erster nicht-bij. | LEAN_OK | — |
| N166 | T248 | LR-T181-T272.md:83 | C_T248.nonbij_fix_write, C_T248.conditional_fix_read, C_T248.bij_write_free, C_T248.empty_invalid | 75 T248 §1 Z.1: Zeuge nur bei bijektiven Ereignissen | LEAN_OK | — |
| N167 | T248 | LR-T181-T272.md:84 | C_T248.example_comp | 76 T248 §1 Z.5: 6 Besuchsworte, 4 mit Paritätsentscheidung | LEAN_OK_TEIL | Zählung 6/4: Messdaten nur im Skript |
| N168 | T252 | LR-T181-T272.md:85 | C_T252.diamond_inherit, C_T252.moser_unsat_by_inheritance | 77 T252 §1 Z.4: Moser-Spindel via Diamant-Vererbung unerfüllbar | LEAN_OK | eigene Knotennummerierung der Moser-Spindel |
| N169 | T252 | LR-T181-T272.md:86 | C_T252.copy_identity | 78 T252 §3 Z.1: ∃a,b: x+a+b=1 ∧ y+a+b=1 ⇔ x=y | LEAN_OK | — |
| N170 | T253 | LR-T181-T272.md:87 | C_T253.budget, C_T253.lt_clock, C_T253.example_value | 79 T253 §2 (i): B_max^{α^k}=2^{n²/2} < n·2^{n²}; Beispiel | LEAN_OK | — |
| N171 | T254 | LR-T181-T272.md:88 | C_T254.contraction_rule | 80 T254 §9 Regel: affine Kontraktion e↔(a∧b) | LEAN_OK | — |
| N172 | T254 | LR-T181-T272.md:89 | C_T254.and_graph_full | 81 T254 §10 (4): „Soundness erzwingt nicht-volle Gatter“ (WIDERLEGT laut Bericht) | LEAN_OK | — |
| N173 | T254 | LR-T181-T272.md:90 | C_T254.two_gates, C_T254.time_shift | 82 T254 §14 (1)–(4): c=ab, d=(1⊕a)b volle AND-Gatter, c⊕d⊕b=0 | LEAN_OK_TEIL | Einbettung in den Diagonal-Kontext nicht im Bericht definiert |
| N174 | T256 | LR-T181-T272.md:91 | C_T256.Q_vanishes | 83 T256 §10 #4: Q(λ)=λ₁λ₂λ₃… verschwindet | LEAN_OK | — |
| N175 | T256 | LR-T181-T272.md:92 | C_T256.D_5111, C_T256.D_3320, C_T256.D_pairs | 84 T256 §17 #1: D_v=½(w²−Σw_u²); Beispiel w=8 | LEAN_OK | — |
| N176 | T257 | LR-T181-T272.md:93 | C_T257.three_of_eight, C_T257.grover, C_T257.values | 85 T257 §9: Grover: 3/8 → 27/32 | LEAN_OK_TEIL | quantenmechanische Einbettung nicht formalisiert |
| N177 | T258 | LR-T181-T272.md:94 | C_T258.columns, C_T258.no_twins, C_T258.nonzero_cols, C_T258.R_full, C_T258.H_nontrivial | 86 T258 §5 Konj.: „Keine Zwillinge ⇒ H(R_n)=0“ (WIDERLEGT laut Bericht) | LEAN_OK | — |
| N178 | T264 | LR-T181-T272.md:95 | C_T264.stirling_closed, C_T264.k_multiset, C_T264.card_fixedBy, C_T264.burnside, C_T264.orbit_count | 87 T264 Thm 264.1: K(n)=(3ⁿ+3)/6=S(n,1)+S(n,2)+S(n,3) | LEAN_OK | — |
| N179 | T265 | LR-T181-T272.md:96 | C_T265.fixer_card, C_T265.orbit_size | 88 T265 V13 Prop 9.23: Orbitgröße (3)_j | LEAN_OK | — |
| N180 | T266 | LR-T181-T272.md:97 | C_T266.one_hot_sum, C_T266.mod2 | 89 T266 V14 Prop 9.27: drei One-Hot-Produkte = a+b+c−2(ab+ac+bc)+3abc | LEAN_OK | — |
| N181 | T270 | LR-T181-T272.md:98 | C_T270.clique_blowup_not_3col, C_T270.indep_blowup_3col, C_T270.indep_blowup_not_2col | 90 T270 §1 Korrektur: Clique- vs. Independent-Blow-up | LEAN_OK | Instanz s = 2, Dreieck (wie VERIFIED im Bericht) |
| N182 | T270 | LR-T181-T272.md:99 | C_T270.H_inv, C_T270.Hf_eq, C_T270.HinvT_g_eq, C_T270.Hf_tensor, C_T270.dual_tensor, C_T270.Z_eq, C_T270.Z_hat_eq | 91 T270 Bsp 270.1: H=[[1,1],[1,−1]], Hf=(2,0), t-fach | LEAN_OK | — |
| N183 | T270 | LR-T181-T272.md:100 | C_T270.boolean_rigidity | 92 T270 Thm 270.4: Boolesche Starrheit | LEAN_OK | — |
| N184 | T270 | LR-T181-T272.md:101 | C_T270.wht_E, C_T270.wht_E_ne_zero, C_T270.E_decomp, C_T270.wht_Podd_support | 93 T270 Prop 270.7: WHT von E: Ê(z)=3−2\\|z\\| ≠ 0 | LEAN_OK_TEIL | Möbius-Kreuzentwicklung ohne vollständigen Beweis im Bericht |
| N185 | T272 | LR-T181-T272.md:102 | C_T272.trace_eq_matchings | 94 T272 Cor 3.1: Z(C_ℓ)=tr M^ℓ=L_ℓ=#Matchings; Dreiecke 3; Produktformel | LEAN_OK_TEIL | Dreieck mit Zusatz-Singleton und Komponentenstruktur (V22 Thm 3.3) im Bericht nicht definiert; Produktformel nur Beweisskizze |

### 1b. `formal/**` und `lean/*.lean` mit T ≤ 272

| ID | T | Datei | Aussage kurz | Status | Anmerkung | #Deklarationen |
|---|---|---|---|---|---|---|
| F01 | T130 | formal/temporal/TEOSC.lean | G=NOR-Gadget, ANF, NOT/OR/AND/XOR via G, gadget_unique | BEREITS_FORMAL | REGISTER §4 rc=0; #print axioms nicht einzeln geprüft | 14 |
| F02 | T130 | formal/temporal/TEOSCAffine.lean | exakte affine Normalform nf_exact/nf_affine, Fibre-/Intervallschranken | BEREITS_FORMAL | wie F01 | 19 |
| F03 | T127 | formal/temporal/Temporal.lean | T126/T127: compress_barrier, clock_absorb, temporal_lower_bound_abstract/_T1 | BEREITS_FORMAL | wie F01; L4 nur bedingt (T129:174) | 6 |
| F04 | T128 | formal/temporal/Jump.lean | T128: K-Monotonie, diagonal_flip, hard_prefix(_padded) | BEREITS_FORMAL | wie F01 | 11 |
| F05 | T129 | formal/temporal/Counting.lean | T129 L04/L05: Nicht-Surjektivität, card_desc, hard_prefix_circuits | BEREITS_FORMAL | wie F01 | 10 |
| F06 | T131 | formal/cutrank/CutRank.lean | T131/T132/T134/T135: Schnittrang-Gesetze, info_lower_bound, lower_bound_not_slowdown, or_aggregation_raises_rank | BEREITS_FORMAL | wie F01 | 76 |
| F07 | T136 | formal/uliccl/ULICCL.lean | T136: Horn-Hülle, link_invariance, Rang-/Informationsschranken | BEREITS_FORMAL | wie F01 | 28 |
| F08 | T160 | formal/exactone/ExactOneEquiv.lean | Owner §6: four_forms Sat ⇔ Hom ⇔ CQ ⇔ IntSol (1-in-3), rdf_nine_triples | BEREITS_FORMAL | wie F01; enthält keine F_3-Aussage (T160:24) | 14 |
| F09 | T183 | formal/wstar/WStar.lean | w*(F(G)) ≤ 2tw+1 (wstar_le_two_tw_add_one) | BEREITS_FORMAL | wie F01; Blowup.lean/WStarLower.lean enthalten Textkopien derselben Lemmata | 23 |
| F10 | T183 | formal/wstar/WStarLower.lean | untere Schranke w* (treeConvex, Helly) | BEREITS_FORMAL | wie F01 | 44 |
| F11 | T183 | formal/wstar/Blowup.lean | twLe_blowup: Breite k ⇒ 2k+1 für 2-Blow-up | BEREITS_FORMAL | wie F01 | 3 |
| F12 | — | formal/acc0l3/ACC0L3.lean | OR_n kein AND GF(3)-linearer (Un)gleichungen; GF(3)-affine Boolesche Funktion = Literal | BEREITS_FORMAL | wie F01; kein T-Bericht (Director 2026-11-20) | 20 |
| F13 | T183 | lean/Diagonal183.lean | Lemmas 183.59/183.60/(W): diagonal_incomplete, every_format_incomplete (abstrakt, parametrisch in acc) | BEREITS_FORMAL | REGISTER §4 rc=0; nur propext (T257:37) | 4 |
| F14 | — | lean/SAC_Soundness.lean | SAC-Soundness: ℤ-Kombinationen, Unit-Regeln, SAC-Widerlegung korrekt | STATUS_UNBEKANNT | nicht in REGISTER §4; nur TVM-hyperplane-avoidance-2026-12-05.md:566 meldet kernel-geprüft | 10 |

### 1c. T363-Lean-Dateien (außerhalb T000–T272; nur Bezug H-21/MI-21)

| ID | Datei | Sätze | Inhalt | Status | im File nicht gefunden |
|---|---|---|---|---|---|
| H01 | lean/T363_H21.lean | h21, h21_gf, pencil, prod_affine | H-21: Raum symm. F₂-Formen, alle Ränge ≤ 2k ⇒ ∃ W, codim ≤ 2ks², total isotrop | rc=0 nur laut T363-Bericht Z.623; Register: Status unbekannt | — |
| H02 | lean/T363_Quot.lean | sub_char, coset_sum | 21.2 Rang-0-Schicht = exakter Quotient | rc=0 nur laut T363-Bericht Z.538; Register: Status unbekannt | — |
| H03 | lean/T363_Pack.lean | branch_decomp, nu_mono, nu_contraction, nu_drop_iff, maximum_le_two_maximal, trivial_core | 21.9 3^ν, ν*-Monotonie/Kontraktion/Kerngesetz | rc=0 nur laut T363-Bericht Z.670; Register: Status unbekannt | — |
| H04 | lean/T363_PairDrop.lean | pair_drop | 23.10 Kodim-2-Abfall ν*−1 (Datei enthält Kopie von T363_Pack) | rc=0 nur laut T363-Bericht Z.862; Register: Status unbekannt | — |
| H05 | lean/T363_Greedy.lean | greedy_contraction | 23.8 Greedy-Gesetz | rc=0 nur laut T363-Bericht Z.737; Register: Status unbekannt | — |
| H06 | lean/T363_Alg.lean | one3_mod, mod2_weak, lk_affine_gen, proj_absorb, lin_autarky_trivial | 23.1/23.3/23.7/23.10 | rc=0 nur laut T363-Bericht Z.707; Register: Status unbekannt | — |
| H07 | lean/T363_Select.lean | lemmaE, affine_barrier, retract_* | §17/§18, 23.2 affine Barriere | rc=0 nur laut T363-Bericht Z.393; Register: Status unbekannt | — |
| H08 | lean/T363_Retr3.lean | shift_prod, shift_rule, adm_closed, retract3, sat_iff_commit, cex_*, moment_invariant | 23.14 Dreiwert-Translationsretraktion; 23.16 Gegenbeispiel | rc=0 nur laut T363-Bericht Z.816; Register: Status unbekannt | — |
| H09 | lean/T363_AndDef.lean | elim_and, deg_control | 23.18 AND-Definition-Elimination | rc=0 nur laut T363-Bericht Z.948; Register: Status unbekannt | — |
| H10 | lean/T363_Polar.lean | prod_polar, prod_shift, third_diff, contract_witness, uv_affine_on_slice, product_preserved | 23.19 Polar-Kontraktionen | rc=0 laut REGISTER §4 Nachtrag + T363:964 | — |
| H11 | lean/T363_AndRank.lean | L_uv, subst_product, rank_law, rank_restrict, cex_*, search_complete | 23.20 AND-Elimination: Rang-Gesetz, Pivot-Suche | rc=0 nur laut T363-Bericht Z.1039; Register: Status unbekannt | — |
| H12 | lean/T363_Elim.lean | elim_exact | 19.1 exakte Ein-Variablen-Elimination | rc=0 nur laut T363-Bericht Z.477; Register: Status unbekannt | — |
| H13 | lean/T363_Compose.lean | propH, y_step, or_unsat | T363 frühe Abschnitte | rc=0 nur laut T363-Bericht Z.134; Register: Status unbekannt | — |
| H14 | lean/T363_Nullity.lean | coord_determines, boolean_solutions_le, conditioning_lossless | ohne rc-Beleg im Bericht | Status unbekannt (kein rc-Beleg) | — |
| H15 | lean/T363_Repair.lean | flip_two, split_commit | ohne rc-Beleg im Bericht | Status unbekannt (kein rc-Beleg) | — |

## 2. Kantenliste

Typen: **bericht** = ein T-Bericht stützt sich auf Satz X eines anderen (Beleg Datei:Zeile; `*` = Dateinamen-Glob, eindeutig); Spalte „Prämisse formal“: JA = zitierte Aussage ist ein formaler Knoten, TEIL = nur Instanzen/Teil, NEIN = zitierter Teil nicht formal. **lean-kommentar** = Verweis zwischen C_T-Dateien in Kommentaren (Dateiaufteilung), keine Beweisabhängigkeit. Kombinationen stehen in §4. Ausgeschlossen nach Sichtung (82 Roh-Treffer in 70 Paaren → 36 Kanten): Nummerierungsnotizen (T107, T176:4, T179, T237:3, T243:3), Code-Wiederverwendung (T237:5, T242:5, T247:5), Audit-/Literaturverweise (T64, T65, T75, T189, T145, T232:16, T234), Falschtreffer auf interne Lemmanamen (T45 „Lemma T1/T2“, T122 „t1“).

| Typ | von | nach | Beleg | zitierte Aussage | Prämisse formal | Zielknoten |
|---|---|---|---|---|---|---|
| bericht | T8 | T9 | theory/T8-pfaffian-tangency*.md:77 | T9 Thm T9-C (Rang 2kℓ+2 an diag(B_k,B_ℓ), alle k,ℓ) | TEIL | N007 (nur k=ℓ=2: X4_rank=10) |
| bericht | T8 | T7 | theory/T8-pfaffian-tangency*.md:81 | T7: pc(perm_4) ≤ 2·dc = 30 | NEIN | N004 deckt nur K33-Gegenbeispiel |
| bericht | T9 | T8 | theory/T9-singular-locus*.md:116-119 | Lemma T8-B, T8 §8 (Korang 2) | NEIN | N005 deckt nur T8 §2 |
| bericht | T15 | T10 | theory/T15-cubic-bound-audit*.md:96 | ELSW-Schranke (T10; EXTERN) | NEIN | N011 nur Rechenzeuge |
| bericht | T66 | T52 | theory/T66-compression*.md:37 | T52 signierte Zählungen D_J | NEIN | N033 nur §9-Gegenbeispiel |
| bericht | T67 | T66 | theory/T67-counterexample*.md:27 | T66 Thm 10.6 [H] | NEIN | N041/N042 nur §6 |
| bericht | T67 | T38 | theory/T67-counterexample*.md:9 | T38 O2: Zähler-MSB d = 2^{n−1}+1 | TEIL | Wert formal nur in C_T066.nilpotency_index/values (m=2..5, N042), nicht in C_T038 |
| bericht | T69 | T70 | theory/T69-masked*.md:36 | T70 Prop 1, Prop 3 | NEIN | N045 nur Thm 2 |
| bericht | T76 | T73 | theory/T76-ofa-rsc*.md:91 | T73 Zähl-Obergrenze | NEIN | N046 nur Rundungs-Widerlegung |
| bericht | T77 | T76 | theory/T77-hac*.md:47 | T76 Grad-Lemma, §6, §11 | NEIN | N048–N052 andere Teile |
| bericht | T100 | T52 | /root/contracts/T100-OWNER-INTEGRATED*.md:7 | Ein-Vorkommen-Eigenschaft der T52-Kodierung | NEIN | — |
| bericht | T101 | T52 | theory/T101-L4*.md:1,5 | T52-Kodierung (verneint als Eigenschaft) | NEIN | — |
| bericht | T106 | T98 | /root/contracts/T106-DIRECT-DECISION*.md:4 | Konstanten-Gadget (T98) | JA | N055 C_T98.constants |
| bericht | T111 | T110 | /root/contracts/T111-PRIME-POWER*.md:6 | T110 S1 (ungerades m lösbar) | NEIN | überholt: C_T111.v4_spectrum beweist ALLE m direkt (LEAN-RESULT-T091-T180.md:165) |
| bericht | T127 | T126 | theory/T127-closure-mission*.md:18 | T126 §2 | TEIL | F03 (Temporal.lean, T126/T127 gemeinsam) |
| bericht | T128 | T127 | theory/T128-joint-compression*.md:123 | T127.B(b) Bruchstelle | NEIN | F03 nur abstrakt/bedingt |
| bericht | T129 | T128 | theory/T129-barrier*.md:13,82 | T128.R (Relativierung, BGS) | NEIN | Meta-Argument; F04 nur kombinatorischer Kern |
| bericht | T131 | T132 | theory/T131-ucgrl*.md:13 | T132 UCRPML-7 (Korrektur) | JA | F06 (CutRank.lean deckt T131/T132) |
| bericht | T134 | T133 | theory/T134-crgdl*.md:33 | T133 CTOC (bedingt) | NEIN | N089 nur Feldabhängigkeit |
| bericht | T160 | T130 | theory/T160-temporal-exact-one*.md:7,13 | TEOSC gadget_unique, nf_affine | JA | F01, F02 |
| bericht | T160 | T101 | theory/T160-temporal-exact-one*.md:19 | Eindeutige Fortsetzung auf T101-Compiles | NEIN | N062/N063 andere Teile |
| bericht | T162 | T130 | theory/T162-*.md:4,36 | TEOSC xor_via_G, gadget_unique, nf_affine | JA | F01, F02 |
| bericht | T174 | T160 | theory/T174-F3-delta*.md:45 | T160 LP-Parametrisierung („27/27“) | NEIN | C_T174.lp_compare: ∏χ(p_ij) = W nur auf 26/27 Punkten (LEAN-RESULT-T091-T180.md:172) |
| bericht | T175 | T174 | theory/T175-telescoping*.md:82 | Lemma 174.1 (Teilkontraktion) | JA | N108 C_T174b.lemma_174_1 (allgemein) |
| bericht | T175 | T162 | theory/T175-telescoping*.md:94 | Thm 162.1 (ranked soundness) | NEIN | nur Prop 162.3 formal (N102) |
| bericht | T176 | T162 | theory/T176-exact-algebraic*.md:24 | Thm 162.1; T175 §7 | NEIN | wie oben |
| bericht | T178 | T162 | theory/T178-temporal-activation*.md:21 | Thm 162.1 (Soundness per Induktion) | NEIN | wie oben |
| bericht | T200 | T199 | theory/T200-kernel-direction*.md:9,27 | T199 §1 D-018-Form Az=1, z_i≠0; Kontraktion | TEIL | N127 C_T199.bool_iff_pm1, shift_row (Setting); Kontraktion selbst nicht formal |
| bericht | T201 | T183 | theory/T201-self-completion*.md:18 | T183 Form 1 = Σλr + Σμ(x²−x) | NEIN | F13 deckt nur §37 Diagonal |
| bericht | T211 | T210 | theory/T211-full-outer-join*.md:56 | T210 Azyklizität (Yannakakis) | NEIN | N133 nur Fano-Tabelle |
| bericht | T239 | T237 | theory/T239-finite-interface*.md:21 | T237 k-lokale Hülle | NEIN | N152 nur Leck-Lemma |
| bericht | T253 | T186 | theory/T253-sufficient-cert*.md:82 | T186 §4 Π₁-Prüfung | NEIN | N118–N121 nur §1/§2 |
| bericht | T256 | T129 | theory/T256-targeted-hard*.md:90 | T129 (2) Muster | NEIN | — |
| bericht | T257 | T183 | theory/T257-synthesis*.md:20,37 | Bedingter Diagonalsatz 183.58–183.60 | JA | F13 Diagonal183 |
| bericht | T257 | T254 | theory/T257-synthesis*.md:63 | T254 §9 zertifizierte affine Kontraktion | JA | N171 C_T254.contraction_rule |
| bericht | T257 | T254 | theory/T257-synthesis*.md:78,113 | T254 §11 (L4), §14 | TEIL | N173 C_T254.two_gates (§14 Teil); §11 nicht formal |
| lean-kommentar (kein import) | C_T009a | C_T009p | lean/consolidation/C_T009a.lean:5 | Dateiaufteilung/Querverweis | — | — |
| lean-kommentar (kein import) | C_T040e | C_T040f | lean/consolidation/C_T040e.lean:45 | Dateiaufteilung/Querverweis | — | — |
| lean-kommentar (kein import) | C_T042 | C_T042b | lean/consolidation/C_T042.lean:28 | Dateiaufteilung/Querverweis | — | — |
| lean-kommentar (kein import) | C_T076 | C_T076b | lean/consolidation/C_T076.lean:113 | Dateiaufteilung/Querverweis | — | — |
| lean-kommentar (kein import) | C_T100 | C_T99 | lean/consolidation/C_T100.lean:3 | Dateiaufteilung/Querverweis | — | — |
| lean-kommentar (kein import) | C_T110b | C_T110 | lean/consolidation/C_T110b.lean:2 | Dateiaufteilung/Querverweis | — | — |
| lean-kommentar (kein import) | C_T265 | C_T264 | lean/consolidation/C_T265.lean:1 | Dateiaufteilung/Querverweis | — | — |

## 3. Komponenten und Ketten

Zusammenhangskomponenten über Bericht-Kanten mit Prämisse JA/TEIL (sonst isoliert: alle übrigen 97 Berichte mit formalen Knoten):

- T98, T106
- T126, T127
- T130, T160, T162
- T131, T132
- T174, T175
- T183, T254, T257
- T199, T200
- T38, T67
- T8, T9

Ketten (gerichtet, „stützt sich auf“; formal gedeckt = JA):
- T130 (TEOSC, F01/F02) → T160 → (T174 → T160: NEIN, 26/27-Befund L2); T130 → T162 → {T175, T176, T178} – letzter Schritt nur über Thm 162.1 (Prosa, L1).
- T174.1 (C_T174b, allgemein) → T175 (K4); T174 ≡ T232 Selektor (K5).
- T183 (Diagonal183) → T257 ← T254 §9 (C_T254.contraction_rule) → [K3] T363 §21.4 Zeile „AND-Definition“.
- T98 (Konstanten) → T106; T199 (Setting) → T200 (K6); T131 ↔ T132 (CutRank); T126/T127 → T128 → T129 (Temporal/Jump/Counting, Kanten NEIN/TEIL).
- Duplikat-Cluster (gleiche Aussage mehrfach formalisiert, ohne import): Exact-One {C_T151.f3_equiv, C_T199.exact_one_mod3, ExactOne.four_forms, T363A.one3_mod, SAC_Soundness} (K1); char-2-Produktverschiebung {C_T070.residual_conservation, T363R3.shift_prod, T363P.prod_polar} (K2); F₃-Selektor {C_T174.elimination_sum, C_T232.select_sum} (K5); w*-Lemmata {Blowup, WStar, WStarLower} (Textkopien); T363_Pack ⊂ T363_PairDrop (Textkopie).

## 4. Übersehene konstruktive Implikationen (nur exakte Prämissendeckung)

Status höchstens BEDINGT, wenn eine Brücke nur Prosa ist. Keine Aussage wurde umformuliert; „Brücke“ nennt jeden nicht formalen Schritt.

**K1 – Exact-One: fünf äquivalente Formen in einer Kette. Status: BEDINGT.**
- Deckung: ExactOne.four_forms (F08: Sat ⇔ Hom ⇔ CQ ⇔ IntSol) und C_T151.f3_equiv (N101: (x_i²=x_i ∧ Σ=1 über F₃) ⇔ (x_i∈{0,1} ∧ genau eine 1 je Klausel)) haben dieselbe rechte bzw. linke Seite „genau ein wahres Literal je Klausel“; T363A.one3_mod (H06) liefert mod 3 ⇔ mod 4 ⇔ ℤ punktweise, C_T199.exact_one_mod3 (N127) dasselbe punktweise.
- Folgerung/Brücke: Sat ⇔ Hom ⇔ CQ ⇔ IntSol ⇔ F₃-System mit x²=x (⇔ ℤ₄-System). Schließt die Notiz T160:24 („ExactOneEquiv enthält keine F₃-Aussage“). Brücke = Identifikation Bool ↔ {0,1} ⊂ ZMod 3 und gleiche Klausel-Kodierung (Fin 3 → Fin n vs. Fin n×Fin n×Fin n) – nur Prosa. Vier unabhängige Formalisierungen desselben Fakts (Duplikat-Cluster).

**K2 – T70 Thm 2 ist der allgemeine Fall von T363 shift_prod / prod_polar. Status: BEDINGT.**
- Deckung: C_T070.residual_conservation (N045): für jeden CommRing R mit CharP R 2: (b + a·y + x·c + a·c) + (x+a)(y+c) = b + x·y. Mit R = ZMod 2, b = 0 ist das genau T363R3.shift_prod ((x+α)(y+β) = xy + αy + βx + αβ, T363:842) und, mit x=a(y), a=A d, die Produktzeile von T363P.prod_polar (T363:973 „(A) Product generators“).
- Folgerung/Brücke: Korpus-Vorarbeit (T70, Thm 2 [U,V], T70:14) für die Identität (A) in §23.19 und die Schiebe-Regel in §23.14; im T363-Bericht nicht zitiert. Kein neuer Satz; Brücke = Instanziierung R:=ZMod 2 plus ein Ring-Umstellungsschritt (nicht in Lean ausgeführt).

**K3 – T254 §9 liefert den Operator für die Zeile „AND-Definition“ der Rangfiltration T363 §21.4. Status: BEDINGT.**
- Deckung: C_T254.contraction_rule (N171): ∀ α β a b e : Bool, ¬(a=α ∧ b=β) → (e = a∧b ↔ e = repl α β a b), repl affin (T254:125-132, vier Fälle). T363:577 führt die Zeile „rank 2, λ ∉ span{1,u,v}: λ = u·v, AND-Definition“ als „not used by any current operator“; T363:576 führt die Zeile „λ ∈ span{1,u,v}: 2-Klausel zwischen affinen Formen“. Eine solche 2-Klausel auf demselben Faktorpaar (u,v) ist genau die Prämisse ¬(u=α ∧ v=β).
- Folgerung/Brücke: Liegen in Q|_S eine AND-Definition λ′ = u·v und eine Zeile-3-Klausel auf demselben Paar (u,v), so ist λ′ auf Sol affin (= repl). Zusatzbeobachtung (Prosa): beide Elemente haben dieselbe Polarform u∧v, ihre Summe liegt also in der Rang-0-Schicht Q₀; an einem Cl-Fixpunkt (21.2, T363Q.coset_sum) ist die Ersetzung daher schon vollzogen. Offen bleibt nur die AND-Definition OHNE abgeleitete Ausschlussklausel; T254:141 (§9 Folgerung 4: „Exclusions are restricted refutations“) ist dieselbe Aussage wie T363 §23.11 („Certification ⇔ SAT“) – Vorarbeit, nicht zitiert. Brücken (Bool ↔ ZMod 2; Zeile-3-Element = Ausschlussklausel) nur Prosa.

**K4 – T175 Teilkontraktion jetzt auf allgemeinem formalem Lemma. Status: BEDINGT.**
- Deckung: T175:82 („owner-telescoping + T174-Lemma 174.1 → F_g = partial contraction“) nutzt Lemma 174.1; C_T174b.lemma_174_1 (N108) beweist es allgemein unter: Eingang von Gatter g hängt nur von früheren Gattern ab; Wertebereich endlich, nichtleer. C_T175.telescope (N109) ist formal.
- Folgerung/Brücke: Prämissen von C_T174b sind die Topologie-Ordnung der T175-Schaltkreise (Prosa) und F₃ (endlich). Damit ist die T175-Kombination bis auf diese Prosa-Brücke formal gedeckt.

**K5 – C_T174.elimination_sum ist Instanz von C_T232.select_sum. Status: BEDINGT.**
- Deckung: C_T232.select_sum: ∀ F h, Σ_c δ h c · F c = F h mit δ h c = 1 − (c−h)² (C_T232:9). C_T174.elimination_sum: Σ_c (1 − (c − ab)²) F c = F(ab).
- Folgerung/Brücke: h := a·b. Duplikat; T174 Z.18 und T232 Z.11 sind derselbe Satz. Strukturparallele (keine Implikation, anderer Körper/Quantor): T363AD.elim_and (F₂, ∃p) und T363E.elim_exact – Elimination einer definierten Variable.

**K6 – T200 baut auf formal geprüftem T199-Setting. Status: BEDINGT.**
- Deckung: T200:9 setzt „Az = 1 über F₃, z_i ≠ 0 (T199 §1, D-018)“; C_T199.bool_iff_pm1, shift_row, exact_one_mod3 (N127) beweisen genau z = x+1 ∈ {±1} ⇔ x Boolesch und die Zeilenverschiebung.
- Folgerung/Brücke: Setting von T200 formal gedeckt; die T199-Kontraktion (b = e_j ∓ e_i, T200:27) bleibt Prosa.

**K7 – T106 → T98, T131 → T132, T160/T162 → T130, T257 → T183/T254. Status: BEWIESEN (beide Seiten formal, Zitat exakt).**
- Deckung: Zitierte Aussage ist identisch mit dem formalen Knoten (Kantenliste, Prämisse JA).
- Folgerung/Brücke: Keine neue Aussage; nur formal gedeckte Bericht-Kanten. T257-Synthesetabelle (T257:63) hat damit Lean-Rückhalt für die Zeile T254 §9.

**Prosa-Prämissen, die mehrere Berichte tragen (keine Implikation, Formalisierungsziele):**
- L1: Thm 162.1 (ranked soundness) trägt T175:94, T176:24, T178:21, ist aber nicht formalisiert (nur Prop 162.3 Teil, N102). Eine Formalisierung deckt drei Berichte.
- L2: T174:45 behauptet „W identity, 27/27“ für owner-F₃-Selektor + T160-LP-Parametrisierung; C_T174.lp_compare zeigt Übereinstimmung nur auf 26/27 (Abweichung (2,2,1)). Lesart offen (LEAN-RESULT-T091-T180.md:172); nicht als WIDERLEGT gezählt.
- L3: T67:9 zitiert T38 O2 für d = 2^{n−1}+1; formal liegt der Wert in C_T066 (m=2..5), nicht in C_T038; allgemeines n nicht formal.
- L4: T8 ↔ T9 ↔ T7: gegenseitige Stützen auf T9-C, T8-B, T8 §8 und T7 dc-Schranke; formal nur Beispiele/Gegenbeispiele (N004–N010).

## 5. Bezug zu H-21 und MI-21

**H-21 (BEWIESEN, Lean `H21.h21`, `H21.h21_gf`; T363:623; Status laut Register: unbekannt, rc=0 nur im T363-Bericht).**
Prämissen von `h21` (lean/T363_H21.lean:197-201): (P1) `Vs : Submodule (ZMod 2) (Matrix n n (ZMod 2))`, alle C symmetrisch;
(P2) alle Ränge ≤ 2k; (P3) endlicher Körper F ⊇ F₂ mit 2k·[F:F₂] + 2 < |F| (von `h21_gf` mit GF(2^s) selbst geliefert).
Folgerungsschritt (P4, T363:629): Polaridentität q(t₀+u) = q(t₀)+q(u)+q(0)+B_q(t₀,u) (V26 §6.2, Prosa).

| Prämisse | formaler Lieferant aus T000–T272 | Befund |
|---|---|---|
| P1 Raum symmetrischer F₂-Formen | keiner | Alle Rang-Sätze in T000–T272 betreffen Einzelmatrizen (C_T001.cut_rank_two über ℚ; C_T008.A0_rank_two; C_T009c–f Hesse-Ränge über ℂ; C_T076b über ℚ; C_T185/C_T186 Determinanten/Bilder über ℚ/F₂/F₃). Keiner ist eine Aussage über einen F₂-Raum symmetrischer Formen. |
| P2 Ränge ≤ 2k auf ganz V | keiner | Lücke: keine formale Rangschranke für den Polarraum V = {B_q : q ∈ Q\|_S} irgendeiner T000–T272-Instanz. |
| P3 Körperbedingung | intern (`h21_gf`) | gedeckt, ohne T000–T272. |
| P4 Polaridentität | für produkterzeugtes Q: C_T070.residual_conservation (K2) und T363P.prod_polar | für Produkte q = ℓ·k formal (BEDINGT über Instanziierung); für allgemeines quadratisches q nur Prosa. |
| Boolescher Schritt 21.7 (`prod_affine`: l(l+c) = (1+c)l) | C_T254.contraction_rule (K3) | gleiche Art Aussage (Wertepaar ausgeschlossen/fixiert ⇒ Produkt affin), verschiedene Formulierung; keine exakte Prämissendeckung. |

**Exakte Lücke H-21 ↔ T000–T272:** Kein formaler Satz aus T000–T272 liefert (P1)+(P2) für ein konkretes Q|_S. H-21 ist eigenständig BEWIESEN; seine
Anwendung auf Korpus-Instanzen braucht eine Rangschranke ≤ 2k des Polarraums (bzw. ν₀ ≤ k für produkterzeugtes Q, 21.7, das selbst auf V26 Thm 5.1 = Prosa ruht).

**MI-21 (OFFEN; T363:587-590, geschärft 21.10(4) T363:698-702, 23.9/23.11).** Benötigt für hull-geschlossene Residuen mit ν* = ω(log n):
(M1) wohlfundiertes Maß ν* (T363P.nu, `nu_mono`, `nu_contraction`, `nu_drop_iff`, `pair_drop`, `greedy_contraction`: formal, H03–H05);
(M2) je Schritt eine erfüllbarkeitserhaltende Restriktion: `T363R3.sat_iff_commit` mit Prämisse hR: ∀ z, Sol z → Sol (R z) ∧ val (R z) = t (lean/T363_Retr3.lean:68-70);
(M3) polynomielle Auffindbarkeit; (M4) Abfall von ν* bis O(log n).

| Teil | formaler Lieferant aus T000–T272 | was er liefert | was fehlt |
|---|---|---|---|
| M2, AND-Definitionen | C_T254.contraction_rule (N171), T254 §9 | lokale, zertifizierte affine Ersetzung bei abgeleiteter Ausschlussklausel (R = id, da die Klausel aus Sol folgt) | Ableitung der Ausschlussklausel; nach K3 an Cl-Fixpunkten schon durch 21.2 erledigt, wenn die Klausel in Q liegt |
| M2, definierte Variablen über F₃ | C_T174b.lemma_174_1, C_T174.elimination_sum, C_T232.select_sum | zählerhaltende Elimination definierter Variablen (F₃) | Übertragung auf F₂/ν*: Parallele zu T363AD.elim_and, keine Prämissendeckung |
| M2, Soundness linearer Schritte | C_T151.f3_equiv, C_T199.no_linear_certificate, (F14 SAC_Soundness, Status unbekannt) | Kodierung Exact-One ⇔ F₃-System; lineare Zertifikate scheitern, sobald eine nicht-Boolesche Lösung existiert | entspricht T363S.affine_barrier (Hülle aff(Sol)), keine exakte Prämissendeckung (ℤ/CommRing vs. Körper) |
| M3, Suche | C_T178b.binary_search (N112): B monoton ⇒ Binärsuche liefert minimales ρ | Suchmuster bei gegebenem monotonem Entscheidungsorakel | kein Orakel für „Commit im Kern C* mit Zertifikat“; T363 §23.11: Zertifizierung ⇔ SAT |
| M1/M4 | keiner aus T000–T272 | — | ganz in T363 (H03–H05) |

**Exakte Lücke MI-21:** Kein formaler Satz (weder T000–T272 noch T363) liefert für hull-geschlossene (S, Q|_S) mit ν* = ω(log n) die Existenz einer polynomiell
auffindbaren Folge von Commits, die jeweils die Prämisse hR von `sat_iff_commit` erfüllen und ν* senken. Die T000–T272-Bestände liefern nur lokale
Schrittregeln (K3, K4/K5) und ein Suchmuster (C_T178b). Nach T254:141 (§9 Folgerung 4) und T363 §23.11 ist das Zertifikat für einen Commit eine eingeschränkte
Widerlegung; „Global compression is OPEN“ (T254:144). T363 §23.16 (WIDERLEGT: universelle Gültigkeit von (A), Lean `cex_no_retract3`, `cex_moments`) begrenzt die
translationsbasierte Konstruktion. Keine Härteaussage wird gefolgert.

## Restannahmen und Grenzen (explizit)

- Lean-Status: nicht neu kompiliert. C_T*: rc=0 laut Kompilierlisten der drei LEAN-RESULT-Dateien; formal/** und Diagonal183: REGISTER §4 (axioms nicht einzeln). T363-Dateien außer T363_Polar: rc=0 nur im T363-Bericht; T363_Nullity, T363_Repair, SAC_Soundness: Status unbekannt.
- Name-Prüfung = grep auf `theorem|lemma|def|abbrev <name>` in der genannten Datei, kein Typvergleich. Aussage-Kurztexte stammen wörtlich aus LEAN-RESULT (gekürzt).
- Bericht-Kanten: Rohsuche per Schlüsselwort-Regex (uses/by/via/nach/Satz/Lemma/Thm/… + T-Nummer) nur in Berichten der Knoten-Ts (theory/T*.md, für T100/T105–T115 /root/contracts/T*.md), dann manuell gesichtet. Kanten ohne solches Schlüsselwort können fehlen (z.B. reine Abschnittsverweise). T183 und weitere Berichte sind laut REGISTER §5 nur teilweise gelesen.
- K1–K6: jeweils eine Prosa-Brücke (Kodierung/Instanziierung); keine wurde in Lean ausgeführt. Falls die Brücke scheitert, entfällt nur die Kombination, nicht die Einzelsätze.
- Ledger-Hinweis: Diese Datei ist ein Konsolidierungsbefund; DO-NOT-RE-ATTACK-Einträge entstehen nicht (nichts wurde widerlegt).

## Reproduce

```
cd /root/fruits/research/PNP-001/theory/consolidation && python3 -I DEPGRAPH-FORMAL-T000-T272-2026-12-05.gen.py
grep -h '^import' ../../lean/consolidation/*.lean ../../formal/*/*.lean ../../lean/Diagonal183.lean | grep -v Mathlib   # leer
grep -Hn '^import' ../../lean/*.lean | grep -v Mathlib   # nur T281…T297
```
Eingaben (sha256, erste 16 Hex): LEAN-RESULT-T000-T090 26139b927d283915, -T091-T180 c51045b61a2cfd69, -T181-T272 23c0d03298ee19bd, REGISTER c14d330f4a490bea, T363-Bericht 7c54ddc5a3ca55b9 (1123 Zeilen; wurde während der Arbeit erweitert, §23.20). Datum 2026-12-05. Toolchain: Python 3 (stdlib), kein Lean-Lauf.

## Reproduce (Rust-Port, Nachtrag 2026-12-05)

Der Generator `DEPGRAPH-FORMAL-T000-T272-2026-12-05.gen.py` wurde am 2026-12-05 nach Rust portiert und danach entfernt (Projektregel: neue Programmierung nur Rust/Lean). Die Verweise auf das `.py` oben bleiben als Inhalt unverändert.
- Entferntes `.py`: sha256 `4bec29bb0f31d5866ea23e10dec666df60ecea8ca0552d254d598093be7de328`, 367 Zeilen; nie committet (`git -C /root log --oneline -1 -- fruits/research/PNP-001/theory/consolidation/DEPGRAPH-FORMAL-T000-T272-2026-12-05.gen.py` leer; per `/root/.gitignore:9` `/*` ignoriert). Kopie nur im Sitzungs-Scratchpad, nicht im Repo.
- Rust: Crate `checks/t316`, Binary `depgraph_gen` (`src/bin/depgraph_gen/main.rs` Logik, `data.rs` = Datentabellen EXTRA/T363/E/LC/FIND/GAPS/H21/MI21 einmalig wörtlich aus dem `.py` extrahiert); Abhängigkeit `regex` 1.13.2 (bereits in `Cargo.lock`), sonst std; JSON von Hand im Format `json.dump(ensure_ascii=False, indent=1)`. Toolchain rustc/cargo 1.100.1.
- Befehl (schreibt `<präfix>.md` und `<präfix>.json`; ohne diesen Nachtrag):
```
cd /root/fruits/research/PNP-001/checks/t316 && cargo build --release --offline --bin depgraph_gen
./target/release/depgraph_gen /tmp/depgraph/DEPGRAPH-FORMAL-T000-T272-2026-12-05
```
- Vergleich 2026-12-05 (Python-Original `python3 -I` mit umgelenktem Ausgabepfad vs. Rust, gleiche Eingaben): byte-identisch (`cmp`).
  md (Generatorausgabe, vor diesem Nachtrag) sha256 `3c9d20d3927680983d9c9fd25f1bae95a0b113bc32ffa728d3ff52bd74adc3f7`;
  json sha256 `721d9d836b36d1a643c3e7d6d346e6069ba81a1657d17152b475769abe552174` (beide = Repo-Stand vor dem Port).
