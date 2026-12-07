# BLOCK T136–T180 — Konsolidierung (nur Lesen der Berichte; keine neue Mathematik)

Stand: 2026-12-05. Quellen: /root/fruits/research/PNP-001/theory/T<N>-*.md. Zeilen = Zeilennummer in der jeweiligen Berichtsdatei.
Status-Legende (Status wird nie hochgestuft): BEWIESEN = "PROVED" im Bericht (elementar/Papier, bei Lean-Berichten durch Lean belegt; sonst NICHT unabhängig verifiziert, wenn der Bericht das sagt); VERIFIED-Skript = Skript-/Rechen-Check ("checked", "CONFIRMED"); BEDINGT; WIDERLEGT; OFFEN; EXTERN = fremde/zitierte Aussage, im Bericht "recalled"; CLAIMED; unklar.
Lean-Spalte: nur formal/** (12 Dateien). Lean-Kandidat: decide (endlich/entscheidbar) / kurz / schwer / n.a.
Keine Berichte für T139 (in T138 §1 dokumentiert; checks T139*), T142 (in T141 integriert), T143 (per Owner-Anweisung abgebrochen, T144 Z. 9 bzw. Z. 9 "superseded run T143").
Globaler Hinweis: In T136–T180 liegen formal Lean-belegt nur T136 (uliccl/ULICCL.lean) und Teile von T160/T162 (temporal/TEOSC.lean, `gadget_unique`, `xor_via_G`) — Details je Abschnitt.

## T136 — ULICCL: Link-Unabhängigkeit, Rank-Masking, Faser-Informationsschranke (theory/T136-uliccl-link-independence-information-bound-2026-11-29.md)
Gesamtstatus lt. Bericht Z. 3: PROVED (Lean, L01–L11, L13), bekannte Mathematik; nur Informationsschranke, KEINE Rechenzeit-Schranke; T127.B(b) OFFEN; unabhängige Verifikation steht aus. Z. 22: 20 Sätze, 0 Fehler, kein sorry, Axiome ⊆ {propext, Classical.choice, Quot.sound}.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| L01 ULICCL-1 | Reine Links sind getrennte Relation, Horn-Abschluss liest sie nie: Cl_{D,L₁}(S)=Cl_{D,L₂}(S)=Cl_D(S) | BEWIESEN (definitorisch) | 9 | formal/uliccl/ULICCL.lean:link_invariance | n.a. (erledigt) |
| L13 | Regeln R hinzufügen ändert nichts, wenn jede Regel aus R mit ableitbaren Prämissen ableitbare Konklusion hat | BEWIESEN | 10 | ULICCL.lean:Cl_conservative, Cl_mono | n.a. |
| L02 ULICCL-2 | 2^(ab) binär; 2^(mab) typisiert (m Typen); (m+1)^(ab) mit ≤1 Typ je Paar | BEWIESEN | 11 | ULICCL.lean:count_binary, count_typed, count_one_type | n.a. |
| L03 ULICCL-3 | Jeder Rang r ≤ min(a,b) über F₂ realisierbar (partielle Identität B·B'ᵀ) | BEWIESEN | 12 | ULICCL.lean:linkMat_rank, free_rank_variation | n.a. |
| L04 ULICCL-4 | Für jedes A_D, nichtleere Seiten: A_L=¬A_D ⇒ A_D∨A_L=J, rank_F₂ J=1 | BEWIESEN | 13 | ULICCL.lean:mask_to_J, J_rank, rank_masking | n.a. |
| L05 ULICCL-5 | Link-Kanten hinzufügen entfernt nie einen Walk (Distanzen mit nichtneg. Gewichten schrumpfen nur) | BEWIESEN | 14 | ULICCL.lean:Reach_add_links | n.a. |
| L06 ULICCL-6 | Ergebnis-Links x→f(x): jeder Input erreicht sein Ergebnis in einer Kante, Gewicht 1 | BEWIESEN | 15 | ULICCL.lean:result_link_dist_one | n.a. |
| L07 | 2^(2^n) Boolesche Funktionen; injektive Kodierung in k Bit braucht k ≥ 2^n (Zählargument, nichts über explizites f wie SAT) | BEWIESEN | 16 | ULICCL.lean:count_boolfun, encoding_lower | n.a. |
| L08/L10/L11 ULICCL-7/8 | b gespeicherte Bits + adaptiver Binär-Entscheidungsbaum Tiefe r mit beliebigen Binärfragen ⇒ jede Faser {H=h} hat ≤ 2^(b+r) Q-Werte, d.h. b+r ≥ ⌈log₂ M(Q\|H)⌉ | BEWIESEN | 17 | ULICCL.lean:DT, DT.image_card, info_lower, info_lower_clog | n.a. |
| L09 | Hat jede Faser ≤ 2^b Werte, genügen b Bits, r=0 (informationstheoretisch, ohne Effizienz) | BEWIESEN | 18 | ULICCL.lean:info_achievable | n.a. |
| L12 ULICCL-9 | Lineares H,Q auf F₂^d: jede Faser hat exakt 2^(rank[H;Q]−rank H) Q-Werte (=2^dim Q(ker H)) | VERIFIED-Skript (bekanntes Resultat; 1800 Fälle, 0 Abweichungen); Lean nicht gemacht | 19 | — (verwandt: formal/cutrank/CutRank.lean:delta_eq_ker_image, info_lower_bound, info_achievable) | kurz |
| L14 | bedingte Simulation rekursiver Link-Auswertung | OFFEN ("not started") | 20 | — | schwer |

- Schranken: b + r ≥ ⌈log₂ M(Q|H)⌉ (Z. 17; Fragen beliebige Binärprädikate, kostet 1 pro Frage — blind für Antwortkosten, Z. 32); Faserformel 2^(rank[H;Q]−rank H) (Z. 19, linear über F₂); Informationsschranken hier höchstens linear (Z. 33).
- Gegenbeispiele/Konsequenzen: gemischte Adjazenz A_D∨A_L ist kein Komplexitätsmaß (Cut-Rang frei wählbar, stets 1 erreichbar; Z. 26) — erklärt frühere Fehlschläge T134 CRGDL-7, T135 OR-Aggregation (U1), Z. 26–28.
- Korrekturen/Rücknahmen: keine.
- Zähl-/SAT-Gesetze: 1800 Fälle Faserformel (Z. 19: checks/T136_uliccl_linear_check.py → T136_uliccl_linear_results.json).
- Verweise: Vorgänger T134, T135 (Z. 26–28), T130 (Z. 33); Ziel T127.B(b) unverändert OFFEN (Z. 35); nicht gemacht: ULICCL-10/11, §18 Exact-One-Transfer, §20 RustedDuck (Build-Fehler conflict.rs:289, Z. 36).

## T137 — Exact-One: Koppelungs-Argumente durch Paritäts-Zwilling widerlegt (theory/T137-exact-one-coupling-twin-refutation-2026-11-29.md)
Gesamtstatus Z. 3: REFUTED (Ansatz A, elementarer Beweis); BARRIER (B, Relativierung); CONDITIONAL/KNOWN (C, Grohe 2007). Keine Schranke, kein Abschluss; Neuheit nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| A | Zwilling X_H: x_a+x_b+x_c≡1 (mod 2) auf denselben Hyperkanten H wie Exact-One-Instanz Φ; teilt jede Eigenschaft von H, wird per Gauß in O(n·m²) gelöst. Jedes nur von H abhängige Argument beweist dieselbe (falsche) Schranke für X_H. Jedes gültige Argument muss eine Eigenschaft von E={100,010,001} nutzen, die Parität nicht hat | WIDERLEGT (als Beweisroute; elementar bewiesen) | 7–12 | — (ExactOneEquiv.lean behandelt nur SAT↔Hom↔CQ↔Int, nicht dies) | kurz |
| B | Parität hat Maltsev-Polymorphismus x−y+z, E nur Projektionen; "projection-only ⇒ CSP(E)∉P" muss für Orakelmaschinen scheitern (CSP(E)∈P^TQBF); auf beschränkter Baumweite ist CSP(E) polynomiell | BARRIER (Zitate Schaefer 1978, Bulatov–Jeavons–Krokhin: EXTERN, "recalled") | 15–17 | — | n.a. |
| C | Grohe (JACM 2007): beschränkte Stelligkeit, CSP über Klasse in P ⇔ Kerne beschränkte Baumweite, falls FPT≠W[1]; "unbeschränkte tw ⇒ ∉P" bedingt auf FPT≠W[1] (⇒P≠NP) | BEDINGT / EXTERN | 20 | — | n.a. |

- Schranken: keine.
- Gegenbeispiel: Paritäts-Zwilling X_H (Z. 8–12).
- Korrekturen: "global consistency of local decisions"-Heuristik ebenfalls widerlegt (Z. 12).
- Folgerung (Z. 23): minimale Beweisform muss (i) E-vs-Parität-sensitiv, (ii) unbeschränkte Baumweite, (iii) nicht-relativierend/nicht-natürlich/nicht-algebrisierend sein; kein bestehendes PNP-001-Resultat (T130, T134–T136, CTOC, USCCL, Blow-Up Graph) erfüllt (i) — alle durch den Zwilling als Beweisschritte widerlegt.
- Verweise: T136 (Dependency-Layer D), T130, T134–T136.

## T138 — Exact-One: Parity-Resolution, quadratisches Residuum, Abschlussgrad, Gradtransfer aus zufälligem 3-CNF (theory/T138-exact-one-residual-closure-degree-transfer-2026-11-29.md, 383 Z.)
Gesamtstatus Z. 3: PROVED (elementar) — Gradschranke D=Ω(N) für statischen/dynamischen algebraischen Abschluss des Exact-One-Residuums, unbedingt, via Grad-2-Substitution und Alekhnovich–Razborov 2003 Kor. 4.7. Technik bekannt; nur Beweissystem-Schranke, KEINE allgemeine Zeitschranke; T127.B(b),(40a),(8) OFFEN; nicht unabhängig verifiziert. (Nachträge a–p auf Z. 35–383, größtenteils "PROVED, checked", jeweils "no contradiction"; hier nur Kernaussagen.)

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 | x=x₀+By löst Ax≡1, d=n−rank A; Exact-One ⇔ Parität ∧ ℓ_iℓ_j=0; Unsat ⇔ ⋃F_c überdeckt F₂^d; 1∈W₂ ⇔ Teilfamilie überdeckt jeden Punkt ungerade oft | BEWIESEN (strukturell) | 6–7 | — | kurz |
| §1 Instanzen | n=12,m=9: d=3, dim W₂=6, 1∉W₂, min. Grad 3; n=28,m=21: d=7, dim W₂=18, dim W₃=64, 1∈W₃ | VERIFIED-Skript ("CONFIRMED", checks T138c/T139) | 8–9 | — | decide |
| §1 Suche | 34183 unsat paritätskonsistente Zufallsinstanzen (d 7–13): keine mit W₂∩L={0} und 1∉W₃ | VERIFIED-Skript (Suchergebnis) | 10 | — | n.a. |
| §2 Gadget | E(s₁,s₂,s₃),E(s_i,¬ℓ_i,w_i), Komplemente E(x,x̄,f), Konstanten E(t,f,g),E(t,f,h),E(t,g,h): äquierfüllbar; N=2n+6m+4, M=n+4m+3 | BEWIESEN (+ erschöpfender lokaler Check T138e) | 13–14 | — (verwandt ExactOneEquiv.lean:four_forms nur SAT-Äquivalenz) | decide |
| §3 | Substitution σ (Grad ≤2) erfüllt Paritätsgleichungen identisch in B_x=F₂[x]/(x²+x); Ringhomomorphismus φ:B_y→B_x, deg φ(f) ≤ 2 deg f | BEWIESEN | 17–20 | — | kurz |
| §4 | Aus 1=Σh_jq_j in B_y mit deg ≤D folgt 1=Σ_C H_C p_C in B_x mit deg ≤2D (≤2D−1 bei 3 verschiedenen Variablen) ⇒ D ≥ ⌈deg_PC(F)/2⌉ | BEWIESEN | 23 | — | schwer |
| §5 | A–R Kor. 4.7 (k=3, konstantes Δ≥6, Δ>ln2/ln(8/7)≈5.19): w.h.p. D=Ω(N), N=(2+6Δ)n+4; unbedingt | BEWIESEN (mit zitiertem Satz, im Original gelesen; Zitatsatz = EXTERN) | 26–27 | — | schwer |
| §6 | Nicht abgedeckt: faktorisierte/Schaltkreis-Zertifikate (IPS ⇒ VP≠VNP), Frege/EF, allgemeine Algorithmen; Filter wie T137 | BEWIESEN (Abgrenzung) / OFFEN (Kompression) | 31–34 | — | n.a. |
| Add. 11-30 | Äquivalenz: "P=NP ⇒ Grad-o(N)-PC-Widerlegung" gilt ⇔ P≠NP; PHP^{n+1}_n hat poly-Frege (Buss 1987) aber PC-Grad ≥ n/2+1 (Razborov 1998): kleine Beweise ⇏ niedriger Grad | BEWIESEN (aus bekannten Sätzen, "recalled") | 36–37 | — | n.a. |
| Add. (b) Lemma A–C | A: m disjunkte Klauseln ⇒ S=∏a_i Grad m=N/3; Gadget t+f+g=t+f+h=t+g+h=1 hat eindeutige Lösung (1,0,0,0). B: Verlängerung macht Schrittgrad frei ({AND,NOT}-Schaltkreis, Gleichungen Grad ≤2). C: PC-Grad enthält Auslöschungen bereits | BEWIESEN | 44–46, 50 | — | kurz |
| Add. (c) | Sättigungsexponent von J=(H_i) im Rees-Ring: D_min=Θ(N); t nicht-Nullteiler; D ≥ D_NS ≥ D_PC ≥ cN; Obergrenze D_min ≤ N+2 | BEWIESEN | 55–60 | — | schwer |
| Add. (d) | Dual-Reed–Muller-Rahmen F1–F4, B3–B14; Theorem "Unsichtbarkeit dualer Zeugen für Punktauswertungen": 0≤D≤d−2, s=d−D−1, |Q|<2^{s+1} ⇒ jedes v∈F₂^Q wird von ungeradem f'∈U_D realisiert; Reflexionslemma (Standardform) | BEWIESEN (neu lt. Bericht; checked exakt) | 62–107 (Thm Z. 95; Reflexion Z. 103) | — | schwer |
| Add. (e) B16–B18 | B16: ungerade duale Zeugen = f₀+V_D^⊥ (2^{2^d−dim W_D−1}); B17: Zeuge mit Träger ≤ dim W_D+1; B18: disjunkte affine Überdeckung ⇒ D_min ≤ max codim L_j | BEWIESEN | 111–113 | — | kurz |
| Add. (f) | Basis-Satz (≤K+1 NP-Suchaufrufe); Flat-Parity-Lemma: f∈W_D^⊥ ⇔ gerades Gewicht auf jedem Flat der Dim d−D in einem F_i | BEWIESEN | 120–121 | — | kurz |
| Add. (g) | Unter P=NP ist jedes Cook–Reckhow-System automatisierbar; Gegenzeugen-Identität E(C,F,y)=R(F,y)(1−R(F,C(F))); Such-Reflexion: Corr^s_n(C) mit Beweisgröße π ⇒ erweiterte Widerlegungen O(|C|)+π | BEWIESEN (Lücke: poly-Schranke für Beweise von Corr^s_n(C)) | 132–142 | — | schwer |
| Add. (h)–(j) | (h) gradtreuer Rücktransfer Bad(C); (i) Rücksubstitutionsschranke mit K=max|Mon(f_j)| (OR_m hat 2^m Monome); (j) Produkt-/W(π)-Schranken, Musteralgebra, Affin-Invarianz: M_PC ≤ poly(N,L)·2^{O(W)} und log L+W(π)=Ω(N); D_PC invariant unter y↦Az+b | BEWIESEN | 146–192 (h 146–159; i 164–173; j 177–192) | — | schwer |
| Add. (k) | Dichotomie des Owners "korrektes r∈𝓡_B oder O(B) Gegenzeugen" ist falsch; Lemma 183.44 (korrekte Trichotomie, unter P=NP) | BEWIESEN (Korrektur) | 197–211 | — | schwer |
| Add. (l)–(m) | (l) Fehler-Rang-Verifikationsmengen, Informationsmenge der Größe ρ existiert unbedingt; (m) exakte Hitting-Sets für K-dünne F₂-Polynome: K≥2^r, H_K={y: #Nullen ≤ ⌊log₂K⌋}, |H_K|=Σ_{i≤⌊log₂K⌋}C(N,i), optimal | BEWIESEN | 215–236 (m: 227–230) | — | kurz |
| Add. (n) | Skelett-Faktorisierung; Gate-lokale Komposition c_{g,k}=ΣT_{ijk}c_{u,i}c_{v,j}; Tensor-Wachstums-Lemma (ρ_g ≥ ρ_uρ_v für disjunkte Variablen) | BEWIESEN (Teilaussage "ρ_root ≥ ∏ρ_leaf" siehe (o): WIDERLEGT) | 240–250 | — | schwer |
| Add. (o) | Korrektur von (n), Zeilen "forces ρ_root ≥ ∏ρ_leaf" und "only if r affects few leaves": REFUTED; (o.1) exakter Produktrang ρ_g=dim span{a(r)⊗c(r)}=θ≤pq; (o.2) Schranke über Koeffizientenalgebra | WIDERLEGT (Teil von (n)); (o.1),(o.2) BEWIESEN | 254–276 | — | schwer |
| (p.1) | Quadratischer Residuum-Rang der 3-Färbung r_Q(G)=|V|+3|E| | BEWIESEN | 286 | — (wstar/ ist NICHT einschlägig, anderes Thema) | kurz |
| (p.2) | max{dim W ≤ K_G: B_q|_{W×W}=0 ∀ Residuen}=α(G) | BEWIESEN (Beweis von Claude vervollständigt) | 291–293 | — | schwer |
| (p.3)–(p.5) | unabhängige Farbwechsel; größter affiner Färbungsraum max dim L ≤ α(G); exakte Rekombination | BEWIESEN (teils klassisch) | 311–337 | — | kurz |
| (p.4) Evidenz | alle Graphen n≤4 (18 Klassen): max dim L = max cc(G[D]) ≤ α, 0 Abweichungen; n=5-Lauf überschritt 25-min-Limit | VERIFIED-Skript | 330 | — | decide |
| (p.6)–(p.9) | Vertex-Cover-Elimination; Elimination und Baumweite (tw(G_I) ≥ tw(G)−1, aber Elimination kann tw erhöhen: +1 in 369, +2 in 5 Fällen, n≤5, 1099 Graphen); Faktor-Rang ≤3; Faltung (r,k,m)→(r−1,k−1,m−2), r−k invariant; Rang-Nullität | BEWIESEN (Elimination-tw-Beobachtung VERIFIED-Skript) | 338–370 | — | kurz |
| (p.10) | Transfer-Matrix Z=uᵀM^Tv, Kosten O(h^ω log T); h=2^{o(n²)} ergäbe subdiagonale Auswertung; keine neue Route | OFFEN | 372–375 | — | n.a. |
| (p.11) | Wahrscheinlichkeitstrichter: p_*/4 ≤ p ≤ p_*/2, 4^{−j}p_* ≤ p ≤ 2^{−j}p_*; 3/4 R_* ≤ R_G ≤ 3/2 R_*; Tabellenwerte C3 0.75, C4 1.125, K_{2,3} 1.40625, K_{3,3} 2.21484375 (6,18,30,42 Färbungen) | BEWIESEN; "K_{3,3} maximal für n≤6" NICHT geprüft | 377 | — | decide (Tabelle) |
| (p.12) | 2-Kanten-Schnitt-Gesetz: #Col(G)=#Col(A)#Col(B)F(a,b), F=1/2−(a+b)/6+ab/2, p/p_*=3F/4=(3−a−b+3ab)/8∈[1/4,1/2]; Sattel bei a=b=1/3 (F=4/9) | BEWIESEN (Claude re-derived; checks/T184/fab_check.py) | 379 | — | kurz |
| (p.13) | Faltung konstruktiv invertierbar; F ≥ 1/3>0 ⇒ Falten erhält Färbbarkeit exakt; Zeugen-Rekonstruktion x_{v,k}=[c(v)=k], y_{uv,k}=1−x_{u,k}−x_{v,k} | BEWIESEN | 381 | — | kurz |
| Summary | (p.1)–(p.9),(p.11)–(p.13) PROVED (teils bekannt); alles gilt in beiden Welten (Filter 183.40) ⇒ kein Widerspruch aus P=NP; offen bleibt (p.10)=(o) | OFFEN (Kernlücke) | 383 | — | n.a. |

- Schranken: D ≥ ⌈deg_PC(F)/2⌉ (≥⌈(deg_PC+1)/2⌉ bei verschiedenen Variablen), gilt für Φ_F mit 3 Variablen je Klausel (Z. 23); D=Ω(N) w.h.p. für A–R-Familie k=3, Δ≥6 (Z. 27); D_min ≤ N+2 (Z. 57); Θ(N) (Z. 60); Hitting-Set |H_K| (Z. 230); PC-Größe 2^{Ω(N)} via Impagliazzo–Pudlák–Sgall nur "recalled, not re-derived" (Z. 32).
- Gegenbeispiele: Lemma A (Gadget-Eindeutigkeit, Z. 44); PHP (Z. 37); (p)-Beispiel K_{m,m,m}: r_Q=3m+9m², Blow-up-tw 4m+1, α=m, genau 6 Färbungen, max dim L=1 (Z. 321–329).
- Korrekturen/Rücknahmen: (k) Owner-Dichotomie falsch (Z. 197); (o) Teilaussage von (n) WIDERLEGT (Z. 254–258); p.1 "Basis invariance (correction)" (Z. 288).
- Zählgesetze/Tabellen: 34183 Zufallsinstanzen (Z. 10); n≤4: 18 Graphklassen (Z. 330); 1099 Graphen/13224 Paare (Z. 352).
- Verweise: Nachfolger T139 (Checks), T140 ("T138 completion"), T141, T144; Vorgänger T130–T137; "Mission 22".

## T140 — Exact-One: komprimiertes Produktzertifikat, Boolesches Identitätstesten, IPS-Lifting (theory/T140-exact-one-compressed-certificate-verification-2026-11-29.md)
Gesamtstatus Z. 3: PROVED (elementar): kompaktes Zertifikat existiert für jede Unsat-Instanz, verlagert Härte in Verifikation; Verifikation coNP-vollständig; Lifting auf gewöhnliches IPS für alle Instanzen ⇒ coNP⊆MA. BARRIER, keine neue Schranke. T138 lt. Bericht "provisional (not independently verified)".

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 | Dynamischer PC-Transfer: φ₀:F₂[y]→F₂[x] Ringhomomorphismus der Polynomringe, deg_PC-Transfer mit Grad ≤ 2·, Boolesche Axiome/Residuen in Grad ≤4 | BEWIESEN | 6 | — | schwer |
| §1 Größe | IPS99 Thm 6.2 (aus Erinnerung, ECCC TR97-042 nicht lesbar): PC-Größe S_PC=2^{Ω(N)} | BEDINGT (Hypothesen von IPS99 Thm 6.2 nicht geprüft) / EXTERN | 7 | — | n.a. |
| §2 | R_d=F₂[y]/(y_i²−y_i), P₀=1, P_i=P_{i−1}(1+q_i): Σq_iP_{i−1}=1+P_m in F₂[y]; P_m=0 in R_d ⇔ unsat; Schaltkreis O(m) extra Gatter, Grad bis 2m | BEWIESEN | 10–13 | — | kurz |
| §2 Check | owner n=12: Identität 200/200 Zufallspunkte in GF(2⁸); P_m=0 an allen 8 Würfelpunkten | VERIFIED-Skript (T140_product_identity_pit.py) | 14 | — | decide |
| §3 | "P_m=0 in R_d" entscheiden = Unsat-Entscheidung ⇒ coNP-vollständig; effizientes exaktes Verfahren ⇒ P=NP, randomisiert ⇒ coNP⊆BPP | BEWIESEN | 17–19 | — | n.a. |
| §3 Gegenbsp. | Gewöhnliches PIT ist falscher Test: P_m auf derselben Unsat-Instanz an 197/200 GF(2⁸)-Zufallspunkten ≠0 | VERIFIED-Skript | 18 | — | decide |
| §4 | Kleine Circuits B_j mit P_m=Σ_jB_j(y_j²−y_j) für alle Unsat-Instanzen ⇒ coNP⊆MA (Grochow–Pitassi arXiv:1404.3820 Prop. 1.4, gelesen); Nicht-Existenz beweisen ⇒ IPS-Schranke ⇒ VP≠VNP | BARRIER (Satz zitiert: EXTERN, gelesen) | 22–25 | — | n.a. |
| §5 | Nichtlineares Residuum durch ein kompaktes Objekt P_m erfasst; Kompression frei, Verifikation trägt die Härte; Restverpflichtung = coNP⊄P | OFFEN | 28–29 | — | n.a. |

- Schranken: PC-Größe 2^{Ω(N)} (bedingt, Z. 7); Grad ≤2m, Größe O(m) (Z. 12/19).
- Gegenbeispiel: PIT 197/200 (Z. 18).
- Korrekturen: keine (T138 "provisional").
- Verweise: T138 §4–§5, Grochow–Pitassi; Nachfolger T141 (§3(b)).

## T141 — Exakte Projektion, adaptive Selbstvervollständigung mit definierten Objekten, OBDD vs. Schaltkreis (theory/T141-exact-projection-self-completion-limits-2026-11-29.md; integriert T142)
Gesamtstatus Z. 3–8: PROVED (elementar): Eliminationsidentität, OBDD-Gegenbeispiel, unbedingte Breitenschranke Ω(N) für eine Mechanismenklasse M auf der T138-Familie. OFFEN: kompakte Schaltkreisvariante und allgemeiner Mechanismus mit Teilableitungen+Erweiterungen (ER-artig). Nur für diesen Mechanismus, nicht P≠NP. Nicht unabhängig verifiziert.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 | ∃a∀i q_i=0 ⇔ (∀i u_i=0)∨(∀i v_i=0) ⇔ ∀i,j u_iv_j=0; Identität in F₂[a,y]: u_iv_j=(1+a)v_jq_i+a u_iq_j+(a²+a)(u_iu_j+v_iv_j); U·V-Kompression kostet 2k+1 Gatter | BEWIESEN (exakte Expansion + erschöpfender Check) | 17–22 | — | decide |
| §1 Bekannt | = Davis–Putnam/Bucket-Elimination ("Forgetting", Darwiche–Marquis JAIR 17 (2002), gelesen); polytime Forgetting nur DNNF, DNF, PI, MODS | EXTERN | 23 | — | n.a. |
| §2 | F(x,y)=∏(1+x_i+y_i)=[x=y]: OBDD-Breite 2ⁿ (Ordnung x…,y…), ≤3 verschachtelt; explizite Monome 3ⁿ; Schaltkreis 3n−1 Gatter; induzierte Breite 1 bzw. 2n | BEWIESEN, Zählung n≤6 geprüft | 26–31 | — | decide |
| §3 | Mechanismus M (definierte Objekte, exakte Projektion, adaptive Wahl): Kosten ≥2^w; ohne Definitionen = PC-Widerlegung Grad ≤ w+1; auf Φ_F w ≥ ⌈deg_PC(F)/2⌉−1 = Ω(N); mit Definitionen (Full-Run-Form) w ≥ tw(G_orig)+1 ≥ Ω(N) | BEWIESEN (unbedingt, w.h.p.) | 36–47 | — | schwer |
| §3 offen | (a) Teilableitungen mit Erweiterungsvariablen (ER/EF, keine Schranken bekannt, "recalled"); (b) kompakte DAG-Projektion ohne Tabellen (U·V-Schaltkreise = SAT, T140 coNP-vollständig) | OFFEN | 49–51 | — | n.a. |
| §4 Messungen | Tabelle w(Y)/w(X)/w(EXT), n=3…12, d bis 157: w(Y)=3,7,5,7,9,11,12 …; alle Läufe korrekt vs. Brute-Force/Wahrheitstafel; Produkte 22→14714, kompakt 105→173777 | VERIFIED-Skript (kein Beweis, Z. 76) | 53–76 | — | decide |
| §5 | Vergleich: PC simuliert M ohne Definitionen in Grad w+1; Hash-Consing = geteilte Definitionen; Identitätserkennung mod Booleschem Ideal = coNP-vollständig (T140); billigere Nicht-Tabellen-Projektion nur mit Polymorphismus (T137 B) | BEWIESEN/EXTERN gemischt (unklar im Detail) | 79–85 | — | n.a. |

- Schranken: Kosten ≥2^w, w ≥ ⌈deg_PC(F)/2⌉−1 (Z. 41–44); w ≥ tw(G_orig)+1 (Z. 45).
- Gegenbeispiel: OBDD [x=y] (Z. 26–31): vier Maße (OBDD-Breite, induzierte Breite, explizite Polynomgröße, DAG-Größe) trennen sich paarweise (Z. 33).
- Korrekturen: keine. Messdaten Wanduhr n=12: 0.9 s (Y), 5.7 s (X), 14.3 s (EXT) (Z. 70).
- Verweise: T138 §4–§5, T140, T137 B; Skripte checks/T141_recursive_elimination.py, T142_adaptive_self_completion.py (Z. 11–12).

## T144 — Rekursive algebraische Selbstvervollständigung von Positive Exact-One durch Annihilatorräume (theory/T144-annihilator-self-completion-exact-one-2026-11-29.md)
Gesamtstatus Z. 4–9: PROVED: Mechanismus korrekt, widerlegt n=28/m=21 mit 22 Kopplungen, 8 Units, 79,664 Bitoperationen; PROVED: jeder Lauf = dynamische PC-Ableitung Grad ≤3 über B_y ⇒ scheitert auf großen T138-Instanzen (w.h.p., unbedingt); nichtlineare Erweiterung OFFEN. T143 abgebrochen (Z. 9).

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 Regeln | Annihilator A_f={g: fg=0} ist linear; Regeln S, L, C (1+c∈A_h ⇒ A_c⊆A_h; hg=h(1+c)g+hcg), U (1∈A_f oder f∈A_f ⇒ f=0), Refutation 1=0 | BEWIESEN (Soundness §3, Z. 58–65; Kopplungszertifikate maschinengeprüft) | 14–27 | — | kurz |
| §2 | n=28: d=7, 63 Startrelationen (54 distinkt); Units x1,x3,x6,y4+y6,y3+y4,1+x9,x2, dann 1; 972 Tests=79,664 Bitops, 54 Planeten, 25 Duplikate, 22 Kopplungen (552 Monomoperationen), 8 Units, 7 Merges, 0.006 s; n=12: allein L+U, ohne Kopplung | VERIFIED-Skript (checks/T144_affine_self_completion.py) | 29–56 | — | decide |
| §4 | Jede Relation Produkt zweier affiner Formen; jeder Lauf dynamische PC-Ableitung Grad ≤3; fixpunkt ≠ Erfüllbarkeitsbeweis; Konstante nicht bestimmt; Schritte sind Breite-2-Instanzen von Res(⊕)/Res(lin) (recalled) | BEWIESEN (Limit nur dieses Mechanismus) | 67–76 | — | schwer |
| §5 | Nichtlineare Zentren z=f₁⋯f_k: Läufe Grad ≤2k+1, T138 erzwingt k=Ω(N); Produkte affiner Formen sind keine Monome ⇒ PC-Größenschranke überträgt sich nicht | OFFEN | 78–83 | — | n.a. |

- Schranken: Grad ≤3 (Z. 73); Grad ≤2k+1 für Erweiterung (Z. 81).
- Vergleich: T139 statisch W₃ Dim 64 vs. hier 22 gezielte Kopplungen (Z. 54).
- Korrekturen: T143 "superseded run", Ergebnisse nicht verwendet (Z. 9).
- Verweise: T138 §1, §4–§5; Nachfolger T145, T146, T150.

## T145 — Unterraumregeln R2/R3 auf Exact-One: Verifikation, bedarfsgesteuerte Erzeugung, höhere Dimensionen (theory/T145-subspace-rules-verification-demand-driven-2026-11-29.md)
Gesamtstatus Z. 3–10: R2/R3 PROVED (300/300 exakte multilineare Identitäten); Startwert 18 zweidim. Nullunterräume CONFIRMED; Wachstumsfolge 57→375→36→Widerspruch des Owners NOT REPRODUCED; Widerspruch erreicht CONFIRMED; Breitenschranke PROVED (§4); unbeschränkte Dimension OFFEN (= Res(⊕)-Größe).

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 | h_U=∏_{u∈Basis}(1+u) basisunabhängig (R2: h_U²=h_U); x_ax_b=h_{⟨1+x_a,1+x_b⟩}; 21 Klauseln ⇒ 18 distinkte 2-dim Unterräume (=dim W₂, T139) | BEWIESEN / VERIFIED-Skript (18) | 13–15 | — | decide |
| §2 | Lineare Regel, Kopplungsregel (h_{P+Q}=h_{P+Q+⟨c⟩}+h_{P+Q+⟨1+c⟩}), Widerspruch h_{0}=1=0 aus R2/R3 | BEWIESEN | 18–22 | — | kurz |
| §3 | Läufe n=28: nur linear 18→53→68→80 Fixpunkt, kein Widerspruch; linear+Kopplung synchron 18→53→193→1058→6472→10559 Widerspruch in Runde 6 (24.4 M Paare, 95.6 s); bedarfsgesteuert (T144) 972 Tests, 79,664 Bitops | VERIFIED-Skript | 25–29 | — | decide |
| §3 | Owner-Folge 57/375/36 weicht von beiden synchronen Plänen ab (53/193/…) | NOT REPRODUCED (unklar: Ursache offen, Z. 34) | 34 | — | n.a. |
| §4 | Läufe mit Dim ≤k = dynamische PC-Ableitung Grad ≤2k; T138 erzwingt k=Ω(N) auf A–R-Familie; Größe: 2^{Θ(kd)} Unterräume Dim k, keine Größenschranke übertragbar; unbeschränkte Dim = Res(⊕) | BEWIESEN (Grad) / OFFEN (Größe) | 37–40 | — | schwer |

- Schranken: Grad ≤ dim W₁+dim W₂−1, Lauf mit Dim ≤k hat Grad ≤2k (Z. 38).
- Korrekturen: Owner-Folge "NOT REPRODUCED" (Z. 6).
- Verweise: T144 (bedarfsgesteuerte Form), T139, T146 (Reproduktion Owner-Triple-Regel), T150.

## T146 — Lineare Dreierregel: Owner-Zählungen reproduziert, vollständiger bedarfsgesteuerter Generator (theory/T146-linear-triple-rule-reproduction-demand-generator-2026-11-29.md)
Status Z. 3–7: CONFIRMED (unabhängige Neuberechnung) 18→57 (+39)→375 (+318) zweidim. Nullunterräume, 36 eindim., 56 Widerspruchs-Tripel, ohne Variablenbelegungen; PROVED: Regel und Vollständigkeit des Generators; nicht FruitStack-verifiziert.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| Regel L(k) | Ziel K der Dim k ist Null, wenn drei vorhandene Nullunterräume A,B,C mit K+A,K+B,K+C paarweise verschieden, je Dim k+1, zusammen Dim k+2; h_K=h_{K+A}+h_{K+B}+h_{K+C} (R3)=h_Kh_A+h_Kh_B+h_Kh_C=0 (R2) | BEWIESEN | 10–15 | — | kurz |
| Zählung | 18→57→375; 36 eindim.; 56 Widerspruchstripel | VERIFIED-Skript (checks/T146_linear_triple_rule.py) | 4 | — | decide |
| Differenz zu T145 | T145 "lineare Regel" (53/80) nutzt U+⟨1⟩ als Drittglied = affine Regel (Schluss U+⟨1+a+b⟩); Owner-Regel nutzt nur vorhandene Nullen (U+⟨a+b⟩): zwei verschiedene korrekte Regeln, daher verschiedene Zählungen | erklärt (keine Regel falsch) | 19–22 | — | n.a. |
| Generator | Fallanalyse (i) zwei Linien a≠b ⇒ K=⟨a,b⟩; (ii) gemeinsame Linie a ⇒ K=⟨a,a'+b'+c'⟩; vollständig; Kandidaten 231 (Runde 1), 1223 (Runde 2) statt 10,668; abgeleitete Mengen identisch zum Vollscan (39, 318) | BEWIESEN (vollständig) + VERIFIED-Skript | 24–31 | — | kurz |

- Zählgesetze: 21,515 Kandidaten, 42,313 Paarprüfungen, 9.1 s (Vollscan, Z. 36).
- Korrekturen: Auflösung des T145-Widerspruchs (NOT REPRODUCED) — Owner-Zahlen 57/375/36 jetzt reproduziert; früherer Generator nur mit Fall (i) übersah Nullen (Z. 33).
- Verweise: T144, T145, Nachfolger T147–T150.

## T147 — Hüllenzentren und Raumkopplung (theory/T147-hull-centers-space-coupling-2026-11-29.md)
Status Z. 3: PROVED (Regeln), CONFIRMED (Messungen: checks/T147_hull_centers.py, T147b_controls_families.py); nicht FruitStack-verifiziert; T127.B(b),(40a),(8) OFFEN.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| Objekte | Z_L Echelonbasis in F₂^{d+2}; (f,v)∈Z_L ⇔ h_L(f+v)=0; Hülle L̂={v:(0,v)∈Z_L}, h_L=h_{L̂}; (1,0)∈Z_L ⇔ h_L=0; Σ_odd h_{L+⟨a_i⟩}=h_{L+⟨Σa_i⟩} = Linearität von Z_L | BEWIESEN | 6–9 | — | kurz |
| Raumkopplung | M⊆L̂ ⇒ Z_M⊆Z_L (h_Lh_M=h_{L̂+M}=h_L) | BEWIESEN | 12–14 | — | kurz |
| Nullregistrierung | h_L=0 ⇒ für Hyperebene H von L, l∈L∖H: (1,l)∈Z_H | BEWIESEN | 17 | — | kurz |
| Messungen | owner28 REFUTED (88 Basiserweiterungen, 28 Raumkopplungen, 688 Tests, 0.007 s); owner12 REFUTED (13); Gadgets n3/4/6/7/8 REFUTED; Gadget n5 (erfüllbar) TIME_CAP; Planted 0/36 widerlegt | VERIFIED-Skript | 20–24 | — | decide |
| Defekt | START lässt degenerierten Klauselraum W={0} (x_a=x_b=1 als Formen, h_W=1=0) aus ⇒ falscher "Fixpunkt"; Widerlegungen unberührt, nur Fixpunkt-Behauptungen; behoben in checks/T150a_counting_family.py (`Fix.run_fix`) | Korrektur (gefunden in T150) | 27–29 | — | n.a. |

- Korrekturen/Rücknahmen: Fixpunkt-Aussagen vor T150-Fix ungültig, wo Klauseln mit gleichen Variablen vorkommen (Z. 27–29).
- Verweise: T145, T146, T148, T150 (Defekt).

## T148 — k-Zentren-Kopplung, δ-Regeln, Identitätstypen (theory/T148-multi-center-coupling-delta-identity-types-2026-11-29.md)
Status Z. 3: PROVED (Regeln), CONFIRMED (Messungen); nicht FruitStack-verifiziert.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| Regel K | (1,0)∈Z_{L1}+…+Z_{Lk} ⇒ h_{L1+…+Lk}=0 (Gauß mit Provenienzmasken, keine Kombinationsaufzählung) | BEWIESEN | 6–8 | — | kurz |
| δ-Regeln | δ(W,L)=dim(W+L̂)−dim L̂: δ=0 ⇒ h_L=0; δ=1 ⇒ (1,w)∈Z_L; δ≥2 faktorisiert zurückgestellt | BEWIESEN | 9–12 | — | kurz |
| Identitätstypen | (1) gewöhnlich in F₂[y]: Summe-1-Kern, R2 mit konkatenierten Basen, δ1: h_{L+⟨w⟩}=h_L(1+w), Resolutionsschritt; (2) nur in B_y: Überlappungs-Idempotenz, Basisunabhängigkeit, h_L·l=0; (3) nur mod Anfangsbedingungen: alle abgeleiteten Relationen | BEWIESEN (Klassifikation, T148b geprüft) | 14–24 | — | kurz |
| Grad | δ-Kaskade = Breite-2-Res(⊕), PC-Grad ≤3 | BEWIESEN | 26–27 | — | schwer |
| Messungen | owner28 REFUTED (172 Basiserw., 26 Zentren, δ0 216, δ1 831, δ≥2 329, 569 pending aktiviert); owner12, Gadgets n3/n4/n6 (8874 Erw.) REFUTED; n5 (erfüllbar) nicht widerlegt (192 k-Detektionen); n7/n8 nicht innerhalb Cap (Lauf nach 1770 s durch PID 1676746 beendet, "no more scaling runs"); Planted 0/12 | VERIFIED-Skript | 29–37 | — | decide |

- Schranken: PC-Grad ≤3 (Z. 27).
- Verweise: T147, T149, T150.

## T149 — Temporäre höherdimensionale Zentren; Grad der vollständigen Herleitungen (theory/T149-temporary-centers-degree-2026-11-29.md)
Status Z. 3–6: PROVED: Soundness des temporären Abschlusses und Gradschranken; CONFIRMED: Messungen (checks/T149_temporary_centers.py, T149b_scaling.py); BARRIER (für diesen Mechanismus bewiesen): PC-Grad ≤4, T138-Grenze gilt; kein Anspruch, die Gradschranke zu überwinden.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| Abschluss | C₀=S; C_{t+1}=C_t+span{f·1+v:(f,v)∈Z_M, M⊆C_t}; Invariante h_Su=0 für u∈C_t; 1∈C_t ⇒ h_S=0; Probe S=L̂+⟨a⟩ | BEWIESEN (Soundness) | 9–12 | — | kurz |
| Grad | Permanent: h_L(f+v)=h_L·[h_M(f+v)]+[h_Lm]·(f+v) ⇒ PC-Grad ≤3; Probe h_S=h_L(1+a) ⇒ ≤4 | BEWIESEN | 14–16 | — | kurz |
| Messungen | owner28/12, Gadgets n6/7/8/10 REFUTED mit 0 Probes (n10: 2209 Basiserw., 1435 Kopplungen, 10 s); Skalierung n=14,16,20,24: 0 Probes; n=32: 13 Probes, 3 Erfolge (max Probe-Grad 4), 278 s; alle REFUTED ("unsat only w.h.p., not proved"); Planted 0/6 | VERIFIED-Skript | 19–27 | — | decide |
| Einordnung | Erfolge sind kein Gegenbeweis zur A–R-Schranke (Konstante klein ≈ n/(36·ln 6)·unbekannt, wirkt erst bei großem n) | OFFEN/Einschätzung (nicht bewiesen) | 28 | — | n.a. |
| Fixpunkt | CNT2_p36 (n=104,d=34): echter Fixpunkt (letzte Proberunde 0 Erfolge, kein Cap) — siehe T150 | VERIFIED-Skript | 30–31 | — | decide |

- Schranken: PC-Grad ≤4 (Z. 6, 16).
- Korrekturen: Die Lesart des CNT2_p36-Fixpunkts als Gradschranke wird in T150 §6 widerrufen (Grad-3-PC-Widerlegung existiert).
- Verweise: T138 §4–§5, T148, T150.

## T150 — Rekursive nichtlineare Selbstvervollständigung: entscheidender Test (theory/T150-recursive-nonlinear-self-completion-2026-11-29.md)
Status Z. 3–8 (korrigiert 2026-11-30: Lemma-W-Wortlaut §4, PC-Grad §6): PROVED: Lemma U (Unsat der Familie), Lemma W (Breitenschranke der Kopplung), Lemma S (Soundness); CONFIRMED: Messungen; MINIMAL BREAK POINT: Kopplung kann Grad nicht erhöhen, Wachstum braucht Weakening; kein neuer Beweistyp (Res(⊕)-Teilsystem); nicht FruitStack-verifiziert.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| Lemma U | Familie CNT_t(p): Σ_{C∈P}Σ_{v∈C}x_v−Σ_{D∈N}Σ_{v∈D}x_v=3(z₁+…+z_t) (ganzzahlig), 1-in-3 erzwingt Linke Seite = p−q = t ⇒ 3|t nötig; für t∉3ℤ unsat | BEWIESEN (pro Instanz exakt geprüft) | 16–18 | — | kurz |
| Fixpunkte | T149-Fixpunkt ohne Widerlegung: CNT2_p36_s0 (n=104,d=34; 28,056 Probes, 25 Erfolge, 22 s), CNT2_p36_s1, CNT4_p36_s0, CNT2_p48_s0/s1, CNT4_p48_s0/s1, CNT2_p64, CNT4_p64; kleine Größen (p≤24, t=1,2,4): 135 von 135 REFUTED; Kontrollen BAL_p (erfüllbar nach Hall) alle FIXPOINT | VERIFIED-Skript | 20–29 | — | decide |
| Lemma S | A(neu)⊆A(R1)∪A(R2); 441/441 Zufallsresolventen (d=5) | BEWIESEN, geprüft | 44 | — | decide |
| Ergebnis | CNT2_p36_s0: 300 Relationen, 28 abgeleitet (alle Breite ≤2), 42,778 Paartests, 0.37 s, SATURATED; CNT4_p36_s0: 171 Relationen, 0 abgeleitet, 13,530 Tests, Breite 3; CNT2_p48_s0 SATURATED; Breitenkappen ändern nichts; BAL_p6/12/36 0/3 | VERIFIED-Skript | 47–54 | — | decide |
| Lemma W | w_new=dim(F1+F2)−2=w1+w2−dim(F1∩F2)−2 ≤ w1+w2−2 | BEWIESEN (korrigiert 2026-11-30) | 57–59 | — | kurz |
| Korrektur | Frühere Fassung "die Kopplung übersteigt nie die maximale Eingangsbreite" ist NICHT allgemein wahr (2,2→≤2; 2,3→≤3; 3,3→bis 4; 4,4→bis 6); Resolvent breiter als beide Eltern ⇔ min(w1,w2)−dim(F1∩F2) ≥ 3; "kein Gradanstieg" gilt nur für diese Startrelationen | WIDERLEGT (alter Wortlaut) / zurückgenommen | 61–73 | — | n.a. |
| Klassifikation | Relation ↔ lineare Klausel ∨_{f∈F}(f=1), Kopplung ↔ Res(⊕)-Resolution; T147–T150 = deterministische, subsumptionsbeschnittene Strategien von Res(⊕) ohne Weakening; DAG-artige Res(⊕)-Schranken offen; Literatur (Raz–Tzameret 2008; Itsykson–Sokolov 2014) aus dem Gedächtnis | EXTERN / OFFEN | 76–80 | — | n.a. |
| §6 Grad (exakt) | CNT2_p36_s0, PC über F₂ (multilinear), Macaulay-Abschluss: D=2 keine Widerlegung (Abschlussdim 291 von 596); D=3 widerlegt (6,580 Monome, 13.5 s); D=4 widerlegt (52,956 Monome, 2,603 s); minimaler PC-Grad exakt 3 (§8) | VERIFIED-Skript (korrigiert) | 90–97, 110 | — | decide |
| Korrektur §6 | Früherer Eintrag "D≤3: no refutation" war FALSCH (Tool multiplizierte unreduzierte Vektoren, Unterapproximation); behoben in checks/T150b_pc_degree4.py; PC-Einträge für CNT4_p36 und CNT2_p48 in T150_nonlinear_self_completion_results.json stammen aus fehlerhafter Version und sind ungültig | WIDERLEGT (alter Eintrag) / zurückgenommen | 95 | — | n.a. |
| Folge | Fixpunkt CNT2_p36 ist KEINE Gradschranke; Grad-3-PC-Widerlegung existiert, T149 (permanent ≤3, Probes ≤4) findet sie nur nicht (Unvollständigkeit der Strategie) | VERIFIED-Skript / Schluss lt. Bericht | 97 | — | n.a. |
| §7 | Einzige gradsteigernde Operation: Weakening/Split auf neue Form ℓ; nested temporäre Zentren S=L̂+⟨a₁..a_k⟩ ergeben Breite k+1, Kopplung senkt wieder; Wahl von ℓ = Beweissuche von Res(⊕) | OFFEN (kein asymptotischer Anspruch) | 99–107 | — | n.a. |

- Schranken: w_new ≤ w1+w2−2 (Z. 57); PC-Grad ≤ w1+w2−1 ≤3 je Kopplung, Imports ≤4 (Z. 86); minimaler PC-Grad = 3 (Z. 110).
- Gegenbeispiele: Familie CNT/BAL (Fixpunkte, Z. 20–29); Breite-4-Szenario (Z. 67).
- Verweise: Vorgänger T147–T149; Defekt in T147 (START ohne degenerierte Klauseln, behoben); Nachfolger T151.

## T151 — Kreuz-Charakteristik-Selbstvervollständigung (theory/T151-cross-characteristic-self-completion-2026-11-30.md)
Status Z. 3–8: PROVED: Regeln und Transfers; CONFIRMED: Messungen und Zertifikat-Checks (checks/T151_cross_characteristic.py, T151b_decisive.py); KEINE neue Beweisklasse — entscheidende Instanz hat kurze Cutting-Planes-Widerlegung (§6); nicht FruitStack-verifiziert.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| F₃-Äquivalenz | Klauselsumme s∈{0,1,2,3}: s≡1 (mod 3) nur für s=1 ⇒ Ax≡1 (mod 3) ∧ x²=x ⇔ Positive 1-in-3-SAT | BEWIESEN | 10–11 | — (ExactOneEquiv.lean:sat_iff_int ist verwandt, nicht F₃) | decide |
| Transfers | Relation mit Träger ≤2 per exakter 2-Variablen-Tabelle über {0,1}² zu ganzzahligen Gleichungen (x_v=c, x_u−x_w=0, x_u+x_w=1 oder Widerspruch) ⇒ gültig in jedem F_p und ℚ; Informationsverlust bei Träger k und Σ|a_i|≥p | BEWIESEN (nie F₂ mit F₃ identifiziert) | 18–23 | — | kurz |
| §5 | Allgemeines F₃-Zertifikat auf CNT: λᵀA≡0, λᵀ1≢0 (mod 3) per Gauß; 144/144 CNT-Instanzen widerlegt, 0 Fehlschläge; Owner-Reimplementierung 60/60 | VERIFIED-Skript | 25–29 | — | decide |
| §10 | Familie UW_t(p,k): Kern CNT_t(p) + u in zwei P- und w in zwei N-Klauseln + Paritätsblock k ungerader Klauseln; Unsat: Σ_P−Σ_N=3(z₁+…+z_t)+2x_u−2x_w=t, Block x_u+2·(…)=k ⇒ x_u=1; t=4: 3S=2+2x_w∈{2,4} kein Vielfaches von 3 | BEWIESEN (pro Instanz geprüft in check_unsat_identity) | 32–40 | — | decide |
| Tabelle | t=4,k=15: UW4_p36_s1 (n=122, m=83, d=39): F₂/F₃/ℚ allein Fixpunkt (F₂: 54,400 Probes), ℤ allein "feasible", gekoppelt REFUTED in 164 s; UW4_p48_s0 (n=158, m=107, d=51): gleiche Muster, REFUTED; UW4_p36_s0 qualifiziert nicht (T149 widerlegt allein); Kontrollen BAL_p6/12/36 und planted 0–3: 0/7 widerlegt in jedem Modus | VERIFIED-Skript | 42–56 | — | decide |
| §5 Eigenschaft | {0,1}⊂ℤ bettet injektiv in jedes F_p und ℚ ein (CRT-artig); in ℤ/6 mit x²=x nicht möglich (3, 4 idempotent) | BEWIESEN (kurz, Z. 61–63) | 61–63 | — | kurz |
| §6 Klassifikation | Kurze Cutting-Planes-Widerlegung von UW4 (von Hand): Block ⇒ x_u=1; Kern 3S−2x_w=2 ⇒ S=1 ⇒ 2x_w=1 Widerspruch; leicht für CP und PC über ℚ/ℤ; Literatur nicht geprüft; keine Neuheit | BEWIESEN | 66–73 | — | kurz |
| §11 | Stabilisierung ≤ n+n(n−1) Fakten (gemessen 1–2 Runden); Transferschritt PC-Grad ≤2; Primzahlen der Diagonale von A als Kandidaten | BEWIESEN / VERIFIED-Skript gemischt | 76–80 | — | kurz |
| offen | Owner-Instanz 46/31 nicht prüfbar (Nachricht abgeschnitten, 18 von 31 Klauseln) | OFFEN | 81 | — | n.a. |

- Verweise: T147–T150, T149 (Fixpunkte), T150 (CNT-Familie).

## T152 — Temporal Algebraic Complexity Conservation Law (TACCL) (theory/T152-temporal-algebraic-complexity-conservation-law-2026-11-30.md)
Status Z. 5–17: PROVED (elementar, vollständig) §1–§5; BARRIER (PROVED) §6; OPEN: T127.B(b)/(40a) nicht geschlossen, kleinste Restverpflichtung §8. Keine Neuheit (M=D+J und Zeitbilanz sind Buchhaltungsidentitäten; MC ≥ codim und Quadratische-Form-Schranke klassisch, BPP 2000/Boyar–Find nicht neu gelesen). MMW (STOC19) im Original geprüft: Thm 1.2 (Update Õ(s²), Platz Õ(s), Anfragen Länge Õ(s)), Thm 4.1, Thm 1.3 (Orakel A∈PH & search-MCSP^A[s] ohne poly-Platz/poly-Update-Streaming ⇒ P≠NP). CHOPRS/OPS nicht neu gelesen.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| L1 | Kette V₀⊂…⊂V_k (V_{i+1}=V_i+span{ab}) mit W⊆V_k ⇔ Schaltkreis mit k ANDs; M_X(W)=min{k: Kette}, dim V_k=dim V₀+k | BEWIESEN | 26–30 | — | kurz |
| L2 | M_X(W)=min{dim E−dim V₀: E⊇V₀+W, W⊆C_E^∞(V₀)} (Erweiterungsraum) | BEWIESEN | 32–36 | — | kurz |
| L3 | M_X(W)=D_X(W)+J_X(W), D=dim(V₀+W)−dim V₀, J=min dim E/(V₀+W) | BEWIESEN | 38–39 | — | kurz |
| L4 | D ≤ M; M ≤ |X|−dim V₀; 0 ≤ J ≤ |X|−dim(V₀+W) | BEWIESEN | 41–45 | — | kurz |
| L5 | Restriktionsschranke: M_X(W) ≥ cod_X(W), also J ≥ cod_X(W)−D | BEWIESEN | 48–52 | — | kurz |
| Referenzfall | f_k=Σa_ib_i auf F₂^{2k}: D=1, M=k, J=k−1 (polare Form alternierend Rang 2k; max. isotroper Unterraum Dim k) | BEWIESEN (konsistent mit MC quadratischer Formen = Rang/2, BPP 2000 EXTERN) | 54–60 | — | kurz |
| L6 | cod_X(W) ≤ m ⇒ jede Restriktions-/Gradschranke ≤ m=S+1 je Übergang; Gradschranke M ≥ deg−1 ≤ m−1 | BEWIESEN | 62–63 | — | kurz |
| T1–T3 | Zeitbilanz: D_t−L_t=dim V_t−dim U_t; Σ_{t≤N}D_t=dim V_N−dim V₀−N+ΣL_t; ΣM_t=dim V_N−dim V₀−N+Σ(L_t+J_t) | BEWIESEN | 67–72 | — | kurz |
| L7 | Umkodierung φ: M(φ∘δ_t) ≤ M(δ_t)+M(φ); Toffoli hat M=1; V_t,D_t,L_t,J_t nicht kodierungsinvariant; jede Bijektion von F₂² ist affin (|AGL(2,2)|=24=4!) | BEWIESEN | 86–90 | — | decide (|AGL(2,2)|=24) |
| L8 | size ≥ M; size ≤ 2k(m+k)+ℓ(m+k+1)+k ⇒ MC poly ⇔ Schaltkreisgröße poly (nichtuniform) | BEWIESEN | 92–95 | — | kurz |
| §5 Satz | "Für jede poly-Platz-Kodierung jedes korrekten Ein-Pass-Algorithmus für search-MCSP[n²] hat ein Übergang superpoly MC" ⇒ NP⊄P/poly (unbeabsichtigte Verstärkung von B) | BEWIESEN | 98–108 | — | schwer |
| §6 (a)–(d) | (a) strukturelle Uhr ΣD_t ≤ N(S+1), D_t ≤ S+1; (b) Restriktions-J-Schranken ≤ S+1; (c) Lokalität: Orakelgatter fan-in t(n)=O(s log s) ⇒ gleiche Schranken, kann MMW-Übergänge nicht trennen; (d) Zählen von Zuständen durch T127 §3 widerlegt (2^{poly} Restklassen genügen unbedingt) | BARRIER (PROVED) | 111–120 | — | n.a. |
| §7 | Minimale Zwischenräume E = "Mitgliedschaftsräume" früherer Runden; einzig erzwingende Graph-Eigenschaft hohes cod_X (≤S+1 nach L6); T151-Transfers über F₂ affin (Träger ≤2), ändern M, J nicht | BEWIESEN (klassifizierend) | 122–126 | — | n.a. |
| OBL-152 | Maß μ auf Folgen (δ_t) mit (i) Uniformitäts-Sensitivität, (ii) nicht-lokal, (iii) nicht Restriktionstyp, (iv) kodierungsinvariant, (v) μ(jeder korrekte search-MCSP[n²]-Algorithmus) superpoly für ein Schritt; (i)–(iv) notwendig bewiesen; D,L,J,M,cod erfüllen sie nicht | OFFEN | 131–143 | — | n.a. |

- Schranken: J- und cod-Schranken ≤ S+1 je Übergang (Z. 62, 113); ΣD_t ≤ N(S+1) (Z. 76); M ≤ |X|−dim V₀ (Z. 43); size ≤ 2k(m+k)+ℓ(m+k+1)+k (Z. 94).
- Gegenbeispiele: Toffoli (nicht-affine Bijektion mit M=1, Z. 89); Referenzfall f_k (Z. 54–60); "A state can keep information nonlinearly while L_t>0" (Z. 82).
- Korrekturen: keine. Einschränkung Z. 83: ΣM_t ist Summe lokal optimaler Kosten, gleichmäßiger Gesamtalgorithmus kann teurer sein.
- Verweise: T124 (OBL-3C), T127.B(b)/(c), T147–T151 (Z. 122–126); Nachfolger T153, T154.
- Lean: kein Satz von T152 in formal/** (verwandt: temporal/Temporal.lean:compress_barrier, temporal_lower_bound_abstract für T126/T127, nicht T152).

## T153 — Vier-Uhren-Temporalerhaltung und uniforme Diagonalisierung (theory/T153-four-clock-temporal-conservation-uniform-diagonalization-2026-11-30.md)
Status Z. 5–11, 289–293: PROVED Thm 1–7, K1–K3, H1–H3, Kor. 4, Kor. 7, Prop. 3a; REFUTED: AL, generischer Temporal-Speedup, Hierarchie-Transfer aus relativierenden/funktionsebenen Zutaten; BARRIER (PROVED): Relativierung der Vier-Uhren-Diagonalisierung (§6); OPEN: B, T127.B(b), (40a), OBL-153′. Kein Anspruch auf P vs NP. Quellen: MMW im Original; Williams ECCC TR12-059 und Murray–Williams CCC17 nur Abstracts gelesen (Z. 18–24, nur §7 genutzt).

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| K1 | M_t ≤ size(Δ_{n,t}) ≤ O((T_t+S)²) (Tableau-Schaltkreis O(T_t(T_t+S)); T152 L8) | BEWIESEN | 49–51 | — | schwer |
| K2 | Uniform getaktet mit Zeit p(n): Tableau-Schaltkreis in Zeit O(p(n)²log p(n)) schreibbar; K_t ≤ poly(p(n)) | BEWIESEN | 53–55 | — | schwer |
| K3 | T'_t ≤ K+O(σ log σ); inf_A max_t T_t und inf_{uniforme Familien}(K+σ) polynomiell äquivalent | BEWIESEN | 57–59 | — | schwer |
| Kor. K | Vierte Uhr (C4) kollabiert für uniforme Algorithmen; C4 unterscheidet sich von C3 nur gegen nichtuniforme Familien | BEWIESEN | 61–63 | — | n.a. |
| H1 | τ_i=2^{n^i}: τ_i^c/τ_{i+1}=2^{−n^i(n−c)}→0 | BEWIESEN | 68 | — | kurz |
| H2 | DTIME(τ_i^c) ⊊ DTIME(τ_{i+1}) (Zeithierarchie) | BEWIESEN (klassisch) | 70 | — | schwer |
| H3 | (a) Beschreibung eines Schaltkreises ℓ(s) ≤ s(2⌈log₂(n+s+1)⌉+2), für s=n²: ℓ ≤ 4n²log n+O(n²); (b) Aufzählung ≤2^{O(n²log n)}=o(τ₃), nicht als in τ₂ passend gezeigt; (c) Zertifikat 2ⁿ·poly ≤ τ₁·poly; (d),(e) | BEWIESEN (2^{Θ(s log s)} Funktionen: zitiert/EXTERN) | 72–79 | — | kurz |
| Thm 1 | search-MCSP[n²] hat deterministischen Ein-Pass-Algorithmus mit poly(n)-Platz und Update 2^{O(n²polylog n)} ⊆ τ₃^{o(1)} (MMW Thm 1.2 mit A=∅ + Brute-Force der Σ₃SAT-Anfragen) | BEWIESEN | 81–88 | — | schwer |
| Thm 2 (Referenz) | δ_t(q,b)=χ_H(t), H∈DTIME(τ₂)∖DTIME(τ₁^{O(1)}): M=0, aber Δ∉FP; C2 erreicht C3 nicht; Uniforme Härte eines Algorithmus sagt nichts über B (inf über alle) | BEWIESEN | 93–102 | — | schwer |
| Thm 3 | Unter P=NP: Hypothesen (a) Care-Menge ∈PH, (b) Relation ∈PH, (c) Schaltkreis ≤p(n) ⇒ uniforme Konstruktion in poly(n) (Präfixsuche ≤O(p log p) Anfragen); 6-Stufen-Tabelle | BEWIESEN | 104–126 | — | schwer |
| Prop 3a | Es gibt korrekten Algorithmus A' (poly Overhead) mit Care-Mengen ∉PH, außer PH=PSPACE (Seitenregister mit TQBF-Maschine; Hypothesen nach CherryMe-Einwand Iteration 18 am 2026-11-30 explizit gemacht) | BEWIESEN | 131–135 | — | schwer |
| Thm 4 (No-Skip) | Ist Skip_A: D↦Out_A(tt(D)) in poly(n) berechenbar (|D|≤n²/2), dann P=NP (φ unsat ⇔ Out_A(tt(φ))=Out_A(0^N)); Umkehr unter P=NP existiert skipbarer Algorithmus (lexmin per Σ₂-Präfixsuche) | BEWIESEN | 138–148 | — | schwer |
| Kor. 4 | P≠NP ⇔ kein korrekter search-MCSP[n²]-Algorithmus ist poly-skipbar auf succinct Eingaben (exakte Charakterisierung) | BEWIESEN | 149 | — | n.a. |
| Thm 5 | Transfer "succinct-Komposit NP-hart ⇒ Update superpoly": Gegenbeispiele OR (1-Bit-Zustand, SAT), Popcount ((n+1)-Bit, #SAT #P-vollständig), iteriertes S₅-Produkt (O(1)-Zustand, PSPACE-vollständig, zitiert/nicht neu bewiesen) | WIDERLEGT (Kandidat AL); OR, Popcount BEWIESEN; S₅ EXTERN | 151–154 | — | n.a. |
| Thm 5b | Generischer Temporal-Speedup "poly-Update-Streaming ⇒ poly-skipbar": scheitert für OR (außer P=NP) und Parität (außer ⊕CircuitSAT∈P); auch unter P=NP nicht gegeben | WIDERLEGT (Kandidat) | 160–163 | — | n.a. |
| Thm 5c | Korrigiert 2026-11-30 (Manuskript v0.3 §7.5): ursprünglich |D|≤n² vakuös (Kopie von D); korrekt |D|≤n³: ¬B ⇒ SuccSearchMCSP[n²;n³]∈DTIME(2ⁿ·poly(n)); Ziel stärker als B und P≠NP (würde Σ₂P⊄P ergeben) | BEWIESEN (Reduktion; Korrektur der Fassung) | 165–169 | — | n.a. |
| Accounting | Reduktion mit poly-Update-A auf k Strömen zahlt ≥ΣN_i; Gewinn ≤ 2^{Õ(n_i²)}/poly gegenüber Thm 1; benötigte Härte = EXP-artig für kurze Σ₃-Anfragen = OBL-3C (T124), stärker als P≠NP | BEWIESEN | 172–182 | — | n.a. |
| Thm 6 | Relativierungsbarriere: relativ zu O=TQBF scheitert B (MMW-Algorithmus mit TQBF-Orakel, Σ₃SAT ≤_p TQBF); H2, K1–K3, H1/H3, Thm 2–4 gelten relativiert ⇒ kein Beweis von B nur aus vier Uhren, Zeithierarchie, Simulation, Padding | BARRIER (PROVED) | 184–188 | — | n.a. |
| §7 | Williams TR12-059 (L_k hängt von k ab) und Murray–Williams CCC17 (nicht-relativierend; n^{1+o(1)}, LOGSPACE-Uniformität) übertragen nicht; Williams-Uniformisierungslemma; unter NP⊆P/poly Konstruktion in ZPP^NP (zitiert, nicht neu gelesen) | EXTERN (Abstracts) | 190–200 | — | n.a. |
| §8 OBL-153 | Fehlendes Transfer-Statement Π: (i) jeder korrekte poly-Algorithmus hat uniform berechenbare Kodierung mit PH-definierbarer Zustandssemantik; (ii) nicht von monoid-komponierbaren Funktionen geteilt; (iii) scheitert relativ zu TQBF (nicht-relativierend) | OFFEN | 213–222 | — | n.a. |
| Thm 7 | Jeder Beweis von B über Maß μ braucht (α) μ(Δ) ≤ poly für alle Δ∈FP und (β) μ superpoly für jede korrekte Familie; (α) muss relativ zu TQBF scheitern, ist nicht-relativierend | BEWIESEN | 254–258 | — | n.a. |
| Kor. 7 | Keines der Werkzeuge (USCCL, UGR/Blow-Up, UAF/TACCL, Vier Uhren) kann (α) liefern; kann Transfer search-MCSP↔Zeithierarchie nicht schließen | BEWIESEN (Klassifikation) | 260–266 | — | n.a. |
| §10 (a)–(c) | Kandidaten für Kollaps aus ¬B: (a) natürliche Eigenschaft (Razborov–Rudich zitiert: keine sichere PRF in SIZE(n²) gegen uniforme polylog-Platz-Unterscheider, glaubhaft falsch aber kein Widerspruch); (b) Easiness Amplification braucht kleine Schaltkreise für Zeit-beschränkte Berechnungen — folgt nicht aus ¬B; (c) Komposit-Route Brute-Force-Niveau | OFFEN / EXTERN | 270–277 | — | n.a. |
| OBL-153′ | Es gibt Klasse C und Zeitschranke t mit C⊄DTIME(t) per Hierarchie und nicht-relativierenden Beweis von "search-MCSP[n²]∈Streaming[poly,poly] ⇒ C⊆DTIME(t)"; muss relativ zu TQBF scheitern | OFFEN | 279–287 | — | n.a. |

- Schranken: K1 M_t ≤ O((T_t+S)²); K2 K_t ≤ poly(p(n)); Thm 1 Update 2^{O(n²polylog n)}, o(n³) im Exponenten; ℓ(s) ≤ s(2⌈log₂(n+s+1)⌉+2); Zeitbilanz Σ_tM_t ≤ Σ_tO((T_t+S)²), N ≤ C3_total ≤ N·2^{Õ(n²)} (Z. 225–228).
- Gegenbeispiele: OR, Popcount, S₅ (Thm 5); Prop. 3a Seitenregister.
- Korrekturen/Rücknahmen: Thm 5c Fassung |D|≤n² vakuös → |D|≤n³ (Z. 166); Aussagen "R+Φ=R_max" und "(T−H)C=G" in PNP-001 nicht dokumentiert, nicht verwendet (Z. 26, 235).
- Verweise: T152 (M=D+J), T124 (OBL-3C, Drei-Uhren), T127, T70, T118; T86/T95 (USCCL), T136 §27, T93 §12 TEST 2; MMW STOC19. Nachfolger T154.

## T154 — Abschluss-Versuch: nicht-relativierender Temporal-Transfer (theory/T154-final-closure-nonrelativizing-temporal-transfer-2026-11-30.md)
Status Z. 5–7, 151: B, T127.B(b), (40a), P≠NP OFFEN; kein Beweis, kein Manuskript. Neu und PROVED: Thm 8, Prop 11, Prop 13, Prop 14, Methodenschranke §3, Prüfung des No-Skip-Satzes §5. Primärquelle Murray–Williams CCC17 vollständig gelesen (Z. 16–20); MMW und Williams TR12-059 wie T153. Owner-Identitäten R+Φ=R_max und (T−H)C=G als Buchhaltungsidentitäten übernommen, keine Schranken (Z. 11–14; Gegensatz zu T153 Z. 26/235, wo sie "nicht dokumentiert, nicht verwendet" hießen: dort Lesart "nicht in PNP-001-Dokumenten", hier aus dem Owner-Chat übernommen).

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 MW | Murray–Williams Thm 2: (1) Vollständigkeit Thm 14 (Lipton–Williams, Hennie–Stearns, Hopcroft–Paul–Valiant, b(n)=O(n)), (2) Easiness Amplification Lemma 4 (C_{b+1}=E(C_b(x,·),c,i); b=k/ε Iterationen ⇒ TISP[n^k,s]⊆SIZE[n^{1+o(1)}]), (3) LOGSPACE-Generator → Advice → Zeithierarchie; nicht-relativierend per Lemma 4; Anhang A Thm 19 (Orakel B pro festes k); fester Exponent aus (a) konstantes b, (b) einheitliche untere Schranke ≤Õ(t) | EXTERN (im Text gelesen, Zusammenfassung) | 24–39 | — | n.a. |
| Thm 8 | X∈FP^{Σ₃P} hart unter poly-Reduktionen für DTIME(t), t zeitkonstruierbar n^{ω(1)} ⇒ P≠NP (P=NP ⇒ X∈FP ⇒ DTIME(t)⊆P, Diagonalisierung gegen getaktete Maschinen M_i mit Schranke n^i). Anwendbar nur auf die N-Schritt-Komposition, nicht auf den einzelnen Update; Circuit-Min-Merge ∈ FP^{Σ₃P}_∥ | BEWIESEN (Beweis korrigiert 2026-11-30 nach CherryMe-Einwand Iteration 18) | 42–46 | — | schwer |
| Ingr. (2) | Easiness Amplification braucht nichtuniforme Existenzprämisse; ¬B ist Suchprämisse (A erzeugt keine Existenz); Mult. Schranke "≥2ⁿ·T_L(n)" UNGÜLTIG (Gegenbeispiel L_H: Gesamttabelle in O(T_H+2ⁿ)); gültig: max(Ω(2ⁿ), T_single(n)−O(n·2ⁿ)) ≤ T_table(n) ≤ O(2ⁿ(T_single(n)+n)); bekannte nichtuniforme Folgen von ¬B sind Härte-, nicht Leichtigkeits-Aussagen (Razborov–Rudich; CIKK 2016 EXTERN) | BEWIESEN (Teil, "Proved: A creates no existence"); Korrektur WIDERLEGT (alte Schranke) | 48–53 | — | n.a. |
| Ingr. (3) | Padded-Generator-Sprache → Advice braucht Schaltkreise aus (2), scheitert am selben Punkt; MW-Schema trägt nicht auf B über | BEWIESEN/Klassifikation | 55–57 | — | n.a. |
| §3 EXPTIME | L∈DTIME(2^{n²})∖E; P=NP ⇒ Σ_kE=E, E=NE, EXP=NEXP; Widerspruch braucht Σ_kE≠E ⇔ Tally-Menge in Σ_kP∖P (Book 1974 EXTERN) = OBL-3C (T124), stärker als P≠NP, scheitert relativ zu TQBF | OFFEN/EXTERN | 60–61 | — | n.a. |
| Methodenschranke | Alternation Trading: TISP(t,s)⊆Σ_{2k}TIME(O(k·s·t^{1/k})); mit SAT∈DTIME(n^c) und günstigster Komposition: Widerspruch nur wenn c^{2k}/k<1, d.h. c<k^{1/(2k)}; max_k k^{1/(2k)}=3^{1/6}≈1.201 (k=3) ⇒ schließt höchstens SAT∈DTIME(n^{1.2}) aus; Literaturwert 2cos(π/7) EXTERN | BEWIESEN (für die Parameter) | 63–69 | — | kurz (Maximierung k^{1/(2k)}); Rest schwer |
| Prop 11 | Entscheidungsvariante search-MCSP[n²] auf N=2ⁿ Bits ∈ Σ₅TIME(N·polylog N) | BEWIESEN | 72–74 | — | schwer |
| Prop 13 | search-MCSP[(log N)²] per Brute-Force in Zeit N·2^{O(log²N·loglog N)}; poly-Reduktion von L ⇒ L∈DTIME(2^{polylog}); für SAT: NP⊆QP | BEWIESEN | 76–79 | — | schwer |
| Prop 14 | Lange erzeugte Tabellen: (a) succinct: L≤SuccSearchMCSP∈FP^{Σ₂P}, braucht OBL-3C-Typ; (b) Ein-Pass-Poly-Platz-Erzeugung: L∈PSPACE, braucht TISP-Speed-up durch kurze Σ₃-Anfragen (obere Schranke, unbekannt); (c) sonst Erzeugungskosten ≥N oder skipbar ⇒ P=NP | BEWIESEN | 81–89 | — | schwer |
| Fazit §4 | Jede Reduktionsroute zur Hierarchie braucht (13) NP⊆QP, (14a) OBL-3C, oder (14b) Σ₃-Beschleunigung; erste und dritte sind große obere Schranken, zweite stärker als P≠NP | BEWIESEN (Fallanalyse) | 91–96 | — | n.a. |
| OBL-154b | Zeit-Platz-Untere Schranke für SAT (FLvMV/Williams EXTERN), die nicht auf Ein-Pass-Maschinen mit kurzen Σ₃-Anfragen (Länge polylog N) fortgesetzt wird; Reichweite nicht geprüft | OFFEN | 98–100 | — | n.a. |
| §5 No-Skip | Exakte Quantifizierung von T153 Thm 4: für jeden deterministischen korrekten A: ist D↦Out_A(tt(D)) für |D|≤n²/2 in poly(n) berechenbar ⇒ SAT∈P (CNF mit L Literalen hat ≤3L Gatter; n=max(m,⌈√(6L)⌉)); Umkehr ⇐ unter P=NP skipbarer Algorithmus (lexmin per Σ₂-Präfixsuche); P≠NP ⇔ NonSkip ist korrekt, aber ersetzt P≠NP durch äquivalente offene Aussage (zirkulär); nur als Test genutzt (jeder B-Beweis muss NonSkip beweisen) | BEWIESEN | 102–128 | — | schwer |
| §6 Tabelle | Barrieren-Check: MW-Route (nicht-relativierender Kern, aber nichtuniforme Leichtigkeit fehlt), EXPTIME (OBL-3C falsch relativ TQBF; c<1.201), Reduktionsrouten (14a falsch relativ TQBF; OBL-154b), Accounting (Erzeugung ≥N) | BEWIESEN/Klassifikation | 130–137 | — | n.a. |
| §7 | B braucht mindestens eines: (I) nicht-relativierende Leichtigkeitsfolge von ¬B als Prämisse von MW Lemma 4 (keine bekannt); (II) OBL-3C; (III) OBL-154b + quasi-lineare Platz-kleine Reduktion SAT→search-MCSP[(log N)²] (⇒NP⊆QP); (IV) Σ₃-Beschleunigung. (I) ist kleinste Restverpflichtung | OFFEN | 139–149 | — | n.a. |

- Schranken: c<k^{1/(2k)} (max 3^{1/6}≈1.201); Σ₅TIME(N·polylog N); N·2^{O(log²N·loglog N)}; Tabellenbeschränkung gültig max(Ω(2ⁿ),T_single−O(n2ⁿ)) ≤ T_table ≤ O(2ⁿ(T_single+n)).
- Gegenbeispiel: L_H (Z. 51).
- Korrekturen/Rücknahmen: Thm 8 Beweis korrigiert (alter Wortlaut "P ⊆ DTIME(n^c)" war falsch, Z. 44); mult. Tabellenschranke ungültig (Manuskript v0.3 §7.6, Prop 7.5; Z. 51).
- Verweise: T153 (vollständig übernommen), T124, T127, MW CCC17, MMW STOC19; Nachfolger T155.

## T155 — Drei-Uhren-Quantifizierte Darstellung: korrekte Form, explizite Kosten, kleinste Verpflichtung (theory/T155-three-clock-sound-quantified-representation-2026-11-30.md)
Status Z. 14, 97–101: A, B1, B3, C1, C2, D1 PROVED; B2 PROVED (Korrektur von T124 §3); OBL-155 OPEN, nicht-relativierend, ≥ OBL-3C; kein vollständiger Beweis P≠NP (nicht beansprucht). Rechnung `T155/swap.py` (Check A). Abschlusswiderspruch (T124 §1): Existiert die Darstellung, dann P≠NP (PROVED, Z. 14).

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| A | Kanonische rekursive Konstruktion in Form ∃u∀j∃v ist UNSOUND: "∃M∀b∈{L,R} Reach_b" wird zu "∀b∃M Reach_b" (v pro j gewählt); Flat(s,a,T) gilt für jedes a im Bild von f; Induktion über t: Flat(C,C',t)=[C hat Ausgrad]∧[C' im Bild] | BEWIESEN + berechnet | 16–35 | — | kurz |
| A Tabelle | Zufällige Funktionsgraphen, 50 Instanzen: N=16/T=2³: akzeptiert 10.3 (wahr: 1), falsch 9.3; N=32/2⁴: 20.6/19.6; N=64/2⁵: 41.5/40.5; N=128/2⁶: 80.9/79.9; Gesetz falsche Akzepte ≈ |image(f)| ≈ (1−1/e)·N | VERIFIED-Skript | 26–33 | — | decide |
| B1 | Σ_kTIME(2^{O(n)}) ⊆ DSPACE(2^{O(n)}) ⇒ jedes D mit Zielform liegt in ESPACE | BEWIESEN | 38 | — | kurz |
| B2 | Korrektur von T124 §3/H124.1: "ESPACE ⊄ DTIME(2^{n²}) (Raum/Zeit-Hierarchie)" ist als etablierte Tatsache UNGÜLTIG (P=PSPACE ⇒ ESPACE=E ⊆ DTIME(2^{n²}); Aussage impliziert P≠PSPACE, offen); Abschlusswiderspruch unberührt | BEWIESEN (Korrektur) / frühere Aussage zurückgenommen | 39–41 | — | n.a. |
| B3 | D∈DTISP(2^{n³},2^{an}): b-adische Checkpoint-Rekursion mit b=2ⁿ: Tiefe k=⌈log τ₃/log b⌉=n²=log τ₂, Zeit je Ebene 2^{O(n)} ⇒ D∈Σ_{2n²}TIME(2^{O(n)}); konstante Tiefe braucht Verzweigung 2^{n³/k} = dritte Uhr | BEWIESEN | 42–47 | — | kurz |
| Lemma C1 | Einwertige Projektion ⇒ Σ₃: Annahmen: u_x mit |u_x|≤2^{O(n)}, W(u,(t,p),σ,w) in 2^{O(n)}, |w|≤2^{O(n)}, einwertig; dann D∈Σ₃TIME(2^{O(n)}) mit |j|=n³+O(n); Soundness: Einwertigkeit definiert F_u(t,p); Fensterprüfungen für alle j machen F_u zur legalen Berechnung (Induktion über t); Konsistenz kommt aus u, nicht aus v | BEWIESEN | 50–66 | — | schwer |
| Kor. C2 | Deterministische Projektion (W=Schaltkreisauswertung u der Größe 2^{O(n)}) ⇒ Σ₂ genügt (Karp–Lipton–Meyer-Muster auf exponentieller Skala) | BEWIESEN | 67 | — | schwer |
| Kostentabelle C1 | u: 2^{O(n)} (τ₁^{O(1)}); Bereich j: 2^{n³+O(n)} (nur Quantorenbereich); v: 2^{O(n)}; T_R: 2^{O(n)}; explizite Konstruktion von u (run D): 2^{n³+O(n)}; Konstruktion unter P=NP: 2^{O(n)} (Präfixsuche auf coNP-Prädikat "u valid") | Zeilen "explizite Konstruktion" und "coNP-Prädikat" zurückgenommen durch T156 Korr. A/B | 68–77, 103–106 | — | n.a. |
| OBL-155 | ∃D∈DTISP(2^{n³},2^{O(n)})∖DTIME(2^{n²}) mit impliziter Darstellung u_x der Größe 2^{O(n)} und einwertigem NP-Zugriff in 2^{O(n)}; Kette OBL-155(Schaltkreisform) ⇒ OBL-155 ⇒ D∈Σ₃E∖DTIME(2^{n²}) ⇒ OBL-3C ⇒ P≠NP; impliziert ESPACE⊄DTIME(2^{n²}) und Σ₃E≠E; relativ zu TQBF falsch | OFFEN | 79–88 | — | n.a. |
| Prop D1 | Sprungabbildungen J_{i+1}=J_i∘J_i: Komposition verdoppelt Größe, braucht Minimierung 2s→s; C4 ≤ n³·Time_min(2s→s)+poly(s); algebraisch abgeschlossene Sprünge (affin, beschränkter Grad) quadrierbar ohne Minimierung ⇒ D∈E, Widerspruch zur Härte; Folge "Kompression muss nicht-kompositional sein" | BEWIESEN; Folgerung "non-compositional" zu stark ⇒ zurückgenommen (T156 Thm 156.1) | 89–94, 106 | — | n.a. |

- Schranken: Tiefe n²=log τ₂ (B3); |j|=n³+O(n) (C1); falsche Akzepte ≈ (1−1/e)N (A).
- Gegenbeispiel: Flat-Rekursion (A).
- Korrekturen/Rücknahmen: B2 (T124 §3/H124.1); Z. 103–106 (T156 Corr. A, B, D1).
- Verweise: T124, T153 (C4, Thm 3), T119, T122; Nachfolger T156.

## T156 — Uneingeschränkte Tableau-Darstellung: Lemma C1', korrigierte Buchführung, rekursive Komposition (theory/T156-unrestricted-tableau-representation-2026-11-30.md)
Status Z. 4, 152–161: PROVED: Lemma C1' (Fälle a, b), Korrekturen A–C, Thm 156.1, Kor. 156.2, Lemma 156.3, 156.4, §4.1, §4.2; Korrigiert: T155-Tabellenzeilen und T155 D1; OPEN: OBL-156 und OBL-156-alg; NICHT unabhängig begutachtet; P≠NP nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| Lemma C1' | Mit u_x, |u_x|≤2^{O(n)}, uniformem W (|w|≤2^{O(n)}, T_W=2^{O(n)}), R mit Adressgültigkeit, Zeugen, Übergang δ, Initialzeile, Akzeptanz: (a) W syntaktisch einwertig ⇒ x∈D ⇔ ∃u∀j∃v R mit |j|=O(n³) (|j|≤4n³+O(1)); (b) sonst ∃u∀(j,t,p,σ,σ',w,w')∃v[R∧¬(W∧W∧σ≠σ')] weiterhin Σ₃ nach Padding (Universalblock 2^{O(n)}); Soundness für jedes u (auch adversarial), Vollständigkeit mit u=u_x; T_R=2^{O(n)} | BEWIESEN | 6–48 | — | schwer |
| Folge | D∈ESPACE durch die Konstruktion (nicht angenommen): Platz |u|+|j|+|v|+space(R)=2^{O(n)}; Entfernen der Platzschranke von der Maschine entfernt sie nicht von der Sprache | BEWIESEN | 50–54 | — | kurz |
| Korr. A | Run D liefert Historie (2^{4n³} Zellen), nicht kompaktes u_x; T155-Tabellenzeile "explizite Konstruktion von u = 2^{n³+O(n)}" zurückgenommen | zurückgenommen (T155) | 58–60 | — | n.a. |
| Korr. B | Deterministische Projektion: Gültigkeit von u = ∀j R, coNP-artig nach Padding; Zeugenprojektion: ∀j∃v R = Π₂^P (nicht coNP); T155-Tabelle korrigiert; unter P=NP beide in P | BEWIESEN (Korrektur) | 61–64 | — | n.a. |
| Korr. C | PRE(x,y)=∃u(|u|≤s,y Präfix von u)∀(j,…)∃v[R∧SV], s=2^{O(n)}: Σ₃ in Länge M; unter P=NP PRE∈P, s Aufrufe konstruieren ein gültiges u in poly(M)=2^{O(n)}; beweist nur: wenn gültige u existieren, dann konstruierbar; nicht Existenz | BEWIESEN | 65–68 | — | schwer |
| Thm 156.1 | Rekursive Blockkomposition (Gosper-Hashlife, Radius-1-Regel, Repräsentation = DAG von Klassen mit Kompositionstabelle) ist uniform konstruierbar: Q*(x) ≥ Q_norm(x); uniformer Algorithmus berechnet D(x) in Zeit O(Q_norm(x)·log T'·polylog Q_norm) | BEWIESEN | 75–88 | — | schwer |
| Kor. 156.2 | D∉DTIME(2^{n²}·poly(n)) ⇒ für unendlich viele x Q*(x) ≥ 2^{n²}/poly(n); Darstellungen vom rekursiven-Block-Typ (UGR/UBG-Sharing) können |u|=2^{O(n)} für hierarchie-hartes D nicht liefern; Existenz = uniforme Konstruktion | BEWIESEN | 89–91 | — | schwer |
| Tabelle UGR-Quotient | Regel 90: K=10/12/14, T=256/1024/4096, Q=127/159/191 (Q=16K−33=Θ(log T), exakt auf 3 Punkten); Regel 30: Q=4,536/50,438/352,085 (≈ Fläche^{0.7..0.87}); Regel 110, kleiner Seed: Q=2,136/5,038/5,345 (sättigt); Hashlife entscheidet in Õ(Q) | VERIFIED-Skript (T156/ugr_quotient.py; "discovery, not proof") | 92–104 | — | decide |
| Lemma 156.3 | Größenstabilität: Komposition zweier Beschreibungen der Größe s ≤ 2s+O(1), L=log T'=2n³+O(1) Quadrierebenen; Erreichen der Größe 2^{O(n)} braucht geometrisches Mittel Wachstum ≤ 1+O(1/n²); ohne Größenreduktion nur nach O(n) Ebenen = Sprung 2^{O(n)}=τ₁ | BEWIESEN (Arithmetik) | 105–108 | — | kurz |
| Lemma 156.4 | Sprungabbildungskomposition J_{i+1}=J_i∘J_i erlaubt nur S'=2^{O(n)} (T155-Einschränkung); bei unbeschränktem Platz muss die Darstellung adressbasiert sein (Lemma C1') | BEWIESEN | 109–113 | — | kurz |
| §4.1 | Suchstruktur-D (x∈D iff P(x,z*), z* lexikographisch erstes z∈{0,1}^{n³} mit Test(x,z)=1): Darstellung gelingt (|u|=n³, T_W=2^{O(n)}, |j|=O(n³), Σ₂); Härte folgt nicht aus Hierarchie; unter P=NP D∈P^NP-gepaddet ⊆E ⇒ Härte von D impliziert direkt P≠NP; Drei-Uhren-Route liefert hier keine zusätzliche Stärke | BEWIESEN | 117–123 | — | n.a. |
| §4.2 | Universelles D_U={(i,x,pad): M_i akzeptiert x innerhalb 2^{|x|²} Schritten}: D_U∈DTIME(2^{n³})∖DTIME(2^{n²}); D_U∈Σ₃E ⇔ DTIME(2^{n²})⊆Σ₃E; notwendige Folge DTIME(2^{n²})⊆DSPACE(2^{O(n)}) (Raumkompression t→t^{O(1/n)}, weit über Hopcroft–Paul–Valiant t/log t); OFFEN, nicht aus rekursivem Block-Sharing | BEWIESEN (Äquivalenz); OFFEN (Folge) | 125–132 | — | n.a. |
| OBL-156 | ∃D∈DTIME(2^{n³})∖DTIME(2^{n²}) mit einwertiger nichtdeterministischer Darstellung von Tab_x der Größe 2^{O(n)} und Zugriffszeit 2^{O(n)}, von einem Typ, den Thm 156.1 nicht abdeckt; äquivalent: Tab_D hat NSV-Schaltkreise der Größe 2^{O(N^{1/3})}; verwandt: E⊆SIZE(2^{o(n)}) ⇒ P≠NP (OFFEN); OBL-156 ⇒ OBL-3C ⇒ P≠NP; falsch relativ zu TQBF | OFFEN | 134–143 | — | n.a. |
| OBL-156-alg | LDE von Tab_x hat arithmetische Schaltkreise der Größe 2^{O(n)} über F_p; ⇒ OBL-156 (Fall a) | OFFEN | 144–150 | — | n.a. |

- Schranken: |j| ≤ 4n³+O(1); |u|,|w|,|v| = 2^{O(n)}; T_R=4T_W+O(n³)+O(1); Q* ≥ Q_norm, Zeit O(Q_norm·log T'·polylog).
- Gegenbeispiel: Suchstruktur-D (§4.1).
- Korrekturen/Rücknahmen: T155 Tabellenzeilen (Konstruktion, Verifikation) und D1; 3 Korrekturen A, B, C (Z. 58–68, 72).
- Verweise: T155 (Fortsetzung), T124 §1, T153 Thm 3, T119, T122; Hashlife (Gosper).

## T157 — Abhängigkeitsgetriebener algebraischer Erweiterungsoperator und die Drei-Uhren-Darstellung (theory/T157-dependency-driven-extension-operator-2026-11-30.md)
Status Z. 4, 154–157: PROVED: §1 Semantik-Erhaltung, Thm 157.1, Lemma 157.2, Konzentrationslemma, Thm 157.3, Thm 157.4, §6 Konsistenz-Satz, Lemma 157.5, Prop 157.6, Lemma 157.7, Lemma 157.8; OPEN: P157, P157-Q; nicht unabhängig begutachtet; P≠NP nicht beansprucht. Rechnung `T157/semantic_ident.py`. Die 12-/28-Variablen-Kontrollinstanzen wurden nicht verwendet (Z. 5).

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 Operator | E=E3∘E2∘E1 (abhängigkeitsgetriebene Definition, Identifikation, Elimination) auf Zustand G_t=(V_t,E_t,A_t,D_t), Basis B (Boolesche, F_p-Gatter, Zellregel δ von M'); Zulässigkeit Adm(i)–(v); E1 konservative Erweiterung, E3 entfernt nur unangeforderte Objekte, E2 erhält Semantik gdw. Merges korrekt | BEWIESEN (Semantik-Erhaltung) | 8–43 | — | kurz |
| §2 | Kosten je Schritt; Arbeit W ≥ #erzeugte Objekte ≥ S_t, W kann S_t beliebig übersteigen | BEWIESEN (Buchführung) | 45–55 | — | n.a. |
| Thm 157.1 | (a) Fragment {E1, syntaktisches E2, E3, Substitution} wird durch Extended Frege p-simuliert; (b) semantische Identifikation ist EF-Schritt gdw. EF-Beweis von A(z)↔A(z'), sonst "EF + coNP-Identifikation"; (c) jede G_t ist Schaltkreis über B | BEWIESEN | 58–70 | — | schwer |
| Lemma 157.2 | Für festes p simulieren sich F_p-Schaltkreise und Boolesche Schaltkreise mit Faktor poly(log p); ganzzahlige Schaltkreise können 2^{2^s}-Bit-Zahlen erzeugen (verletzt T_W=2^{O(n)}) ⇒ jede zulässige Darstellung ist bis auf poly ein Boolescher Schaltkreis für (t,p)↦Tab_x(t,p); keine Darstellungskraft jenseits von Schaltkreisen | BEWIESEN | 68–70 | — | kurz |
| §4 Konzentration | S_T=S_0·Π(1+ε_i) (Telescoping); |I⁺|·log(1+δ) ≤ log(S_T/S_0)+L⁻; für S_T≤2^{cn} höchstens (cn+L⁻)/log(1+δ) Schritte mit Wachstum ≥1+δ | BEWIESEN | 72–78 | — | kurz |
| Thm 157.3 | Uniformer deterministischer E mit Ausgabe G der Größe S(x), Zugriffszeit a(n): D in Zeit W(x)+a(n) entscheidbar; D∉DTIME(2^{n²}·poly(n)) ⇒ max(W+a) ≥ 2^{n²}/poly(n) für unendlich viele n; C4 ≥ τ₂ erzwungen, S≤τ₁^{O(1)} nicht ausgeschlossen | BEWIESEN | 79–83 | — | kurz |
| Thm 157.4 | Online-Entwicklung = Streaming mit wahlfreiem Zugriff auf die Vergangenheit: D∈DSPACE(2^{O(n)}) | BEWIESEN | 84–87 | — | kurz |
| §6 | Für u=G (DAG über B, Eingänge Adressbits) ist W einwertig (deterministische Auswertung); Lemma 6B.1 Fall (a) greift ⇒ |j|=O(n³), T_R=2^{O(n)}; globale Konsistenz gilt für jede Graphdarstellung | BEWIESEN | 102–108 | — | schwer |
| Lemma 157.5 | In verschachtelter Adressordnung (MSB t, MSB p, …) sind reduzierte OBDD-Knoten in Tiefe 2(k−i) genau die distinkten ausgerichteten Raum-Zeit-Blöcke 2^i×2^i; Zugriffszeit O(N) | BEWIESEN | 111–113 | — | schwer |
| Tabelle OBDD | 1D-CA, kleiner Zufallsseed, interleaved N=12/14/16/18/20: Regel 90: 60/73/86/99/112 (t-first 183→2,623); Regel 30: 380/1,019/2,853/8,484/24,715 (682→74,972); Regel 110: 230/488/824/1,508/2,428 (467→11,914); Gesetze: Regel 90 S=6.5N−18 exakt linear; Regel 30 S≈(2^N)^{0.77}; Regel 110 S≈(2^N)^{0.4}; Ordnung ändert um Faktor bis 23 | VERIFIED-Skript | 114–126 | — | decide |
| Prop 157.6 | Linearer CA über F₂ mit Seed-Breite w: Tab(t,p)=Σ_s seed_s·binom(t,(p−s+t)/2) mod 2; Lucas ⇒ endlicher Automat mit O(w) Übertragszuständen, OBDD O(w·N); uniform in O(w·N) konstruierbar; algebraisch abgeschlossene Tableaus sind uniform zugänglich, nicht hierarchie-hart (exakte Form des T119-Abschlusshindernisses) | BEWIESEN | 127–130 | — | kurz |
| Lemma 157.7 | Ohne Konfigurationswiederholung vor Halt (jeder haltende deterministische Lauf): verschachtelte OBDD-Größe S ≥ R/S'; S≤2^{O(n)} erzwingt S'≥R/2^{O(n)} (Platz ≈ Zeit; write-once-Normalisierung); T155-Raumbeschränkung umgekehrt | BEWIESEN | 131–133 | — | kurz |
| Lemma 157.8 | Ausgerichteter Block durch 1D-Kontext der Breite 3·2^i bestimmt; Hashlife-Aufbau Õ(Q_1D) ≥ S; S≤Q_1D, evtl. strikt; "Lücke S≪Q_1D nicht durch Thm 156.1 ausgeschlossen" | BEWIESEN; Folgerung "nicht ausgeschlossen" für verschachtelte OBDDs durch T158 geschlossen (Korrektur) | 134–136; T158 Z. 101–102 | — | kurz |
| P157 | ∃D∈DTIME(2^{n³})∖DTIME(2^{n²}) mit Booleschem Schaltkreis (äquiv. B-Schaltkreis) der Größe 2^{O(n)} für (t,p)↦Tab_x(t,p); P157 ⇒ D∈Σ₂TIME(2^{O(n)}) ⇒ (mit P=NP) D∈E ⇒ P≠NP; P157 ⇒ OBL-156 ⇒ OBL-3C | OFFEN | 139–141 | — | n.a. |
| P157-Q | Verschachtelter Raum-Zeit-Quadtree (OBDD) der Größe 2^{O(n)}; braucht write-once-Normalisierung | OFFEN in T157; WIDERLEGT in T158 Kor. 158.5(i) | 140; T158 Z. 90, 126 | — | n.a. |
| §8 Versuche | (a) nur syntaktische Identifikation: Thm 156.1 ⇒ S≥2^{n²}/poly; (b) semantische Identifikation: gültig aber keine Schranke der Blockanzahl für universelles D_U (würde DTIME(2^{n²})⊆Σ₂E∩DSPACE(2^{O(n)}) ergeben); (c) Kreuz-Charakteristik: kein Gewinn über poly(log p); (d) LDE: kompakt gdw. arithmetischer Schaltkreis 2^{O(n)} (= OBL-156-alg) | OFFEN (genaue Fehlerzeilen angegeben) | 142–148 | — | n.a. |
| Nicht-Relativierung | E relativiert (Orakelgatter in B lässt §§1–7 gültig); relativ zu TQBF ist P157^A falsch; kein Eigenschaft von E ist der nicht-relativierende Mechanismus; einziger Kandidat algebraisch (Arithmetisierung von δ), Fehlerzeile (d) | BEWIESEN/Klassifikation | 149–152 | — | n.a. |

- Schranken: |j|=O(n³); T_R=2^{O(n)}; S≥R/S' (157.7); OBDD Regel 90: S=6.5N−18; Hashlife-Aufbau Õ(Q_1D); Kosten W ≥ 2^{n²}/poly (157.3).
- Gegenbeispiele: Regel 90/linear (algebraisch abgeschlossen, Prop 157.6).
- Korrekturen/Rücknahmen: Lemma 157.8-Schluss (T158); P157-Q widerlegt (T158); Lemma 6B.1/"T155 space restriction reversed" siehe Z. 133.
- Verweise: T155, T156 (Thm 156.1, Lemma C1'), T119, Manuskript v0.6→v0.7; Nachfolger T158.

## T158 — Residualfunktions-Gesetz für Tableau-OBDDs und Abschluss des K_i-Hebels (theory/T158-residual-function-law-2026-11-30.md)
Status Z. 123–128: Prop 158.1(a)(b)(c) PROVED; Lemma 158.2, Thm 158.3, Kor. 158.4, Kor. 158.5(i)(ii) PROVED (Standard-Hashlife; OBDD-Identifikation und OBL-155-Folge neu); P157-Q und t-first-Form REFUTED als Routen zu OBL-155; Kor. 158.5(iii) t-Ebenen, (iv), P157 (Schaltkreisform) OPEN; nicht unabhängig begutachtet; P≠NP nicht beansprucht. Check `T158/triple_memo.py`.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| Prop 158.1(a) | Einzelseed, Variablen (t,k), verschachtelte Ordnung t_{m−1},k_{m−1},…: f(t,k)=AND_i(¬k_i∨t_i) (Lucas-Form von C(t,k) mod 2): reduziertes OBDD hat exakt 2m innere Knoten | BEWIESEN | 18–39 | — | kurz |
| Prop 158.1(b) | Adresse (t,x), x=2k−t: höchstens c₀ Knoten je Ebene (c₀ absolute Konstante), insgesamt O(m) | BEWIESEN | 40–43 | — | kurz |
| Prop 158.1(c) | Seed der Breite w: Ebene j mit 2^j≥w hat ≤c₀² Residualfunktionen; untere Ebenen ≤2^{O(w²)}; S ≤ 2c₀²m+2^{O(w²)}=O_w(m); lineare CA über F_p sind p-automatisch (Allouche et al.: EXTERN, nicht neu gelesen) | BEWIESEN / EXTERN | 44–51 | — | kurz |
| Lemma 158.2 | Ausgerichteter 2^b×2^b-Block über Segment C zur Zeit t₀ ist Funktion des Tripels (L,C,R) (Lichtkegel); N3_b=Anzahl distinkter Tripel; K_b ≤ N3_b ≤ (K_b+1)³ | BEWIESEN | 54–59 | — | kurz |
| Thm 158.3 (Hashlife-Gesetz) | Zeit(Entscheidung von x) ≤ O(n+Σ_{b≤m}6N3_b) RAM-Schritte ≤ O(n+m(max_bK_b(x)+1)³), also poly(n,m,max_bK_b(x)) auf Mehrband-TM; adaptiv (kennt K_b nicht) | BEWIESEN | 61–78 | — | schwer |
| Kor. 158.4 | Konstante c: D∉DTIME(t(n)) ⇒ für unendlich viele n ∃x mit max_bK_b(x) ≥ t(n)^{1/c}/poly(n,m); für hierarchie-hartes D: max_bK_b ≥ 2^{εn²} unendlich oft (festes ε>0), d.h. S≥τ₂^ε; benötigte Schranke S(Q)≤2^{O(∛log Q)} unmöglich | BEWIESEN | 80–84 | — | schwer |
| Kor. 158.5 (i) | Verschachtelte MSB-first-Ordnung: max_iK_i ≥ max_bK_b ⇒ S_OBDD≥2^{εn²} unendlich oft für hierarchie-hartes D; P157-Q (Quadtree/interleaved) | WIDERLEGT (P157-Q als Route zu OBL-155) | 86–91 | — | n.a. |
| Kor. 158.5 (ii) | t-first-Ordnung: Zahl distinkter Zeilen = Laufzeit+1 > 2^{n²} unendlich oft | WIDERLEGT (einfacher) | 92–95 | — | n.a. |
| Kor. 158.5 (iii) | p-first: p-Ebenen ≤ s+2=2^{O(n)} für D∈ESPACE; Hindernis verlagert sich in t-Ebenen; kein Gesetz | OFFEN | 96–98 | — | n.a. |
| Kor. 158.5 (iv) | Beliebige Ordnungen, LSB-first, allgemeine Schaltkreise nicht von Lemma 158.2 abgedeckt; P157 bleibt offen | OFFEN | 99 | — | n.a. |
| Korrektur 157.8 | "Lücke S≪Q_1D nicht ausgeschlossen" für verschachtelte OBDDs geschlossen: Tripel-Konstruktion kostet ≤m(S+1)³ | BEWIESEN (Korrektur von T157) | 101–102 | — | n.a. |
| §3 OBL-155 | Abgedeckte Instanzen (verschachteltes/Quadtree-OBDD, t-first-OBDD, jede Darstellung mit Schranke für K_b) sind selbst-konstruierend (C4=τ₁^{O(1)} ohne P=NP) und widersprechen der Hierarchie-Härte direkt; Fehlerzeile "K_b ≤ 2^{O(n)} für alle b" ⇒ D∈E; verbleibend: Darstellungen, die exponentiell kleiner als K_b sind = P157 Schaltkreisform OFFEN | BEWIESEN (Reduktion) / OFFEN (Rest) | 104–114 | — | n.a. |
| §4 Check | adv(9,…) = direkte Simulation bei Zeit 512 für Regeln 30/110/90; Memo ≤K_b³: Regel 30 Ebene 3: 2331 Memoeinträge vs K=2523; Regel 110: 446 vs 293; Regel 90: 7 je Ebene | VERIFIED-Skript (ein Sanity-Lauf, keine Benchmark-Serie) | 116–121 | — | decide |

- Schranken: S_OBDD in [max_iK_i−2, Σ_iK_i] (Z. 14); Hashlife Zeit O(n+m(max_bK_b+1)³); max_bK_b ≥ t^{1/c}/poly(n,m); S≥τ₂^ε.
- Gegenbeispiele/Widerlegungen: P157-Q; t-first-Form.
- Korrekturen/Rücknahmen: Korrektur T157 Lemma 157.8; Z. 133–134: "Theorem 158.3 relativizes" ZURÜCKGENOMMEN (T159): Lemma 158.2 nutzt endlichen Radius, Orakelzellen hängen von der ganzen Anfragezeichenkette ab; Thm 158.3 ist ein Lokalitätssatz; explizite Exponenten a=3, b=10, ε=1/20 in T159 §1.
- Verweise: T155 (OBL-155), T156 (Thm 156.1), T157; Nachfolger T159.

## T159 — Geteilte algebraische Generatoren, Rang gegen Anzahl, zertifizierter Zeitzugriff (theory/T159-shared-algebraic-generators-certified-access-2026-11-30.md)
Status Z. 213–219: §1 Checks 1–6 PROVED; §1.7 Korrektur von T158 (Relativierungsaussage zurückgenommen); Thm 159.1 PROVED (nur ausgerichtete Kerne); Def 159.2, Thm 159.3, Prop 159.4–159.6, Thm 159.7, Thm 159.8 (Form) PROVED; Rechnung §4 exakt für k≤10, Wachstumsraten Beobachtungen; P159-TT OPEN (hinreichend für OBL-155); OBL-155 OPEN (äquivalent zur Existenz eines bezeugten GS); nicht unabhängig begutachtet; P≠NP nicht beansprucht. Quellenhinweis Z. 8–12: "Observational Rank Quotients", "Recursive Observational Tensor Reduction", "Mixed Factor Compression" u.a. kommen unter diesen Namen in PNP-001/theory/*.md und research_graph.duckdb NICHT vor (0 Treffer); "ORQ" nur in T140; /root/RustedDuck nicht angefasst.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 Checks 1–6 | T158 Thm 158.3 verifiziert: Memo-Schlüssel sind vorkommende Segmente; Hash-Consing exakt, O(log N) je Operation; Zeile 0 mit ≤⌈n/2^b⌉+3 Segmenten je Ebene; Ausgabe in m Links-Abstiegen; Gesamt N ≤ Σ_b N3_b ≤ (m+1)(K+3)³; T_A(x) ≤ C(n+m)^a(K(x)+1)^b mit a=3, b=10 (grob); Wandsymbol/Padding/Mehrband→Einband O(T²) | BEWIESEN | 26–53 | — | schwer |
| §1.7 | T158-Bemerkung "Theorem 158.3 relativiert" zurückgenommen: Lemma 158.2 nutzt endlichen Radius; Orakelzellen hängen von der ganzen Anfragezeichenkette ab; Thm 158.3 ist Lokalitätssatz | zurückgenommen (T158) | 54–57 | — | n.a. |
| Thm 159.1 | ε=1/(2b)=1/20: für unendlich viele n gibt es akzeptiertes x der Länge n mit K(x)>2^{εn²} (Algorithmus B mit Zeitlimit L(n)=C(n+2n³+O(1))³(2^{εn²}+1)^b ≤ 2^{n²/2+O(log n)} ⇒ D∈DTIME(2^{n²}), Widerspruch); gleich für abgelehnte Eingaben; nur ausgerichtete semantische Kerne (Quadrate/verschachteltes OBDD) | BEWIESEN | 59–71 | — | schwer |
| Def 159.2 | Temporales Generatorsystem GS=(𝔅,Φ,Θ) über Körper F; Θ Teil von u, nie frei; Größe S(GS), Zugriffszeit E(GS) | Definition | 75–82 | — | n.a. |
| Thm 159.3 | (i) deterministisches GS (S,E) ⇒ Boolescher Schaltkreis für Tab der Größe O((S+E)log(S+E)) (Pippenger–Fischer), umgekehrt C ⇒ GS mit r=1; (ii) bezeugtes einwertiges GS ⇔ einwertiger nichtdet. Zugriff (T155 C1/T156 C1'); (iii) über F_p, log p≤2^{O(n)}: poly(log p); geteilte algebraische Generatoren definieren keine Darstellungsklasse jenseits von Schaltkreisen; OBL-155 ⇔ "bezeugtes GS der Größe 2^{O(n)} existiert für jedes akzeptierte x" | BEWIESEN | 85–92 | — | schwer |
| Prop 159.4 | Lineare Generatoren: r_b=rank_F der K_b distinkten Blöcke, r_b ≤ min(K_b,d_b); (a) kleine Blöcke: C(Tab) ≤ C(Θ)+O(r_bd_b) und C(Θ) ≤ d_bC(Tab)+O(r_bd_b) ⇒ gleichwertig zu P157, Komplexität sitzt in Θ; (b) große Blöcke: hierarchischer Tensor (Quadtree-TT) | BEWIESEN | 95–103 | — | schwer |
| TT-Rang | r_b^{TT}=rank der Entfaltung nach den obersten 2(m−b) verschachtelten Bits; Quadtree-TT-Kerne G_b∈F^{r_b×4×r_{b−1}}, Größe Σ_b4r_br_{b−1}; arithmetischer Schaltkreis O(m·max_br_b²) | Definition/BEWIESEN (Größe) | 105–109 | — | kurz |
| Prop 159.5 | t-first-Schnitt: Anzahl distinkter Zeilen = Laufzeit+1, aber rank_F{Row_t} ≤ 1+|Γ|(s(x)+2) (Rang sieht Platz, Anzahl sieht Zeit); für D∈Σ₃E: Rang 2^{O(n)}, Anzahl >2^{n²} unendlich oft; (b) kein Zugriffsgewinn: Koeffizientenvektor c(t) = Konfiguration zur Zeit t, Θ ist das Originalproblem auf der t-Achse; (c) nur Rang-Kleinheit für alle verschachtelten Schnitte ⇒ Tab hat arithmetischen Schaltkreis O(m·2^{O(n)}) ⇒ P157 ⇒ OBL-156 ⇒ OBL-155 ⇒ P≠NP | BEWIESEN | 111–124 | — | schwer |
| P159-TT | ∃D∈DTIME(2^{n³})∖DTIME(2^{n²}) mit Quadtree-TT-Rängen max_br_b^{TT}(x) ≤ 2^{O(n)} für jedes akzeptierte x über festem Körper F; r_b≤K_b, über F_q: K_b≤q^{r_b}; Thm 159.1 erzwingt nur r_b ≥ εn²/log q ⇒ nicht durch T158 widerlegt; Kette P159-TT ⇒ P157 ⇒ OBL-156 ⇒ OBL-155 ⇒ P≠NP | OFFEN (strikt schwächer im Maß als das widerlegte P157-Q) | 126–132 | — | n.a. |
| Prop 159.6 | Rang-Hashlife: Abbildung Tripel→Block ist nicht linear in den One-Hot-Koordinaten; V_{b+1} ist keine Funktion von V_b; allgemeiner Weg = Aufzählung der vorkommenden Blöcke, Kosten ≥K_{b+1}≥2^{εn²} auf irgendeiner Ebene | BEWIESEN (wie formuliert) | 135–139 | — | schwer |
| ANF-Tabelle | Exakte F₂-ANF der Zentralzelle nach k Schritten (Grad, #Monome): k=1: R90 (1,2), R30 (2,4), R110 (3,4); k=4: (1,2), (7,122), (8,72); k=7: (1,8), (13,4852), (12,1724); k=10: (1,4), (19,324572), (18,47872); Regel 30: Grad=2k−1 für k=2..10; Regel 110: Grad≈1.8k; Monomanzahl ≈4^k (R30), ≈3^k (R110) | VERIFIED-Skript (T159/anf_degree.py; "numerical observation, not an asymptotic claim") | 140–150 | — | decide |
| Folgerungen §4 | (1) ANF-Generatoren des k-Schritt-Abbildung haben Größe 2^{Θ(k)} auf diesen Regeln, überbrücken nur k=O(n) < direkte Simulation; (2) konsistent mit T155 D1/T157: beschränkter Grad ⇒ uniformes Quadrieren ⇒ D∈E (Regel 90); (3) lineare Regeln: Span propagiert, Rang-Hashlife funktioniert | BEWIESEN/Beobachtung gemischt | 152–154 | — | n.a. |
| §5 E_dep | Abhängigkeitsgetriebener Operator (Entdecken, Verifizieren (Gauß), Einführen, Parameter, Propagieren, RREF kanonisch, Eliminieren, Rekonstruieren); Semantik exakt; Runde auf N Objekten der Dim d kostet O(Ndr); kumulativ ≥ max_bK_b ≥ 2^{εn²} ("Existenz ≠ Entdeckung") | BEWIESEN | 156–172 | — | schwer |
| Thm 159.7 | Konstruktiver Kollaps für Polynomregel-Operatoren: Runde r kostet ≤poly(|G_r|), nach m Runden poly(|G_m|)-Zeit-Antwort, behaltene Größe ≤2^{O(n)} ⇒ D∈DTIME(m·2^{O(n)})⊆E; für hierarchie-hartes D muss eine Regel Such-/Zertifizierungstyp haben (coNP, T140 ORQ); unter P=NP polynomiell, konsistent mit dem Abschlusswiderspruch (nicht zirkulär) | BEWIESEN | 174–186 | — | schwer |
| Thm 159.8 | Zertifizierter Zeitzugriff W(u,(t,p),σ,w): (i) deterministisch ⇒ einwertig, Σ₂; (ii) bezeugt: Einwertigkeit im bestehenden ∀-Block (T156 C1' Fall b), Σ₃ mit T_R≤2^{O(n)}, Tiefe nicht erhöht; (iii) Soundness für jedes u (T155-Quantorentausch vermieden); (iv) Vollständigkeit ⇔ kompaktes bezeugtes GS ⇔ OBL-155 | BEWIESEN (Form); Existenz OFFEN | 188–201 | — | schwer |
| §7 | Relativ zu TQBF: OBL-155^A, P159-TT^A, P157^A falsch; Fehlerschritt: Orakelantwortzellen hängen von ganzer Anfrage ab, Lemma 158.2 scheitert; nicht-relativierende Eigenschaft = endlicher Radius der Übergangsregel; fehlender Satz: endlicher-Radius-Lokalität + algebraische Eigenschaft X ⇒ Alle-Schnitte-Rang ≤2^{O(n)} auf akzeptierten Eingaben, X darf nicht beschränkten Abschlussgrad implizieren; kein Kandidat X etabliert | OFFEN (Klassifikation) | 203–211 | — | n.a. |

- Schranken: T_A(x) ≤ C(n+m)^a(K+1)^b, a=3, b=10; K(x)>2^{εn²}, ε=1/20; r_b ≤ min(K_b,d_b); rank{Row_t} ≤ 1+|Γ|(s(x)+2); K_b ≤ q^{r_b}; Quadtree-TT-Schaltkreis O(m·max r_b²); Thm 159.3(i) O((S+E)log(S+E)).
- Gegenbeispiele: Regeln 30/110 (ANF-Wachstum), Regel 90 (linear, Kollaps).
- Korrekturen/Rücknahmen: Rücknahme der T158-Aussage "Theorem 158.3 relativizes" (Z. 54–57); Wandlung der Aussage zu Lokalitätssatz.
- Verweise: T155 (swap failure A), T156, T157, T158, T153 §10, T140 (ORQ-coNP), Hashlife.

## T160 — Temporale Exact-One-Zertifikate: LP-Exaktheit, Farkas-/Partialsummen-Zugriff, exakte Fehlerzeilen (theory/T160-temporal-exact-one-certificates-2026-11-30.md)
Status Z. 150–154: Lemma 160.1, Thm 160.2, Kor. 160.3, Thm 160.4 (i)(ii)(iv)(v), Props 160.5–160.9 PROVED; OBL-160 OPEN; Korrekturen 2026-11-30 (Owner-Review; T161 §0) zurückgenommen für 160.5, 160.6, 160.9; nicht unabhängig begutachtet; keine neuen Experimente; P≠NP nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 Lean-Bestand | TEOSC.lean: G a b := E a b true; `G_eq_nor`, `G_anf`, `not/or/and/xor_via_G`; `gadget a b p00 p01 p10 p11 h := E(p00,p01,h) ∧ E(p10,p11,¬h) ∧ E(p10,p11,¬a) ∧ E(p01,p11,¬b)`; `gadget_unique`: Gadget gilt gdw. p_ab one-hot, h=a, AND=p11, NOR=p00 (Lean, `by decide`, keine Axiome); TEOSCAffine: nf_exact, nf_affine, restrict_one, dim_bound, fibre_bound, continuation, search_injective, interval_bound_prog / global_bound unter Modellhypothese `hprog`; T130 Items 6–14 "KNOWN", Formalisierung der Beitrag | BEWIESEN (Lean) — Bericht gibt Lean-Quelle an; hier per rg geprüft | 7–18 | formal/temporal/TEOSC.lean:G_eq_nor, G_anf, xor_via_G, gadget_unique, continuation, search_injective; formal/temporal/TEOSCAffine.lean:nf_exact, nf_affine, restrict_one, dim_bound, fibre_bound, continuation, interval_bound_prog, global_bound | n.a. (erledigt) |
| §0 D-018 | SAT ⇔ GF(3)-Lösungsmenge {Σ_Cx=1} enthält Vektor mit ≤2 verschiedenen Werten; Quellenstatus "proved; exhaustive check n=5, random n=6,7"; Replikation D-018b; Korrektur der Owner-Prämisse: D-018 ist NICHT Lean-verifiziert (ExactOneEquiv.lean beweist nur `four_forms` (Sat⇔Hom⇔CQ⇔IntSol) und `rdf_nine_triples`, keine F₃-Aussage) | BEWIESEN (auf Papier lt. Register) + VERIFIED-Skript; NICHT formalisiert | 22–25, 151 | — (verwandt: formal/exactone/ExactOneEquiv.lean:four_forms, sat_iff_int) | kurz |
| §0 F₃-Äquivalenz | Ax≡1 (mod 3) ∧ x²=x ⇔ Positive 1-in-3 (T151 §1) | BEWIESEN (an der Quelle) | 26 | — | decide |
| §1 E_x | Temporales Exact-One-System: M einbändig, absorbierender Halt (T',0), T'=2^m, m≤2n³+O(1); Zelle (t+1,p) aus (t,p−1),(t,p),(t,p+1) per festem Schaltkreis C_δ, jedes AND/NOR als `gadget`; Variablenadresse (t,p,g,k), Länge O(n³), N=Θ(T'²)=2^{Θ(n³)} Variablen; succinct: Zeilenadresse ↦ 3 Spaltenadressen in poly(m); E_x durch x definiert, nicht Teil von u (kein adversarielle Beschreibung) | Definition | 37–49 | — | n.a. |
| Lemma 160.1 | Lokale LP-Exaktheit: Für Boolesche a,b hat das LP eines `gadget` mit Komplementzeilen und c0=0 genau eine nichtnegative Lösung (die Boolesche aus gadget_unique): ā=1−a, h=a, p10=a−c, p01=b−c, p00=1−a−b+c, c=p11 mit max(0,a+b−1)≤c≤min(a,b) | BEWIESEN | 52–58 | formal/temporal/TEOSC.lean:gadget_unique (Boolesches Analogon, nicht das LP) | kurz |
| Thm 160.2 | Globale LP-Exaktheit: {z≥0: A_xz=b_x} ist der einzelne Punkt z* (wahre Berechnung mit Hilfsvariablen), Induktion in topologischer Ordnung; Eindeutige Erweiterung ≠ effiziente Bestimmung; keine Aussage über beliebige Positive 1-in-3-Instanzen | BEWIESEN | 60–63 | — | schwer |
| Kor. 160.3 | Für jede Adresse (t,p) und Koordinate X mit Wert σ ist E_x∧(X=1−σ) LP-infeasibel; Farkas: g:=A_xᵀy+λe_X≥0, b_xᵀy+λ(1−σ)<0 | BEWIESEN | 65–69 | — | kurz |
| §3 Zertifikat | w=(Y,S,λ) (Schaltkreise der Größe 2^{O(n)}, Werte in Q der Bitlänge 2^{O(n)}), Prüfer W: ∀ Spaltenadresse g_c≥0; ∀ Präfix S(π)=S(π0)+S(π1), S(r)=b_rY(r); Wurzel S(ε)+λ(1−σ)<0 | Definition | 73–80 | — | n.a. |
| Thm 160.4 | (i) Soundness für jedes w; (ii) Einwertigkeit; (iii) Vollständigkeit ⇔ Zertifikat existiert (= OBL-160); (iv) x∈D ⇔ ∃w∀(c,π)R ist Σ₂ mit |w|≤2^{O(n)}, |(c,π)|=O(n³), T_R≤2^{O(n)} (nur Haltzelle zertifiziert; T155-Quantorentausch tritt nicht auf, Soundness = LP-Dualität); (v) Abschluss: Padding auf M=2ⁿ ⇒ Σ₂^P, unter P=NP ⇒ D∈DTIME(2^{O(n)}), Widerspruch; OBL-160 ⇒ P≠NP, jeder Schritt relativiert außer Thm 160.2 | BEWIESEN (i)(ii)(iv)(v) | 82–94 | — | schwer |
| OBL-160 | ∃D∈DTIME(2^{n³})∖DTIME(2^{n²}), sodass für jedes akzeptierte x E_x∧(X_halt=reject) ein Farkas-Zertifikat (y,λ) hat, dessen y und Präfixsummen S Schaltkreise der Größe 2^{O(n)} mit rationalen Werten der Bitlänge 2^{O(n)} haben; Kette OBL-160 ⇒ D∈Σ₂E∖DTIME(2^{n²}) ⇒ OBL-3C ⇒ P≠NP; Beziehung OBL-155 ⇔ OBL-160 nicht bewiesen | OFFEN | 96–99 | — | n.a. |
| Prop 160.5 | Kanonisches Propagationszertifikat = Pfadzahlen; Multiplikator = Anzahl der Ableitungspfade; bei ≥2 Elternschranken je Schritt ≥2^d; Bitlänge bis Θ(T')=2^{Θ(n³)} (obere Abschätzung, keine untere Schranke für alle Zertifikate); Satz "Jedes OBL-160 erfüllende Zertifikat muss Kürzung nutzen" | BEWIESEN (Abschätzung); Satz "must use cancellation" ZURÜCKGENOMMEN (Korrektur: kurzes Zertifikat kann Träger auf forcing-Teilmenge beschränken) | 103–108, 159 | — | n.a. |
| Prop 160.6 | Für Farkas-Zertifikat bᵀy=yᵀAz*=Σ_cg_cz*_c−λσ; Summe braucht wahre Belegung auf supp(g); zwei Wege: (a) g auf Eingabe-/Konstantenspalten (enges Zertifikat), (b) kompakter Präfixsummen-Schaltkreis; Satz "the global sum is the computation" | BEWIESEN (Identität); als Untere-Schranken-Behauptung ZURÜCKGENOMMEN (nur Abhängigkeit von z* auf supp(g)) | 110–117, 160 | — | kurz |
| Prop 160.7 | T140-Transfer: Σq_iP_{i−1}=1+P_m in F₂[y], Schaltkreis O(N)=2^{Θ(n³)}; Verifikation P_m≡0 mod (y_j²−y_j) quantifiziert über τ₃-lange Belegungen; gewöhnlicher Ringersatz P_m=ΣB_j(y_j²−y_j) braucht explizite B_j (Grad bis Lichtkegeltiefe; ANF 4^k Monome auf Regel 30, T159 §4) | BEWIESEN (Fehlerzeile) | 121–127 | — | n.a. |
| Prop 160.8 | Über F_p lassen die linearen Gadget-Zeilen c=p11 frei (3 Gleichungen, 4 Unbekannte, keine Nichtnegativität): lineare F₂/F₃-Widerlegung scheitert; Exaktheit ist Eigenschaft des geordneten Körpers, nicht von F_p; Kreuz-Charakteristik (T151) liefert sie nicht | BEWIESEN | 129–133 | — | kurz |
| Prop 160.9 | "DAG-artige Beweise (CP, PC, Unit-Propagation) von E_x∧(X=1−σ) haben Linien X_{t',p'}=Tab_x(t',p') im Lichtkegel; kompakter adressierbarer Beweis = Σ₃-Tableaudarstellung T156 C1'; Kompression = OBL-155, nicht schwächer"; nur statische Zertifikate (Farkas/IPS) entkommen, mit Koeffizienten- (160.5) bzw. Gradwachstum (160.7) | BEWIESEN; als zu allgemein ZURÜCKGENOMMEN (Linien liegen auf forcing-abgeschlossener Teilmenge; siehe T161 LFC, Sandwich NE[n³/2]⊆LFC⊆Σ₂E) | 135–138, 161 | — | n.a. |
| §6 | Thm 160.2 nutzt endliche Gadget-Abhängigkeit (einzig nicht-relativierende Zutat; nur Existenz des Zertifikats); relativ zu TQBF scheitert Σ₂E-Aussage (T155 D); Beweis von OBL-160 muss LP-Exaktheit oder andere konkrete Eigenschaft von E_x nutzen | BEWIESEN (Thm 160.2 für gewöhnliche Maschinen); OFFEN (Größenschranke) | 144–148 | — | n.a. |

- Schranken: Zertifikat Σ₂ mit |w|≤2^{O(n)}, |(c,π)|=O(n³), T_R≤2^{O(n)}; kanonische Multiplikatoren Bitlänge bis Θ(T')=2^{Θ(n³)}.
- Gegenbeispiele: keine; Fehlerzeilen 160.5–160.9.
- Korrekturen/Rücknahmen (Z. 158–161): 160.5-Satz "must use cancellation"; 160.6 "global sum is the computation" (als untere Schranke); 160.9 "compact DAG proofs = OBL-155" (zu allgemein) — durch T161 ersetzt. Zusätzlich Z. 23: Owner-Prämisse "D-018 Lean-verifiziert" korrigiert.
- Verweise: T130 (TEOSC), T101 (Komplementdrähte, Entry Gadget), T140 (Produktidentität), T150/T151, T155, T156 C1', T159, T44 (D-018); Nachfolger T161.

## T161 — Lokale algebraische Forcing-Zertifikate (LFC): Soundness, Σ₂-Form, Sandwich NE[n³/2] ⊆ LFC ⊆ Σ₂E (theory/T161-local-forcing-certificates-2026-11-30.md)
Status Z. 95–100: Korrekturen §0 angewandt; Thm 161.1, 161.2, Kor. 161.4, §3 PROVED; Thm 161.3 PROVED in outline (Maschinenebene-Ausarbeitung steht aus); OBL-161 OPEN, genau zwischen NE[n³/2]⊄DTIME(2^{n²}) und Σ₂E⊄DTIME(2^{n²}); nicht unabhängig begutachtet; keine Experimente; P≠NP nicht beansprucht. LFC-Definition und Soundness-Satz sind Owner-Beitrag, Verifikation von Claude.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 | Korrekturen zu T160: Prop 160.5 "must use cancellation" zurückgenommen; Prop 160.6 "exact sum is the computation" als untere Schranke zurückgenommen; Prop 160.9 "compact DAG-like proofs = OBL-155" als zu allgemein zurückgenommen (DAG-Linien sind wahre Fakten auf forcing-abgeschlossener TEILMENGE S); LP-Exaktheit Thm 160.2 gilt weiter | Rücknahmen (T160) | 6–15 | — | n.a. |
| §1 Def | G_x Gatter-Graph der deterministischen Maschine (TEOSC-`gadget`-Gatter AND/NOR + Komplementdrähte), Fan-in ≤2, Adresse O(n³), pred(g), Typ in poly(m); Beschriftung L:V(G_x)→{0,1,*} per Schaltkreis C_L; LocalForcing(C_L,x,g) ⇔ L(g)=* oder Eingabe/Konstante mit festem Wert oder intern und für jede Ergänzung a der beschrifteten Vorgänger f_g(a)=L(g) | Definition (Owner) | 18–27 | — | decide |
| Thm 161.1 | Soundness: gilt LocalForcing an jedem g, ist L(g)=val_x(g) an jedem beschrifteten g (Induktion in topologischer Ordnung von G_x; keine adversarielle Ordnung); keine Farkas-Koeffizienten/Summen; Einwertigkeit automatisch | BEWIESEN (Owner-Beweis verifiziert) | 29–35 | — | schwer |
| Thm 161.2 | x∈D ⇔ ∃C_L∀g[LocalForcing∧(g=halt-accept⇒L(g)=1)] (falls akzeptierte x solches C_L haben); |C_L|≤2^{O(n)}, |g|=O(n³), je g-Prüfung poly(m)·|C_L|=2^{O(n)}; Padding auf M=2ⁿ ⇒ Σ₂^P, unter P=NP D∈E Widerspruch | BEWIESEN | 37–44 | — | schwer |
| OBL-161 | ∃D∈DTIME(2^{n³})∖DTIME(2^{n²}) mit LFC-Schaltkreis der Größe 2^{O(n)} für jedes akzeptierte x; OBL-161 ⇒ P≠NP | OFFEN | 45 | — | n.a. |
| Thm 161.3 (Sandwich) | NE[n³/2] ⊆ LFC-Klasse ⊆ Σ₂E (obere Inklusion Thm 161.2; untere: oblivious getaktete Aufzählung (Pippenger–Fischer), Multiplexer-Zellschaltkreise, Beschriftung der Kopf-/Takt-/Zählerbits, nur V(x,y*) explizit, acc ab y* gleich 1 durch eine Eingabe erzwungen; "Partiality is nondeterminism") | BEWIESEN in Umriss ("full machine-level write-up outstanding"); untere Inklusion verbessert zu Σ₂E[n³/3] ⊆ LFC (T162 Thm 162.5) | 48–74, 106 | — | schwer |
| Kor. 161.4 | OBL-161 ⇐ NE[n³/2]⊄DTIME(2^{n²}); OBL-161 ⇒ Σ₂E⊄DTIME(2^{n²}); beide implizieren P≠NP (unter P=NP: NE=E, Σ₂E=E); beide OFFEN; Härte (Hierarchie) nur für deterministisches diagonales D, Kompaktheit (Thm 161.3) für existentielles D∈NE[n³/2]; nichtdeterministische Hierarchie überbrückt nicht (NE⊆NTIME(2^{n²})); fehlende Aussage: Sprache gleichzeitig beweisbar außerhalb DTIME(2^{n²}) und existentiell erzwungen mit 2^{O(n)}-Zeugen | BEWIESEN (Lokalisierung); Parenthese "no OR-shortcut for diagonal D" ZURÜCKGENOMMEN in T162 §0 | 76–85, 105 | — | n.a. |
| §3 | P157 ⇒ OBL-161 (alles beschriften); OBL-155 ⇒ bezeugter LFC (Σ₃); deterministisches OBL-161 folgt nicht gezeigt aus OBL-155; OBL-160 und OBL-161: keine Implikation bewiesen; Relativierung: Thm 161.1–161.2 relativieren, OBL-161^{TQBF} falsch | BEWIESEN | 87–93 | — | n.a. |

- Schranken: |C_L| ≤ 2^{O(n)}, |g| = O(n³); Sandwich NE[n³/2] ⊆ LFC ⊆ Σ₂E (Z. 52).
- Gegenbeispiel: keines; fehlende Aussage Z. 85.
- Korrekturen/Rücknahmen: Z. 6–15 (T160: 160.5, 160.6, 160.9); Z. 105 (Kor. 161.4 Parenthese "no OR-shortcut", durch T162 §0).
- Verweise: T160 (E_x), T156 C1', T155 (B1, C2, D), T124, T157 (P157); Nachfolger T162.

## T162 — Relationale algebraische Forcing-Zertifikate (RFC): Soundness, Semantik, strikter lokaler Gewinn, Klassen-Sandwich Σ₂E[n³/3] ⊆ LFC ⊆ RFC ⊆ Σ₂E (theory/T162-relational-forcing-certificates-2026-11-30.md)
Status Z. 86–92: Korrekturen §0 angewandt; Thm 162.1, 162.2, Prop 162.3, Thm 162.4, Thm 162.6, Kor. 162.7 PROVED; Thm 162.5 PROVED in outline; OBL-162 OPEN; nicht unabhängig begutachtet; keine Experimente; P≠NP nicht beansprucht. RFC-Regel, XOR-Beispiel und Σ∀-Erweiterungsidee sind Owner-Beiträge.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 | Korrekturen zu T161: Kor. 161.4 Parenthese "hardness provable only for deterministic diagonal D, whose forcing sets admit no OR-shortcut" zurückgenommen (bewiesen nur Hierarchie-Härte für diagonales D; nicht bewiesen, dass Zertifikate nicht kompakt sein können); Thm 161.3 untere Inklusion NE[n³/2] → Σ₂E[n³/3] verbessert | Rücknahme (T161) | 6–10 | — | n.a. |
| §1 RFC | Zertifikat = Schaltkreis C_R; auf Zeilenadresse ℓ: Relation R_ℓ auf ≤w Variablen (w feste Konstante, Wahrheitstafel über F₂ bzw. ℤ), ≤k Prämissenzeilen, ≤k Gatteradressen mit E_g, Rang ρ(ℓ); Check(ℓ): Prämissen kleineren Rang und (∧Prämissen)∧(∧E_g) ⇒ R_ℓ, Aufzählung in 2^{O(kw)}=O(1) | Definition (Owner) | 12–21 | — | decide |
| Thm 162.1 | Soundness: gilt Check(ℓ) für alle ℓ, ist jede R_ℓ wahr für val_x (Induktion über ρ); Zertifikat existiert nur für akzeptierte x | BEWIESEN | 23–26 | — | schwer |
| Thm 162.2 | x∈D ⇔ ∃C_R∀ℓ[Check(ℓ)∧ ℓ₀ besagt halt=1]; |C_R|≤2^{O(n)}; unbeschränkte F₂-lineare Relationen bleiben Σ₂ (Res(⊕)/affin, T150) | BEWIESEN | 28–31 | — | schwer |
| OBL-162 | ∃D∈DTIME(2^{n³})∖DTIME(2^{n²}) mit RFC-Schaltkreis 2^{O(n)} für jedes akzeptierte x; OBL-162 ⇒ P≠NP | OFFEN | 32 | — | n.a. |
| Prop 162.3 | Strikter lokaler Gewinn über LFC: XOR(c,c) via `xor_via_G`: z=G(G(c,c),G(G(c,c),G(c,c)))=NOR(¬c,c); LFC muss c beschriften (Ergänzung (0,0)→1, (0,1)→0 nicht erzwungen); RFC mit 3 Zeilen (u+c=1; v+c=0; z=0 aus 1,2 und E_{NOR(u,v)}), Breite ≤3, H(x) verschwindet | BEWIESEN | 35–42 | formal/temporal/TEOSC.lean:xor_via_G (Gatteridentität; Prop selbst nicht formalisiert) | decide |
| Thm 162.4 | Semantik relationaler Elimination: gültiges RFC mit Schluss halt=1 zertifiziert (★) halt=1 für JEDE Belegung β aller Gatter, die auf S mit x übereinstimmt und E_g für g∈U erfüllt (Gatter außerhalb U frei); (a) Werte eliminiert genau wo (★) gilt; (b) Abhängigkeiten nicht eliminierbar, nur kürzende; (c) affine Elimination (TEOSC nf_affine) ist lineare Instanz, irreduzibler Inhalt sitzt an AND-Gattern (multiplikatives Skelett der semantischen Abhängigkeit von halt) | BEWIESEN | 44–52 | formal/temporal/TEOSCAffine.lean:nf_affine (lineare Instanz (c)) | schwer |
| §2 offen | Ob die semantische Abhängigkeit von halt von den AND-Gattern einer hierarchie-harten Berechnung durch Relationsschaltkreis der Größe 2^{O(n)} beschreibbar ist | OFFEN | 52 | — | n.a. |
| Thm 162.5 | Σ₂E[n³/3] ⊆ LFC-Klasse; Σ₂E[g]={D: x∈D ⇔ ∃y∀z,|y|,|z|≤g(n),V(x,y,z)}; Maschine mit äußerer y-Schleife (acc_or), innerer z-Schleife (acc_and), Zeit 2^{2n³/3}·2^{O(n)}≤2^{n³}; alle V(x,y*,z)-Läufe beschriftet; genaue Grenze: dritter Quantor ∃y' in ∀z braucht Skolem-Beschriftung z↦y'(z), nicht kompakt verfügbar | BEWIESEN in Umriss | 55–68 | — | schwer |
| Thm 162.6 | Formatunabhängigkeit: jedes Zertifikatformat mit (i) Schaltkreis 2^{O(n)}, (ii) Gültigkeit = ∀ Adresse (O(n³)) eines in 2^{O(n)} berechenbaren Prädikats, (iii) unbedingter Soundness liefert nur Sprachen in Σ₂E | BEWIESEN | 70–76 | — | schwer |
| Kor. 162.7 | Σ₂E[n³/3] ⊆ LFC ⊆ RFC ⊆ Σ₂E; Σ₂E[n³/3]⊄DTIME(2^{n²}) ⇒ OBL-161 ⇒ OBL-162 ⇒ Σ₂E⊄DTIME(2^{n²}); beide Enden OFFEN, beide implizieren P≠NP; Enden unterscheiden sich nur in Zeugenlänge n³/3 vs 2^{O(n)}; Padding identifiziert sie nicht; Ausdrucksstärkere Formate bewegen sich nur innerhalb des Sandwichs; Relativierung: Thm 162.1, 162.2, 162.6 relativieren; Trennung an beiden Enden scheitert relativ TQBF | BEWIESEN | 77–84 | — | n.a. |

- Schranken: Sandwich Σ₂E[n³/3] ⊆ LFC ⊆ RFC ⊆ Σ₂E; Zeit 2^{2n³/3}·2^{O(n)} ≤ 2^{n³}.
- Gegenbeispiele: XOR(c,c) (Prop 162.3); Skolem-Grenze (Z. 68).
- Korrekturen/Rücknahmen: Z. 6–10 (T161 Kor. 161.4 Parenthese; Thm 161.3 verbessert).
- Verweise: T161, T160, TEOSC (xor_via_G, gadget_unique, nf_affine), T150, T155 C2, T124; Nachfolger T163.

## T163 — Konkrete Diagonalmaschine unter bezeugten relationalen Zertifikaten: Overhead-Elimination, Universalitätsreduktion, exakt benötigte Beschleunigung (theory/T163-diagonal-machine-relational-certificates-2026-11-30.md)
Status Z. 83–95: §0 (a)(b) akzeptiert; WRFC-Soundness und Σ₃-Form PROVED (C1' b-Transfer); D_sp-Härte PROVED (Standard); Lemma 163.1, Thm 163.2, Kor. 163.3 (i)–(v), §4-Reduktionen PROVED; OBL-163 OPEN (Diagonalform von OBL-155); nicht unabhängig begutachtet; keine Experimente; P≠NP nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 (a) | Skolem-Hindernis ist formatspezifisch (nur deterministische LFC/RFC-Form, T162 Thm 162.5-Grenze); Zielform ∃u∀j∃v braucht keine kompakte Skolem-Funktion, kein Limit der Drei-Uhren-Hypothese | Korrektur (T162) akzeptiert | 7–9 | — | n.a. |
| §0 (b) WRFC | Bezeugte relationale Zertifikate: Zeile ℓ durch W(u,ℓ,R,w) zertifiziert, Ränge geprüft; Einwertigkeit [W(u,ℓ,R,w)∧W(u,ℓ,R',w')⇒R=R'] im ∀-Block (Variablen Länge 2^{O(n)}); Soundness per Rang-Induktion (T162 Thm 162.1 je Zeile + T156 C1'(b)); Form Σ₃ mit T_R=2^{O(n)}, nach Padding Σ₃^P | BEWIESEN (Form) | 10–15 | — | schwer |
| D_sp | Dünner Diagonalisierer: Eingaben w=⟨i,1^k⟩, |i|≤log k; U läuft auf (M_i,w) genau 2^{n²}·n Schritte; akzeptiert gdw. M_i w nicht innerhalb akzeptiert hat; Zeit 2^{n²+O(log n)}≤2^{n³}; D_sp∉DTIME(2^{n²}) (Standard) | BEWIESEN (Härte, Standard) | 19–24 | — | schwer |
| Lemma 163.1 | Alle D_sp-spezifischen Abhängigkeiten kompakt: für jedes w Beschriftung durch Schaltkreis der Größe poly(n) mit LocalForcing: (R1),(R2) zu allen Zeiten; (R3) Taktwert als Funktion von t samt Inkrement-Gattern; Steuerzustand/Kopfposition als einheitliche Formeln in t; Copy/Multiplexer-Gatter inaktiver Zellen. Verbleibend unbeschriftet: nur Simulationsgatter (R4),(R5) = kodierte Kopie des Tableaus von M_i auf w; Elimination auf D_sp ⇔ Elimination auf beliebiger Maschine M_i; D_sp trägt keine algebraische Struktur jenseits Universalität | BEWIESEN | 38–49 | — | schwer |
| Thm 163.2 | Hat D_sp für jedes akzeptierte w ein WRFC der Größe 2^{O(n)} (Σ₃), dann liegt jede Tally-Sprache T∈DTIME(2^{k²/2}) in Σ₃TIME(2^{O(k)}); binär: DTIME(2^{4^ℓ/2})⊆Σ₃TIME(2^{O(2^ℓ)}) (nur ⇒ Richtung) | BEWIESEN | 53–60 | — | schwer |
| Kor. 163.3 (i)–(v) | (i) Zeit t muss in Σ₃-Zeit 2^{O(√log t)}=t^{o(1)} simuliert werden; (ii) Σ₃TIME(s)⊆DSPACE(O(s)) ⇒ Tally-Form braucht DTIME(2^{k²/2})_{tally}⊆DSPACE(2^{O(k)}); (iii) unter P=NP widerspricht (i) der unbedingten Tally-Zeithierarchie ⇒ Thm 163.2 impliziert P≠NP von selbst (kein Zirkel); (iv) Checkpoint-Zertifikat (T155 B3) Tiefe Σ_{2j}, Größe/Zeit t^{1/j}·s·j; fehlender Faktor 2^{k²/(2j)}=τ₂^{1/(2j)} (Kosten der Checkpoint-Konstruktion, keine untere Schranke); (v) relativ zu TQBF falsch; Beweis kompakter WRFCs muss nicht-relativierende Eigenschaft beliebiger deterministischer Tableaus nutzen | BEWIESEN | 62–73 | — | schwer (iii: kurz) |
| §4 | Eliminationsregeln wirken nur auf (R4)/(R5): nur kürzende Abhängigkeiten eliminierbar (T162 Thm 162.4); Parity-Maschine hängt von jedem Schritt ab; affine Elimination (nf_affine) behält AND-Skelett; Kopplungsgesetz für beliebige Tableaus nicht bewiesen, nicht widerlegt (unbedingte untere Schranke Σ₃ gegen deterministische Zeit wäre weit jenseits aktueller Werkzeuge) | BEWIESEN (Reduktionen); Aussage "WRFC must carry the full dependency of the halt bit on all steps" ZURÜCKGENOMMEN (T165 §0) | 75–81, 99–102 | formal/temporal/TEOSCAffine.lean:nf_affine (nur erwähnt) | n.a. |
| OBL-163 | Kompakte WRFCs für D_sp existieren; impliziert tally-DTIME(2^{k²/2})⊆Σ₃TIME(2^{O(k)}), was P≠NP impliziert; fehlt: Mechanismus, der τ₂^{1/(2j)} für beliebige deterministische Tableaus entfernt, nicht-relativierend | OFFEN | 92–94 | — | n.a. |

- Schranken: D_sp-Zeit 2^{n²+O(log n)}; Σ₃TIME(2^{O(k)}) ⊇ tally-DTIME(2^{k²/2}); Checkpoint t^{1/j}·s·j; Lücke τ₂^{1/(2j)}.
- Korrekturen/Rücknahmen: Z. 99–102 (T165 §0): "full dependency" zurückgenommen; Cor 163.3(iv) nur relativ zur Checkpoint-Konstruktion.
- Verweise: T155 (B3, C1), T156 (C1' b, "universal D_U"), T160, T161, T162, Book (Tally-Übersetzung); Nachfolger T164, T165.

## T164 — Ereignisdarstellung mit Last-Access-Links (Owner-Rechnung) und ihre exakte Position (theory/T164-event-representation-last-access-2026-11-30.md)
Status Z. 56–60: Owner-Herleitung §1–§4 von Claude auf Papier VERIFIED; §5-Zählerzahlen vom Owner berichtet (s(v) verifiziert; T(r), N_j nicht neu hergeleitet); Props 164.1–164.3 und Thm 164.4 PROVED; offene Verpflichtung OBL-163 in Ereignisform (Existenz kompakter Ereignisschaltkreise, notwendig nicht-konstruktiv); nicht unabhängig begutachtet; P≠NP nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 D | D(x)=1 gdw. M_e(x) akzeptiert nicht innerhalb B(n)=2^{2n²}; D∈DTIME(2^{n³}), D∉DTIME(2^{n²}) (Standard-Diagonale; T163 D_sp mit anderem Budget) | BEWIESEN (Standard) | 9–13 | — | schwer |
| §1 Owner-Herleitung | Σ_{p,q,a}U_{t,p,q,a}=1; F₂-Band-Rekursion und Abschlussform (am Kopf ändert sich A_b um −[a=b]+[w=b], über F₂ auf {0,1} gleich +; Teleskop); Identität gilt auf Booleschen Berechnungswerten, nicht als Polynomidentität; Last-Access-Formel a_t=A_0(p_t) falls ℓ(t)=−1 sonst a_t=w(q_{ℓ(t)},a_{ℓ(t)}), q_{t+1}=δ_Q, p_{t+1}=p_t+δ_P; Konsistenz p_{ℓ(t)}=p_t und ∀s∈(ℓ(t),t): p_s≠p_t; Soundness per Induktion über t | VERIFIED (Papier-Check durch Claude) | 14–21 | — | schwer |
| §1 Zähler | s(v)=4v−2·popcount(v) konsistent mit Inkrementkosten 2(c+1) für c Schluss-Einsen (Legendre: Σ_{u≤v}ν₂(u)=v−popcount(v)); T(r)=2^{r+2}−r−3 und N_j(v) nicht neu hergeleitet (Maschinenspezifikation fehlt im Repo); Owner meldet 32,646 Ereignisse/Links mit 0 Abweichungen | s(v) VERIFIED (Papier); T(r), N_j, 32,646 Ereignisse: EXTERN (Owner-Skript nicht im Repo) | 22–24 | — | decide (s(v) für kleine v) |
| Stand der Technik | Ereignis-/Transkript-Darstellung mit Last-Access-Konsistenz = klassisches Gerät quasi-linearer Cook–Levin-Reduktionen (Cook 1988; Gurevich–Shelah 1989; Robson 1991; Schnorr), aus dem Gedächtnis | EXTERN | 25–27 | — | n.a. |
| Prop 164.1 | Σ₂-Form: für jedes akzeptierte x Schaltkreise E_x:t↦(p_t,q_t,a_t), Λ_x:t↦ℓ(t) der Größe S ⇒ x∈D ⇔ ∃(E,Λ)∀(t,s)[Übergang∧Link∧Endzustand akzeptiert]; |t|,|s|=O(n²); S=2^{O(n)} liefert Σ₂E und T124-Widerspruch unter P=NP | BEWIESEN | 30–32 | — | schwer |
| Prop 164.2 | Äquivalenz mit bezeugtem Tableauzugriff: (⇒) σ=w(q_s,a_s) mit Zeuge s=letzter Besuch; (⇐) Zugriff auf (p_t,q_t,a_t) und ℓ(t); Ereigniskompaktheit und OBL-155 äquivalent bis auf poly(n) und einen Quantor; explizite Größe sinkt von T² auf T | BEWIESEN | 34–37 | — | schwer |
| Prop 164.3 | Hat D kompakte Ereignisschaltkreise für alle akzeptierten x, dann tally-DTIME(2^{k²})⊆Σ₂TIME(2^{O(k)}) (Universalität, T163 Lemma 163.1); impliziert P≠NP von selbst; Owner-Rechnung ⇔ Herleitung für jede deterministische Maschine in 2^{2n²} | BEWIESEN | 39–43 | — | schwer |
| Thm 164.4 | Kein Algorithmus erzeugt bei Eingabe x kompakte Ereignisschaltkreise (E_x,Λ_x) für D in Zeit 2^{εn²} (ε<1, große n): E_x bei t=T liefert Endzustand ⇒ D in Zeit 2^{εn²}+poly(n)|E_x|<2^{n²}; kompakte Ereignisschaltkreise können nur nicht-konstruktiv existieren (vierte Uhr C4≥τ₂^{1−o(1)}) | BEWIESEN | 45–50 | — | schwer |
| §3 | Zählerbeispiel zeigt: Berechnung mit 2^{Θ(r)} Ereignissen kann poly(r)-große exakt verifizierte Ereignisadressierung haben (automatischer/strukturierter Fall, T157 Prop 157.6, T158 Prop 158.1); betrifft nicht hierarchie-hartes D | BEWIESEN/Einordnung | 52–54 | — | n.a. |

- Schranken: |t|,|s|=O(n²), Prüfzeit poly(n)·S; kein Erzeugungsverfahren in Zeit 2^{εn²}, ε<1.
- Korrekturen: keine (Z. 24: T(r), N_j nicht neu hergeleitet).
- Verweise: T163 (D_sp, Lemma 163.1, Cor 163.3 iii), T156 C1', T155, T157 Prop 157.6, T158 Prop 158.1, T159 Thm 159.7; Nachfolger T165.

## T165 — Intervall-Schnittstellenalgebra (Owner) und Schnittstellen-Zählgesetz für hierarchie-harte Berechnungen (theory/T165-interval-interface-algebra-2026-11-30.md)
Status Z. 70–77: Owner-Herleitungen VERIFIED (Papier); T163-Korrekturen §0 angewandt; Thm 165.1, Kor. 165.2, §3 (a)(b) und Nicht-Konstruktivität von (c) PROVED; OBL-165 OPEN (OBL-155 in Schnittstellenform); Addendum Lemma 165.3 PROVED; nicht unabhängig begutachtet; keine Experimente; P≠NP nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 | Korrekturen zu T163: §4 "WRFC must carry the full dependency of the halt bit on all steps" zurückgenommen (T162 Thm 162.4 verlangt nur Abdeckung, nicht schrittweise Darstellung; Owner-Parität ist Gegenbeispiel); Cor 163.3 (iv) τ₂^{1/(2j)} nur Kosten der Checkpoint-Konstruktion | Rücknahmen (T163) | 8–12 | — | n.a. |
| §1 Algebra | Schnittstelle I=[a,b): (h^−,h^+,P_I,R_I,W_I); Komposition zulässig gdw. h_I^+=h_J^- und W_I=R_J auf P_I∩P_J; F₂-Form: v_{IJ}=v_I+v_J+v_Iv_J, R_{IJ}=R_I+(1+v_I)R_J, W_{IJ}=W_J+(1+v_J)W_I, Kompatibilität v_Iv_J(W_I+R_J)=0; Assoziativität (Monoid partieller Bandtransformationen mit Lese-/Schreib-Fußabdruck); Parität: a_t=a_0+(t mod 2), Σ_{t<L}a_t=(L mod 2)a_0+(⌊L/2⌋ mod 2), affine Einzelzellenabbildung der Periode 4, Sprungabbildungen Δ^{2^k} geschlossen (konstante Größe) | VERIFIED (Papier-Check, Vier-Fall-Prüfung) | 14–28 | — | decide (Vier-Fall-Prüfung der Komposition) |
| Stand der Technik | Intervall-Summaries = Crossing-Sequence/Transferfunktion (Hennie, Hartmanis); Komposition = zeitnur Hashlife (aus dem Gedächtnis) | EXTERN | 29 | — | n.a. |
| Thm 165.1 | Memoisierte Schnittstellenauswertung: Zeit(x) ≤ poly(n,m)·Σ_{k≤m}(2K_{k+1}(x)+1)·s_k(x); K_k=Zahl distinkter vorkommender Level-k-Schnittstellen (translationsnormalisiert), s_k=max|P_I|≤min(2^k+1,Platz) | BEWIESEN | 37–47 | — | schwer |
| Kor. 165.2 | D∉DTIME(2^{n²}): für festes ε>0 und unendlich viele n hat ein akzeptiertes x Σ_kK_k(x)s_k(x)≥2^{εn²}; Schnittstellen entweder viele oder groß; Kompression durch Identifikation ausgeschlossen, sobald Zahl und Größe 2^{O(n)}; Zeitnur-Gegenstück zu T158; beantwortet "coupling law for arbitrary tableaux" (T163) für den Identifikationsfall | BEWIESEN (gleiches Argument wie T159 Thm 159.1) | 49–54 | — | schwer |
| §3 | Schnittstelle von [t,t+2^k) = Einschränkung der Sprungabbildung Δ^{2^k} auf vorkommende Konfiguration; (a) algebraisch abgeschlossene Sprünge ⇒ D∈E (T155 D1, T157 Prop 157.6), unmöglich für hierarchie-hartes D; (b) Gleiche-Schnittstellen-Sharing durch Kor. 165.2 unter 2^{εn²} ausgeschlossen; (c) geteilte algebraische Generatoren für verschiedene Schnittstellen: nicht ausgeschlossen (Hashlife braucht gleiche Schnittstellen, Generator-Sharing gibt keinen Lookup-Schlüssel), nicht in Zeit 2^{εn²} erzeugbar (wie T164 Thm 164.4), Existenz nur nicht-konstruktiv | BEWIESEN | 56–64 | — | n.a. |
| §4 | Parität-Rechnung widerlegt Schluss "Abhängigkeit von allen Schritten ⇒ Darstellung aller Schritte"; Regime (a) geschlossene affine Sprungfamilie, kann für hierarchie-hartes D nicht für die ganze Berechnung auftreten, aber für Unterberechnungen (Zähler, Paritätsakkumulatoren, durch Lemma 163.1 eliminiert) | BEWIESEN/Einordnung | 66–68 | — | n.a. |
| OBL-165 | Hierarchie-hartes D hat für jedes akzeptierte x Darstellung der Größe 2^{O(n)} seines Schnittstellenbaums durch geteilte Generatoren (Regime c) mit einwertig zertifiziertem Zugriff; notwendig nicht-konstruktiv, K_ks_k≥2^{εn²} auf irgendeiner Ebene | OFFEN | 74–76 | — | n.a. |
| Lemma 165.3 (Addendum) | Trie braucht keine Teilschlüssel-Suche: alle Schnittstellen in T_k mit gleichen ersten j Erst-Lese-Symbolen haben gleiche (j+1)-te relative Leseposition oder enden vorher (Determinismus); Thm 165.1-Schranke gilt wie angegeben; Fallback (lineare Suche) genügt für Kor. 165.2 | BEWIESEN | 81–89 | — | kurz |

- Schranken: Thm 165.1; Σ_kK_ks_k ≥ 2^{εn²}.
- Korrekturen: T163 §4 und Cor 163.3(iv) (Z. 8–12).
- Verweise: T163, T164 (Thm 164.4), T155 D1/Prop D1, T157 Prop 157.6, T158, T159 (Thm 159.1/159.3), T162 Thm 162.4; Nachfolger T166.

## T166 — Zusammenhängende Fußabdrücke, Gedächtnisbedingungen ohne Last-Access-Funktion, oblivious Sweep-Reduktion auf einen Zeit-String (theory/T166-oblivious-sweep-event-string-2026-11-30.md)
Status Z. 51–54: Owner §1–§3 VERIFIED (Papier); Quantorenform §3 Σ₃; Prop 166.1, Kor. 166.2 PROVED in outline; offen: CC(σ_x) für D_sw; nicht unabhängig begutachtet; P≠NP nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 | Einband-Maschine |p_{t+1}−p_t|≤1: P_I=[l_I,r_I], l_{I∘J}=min, r_{I∘J}=max (diskreter Zwischenwertsatz); v_I braucht O(m) Bit; R_I, W_I weiter r_I−l_I+1 Einträge, s_k und Thm 165.1 unverändert | VERIFIED (Owner, Papier) | 9–12 | — | kurz |
| §2 | Dyadischer Abstieg: W_I(p)=W_{I_1}(p) falls p∈[l_{I_1},r_{I_1}] sonst W_{I_0}(p); R_I symmetrisch; = Last-Access-Funktion ℓ durch Range-Min/Max-Baum; Schnittstellenkompaktheit ⇔ Ereignisfunktion (T164), kein zusätzlicher Gewinn/Hindernis | VERIFIED | 14–17 | — | kurz |
| §3 A/B | Gedächtnisbedingungen A: a_t≠A_0(p_t) ⇒ ∃s<t: p_s=p_t; B: s<t∧p_s=p_t∧w_s≠a_t ⇒ ∃r∈(s,t): p_r=p_t; mit Übergangsprüfungen und Initialisierung erzwingen sie den wahren Lauf; Induktion gemeinsam über t; Form ∃C∀(t,s)∃(r,s') ist Σ₃ (Blöcke O(n³) Bit, Zeit poly(n)|C|); gegenüber T164 Prop 164.1 (Σ₂ mit Λ) wird Λ gegen eine Alternation getauscht; beide schließen unter P=NP | VERIFIED (mit einer Präzisierung) | 19–28 | — | schwer |
| Prop 166.1 | Sweep-Implementierung D_sw (Dreieckswelle über [0,S), S=2^{n²}·poly(n), poly(n) Sweeps je simuliertem Schritt; Zeit ≤2^{2n²+O(log n)}≤2^{n³}; Härte unverändert): p_t (t=2S·c+u: p_t=u für u<S sonst 2S−1−u), ℓ(t) und l_I, r_I für jeden dyadischen Block sind arithmetische Formeln der Größe poly(n) in t, uniform und x-unabhängig | BEWIESEN in Umriss | 30–44 | — | decide (Formel p_t für kleine S) |
| Kor. 166.2 | OBL-155/163/165 für D_sw ⇔ CC(σ_x)≤2^{O(n)} für jedes akzeptierte x (σ_x(t)=(q_t,a_t) Zeit-String über konstantem Alphabet der Länge 2^{n³}); σ_x nicht in 2^{εn²} erzeugbar (Thm 164.4); auf Simulationsspuren Sweep-kodierter Lauf beliebiger M_i; offen: temporaler Zustandsstring jeder deterministischen 2^{k²}-Zeit-Berechnung in Sweep-Normalform hat Schaltkreise 2^{O(k)} (Tally-Form); impliziert P≠NP (T163 Kor. 163.3 iii); Certifikat Σ₂ mit ∀-Block n³ Bit | BEWIESEN in Umriss; Kernaussage OFFEN | 45–49, 43 | — | n.a. |

- Verweise: T164 (Prop 164.1, Thm 164.4), T165 (Thm 165.1), T163 (Lemma 163.1, Cor 163.3 iii), T124; Nachfolger T167. Korrekturen: keine.

## T167 — Zeitintegration in der Zeit-Adress-Algebra (Owner), TT-Abschluss der Ereignisgleichungen in Sweep-Normalform, NE-Form der TT-Route (theory/T167-temporal-integration-tt-rank-NE-2026-11-30.md)
Status Z. 75–79: Owner-Identitäten §1 VERIFIED; §2, Lemma 167.1, Thm 167.2, Kor. 167.3 PROVED (Konstruktionen numerisch geprüft); OBL-167 OPEN (stärkste der Verpflichtungen, impliziert OBL-155/163/165/166); P≠NP nicht beansprucht. Owner meldet exakte Python-Checks (4,096/262,144/64, 0 Abweichungen; Owner-Skript nicht im Repo).

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 Basis | B_j(t)=∏_{j_i=1}t_i ≡ binom(t,j) mod 2 (Lucas); Summation Σ_{s<t}binom(s,j)=binom(t,j+1) (Hockey-Stick) also S B_j=B_{j+1}; B_{2^m}=0 auf [0,2^m); B_iB_j=B_{i OR j}; Zähler x_k=S B_{2^k−1}=B_{2^k}=t_k | VERIFIED | 14–22 | — | decide |
| §1 Ereignisgleichung | Q(t)=Q(0)+S(Δ_Q(C)+Q)(t) bitweise (F₂-Teleskop); Fixpunktgleichung in C, keine geschlossene Form; Zähler schließt, weil Produkte früherer Koordinaten wieder Einzel-Basiselemente sind (automatischer Regime, T157 Prop 157.6, T164 §3); ANF-Termzahlen explodieren für Regel 30/110 (T159) | VERIFIED + Einordnung | 21–23 | — | n.a. |
| §1 TT-Integration | N_i(b)=[[M_i(b), bM_i(0)],[0, M_i(0)+M_i(1)]] liefert S f ⇒ rank(S f)≤2r (rechts-oben-Block summiert über erste Position i mit s_i=0<t_i=1); Re-Check T167/tt.py (zufällige F₂-TTs, m≤7, r≤3); Rangregeln rank(f+g)≤r_f+r_g, rank(fg)≤r_fr_g | VERIFIED-Skript + Papier | 24–27 | — | decide |
| §1 Gedächtnis | A_b(t)=A_{0,b}(P(t))+Σ_{s<t}[P(s)=P(t)]([w_s=b]+[a_s=b]); Gleichheitskern über J⊆[d] hat 2^d Terme; Stand der Technik QTT (Kazeev–Khoromskij–Tyrtyshnikov), F₂-gewichtete Automaten (Carlyle–Paz, Fliess), Nulltest (Schützenberger 1961, Tzeng 1992): Owner-Referenzen (Oseledets, Anantharaman–Sule, Moore) nicht geprüft | VERIFIED; Literatur EXTERN | 28–36 | — | n.a. |
| §2 | TT-Rang an Schnitt k = rank_{F₂}[f(u·2^{m−k}+v)] = Dimension der Spanne der Blockereignisfunktionen; = Regime (c) von T165 §3 für F₂-lineare Generatoren; rank ≤ Zahl distinkter Blöcke, rank ≥ log₂(#Blöcke); Kor. 165.2 schließt niedrigen TT-Rang NICHT aus | BEWIESEN | 38–44 | — | kurz |
| Lemma 167.1 | D_sw mit S=2^d: P(s)=P(t) ⇔ untere d+1 Bits gleich oder komplementär; jede Koordinate von σ TT-Rang ≤r ⇒ (i) f(t+1) ≤2r; (ii) Σ_{h<high(t)}f(h,low(t)) ≤2r; (iii) Komplementkern ≤2r+r; (iv) Polynom konstanten Grades poly(r); (v) A_{0,b}(P(t)) poly(n); Konstruktionen (i),(ii): 6,440 Checks, 0 Fehler (T167/tt.py); Konsistenzfunktion g_x(t)=σ(t+1)−Δ(σ(t),a_t) hat TT-Rang poly(r) | BEWIESEN + VERIFIED-Skript | 46–56 | — | decide (kleine Instanzen) |
| Thm 167.2 | Hat σ_x von D_sw für jedes akzeptierte x TT-Rang ≤R(n) an jedem Schnitt, dann D∈NTIME(poly(R(n),n)) (TT raten, TT von g_x aufbauen, g_x≡0 deterministisch in poly(R,m) testen) | BEWIESEN | 58–66 | — | schwer |
| Kor. 167.3 | R=2^{O(n)} ⇒ D∈NE∖DTIME(2^{n²}) ⇒ NE≠E ⇒ P≠NP; ein Quantor weniger als T164 (Σ₂)/T166; TT-Route braucht hierarchie-hartes deterministisches D in NE = unteres Ende des T161/T162-Sandwichs (OFFEN); für D_sp: tally-DTIME(2^{k²/2})⊆NTIME(2^{O(k)}) | BEWIESEN (Implikation); Prämisse OFFEN | 65–69 | — | n.a. |
| TT-Rang-Untere-Schranke | Nichtdeterministische Zeithierarchie: deterministisches D'∈DTIME(2^{2^{O(n²)}})∖NTIME(2^{n²}); Historien haben TT-Rang ≥2^{εn²} unendlich oft (TT-Rang verhält sich wie nichtdeterministische Zeit) | BEWIESEN | 70–72 | — | n.a. |
| Relativierung | Thm 167.2 relativiert; NE≠E-Konklusion scheitert relativ zu manchen Orakeln ⇒ Beweis niedrigen TT-Rangs muss nicht-relativierend sein | BEWIESEN | 73 | — | n.a. |
| OBL-167 | σ_x von D_sw hat TT-Rang 2^{O(n)} an jedem Schnitt | OFFEN | 78 | — | n.a. |

- Schranken: rank(Sf)≤2r; rank(fg)≤r_fr_g; Thm 167.2 Zeit poly(R,n).
- Korrekturen: Z. 23 Ergebnis "B-Basis-Sparsität gilt nicht allgemein" (T159). Ersetzt: Gedächtniserweiterung 2^d durch Niederbit-Kerne (Z. 81).
- Verweise: T157 Prop 157.6, T159, T164, T165 §3, T166, T161/T162 Sandwich, T163 Lemma 163.1.

## T168 — Gemeinsamer Ereignistensor E_{q,a}(t,p) (Owner): Gedächtnis ohne Positionsprodukte, NE-Form für beliebige Einband-Maschinen, F₂-lineare Hashlife-Relaxation (theory/T168-joint-event-tensor-hashlife-linearisation-2026-11-30.md)
Status Z. 57–60: Owner §2–§9 VERIFIED (Papier; numerische Owner-Checks berichtet, nicht neu ausgeführt: 8 TTs, 16 Zufallsmaschinen, 8,192+32,768 Werte, 0 Abweichungen); Thm 168.1 und §3 PROVED; OBL-168 OPEN; P≠NP nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 | Gedächtnis mit p als Koordinate A_b(t,p)=A_b(0,p)+Σ_{s<t}V_b(s,p) (entfernt 2^d-Expansion für jede Einband-Maschine); interleaved Integration S_t mit Rang ≤2r; Rang A_b ≤ r(A_{0,b})+2|Q||Σ|r_E=O(n+r_E); E_{q,a}=H_qA_a mit rank ≤r_Hr_A; Kopfgleichung (über F₂ höchstens ein Nichtnullterm); Eindeutigkeit per Induktion über t, jede F₂-Lösung ist der wahre Lauf, Exact-One braucht keine globale Zählung; Nulltest (Schützenberger/Tzeng) poly(n,m,r); Haltesignal [t≥h] braucht shift-invarianten Raum der Dim ≥h+1 aber TT-Rang ≤2 (unär/binär-Unterschied zu Koopman) | VERIFIED (Papier); Referenzen EXTERN (Anantharaman–Sule, Oseledets, Moore, Cook–Mertz, Williams nicht geprüft) | 14–27 | — | decide (Haltesignal-Rang) |
| Thm 168.1 | M entscheidet D in 2^{n³}; hat jedes akzeptierte x einen gemeinsamen Ereignistensor E_x (interleaved MSB-first TT) mit Rang ≤R, dann D∈NTIME(poly(R,n)); R=2^{O(n)} und D∉DTIME(2^{n²}) ⇒ NE≠E ⇒ P≠NP; ersetzt T167 Thm 167.2 (keine Sweep-Normalform nötig) | BEWIESEN | 29–33 | — | schwer |
| §3 Position | rank_b(E_x)≤K_b(x) und rank_b(E_x)≥log₂K_b^E(x); T158 erzwingt max_bK_b≥2^{εn²}, schließt OBDD/Quadtree aus, die K_b beschränken; TT-Rang beschränkt K_b nicht (K_b=2^{εn²} mit Rang ≈εn² verträglich) ⇒ überlebende Klasse von T158 "what remains for OBL-155", erste Darstellung mit deterministisch polynomiellem Verifizierer | BEWIESEN | 35–41 | — | n.a. |
| Hashlife nicht linearisierbar | Level-(b+1)-Ergebnis ist konstantgradiges Produkt der Teilblockfunktionen: rank_{b+1}≤(rank_b)^c, über m=n³ Ebenen R^{c^m}, kein Abschluss; niedriger Rang liefert keinen selbst-konstruierenden Algorithmus; konsistent mit T164 Thm 164.4 (nicht-konstruktiv) | BEWIESEN (negativ) | 42–46 | — | n.a. |
| OBL-168 | ∃ hierarchie-hartes D mit gemeinsamem Ereignistensor interleaved TT-Rang 2^{O(n)} für jeden akzeptierten Lauf; Frage: spannen die ausgerichteten Blöcke eines hierarchie-harten Laufs auf jeder Ebene einen 2^{O(n)}-dim. F₂-Raum; Beweis nicht-konstruktiv und nicht-relativierend | OFFEN | 53–55 | — | n.a. |

- Verweise: T167 (Thm 167.2 ersetzt), T158 (Thm 158.3), T164 Thm 164.4, T157/T159. Korrekturen: Thm 168.1 ersetzt Thm 167.2 (Z. 33).

## T169 — Owner-TT-Untere-Schranke (ordnungsunabhängig), Universalitätstransfer (OBL-167/168 für Diagonalisierer widerlegt), Schaltkreis-Konsequenz von OBL-166 (theory/T169-tt-refutation-universality-circuit-consequence-2026-11-30.md)
Status Z. 58–62: Owner §1–§5 VERIFIED; §2 (Widerlegung OBL-167/168 für universelles D) und Thm 169.1 PROVED; Allgemeine-Schaltkreise-Route OPEN, braucht E⊆i.o.-SIZE(2^{O(√N)}) (für falsch gehalten); P≠NP nicht beansprucht. Sanity `T169/hypercube_tt.py` (h=4: maximaler Schnittrang 26–30 unter 4 Zufallsordnungen; nur Illustration).

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 | Korrekturen: τ₁=2ⁿ ist Budget der kompakten Darstellung/Verifikation, Berechnung darf bis τ₃ laufen (T165–T168 nutzen das); Rang eines einzelnen Schreibereignisses (Rang 1, Zuwachs ≤1) vs. Rang des gemeinsamen Tensors aller Ereignisse | akzeptiert | 14–16 | — | n.a. |
| §1 | r(δ_p)=1 unter jeder Ordnung, r(A_{t+1})≤r(A_t)+1; Gleichheitskern Rang 2^k gruppiert, 2 verschachtelt, 1 paarweise; F_G auf Hyperwürfel Q_h (N=2^h=Θ(n²)): jeder balancierte Schnitt hat ≥N/2 kreuzende Kanten (Kantenisoperimetrie); gieriger induzierter Matching k=Ω(N/h²); Nullrestriktion ∏(1+a_ib_i) mit Matrix B^{⊗k}=[[1,1],[1,0]]^{⊗k} Rang 2^k; also r_TT(F_G)≥2^{Ω(N/log²N)} für JEDE Ordnung; Aufsummieren erhöht TT-Rang nicht ⇒ r_E≥2^{Ω(n²/log²n)} für jede Verschachtelung der t- und p-Bits | VERIFIED (Standardtechnik induzierte Matchings/Disjointness-Rang; Razgon-Referenz nicht geprüft) | 18–27 | — | n.a. |
| §2 | Universalitätstransfer: D_sp/D_sw mit Simulationslayout L (poly(n)); M_i schreibt Tabelle F_G∘L' und lehnt ab; N=n²/2, Zeit 2^N·poly≤2^{n²}·n; für große k wird w=⟨i,1^k⟩ AKZEPTIERT mit Ereignistensorrang ≥2^{Ω(n²/log²n)}>2^{cn} ⇒ OBL-167 und OBL-168 für jeden universellen Diagonalisierer mit uniformem Poly-Zeit-Layout WIDERLEGT; nicht widerlegt: niedriger Rang für nicht-universelles hierarchie-hartes D (keine bekannte Härtequelle) | WIDERLEGT (OBL-167/168 für universelles D); durch T171 §2 eingeschränkt | 29–37 | — | n.a. |
| Thm 169.1 | M_i schreibt Tabelle beliebiger f∈DTIME(2^{O(N)}) (N=n²/(2c)); Sweep-Normalform: Endinhalt Zelle p = δ_w(σ(ℓ(T,p))), ℓ uniform: Schaltkreis der Größe S für σ_x ⇒ Schaltkreis S+poly(n) für Tabelle von f. OBL-166 für D_sw (CC(σ_x)≤2^{O(n)} für alle akzeptierten x) impliziert E⊆i.o.-SIZE(2^{O(√N)}); OBL-155 impliziert E⊆i.o.-SV-nichtdet.-SIZE(2^{O(√N)}) | BEWIESEN | 40–43 | — | schwer |
| Bedeutung | Universelle Diagonalroute braucht subexponentielle Schaltkreise für E i.o.; widerspricht Standard-Härtehypothese "E braucht 2^{εN}-Schaltkreise" (Impagliazzo–Wigderson; nichtdet. Version für AM-Derandomisierung); nicht widerlegt (Hypothesen unbewiesen, Folgerung impliziert auch P≠NP); Grenze: TT (Nulltest, NE-Form) unbedingt widerlegt (§2); allgemeine Schaltkreise (Σ₂-Form) auf E⊆i.o.-SIZE(2^{O(√N)}) reduziert — OFFEN, für falsch gehalten; MA-Form mit randomisiertem Nulltest gleich | BEWIESEN (Reduktion) / OFFEN | 44–51 | — | n.a. |
| §4 | F_G hat O(N log N)-Gatter Faktorform, allgemeine algebraische Schaltkreise überleben F_G; jede kompakte Faktordarstellung der Historie des universellen Diagonalisierers muss Tabellen ALLER f∈E auf 2^{O(√N)} komprimieren = Inhalt OBL-155/166 für universelles D | BEWIESEN (Aussage) | 53–56 | — | n.a. |

- Schranken: r_TT(F_G) ≥ 2^{Ω(N/log²N)}; r_E ≥ 2^{Ω(n²/log²n)}; Schaltkreisgröße S+poly(n); E⊆i.o.-SIZE(2^{O(√N)}).
- Gegenbeispiel/Widerlegung: F_G-Tabelle (§2).
- Korrekturen/Rücknahmen (Z. 66–69; T171): "every efficient layout" für TT ÜBERZOGEN (gilt für Zweierpotenz-Blocklayouts; affine Layouts mit anderem b nur in natürlicher MSB-Ordnung); Thm 169.1 zu almost-everywhere verstärkt (T171 Thm 171.1); T169 betrifft nur volle Spuren, Akzeptanzzertifikate unberührt (T171 §3).
- Verweise: T163 Lemma 163.1, T166 (Sweep), T167/T168 (TT), T165; Nachfolger T170, T171.

## T170 — P159-TT ⇔ OBL-168 (Owner), Widerlegung für universelle Diagonalisierer über jedem Körper, Struktursatz für produktkompatible Beobachtungsquotienten (T76) (theory/T170-boolean-quotients-observation-compatibility-2026-11-30.md)
Status Z. 56–62: Owner §4 (OBL-168 ⇔ P159-TT) und Kompatibilitätsbedingung VERIFIED; Owner §5 nur für natürliche Ordnung korrekt; P159-TT und OBL-168 für universelle Diagonalisierer mit effizientem Layout über jedem Körper WIDERLEGT; Thm 170.1, Kor. 170.2, Kor. 170.3 PROVED (endliche Boolesche Ringe); offener Inhalt unverändert: OBL-155 in Schaltkreis-/Zertifikatsform; P≠NP nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 | T168 §3 (Rang zwischen log K_b und K_b; Hashlife linearisiert nicht) wiederholt T159 §3 und Prop 159.6, nicht neu; T168 echte Neuerungen: deterministischer Nulltest-Verifizierer (NE-Form), Entfernung der 2^d-Positionsexpansion; TT seit T2, ATRC/RSC und Beobachtungsquotienten in T76 hätten zitiert werden müssen | Korrektur (T168) | 12–15 | — | n.a. |
| §1 | E_{q,a}=B_{(q,a)}, B_b=A_b+Σ_qE_{q,b} ⇒ r_E≤r_B≤O(n+r_E): OBL-168 ⇔ P159-TT; Owner §5 [u=v]-Tabelle nur für natürliche Adressordnung gültig (verschachtelt Rang 2); ordnungsunabhängige Fassung T169 §2; über jedem Körper ([[1,1],[1,0]] Rang 2 über jedem Körper): P159-TT (jeder feste Körper F) für jeden universellen Diagonalisierer mit effizientem Layout widerlegt; Kompatibilitätsbedingung μ(K,V)+μ(V,K)⊆K (K Ideal) | VERIFIED | 18–25 | — | n.a. |
| Thm 170.1 | X endlich, V⊆F₂^X Unteralgebra unter punktweisem Produkt mit 1, π:V→Q linear mit Kern K: (a) AND kompatibel mit π (K Ideal von V) ⇔ (b) Partition X=X_1⊔…⊔X_k (Atome von V) und Y⊆{1..k} mit Q≅F₂^Y, π(f)=(Wert von f auf X_i)_{i∈Y}; dim Q=|Y| ist Klassenzahl, nicht linearer Rang (V endlicher Boolescher Ring ≅F₂^k; Ideale von F₂^k=span{e_i: i∉Y}) | BEWIESEN (Standardalgebra, neue Anwendung) | 27–40 | — | kurz |
| Folgerung | Exakte AND-kompatible Beobachtungsquotienten können nur Punkte IDENTIFIZIEREN (Partition) und VERGESSEN (Restriktion); linearer Gewinn jenseits Zählung (TT-Rang, T76-Rangquotient dim Q=rank(VᵀU)) ist mit AND inkompatibel; Identifikation = Zählregime (T158, T165 Kor. 165.2), Restriktion = Partialität (T161 LFC) | BEWIESEN | 36–40 | — | n.a. |
| Kor. 170.2 | Zeitverschiebungs-Kompatibilität: π kompatibel mit Pull-back f↦f(·+1) ⇒ Partition shift-kompatibel; Accept-Beobachtungen [t≥h] erhalten ⇒ k≥h+1 (verallgemeinert Halte-Signal-Argument T168); Binäradress-Operatoren umgehen das nur durch Linearität und Nicht-AND-Kompatibilität, dort multiplizieren sich Ränge | BEWIESEN | 42–45 | — | kurz |
| Kor. 170.3 | Minimaler Quotient trivial: Partition {akzeptiert irgendwann, lehnt irgendwann ab} kompatibel mit Schrittabbildung, dim Q=2; π auf Startkonfiguration = x entscheiden (T164 Thm 164.4: nicht in 2^{εn²} für hartes D); Zertifizieren von π entlang des Laufs = OBL-155; T76-Route = (i) Identifikation (Zählgesetze, T158/T165), (ii) Restriktion (LFC, Sandwich NE[n³/2]⊆LFC⊆Σ₂E), (iii) zertifizierte Quotientenabbildung (OBL-155, für universelles D ⇒ E⊆i.o.-SIZE(2^{O(√N)}), T169 Thm 169.1); nicht-exakte Quotienten erhalten AND nicht, keine Soundness bekannt | BEWIESEN | 46–55 | — | n.a. |

- Schranken: dim Q=|Y| (Klassenzahl); k ≥ h+1 für [t≥h].
- Widerlegungen: P159-TT/OBL-168 für universelle Diagonalisierer (jeder feste Körper, effizientes Layout; Einschränkung durch T171 §2).
- Verweise: T159 §3/Prop 159.6, T168, T169 §2, T76, T161, T164 Thm 164.4, T165 Kor. 165.2; Nachfolger T171.

## T171 — Spuren- vs. Akzeptanzuniversalität: fast-überall-Form von Thm 169.1, Layout-Korrektur zu T169, Inhalt der Akzeptanzzertifikat-Route (theory/T171-acceptance-vs-trace-universality-2026-11-30.md)
Status Z. 41–45: Thm 171.1 (Owner, fast überall) VERIFIED; T169 §2 korrigiert; Thm 171.2 PROVED; Akzeptanzzertifikat-Route ⇔ DTIME(2^{n²}·n)⊆Σ_kE (OFFEN), von T169 unberührt, kein Konflikt mit bekannten Vermutungen; P≠NP nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| Thm 171.1 | M_f berechnet f(z) für alle |z|≤L(k)=⌊ck²⌋ in 2^{O(L)}, speichert bei 2^{|z|}+val(z), lehnt ab; N beliebig, k=⌈√(N/c)⌉; OBL-166 für Sweep-Diagonalisierer ⇒ E⊆SIZE(2^{O(√N)}) für alle großen N (widerspricht auch i.o.-Härte); SV-Version (OBL-155) ⇒ E⊆SV-NSIZE(2^{O(√N)}) a.e. (nur starke nichtdet. Härtehypothese, nicht aus IW) | VERIFIED (Owner) | 12–17 | — | schwer |
| Korrektur T169 §2 | "Refuted for every universal diagonaliser with any efficient layout": ÜBERZOGEN für TT; (a) Schaltkreise (Thm 169.1/171.1) layoutfrei; (b) TT/P159-TT jede Bitordnung für Blocklayouts y=c+2^s·j+Spur (c an 2^s ausgerichtet): D_sp kann so definiert werden ⇒ für dieses D_sp widerlegt; (c) b keine Zweierpotenz: affine Abbildungen = endliche Carry-Transduktionen, Rang ändert sich um Faktor poly(b) nur für natürliche MSB-Ordnung; Ordnungsunabhängigkeit dort nicht etabliert | Korrektur (T169) | 19–26 | — | n.a. |
| §3 | Owner-DAG-Beispiel (beliebige Historie H, Akzeptanz A≡1): bei M_f hängt Ablehnung nicht von der Tabelle ab ⇒ partielles Zertifikat (LFC/RFC/WRFC) kann Tabelle unbeschriftet lassen (*); T169 überträgt sich NICHT auf T160–T163-Zertifikate; passt zu T170 Thm 170.1 (Accept-Quotient = Restriktion = partielles Zertifikat); Universalität wirkt aber auf Entscheidungen: M_i lehnt ab gdw. g(table)=0 für beliebiges E-berechenbares g; Zertifikat muss g bestimmen (T162 Thm 162.4) | BEWIESEN | 29–31 | — | n.a. |
| Thm 171.2 | D_U(⟨i,y⟩)=1 gdw. M_i akzeptiert ⟨i,y⟩ nicht innerhalb 2^{n²}·n Schritten (|i|≤log|y|), hierarchie-hart; haben akzeptierte Eingaben von D_U korrekte Zertifikate der Größe 2^{O(n)} in jedem Σ_k-Format (T162 Thm 162.6), dann DTIME(2^{n²/2})⊆Σ_kTIME(2^{O(n)}) auf binären Eingaben (ohne Tally-Beschränkung) | BEWIESEN | 32–34 | — | schwer |
| Bedeutung | Akzeptanzzertifikat-Route für universelles D = exakt DTIME(τ₂^{1/2})⊆Σ_kTIME(τ₁^{O(1)}); umgekehrt DTIME(2^{n²}·n)⊆Σ_kE schließt (T124); kein bekannter Konflikt mit Härtehypothesen (Σ_kE enthält Funktionen maximaler Schaltkreiskomplexität, Kannan-artig, aus dem Gedächtnis); impliziert P≠NP von selbst (T163 Kor. 163.3 iii) und DTIME(2^{n²/2})⊆ESPACE; kein hierarchie-hartes D außer diagonal/universell bekannt | BEWIESEN / EXTERN | 35–39 | — | n.a. |
| Add. Konstruktionskosten | "Existenz muss nicht-konstruktiv sein" (T164 Thm 164.4-Folge, T168/T170/T171-Wortlaut): UNGENAU; Thm 164.4 schließt nur Konstruktionen in Zeit 2^{εn²} mit effizientem Readout aus; Konstruktion von u in Zeit τ₃ oder mehr zulässig; jedes "non-constructive" in T164–T171 lesen als "nicht in Zeit unter 2^{n²} konstruierbar" | Korrektur (T164–T171) | 50–53 | — | n.a. |
| Add. Nicht-eindeutige Ableitungen (OBL-Ω) | Owner-Schema: u beschreibt Menge S_u von Aussageadressen (Zugehörigkeit und Rang ρ effizient berechenbar, acc∈S_u); φ_j durch Adresse j fixiert (nicht per Zeuge gewählt); für j∈S_u liefert v Prämissenadressen j_1..j_k∈S_u mit ρ(j_i)<ρ(j) und Exact-One-Ableitung; Soundness per Induktion über ρ; keine Einwertigkeitsprüfung nötig (entfernt SV-∀-Block der WRFC, T163 §0 b); Form ∃u∀j∃v, j O(n³) Bit, v 2^{O(n)} Bit = OBL-Ω | VERIFIED (Owner-Schema) | 54–58 | — | schwer |
| Add. Thm 171.2 "iff" | (⇒) gilt für jedes sound Format mit 2^{O(n)}-Verifizierer, Blöcke ≤2^{O(n)} (auch Exact-One-Format mit O(n³)-Bit-Adressen): OBL-Ω für D_U ⇒ DTIME(2^{n²/2})⊆Σ₃TIME(2^{O(n)}); (⇐) nur für Formate, die beliebigen 2^{O(n)}-Verifizierer kodieren können (z.B. TEOSC-Kompilierung von V(x,a,b,c)); für Aussagen auf D_U's eigenem Berechnungsgraph nicht bewiesen; nur (⇒) benutzt | BEWIESEN (⇒); (⇐) unklar/nicht bewiesen | 59–62 | — | n.a. |
| Add. (T183 §23) | Thm 171.2 (⇒) gilt verbatim mit Σ_{k(n)}: OBL-Ω mit Tiefe k(n) für D_U^{(h)} ⇒ DTIME(2^{nh/2})⊆Σ_{k(n)}TIME(2^{O(n)}); unter P=NP widersprüchlich, wenn a^k=o(h) (T183 Thm 183.29); unbedingt ⇒ DTIME(2^{nh/2})⊆DSPACE(2^{O(n)}) (T183 Lemma 183.31), OFFEN | BEWIESEN (lt. T183; außerhalb des Blocks) | 64–66 | — | n.a. |

- Schranken: E⊆SIZE(2^{O(√N)}) a.e.; DTIME(2^{n²/2})⊆Σ_kTIME(2^{O(n)}); L(k)=⌊ck²⌋.
- Korrekturen: T169 §2 (Layout) und Konstruktions-Wortlaut T164–T171.
- Verweise: T169, T170, T163 (Thm 163.2/Kor 163.3 iii), T166, T183 (außerhalb Block); Nachfolger T172.

## T172 — Rückwärtige algebraische Widerlegung des falschen Endzustands (Owner): Verifikation, IPS/Adjungierten-Form, exakte Identität mit LFC/RFC unter OBL-Ω (theory/T172-backward-algebraic-refutation-lfc-duality-2026-11-30.md)
Status Z. 56–62: Owner §1–§4 VERIFIED (Papier); Prop 172.1 und §4 PROVED in outline; OBL-Ω unverändert OFFEN; Owner-SymPy-Checks nicht im Repo; P≠NP nicht beansprucht. Umfang: eine Verpflichtung (OBL-Ω), keine neuen Darstellungsklassen.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 Gadget-Elimination | Aus E(p10,p11,¬a), E(p01,p11,¬b): a=p10+p11, b=p01+p11; Paarprodukte p10p11=0, p01p11=0; p10(1+h)=0, p01h=0; p01[p10(1+h)]+p10[p01h]=p01p10; mit p11²=p11 liegt ab+c im Ideal (Grad-3-Ableitung) | VERIFIED (Papier) | 15–19 | formal/temporal/TEOSC.lean:gadget_unique (nur das Boolesche Gadget, nicht die Idealaussage) | kurz |
| §1 Drei-Gatter-Identität | r_e+c r_d+(a+1)r_c+b(a²+a)+(c²+c)=e in F₂[a,b,c,d,e] ohne Boolesches Quotient; e=c(a+c)=ab·a+ab≡0 konstant (kürzender Fall T162 Thm 162.4) | VERIFIED (Papier) | 20–21 | — | decide |
| §1 Abweichungskalkül | AND: d_g=r_g+z_bd_a+ẑ_ad_b mit ẑ_g=ẑ_aẑ_b; XOR: d_g=r_g+d_a+d_b; Rückwärtsrekursion: z_o+ẑ_o=Σ_gλ_gr_g, also 1=r_reject+Σ_gλ_gr_g wenn ẑ_o=1; λ = reverse-mode-Adjungierte (Baur–Strassen 1983, aus dem Gedächtnis), Widerlegung = IPS-Zertifikat (Grochow–Pitassi 2014, aus dem Gedächtnis) | VERIFIED; Literatur EXTERN | 22–27 | — | kurz |
| §2 | Soundness nutzt ẑ_g=ẑ_aẑ_b (AND), ẑ_g=ẑ_a+ẑ_b (XOR) an jedem Gatter mit λ_g≢0, Prüfer muss ẑ dort prüfen; Eingabereihenfolge: wahre Eingabe 0 in a-Slot ⇒ λ_b=ẑ_aλ_g=0, anderer Zweig ohne Gewicht und Wert; Träger S={g: λ_g≢0} kann ganze Unterberechnungen auslassen (AND durch eine Eingabe auf 0, OR auf 1); XOR gibt λ an beide Eingänge | BEWIESEN | 29–33 | — | kurz |
| Prop 172.1 | Algebraische Widerlegung ⇔ LFC/RFC: (⇐) aus LFC-Beschriftung L (T161): S=beschriftete Gatter, ẑ|_S=L, AND so ordnen, dass beschriftete erzwingende Eingabe in a-Slot, unbeschriftete Gatter λ≡0; (⇒) aus Widerlegung mit Träger S und lokal geprüften Werten: L=ẑ auf S, * sonst erfüllt LocalForcing; symbolische Kürzungen = relationaler Fall (RFC); Σ₂-Format ∃(S,ẑ|_S,Ordnung)∀g; nach T162 Thm 162.6 in Σ₂E; Σ₂E[n³/3]⊆(diese Zertifikate)⊆Σ₂E; algebraisches Dual von LFC/RFC, ändert die Klasse nicht, erfüllt OBL-Ω-Format | BEWIESEN in Umriss | 35–48 | — | schwer |
| §4 | Kompakte Widerlegung ohne lokale Struktur = succincte Summe Σ_gΛ(g,z)r_g(z) über 2^{n³} Gatter; Verifikation = Parität einer Exponentialsumme, ⊕-Typ, nicht Σ_k; T124 braucht Verifizierer-Klasse, die unter P=NP kollabiert; ⊕E kollabiert nicht bekanntermaßen (Toda: PH⊆P^{#P}); Rückwärtsrekursion macht globale Identität zu lokalen Prüfungen | BEWIESEN | 50–54 | — | n.a. |
| §5 offen | OBL-Ω: für universellen Diagonalisierer 2^{O(n)}-Beschreibung eines Trägers S mit Werten ẑ|_S (und symbolischen Kürzungen), deren Rückwärtsgewichte jedes Gatter erreichen, von dem die Ablehnung von M_i abhängt; nach T171 Thm 171.2 (⇒): DTIME(2^{n²/2})⊆Σ₂TIME(2^{O(n)}) | OFFEN | 59–61 | — | n.a. |
| §6 UAF/Universelles Blow-Up-Graph | Owner-Korrektur: λ_g gehören zum impliziten rekursiven Universalgraphen, nicht nachträglich zu fixem G_x; Wörterbuch: Universalgraph = impliziter Adressraum der Aussagen j in ∃u∀j∃v (Adressen O(n³) Bit, Vorgänger/Gattertyp/Gadgetgleichungen in poly(n), uniform außer an Eingabegattern); UAF = lokale Relation R; algebraische Selbstvervollständigung = beliebiges Verfahren für u; Ergebnis zertifiziert = Σ₃-Aussage; (a) x-unabhängiger Teil schon uniform in R; (b) x-unabhängiges vervollständigtes Objekt W_n: als Advice |W_n|≥2ⁿ erlaubt Wahrheitstabelle (Härte sagt nichts), oder uniform berechnet: Zeit(W_n)+Zeit(Spezialisierung)≥2^{εn²} (T164 Thm 164.4-Argument; zulässig, Konstruktion bis τ₃); (c) Ausgabe im Σ₃-Check muss 2^{O(n)} Bit haben ⇒ DTIME(2^{n²/2})⊆Σ₃TIME(2^{O(n)}) | BEWIESEN (Wörterbuch, keine neuen Objekte); OBL-Ω OFFEN | 66–84 | — | n.a. |

- Verweise: T161, T162 (Thm 162.4, 162.6, Kor 162.7), T171 Thm 171.2, T124, T164 Thm 164.4, TEOSC.
- Korrekturen: keine (Owner-Korrektur §6 Entwicklung der λ auf Universalgraph).

## T173 — F₃-Koeffizientenextraktion des Berechnungsergebnisses (Owner): Verifikation und Verifizierer-Klassenbedingung unter OBL-Ω (theory/T173-F3-coefficient-extraction-OBL-Omega-2026-11-30.md)
Status Z. 37–41: Owner-Identitäten §1 VERIFIED; §2 PROVED (Verifizierer-Klassenbedingung); OBL-Ω OFFEN (einzige Verpflichtung); P≠NP nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §1 Blow-up-Kern | M=[[1,0],[0,1],[−1,−1]] Rang 2, Rang multiplikativ unter ⊗: rank(M^{⊗k})=2^k | VERIFIED | 13–14 | — | kurz |
| §1 Filter | (z−2)²=1,1,0 für z=0,1,2 in F₃; Boolesche Lösungen positiver Klausel x+y+w≡1 sind genau Exact-One-Belegungen; Q_G Indikator der Exact-One-Lösungen im affinen F₃-Lösungsraum | VERIFIED | 15 | formal/exactone/ExactOneEquiv.lean:sat_iff_int (verwandt, Z=Int-Lösung nicht F₃) | decide |
| §1 Summenformel | B Vollspalten-Rang; für deterministische TEOSC-Berechnung mit festen Eingaben genau eine Exact-One-Lösung (T130 `gadget_unique`): Σ_λz_oQ_G=z_o(λ*)∈{0,1}, keine Kürzung | VERIFIED | 16 | formal/temporal/TEOSC.lean:gadget_unique (Eindeutigkeit des Gadgets) | kurz |
| §1 Extraktion | Über F₃: Σ_a1=0, Σ_aa=0, Σ_aa²=−1; nach Reduktion mod λ_i³−λ_i faktorisiert Σ über F₃^r je Monom und ist nur für e=(2,…,2) ≠0 ⇒ D(x)=(−1)^r[∏λ_i²]red(z_oQ_G); Chevalley–Warning-Typ (vgl. T93 Lemma D) | VERIFIED | 17–21 | — | kurz |
| §2 | N=2^{Θ(n³)} TEOSC-Variablen, r≤N, deg_λQ_G≤2N, globale Summe über 3^r Punkte; (a) lokales Zertifikat 2^{O(n)} ⇒ OBL-Ω exakt, Extraktionsidentität dann Folge, kein extra Objekt; (b) Zertifizierung als Summenidentität: Mod₃-Zählaussage, Sum-Check interaktiv/randomisiert; Verifizierer-Klasse muss unter P=NP kollabieren, Mod₃-/interaktive Exponentialklassen kollabieren nicht bekanntermaßen (nur PH⊆P^{#P}, IP-Exp⊆ESPACE ⇒ allenfalls P≠PSPACE); Sum-Check bräuchte Auswertungen von Q_G an nicht-Booleschen Punkten (Produkt von 2^{Θ(n³)} Faktoren, dritte Uhr) — gleiche Fehlerzeile wie T172 §4; Koeffizientenformulierung erreicht P≠NP nur über (a) | BEWIESEN | 23–35 | — | n.a. |

- Verweise: T130 (gadget_unique), T93 Lemma D, T172 §4, T124; Nachfolger T174. Korrekturen: keine.

## T174 — Lokaler F₃-Gatterselektor und Delta-Netz-Kontraktion (Owner): Verifikation; Identität der drei Gesichter eines Zertifikats unter OBL-Ω (theory/T174-F3-delta-contraction-three-faces-2026-11-30.md)
Status Z. 39–43: Owner-Identitäten VERIFIED (Papier + exakte endliche Checks: 27/27, 243/243, 4/4, T174/delta_contraction.py); Lemma 174.1, Prop 174.2 PROVED (Umriss der Formatäquivalenz wie T172); OBL-Ω OFFEN; P≠NP nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| Blow-up-Präzision | "Every Basis Sees the Blow-Up" beweist die lexikographische Aussage H_B⊇G[K₂]; Tensorpotenz M^{⊗k} ist andere Konstruktion (Rang 2^k korrekt, aber nicht dieser Satz) | Korrektur/Präzisierung akzeptiert | 15 | formal/wstar/ ist NICHT einschlägig für T174 (W*/Blowup behandeln Baumweite des Blow-up-Kerns; nicht dieser Satz) | n.a. |
| Selektor | W(a,b,c)=χ(a)χ(b)(1−(c−ab)²) auf F₃³ mit χ(z)=(z−2)²; LP-parametrisiertes Gadget (p00=1−a−b+c, p01=b−c, p10=a−c, p11=c; T160 §1); 27/27 | VERIFIED-Skript | 16–17 | — | decide |
| Elimination | 1−(c−ab)²=δ(c,ab) (jedes nichtverschwindende Quadrat in F₃ ist 1) ⇒ Σ_cδ(c,ab)F(c)=F(ab) | VERIFIED | 18 | — | decide |
| Triangulare Kontraktion | D(x)=Σ_co(c)∏_g(1−(c_g−a_gb_g)²), genau ein c (wahrer Lauf) hat Produkt ≠0 ⇒ D(x)=o(c*); 200 zufällige 5-Gatter-Schaltkreise stimmen; rückwärts topologisch = symbolische Substitution c_g↦a_gb_g, vorwärts mit numerischem x = Auswertung, Kosten ~G | VERIFIED-Skript | 19–20 | — | decide |
| Zwei-Gatter-Merge | c₂=ab−a²b+a²b²=ab unter a²=a, b²=b; semantische Redundanz = relationaler/RFC-Fall (T162 Thm 162.4); Farbsymmetrie (Orbits der Größe 3 bei ungepinnten Färbungen) tritt bei TEOSC mit festen Eingaben nicht auf | VERIFIED | 21–22 | — | decide |
| Referenzen | Alon (Combinatorial Nullstellensatz), IPS, GKR, Markov–Shi, Holant 2026: nicht geprüft; keine liefert deterministische Σ₃-Verifikation in 2^{O(n)} (Owner) | EXTERN | 23 | — | n.a. |
| Lemma 174.1 | Teilkontraktion: T Menge von Gattern, deren Ausgaben nicht außerhalb T genutzt werden: Σ_{c_T}∏_{g∈T}δ(c_g,a_gb_g)=1 unabhängig von Werten außerhalb T (Summation in umgekehrter topologischer Ordnung); 193 zufällige Fälle alle =1 (T174/delta_contraction.py); Forcing: AND mit a_g=0 ⇒ δ(c_g,0) unabhängig von b_g, Kegel nur für b_g kontrahiert ohne Auswertung zu 1 | BEWIESEN + VERIFIED-Skript | 26–30 | — | decide |
| Prop 174.2 | Zertifikatformate (i) LFC-Forcing-Labels (T161), (ii) rückwärtige Adjungierte (T172 Prop 172.1), (iii) partielle δ-Kontraktionen mit Gattern außerhalb S in 1-kontrahierenden Mengen (Lemma 174.1 + Forcing) stimmen bis auf poly(n) überein, Werte nur auf S nötig; semantische Merges = relationale Erweiterung (RFC) in allen drei Sprachen; lokale F₃-Elimination = drittes Sprache für dasselbe Σ₂-Zertifikat; entfernt globale affine Basis B, Inhalt unverändert; nach T171 Thm 171.2 (⇒): DTIME(2^{n²/2})⊆Σ₂TIME(2^{O(n)}) | BEWIESEN (Umriss der Formatäquivalenz) | 31–37 | — | schwer |
| OBL-Ω | 2^{O(n)}-Beschreibung der Wertemenge S auf dem Universalgraph für D_U (Gatter, von deren Wert die Akzeptanz nach Forcing und Merge abhängt) | OFFEN | 42 | — | n.a. |

- Verweise: T160 §1, T161, T162 Thm 162.4, T172 Prop 172.1, T171 Thm 171.2, T173. Korrekturen: Blow-up-Präzision (Z. 15).

## T175 — Teleskopierende Akzeptanzidentität: Verifikation, Identifikation, wo ihre Prüfungen sitzen müssen (theory/T175-telescoping-acceptance-identity-point-dichotomy-2026-11-30.md)
Status Z. 73–80: Owner-Identitäten §3–§8 PROVED und geprüft (244200/244200); Lemma 175.1, 175.2, Prop 175.3, Prop 175.4 (a)(b) PROVED; OBL-Ω in Form von Prop 175.4 (c) OFFEN; P≠NP nicht beansprucht. Identität, Rekursion, Kompositionsgesetz sind Owner-Beiträge.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 | F_r=o, F_{g−1}=F_g|_{c_g=h_g}; α=F_g(0), β=F_g(2)−F_g(1), γ=−(F_g(0)+F_g(1)+F_g(2)); L_g=β+γ(c_g+h_g); über F₃ mit c³=c: F_g−F_{g−1}=(c_g−h_g)L_g; o(c)−D_U(x)=Σ_g(c_g−h_g)L_g; Soundness im ehrlichen Punkt c*; Skript T175/telescoping.py: 100 zufällige 5-Gatter-AND-Schaltkreise, ganz F₃⁵ als Funktionen geprüft: "telescoping checks 244200 bad 0" | BEWIESEN + VERIFIED-Skript | 6–22 | — | decide |
| §1 | F_g = partielle Kontraktion (Lemma 174.1); L_g = finite-Differenzen-Adjungierte von T172 (off-trajectory L_g=(F_g(c_g)−F_g(h_g))/(c_g−h_g), auf der Diagonalen ∂F_g/∂c_g); Prop 174.2-Gesicht mit kanonischen expliziten Multiplikatoren; neu: geschlossene Formel λ_g=−L_g und Kompositionsgesetz als Kozykel C_{s,t}=F_t−F_s | BEWIESEN | 24–30 | — | kurz |
| Lemma 175.1 | Punkt-Dichotomie: (a) auf der Trajektorie sind Prüfungen vakuös (F_g(c*_{≤g})=D(x)); einzig informativ ist Rand F_r=o, o(c*)=1, braucht Werte c* auf Träger S (LFC-Gesicht); (b) abseits der Trajektorie ist F_g(c) kontrafaktischer Lauf (Neustart zur Zeit g aus geplanter Konfiguration); für universellen Diagonalisierer = universelles Akzeptanzproblem selbst (Kosten bis τ₃), außer rekursiv zertifiziert | BEWIESEN | 32–39 | — | kurz |
| Lemma 175.2 | Punktweise Prüfungen abseits c* sind unsound: prüft R die Identität 1−o(c)=Σ_g(h_g(c)−c_g)λ_g(c) nur auf Punktmenge P∌c* mit lokal gelieferten Multiplikatoren, kann Prover auf abgelehnten Eingaben bestehen (erstes Gatter g mit c_g≠h_g(c); λ_g(c)=(1−o(c))/(h_g(c)−c_g), andere 0); gesund nur (i) Prüfung bei c* selbst (Träger S, LFC) oder (ii) globale λ-Bedingung in τ₁ (z.B. "Koeffizienten eines committeten Niedriggradobjekts"), dann Identitätstest über F_{3^k} = T173-§2-Route (Sum-Check/GKR, Zufall/Interaktion/Commitments); deterministisches Σ_k bindet adaptives ∃v nicht | BEWIESEN | 41–51 | — | kurz |
| Prop 175.3 | Kompositionsgesetz = Checkpoint-Struktur: C_{s,t}=C_{s,m}+C_{m,t}, auf Trajektorie C_{s,t}(c*)=0; Zertifikat mit Split muss geplanten Zustand am Splitpunkt m tragen; ∀ wählt Hälfte rekursiv: Alternationstiefe log r=O(n³) (Savitch-artig, außerhalb festes Σ_k), fest j: T155 B3 mit Kosten τ^{1/j}·s; keine Kompression jenseits Checkpoint-Konstruktion (nur diese Konstruktion, keine untere Schranke, T163-Korrektur) | BEWIESEN | 53–59 | — | n.a. |
| Prop 175.4 (a) | Beschreibung ist nicht das Hindernis: kanonisches Zertifikat {F_g,L_g} hat uniforme Beschreibung poly(n) (Suffix des uniformen Schaltkreises von U); |u|-Term von Ω(n) trivial erfüllt, Ω(n) in T_R | BEWIESEN; Wort "trivially" für |u| ZURÜCKGENOMMEN in T177 §0(b) (kurze uniforme Beschreibung ≠ kompaktes Zertifikat) | 62 | — | n.a. |
| Prop 175.4 (b) | Zertifikatraum Z(x)={λ: 1−o=Σ_g(h_g−c_g)λ_g in F₃[c]/(c³−c)}; bei D(x)=1 nicht leer, affiner Raum −L+Syz (Syz Modul der Syzygien); Varietät von (c_g−h_g,c_g³−c_g) ist Einzelpunkt c*; mit Feldgleichungen radikal | BEWIESEN; Vorzeichen KORRIGIERT (T183 §0): Z(x)=+L+Syz (aus o−D=Σ(c_g−h_g)L_g folgt 1−o=Σ(h_g−c_g)L_g); "λ_g=−L_g" in §1 betrifft T172-Vorzeichenkonvention, unberührt | 63–66, 100 | — | n.a. |
| Prop 175.4 (c) | OBL-Ω geschärft: ∃λ∈Z(x) und globale Bedingung Φ auf λ mit Φ in Zeit 2^{O(n)} aus u prüfbar, Φ erzwingt die Identität bei c* ohne c* aufzulisten (Lemma 175.2 (ii)), erfragte λ-Werte kosten 2^{O(n)}; kein Kandidat Φ bekannt (natürliche Kandidaten reduzieren auf T173 §2 oder Prop 175.3) | OFFEN | 67–71 | — | n.a. |
| Korrektur Owner §7 | "ohne vorauszusetzen, dass der Akzeptanzbeweis die gesamte Berechnungsspur enthält": korrekt für die Identität, nicht für ihre Verifikation (Lemma 175.2) | Korrektur | 77–79 | — | n.a. |
| Add. §7 | H_T(b)=o_T(c*_T(b),b), "b_i eliminierbar ⇔ Δ_iH_T≡0" (algebraische Form T162 Thm 162.4); q_A=(∏_{i∈A}Δ_i)H_T|_{b_J=0} (Möbius-Inversion); Remark 175.5: gemeinsame Elimination hat kein gemeinsames Kriterium (alle q_A≡0 für A≠∅ ⇔ H_T unabhängig von b_J ⇔ Δ_iH_T≡0 für jedes i∈J einzeln); Gewinn nur in der Beschreibung der eliminierbaren Variablen; gerankter Satz u=(S_u,ρ_u) mit lokalen EO-Ableitungen aus niedrigeren Rängen plus j_acc∈S_u ist sound per Induktion über ρ (Zweig (i) von Lemma 175.2; Zweig (ii) ⇒ T173 §2); OBL-Ω Endform: für D_U(⟨i,y⟩)=1 existiert gerankter Satz (S_u,ρ_u), Mitgliedschaft und Rang aus u in 2^{O(n)}, lokale Ableitungen mit Zeugen v der Größe 2^{O(n)} | BEWIESEN (§2, §3, Remark 175.5); OBL-Ω OFFEN | 84–97 | — | kurz (Möbius-Inversion) |

- Schranken: Alternationstiefe log r=O(n³) (Savitch); T155 B3 τ^{1/j}·s.
- Korrekturen: Prop 175.4(b)-Vorzeichen (T183 §0); Prop 175.4(a) "trivially" (T177 §0b).
- Verweise: T172, T173 §2, T174 (Lemma 174.1, Prop 174.2), T155 B3, T163 Kor. 163.3(iv), T162, T171, T183 (außerhalb Block).

## T176 — Exakte algebraische Zeit-Aggregation (Owner-Herleitung; Claude-Verifikation) (theory/T176-exact-algebraic-temporal-aggregation-2026-11-30.md)
Status Z. 44–48: Owner §1–§6-Identitäten PROVED (507/507 erschöpfend); Remarks 176.1–176.4 PROVED; algebraische Quantorencharakterisierung exakt und äquivalent zur Σ₃-Form von OBL-Ω, kürzt sie nicht; OBL-Ω OFFEN; P≠NP nicht beansprucht. Nummerierungshinweis: Owner schlug "T175" vor, T175 ist belegt ⇒ T176.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 Owner | Lokaler Fehler E_g=F_g−F_{g−1}−(c_g−h_g)L_g; kürzungsfreie Aggregation 𝒜=∏_g(1−E_g²); Raumzeitform 𝒜=∏_t∏_g(1−E_{g,t}²)(1−K_{g,t}²), Intervallgesetz 𝒜_{s,t}=𝒜_{s,m}𝒜_{m,t}; Quantorenaggregation B_j=1−∏_v(1−R(x,u,j,v)), 𝒜(x,u)=∏_jB_j, D_U(x)=1 ⇔ ∃u 𝒜(x,u)=1; deterministische Verifikation, keine Zufall/Kryptographie | Definition (Owner) | 7–15 | — | n.a. |
| §1 | Über F₃: 1−E² Indikator von E=0 ((±1)²=1); ∏(1−E_g²)=1 ⇔ ∀gE_g=0; B_j = OR über v, ∏_jB_j = AND über j: 𝒜=1 ⇔ ∀j∃vR; Intervallgesetz = Kommutativität/Assoziativität; Skript T176/aggregation.py erschöpfend für r≤5 und kleine (J,V): "indicator: True aggregation checks 507 bad 0"; D_U(x)=1 ⇔ ∃u𝒜=1: ⇐ PROVED (T162 Thm 162.1; T175 §7), ⇒ mit |u|≤2^{Cn} = OBL-Ω | BEWIESEN + VERIFIED-Skript | 17–25 | — | decide |
| Remark 176.1 | 𝒜(x,u) ist Standardarithmetisierung von ∀j∃vR (Toda/LFKN); "∃u𝒜=1" = dieselbe Aussage wie die Σ₃-Form von OBL-Ω (weder stärker noch schwächer); direkte Auswertung 2^{|j|}2^{|v|}T_R≥2^{2^{Cn}} doppelt exponentiell, 𝒜 ist Definition, kein Verifikationsverfahren | BEWIESEN | 29–32 | — | n.a. |
| Remark 176.2 | Kanonisches E_g≡0 per Konstruktion; E_g hat nur Inhalt bei vom Prover gelieferten F_g, L_g, dann greift T175 Lemma 175.2 (abseits c* kann Prover E_g=0 und o=1 wählen); Kürzungsfreiheit entfernt F₃-Kürzung, nicht diese Unsoundness | BEWIESEN | 33–36 | — | n.a. |
| Remark 176.3 | Raumzeitprodukt über alle (g,t)(1−E²)(1−K²) ist Vollspur-Prüfung (r=2^{O(n³)} Faktoren); Owner §8 beschränkt auf Aussagen in S_u: 𝒜=∏_{j∈S_u}B_j, offener Teil = Beschreibung von S_u (T175 §7) | BEWIESEN | 37–39 | — | n.a. |
| Remark 176.4 | Intervallgesetz komponiert Gültigkeit, Zwischenwerte tragen 1 Bit; Zertifikat für 𝒜_{s,m}=1 braucht Zustand bei m (T175 Prop 175.3); multiplikatives Gesetz liefert gleiche Checkpoint-Struktur | BEWIESEN | 40–42 | — | n.a. |

- Verweise: T162 Thm 162.1, T171, T175 (Lemma 175.2, Prop 175.3). Korrekturen: keine.

## T177 — Temporale algebraische Abschluss- und Rang-Aussagen: Verifikation, Rang aus Adressen, Zertifikate als induktive Invarianten (theory/T177-temporal-closure-rank-inductive-invariants-2026-11-30.md)
Status Z. 45–50: Owner §1–§5 PROVED (Standardfakten monotoner Induktion + lexikographische Ordnung); Prop 177.1, Lemma 177.2 PROVED; Kor. 177.3 (geschärfte Form von OBL-Ω für zeitkompatible Ableitungen) OFFEN; rückwärts-zeitliche Ableitungen nicht untersucht; P≠NP nicht beansprucht. Nummerierungshinweis: Owner schlug "T176" vor ⇒ T177.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 (a) | Owner-Korrektur zu T175: Lemma 175.2 Zweig (i) eingeengt — Prüfer braucht keine WERTE von c*, sondern gerankten Satz adressfixierter Aussagen, die an c* WAHR sind (Werte oder Relationen, T162 Thm 162.4); Beweis und Zweig (ii) unverändert | Korrektur (T175) akzeptiert | 7–11 | — | n.a. |
| §0 (b) | Owner-Korrektur zu T175 Prop 175.4(a): kurze uniforme Beschreibung des kanonischen Zertifikats ist kein kompaktes Zertifikat im OBL-Ω-Sinn; Kosten in Mitgliedschaft/Rang (T_R); "trivially" für |u| zurückgenommen | Korrektur (T175) akzeptiert | 12–14 | — | n.a. |
| §1 | Abschlussoperator C_x monoton und extensiv auf Teilmengen von J_n; S_∞=⋃_tC_x^t(S_0) kleinster Fixpunkt; bei Soundness/Vollständigkeit von ⊢_EO: D_U(x)=1 ⇔ j_acc∈S_∞; Stufenrang ρ_x(j)=1+min_{P⊢φ_j}max_{p∈P}ρ_x(p) (Axiome bei 0); ρ_x(j)≤|J_n|≤2^{Kn³}, bitlen(ρ)=O(n³); ρ=B_nτ+σ lexikographisch; nicht-minimale Ränge genügen für Soundness (fundierte Induktion, T162 Thm 162.1) | BEWIESEN (Standardfakten) | 16–21 | — | kurz |
| Prop 177.1 | Zeitkompatible Ableitungen (Prämissen in früheren Zeitschichten oder gleicher Schicht mit kleinerem Gatterindex): gültiger Rang ρ_u(j)=B_nτ(j)+σ(j), aus Adresse allein in O(n³) berechenbar; T_ρ kein Hindernis, OBL-Ω reduziert sich auf (i) Mitgliedschaft j∈S_u in 2^{O(n)}, (ii) lokale EO-Ableitungen mit Zeugen v; nur Rückwärts-in-der-Zeit-Ableitungen brauchen expliziten Rang in u | BEWIESEN | 24–30 | — | kurz |
| Lemma 177.2 | Zeitkompatible S_u: Φ_t Konjunktion der Aussagen in Schicht t; (I1) Startkonfiguration erfüllt Φ₀∧S₀; (I2) jede Konfiguration C⊨Φ_{≤t} hat Nachfolger ⊨Φ_{t+1}; (I3) Φ_T ⇒ accept (j_acc∈S_u); umgekehrt ist jede Folge (Φ_t) lokaler adressfixierter Aussagen mit (I1)–(I3) und lokalen EO-Schritten zeitkompatibles Zertifikat | BEWIESEN | 33–39 | — | schwer |
| Kor. 177.3 | Geschärftes OBL-Ω (zeitkompatibel): für jedes akzeptierte x gibt es induktive Invariante (Φ_t) der universellen Berechnung aus lokalen adressfixierten Aussagen mit Mitgliedschaft aus (x,u,j) in 2^{O(n)} und lokalen Schritten mit Zeugen 2^{O(n)}; triviale Invariante Φ_t={c*_t} fixiert volle Konfiguration (Mitgliedschaft = Spur berechnen); OBL-Ω verlangt gröbere (nur was Akzeptanz braucht, T162 Thm 162.4) und succincte Invariante | OFFEN | 40–43 | — | n.a. |

- Verweise: T162 Thm 162.1/162.4, T163, T171, T175 §7, T176; Nachfolger T178. Korrekturen: zu T175 (Z. 7–14).

## T178 — Temporale Aktivierung und Rang-Normalisierung (theory/T178-temporal-activation-rank-normalisation-2026-11-30.md)
Status Z. 39–42: Owner §1–§6 PROVED; Remarks 178.1–178.3 PROVED; Restverpflichtung B_u mit T_B ≤ 2^{Cn} OFFEN; OBL-Ω OFFEN; P≠NP nicht beansprucht; nicht unabhängig geprüft. Nummer: Owner schlug "T177" vor.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 | B_u(j,t)=[j∈S_u][ρ_u(j)≤t]; A_u=B(t)−B(t−1); V=(1−B(j,t−1)(1−B(j,t)))[1−A+A·R_EO·∏_{p∈P}B(p,t−1)]; Randbedingungen B(j,0)=1⇒Axiom_x(j), B(j_acc,H)=1; Zertifikat ∃u∀(j,t)∃(P,v)V=1 | Definition (Owner) | 7–14 | — | n.a. |
| §1 V exakt | V über F₃ exakt (Monotonieverletzung ⇒ V=0), Werte in {0,1}; 16 Fälle erschöpfend (T178/activation.py) | BEWIESEN + VERIFIED-Skript | 17–20 | — | decide |
| §1 Soundness | Induktion über t (T162 Thm 162.1), unbedingt, deterministisch; Quantorenform bleibt Σ₃ (t fügt O(n³) Bits zum ∀-Block), braucht |P|·T_B ≤ 2^{O(n)} (EO: |P|=O(1)) | BEWIESEN | 21–22 | — | kurz |
| §1 Binärsuche | Nach bestandener Prüfung ist B monoton; Binärsuche findet ρ_u(j) mit O(n³) B-Auswertungen; 946 zufällige monotone Instanzen, "activation checks 962 bad 0" | BEWIESEN + VERIFIED-Skript | 23 | — | decide |
| Remark 178.1 | (S_u,ρ_u) ⇔ B_u polynomial äquivalent bei τ₁ (T_B ≤ T_S+T_ρ+O(n³); Gegenrichtung O(n³)·T_B); Normalisierung, keine Kompression | BEWIESEN | 27–29 | — | kurz |
| Remark 178.2 | Zeitkompatibel (T177 Prop 177.1): B_u(j,t)=S_u(j)[B_nτ(j)+σ(j)≤t]; OBL-Ω reduziert sich exakt auf Mitgliedschaft S_u (= grobe induktive Invariante, Kor. 177.3) | BEWIESEN | 30–33 | — | n.a. |
| Remark 178.3 | Ableitungszeit ≠ Maschinenzeit; Rückwärts-in-der-Zeit-Ableitungen erlaubt, dann trägt Rangteil Information jenseits S_u; von T177 NOT_EXAMINED | BEWIESEN (Scope-Aussage); Rückwärtsfall NOT_EXAMINED (später T179 Prop 179.1 für mengenwertige Fälle geschlossen) | 34–36 | — | n.a. |
| Restpunkt | B_u mit T_B ≤ 2^{Cn} (= kompaktes S_u im zeitkompatiblen Fall) | OFFEN | 41 | — | n.a. |

- Verweise: T162, T175 §7, T176 (geschlossen), T177; Nachfolger T179. Korrekturen: keine.

## T179 — Bidirektionale Invarianten und Boundary-Block-Checks (theory/T179-bidirectional-invariants-boundary-block-checks-2026-11-30.md)
Status Z. 53–57: Owner §1–§5 PROVED (2752/2752); Props 179.1–179.3 PROVED; OBL-Ω OFFEN (Slab-Form); P≠NP nicht beansprucht; nicht unabhängig geprüft.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 Owner | Rückwärtsrekursion Q_T=Acc, Q_t=U_t^{-1}(Q_{t+1}), D_U(x)=1⇔z₀∈Q₀; P_m⊆Q_m-Kopplung; δ-Rückpropagation q_t(z)=q_{t+1}(U(z)); q̂(1−q∘U)≡0; Blockcheck E_H(b)=∏p_ℓ(b)(1−q(H(b))), (p₁∧…∧p_s⊨q∘H)⇔∀bE_H(b)=0, Kosten 2^k·poly(n)(M+T_pred); nur hinreichend für OBL-Ω | Definition/Owner | 7–16 | — | n.a. |
| §1 | Alle Formeln korrekt; T179/block_check.py (E_H vs. Semantik k≤5, δ-Rückpropagation d≤4, P/Q-Kopplung): "block/bidirectional checks 2752 bad 0"; Blockcheck braucht c* nicht, fällt nicht unter Lemma 175.2 | BEWIESEN + VERIFIED-Skript | 20–25 | — | decide |
| Prop 179.1 | Bidirektional = eine Vorwärts-Invariante mit Naht (I_t=P_t für t≤m, Q̂_t für t>m erfüllt (I1)–(I3) von T177); umgekehrt jede Vorwärtsinvariante (m=T); Konstruktionsreihenfolge geht nicht in Verifikation ein; schließt mengenwertigen Rückwärtsfall von T178 Remark 178.3; Rückwärtsableitungen einzelner Werte weiter NOT_EXAMINED | BEWIESEN | 27–36 | — | kurz |
| Prop 179.2 | Randfaktor 2^k kann in ∀-Block (Padding N=2^n, T163 §0(b)): Zeile "Rand O(n²) ⇒ 2^{O(n²)}" verbessert sich zu 2^{O(n)} wenn |∂H|≤2^{O(n)} und M+T_pred≤2^{O(n)}; bindend sind interne Kosten und Randbitlänge | BEWIESEN | 38–44 | — | kurz |
| Prop 179.3 | Zeit-Slabs [t,t+τ₁): Slab-Check passt τ₁ wenn s(n)≤2^{O(n)}; passt zu T163 Kor. 163.3(ii) (Tally-Form DTIME(2^{n²})⊆DSPACE(2^{O(n)})); Rest = Prädikatfolge (I_{kτ₁}) grob; offene Frage: schrumpfen EO-Regeln den semantischen Inhalt der Cut-Prädikate genug | BEWIESEN; Sätze "no new restriction appears" (nur für platzeffizienten Diagonalisierer) und "{z*_t} costs t steps" ZURÜCKGENOMMEN (Z. 88–90, T180 §2); Existenzfrage OFFEN | 46–51, 88–90 | — | n.a. |
| Add. Δ_b | Selektoren Δ_b(z)=∏(1−(z_i−b_i)²) vollständig, orthogonal, idempotent; auf nicht-Boolesch z alle 0; T179/partition.py "partition checks 12207 bad 0" | BEWIESEN + VERIFIED-Skript | 66–69 | — | decide |
| Add. Soundness §5 | Induktion über ρ_u; b* durch ∀b abgedeckt; Verifier lernt b* nie | BEWIESEN | 70–73 | — | kurz |
| Add. §7 | ∂H_j muss Funktion von (x,u,j) und vor b fixiert sein | BEWIESEN notwendig | 74–77 | — | n.a. |
| Remark 179.4 | Fallunterscheidung ∀b gibt keine zusätzliche Verifikationsmacht (= Blockentailment pro Fall); Existenzfrage unverändert; Einbettung in EO-Syntax noch zu prüfen | BEWIESEN | 78–83 | — | n.a. |

- Schranken: Boundary 2^{O(n)} bei |∂H|≤2^{O(n)} und M+T_pred≤2^{O(n)}; Slab: s(n)≤2^{O(n)}.
- Korrekturen/Rücknahmen: Prop 179.3 zweimal (Z. 88–90). Verweise: T163 §0(b)/Kor. 163.3(ii), T165, T175/T177/T178, T180.

## T180 — Exakte semantische Cut-Reduktion: Projektionssicherheit und Hypergraph-Transversale (theory/T180-exact-semantic-cut-reduction-2026-11-30.md)
Status Z. 46–51: Owner §1–§7 PROVED (52488/52488); Korrekturen (a),(b) zu T179 akzeptiert; Remarks 180.1–180.3 PROVED; kompakte Cut-Prädikate für D_U OFFEN; OBL-Ω OFFEN; P≠NP nicht beansprucht.

| ID | Aussage | Status lt. Bericht | Zeile | Lean | Lean-Kandidat |
|---|---|---|---|---|---|
| §0 | P̂_t(a)=∃bP_t(a,b)=1−∏_b(1−P_t(a,b)); sicher ⇔ π_S(P_t)∩π_S(B_t)=∅, B_t={z:P_{t+1}(U_t(z))=0}; Hypergraph H_t, Kanten D(p,b)={i:p_i≠b_i}; sicher ⇔ S Transversale; minimale Cut-Breite k*_t=τ(H_t); F₃-Form J_s, Identität P_t(p)[1−P_{t+1}(U_t(b))]J_s≡0; Beispiel P={00},B={11} | Definition/Owner | 7–15 | — | n.a. |
| §1 | Projektion korrekt; Sicherheitskriterium und Transversalencharakterisierung; T180/projection.py: 3^8 Paare × 8 Koordinatenmengen = 52488 Prüfungen, 0 Abweichungen; Beispiel korrekt, widerspricht nicht T175 Remark 175.5 | BEWIESEN + VERIFIED-Skript | 17–24 | — | decide |
| Korrektur (a) | Raumschranke T163 Kor. 163.3(ii) gilt für die Sprache, nicht für die konkrete Maschine; "no new restriction" gilt nur für platzeffizient gewählten D_U | akzeptiert (Korrektur zu T179) | 27 | — | n.a. |
| Korrektur (b) | "costs t steps" zurückgenommen: obere Schranke, keine untere | akzeptiert (Rücknahme in T179 Prop 179.3) | 28 | — | n.a. |
| Remark 180.1 | Verifier muss feines P_t nicht auswerten; prüft Induktivität des groben P̂ direkt (T177 Lemma 177.2); Sicherheit = Konstruktionswerkzeug (dritte Uhr); kompakte Auswertung von P̂ folgt nicht aus Sicherheit | BEWIESEN | 31–35 | — | n.a. |
| Remark 180.2 | Koordinatenprojektionen der exakten Invariante = LFC-Support S aus T174; minimales S_t = Minimaltransversale von H_t, k*_t exakte untere Schranke für Koordinatenzertifikate (gegeben P̂_{t+1}); OBL-Ω-Frage: ist (t,i∈S_t)↦z*_t(i) in 2^{O(n)} entscheidbar | BEWIESEN; Frage OFFEN | 36–40 | — | n.a. |
| Remark 180.3 | Schichten wechselwirken (B_t hängt von P̂_{t+1}); Konstruktion rückwärts von Akzeptanz; Breiten nicht unabhängig; relationale Vergröberungen nicht abgedeckt | BEWIESEN | 41–45 | — | n.a. |
| Add. §5 Owner | Invariante I_t=∃wA_t; Zertifikat ∃(u,w₀)∀(t,z,w)∃w' R; Schrittselektor V_t=1−A_t+A_tA_{t+1}(U_t(z),w'); T180/witnessed.py: "systems 524288 valid certificates 52272 false accepts 0" | BEWIESEN + VERIFIED-Skript (Σ₃, Soundness per Induktion) | 56–66 | — | decide |
| Remark 180.4 | Nur A_t muss billig sein; Nachfolgerzeuge w' lokal (T155 C1); deterministisch = leerer Zeuge | BEWIESEN | 67–70 | — | n.a. |
| Remark 180.5 | Grenze: Zeugen für eliminierte b sparen ∃b, nicht das feine Prädikat; Checkpoint-Zertifikat (T155 B3, A_t=[z=U^{t−t₀}(u[t₀])], Kosten Δ, |u|=Ts/Δ) ist Instanz, keine Verbesserung | BEWIESEN | 71–75 | — | n.a. |
| Rest | Existenz kompakter (witnessed) Cut-Prädikate für D_U; |z|≤2^{O(n)} nur bei platzeffizientem D_U; Einbettung in adressfixiertes EO-System offen | OFFEN | 50, 76–77 | — | n.a. |

- Schranken: Transversalzahl τ(H_t) = k*_t; Checkpoint |u|=Ts/Δ. Verweise: T155 B3/C1, T165, T174, T175 Remark 175.5, T177, T179; Nachfolger T181 (außerhalb Block).

---
# Globale Liste: WIDERLEGT / zurückgenommen im Block T136–T180
(Zeilenangaben und Wortlaut siehe jeweiligen Abschnitt oben; Status wie im Bericht, keine Hochstufung.)
- T137 A (zurückgenommen); T138 (k) und (o).
- T147 START-Defekt.
- T150 Lemma-W-Wortlaut und PC-Grad-Eintrag.
- T153 Thm 5, 5b, 5c.
- T154 multiplikative Tabellenschranke und Beweis von Thm 8.
- T155 B2, D1 und Tabellenzeilen.
- T157 P157-Q (durch T158 widerlegt) und Lemma 157.8.
- T158 "relativizes"-Behauptung (durch T159 zurückgenommen).
- T160 Props 160.5/160.6/160.9 und D-018-Prämisse (durch T161 zurückgenommen); T161 Kor. 161.4 Klammerzusatz.
- T163 §4 und Kor. 163.3(iv).
- T169/T170 OBL-167/168/P159-TT-Widerlegungen mit den Grenzen aus T171; T171 "non-constructive"-Wortlaut.
- T175 Prop 175.4(b) Z(x)-Vorzeichen (T183 §0); T175 Prop 175.4(a) "trivially" (T177 §0b); T175 Lemma 175.2 Zweig (i) eingeengt (T177 §0a).
- T179 Prop 179.3: "no new restriction appears" (nur platzeffizienter D_U) und "{z*_t} costs t steps" (T180 §2).

# DO-NOT-RE-ATTACK-Hinweise
Keine ausdrücklich so bezeichneten DO-NOT-RE-ATTACK-Vermerke in den Berichten T136–T180 gefunden (nur obige Rücknahmen als Negativbefunde; falls einzelne Berichte sinngemäße Sperrvermerke tragen, sind sie in den jeweiligen Abschnitten genannt). Unklar bleibt, ob T136–T174-Berichte in Fußzeilen solche Vermerke führen; eine gezielte rg-Prüfung unten.
