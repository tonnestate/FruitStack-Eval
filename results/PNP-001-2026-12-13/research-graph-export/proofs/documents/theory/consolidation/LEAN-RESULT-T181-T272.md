# LEAN-RESULT T181–T272 (Worklist-Zeilen 228–321, 94 Einträge)

Stand 2026-12-05. Lean 4.35.0 + Mathlib (/opt/lean-mathlib). Dateien: `/root/fruits/research/PNP-001/lean/consolidation/C_T<NNN>.lean`.
Verboten und nicht verwendet: sorry, admit, native_decide, eigene Axiome, Lean.ofReduceBool. `#print axioms` am Dateiende jeder Datei.
Konvention: „LEAN_OK (Teil …) + NICHT_DECIDE (Rest …)“ = TEIL; wird unten getrennt gezählt. Axiome „std“ = Teilmenge von {propext, Classical.choice, Quot.sound}.

| Bericht/Zeile | Aussage (kurz) | Ergebnis | Axiome | offene Annahmen |
|---|---|---|---|---|
| 1 T183 §14 K1 | Typisierte paarlokale uniforme Regel (G=6) endlich widerlegt | NICHT_DECIDE (F₃-Elimination über skriptdefinierte Regelklassen, Wortlaut nicht formalisierbar) | — | Regelklassen nur im Skript definiert; Bericht enthält keinen Beweis, nur endliche Widerlegung per Skript |
| 2 T184 Q-Tabelle | Q-Werte C5, K33, Petersen, zwei-K4−e, K222, K333, Streifen; K4/W5/C4[K2]/Grötzsch keine | LEAN_OK (Teil: C_T184:C5_card,C5_Q,K222_card,K222_Q,K333_card,K333_Q,strip8_card,strip8_Q,K4_none,W5_none,C4K2_none,groetzsch_none; Streifen eigene Definition) + NICHT_DECIDE (K33, Petersen: zu viele Tripel; zwei-K4−e: Graph nicht definiert) | std | K₃,₃/Petersen: Q-Werte nur Skriptwerte, kein Beweis im Bericht (kein Ressourcen-Ersatzbeweis möglich); zwei-K4−e im Bericht nicht definiert; Streifen = eigene Definition |
| 3 T185 H0 | 5N=2N+3N; det −2, invertierbar über Q/F₃, nicht F₂ | LEAN_OK (C_T185:det_M,det_M_F3,det_M_F2,collapse_F2,image_Z,not_unimodular) | std | — |
| 4 T185 H2 | A₆=A₃⊗J₂; Ränge; Spektrum; ker A₆ | LEAN_OK (C_T185:det_A3_Q,A3_F2_image,A3_F3_image,A6_F2_image,A6_F3_image,eigen,QP,ker_A6) | std | — |
| 5 T185 H4 | 636/1099 Graphen nicht projektionserhaltend | NICHT_DECIDE (Messung über Graphkorpus) | — | Graphkorpus nur im Skript |
| 6 T186 §1 LUV | T, det 6, nur über Q invertierbar | LEAN_OK (C_T186:det_T,T_F2_image,T_F3_image,TA,points,quadric) | std | — |
| 7 T186 §1 F₃ | J²=0, A^t=(−1)^t(I−tJ) (t≤12), A^{⊙t}=J (t≥2) | LEAN_OK (C_T186:J_sq,A_pow,bpow_ge_two,walks,A_cube_F3) | std | — |
| 8 T186 §1 S₃ vs Z₆ | AGL(1,3)≅S₃ nichtabelsch, 36 Paare | LEAN_OK (C_T186:comp_law,nonabelian,all_bij_affine,aff_injective_params) | std | — |
| 9 T186 §2 Zähler | F(z)=z+1 mod 3^b, d_h=3^b (b≤4), unipotent | LEAN_OK (C_T186:iterate_succ,obs_independent,card_obs,unipotent) | std | — |
| 10 T187 §2 (S) | Substitution keine Kongruenz, Gegenbeispiel Diamant | LEAN_OK (C_T187:diamond_colourable,diamond_rel_I,diamond_rel_I_full,diamond_ctx_unsat,isolated_ctx_sat) — Widerlegung bestätigt | std | — |
| 11 T189 §1 | Q(G)≤(3/4)^m, Gleichheitsfall; Tabelle | LEAN_OK (Teil: Tabelle C_T189:K1_tab,E3_tab,K2_tab,K3_tab,K3K1_tab,K3K2_tab,K3K3_tab,P3_tab) + NICHT_DECIDE (allgemeine Aussage über alle G nicht endlich) | std | Allgemeiner Teil im Bericht „PROVED from M5 + M6“ (T184), d. h. stützt sich auf externe Lemmata und den nicht formalisierten Mal'tsev-Abschluss Q |
| 12 T191 9 | Fill-in-Freiheit widerlegt (Grad d) | LEAN_OK (C_T191:ext_iff_not_surj,d1,d2,d3,d4,d5) | std | — |
| 13 T197 §2 | Deszendenz = triviale Holonomie | NICHT_DECIDE (allgemeiner Satz über alle Graphen) | — | Bericht gibt keinen eigenen Beweis („PROVED, standard“, Tutte/Minty zitiert) → EXTERN |
| 14 T199 §1 Fano | 7× 1 verletzt, 1× 7; min E | LEAN_OK (C_T199:fano_parity_card,fano_viol1,fano_viol7,fano_minE; E=Σ(Σx−1)² angenommen) | std | Energie E = Σ(Σx−1)² angenommen (im Bericht nicht ausgeschrieben) |
| 15 T199 §1 Gegenbeispiel | (−1,0,0,0,1,1), keine Boolesche Lösung, kein lin. Zertifikat | LEAN_OK (C_T199:xi_solves,no_boolean,rows_at_xi,no_linear_certificate) | std | — |
| 16 T199 §1 Exact-One | Ax≡1 mod 3 auf {0,1}^N; z=x+1 ∈{±1} | LEAN_OK (C_T199:exact_one_mod3,bool_iff_pm1,shift_row) | std | — |
| 17 T200 §2 | 3^k−3!·S(k,3)=3·2^k−3 | LEAN_OK (C_T200:S2,S3,admissible_formula,k1–k5,k_formula,k3_meaning) | std | — |
| 18 T201 Diamant | c(u)=c(v) in allen 6 Färbungen | LEAN_OK (C_T201:six_colourings,u_eq_v,identification,adjacent_unsat) | std | — |
| 19 T201 §2 | Diamant-Identifikation nichtlinear | LEAN_OK (C_T201:triangle_not_linear,identification_not_linear) | std | — |
| 20 T206 §2(b) | Rest/Variablen 0.8/2.2/3.3/3.8 %; Restwachstum ×7, ×3.7, ×2.8; Variablen ×2.7, ×2.5, ×2.4; „residual is about T^{1.5} over the measured range“ | LEAN_OK (Zahlen, Lesart R: C_T206:reading_R; U/O scheitern: lower_fails, upper_fails; Variablenfenster 4→8, 8→16, 16→32: var_growth) + LEAN_FALSE bedingt („≈T^1.5 über den Messbereich“: mittlerer Exponent 8→64 > 1.9 in jeder Lesart, C_T206:whole_range_exponent; 8→16 und 16→32 > 1.6, nur 32→64 in [1.4, 1.6]: doublings_R, last_doubling_M) | std | Bezugsgröße des Rests im Bericht nicht definiert (Tabelle gibt Spannen); Lesart R (Mitte, T=64: 2 364 aus Reduktionskette) ist die einzige, die alle Zahlen reproduziert, also vermutlich gemeint. „≈“ ohne Toleranz im Bericht: LEAN_FALSE nur unter Toleranz ≤ 0.4 im Exponenten |
| 21 T207 Lemma 207.1 | Q absorbierend ⇒ r_Q ≥ H_max | LEAN_OK (C_T207:absorbing_iter,obs_triangular,obs_rank) | std | — |
| 22 T209 Fail-fast | Meet-in-the-Middle 2³+2³ | NICHT_DECIDE (Laufzeitaussage über Algorithmus, kein Satz im Wortlaut) | — | Laufzeitaussage, kein Satz |
| 23 T210 Tab 4 | Fano 3Σx=7 ⇒ 0≡1 mod 3; Arc-Konsistenz Fixpunkt | LEAN_OK (C_T210:sum_lines,occurrences,fano_no_F3_solution,arc_consistent) | std | — |
| 24 T211 §5 Unvollständigkeit | drei paarweise überlappende, gemeinsam punktfreie Mengen | LEAN_OK (C_T211:per_point_triangle,tree_ie_not_exact; Naiman–Wynn EXTERN) | std | Naiman–Wynn EXTERN |
| 25 T211 §5 Messung | N≤14: 185 Instanzen, 176 exakt | NICHT_DECIDE (Messung) | — | Messdaten nur im Skript |
| 26 T211 Korrektur | Eigentümerinstanz \|A\|=2, \|E_aef\|=2 | LEAN_OK (C_T211:card_A,forces_aef,E_aef_covers) | std | — |
| 27 T212 §1 Fano | \|A\|=8, \|E_i\|=2, Schnitt 1111111, Zeugen | LEAN_OK (C_T212:card_A,card_E,cap_point,witness_Q,witness_F2) | std | — |
| 28 T213 Fano/GF(3)-blind | k_min^ℚ=2 (Rang 7/8, 8/8); GF(3)-blind k=1 | LEAN_OK (C_T213:p_in_A,p_delta,rank7,order1_fails,order2_witness,order1_F2,blind_A_card,blind_order1) | std | — |
| 29 T213 §4 Messung | 2572 zufällige UNSAT | NICHT_DECIDE (Messung) | — | Messdaten nur im Skript |
| 30 T214 Zahlen | K₄/K₅/K₆ Schranken | LEAN_OK (Teil: Arithmetik C_T214:comparisons,order2_growth) + NICHT_DECIDE (Ordnungszahlen aus Skript-Enumeration) | std | Ordnungszahlen nur aus Skript-Enumeration, kein Beweis im Bericht |
| 31 T215 K₄-Diamant | Boden-Schranke C ≤ 0 | LEAN_OK (C_T215:floor_diamond) | std | Kodierung (x,y) ↔ z kanonisch; L, R aus checks/T215 |
| 32 T215 Beispiel | ⟨L^{⊗m},R⊗L^{⊗(m−1)}⟩=0; Lösungen 3^m, 4·3^{m−1} | LEAN_OK (C_T215:factorised_law,inner_zero (alle m),sols (alle m),rank_full (alle m); allgemeiner Beweis über Distributivität statt Enumeration) | std | Kodierung (x,y) ↔ z kanonisch; L, R aus checks/T215 |
| 33 T217 K_n | \|A\|=4^n; Profile C(n+3,3); kein Profil mit E… | LEAN_OK (Teil: C_T217:vertex_states,profile_counts,no_zero) + NICHT_DECIDE (Gewichtsformel allgemein) | std | allgemeine Gewichtsformel ohne vollständigen Beweis im Bericht |
| 34 T223 Tab Fano | Fano S={1,7} rank 0; Vergleichsinstanz S={7} rank 3 | LEAN_OK (Teil: Fano C_T223:spectrum,rank_zero) + NICHT_DECIDE (Vergleichsinstanz nicht angegeben) | std | Vergleichsinstanz im Bericht nicht angegeben |
| 35 T223 Tab | D_aX_{a⊕b}D_b=\|a⟩⟨b\|; 340 Matrixeinheiten | LEAN_OK (C_T223:matrix_unit (alle k),count_units) | std | — |
| 36 T227 §1 Z.4 | Kontrollfall 4 Bit über F₂/F₃ | NICHT_DECIDE (Kontrollfall nur im Skript definiert) | — | Kontrollfall nur im Skript definiert |
| 37 T227 §2 Z.1 | ℚ, F₅, F₇ allein genügen | LEAN_OK (Teil: Mechanismus C_T227:wt_le,mod_q,crt,crt_exact) + NICHT_DECIDE (Kontrollfall-Zahlen) | std | Kontrollfall nur im Skript definiert |
| 38 T229 §1 Z.5 | Kontrollfall 7 Bit \|I\|=20 | NICHT_DECIDE (Kontrollfall nur im Skript) | — | Kontrollfall nur im Skript definiert |
| 39 T229 §2 | F₃-Hülle 40 Punkte, 20 spurious | NICHT_DECIDE (Hüllen-Algorithmus reihenfolgeabhängig, Instanz im Skript) | — | Instanz und Hüllen-Algorithmus nur im Skript |
| 40 T230 §1 Z.6 | ℤ-Gitter 7 Ext., 20 Zustände | NICHT_DECIDE (T229-Instanz nur im Skript) | — | T229-Instanz nur im Skript |
| 41 T230 §1 Z.7 | Mod-4: 6 Zustände, det(J−I)=4, F₂-Hülle 16, ungerade p 32 | LEAN_OK (Teil: C_T230:six_states,states_desc,det_JI,lattice_iff,F2_hull,F2_hull_card,odd_hull) + NICHT_DECIDE (Extensionszahl) | std | Extensionszahl hängt an Skriptinstanz |
| 42 T230 §1 Z.8 | 8ℤ⊊4ℤ⊊2ℤ⊊ℤ | LEAN_OK (C_T230:chain) | std | — |
| 43 T232 §1 Z.1 | δ_h(c)=1−(c−h)² exakter Selektor | LEAN_OK (C_T232:selector,select_sum) | std | — |
| 44 T234 §1 Z.3 | Leck-Lemma | LEAN_OK (C_T234:sgn_eq,alt_sum_zero,leak (allgemein),coeff_sum) | std | — |
| 45 T234 §2 Z.4 | H_± , H_+−H_−=(1−z)^m, Ableitungen | LEAN_OK (C_T234:diff,Hp_zero,Hm_zero,derivs_agree) | std | — |
| 46 T236 §1 Z.1 | 256 / 4096 / 33 792 | LEAN_OK (C_T236:maps2,affine_params,affine_injective,start_cases) | std | — |
| 47 T236 §1 Z.2 | 3-Bit-Tabelle Budget 0..3 | NICHT_DECIDE (Brute-Force über skriptdefiniertes Budgetmodell) | — | Budgetmodell nur im Skript |
| 48 T236 §1 Z.3 | 43.02 % → 70.64 % | LEAN_OK (C_T236:pct_global,pct_pointwise) | std | — |
| 49 T237 §1 Z.5 | Leck-Lemma mit Φ_k, k<s; d_s | LEAN_OK (Teil: C_T237:leak,leak_Phi,d_s,top_monomial) + NICHT_DECIDE (Ausschlussaussage bei k=s im Modellkontext) | std | Ausschlussaussage bei k = s hängt am Modellkontext (nicht im Bericht definiert) |
| 50 T239 §1 Z.1 | Verschmelzbarkeit über Interface-Matrix | LEAN_OK (C_T239:merge_iff,perms_are_all) | std | — |
| 51 T239 §1 Z.2 | Tabelle über 512 Matrizen | LEAN_OK (C_T239:table) | std | — |
| 52 T239 §1 Z.3 | genau 15 minimale inkompatible Muster | LEAN_OK (C_T239:fifteen_minimal (als Mengengleichheit über m<512 + Nodup + Länge 15),witness_le4) | std | — |
| 53 T239 §1 Z.4 | drei Kreuzkanten | LEAN_OK (C_T239:three_edges,three_edges_count) | std | — |
| 54 T240 §1 Z.1 | Modell 2-Bit: 4 Codes, 30 Zustände | NICHT_DECIDE (Modellparameter nur im Skript) | — | Modell nur im Skript |
| 55 T240 §1 Z.2 | 6 170 / 44 790 Prädikate | NICHT_DECIDE (Skriptmodell; Summen konsistent C_T240:sums) | std | Modell nur im Skript |
| 56 T240 §1 Z.3 | 9 abgelehnte Diagonaleingaben | NICHT_DECIDE (Skriptmodell) | — | Modell nur im Skript |
| 57 T240 §1 Z.4 | unerreichter Code ändert Zeugengröße | NICHT_DECIDE (Skriptmodell) | — | Modell nur im Skript |
| 58 T240 §2 | Rückwärtshülle saturiert | NICHT_DECIDE (Skriptmodell) | — | Modell nur im Skript |
| 59 T241 §1 Z.3 | 1 528 akzeptierend | NICHT_DECIDE (Maschinenenumeration Skriptmodell) | — | Maschinenmodell nur im Skript |
| 60 T241 §1 Z.4 | Zwei-Zustands-Tabelle | NICHT_DECIDE (Skriptmodell; Konsistenz C_T241:accepting,cone_total,per_time_bounds) | std | Maschinenmodell nur im Skript |
| 61 T241 §1 Z.5 | 10 214 → 5 000 (korrigiert 4 966) | LEAN_OK (C_T241:witness_total,percentages — Korrektur arithmetisch bestätigt) | std | — |
| 62 T242 §1 Z.1 | T240-Modell Ordnungen | NICHT_DECIDE (Skriptmodell) | — | Modell nur im Skript |
| 63 T242 §1 Z.4 | scharf: (k+1)-Würfel minus Punkt | LEAN_OK (C_T242:moments_vanish (alle k),support_full) | std | — |
| 64 T243 §2 Tab. | Tabelle t=1..6 | NICHT_DECIDE (Skriptmodell; Σ-Zeile konsistent C_T243:sigma_row) | std | Modell nur im Skript |
| 65 T243 §2 Z.1 | Ersparnis 4.2 %, 6.6/20.3/22.0/28.3 % | LEAN_OK (C_T243:savings) | std | — |
| 66 T246 §1 Z.2 | genau 9 partielle Abbildungen | LEAN_OK (C_T246:card_PM) | std | — |
| 67 T246 §1 Z.3 | Klassen id/NOT/Reset | LEAN_OK (C_T246:classes,reset_iff) | std | — |
| 68 T246 §1 Z.5 | 1 522 Läufe, 1 494/28 | NICHT_DECIDE (Messung über T241-Läufe) | — | Messdaten nur im Skript |
| 69 T246 §2 | 6 der 28 Läufe nutzen Parität | LEAN_OK (Teil: „4 von 9 bedingt“ C_T246:card_conditional,card_total) + NICHT_DECIDE (6/28 Messung) | std | 6/28: Messdaten nur im Skript |
| 70 T247 §1 Z.1 | 9 partielle Abbildungen bilden Monoid | LEAN_OK (C_T247:comp_assoc,comp_id,card_PM) | std | — |
| 71 T247 §1 Z.3 | Intervallergebnis = 4 Bit | LEAN_OK (C_T247:four_bits) | std | — |
| 72 T247 §1 Z.4 | Rekonstruktion aus a, b, erster nicht-bij. | LEAN_OK (C_T247:step,reconstruction (alle Wortlängen)) | std | — |
| 73 T247 §1 Z.6 | 2 412 Intervalle, 3 110 Paare | NICHT_DECIDE (Messung) | — | Messdaten nur im Skript |
| 74 T247 §4 | Wurzeltypen über 2 062 Zellen | NICHT_DECIDE (Messung) | — | Messdaten nur im Skript |
| 75 T248 §1 Z.1 | Zeuge nur bei bijektiven Ereignissen | LEAN_OK (C_T248:nonbij_fix_write,conditional_fix_read,bij_write_free,empty_invalid) | std | — |
| 76 T248 §1 Z.5 | 6 Besuchsworte, 4 mit Paritätsentscheidung | LEAN_OK (Teil: Beispiel C_T248:example_comp) + NICHT_DECIDE (Zählung 6/4 Messung) | std | Zählung 6/4: Messdaten nur im Skript |
| 77 T252 §1 Z.4 | Moser-Spindel via Diamant-Vererbung unerfüllbar | LEAN_OK (C_T252:diamond_inherit,moser_unsat_by_inheritance; eigene Knotennummerierung) | std | eigene Knotennummerierung der Moser-Spindel |
| 78 T252 §3 Z.1 | ∃a,b: x+a+b=1 ∧ y+a+b=1 ⇔ x=y | LEAN_OK (C_T252:copy_identity) | std | — |
| 79 T253 §2 (i) | B_max^{α^k}=2^{n²/2} < n·2^{n²}; Beispiel | LEAN_OK (C_T253:budget,lt_clock,example_value) | std | — |
| 80 T254 §9 Regel | affine Kontraktion e↔(a∧b) | LEAN_OK (C_T254:contraction_rule) | std | — |
| 81 T254 §10 (4) | „Soundness erzwingt nicht-volle Gatter“ (WIDERLEGT laut Bericht) | LEAN_OK (C_T254:and_graph_full — Widerlegung bestätigt) | std | — |
| 82 T254 §14 (1)–(4) | c=ab, d=(1⊕a)b volle AND-Gatter, c⊕d⊕b=0 | LEAN_OK (Teil: C_T254:two_gates,time_shift) + NICHT_DECIDE (Einbettung in Diagonal-Kontext) | std | Einbettung in den Diagonal-Kontext nicht im Bericht definiert |
| 83 T256 §10 #4 | Q(λ)=λ₁λ₂λ₃… verschwindet | LEAN_OK (C_T256:Q_vanishes) | std | — |
| 84 T256 §17 #1 | D_v=½(w²−Σw_u²); Beispiel w=8 | LEAN_OK (C_T256:D_5111,D_3320,D_pairs) | std | — |
| 85 T257 §9 | Grover: 3/8 → 27/32 | LEAN_OK (Teil: C_T257:three_of_eight,grover,values) + NICHT_DECIDE (quantenmechanische Einbettung) | std | quantenmechanische Einbettung nicht formalisiert |
| 86 T258 §5 Konj. | „Keine Zwillinge ⇒ H(R_n)=0“ (WIDERLEGT laut Bericht) | LEAN_OK (C_T258:columns,no_twins,nonzero_cols,R_full,H_nontrivial — Widerlegung bestätigt) | std | — |
| 87 T264 Thm 264.1 | K(n)=(3ⁿ+3)/6=S(n,1)+S(n,2)+S(n,3) | LEAN_OK (C_T264:stirling_closed,k_multiset,card_fixedBy,burnside,orbit_count; alle n≥1) | std | — |
| 88 T265 V13 Prop 9.23 | Orbitgröße (3)_j | LEAN_OK (C_T265:fixer_card,orbit_size; K(b) via C_T264) | std | — |
| 89 T266 V14 Prop 9.27 | drei One-Hot-Produkte = a+b+c−2(ab+ac+bc)+3abc | LEAN_OK (C_T266:one_hot_sum,mod2) | std | — |
| 90 T270 §1 Korrektur | Clique- vs. Independent-Blow-up | LEAN_OK (C_T270:clique_blowup_not_3col,indep_blowup_3col,indep_blowup_not_2col; Instanz s=2, Dreieck) | std | Instanz s = 2, Dreieck (wie VERIFIED im Bericht) |
| 91 T270 Bsp 270.1 | H=[[1,1],[1,−1]], Hf=(2,0), t-fach | LEAN_OK (C_T270:H_inv,Hf_eq,HinvT_g_eq,Hf_tensor,dual_tensor,Z_eq,Z_hat_eq; alle t) | std | — |
| 92 T270 Thm 270.4 | Boolesche Starrheit | LEAN_OK (C_T270:boolean_rigidity (alle n),bool_zero_sum_free,nnreal_zero_sum_free) | std | — |
| 93 T270 Prop 270.7 | WHT von E: Ê(z)=3−2\|z\| ≠ 0 | LEAN_OK (Teil: C_T270:wht_E,wht_E_ne_zero,E_decomp,wht_Podd_support) + NICHT_DECIDE (Möbius-Kreuzentwicklung) | std | Möbius-Kreuzentwicklung ohne vollständigen Beweis im Bericht |
| 94 T272 Cor 3.1 | Z(C_ℓ)=tr M^ℓ=L_ℓ=#Matchings; Dreiecke 3; Produktformel | LEAN_OK (Teil: C_T272:trace_eq_matchings (ℓ=3..12),trace_lucas (alle ℓ)) + NICHT_DECIDE (Dreieck Z=3, Produktformel über Extremalklasse) | std | Dreieck mit Zusatz-Singleton und Komponentenstruktur (V22 Thm 3.3) im Bericht nicht definiert; Produktformel nur Beweisskizze |

## Zählung

- LEAN_OK (vollständig, kompiliert rc=0): 56
- LEAN_OK (Teil) + NICHT_DECIDE (Rest) = TEIL: 14
- NICHT_DECIDE: 23 (kein Ressourcen-Grund mehr; Gründe: Skriptmodell/Messung, kein Beweis im Bericht, EXTERN — siehe Spalte offene Annahmen)
- UNKLAR: 0
- BEREITS_FORMAL: 0
- LEAN_FALSE: 1 (Z. 20 T206, bedingt; Zahlen selbst LEAN_OK)

Kompiliert rc=0 (44 Dateien): C_T184 185 186 187 189 191 199 200 201 206 207 210 211 212 213 214 215 217 223 227 230 232 234 236 237 239 240 241 242 243 246 247 248 252 253 254 256 257 258 264 265 266 270 272.
C_T215: Enumeration (rc=137 OOM) am 2026-12-05 durch allgemeinen Beweis ersetzt (Distributivität, alle m), jetzt rc=0. C_T206: Lesarten U/O/M/R ergänzt, rc=0.
Alle Nachläufe ab C_T252 mit `flock <lock> systemd-run --scope -p MemoryMax=6G -p MemorySwapMax=0 … timeout 900 lake env lean -j1`.

## LEAN_FALSE

- Z. 20, T206 §2(b), Bericht Z. 41: „the residual is about T^{1.5} over the measured range“. Über T = 8 → 64 ist der mittlere Exponent je Verdopplung in jeder Lesart der Rest-Spanne > 1.9 (C_T206:whole_range_exponent); 8→16 (≈ 2.80) und 16→32 (≈ 1.87) liegen über 1.6, nur 32→64 (≈ 1.47 bzw. 1.52) liegt in [1.4, 1.6] (doublings_R, last_doubling_M). Bedingt: „≈“ hat im Bericht keine Toleranz; falsch für jede Toleranz ≤ 0.4 im Exponenten (offene Annahme).

Sonst keine. Zwei Einträge, die der Bericht selbst als WIDERLEGT führt (Z. 81 T254 §10(4), Z. 86 T258 §5), wurden in Lean als Widerlegung bestätigt; Z. 10 (T187) ebenso.
