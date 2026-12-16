// Generated once from the Python original (data tables verbatim); see Reproduce section in the .md.
pub const RES: [&str; 3] = ["LEAN-RESULT-T000-T090.md", "LEAN-RESULT-T091-T180.md", "LEAN-RESULT-T181-T272.md"];
pub const STOP: [&str; 8] = ["Beweis", "Induktion", "Kodierung", "Teil", "alle", "allgemein", "lean", "neue"];
pub const T363F: &str = "theory/T363-recursive-branch-contraction-2026-12-05.md";
pub const OUTIMP: &str = "T281→T279, T282→T281, T283→T281, T288→T287, T296→T294, T297→T294, T297→T296 (lean/T2xx_*.lean, `import`)";
pub const H21_TXT: &str = "**H-21 (BEWIESEN, Lean `H21.h21`, `H21.h21_gf`; T363:623; Status laut Register: unbekannt, rc=0 nur im T363-Bericht).**\nPrämissen von `h21` (lean/T363_H21.lean:197-201): (P1) `Vs : Submodule (ZMod 2) (Matrix n n (ZMod 2))`, alle C symmetrisch;\n(P2) alle Ränge ≤ 2k; (P3) endlicher Körper F ⊇ F₂ mit 2k·[F:F₂] + 2 < |F| (von `h21_gf` mit GF(2^s) selbst geliefert).\nFolgerungsschritt (P4, T363:629): Polaridentität q(t₀+u) = q(t₀)+q(u)+q(0)+B_q(t₀,u) (V26 §6.2, Prosa).\n\n| Prämisse | formaler Lieferant aus T000–T272 | Befund |\n|---|---|---|\n| P1 Raum symmetrischer F₂-Formen | keiner | Alle Rang-Sätze in T000–T272 betreffen Einzelmatrizen (C_T001.cut_rank_two über ℚ; C_T008.A0_rank_two; C_T009c–f Hesse-Ränge über ℂ; C_T076b über ℚ; C_T185/C_T186 Determinanten/Bilder über ℚ/F₂/F₃). Keiner ist eine Aussage über einen F₂-Raum symmetrischer Formen. |\n| P2 Ränge ≤ 2k auf ganz V | keiner | Lücke: keine formale Rangschranke für den Polarraum V = {B_q : q ∈ Q\\|_S} irgendeiner T000–T272-Instanz. |\n| P3 Körperbedingung | intern (`h21_gf`) | gedeckt, ohne T000–T272. |\n| P4 Polaridentität | für produkterzeugtes Q: C_T070.residual_conservation (K2) und T363P.prod_polar | für Produkte q = ℓ·k formal (BEDINGT über Instanziierung); für allgemeines quadratisches q nur Prosa. |\n| Boolescher Schritt 21.7 (`prod_affine`: l(l+c) = (1+c)l) | C_T254.contraction_rule (K3) | gleiche Art Aussage (Wertepaar ausgeschlossen/fixiert ⇒ Produkt affin), verschiedene Formulierung; keine exakte Prämissendeckung. |\n\n**Exakte Lücke H-21 ↔ T000–T272:** Kein formaler Satz aus T000–T272 liefert (P1)+(P2) für ein konkretes Q|_S. H-21 ist eigenständig BEWIESEN; seine\nAnwendung auf Korpus-Instanzen braucht eine Rangschranke ≤ 2k des Polarraums (bzw. ν₀ ≤ k für produkterzeugtes Q, 21.7, das selbst auf V26 Thm 5.1 = Prosa ruht).";
pub const MI21_TXT: &str = "**MI-21 (OFFEN; T363:587-590, geschärft 21.10(4) T363:698-702, 23.9/23.11).** Benötigt für hull-geschlossene Residuen mit ν* = ω(log n):\n(M1) wohlfundiertes Maß ν* (T363P.nu, `nu_mono`, `nu_contraction`, `nu_drop_iff`, `pair_drop`, `greedy_contraction`: formal, H03–H05);\n(M2) je Schritt eine erfüllbarkeitserhaltende Restriktion: `T363R3.sat_iff_commit` mit Prämisse hR: ∀ z, Sol z → Sol (R z) ∧ val (R z) = t (lean/T363_Retr3.lean:68-70);\n(M3) polynomielle Auffindbarkeit; (M4) Abfall von ν* bis O(log n).\n\n| Teil | formaler Lieferant aus T000–T272 | was er liefert | was fehlt |\n|---|---|---|---|\n| M2, AND-Definitionen | C_T254.contraction_rule (N171), T254 §9 | lokale, zertifizierte affine Ersetzung bei abgeleiteter Ausschlussklausel (R = id, da die Klausel aus Sol folgt) | Ableitung der Ausschlussklausel; nach K3 an Cl-Fixpunkten schon durch 21.2 erledigt, wenn die Klausel in Q liegt |\n| M2, definierte Variablen über F₃ | C_T174b.lemma_174_1, C_T174.elimination_sum, C_T232.select_sum | zählerhaltende Elimination definierter Variablen (F₃) | Übertragung auf F₂/ν*: Parallele zu T363AD.elim_and, keine Prämissendeckung |\n| M2, Soundness linearer Schritte | C_T151.f3_equiv, C_T199.no_linear_certificate, (F14 SAC_Soundness, Status unbekannt) | Kodierung Exact-One ⇔ F₃-System; lineare Zertifikate scheitern, sobald eine nicht-Boolesche Lösung existiert | entspricht T363S.affine_barrier (Hülle aff(Sol)), keine exakte Prämissendeckung (ℤ/CommRing vs. Körper) |\n| M3, Suche | C_T178b.binary_search (N112): B monoton ⇒ Binärsuche liefert minimales ρ | Suchmuster bei gegebenem monotonem Entscheidungsorakel | kein Orakel für „Commit im Kern C* mit Zertifikat“; T363 §23.11: Zertifizierung ⇔ SAT |\n| M1/M4 | keiner aus T000–T272 | — | ganz in T363 (H03–H05) |\n\n**Exakte Lücke MI-21:** Kein formaler Satz (weder T000–T272 noch T363) liefert für hull-geschlossene (S, Q|_S) mit ν* = ω(log n) die Existenz einer polynomiell\nauffindbaren Folge von Commits, die jeweils die Prämisse hR von `sat_iff_commit` erfüllen und ν* senken. Die T000–T272-Bestände liefern nur lokale\nSchrittregeln (K3, K4/K5) und ein Suchmuster (C_T178b). Nach T254:141 (§9 Folgerung 4) und T363 §23.11 ist das Zertifikat für einen Commit eine eingeschränkte\nWiderlegung; „Global compression is OPEN“ (T254:144). T363 §23.16 (WIDERLEGT: universelle Gültigkeit von (A), Lean `cex_no_retract3`, `cex_moments`) begrenzt die\ntranslationsbasierte Konstruktion. Keine Härteaussage wird gefolgert.";
pub const EXTRA: &[(&str, Option<i64>, &str, &str, &str, &str)] = &[
    ("F01", Some(130), "formal/temporal/TEOSC.lean", "BEREITS_FORMAL", "G=NOR-Gadget, ANF, NOT/OR/AND/XOR via G, gadget_unique", "REGISTER §4 rc=0; #print axioms nicht einzeln geprüft"),
    ("F02", Some(130), "formal/temporal/TEOSCAffine.lean", "BEREITS_FORMAL", "exakte affine Normalform nf_exact/nf_affine, Fibre-/Intervallschranken", "wie F01"),
    ("F03", Some(127), "formal/temporal/Temporal.lean", "BEREITS_FORMAL", "T126/T127: compress_barrier, clock_absorb, temporal_lower_bound_abstract/_T1", "wie F01; L4 nur bedingt (T129:174)"),
    ("F04", Some(128), "formal/temporal/Jump.lean", "BEREITS_FORMAL", "T128: K-Monotonie, diagonal_flip, hard_prefix(_padded)", "wie F01"),
    ("F05", Some(129), "formal/temporal/Counting.lean", "BEREITS_FORMAL", "T129 L04/L05: Nicht-Surjektivität, card_desc, hard_prefix_circuits", "wie F01"),
    ("F06", Some(131), "formal/cutrank/CutRank.lean", "BEREITS_FORMAL", "T131/T132/T134/T135: Schnittrang-Gesetze, info_lower_bound, lower_bound_not_slowdown, or_aggregation_raises_rank", "wie F01"),
    ("F07", Some(136), "formal/uliccl/ULICCL.lean", "BEREITS_FORMAL", "T136: Horn-Hülle, link_invariance, Rang-/Informationsschranken", "wie F01"),
    ("F08", Some(160), "formal/exactone/ExactOneEquiv.lean", "BEREITS_FORMAL", "Owner §6: four_forms Sat ⇔ Hom ⇔ CQ ⇔ IntSol (1-in-3), rdf_nine_triples", "wie F01; enthält keine F_3-Aussage (T160:24)"),
    ("F09", Some(183), "formal/wstar/WStar.lean", "BEREITS_FORMAL", "w*(F(G)) ≤ 2tw+1 (wstar_le_two_tw_add_one)", "wie F01; Blowup.lean/WStarLower.lean enthalten Textkopien derselben Lemmata"),
    ("F10", Some(183), "formal/wstar/WStarLower.lean", "BEREITS_FORMAL", "untere Schranke w* (treeConvex, Helly)", "wie F01"),
    ("F11", Some(183), "formal/wstar/Blowup.lean", "BEREITS_FORMAL", "twLe_blowup: Breite k ⇒ 2k+1 für 2-Blow-up", "wie F01"),
    ("F12", None, "formal/acc0l3/ACC0L3.lean", "BEREITS_FORMAL", "OR_n kein AND GF(3)-linearer (Un)gleichungen; GF(3)-affine Boolesche Funktion = Literal", "wie F01; kein T-Bericht (Director 2026-11-20)"),
    ("F13", Some(183), "lean/Diagonal183.lean", "BEREITS_FORMAL", "Lemmas 183.59/183.60/(W): diagonal_incomplete, every_format_incomplete (abstrakt, parametrisch in acc)", "REGISTER §4 rc=0; nur propext (T257:37)"),
    ("F14", None, "lean/SAC_Soundness.lean", "STATUS_UNBEKANNT", "SAC-Soundness: ℤ-Kombinationen, Unit-Regeln, SAC-Widerlegung korrekt", "nicht in REGISTER §4; nur TVM-hyperplane-avoidance-2026-12-05.md:566 meldet kernel-geprüft")
];
pub const T363: &[(&str, &str, &str, &str, Option<i64>)] = &[
    ("H01", "T363_H21", "h21, h21_gf, pencil, prod_affine", "H-21: Raum symm. F₂-Formen, alle Ränge ≤ 2k ⇒ ∃ W, codim ≤ 2ks², total isotrop", Some(623)),
    ("H02", "T363_Quot", "sub_char, coset_sum", "21.2 Rang-0-Schicht = exakter Quotient", Some(538)),
    ("H03", "T363_Pack", "branch_decomp, nu_mono, nu_contraction, nu_drop_iff, maximum_le_two_maximal, trivial_core", "21.9 3^ν, ν*-Monotonie/Kontraktion/Kerngesetz", Some(670)),
    ("H04", "T363_PairDrop", "pair_drop", "23.10 Kodim-2-Abfall ν*−1 (Datei enthält Kopie von T363_Pack)", Some(862)),
    ("H05", "T363_Greedy", "greedy_contraction", "23.8 Greedy-Gesetz", Some(737)),
    ("H06", "T363_Alg", "one3_mod, mod2_weak, lk_affine_gen, proj_absorb, lin_autarky_trivial", "23.1/23.3/23.7/23.10", Some(707)),
    ("H07", "T363_Select", "lemmaE, affine_barrier, retract_*", "§17/§18, 23.2 affine Barriere", Some(393)),
    ("H08", "T363_Retr3", "shift_prod, shift_rule, adm_closed, retract3, sat_iff_commit, cex_*, moment_invariant", "23.14 Dreiwert-Translationsretraktion; 23.16 Gegenbeispiel", Some(816)),
    ("H09", "T363_AndDef", "elim_and, deg_control", "23.18 AND-Definition-Elimination", Some(948)),
    ("H10", "T363_Polar", "prod_polar, prod_shift, third_diff, contract_witness, uv_affine_on_slice, product_preserved", "23.19 Polar-Kontraktionen", Some(964)),
    ("H11", "T363_AndRank", "L_uv, subst_product, rank_law, rank_restrict, cex_*, search_complete", "23.20 AND-Elimination: Rang-Gesetz, Pivot-Suche", Some(1039)),
    ("H12", "T363_Elim", "elim_exact", "19.1 exakte Ein-Variablen-Elimination", Some(477)),
    ("H13", "T363_Compose", "propH, y_step, or_unsat", "T363 frühe Abschnitte", Some(134)),
    ("H14", "T363_Nullity", "coord_determines, boolean_solutions_le, conditioning_lossless", "ohne rc-Beleg im Bericht", None),
    ("H15", "T363_Repair", "flip_two, split_commit", "ohne rc-Beleg im Bericht", None)
];
pub const E: &[(i64, i64, &str, &str, &str, &str)] = &[
    (8, 9, "theory/T8-pfaffian-tangency*.md:77", "T9 Thm T9-C (Rang 2kℓ+2 an diag(B_k,B_ℓ), alle k,ℓ)", "TEIL", "N007 (nur k=ℓ=2: X4_rank=10)"),
    (8, 7, "theory/T8-pfaffian-tangency*.md:81", "T7: pc(perm_4) ≤ 2·dc = 30", "NEIN", "N004 deckt nur K33-Gegenbeispiel"),
    (9, 8, "theory/T9-singular-locus*.md:116-119", "Lemma T8-B, T8 §8 (Korang 2)", "NEIN", "N005 deckt nur T8 §2"),
    (15, 10, "theory/T15-cubic-bound-audit*.md:96", "ELSW-Schranke (T10; EXTERN)", "NEIN", "N011 nur Rechenzeuge"),
    (66, 52, "theory/T66-compression*.md:37", "T52 signierte Zählungen D_J", "NEIN", "N033 nur §9-Gegenbeispiel"),
    (67, 66, "theory/T67-counterexample*.md:27", "T66 Thm 10.6 [H]", "NEIN", "N041/N042 nur §6"),
    (67, 38, "theory/T67-counterexample*.md:9", "T38 O2: Zähler-MSB d = 2^{n−1}+1", "TEIL", "Wert formal nur in C_T066.nilpotency_index/values (m=2..5, N042), nicht in C_T038"),
    (69, 70, "theory/T69-masked*.md:36", "T70 Prop 1, Prop 3", "NEIN", "N045 nur Thm 2"),
    (76, 73, "theory/T76-ofa-rsc*.md:91", "T73 Zähl-Obergrenze", "NEIN", "N046 nur Rundungs-Widerlegung"),
    (77, 76, "theory/T77-hac*.md:47", "T76 Grad-Lemma, §6, §11", "NEIN", "N048–N052 andere Teile"),
    (100, 52, "/root/contracts/T100-OWNER-INTEGRATED*.md:7", "Ein-Vorkommen-Eigenschaft der T52-Kodierung", "NEIN", "—"),
    (101, 52, "theory/T101-L4*.md:1,5", "T52-Kodierung (verneint als Eigenschaft)", "NEIN", "—"),
    (106, 98, "/root/contracts/T106-DIRECT-DECISION*.md:4", "Konstanten-Gadget (T98)", "JA", "N055 C_T98.constants"),
    (111, 110, "/root/contracts/T111-PRIME-POWER*.md:6", "T110 S1 (ungerades m lösbar)", "NEIN", "überholt: C_T111.v4_spectrum beweist ALLE m direkt (LEAN-RESULT-T091-T180.md:165)"),
    (127, 126, "theory/T127-closure-mission*.md:18", "T126 §2", "TEIL", "F03 (Temporal.lean, T126/T127 gemeinsam)"),
    (128, 127, "theory/T128-joint-compression*.md:123", "T127.B(b) Bruchstelle", "NEIN", "F03 nur abstrakt/bedingt"),
    (129, 128, "theory/T129-barrier*.md:13,82", "T128.R (Relativierung, BGS)", "NEIN", "Meta-Argument; F04 nur kombinatorischer Kern"),
    (131, 132, "theory/T131-ucgrl*.md:13", "T132 UCRPML-7 (Korrektur)", "JA", "F06 (CutRank.lean deckt T131/T132)"),
    (134, 133, "theory/T134-crgdl*.md:33", "T133 CTOC (bedingt)", "NEIN", "N089 nur Feldabhängigkeit"),
    (160, 130, "theory/T160-temporal-exact-one*.md:7,13", "TEOSC gadget_unique, nf_affine", "JA", "F01, F02"),
    (160, 101, "theory/T160-temporal-exact-one*.md:19", "Eindeutige Fortsetzung auf T101-Compiles", "NEIN", "N062/N063 andere Teile"),
    (162, 130, "theory/T162-*.md:4,36", "TEOSC xor_via_G, gadget_unique, nf_affine", "JA", "F01, F02"),
    (174, 160, "theory/T174-F3-delta*.md:45", "T160 LP-Parametrisierung („27/27“)", "NEIN", "C_T174.lp_compare: ∏χ(p_ij) = W nur auf 26/27 Punkten (LEAN-RESULT-T091-T180.md:172)"),
    (175, 174, "theory/T175-telescoping*.md:82", "Lemma 174.1 (Teilkontraktion)", "JA", "N108 C_T174b.lemma_174_1 (allgemein)"),
    (175, 162, "theory/T175-telescoping*.md:94", "Thm 162.1 (ranked soundness)", "NEIN", "nur Prop 162.3 formal (N102)"),
    (176, 162, "theory/T176-exact-algebraic*.md:24", "Thm 162.1; T175 §7", "NEIN", "wie oben"),
    (178, 162, "theory/T178-temporal-activation*.md:21", "Thm 162.1 (Soundness per Induktion)", "NEIN", "wie oben"),
    (200, 199, "theory/T200-kernel-direction*.md:9,27", "T199 §1 D-018-Form Az=1, z_i≠0; Kontraktion", "TEIL", "N127 C_T199.bool_iff_pm1, shift_row (Setting); Kontraktion selbst nicht formal"),
    (201, 183, "theory/T201-self-completion*.md:18", "T183 Form 1 = Σλr + Σμ(x²−x)", "NEIN", "F13 deckt nur §37 Diagonal"),
    (211, 210, "theory/T211-full-outer-join*.md:56", "T210 Azyklizität (Yannakakis)", "NEIN", "N133 nur Fano-Tabelle"),
    (239, 237, "theory/T239-finite-interface*.md:21", "T237 k-lokale Hülle", "NEIN", "N152 nur Leck-Lemma"),
    (253, 186, "theory/T253-sufficient-cert*.md:82", "T186 §4 Π₁-Prüfung", "NEIN", "N118–N121 nur §1/§2"),
    (256, 129, "theory/T256-targeted-hard*.md:90", "T129 (2) Muster", "NEIN", "—"),
    (257, 183, "theory/T257-synthesis*.md:20,37", "Bedingter Diagonalsatz 183.58–183.60", "JA", "F13 Diagonal183"),
    (257, 254, "theory/T257-synthesis*.md:63", "T254 §9 zertifizierte affine Kontraktion", "JA", "N171 C_T254.contraction_rule"),
    (257, 254, "theory/T257-synthesis*.md:78,113", "T254 §11 (L4), §14", "TEIL", "N173 C_T254.two_gates (§14 Teil); §11 nicht formal")
];
pub const LC: &[(&str, &str, i64)] = &[
    ("C_T009a", "C_T009p", 5),
    ("C_T040e", "C_T040f", 45),
    ("C_T042", "C_T042b", 28),
    ("C_T076", "C_T076b", 113),
    ("C_T100", "C_T99", 3),
    ("C_T110b", "C_T110", 2),
    ("C_T265", "C_T264", 1)
];
pub const FIND: &[(&str, &str, &str, &str, &str)] = &[
    ("K1", "BEDINGT", "Exact-One: fünf äquivalente Formen in einer Kette", "ExactOne.four_forms (F08: Sat ⇔ Hom ⇔ CQ ⇔ IntSol) und C_T151.f3_equiv (N101: (x_i²=x_i ∧ Σ=1 über F₃) ⇔ (x_i∈{0,1} ∧ genau eine 1 je Klausel)) haben dieselbe rechte bzw. linke Seite „genau ein wahres Literal je Klausel“; T363A.one3_mod (H06) liefert mod 3 ⇔ mod 4 ⇔ ℤ punktweise, C_T199.exact_one_mod3 (N127) dasselbe punktweise.", "Sat ⇔ Hom ⇔ CQ ⇔ IntSol ⇔ F₃-System mit x²=x (⇔ ℤ₄-System). Schließt die Notiz T160:24 („ExactOneEquiv enthält keine F₃-Aussage“). Brücke = Identifikation Bool ↔ {0,1} ⊂ ZMod 3 und gleiche Klausel-Kodierung (Fin 3 → Fin n vs. Fin n×Fin n×Fin n) – nur Prosa. Vier unabhängige Formalisierungen desselben Fakts (Duplikat-Cluster)."),
    ("K2", "BEDINGT", "T70 Thm 2 ist der allgemeine Fall von T363 shift_prod / prod_polar", "C_T070.residual_conservation (N045): für jeden CommRing R mit CharP R 2: (b + a·y + x·c + a·c) + (x+a)(y+c) = b + x·y. Mit R = ZMod 2, b = 0 ist das genau T363R3.shift_prod ((x+α)(y+β) = xy + αy + βx + αβ, T363:842) und, mit x=a(y), a=A d, die Produktzeile von T363P.prod_polar (T363:973 „(A) Product generators“).", "Korpus-Vorarbeit (T70, Thm 2 [U,V], T70:14) für die Identität (A) in §23.19 und die Schiebe-Regel in §23.14; im T363-Bericht nicht zitiert. Kein neuer Satz; Brücke = Instanziierung R:=ZMod 2 plus ein Ring-Umstellungsschritt (nicht in Lean ausgeführt)."),
    ("K3", "BEDINGT", "T254 §9 liefert den Operator für die Zeile „AND-Definition“ der Rangfiltration T363 §21.4", "C_T254.contraction_rule (N171): ∀ α β a b e : Bool, ¬(a=α ∧ b=β) → (e = a∧b ↔ e = repl α β a b), repl affin (T254:125-132, vier Fälle). T363:577 führt die Zeile „rank 2, λ ∉ span{1,u,v}: λ = u·v, AND-Definition“ als „not used by any current operator“; T363:576 führt die Zeile „λ ∈ span{1,u,v}: 2-Klausel zwischen affinen Formen“. Eine solche 2-Klausel auf demselben Faktorpaar (u,v) ist genau die Prämisse ¬(u=α ∧ v=β).", "Liegen in Q|_S eine AND-Definition λ′ = u·v und eine Zeile-3-Klausel auf demselben Paar (u,v), so ist λ′ auf Sol affin (= repl). Zusatzbeobachtung (Prosa): beide Elemente haben dieselbe Polarform u∧v, ihre Summe liegt also in der Rang-0-Schicht Q₀; an einem Cl-Fixpunkt (21.2, T363Q.coset_sum) ist die Ersetzung daher schon vollzogen. Offen bleibt nur die AND-Definition OHNE abgeleitete Ausschlussklausel; T254:141 (§9 Folgerung 4: „Exclusions are restricted refutations“) ist dieselbe Aussage wie T363 §23.11 („Certification ⇔ SAT“) – Vorarbeit, nicht zitiert. Brücken (Bool ↔ ZMod 2; Zeile-3-Element = Ausschlussklausel) nur Prosa."),
    ("K4", "BEDINGT", "T175 Teilkontraktion jetzt auf allgemeinem formalem Lemma", "T175:82 („owner-telescoping + T174-Lemma 174.1 → F_g = partial contraction“) nutzt Lemma 174.1; C_T174b.lemma_174_1 (N108) beweist es allgemein unter: Eingang von Gatter g hängt nur von früheren Gattern ab; Wertebereich endlich, nichtleer. C_T175.telescope (N109) ist formal.", "Prämissen von C_T174b sind die Topologie-Ordnung der T175-Schaltkreise (Prosa) und F₃ (endlich). Damit ist die T175-Kombination bis auf diese Prosa-Brücke formal gedeckt."),
    ("K5", "BEDINGT", "C_T174.elimination_sum ist Instanz von C_T232.select_sum", "C_T232.select_sum: ∀ F h, Σ_c δ h c · F c = F h mit δ h c = 1 − (c−h)² (C_T232:9). C_T174.elimination_sum: Σ_c (1 − (c − ab)²) F c = F(ab).", "h := a·b. Duplikat; T174 Z.18 und T232 Z.11 sind derselbe Satz. Strukturparallele (keine Implikation, anderer Körper/Quantor): T363AD.elim_and (F₂, ∃p) und T363E.elim_exact – Elimination einer definierten Variable."),
    ("K6", "BEDINGT", "T200 baut auf formal geprüftem T199-Setting", "T200:9 setzt „Az = 1 über F₃, z_i ≠ 0 (T199 §1, D-018)“; C_T199.bool_iff_pm1, shift_row, exact_one_mod3 (N127) beweisen genau z = x+1 ∈ {±1} ⇔ x Boolesch und die Zeilenverschiebung.", "Setting von T200 formal gedeckt; die T199-Kontraktion (b = e_j ∓ e_i, T200:27) bleibt Prosa."),
    ("K7", "BEWIESEN (beide Seiten formal, Zitat exakt)", "T106 → T98, T131 → T132, T160/T162 → T130, T257 → T183/T254", "Zitierte Aussage ist identisch mit dem formalen Knoten (Kantenliste, Prämisse JA).", "Keine neue Aussage; nur formal gedeckte Bericht-Kanten. T257-Synthesetabelle (T257:63) hat damit Lean-Rückhalt für die Zeile T254 §9.")
];
pub const GAPS: &[(&str, &str)] = &[
    ("L1", "Thm 162.1 (ranked soundness) trägt T175:94, T176:24, T178:21, ist aber nicht formalisiert (nur Prop 162.3 Teil, N102). Eine Formalisierung deckt drei Berichte."),
    ("L2", "T174:45 behauptet „W identity, 27/27“ für owner-F₃-Selektor + T160-LP-Parametrisierung; C_T174.lp_compare zeigt Übereinstimmung nur auf 26/27 (Abweichung (2,2,1)). Lesart offen (LEAN-RESULT-T091-T180.md:172); nicht als WIDERLEGT gezählt."),
    ("L3", "T67:9 zitiert T38 O2 für d = 2^{n−1}+1; formal liegt der Wert in C_T066 (m=2..5), nicht in C_T038; allgemeines n nicht formal."),
    ("L4", "T8 ↔ T9 ↔ T7: gegenseitige Stützen auf T9-C, T8-B, T8 §8 und T7 dc-Schranke; formal nur Beispiele/Gegenbeispiele (N004–N010).")
];
