# BLOCK T181–T225 — Konsolidierung (reine Bestandsaufnahme, keine neue Mathematik)

Quelle: `/root/fruits/research/PNP-001/theory/T<N>-*.md` (alle 45 Berichte T181..T225, je ein Bericht; `/root/contracts/T<N>-*.md` existiert für diesen Bereich nicht).
Lean-Bestand geprüft: `/root/fruits/research/PNP-001/formal/**` (12 Dateien). Zeilennummern = Zeilen im jeweiligen Bericht (T183: nur Schlüsselstellen, siehe dort).
Statuswörter: BEWIESEN = Bericht sagt PROVED (Beweis im Bericht, nicht unabhängig geprüft, außer wo "Codex CONFIRMED" vermerkt); VERIFIED-Skript = nur Skript/Zähllauf; BEDINGT = unter benannter Annahme (meist P = NP oder Hierarchiesatz); WIDERLEGT = Gegenbeispiel/Rücknahme im Bericht; OFFEN; EXTERN = Literatur "NOT REVIEWED"; CLAIMED = Eigentümer-Behauptung, "NOT REPRODUCED"; unklar.
Lean-Kandidat: decide (endliche Instanz per `decide`/`native_decide`), kurz (allg. Beweis kurz), schwer (Hierarchie/Komplexitätsklassen/Literatur nötig), n.a. (offen/definitorisch/Meta).
Alle Berichte: "P != NP wird NICHT behauptet".

---

## T181 — Relational (affine) cut reduction: AND-Gate-Lemma (`T181-relational-affine-cut-reduction-2026-11-30.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 Owner-Identitäten | Über F_2: Safety ⇔ ker A ∩ (P_t − B_t) = ∅; Koeffiziententest Grad ≤ 2 mit 1+s+C(s,2) Auswertungen statt 2^s; B_q bilinear, basisunabhängig; Basiskriterium q(p+Σv_i)=q(p)+Σ[q(p+v_i)+q(p)]+Σ_{i<j}B_q(v_i,v_j) | BEWIESEN (+Skript 128×16×8 = 16384 Checks, 0 Abweichungen) | 16–23 | — | kurz |
| Lemma 181.1 | AND-Gate: αβ affin auf p+V ⇔ L_1=0 oder L_2=0 oder L_1=L_2 | BEWIESEN (+Skript 1360 Checks, s ≤ 4) | 27–32 | — | kurz |
| Prop 181.2 | Affine Invarianten passieren AND nur durch forcing (L=0), tying (L_1=L_2), cancellation (Σ_g a_g L_{1,g}L_{2,g}≡0 auf V); XOR/NOT unverändert | BEWIESEN | 35–43 | — | kurz |
| Rem 181.3 | Mit O(s²)-Test: Zertifikat ∃u ∀t R, Σ2-Form (keine ∀λ/∃v) | BEWIESEN | 45–49 | — | n.a. |
| Rem 181.4 | b_t = A_t z*_t: RHS = lineare Skizzen der Spur; OBL-Ω verlangt t↦(A_t,b_t) in 2^{O(n)} | BEWIESEN | 51–53 | — | n.a. |
| §6 Addendum | Einzel-AND U(z)=Mz+d+v·a(z)b(z): Urbild-Bedingung Lz+h+η·ab=0; η≠0 ⇒ ab|_X affin ⇔ a, b oder a+b konstant; 6 Regeln; U⁻¹(I⁺)=∪_k X_k; Skript 8192×51 = 417792 Inklusionschecks, 0 Abw. | BEWIESEN (+Skript) | 63–75 | — | decide (endliche Instanz F_2^3) |
| Rem 181.5 | Kettennormalisierung auf Wahlwort κ∈{0..6}^T; κ(t)≠0 = forcing/tying-Fakt am relevanten Gate (affine Form von S aus T174/T180) | BEWIESEN | 76–84 | — | kurz |
| Rem 181.6 | Rückwärts-Rekursion (A_t,c_t) kostet ~T−t Gauß-Schritte; OBL-Ω braucht succinct κ + 2^{O(n)}-Auswertung | BEWIESEN (Feststellung); Existenz für D_U unbekannt | 85–90 | — | n.a. |
| Existenz kompakter affiner Invarianten für D_U / OBL-Ω | OFFEN; nicht-affine Invarianten NOT_EXAMINED | OFFEN | 58–59, 92 | — | n.a. |

- Schranken: Grad-2-Behauptung nur für Gate-Tiefe-1-Schichten (T = Schaltkreistiefe 2^{O(n³)}, Z. 24); T_R = O(s²·T_Q) = 2^{O(n)} nur bei d_t ≤ 2^{O(n)} (Z. 25).
- Gegenbeispiele: keine. Rücknahmen: keine.
- Vorgänger: T162, T163 §4, T177 Lemma 177.2, T179 Prop 179.2, T180. Nachfolger: T182, T183.

## T182 — Invarianten parametrisieren den Zertifikatsraum Z(x) (`T182-invariants-parametrise-acceptance-certificate-2026-11-30.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Thm 182.1 | Für induktive χ_t (χ_0(x)=1, χ_t(z)=1⇒χ_{t+1}(U_t z)=1, χ_T⇒o): 1−o = Σ_g (h_g−c_g)λ^χ_g mit λ^χ_g=(1−o)Π_t D_gχ_{t+1}; also λ^χ∈Z(x) | BEWIESEN (+Skript 300 Schaltkreise, 166144 Checks, 0 bad) | 11–33 | — | schwer |
| 182.2 | Extreme von Z(x): Spur-Invariante → LFC-Zertifikat (T174); χ_t=[z∈Q_t] → Teilkontraktion (T175), Differenz ∈ Syz | BEWIESEN | 36–40 | — | n.a. |
| 182.3 | Verifikation reduziert sich auf lokale Checks (χ_0(x)=1, Induktivität, χ_T⇒o) = globale Bedingung Φ aus T175 L175.2 | BEWIESEN | 41–46 | — | n.a. |
| 182.4 | OBL-Ω in invariantenerzeugten Zertifikaten: λ^χ∈Z(x) mit χ in 2^{O(n)} auswertbar | BEWIESEN (Umformulierung) | 47–50 | — | n.a. |
| Umkehrung | Ist jedes λ∈Z(x) invariantenerzeugt? | OFFEN (NOT_EXAMINED) | 49, 53 | — | n.a. |

- Korrektur (T183 §0, Z. 58–59): Z(x) = +L + Syz, nicht −L + Syz (Vorzeichen aus T175 Prop 175.4(b) / 182.2); Thm 182.1 unberührt.
- Vorgänger: T175, T177, T180, T181. Nachfolger: T183.

## T183 — Globales Akzeptanzzertifikat; Residualsatz und exakter Fehlerpunkt (`T183-global-acceptance-certificate-construction-2026-11-30.md`, 885 Zeilen)

HINWEIS: Bericht enthält 43 Abschnitte und ca. 75 nummerierte Lemmata/Sätze (183.3–183.75). Hier nur Schlüsselaussagen mit Zeilenangabe; die übrigen Lemmata (u. a. 183.9, 183.11–183.12, 183.15, 183.17, 183.20–183.28, 183.30–183.34, 183.41–183.47, 183.50–183.59, 183.61–183.63, 183.66, 183.69–183.73) tragen im Bericht "PROVED" (überwiegend "unter P = NP" oder "nach Hierarchiesatz") und sind NICHT einzeln erfasst: Status unklar für die Einzelzählung.

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §0 Vorzeichen | Kanonischer Punkt λ^(0)=+L; Z(x)=L+Syz (T175/T182 hatten −L) | BEWIESEN (Korrektur) | 7–11 | — | kurz |
| §1 Task A | Expliziter Vertreter λ*, vollständige Syzygien, allg. Lösung | BEWIESEN (+Skript, 33 Instanzen) | 13–27 | — | schwer |
| Thm 183.3 | Residualsatz: für jedes x und λ∈λ*+Syz(r): 1−o−Σ r_gλ_g = (1−D(x))·δ_{c*} (Audit: Inhalt nur "Residuum 0 außerhalb c*") | BEWIESEN (elementar; Skript 33 Instanzen) | 28–36 | — | kurz |
| Cor 183.4 | "Syzygienkompression ist für Verifikation machtlos" | WIDERLEGT (zurückgenommen; nur Wahrheitswert vertreterunabhängig, nicht Kosten) | 38–44, 107–110 | — | n.a. |
| Cor 183.5 | Verifier braucht c*-Zugriff oder propagierende Klasse; als Beschreibung bekannter Routen, keine Ausschlussaussage | BEWIESEN (nur Reformulierung; abgeschwächt) | 45–52, 111 | — | n.a. |
| Cor 183.6(a) | OBL-Ω ⇒ P≠NP relativierend; Beweis der Existenz muss nicht-relativierend sein (rel. TQBF falsch) | BEDINGT (auf T163 Cor 163.3(v)) | 53–56, 90 | — | schwer |
| Cor 183.6(b) | Nicht-Algebrisierung | BEDINGT (heuristische Barriere, Prämissen nicht geprüft) | 56–57, 90, 112 | — | n.a. |
| Lemma 183.7 | Jedes λ∈Z(x) ist auf jedem sensitiven Gate g ≢ 0; |supp λ| ≥ s(x) | BEWIESEN | 136–138 | — | kurz |
| Lemma 183.8 | DP-Bedingung (Baumzerlegung w=O(n), N_B≤2^{O(n)}) für D_U unerfüllbar | BEDINGT (D_U ∉ DTIME(2^{O(n)})) | 157–159 | — | schwer |
| Lemma 183.10 | τ(H_x) ≥ 2^{Ω(n²)} für unendlich viele n (Paritätsmaschine, 2^{n²}/poly sensitive Drähte); explizit gelistete Träger für D_U WIDERLEGT | BEDINGT (Standard-Tableau-Kodierung) | 183–193 | — | schwer |
| Lemma 183.13 | Cut-lokale Potentiale erzwingen ⊕-Kompression: g↦p_g hat Schaltkreise 2^{O(n)} auf Länge Θ(n²) | BEDINGT (Konsequenz bedingt) | 227–231 | — | schwer |
| Rem 183.14 | Relativierte Barriere für echte Paritätsinstanzen (Håstad: 2^{2^{Ω(n²)}}) | BEWIESEN (aus Standardresultaten) | 248–256 | — | schwer |
| §14 K1 | Typisierte paarlokale uniforme Regel (G=6): endlich widerlegt | WIDERLEGT (endlich) | 260–276 | — | decide |
| Lemma 183.16 | Separator-/DP-Konstruktion kann D_U nicht abdecken | BEDINGT (D_U ∉ DTIME(2^{O(n)})) | 315–317 | — | schwer |
| Prop 183.18 | Jedes H mit H ⇒ D_U ∈ Σ_kTIME(2^{O(n)}) (k fest): (P=NP ⇒ ⊥); unter P=NP ist jede Kompressionsaussage äquivalent zu ⊥ | BEWIESEN | 328–331 | — | schwer |
| Lemma 183.19 | P=NP ⇒ ∃L∈E mit Schaltkreiskomplexität > 2^N/(2N) bei jeder Länge N (Kannan-Typ) | BEDINGT (P=NP) | 332–333 | — | schwer |
| Thm 183.29 | P=NP: log T_k ≤ a'^k(log t + log c), a'=a+1; bei k(n)=o(log n) gilt T_det ≤ 2^{n^{1+o(1)}} (Eigentümer-Herleitung bestätigt) | BEDINGT (P=NP) | 442–447 | — | schwer |
| Prop 183.35/36 | Freie Wahl von D senkt Ziel nicht; "zwei Hälften": D_U∈Σ_3E schwer vs. D∉E schwer; Korpusgesetze liefern keine uniforme Zeit-Untergrenze | BEWIESEN | 504–512 | — | schwer |
| Lemma 183.37–39 | 37: lex. erste harte Tabelle H_m (klassisch); 38: Tableau-Inkompressibilität (P=NP); 39: P=NP kann Verifikationsstruktur nicht bauen | 37, 39 BEWIESEN; 38 BEDINGT | 522–525 | — | schwer |
| Lemma 183.40 | Existenzinvarianz: Zeugenmenge {w:R(x,w)} ist von P=NP unabhängig (Filter) | BEWIESEN | 530–537 | — | kurz |
| Lemma 183.45 | (W) bei Index k ⇔ Σ3-Zertifikat der Länge B^a mit Prüfzeit B (Alternations-Speedup T^{1/a}); Trivialzertifikat B^a > B | BEWIESEN | 589–593 | — | n.a. |
| Lemma 183.48 | Σ2-TIME(n) ⊆ DTISP(n^a,n^σ) mit a+σ<2 unbedingt ausgeschlossen | BEWIESEN | 614–617 | — | schwer |
| Lemma 183.49 | P=NP: Σ_k-TIME(B) ⊆ DTIME(B^{a_k}), a_k=Θ(a^k); kritisches ε≈1/14 für a=2 (nicht 1/8) | BEDINGT (P=NP) | 630–634 | — | schwer |
| Lemma 183.64/65 | Invariantenzertifikat (I(z_0)=1, I(z)(1−I(Fz))=0, I·A=0); unter P=NP hat M_k's eigener Diagonallauf keine induktive Invariante der Größe ≤ B | 64 BEWIESEN; 65 BEDINGT (P=NP) | 789–804 | — | schwer |
| Lemma 183.67/68 | Entscheidung konstant vs. Zertifikat (P=NP); Reflexionskette schließt nie (Löb-/Gödel-II-Analogon) | BEDINGT (P=NP) | 819–825 | — | schwer |
| §43 Korrektur | "Vollständigkeit auf der Diagonale aus P=NP herleiten" ≡ ⊥ aus P=NP herleiten (Reformulierung des Ziels); Formulierung "cannot come from" in §41 zurückgenommen | WIDERLEGT (Formulierung zurückgenommen) | 859–864 | — | n.a. |
| Lemma 183.74/75 | Konstante-Exponent-Reflexionskette (P=NP); Δ3-E ⊄ SIZE(2^n/(2n)), also E ⊄ SIZE(...) unter P=NP | BEDINGT (P=NP) | 865–875 | — | schwer |
| Endstatus | Soundness BEWIESEN; Vollständigkeit ohne Schranke BEWIESEN; Ressourcenschranke / OBL-Ω | OFFEN | 86–96 | — | n.a. |

- Schranken: |supp λ| ≥ s(x) ≥ 2^{n²}/poly(n) (Paritätsfamilie, unendlich oft); Σ_k-Elimination T_k = t^{a'^k}; Williams 2025 nur DSPACE(2^{nh/4+O(log n)}) (Z. 455).
- Gegenbeispiele/Widerlegungen: K1 (G=6) endlich widerlegt (Z. 276); explizit gelistete Träger für D_U (Z. 188).
- Rücknahmen: Vorzeichen T175/T182 (Z. 10); Cor 183.4 (Z. 107); §16 "equivalently" → "implies" (Z. 310); §41/Rem 6AD.66-Formulierung (Z. 864).
- Review: Claude-Subagent (gleiche Modellfamilie, nicht unabhängig) Z. 97–104.
- Vorgänger: T175, T177, T180–T182. Nachfolger: T184 ff. (T183.40-Filter und 183.65 werden in T186, T205, T207, T219–T225 zitiert).

## T184 — Mal'tsev-Abschluss von 3-Färbungen (`T184-maltsev-closure-colourings-2026-11-30.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| M0 | Symmetrie x↦−x: E[d_e]=0, p_A(−s)=p_A(s) | BEWIESEN | 18 | — | kurz |
| M1 | M=X−Y+Z auf C: Pr(I_e=1)=1/4, E viol(M)=|E|/4 für jedes 3-färbbare G | BEWIESEN (Skript, FFT, exakt) | 20–24 | — | kurz |
| M2 | Cov(I_e,I_f)=3ρ_ef²/16, corr=ρ_ef² | BEWIESEN | 26–28 | — | kurz |
| M3 | Pr(∧_A I_e)=4^{−|A|}Σ_{B_1,B_2⊆A}ρ_{B_1}ρ_{B_2}ρ_{B_1ΔB_2} | BEWIESEN | 30–32 | — | schwer |
| M4 | Q(C)=Pr(M∈C)=E_add(C)/|C|³ | BEWIESEN | 34 | — | kurz |
| M5 | G zshgd, ≥1 Kante, 3-färbbar: Q(C)≤3/4, Gleichheit ⇔ eindeutig 3-färbbar (|C|=6) | BEWIESEN (Skopus durch T189 §1 präzisiert) | 36–40 | — | schwer |
| M6 | Q faktorisiert über Komponenten; Q≤(3/4)^{#Komp. mit Kanten} | BEWIESEN (T189: Q undefiniert ohne Färbung) | 42 | — | kurz |
| M7 | P_1=3·[E=∅]; P_2=3(2^k−2[E=∅])·[G bipartit] | BEWIESEN | 44–47 | — | kurz |
| Läufe | alle beschrifteten einfachen Graphen n≤6: 33.867, davon 28.586 3-färbbar, 7.526 mit nichtleerem 3-Kern; 17 Familien; M1–M7 0 Abweichungen | VERIFIED-Skript | 53–55 | — | decide (n≤4 Kreuzcheck) |
| Q-Tabelle | C5 27/100; K_{3,3} 321/1372; Petersen 123/1600; zwei-K4−e 27/64; K_{2,2,2}, K_{3,3,3}, Dreiecksstreifen 3/4; K4, Grötzsch, W5, C4[K2]: keine Färbung | VERIFIED-Skript | 57–64 | — | decide |
| Zwei→drei | Über F_2 affin: Q=1; über F_3 fester Defekt 1/4/Kante; Switch-Würfel hat Energieverhältnis (3/4)^k | BEWIESEN | 66–80 | — | n.a. |
| Unter P=NP | Alle Operationen poly(expliziter Größe) ≈ n·2^{n²} ⇒ 2^{O(n²)}, nicht 2^{o(n²)}; Übertragung auf succinct D_U ungestützt | BEDINGT / OFFEN (Transfer) | 82–97 | — | n.a. |

- Schranken: Q(G)≤(3/4)^m (m = #Komponenten mit Kanten), Gleichheit ⇔ jede Kantenkomponente eindeutig 3-färbbar (T189 §1, Z. 25–30 dort).
- Korrekturen (T189 §1): "Farbseite sitzt exakt bei Q=3/4" gilt nur für zusammenhängende Ausgabeinstanz; allgemein (3/4)^m. Tabelle T189: K3+K1 hat Q=3/4 mit 18 Färbungen; K3+K2, K3+K3, P3: 9/16.
- Vorgänger: T138 (Bernoulli/Blow-up). Nachfolger: T185, T186, T189.

## T185 — Hierarchische Farbfamilien F_3×F_2, TERMINIERT (`T185-hierarchical-colour-families-terminated-2026-11-30.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| H0 | Kernzerlegung 5N=2N+3N; Basiswechsel det −2: invertierbar über Q und F_3, Index 2 über Z, singulär über F_2 | BEWIESEN | 9–16 | — | decide |
| H1 | Z_{3×2}(G)=2^N·Z_3(G); Z_{3×2}/6^N=Z_3/3^N (Skript alle 1099 Graphen n≤5, 0 Abw.) | BEWIESEN (+Skript) | 18–23 | — | kurz |
| H2 | A_6=A_3⊗J_2; Ränge Q:3, F_2:2, F_3:3; Spektrum {4,−2,−2,0,0,0}; ker A_6 = Differenzkanal | BEWIESEN | 25–35 | — | decide |
| H3 | Rang M_6=Rang M_3 an jedem k-Kanten-Schnitt (Schatten unbeschränkt); 5717 Schnitte k=3,4,5, 0 Projektionsabw.; Zwei-Kanten-Schnitt-Schranke 6−2−2=2 erweitert sich nicht (k=3: 6−2·3=0) | BEWIESEN (+Skript); Skopus durch T189 §6.6 präzisiert | 37–47 | — | decide (kleine Schnitte) |
| H4 | Gekoppelte Schatten b_u+b_v=[d_uv=+1] nicht projektionserhaltend: 636/1099 Graphen verlieren Färbungen, 168 färbbare werden UNSAT | WIDERLEGT (Gegenbeispiel zu "automatisch projektionserhaltend"); VERIFIED-Skript | 49–55 | — | decide |
| Entscheid | Keine Rechenersparnis (Faktor 2^N redundant, Ränge unverändert); TERMINATE | BEWIESEN (Bewertung) | 57–66 | — | n.a. |
| (q) Algebra | R∘R≡TRUE; x^{2^T}=x² auf F_3; A_3^T=(−1)^T I+((2^T−(−1)^T)/3)J; A_6^T=A_3^T⊗2^{T−1}J_2; 4 S_3-invariante 2-Terminal-Relationen {0,I,J−I,J} | BEWIESEN | 79–87 | — | kurz |
| (q).1 | Anzahl S_3-Orbits (3^k+3)/6 (1,2,5 für k=1,2,3), also 2^{(3^k+3)/6} invariante Relationen | BEWIESEN; Deutung korrigiert (T189) | 89 | — | kurz |
| (q).2 | Hierarchie-Schranke D_U ∈ TIME(K·3^{O(b)}) ⇒ Widerspruch; K=2^{O(n)}, b=O(n) unmöglich | BEWIESEN nach Korrektur T189 (nur "unendlich oft", nur explizite Tabellen, Konstruktionszeit der K Relationen mitzählen) | 90–93 | — | schwer |
| Fast-Forwarding | R_s∘R_t=R_{s+t}: keine kleine geschlossene Menge für D_U (unbedingt via (q).2) | BEDINGT/OFFEN (restliche Route = OBL-Ω) | 92–93 | — | n.a. |

- Schranken: Orbitzahl (3^k+3)/6 (k≥1). "ω ≤ 9/4" (Repo-Behauptung) NOT REVIEWED, nicht benutzt; publiziert ≈ 2.371 (Z. 77).
- Korrekturen/Rücknahmen (T189 §1, §6): (q).1 ist keine Darstellungsgröße (implizit z. B. O(k)); (q).2 nur unendlich oft, nur explizit, nur mit Konstruktionszeit; H3-Skopus (Schatten-Einschränkung nur Schatten betreffend, erfüllbar).
- Vorgänger: T138 (p.8, p.13), T184. Nachfolger: T186, T187, T188, T189.

## T186 — Akzeptanzerhaltende Basistransformation, Lemma K (`T186-acceptance-observable-algebra-2026-11-30.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 LUV | T=[[1,1,1],[1,−1,0],[1,1,−2]], det 6, nur über Q invertierbar (Rang 2 über F_2, F_3); TAT⁻¹=diag(2,−1,−1); Koppelung wird auf Vertex-Tensoren verschoben (Holant-Situation) | BEWIESEN (sympy exakt) | 9–14 | — | decide |
| §1 F_3 | Über F_3: J²=0, A^t=(−1)^t(I−tJ) (t≤12); Booleschkeit: A^{⊙t}=J (t≥2); (A³)_{01}=3 Walks aber A³≡−I (mod 3) meldet 0: "modulare Auslöschung ≠ Erfüllbarkeit", als Entscheidungsmechanismus REJECTED | BEWIESEN (+Skript) | 15–17 | — | decide |
| §1 S_3 vs Z_6 | AGL(1,3)≅S_3 (36 Paare geprüft), nichtabelsch; Schatten = 1-Kozykel; 3 Bit/Merge aus T138 (p.13) ist genau dieser Kozykel, keine Ersparnis | BEWIESEN | 18–23 | — | decide |
| §2 Zähler | F(z)=z+1 mod 3^b, h=[z=0]: d_h=3^b über Q,F_2,F_3 (b≤4); nilpotent/unipotent, modularer Zähler = kompakte nichtlineare Darstellung | BEWIESEN (+Skript) | 25–29 | — | decide |
| Lemma K | Lineare Komplexität L(x) von a_t=h(F_U^t z_0): D_U in Zeit O(L·poly(n)+L²+M(L)log T) (Berlekamp–Massey+Fiduccia); wegen D_U∉DTIME(2^{o(n²)}) gilt L ≥ 2^{Ω(n²)} unendlich oft; weltunabhängig | BEWIESEN nach Korrektur (T189 §6.1: "für jedes zeitkonstruierbare ℓ=2^{o(n²)} unendlich viele x mit L(x)>ℓ") | 31–43 | — | schwer |
| Generalisierung | Jede Darstellungsklasse mit expliziter Größe s, Konstruktionszeit C, Komposition/Auswertung poly(s)·log T: s+C ≥ 2^{Ω(n²)} unendlich oft | BEWIESEN; Reichweite auf unbedingt explizit konstruierbare Darstellungen begrenzt (T189 §1(ii)) | 47 | — | schwer |
| §4 | Unter P=NP: nur Darstellung R, Größe s=2^{o(n²)}, weltunabhängig existent, effizient nur unter P=NP konstruierbar; Bedingungen (i)–(iii) = OBL-Ω | OFFEN | 49–60 | — | n.a. |
| Add. (r) | A=J_3−I_3 Eigenwerte (2,−1,−1), det 2; rank A^{⊗m}=3^m; Σ_t|V_t|=Σ_v(e_v−s_v); Jump = Fast-forwarding ⇒ D_U∈DTIME(2^{o(n²)}) unbedingt unmöglich | BEWIESEN (elementar) | 82–94 | — | decide (A, kleine m) |
| §5 Literatur | Valiant 2008, Cai–Guo–Williams, Lovász, Benkart–Halverson, Goodall, Brunton, Anantharaman–Sule | EXTERN | 63–72 | — | n.a. |

- Schranken: s+C+(Komposition) ≥ 2^{Ω(n²)} unendlich oft für explizit konstruierbare Darstellungen; L(x)>ℓ für alle ℓ=2^{o(n²)} zeitkonstruierbar (unendlich oft).
- Korrekturen: Lemma K-Formulierung "L ≥ 2^{Ω(n²)}" ersetzt (T189 §1 (i), §6.1: Berlekamp–Massey braucht bekannte Schranke m ≥ L); "includes nonlinear types" eingeschränkt (T189 §1 (ii)).
- Vorgänger: T185 (q), T138. Nachfolger: T187, T189, T196 §2.1, T204/T205 (r_Q).

## T187 — Eskalierende Graphen, Entscheidungsstabilisierung (`T187-escalating-graph-decision-stabilisation-2026-11-30.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 EGC-001 | Simulation: jedes Ereignis berührt O(1) Records → RAM-Simulation in O(W) Wortoperationen, O(S_graph) Raum; explizit uniform+deterministisch ⇒ D_U∈DTIME(2^{o(n²)}) unmöglich | BEWIESEN (elementar; EGC-001 selbst CLAIMED, hier nachgeprüft) | 12–23 | — | schwer |
| §2 (B) | Substitution bei gleichen Randrelationen R_X=R_Y ist Kongruenz | BEWIESEN (+Skript exakt) | 25–28 | — | kurz |
| §2 (S) | Erfüllbarkeitserhaltende Substitution keine Kongruenz; Gegenbeispiel Diamant K4−e (Relation I) vs. zwei isolierte Terminals (Relation J): mit Kontextkante a–b UNSAT vs. SAT | WIDERLEGT (Kongruenz-Behauptung durch Gegenbeispiel) ; VERIFIED-Skript | 29–32 | — | decide |
| §3 (C0)–(C3) | Endliches Stabilisierungszertifikat: z_τ=F^τ(z_0), Inv(z_τ), ∀z Inv→Inv(Fz), ∀z Inv→(clock≥T_2→h=d); ohne (C0) zirkulär | BEWIESEN | 40–49 | — | n.a. |
| Thm 187.1 | P=NP + τ≤2^{o(n²)}, |Inv|=2^{o(n²)}, S=2^{o(n²)} ⇒ D_U∈Σ_2TIME(2^{o(n²)}) ⇒ DTIME(2^{o(n²)}), Widerspruch | BEDINGT (P=NP; nach Review T189 §6.2: Schranken müssen uniform/zeitkonstruierbar sein) | 51–58 | — | schwer |
| Lücke | Unbedingte Existenz von Inv = T155 C1 in Invariantenform = OBL-Ω | OFFEN | 60–64 | — | n.a. |
| §4 | Gesamtkosten für explizite Eskalationszyklen Θ(W+S_graph) ≥ 2^{Ω(n²)} | BEWIESEN, korrigiert auf obere Schranke O((W+S_graph)·polylog) (T189 §6.3) | 66–70 | — | schwer |
| §5 | Tiefe = log_{T_1}T_3 = n² = log T_2 (T155 B3), Frozen-Reuse = Checkpoint-Reuse | BEWIESEN (zitiert T155) | 72–76 | — | n.a. |

- Gegenbeispiel: Diamant K4−e vs. zwei Terminals (Z. 30–32), exakt.
- Quellen: DragonFruitMe extract.py (575 Zeilen), nur Analogie. Nachfolger der Korrekturen: T189 §6.
- Vorgänger: T155, T163, T128 F13, T186. Nachfolger: T188, T189.

## T188 — Ereignisgetriebene semantische Sättigung (`T188-event-driven-semantic-saturation-D_U-2026-11-30.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| (1) | Blöcke als sukzessive Einschränkungen einer Randrelation: formal JA (die C_k kommutieren) | BEWIESEN | 25–29 | — | kurz |
| (1b) | Interface-Tupel ≥ (T/2^{O(n)})·S ≥ 2^{n³−O(n)} Bit für T=2^{n³}: explizites Tupel als kleine gemeinsame Grenze WIDERLEGT (T155 B3) | WIDERLEGT (für explizite Interface-Tupel) | 30–31 | — | schwer |
| (2) | Gemeinsames a + unabhängige v_k nur unter Single-Valuedness (als notwendig behauptet) | WIDERLEGT als Notwendigkeitsaussage (T189 §6.4: hinreichend, nicht notwendig) | 32–36 | — | n.a. |
| (3) | #nichtredundante Restriktionen ≤ |A|−|R_final|; Paritätsfamilie: jeder Block wesentlich (minimaler unerfüllbarer Kern L+2, L≤7 geprüft; L=1..10 Läufe); mit Lemma 183.10: ≥ 2^{n²}/poly(n) nichtredundante Ereignisse unendlich oft | BEWIESEN (+Skript exakt) | 38–46 | — | decide (L ≤ 7) |
| (4) | Unter P=NP Index des nächsten nichtredundanten Blocks direkt findbar, falls R_{k−1} explizit und klein; implizit: NICHT HERLEITBAR (succinct reachability); explizites Tableau: Überspringen WIDERLEGT | BEDINGT; für explizites Tableau WIDERLEGT | 48–53 | — | n.a. |
| (5) | Permanente Sättigung per ∀k∀a∈R: a∈C_k (Π_2); nichtzirkulär nur mit korrekter Basis R | BEWIESEN | 55–57 | — | n.a. |
| (6) | Kein bewiesenes Gesetz (Blow-up-Kern dim K_G=2|V|, Faltung, 2-Terminal, Cut-Reduktion, Mal'tsev/F_3) liefert kleine gemeinsame Grenze; "none" nur für die gelisteten Gesetze (T189 §6.5) | BEWIESEN (eingeschränkt) | 59–65 | — | n.a. |
| (7)/P1–P3 | Algorithmus-Gesamtkosten poly(|A|,n); (P3) BEWIESEN, (P2) BEWIESEN für (1a) bei Blocklänge ≤2^{O(n)}, (P1) für alle explizite Repräsentationen WIDERLEGT, für implizite OFFEN | gemischt: P3/P2 BEWIESEN, P1 explizit WIDERLEGT, implizit OFFEN | 67–94 | — | n.a. |

- Schranken: |a| ≥ 2^{n³−O(n)} (Interface-Tupel); nichtredundante Ereignisse ≥ 2^{n²}/poly(n) (Parität).
- Rücknahmen: (2) Notwendigkeit (T189 §6.4); (6) "none" nur Listengesetze (T189 §6.5).
- Vorgänger: T155, T156, T163, T177 L177.2, T180, T183 L183.10, T185(q), T186, T187. Nachfolger: T189, T190.

## T189 — Induktive Invarianten, zertifizierte Substitution; Korrekturen T184–T186 (`T189-inductive-invariants-certified-substitution-2026-11-30.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 T184 | Q(G)≤(3/4)^m; Gleichheit ⇔ jede Kantenkomponente eindeutig 3-färbbar; Q=3/4 ⇔ genau eine Kantenkomponente, eindeutig 3-färbbar (Isolierte erlaubt); Tabelle K1..P3 | BEWIESEN (aus M5+M6) ; VERIFIED-Skript (q_check) | 10–32 | — | decide |
| §1 T186 Lemma K | (i) für jedes zeitkonstruierbare ℓ=2^{o(n²)} unendlich viele x mit L(x)>ℓ; (ii) schließt nichtlineare, nur unter P=NP konstruierbare Darstellungen NICHT aus | BEWIESEN (Massey) | 44–50 | — | schwer |
| §2 | Invariant: Projektion R_G|_O; Expansionsgesetz: Hinzufügen von X erhält R_G|_O ⇔ Projektion von X auf I total (J) | BEWIESEN | 52–64 | — | kurz |
| §3 | Struktur→Berechnung→Entscheidung: Sandwich orbit_t ⊆ Inv_t ⊆ Q_t, Q_t=U_t⁻¹(Q_{t+1}); Kompaktheit folgt NICHT | BEWIESEN | 66–79 | — | n.a. |
| §4 | Verifikation Π_1 (poly(s,S,n) unter P=NP); Konstruktion Σ_2; Existenz weltunabhängig, aus P=NP nicht ableitbar | BEWIESEN (Verifikation); BEDINGT (Konstruktion) | 81–91 | — | n.a. |
| §5.7 | Fehlender Schritt: Größenschranke 2^{o(n²)} für Sandwich-Invariante (T180 "kompakte Cut-Prädikate") | OFFEN | 106 | — | n.a. |
| §6 Review (Codex) | Bestätigt: T184 M0–M7, T185 H0–H2/H4/(q), T186 §1–§2, (r), T187 §1–§3 u. a.; Korrekturen 1–8 (Lemma K via Massey; uniforme Schranken; Θ→O; Single-Valuedness nicht notwendig; "none" nur Listengesetze; H3-Skopus; (q).2 Konstruktionszeit; "iff"→"if") | BEWIESEN (Review) | 110–130 | — | n.a. |

- Korrekturen (Zusammenfassung, welche frühere Aussage / welcher T): T184 M5/M6-Skopus (Z. 12–32); T185 (q).1 Größe (Z. 34–37), (q).2 Quantifizierung (Z. 39–42), H3 (Z. 128); T186 Lemma K (Z. 44–50, 119–123); T187 Thm 187.1 uniform (Z. 124), §4 Θ→O (Z. 125); T188 (2) Notwendigkeit (Z. 126), (6) (Z. 127); T189 §4 "iff"→"if" (Z. 130); T190 Thm 190.2 uniform (Z. 124).
- Nummerierung: Eigentümerauftrag "T188" hier T189, da T188 vergeben (Z. 3).
- Vorgänger: T177–T180, T184–T188. Nachfolger: T190.

## T190 — Direkte Entscheidungsroute ohne globale Zertifikatspflicht (`T190-direct-decision-route-2026-11-30.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §2 Tabelle | Klassifikation: T185(q).1/.2, T188 (1b),(3), T183 L183.10, T186 Lemma K gelten nur für explizite/orakelfreie/lineare Methoden; T187.1/T189 §4 nur hinreichende Mechanismen; T184, T186 §1, T187 §2 exakt weltunabhängig | BEWIESEN (Einordnung) | 13–25 | — | n.a. |
| Lemma 190.1 | (i) DTIME^{Σ_kP}(t) ⊆ Σ_{k+1}TIME(poly t)∩Π_{k+1}TIME(poly t); (ii) Σ_{k+1}TIME(t) ⊆ DTIME^{Σ_kP}(poly t); (iii) unter P=NP Σ_kTIME(t) ⊆ DTIME(t^{c_k}) | BEWIESEN (Standard; Codex CONFIRMED) | 37–40 | — | schwer |
| Thm 190.2 | (A) Black-Box-Algorithmus entscheidet D_U unter P=NP in 2^{o(n²)} ⇔ (B) D_U∈Σ_kTIME(2^{o(n²)}) für festes k, unbedingt | BEWIESEN (nach Review-Fix §7: feste Σ_kSAT-Orakel, uniforme Schranken) | 42–54, 114–118 | — | schwer |
| Cor 190.3 | (B) ist falsch relativ zu A=TQBF; jeder Beweis von (B) nicht-relativierend | BEWIESEN (Codex CONFIRMED) | 56–60 | — | schwer |
| §4 Q3–Q7 | Eskalationsgraph mit Orakelereignissen = DTIME^{Σ_k}; (B)-Substitution/Faltung/totale Expansion exakt, auf dem Tableau wirkungslos; Anfragen nur über kurze Objekte | BEWIESEN / n.a. | 64–81 | — | n.a. |
| §5 | Direkte Route strikt allgemeiner als Zertifikatsform; Black-Box ≡ (B); kein Korpusgesetz liefert (B) | OFFEN | 83–89 | — | n.a. |
| §6 | H(t)=log₂|S_t| nicht wachsend, ΔH=0 ⇔ redundant; min_c E_G(c)=0 ⇔ 3-färbbar; Paritätskette L=3,6,10: jeder Schritt exakt 1 Bit (letzter Block redundant im Akzeptfall) | BEWIESEN (+Skript entropy.py) | 93–110 | — | decide (L=3) |

- Schranken: Black-Box-Kosten ⇔ (B) Σ_kTIME(2^{o(n²)}); approximatives Zählen (Stockmeyer) löst H nur bis ±log(1+ε) (Z. 109).
- Vorgänger: T155 (l. 86), T183 §§25–28, T187.1, T188 §7, T189 §5.7. Nachfolger: T191–T225 (zentrale Referenz "(B)").

## T191 — Trennung von äußerer Zeit und Graph-Operationen (`T191-time-separation-graph-operations-2026-11-30.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | Ω_{i+1}=O_i(Ω_i), Kosten Σcost(O_i); Zeit t geht nicht in die Semantik ein | BEWIESEN (definitorisch) | 7–10 | — | n.a. |
| 3 | Uhr bleibt semantisch wesentlich: für jedes B gibt es M_i, die bei Schritt B+1 akzeptieren | BEWIESEN | 29–31 | — | kurz |
| 4/6 | Orakelfreie Operationen: k ≥ 2^{n²}/polylog unendlich oft (Hierarchie), selbst bei statischem Ω; Entkopplung nur mit Σ_j-Anfragen ⇔ T190 (B) | BEWIESEN | 32–34 | — | schwer |
| 8 | Vier Maße verschieden: K(R_t) ≤ K(F)+O(log t)+O(log S)=O(n²) (Kt ebenfalls); Auswertung Θ̃(B) für orakelfreie; "Lower bound Ω((2^S)^ω)" ist falsch (ω Exponent einer oberen Schranke) | BEWIESEN | 44–50 | — | n.a. |
| 9 | Fill-in-Freiheit der Elimination einer unabhängigen Menge WIDERLEGT: Grad d: 21/27 (d=3), 45/81 (d=4), 93/243 (d=5); Grad ≤2 fill-in-frei (3/3, 9/9) | WIDERLEGT (Behauptung "fill-in-frei"); VERIFIED-Skript | 51–56 | — | decide |
| 10 | Kein Gesetz senkt Operationszahl auf D_U; direkte Entscheidung ≡ T190 (B) | OFFEN | 56 | — | n.a. |

- Schranken: R(N(v)) = "N(v) benutzt ≤ 2 Farben" mit 3^d−3!·S(d,3) Tupeln (d=3: 21 von 27).
- Rücknahmen: "fill-in-frei" (Z. 51); Review (T192 §5): Punkte 3, 4/6, 9 CONFIRMED.
- Vorgänger: T138, T183, T187–T190. Nachfolger: T192, T199, T200.

## T192 — Adaptive Kompression, Quadrierungsschaltkreise (`T192-adaptive-compression-squaring-circuits-2026-11-30.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | MinCircuit ∈ Σ_2P; unter P=NP minimale Schaltkreise in poly; C_{i+1}=Min(C_i∘C_i), Gesamtkosten L·poly(s_max), L=⌈log₂B⌉=n²+O(log n); Binärzähler s_i=O(m) | BEWIESEN (Standard) | 5–13 | — | schwer |
| Thm 192.1 | P=NP ⇒ s_dec(n)>2^{o(n²)} unendlich oft (Meyer/Karp–Lipton-Muster) | WIDERLEGT (zurückgenommen, §5: Cell→D_U-Reduktion fehlt; s_dec ≤ O(2^n/n) unbedingt, Shannon–Lupanov) | 22–36, 60–66 | — | schwer |
| §5(a) | Existenz s_dec trivial (≤2^n/n); Schwierigkeit liegt in Konstruktion | BEWIESEN | 67 | — | schwer |
| §5(b) | Quadrierungskette über Konfigurationen = Σ_2-Zertifikat; P=NP ⇒ max(s_max,S) übersteigt jede Schranke 2^{o(n²)} unendlich oft; unbedingt = (B) mit k=2 | BEDINGT (P=NP) / OFFEN (unbedingt) | 68–70 | — | schwer |
| §5(c)(d) | Triviale Schranke s_i ≤ 2^S·S nichtssagend; S ≥ Ω(n²) unendlich oft; Einschränkung auf erreichbare Konfigurationen bricht lokale Verifizierbarkeit | BEWIESEN | 71–72 | — | schwer |
| Verdict | Route TERMINIERT; frühere Aussage "stützt sich auf vermutlich falsche Prämisse" zurückgenommen | OFFEN (Prämisse = (B)) | 74 | — | n.a. |

- Rücknahme: Thm 192.1 + "E ⊆ SIZE(2^{o(m)})"-Argument (Z. 33–36) durch Codex-Review §5; Q11 Relativierung von Thm 192.1 gegenstandslos.
- Vorgänger: T190 L190.1(iii), T191 §9. Nachfolger: T193 (§1), T195 W4, T196 §2.6.

## T193 — Entscheidungsäquivalente Strukturen, logische Tiefe, Zugang (`T193-decision-equivalent-structures-depth-access-2026-11-30.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | Vier Ebenen: Objekt T_n 2^n Bit/Schaltkreis O(2^n/n); K(T_n)=O(log n); Tiefe; gleichmäßig prüfbare Charakterisierung = T190 (B) | BEWIESEN | 5–12 | — | schwer |
| §2 | P=NP gibt nur Σ_kTIME(t)⊆DTIME(t^{c_k}); Ramsey-Beispiel Σ_2 | BEWIESEN | 16–21 | — | schwer |
| Lemma 193.1 | P=NP, y lex. erstes Objekt mit Σ_k-Prädikat Π (Länge m, Zeugen/Prüfzeit ≤ t): y berechenbar aus (Π,t) in poly; tiefe Objekte haben keine kurze PH-Charakterisierung | BEDINGT (P=NP; Codex bestätigt mit expliziten Schranken) | 25–28, 61 | — | schwer |
| §4/§5 | E_x={H:D(H)=D_U(x)} zirkulär; "P=NP ⇒ (B)" mit PH-billig würde relativ zu TQBF gelten, dort (B) falsch: solcher Beweis unmöglich; verbleibend: unbedingt nicht-relativierend oder non-black-box | BEWIESEN (Codex CONFIRMED §5) | 30–44 | — | schwer |
| §7 | Verdikt OFFEN | OFFEN | 52–57 | — | n.a. |
| §8 | GAP: Äquivalenz mit (B) braucht D(H) in der Basisklasse entscheidbar mit Zeit ≤2^{o(n²)}; sonst nur "(B) ⇒ Zugang" | BEDINGT (Review-Korrektur) | 59–66 | — | n.a. |

- Vorgänger: T190, T192. Nachfolger: T194, T195.

## T194 — Konsequenzen eines polynomiellen SAT-Algorithmus A (`T194-consequences-of-a-polytime-SAT-algorithm-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| R1 | Suche = Entscheidung; lex. erste Zeugen, Optima von NP-Optimierung in poly | BEWIESEN (Standard, Codex CONFIRMED) | 17 | — | schwer |
| R2 | PH=P; Exponenten wachsen mit Verschachtelung k_j ≤ k^{O(j)}, m^{k^{Θ(n²)}} | WIDERLEGT als Konsequenz (Review: nur naive obere Schranke, GAP) | 18, 69 | — | n.a. |
| R3 | Levin-Suche: explizite Universalalgorithmus 2^{O(c_0)}·poly(m) | WIDERLEGT ("REFUTED as stated": entscheidet unerfüllbare Instanzen nicht) | 19, 68 | — | n.a. |
| R4,R5,R6,R7,R8,R9,R11,R12 | NP=coNP/p-beschränktes Beweissystem; kanonische Formen; minimale Gadgets; MinCircuit/MCSP∈P; Stockmeyer/JVV (kein exaktes Zählen); keine OWF/PRG; E^{Σ_2}-Schaltkreisuntergrenze; Selbstanwendung Π_2 | BEWIESEN / EXTERN (bekannte Resultate, "known"; Codex CONFIRMED) | 20–28, 65 | — | schwer |
| R10 | Zeitbeschränkte Kolmogorov-Komplexität | EXTERN (nur Hinweis; Review GAP) | 26, 70 | — | n.a. |
| F1–F4 | Cook–Levin-Tableau, Arithmetisierung (sum-check, IKW), "algebrisierend" | EXTERN; Algebrisierung "probably, NOT REVIEWED" (Review GAP) | 36–41, 71 | — | n.a. |
| §4 | R1–R12 relativieren, vereinbar mit Diagonalargument; Widerspruch bräuchte nicht-algebrisierende Eigenschaft von A | OFFEN | 53–59 | — | n.a. |

- Rücknahmen: R3 (REFUTED), R2 und R10 GAP, §2 Algebrisierung zu Hintergrund herabgestuft (Z. 68–71).
- Vorgänger: T128 F13, T155 B3, T190–T193. Nachfolger: T195, T196.

## T195 — Zugangsprobleme der Größe 2^{o(n²)}, Zeugenklassen (`T195-access-problems-witness-classes-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §2 | Uniformer kleiner Zugang ⇔ D_U∈DSPACE(2^{o(n²)}) (beliebige Alternation) ⇔ (B) (festes k); beste Schranke DTIME(t)⊆DSPACE(√(t log t)) (Williams 2025) | BEWIESEN (Skopus nach Review: "beliebige Form" nur für uniforme Prozeduren in AltZeit 2^{o(n²)}) | 24–30, 123 | — | schwer |
| §3 Klassen | W1 Spur (Σ_1, ≥B); W2 Checkpoints (Σ_{2ℓ}, S·B^{1/ℓ}); W3 Savitch-Mittelpunkte (log B Alternationen, nicht kollabiert); W4 Quadrierung (=(B) k=2) | BEWIESEN (W3 "nur in dieser Form" und W4 "s_max groß" GAP, Z. 124–125) | 32–50 | — | schwer |
| Exponentengesetz | Σ_jTIME(t)⊆DTIME(t^{c^j}): W2 kostet B^{c^{2ℓ}/ℓ}; c ≥ e^{1/(2e)} ≈ 1.20 ⇒ kein Speedup | BEWIESEN (Arithmetik, Codex CONFIRMED) | 45–50 | — | kurz |
| I1/I2 | A-interne Eigenschaften (sublineares Exponentenwachstum; kleiner Raum mit c<2cos(π/7)≈1.80), aus P=NP nicht erzwungen | OFFEN / EXTERN (Review GAP) | 52–57, 126 | — | n.a. |
| §6.1 | Pre ist Boolescher Semiring-Operator; Existenz = Boolescher Schatten des Zählens; kein Semiringhomomorphismus F_3→B (1+1+1=0 in F_3) | BEWIESEN (Codex CONFIRMED) | 78–84, 117 | — | decide (Kleinfall 1+1+1) |
| §6.2/6.3 | D_U(x)=1 ⇔ start(x)∈Pre^B(Acc); drei Formen von Pre^B (W1/W3/W2, Stockmeyer–Meyer) | BEWIESEN | 86–95 | — | n.a. |
| §6.4 | Konstante Verschachtelung ⇒ Black-Box Σ_k ≡ (B), relativiert | BEDINGT (Review GAP: nur bei gleichmäßig poly beschränkten Zeugen, fester Gesamttiefe) | 97–102, 127 | — | n.a. |
| §6.5 | Rankingfunktion beweist Existenz | WIDERLEGT (Rankingfunktion beweist Termination, nicht Erreichen des Ziels) | 105, 128 | — | n.a. |
| Verdikt | OFFEN; neue notwendige Bedingung D_U∈DSPACE(2^{o(n²)}) | OFFEN | 72 | — | n.a. |

- Schranken: W2 Größe S·B^{1/ℓ}; Gesamt (S·B^{1/ℓ})^{c^{2ℓ}} ≥ B^{c^{2ℓ}/ℓ}; W3 B^{Θ(log c)}.
- Vorgänger: T190, T192, T194. Nachfolger: T196, T207.

## T196 — Relationale Existenz, Rücktransfer aus RustedDuck (`T196-relational-existence-rustedduck-retransfer-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | 15+ RustedDuck-Kernel implementieren PNP-Mechanismen (reduce.rs, forest.rs, … memo.rs, join.rs); alle orakelfrei mit Kosten poly(explizite Größe) (RustedDuck-Commit 97dbda3…) | IMPL (Code gelesen; kein Beweis) → unklar als mathematischer Status | 19–43 | — | n.a. |
| §2.1 | Jede Kongruenzquotient-Darstellung (deterministische Klassenabbildung, h konstant auf Klassen) hat Dimension > ℓ=2^{o(n²)} unendlich oft (Lemma K, T189 §6.1), weltunabhängig | BEWIESEN nach Korrektur ("Boolean-functional quotient" zu weit gefasst, §9) | 47–52, 197–201 | — | schwer |
| §2.2 | N[X]→N→B und N→F_3 Homomorphismen; F_3→B keiner; Trennung Boolescher/numerischer Kanal notwendig; für D_U fallen Kanäle zusammen | BEWIESEN (Codex CONFIRMED) | 54–57, 193 | — | kurz |
| §2.3 | Determiniertheit ist Information; Verfügbarkeit kostet cost(x↦V(D(x)))+cost(Q̂) | BEWIESEN (Codex CONFIRMED) | 59–63 | — | n.a. |
| §2.4 | Certain answers: teilweises Tableau hat genau eine Vervollständigung (TGDs) | WIDERLEGT (open-world TGDs erzwingen keine eindeutige Vervollständigung; Review §2.4) | 65–69, 204 | — | n.a. |
| §2.5–2.10 | Temporale Koaleszenz ≥T Ereignisse; symbolische Ausführung+MinCircuit; IVM; ∃SO/Fagin; CQ-Minimierung; adaptive Wahl | GAP/zurückgenommen: §2.5 nur für ereignisrekordierende Darstellungen; §2.6/2.7/2.9 "nur Regelebene"/"jede Batch-Variante reduziert" zurückgenommen; §2.8, §2.10 CONFIRMED mit Skopus | 71–96, 205–210 | — | n.a. |
| §3/§5/§7 | "Kein orakelfreier subdiagonaler Entscheider" folgt direkt aus der Hierarchie; mechanismusspezifische Begründungen herabgestuft | BEWIESEN (Kern); Rest abgestuft | 98–150, 210 | — | schwer |
| §8.1 | OBL-Ω überschreitet Budget erst bei Gewinnung von u_x durch Koordinaten-Vergröberung (T180 Rem 180.2); Methodeneigenschaft, nicht Notwendigkeit ("only known route" → "coordinate route of T180") | BEWIESEN (Codex CONFIRMED; GAP-Formulierung korrigiert) | 154–158, 224 | — | n.a. |
| §8.2 | (a) Kongruenzvergröberungen = Quotient-Mechanismen (Skopus: "insofar as congruence quotients"); (b) relationale Überapproximation: Lemma K greift nicht (Boolescher Semiring kein Körper); (c) kleine relationale Vergröberung ohne billige Konstruktion = induktive Invariante | BEWIESEN (bedingt, wie formuliert) | 160–165, 225–226 | — | n.a. |
| §8.3 | Notwendige Information O(n²) Bit; "Kongruenzquotient-Dimension >2^{o(n²)} ist darstellungsabhängig" | WIDERLEGT als Pauschalaussage (Schranke gilt für jeden Kongruenzquotienten) | 167–185, 227 | — | n.a. |

- Verdikt: OPEN (Z. 150). Nummerierung: Eigentümer fragte "T195"; vergeben, daher T196 (Z. 3).
- Vorgänger: T186, T189 §6.1, T190–T195. Nachfolger: T197 ff.

## T197 — Graph-Überlagerungen, Z_3-Zykluskonsistenz (`T197-graph-covers-cycle-consistency-descent-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 Claim | Jede positive 1-in-3-Instanz hat eine erfüllbare 3-blättrige Überlagerung (Kopie 0 ↦ 1, Kanten k durch zyklische Permutation s↦s−k); Skript 3000 Instanzen (2085 UNSAT), alle erfüllbar | BEWIESEN (+Skript) | 9–20 | — | kurz |
| §1 Folge | Überlagerungs-/LP-/Bethe-artige Relaxierung informationsfrei für positives 1-in-3 | WIDERLEGT in Allgemeinheit (Review: für (x,x,x) kein lokales Tupel, 1/3-Punkt nicht LP-zulässig); gilt nur für 3 verschiedene Variablen pro Klausel; "Bethe-type" zurückgezogen | 22–25, 62–65 | — | n.a. |
| §2 | Deszendenz = triviale Holonomie; d∈{±1}^E ⇔ alle Zyklensummen 0 mod 3; 3COL = (Tensionsunterraum) ∩ {d²=1}; Skript 400 Graphen 0 Abw. | BEWIESEN (+Skript, Codex CONFIRMED) | 27–38, 55–59 | — | decide |
| §3 | Entscheidungsgehalt liegt vollständig in der Deszendenz; kein subdiagonaler Gewinn für D_U | OFFEN | 40–51 | — | n.a. |
| Korrektur §3 | T138 gibt Exact-One-System für 3COL, kein positives 1-in-3 für D_U; D_U erreicht 1-in-3 nur per Standardreduktion (Schaefer) der Größe poly(2^{Θ(n²)}) | BEWIESEN (korrigiert) | 66–68 | — | n.a. |

- Literatur (Brakke, Marchese–Massaccesi, Vontobel, Carioni–Pluda, Pluda–Pozzetta): EXTERN, NOT REVIEWED (Z. 5).
- Vorgänger: T138, T184, T186, T196. Nachfolger: T198.

## T198 — Equilibrierte Residualzertifikate (`T198-equilibrated-residual-certificates-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | E(x)=Σ_j(x_a+x_b+x_c−1)²; E=0⇔SAT; Gleichgewicht φ_HK=−φ_KH, E_H+Σφ_HK ≥ a_H ⇒ E ≥ Σa_H; Σa_H ≥ 1 gültiges UNSAT-Zertifikat | BEWIESEN (Codex CONFIRMED) | 9–14 | — | kurz |
| §2 | Vollständigkeit = lokale LP (Dualität): max Σa_H = min E über lokal konsistente Pseudoverteilungen; Klauselregionen (3 verschiedene Variablen) Wert immer 0 (1/3-Punkt; 45 UNSAT-Instanzen LP=0.000000) | BEWIESEN (+Skript, Codex CONFIRMED) | 16–26, 52–53 | — | kurz |
| §3 | Kostenklassifikation: Verifikation Π_1 poly(s,k,L); Suche Σ_2 ⇒ Spezialfall von T190 (B) k=2; für D_U zwei Familien (je Antwort) | BEDINGT (Codex: unter gleichmäßigen Kodierungen) | 28–38, 50–54 | — | n.a. |
| T183-Vergleich | "Stärkeres Beweissystem als Nullstellensatz" | WIDERLEGT/zurückgenommen (kein präziser Vergleich; nur Analogie φ-Auslöschung ~ Syzygien) | 34–37, 55 | — | n.a. |
| Existenz kompakter φ-Familie | nach Eigentümer-Anweisung nicht untersucht | OFFEN | 38 | — | n.a. |

- Owner-Anweisung 2026-12-01: Existenz kompakter Zertifikate nicht erneut untersuchen (Z. 7; wiederholt in T202, T203) — kein DO-NOT-RE-ATTACK im Sinne des Ledgers, aber bindende Einschränkung.
- Vorgänger: T183, T190, T197. Nachfolger: T199, T220.

## T199 — Gemeinsame Matrixreduktion Exact-One über F_3 (`T199-joint-matrix-reduction-exact-one-F3-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 F_3-Auslöschung | A^T w=0, w^T 1≠0 ⇒ Ax≡1 (mod 3) unlösbar; 1=Σλ_j r_j, λ=−w/(w^T 1) (Grad 0) | BEWIESEN | 15 | — | kurz |
| §1 Fano | Parität-zulässige Belegungen: 7× 1 verletzte Klausel, 1× 7 verletzte; min E=4 | VERIFIED-Skript (contraction.out) | 16 | — | decide |
| §1 Gegenbeispiel | Ganzzahllösung (−1,0,0,0,1,1), keine Boolesche Lösung: kein lineares Zertifikat über irgendeinem Körper, Booleschkeit x²−x nötig | BEWIESEN (Gegenbeispiel, bestätigt) | 17 | — | decide |
| §1 Exact-One | Exact-One ⇔ Ax≡1 (mod 3) auf {0,1}^N; z=x+1: ∃z∈{±1}^N: Az=1 über F_3 (A1=0) | BEWIESEN | 18–19 | — | decide |
| §1 Kontraktion | v_j=±v_i ⇒ {z_iv_i+z_jv_j}=span(v_i); Quotient rekursiv; Skript 1500 Instanzen (SAT 458, UNSAT 1042, aktiv 368, ≤3 Runden), 0 Abw. | BEWIESEN (Beweis; Lauf nur Evidenz) | 20 | — | kurz |
| §1 Zeilenbasis | N_eff ≤ 3r (nach Review: N_eff = Variablen mit Koeffizient ≠0 mod 3) | BEWIESEN (Skript zählte syntaktisch: korrigiert) | 21, 61 | — | kurz |
| R1–R4 | r ≥ N_eff/3; Residualrang ≤ min(s+1, M−dim W); Kontraktion inert auf twin-freien Matrizen (3COL-Kodierung: nie aktiv); Zugriffskosten L=poly(n) | BEWIESEN (Codex CONFIRMED R2,R3; R4 präzisiert) | 26–31, 51–67 | — | kurz |
| §3 | Gesamtkosten T ≤ K+poly(n,s,L); max(K,s,L)=2^{o(n²)} (orakelfrei K) ⇒ D_U∈NTIME(2^{o(n²)}) = (B) k=1; unter P=NP Hierarchie-Widerspruch ⇒ max(K,s)>2^{o(n²)} unendlich oft | BEDINGT (P=NP); unbedingt OFFEN | 33–40 | — | n.a. |

- Schranken: r ≥ N_eff/3; residuale Brute-Force-Kosten 2^s·poly, s ≥ n²−O(log n) unendlich oft falls K,L klein (Z. 39).
- Korrekturen: Zeilenbasis-Test syntaktisch (Z. 61); 3COL-Kodierung präzisiert, Voraussetzung "keine isolierten Knoten" (Z. 62–66).
- Eigentümer-Rücknahme: eigene 1500-Instanzen-Behauptung als undokumentiert zurückgenommen; hier ersetzt (Z. 5).
- Vorgänger: T138, T183, T191 §9, T196. Nachfolger: T200–T203.

## T200 — Kernrichtungs-Elimination über F_3 (`T200-kernel-direction-elimination-unification-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | b∈ker A: Faser {z'+tb} enthält Punkt mit allen Koordinaten ≠0 ⇔ (a) z'_i≠0 für i∉supp b, (b) verbotene Werte t_i=−z'_i/b_i überdecken F_3 nicht | BEWIESEN (Codex CONFIRMED) | 11–18 | — | kurz |
| §2 | Relation "w_i erschöpfen F_3 nicht": 3^k−3!·S(k,3)=3·2^k−3 zulässige Tupel; k=1: 3/3, 2: 9/9, 3: 21/27, 4: 45/81, 5: 93/243 | BEWIESEN (+Zahlen aus T191 fillin.out) | 20–29 | — | decide |
| §2 Identität | Gewicht ≤2 = T199-Kontraktion; Gewicht ≥3 identisch mit Fill-in der Gradelimination in 3COL (T191 §9) | BEWIESEN | 31–32 | — | kurz |
| §2 3COL | b=e_{x_{v,c}}−e_{x_{v,c'}}−Σ_u e_{s_{uv,c}}+Σ_u e_{s_{uv,c'}} ∈ ker A hat Gewicht 2+2·deg v (keine isolierten Knoten); Gewicht ≤2 tritt nicht auf; Minimalität nicht behauptet | BEWIESEN (Konstruktion) | 36–38, 59 | — | kurz |
| §3 | T ≤ K+S^{O(1)} unter P=NP; K+S^{O(1)}=2^{o(n²)} ist (B) k=1 | BEDINGT (P=NP) | 42–44 | — | n.a. |

- Korrekturen: "allgemeines F_3-CSP" eingeengt zu "CSP über F_3 mit nichtlinearen Fill-in-Relationen" (Z. 58); "kein Korpusgesetz hält Fill-in kompakt" = Beobachtung, nicht Satz (Z. 60).
- Vorgänger: T191 §9, T199. Nachfolger: T201, T204 (1b).

## T201 — Exact-One Selbstvervollständigung, Variablenidentifikation (`T201-self-completion-identification-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Diamant | Dreiecke abu, abv: in jeder 3-Färbung c(u)=c(v) (6 Färbungen geprüft); Identifikation erhält Erfüllbarkeit; u,v adjazent ⇒ UNSAT (K_4) | BEWIESEN (+Skript diamond.py) | 11 | — | decide |
| Merge | a+b+x=1 ∧ a+b+y=1 ⇒ x=y; Merge A'_x=A_x+A_y (mod 3) exakt (auch Koeffizient 2) | BEWIESEN (Codex CONFIRMED) | 12 | — | kurz |
| Zeilenoperationen | Für invertierbares G: Gv_i=c·Gv_j ⇔ v_i=c·v_j (keine neuen proportionalen Spalten); Identifikation kann sie erzeugen | BEWIESEN | 13 | — | kurz |
| §2 | Diamant-Identifikation ist nichtlinear: weder Dreiecksgleichungen x_{a,c}+x_{b,c}+x_{u,c}=1 noch x_{u,c}−x_{v,c} liegen im F_3-Zeilenraum von [A|1] (alle 3 Farben, Rangtest False) — Boolesche Folgerungen (x²=x) | BEWIESEN (Rangtest, Skript) | 17–19 | — | decide |
| §3 | Selbstvervollständigung über Fenster fester Größe w poly; explizite Ausführung ≥ |A_0| ≥ 2^{Θ(n²)}; Σk_i+poly(n,s_*,L_*)=2^{o(n²)} orakelfrei = (B) k=1 | BEDINGT (Bedingung, keine Erreichbarkeit; "bounded width"-Bemerkung nur Literaturhinweis, NOT REVIEWED) | 23–25, 42–48 | — | n.a. |
| §4 | Reichweite auf Ω und succinct Konstruktionskosten | OFFEN | 27–31 | — | n.a. |

- Korrektur (Review Z. 42–48): untere Schranke Σk_i ≥ |A_0| nur im Kostenmodell "k_i = Kosten des expliziten Schreibens von Stufe i"; T202 entfernt die explizite Summe.
- Vorgänger: T138, T199, T200. Nachfolger: T202, T203, T206.

## T202 — Gemeinsame Kontraktionsabbildung f(t,v) (`T202-joint-contraction-map-certificate-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | Quotientengraph E_t; Diamantregel im Quotienten; Induktion (E_t,E_{t+1} äquifärbbar); Transitivität via Eltern-/Rangschaltkreis g,ρ; Form ∃(f,g,ρ)∀(t,a,b)∃w: Σ_3 | BEWIESEN (mit Reparatur) | 9–21 | — | n.a. |
| Reparatur (Review) | Wurzelschaltkreis r(t,a); lokale Checks (i)–(iv): g(t,a)=a ⇔ r(t,a)=a; r(t,g(t,a))=r(t,a); ρ strikt fallend; Diamant zwischen a und g(t,a); Klassen = Parent-Bäume | BEWIESEN | 55–64 | — | kurz |
| §2 | Unter P=NP Prüfen+Suchen poly(n,s_f+s_g+s_ρ,L,log h); Stufenzahl nur als log h | BEDINGT (P=NP, gleichmäßiger Zugriff; Codex CONFIRMED) | 23–27 | — | n.a. |
| §3 | Architektur = Σ_3 "(B) mit k=3"; unter P=NP max(s_f+s_g+s_ρ,s_*)>2^{o(n²)} unendlich oft; unbedingte Existenz | BEDINGT (P=NP) / OFFEN | 29–34 | — | n.a. |
| Reichweite | Treibt Diamantschluss + T199-Kontraktion + Zeilenreduktion D_U-Instanzen auf s_*=2^{o(n²)}? | OFFEN | 34, 51 | — | n.a. |

- Rücknahme: "exakt die Form von T155 Lemma C1" zurückgenommen; nur "Σ_3-Spezialfall von (B) k=3" (Z. 66; T155 C1 verlangt zusätzlich einwertige Tableau-Projektion).
- Vorgänger: T155 C1, T199–T201. Nachfolger: T203, T206.

## T203 — Kreuzcharakteristik-Kopplung (T151) in der gemeinsamen Abbildung (`T203-cross-characteristic-coupling-in-joint-map-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | T150 §6: CNT2_p36_s0 (104 Variablen, 34 freie Dim.) hat Grad-3-PC-Widerlegung über F_2 (frühere "D≤3 none" am 2026-11-30 korrigiert); UW4_p36_s1 (n=122,m=83): isolierte Abschlüsse bleiben im Fixpunkt, Kopplung widerlegt; x_u+2R=k ⇒ x_u=1 (F_2), 3S+2x_u−2x_w=4 ⇒ x_w≡2 (mod 3) Widerspruch; Transfer nur über {0,1}⊂ℤ, nicht F_2=F_3 | BEWIESEN (gegen T150/T151 geprüft; Codex CONFIRMED) | 9–17, 56–59 | — | decide (endliche Instanz UW4/CNT2) |
| §2 | Grenzen aus T151: kein neues Beweissystem (3-Schritt-CP-Widerlegung), beschränkter Faktenraum ≤ n+n(n−1), PC-Grad ≤2 pro Transfer, Informationsverlust bei Support>2 | BEWIESEN (zitiert T151) | 19–24 | — | n.a. |
| §3 | Einbettung als signierte Klassenabbildung (Merge-Zeugen (a) Diamant (b) F_p/ℚ-linear λ (c) T149/T150-F_2-Kette); globale Zeugen (λ mit Support bis 2^{Θ(n²)}) sprengen ∃v | BEDINGT/GAP (Einbettung zwischen T202-Knoten und T151-Variablen nicht formal gezeigt, Review) | 26–45, 63–66 | — | n.a. |
| §3 "verlässt PH / zählt Quantor" | Kreuzcharakteristik-Kopplung "fügt Macht genau dort hinzu, wo sie einen Zählquantor hinzufügt" | WIDERLEGT (zurückgenommen §6: bei beschränkter Vorkommenszahl ≤3 lokale Spaltenchecks, λᵀ1 via geratenem Präfixsummen-Schaltkreis P(i+1)=P(i)+λ_i mod p, P(M)=k) | 41–45, 65, 72–75 | — | n.a. |
| §6 | Lineare Zeugen bleiben in der Σ_3-Architektur; verbleibend Existenz kleiner Schaltkreise λ, P (s_λ, s_P) | OFFEN | 72–75 | — | n.a. |

- Eigentümerkritik (akzeptiert, Z. 68): s_f,s_g,s_ρ,s_λ,s_*,K sind undefinierte Parameter, jede "Schranke" in T199–T203 ist bedingt ("falls kompakt, dann …").
- Vorgänger: T149–T151, T199–T202. Nachfolger: T204, T206.

## T204 — Gemeinsame Elimination und Iteration (`T204-joint-action-elimination-and-iteration-answers-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| 1a | Block-Elimination = ein Schur-Komplement; Quotientenformel (Crabtree–Haynsworth); O(N^ω) | EXTERN (CITED; Review GAP: invertierbare Pivotblöcke nötig) | 9–13, 77 | — | n.a. |
| 1b | I=(Ax−1,x_i²−x_i) nulldimensional, radikal; I∩R[Z] = Verschwindungsideal von π_Z(S); ∃X∃Y=∃(X∪Y); Folge nichtlinearer Eliminationen = eine Projektion | BEWIESEN (Codex CONFIRMED) | 14–17, 72 | — | kurz |
| 1c | Ausgabegröße ≤ 3·2^{|Z|}−3 je T200-Block, allgemein ≤ 2^{|Z|}; S≠∅ NP-vollständig (Schaefer) | BEWIESEN (Codex CONFIRMED) | 18–21, 73 | — | n.a. |
| 1d | Exakte gemeinsame Struktur ℤ[x]/(x²−x); F_2/F_3-Zertifikate = Bilder unter ℤ→F_p; ℤ/6 scheitert (Idempotente 3,4); UNSAT ⇔ 1∈I_ℚ | BEWIESEN (Review GAP: "Kreuzcharakteristik-Zertifikat" nicht formal definiert) | 22–26, 78 | — | kurz |
| 2a | Koopman: K^{c−a}=K^{c−b}K^{b−a}; Kosten min(T,2^{ωS}log T) (Savitch-Abwägung); schneller als T gdw S<(log T)/ω | BEWIESEN (Review GAP: "visited part" vs. All-x-Identität, in T207 behoben; Affine nur für affine Observable) | 31–35, 80, 82 | — | n.a. |
| 2c | Lineare Komplexität L der Beobachtungsfolge: Q(x_T) in O(L·S_step+M(L)log T); für Diagonalisierer-Läufe L ≥ T^{1−o(1)} unendlich oft | BEWIESEN (Review GAP: Schrittkosten und bekannte Ordnungsschranke nötig) | 43–45, 81 | — | schwer |
| 2d | P=NP ergibt Alternations-Trading (Kannan/Nepomnjaščiĭ), Gewinn nur bei kleinem S; Grenze c<2cos(π/7) (Williams; Buss–Williams); rel. PSPACE-Orakel / Beigel–Maciel | EXTERN (CITED); Review: NP-Orakel unter P=NP nur mit poly Overhead in Laufzeit simulierbar | 46–52, 83 | — | n.a. |
| 2e | "Q(F^T(x_0)) in Zeit T^{1−δ} für jedes poly-große F" unbedingt falsch (Hierarchie); unter P=NP äquivalent zu P≠NP (Reformulierung des Ziels, wie T183 §43) | BEWIESEN (Codex CONFIRMED) | 53–56, 74 | — | schwer |
| Missionen iter24/iter25 | FruitStack: iter24 29 DONE/1 ABANDONED, iter25 30 DONE/4 ABANDONED; Antwort "Unverifiziert — keine neue Aussage bewiesen" | EXTERN/ohne Evidenz (0 Belege) | 85–89 | — | n.a. |

- Schranken: Kosten min(T, 2^{ωS}·log T); Gewinn nur für S < (log T)/ω; Affine F: d=N+1, N^ω log T (nur affine Observable).
- Einziger nichtzirkulärer Ansatz: Raumschranke für hypothetischen P=NP-Löser M_k (T183.46) (Z. 66).
- Vorgänger: T183 §43, T190, T199–T203. Nachfolger: T205, T207.

## T205 — Formel, Transfer, Gesetz der gemeinsamen Wirkung (`T205-formula-transfer-law-joint-action-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 Definition | Darstellung R=(φ,K,w): φ(F(x))=Kφ(x), Q(x)=⟨w,φ(x)⟩; Q(x_T)=⟨w,K^Tφ(x_0)⟩; triviale one-hot-Darstellung d≤2^S | BEWIESEN (Definition) | 11–22 | — | kurz |
| Formel 2 | Cost(Q(x_T)) ≤ min_R[B(R)+s_φ+P(R,T)], P(R,T) ≤ d^ω·⌈log₂T⌉; Skript 300 Zufallsabbildungen S≤8, T≤10^6, 0 Abw. | BEWIESEN (Review: Körper-Bitkosten/Kodierung offen); +Skript | 26–28, 105 | — | schwer |
| Law 205.1 | Gleichmäßig erzeugte Darstellung mit B(R)+s_φ ≤ T^{1−δ} für D_U-Läufe (T=T_2): d^ω·log T ≥ T/polylog T, d ≥ T^{(1−o(1))/ω} für unendlich viele n; Hierarchiesatz in Dimensionsform ("nicht neu") | BEDINGT (Codex: nur bei gleichmäßiger Konstruktion und passendem Kostenmodell) | 32–38, 98–100 | — | schwer |
| Raum-Korollar | Jede solche Lauf nutzt S ≥ (1−o(1))log₂T/ω | WIDERLEGT (Review: untere Schranke für d beschränkt S nur für triviale one-hot-Darstellung) | 37, 102 | — | n.a. |
| Transfer 205.2 | P=NP: Schritt-Identität ∀x:φ(Fx)=Kφ(x) ist Π_1, Suche Σ_2 ⇒ B(R) ≤ poly(N,s,s_φ,d); kombiniert: max(s_φ,d) ≥ T^{Ω(1)} unendlich oft | BEDINGT (P=NP; Review: explizite Kodierungsschranken nötig) | 42–51, 98–106 | — | schwer |
| (R*) | Lauf von M_k auf eigener Diagonale (T=B^a) hat Darstellung max(s_φ,d)=T^{o(1)}; (R*)+205.2+205.1 ⇒ P≠NP; hinreichend S(M_k)=o(log T); äquivalent schwer zum Ziel, falsch rel. TQBF | OFFEN | 53–62, 107 | — | n.a. |
| §7 | "Zeugen umdrehen": (i) Nichtexistenz als Schranke = 205.1/205.2 (nur untere Schranken); (ii) Gegenzeuge V'=V∨[x=x_{k,n}] sound, neuer Löser neue Diagonale (183.68), Limes V^ω unsound (Löb); (iii) Dualzeuge gleiche Länge; Widerspruch braucht U (obere) + L>U, L-Schranken gelten alle in der P=NP-Welt | BEWIESEN (elementar) | 75–94 | — | n.a. |

- Vorgänger: T183 (183.45, 183.46, 183.65–183.68), T204. Nachfolger: T206, T207.

## T206 — Eigentümer-Experiment auf skalierten Maschinentableaus (`T206-scaled-machine-run-joint-elimination-owner-experiment-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 Messung | Fester Zählermaschinen-Tableau (D^{(k)}_M(x)=1 ⇔ M akzeptiert nicht in 2^k Schritten), positives 1-in-3 mit ≤3 Vorkommen; 20/20 korrekt, 0 Verzweigungen; Tabelle T=4: 1547 Var, 1069 Klauseln, Rest 0; T=8: 4197/2903, 23–44; T=16: 10695/7401, 210–257; T=32: 26137/18091, 810–897; T=64: 61963/42893, 2364–2523; Kette T=64: 61963→45140 (T201)→11736 (T199)→11735 (T200)→2364 (T191)→0, 6.70 s | CLAIMED (NOT REPRODUCED; Programm nicht auf dem Server) | 3–25 | — | n.a. |
| §2(a) | Null Verzweigungen zu erwarten: deterministische Maschine, jede Tableauvariable Funktion eines Konstantfensters; Exact-One-Forcing vorwärts | BEWIESEN (elementar) | 34–37 | — | kurz |
| §2(b) | Rest/Variablen: 0.8% (T=8), 2.2% (16), 3.3% (32), 3.8% (64); Restwachstum je Verdopplung ×7, ×3.7, ×2.8 vs. Variablen ×2.7, ×2.5, ×2.4; ≈T^{1.5} im Messbereich | VERIFIED-Skript (aus berichteter Tabelle berechnet) | 38–42 | — | decide |
| §2(c) | Zähler x↦x+1 affin über ℤ/2^k: Darstellung O(1)-dimensional; Experiment detektiert das nicht; kein Beleg für universellen Diagonalisierer | BEWIESEN | 43–46 | — | kurz |
| §3 Vorhersage | "Universelle Maschine hat keine billige periodische Identifikationsstruktur" folgt aus Law 205.1 | WIDERLEGT (Eigentümerkorrektur §5: Law 205.1 betrifft entscheidungsrelevante Wirkung, nicht wiederkehrende Struktur) | 51–63, 86–88 | — | n.a. |
| §5 Erweiterung | Zweite Maschine (3 Zustände, zyklisches Band, nichtaffin): 24/24 korrekt; Variablen T=4/8/16: 4402/12824/33726; Wurzelübereinstimmung Nachbarschichten Zähler 72.7/88.7/94.6%, nichtaffin 88.5/94.9/97.6%; Verzweigungen 0–2, 20–28, 84–102 | CLAIMED (NOT REPRODUCED) | 73–84 | — | n.a. |
| Lemma 206.1 | Zeit-uniforme Kodierung + lokale shift-äquivariante Regeln: input-unabhängige Identifikationen f_struct periodisch (Periode 1) im Inneren, Schaltkreis poly(k,ρ,radius); gilt für jede Maschine | BEWIESEN (für beschränkte Runden) | 90–96 | — | kurz |
| Lemma 206.2 | Kosten liegen im Inhaltsteil f_cont; Law 205.1/207.1/207.2 beschränken f_cont/R | BEWIESEN (aus 205.1/207.1) | 98–101 | — | n.a. |
| Verzweigungen | Verzweigungen>0 zeigen Propagationsverlust der Pipeline bei nichtaffinen Gadgets, nicht semantische Komplexität (Kontrolle: Vorwärts-Unit-Propagation) | BEWIESEN (elementar); Kontrolle OFFEN | 103–106 | — | n.a. |

- Evidenz-Status: NOT REPRODUCED (Z. 5). I5: Graph-DB für Claude read-only (Z. 68).
- Vorgänger: T151, T191, T199–T202, T205. Nachfolger: T207.

## T207 — Minimaler Beobachtungsraum statt Zustandsraum (`T207-observation-space-decision-relevant-action-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | d_min=r_Q=dim span{Q∘F^i}; Konstruktion unter P=NP per CEGIS-Gauß (≤ r_Q+1 Gegenbeispiele je Ebene), B_Q ≤ poly(N,s_F,s_Q,r_Q); X^T mod p(X): Kosten O(r²log T); T_total ≤ poly+O(r_Q²log T); Skript 400 Abbildungen GF(2)/GF(3), N≤7, 0 Abw. | BEWIESEN (Konstruktion BEDINGT: P=NP); +Skript | 11–22, 5–7 | — | schwer |
| Korrektur | Raumschranke hinreichend, nicht notwendig; maßgeblich r_Q, nicht 2^S; Dimensionsschranke Law 205.1 nur für gleichmäßig, billig konstruierbare Darstellungen | BEWIESEN (Korrektur zu T204/T205) | 23–26 | — | n.a. |
| Lemma 207.1 | Q absorbierend, H_max größte endliche Erstakzeptanzzeit ⇒ r_Q ≥ H_max+1 (q_i(y_j)=[i≥j], dreieckig, voller Rang) | BEWIESEN (+Skript, 0 Verletzungen) | 30–37 | — | decide |
| Lemma 207.2 | Läuft Q(x_t)=0 für t<T, Q(x_T)≠0, so hat die Lauffolge lineare Komplexität ≥T+1, also r_Q ≥ T+1 | BEWIESEN | 39–43 | — | kurz |
| Folge für D_U | Globaler Beobachtungsraum r_Q ≥ T_2 (Maschinen, die bei Schritt B+1 akzeptieren); Formel kostet ≥ T_2²log T_2 | BEWIESEN | 45–48 | — | schwer |
| §3 | Lauf-lokal r_Q ≤1 (M_k lehnt ab), aber Einschränkung auf F-abgeschlossenes D braucht kleine induktive Invariante = unter P=NP durch Lemma 183.65 ausgeschlossen | BEDINGT (P=NP) | 52–62 | — | n.a. |
| §5 Exaktes Gesetz | r_Q = H_max+1 exakt (q_t−q_{t−1}=1_{τ=t}); Countdown-Darstellung φ=τ, φ∘F=max(0,φ−1); Intervallform Q(x_e)−Q(x_s)=Σ_{t=s}^{e−1}Δ_t (höchstens ein Term ≠0); T207-§1-Formel nur obere Schranke | BEWIESEN | 75–78 | — | kurz |
| Rest | Einziges verbleibendes Objekt: kompakte Invariante/Domäne für M_k's eigenen Lauf (OBL-Ω/(R*)) | OFFEN | 70 | — | n.a. |

- Vorgänger: T183 (183.64/65), T204, T205. Nachfolger: T218 (§2 verweist), T219, T223.

## T208 — Warum untere Schranken anderer Systeme nicht portieren (`T208-porting-lower-bounds-to-positive-1in3-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | Positives 1-in-3 NP-vollständig (Schaefer); lokale Reduktionen tragen Familien (random k-CNF, Tseitin mod p, PHP); Beweissystem-Schranken (PC: Buss–Grigoriev–Impagliazzo–Pitassi, Ben-Sasson–Impagliazzo; Res; CP random log n-CNF) übertragen sich | EXTERN (CITED, Standard) | 7–14 | — | n.a. |
| §2 | Schranke für System S sagt nichts über Algorithmen außerhalb; Cook–Reckhow; bekannte Schranken enden bei Res, PC, CP, Res(⊕), tiefenbeschränktem Res(lin); Frege, AC⁰[p]-Frege, Extended Frege offen (Lu–Santhanam–Tzameret 2025) | EXTERN / BEWIESEN (Cook–Reckhow) | 16–21 | — | n.a. |
| §3 | Eigene Gesetze (T147–T151, T199–T201): PC-Grad ≤3 (T150), Grad-2-Transfers (T151), F_2/F_3-Gauß, beschränkte Breite; Klassifikation, welches bekannte System sie simuliert: offen; vorgeschlagener Satz (Zielsatz): beschränkter Grad/Breite scheitert an Zufalls-CNF-Kodierungen | OFFEN (Zielsatz nicht bewiesen); Pang 2026 PREPRINT | 25–34 | — | n.a. |
| §5 Williams | P=NP ⇒ Circuit-SAT∈P ⇒ NEXP⊄P/poly; mit NEXP=EXP: EXP⊄P/poly; "nichts Neues" (relativierend auch: Σ_2EXP=EXP durch Padding + Kannan) | BEDINGT (P=NP) / EXTERN (CONFIRMED lt. Bericht) | 42–46 | — | n.a. |
| §6 Korrektur | P≠NP über Beweise verlangt superpolynomielle Schranke für jedes Cook–Reckhow-System; Korrektur: das gibt NP≠coNP, stärker als P≠NP (nicht notwendig, nur eine stärkere Route) | BEWIESEN (Korrektur; §2 umformuliert) | 48 | — | n.a. |

- Rücknahme: §2 Formulierung ("P≠NP braucht Schranke für jedes System") ersetzt (Z. 48). Takt: nur T_2 definiert das Ziel, T_1/T_3 fallen (Z. 40).
- Vorgänger: T147–T151, T199–T201. Nachfolger: T209–T213, T216.

## T209 — Matroid-/Schnitt-Konsolidierung für positives 1-in-3 (`T209-matroid-cut-consolidation-positive-1in3-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| I1 | z=x+1∈{±1}, A1≡0 (mod 3): positives 1-in-3 ⇔ Az=1 über F_3; Lösungen ↔ nirgends-null-Vektoren von ker[A|−1] mit z_0=±1; Finite-Field-Methode (Crapo–Rota): #SAT = (Zählung über charakteristisches Polynom) | BEWIESEN (+Skript 150 Instanzen, N≤9, 0 Abw.) | 10 | — | kurz |
| I2 | SAT ⇔ S_L∩S_R≠∅ mit S_L={A_Lz_L}, S_R={1−A_Rz_R} | BEWIESEN | 11 | — | kurz |
| I3 | Schnittdimension λ(L,R)=rk A_L+rk A_R−rk A=dim(im A_L∩im A_R); Schnitt leer oder Nebenklasse, |S_L∩S_R| ≤ 3^λ | BEWIESEN | 12 | formal/cutrank/CutRank.lean:delta_grassmann, rank_fromCols (verwandt: Rang-/Grassmann-Identität; I3 als Spaltenform nicht wörtlich) | kurz |
| I4 | Kompatibilitätsmatrix M_{u,v}=[A_Lu=1−A_Rv] disjunkte Vereinigung von Alle-Einsen-Blöcken; rank M=|S_L∩S_R| über jedem Körper | BEWIESEN | 13 | — | kurz |
| I5 | T ≤ poly(N,M)·min{2^{N−r₂},2^{r_C},3^{2b₃}} (obere Schranke; 2^{r_C}-Term stützt sich auf Carry-Darstellung vom 26.11., nicht rechecked) | BEWIESEN (obere Schranke); Teil EXTERN | 14–16 | — | n.a. |
| §2 Richtung | min{N−r₂,r_C,b₃}=O(log N) durch exakte Transformationen ⇒ P=NP; P≠NP braucht das Gegenteil für alle Algorithmen; Expander: alle Parameter Θ(N) (ETH: kein 2^{o(N)}; bestes X3SAT ≈1.098^N Wahlström) | BEWIESEN (logisch) / EXTERN (Literatur, nicht rechecked) | 20–28 | — | n.a. |
| Fail-fast | Meet-in-the-Middle auf Eigentümerinstanz 2³+2³ = Brute Force halbiert | VERIFIED-Skript | 28 | — | decide |

- Verdikt: OFFEN (Z. 35). GF(3)-blinde Instanz: 0 Boolesche Lösungen, χ_M(3)=0 (Z. 6).
- Vorgänger: T208, T138, T199. Nachfolger: T210, T213, T215, T221.

## T210 — Relationale Existenz für positives 1-in-3 (`T210-relational-existence-positive-1in3-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Tab 1 | SAT ⇔ R_1⋈…⋈R_M≠∅ mit R_j={100,010,001} (CQ/CSP) | BEWIESEN (Standard) | 9 | formal/exactone/ExactOneEquiv.lean:sat_iff_hom, hom_iff_cq (Hom/CQ-Form dieser Äquivalenz) | kurz |
| Tab 2 | W=U_L∩(1−U_R); Pushdown S'_L=S_L∩W, S'_R=S_R∩W; SAT ⇔ EXISTS(S'_L⋈S'_R); Gewinn nur Einschränkung der Aufzählung auf affines Urbild | BEWIESEN | 10, 15 | — | kurz |
| Tab 3 / §2 AGM | |Sol| ≤ 3^{ρ*} (Atserias–Grohe–Marx), ρ* ≥ N/3, also ≥ 3^{N/3} ≈ 1.442^N; schwächer als bestes X3SAT ≈1.098^N | BEWIESEN (AGM: PROVED lt. Bericht; Wahlström nicht rechecked) | 11, 19 | — | schwer |
| Tab 4 | Fano: 3Σx_i=7 ⇒ 0≡1 (mod 3); Semi-Join/Arc-Konsistenz erreicht Fixpunkt ohne Widerlegung | VERIFIED/CONFIRMED | 12 | — | decide |
| Tab 5 | Algebra und relationale Verarbeitung müssen in einem Optimierer laufen | CONFIRMED (T151 + Projektion) | 13 | — | n.a. |
| §2 Dichotomien | Grohe/Marx (submodulare Weite): Hardness-Hälften nur bedingt (P≠NP/ETH) | EXTERN (CITED) | 20–21 | — | n.a. |
| §3 | Allgemeine poly-Auswertung des kombinierten Optimierers würde P=NP beweisen; P≠NP braucht "kein Optimierer ist poly" | BEWIESEN (logisch) | 23–27 | — | n.a. |

- Verdikt OFFEN (Z. 33). Vorgänger: T209, T196, T151. Nachfolger: T211.

## T211 — FULL OUTER JOIN von XOR-SAT und AMO-2-SAT (`T211-full-outer-join-xor-amo-positive-1in3-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | Exact-One = XOR(x⊕y⊕z=1) ∧ AMO (drei 2-Klauseln ¬x∨¬y); vier Join-Zustände, FULL OUTER=A∪B; max(0,a+b−2^N) ≤ c ≤ min(a,b); A\B=∪_jE_j (E_j={x∈A:x_{C_j}=111}); #SAT=2^{N−r₂}−|∪E_j|; Bonferroni 1. Ordnung: max(0,|A|−Σ|E_j|) ≤ #SAT ≤ |A|−max|E_j|; Skript 600 Instanzen N≤12, 0 Abw. | BEWIESEN (+Skript) | 9–20 | — | kurz (decide für N≤3) |
| §1 Anti-Joins | Links-Anti-Join nicht leer: poly (Gauß); rechts: trivial (0∈B\A bei M≥1) | BEWIESEN (rechts: Korrektur "trivial") | 19–20, 39 | — | kurz |
| §2 | Grad 2: 1_{E_j}=x_ax_b; SAT ⇔ Π_j(1+x_{a_j}x_{b_j}) nicht ≡0 auf A; exakte Formel = Möbius-Summe #SAT=Σ_{X∈L}μ(0̂,X)|X|; b=|B| #P-vollständig (monotones #2-SAT, Valiant, nicht rechecked); Bonferroni-Schranke nur für M ≲ 4 positiv (113/600) | BEWIESEN (+Skript); Valiant EXTERN | 24–27 | — | n.a. |
| §3 | Schranken auf Zählung c können nie gegeneinander widersprechen; P≠NP braucht: kein poly-Algorithmus entscheidet Überdeckung von A durch codim-≤2-Unterräume E_j; Portierungsziel Res(⊕) (NOT REVIEWED) | BEWIESEN (Klassifikation) / EXTERN | 31–34 | — | n.a. |
| §5 Hunter–Worsley | |∩_{j∈J}E_j|=2^{N−r_J} oder 0; für jeden Spannbaum T des Überlappungsgraphen |∪E_i| ≤ Σ|E_i|−Σ_T|E_i∩E_j|; Exaktheit wenn E_i∩E_j⊆E_k auf Baumpfad; Kruskal-Maximalbaum exakt gdw irgendein exakter Baum existiert (α-azyklisch = T210-Yannakakis-Bedingung) | BEWIESEN (+Skripte tree_witness.py, tree_nontrivial.py) | 47–56 | — | schwer |
| §5 Unvollständigkeit | Drei paarweise überlappende, gemeinsam punktfreie Mengen erzwingen Dreieck: kein exakter Baum; Naiman–Wynn (NOT REVIEWED) | BEWIESEN (Beispiel) / EXTERN | 57–58 | — | decide |
| §5 Messung | N≤14: nichttriviale UNSAT (kein E_j=A) 185 Instanzen, 176 mit exaktem Baum: dim2 86/86, dim3 44/48, dim4 28/31, dim5 10/12, dim6 8/8 | VERIFIED-Skript (Evidenz, keine Extrapolation) | 64–72 | — | decide |
| Korrektur | Eigentümerinstanz: |A|=2, |E_{aef}|=2=|A|, UNSAT durch einen Rangcheck; kein Test des Überlappungsmechanismus | BEWIESEN (Korrektur) | 60–62 | — | decide |
| §6 | Zeugensystem (beschnittene E_j + Junction-Tree + Rangchecks): sound, poly-verifizierbar, unvollständig; Vollständigkeit mit poly Zeugen ⇒ NP=coNP | BEWIESEN (Klassifikation) | 76–79 | — | n.a. |

- Vorgänger: T208, T210. Nachfolger: T212, T213, T214, T223.

## T212 — Cross-System-Zeugen (`T212-cross-system-witnesses-cover-f2-colour-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 Quadr. Überdeckungszertifikat | Σ_{x∈A}(1−Σc_if_i)²=|A|−2cᵀv+cᵀGc, G_ij=|E_i∩E_j|, v_i=|E_i|; Wert 0 ⇒ UNSAT (sound); Gc=v immer lösbar; Residuum 0 ⇔ 1_A∈span{f_i} | BEWIESEN (+Skript witnesses.py) | 9–12 | — | kurz |
| §1 Fano | |A|=8, |E_i|=2, gemeinsamer Schnitt 1111111; Σf_i−6f_∩≡1 auf A; F_2-Zeuge ⊕f_i≡1 (jedes x verletzt ungerade viele Klauseln) | BEWIESEN / VERIFIED-Skript | 14–18 | — | decide |
| §1 Odd-Wheel | m mod 2 = Σ(b_ib_{i+1}+c_ic_{i+1})+Σa_i(b_{i−1}+b_{i+1}+a_{i+1}) über F_2 mit c_i=1+a_i+b_i; m=3..9 durch Brute Force (auch ohne One-Hot), symbolisch m≤100 vom Eigentümer behauptet | VERIFIED-Skript (m≤9); m≤100: CLAIMED | 20–23 | — | decide (m ≤ 9) |
| §2 | Gewichtete Überdeckung über ℝ nur mit E_i unvollständig (Fano braucht f_∩); mit allen Schnitten = Möbius-Summe (Gittergröße); F_2-Zeugen 1=⊕p_iq_i, q_i=x_ax_b: Nullstellensatz-Zertifikat Grad 2–3; Erfolg auf Rädern = reiner Paritätswiderspruch (Tseitin-Typ) | BEWIESEN (Klassifikation) | 27–35 | — | n.a. |
| Läufe | 160 Zufallsinstanzen, 98 Räder, 5 benannte Instanzen | CLAIMED (NOT REPRODUCED) | 3 | — | n.a. |
| §3 | Lauria–Nordström (CCC 2017): k-Färbung mit linearem NS/PC-Grad über jedem Körper; Größe exp(Ω(d²/n)) (Impagliazzo–Pudlák–Sgall); entscheidender Test, per-System | EXTERN (NOT REVIEWED, aus dem Gedächtnis) | 37–43 | — | n.a. |

- Verdikt: Vollständigkeit/poly-Größe für alle UNSAT nicht gezeigt; OFFEN (Z. 50). Vorgänger: T199, T211. Nachfolger: T213, T214.

## T213 — Minimale Überlappungsordnung (`T213-overlap-order-rank-degree-communication-bounds-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Rangkriterium | rank Ĝ_k=rank G_k ⇔ rationaler Überlappungszeuge der Ordnung ≤k existiert | BEWIESEN | 11 | — | kurz |
| Fano/GF(3)-blind | k_min^ℚ=2 (Rang 7/8 bei k=1, 8/8 bei k=2); GF(3)-blind k=1; über F_2 hat Fano k_min=1 | VERIFIED-Skript (kmin.out) | 12 | — | decide |
| Kosten | T_k ≤ poly(N,M,L_k), L_k ≤ Σ_{j≤k}C(M,j) ≤ M^k; Prüfen poly(N,M,s) | BEWIESEN | 13 | — | kurz |
| Gradportierung | k_min ≥ ⌈D_min/2⌉ | BEWIESEN nur über F_2; über ℚ GAP (reelle Parität-Grad bis dim A) | 14, 17–21 | — | n.a. |
| Kommunikation | R_min=|S_L∩S_R|, D^cc ≥ log₂|S_L∩S_R| (Mehlhorn–Schmidt Log-Rang); D^cc ≤ N+1, nie superpolynomiell | BEWIESEN | 15, 23–26 | — | schwer |
| §4 Messung | 2572 zufällige UNSAT, N≤12: k_min^{F_2}=1 in allen; k_min^ℚ=1 in 2568, =2 in 4 (dim A ≥3) | VERIFIED-Skript | 28–33 | — | decide |
| §5 | Obere Schranke poly(N,M,M^k); untere Schranke bei D_min^{F_2}=Ω(n) für Lauria–Nordström-Familien (aus dem Gedächtnis); exponentielle Schranke gegen diese Algorithmenfamilie, per Cook–Reckhow nicht P≠NP | BEDINGT/EXTERN (Eingabe NOT REVIEWED) | 35–41 | — | n.a. |

- Vorgänger: T211, T212. Nachfolger: T214, T223 (k_min^ℚ ≤ |S_Ω|).

## T214 — Residualschranke + Bahnteilbarkeit (`T214-residual-bound-plus-orbit-divisibility-witness-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Residualschranke | #SAT ≤ R(c)=|A|−2cᵀv+cᵀGc für jedes c; Minimum |A|−vᵀG⁺v (kleinste Quadrate) | BEWIESEN | 9–10 | — | kurz |
| Teilbarkeit | Für Graph mit Kante wirkt S₃ frei auf echten 3-Färbungen; T138-Kodierung bijektiv ⇒ #SAT ≡ 0 (mod 6) | BEWIESEN | 11–13 | — | kurz |
| Gemeinsamer Zeuge | R(c)<6 ⇒ UNSAT; allgemein Wertefenster W=[L,U]∩Restklassen | BEWIESEN (sound) | 14 | — | kurz |
| Zahlen | K₄: |A|=256, Ord1 768/13≈59.08, Ord2 192/43<6; K₅: 1024, 512/3≈170.67, 1024/201<6; K₆: 4096, 512, 2179/280≈7.78>6, Ord3 0 (exakte Überdeckung, 6692 Regionen) | VERIFIED-Skript (residual_mod6.py, k6_order3.py; Eigentümerzahlen exakt reproduziert) | 16–22 | — | decide |
| §2 | Mod 6 spart bei K₄/K₅ eine Ordnung, nicht bei K₆; Gewinn konstanter Faktor 6, keine Ordnungsänderung; Residuum Ordnung 2 wächst 4.47→5.09→7.78; Symmetrieinformation (freie Wirkung) nur bei symmetrischen Instanzen; #SAT mod p direkt ⊕P-/Mod_pP-hart; K_n triviale UNSAT-Instanzen | BEWIESEN (Bewertung) / EXTERN (Valiant–Vazirani/Toda) | 24–29 | — | n.a. |

- Vorgänger: T211, T213, T138. Nachfolger: T215, T216.

## T215 — Schranken vor dem Join; faktorisierte Profilzeugen (`T215-bounds-before-join-factorised-profile-witnesses-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Floor-Gesetz | C=Σ_kL(k)R(k), ganze L,R, L≤U_L, R≤U_R ⇒ C ≤ Σ_k⌊U_L(k)⌋⌊U_R(k)⌋; =0 wenn je Schlüssel eine Seite <1 | BEWIESEN | 9–12 | — | kurz |
| K₄-Diamant | gleiche Farbe: rechts 0; verschieden: links 8/9<1 → 0; C ≤ 0 | BEWIESEN als Arithmetik; Zahlen von Eigentümer/Agent nicht neu berechnet | 13–17 | — | decide |
| Profilklassen | C ≤ Σ_j|K_j|⌊U_L⌋⌊U_R⌋; Kosten = Anzahl Schlüsselklassen ≤ 3^w auf Schnittweite w | BEWIESEN | 18–19 | — | kurz |
| Faktorisiertes Gesetz | L(k)=ΠL_i(k_i), R(k)=ΠR_i(k_i) ⇒ C=Π_iΣ_{k_i}L_iR_i; ein Nullfaktor = UNSAT-Zeuge | BEWIESEN | 23–24 | — | kurz |
| Beispiel | ⟨L^{⊗m},R⊗L^{⊗(m−1)}⟩=0·5^{m−1}=0; Rang 2^m; Lösungen 3^m und 4·3^{m−1} (m=1..8 exakt) | VERIFIED-Skript (tensor.py) | 24–27 | — | decide |
| §3 | Beispiel = disjunkte Vereinigung unabhängiger Gadgets; exp. Rang nur durch Tensorieren; allgemein Tensornetz, Kontraktion exp(O(Baumweite)) (Markov–Shi, NOT REVIEWED; Olteanu–Závodný NOT REVIEWED) | BEWIESEN (Beispiel) / EXTERN | 30–39 | — | n.a. |
| §4 | Gemeinsamer Strukturparameter aller Methoden: Kontraktionsweite (linear auf Expandern) | OFFEN (pro Methode) | 41–46 | — | n.a. |

- Vorgänger: T209, T210, T211, T214. Nachfolger: T216, T219, T221.

## T216 — Interface-Separator-Zeuge (Interpolant) (`T216-interface-separator-witness-interpolation-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 Split/Separator | SAT(S∧E) ⇔ ∃k: L(k)∧R(k); UNSAT ⇔ π_kS∩π_kE=∅ ⇔ ∃h mit h=0 auf π_kS, h=1 auf π_kE (Craig-Interpolant); h=1_{π_kE} funktioniert immer — nur Größe zählt | BEWIESEN (ohne Skript) | 9–10 | — | kurz |
| CEGIS | h=⊕_{j≤d}a_jm_j: ≤d+1 Runden; Gegenbeispielsuche NP-Anfrage ⇒ poly(n,d) unter P=NP | BEWIESEN (Anzahl Runden); Kosten BEDINGT (P=NP) | 11–14 | — | kurz |
| §2 | d ≤ 2^w; auf Expandern w=Θ(N); unter P=NP hat h(k)=∃zE(k,z) poly-Schaltkreise | BEWIESEN / BEDINGT | 17–20 | — | n.a. |
| §3 | Monotone Separatoren: exponentielle Schranke (Clique–Färbung, Razborov, Alon–Boppana, Krajíček, Pudlák); Tardos' Funktion (Lovász θ) trennt in poly; Interpolationsbarriere (Mundici; Krajíček–Pudlák; Bonet–Pitassi–Raz) | EXTERN (NOT REVIEWED, aus dem Gedächtnis) | 22–30 | — | n.a. |
| §4 | Für D_U Interface-Separatoren poly unter P=NP; große d nur in der P=NP-Welt (T207-Muster) | BEDINGT; OFFEN | 32–37 | — | n.a. |

- Vorgänger: T207, T208, T215. Nachfolger: T219.

## T217 — Fourier-Gewichtsprofile = Nebenklassen-Gewichtsverteilung (`T217-fourier-weight-profiles-coset-weight-enumerator-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Fehlerzahl | Auf A={Ax≡1}: Σ_js_j=d·x, s_j∈{1,3}, 2E(x)=d·x−M; SAT ⇔ ∃x∈A: d·x=M | BEWIESEN (+Skript: 300 Instanzen, 0 Abw.; erster Lauf 86 Abw. durch Skriptfehler d_i=0, behoben) | 11, 5–7 | — | kurz |
| Fourier-Formel | C=[t^M]2^{−r}Σ_λ(−1)^{λ·b}Π_i(1+(−1)^{(λB)_i}t^{d_i}); T ≤ poly·2^{min(r,N−r)} ≤ poly·2^{N/2} (unbedingt, schwächer als bekannte X3SAT-Algorithmen) | BEWIESEN | 12–14 | — | schwer |
| Profile | C=2^{−r}Σ_jH_j[t^M]P_j(t), K ≤ Π_d(n_d+1) Profile, poly bei beschränkter Vorkommenszahl | BEWIESEN | 15 | — | schwer |
| Signierte Schranken | ℓ_j ≤ H_j ≤ u_j ⇒ C ≤ 2^{−r}(Σ_{a_j≥0}a_ju_j+Σ_{a_j<0}a_jℓ_j); Wert <1 ⇒ UNSAT | BEWIESEN | 16 | — | kurz |
| K_n | |A|=4^n; E=n_*+Σ_cC(n_c+n_*,2); 35/56/84=C(n+3,3) Profile; kein Profil mit E=0 für n≥4 | VERIFIED-Skript / BEWIESEN (CONFIRMED) | 17–20 | — | decide |
| §2 Identifikation | y=λB durchläuft Zeilenraum von B; H_j = partitioniertes Nebenklassen-signiertes Gewichtsspektrum; d-regulär: MacWilliams für die Nebenklasse, C=#{x∈A:wt(x)=M/d}; positives 1-in-3 (regulär) = Nebenklassen-Gewichtsproblem (NP-vollständig, Berlekamp–McEliece–van Tilborg, nicht rechecked); Gewichtsverteilung #P-hart | BEWIESEN (Identifikation); EXTERN (Komplexitätsaussagen) | 24–28 | — | n.a. |
| §3 | Delsarte-LP-Schranken instanzagnostisch, können SAT/UNSAT nicht trennen | EXTERN (NOT REVIEWED) | 33–34 | — | n.a. |

- Verdikt: OFFEN (instanzspezifische Schranken für H). Vorgänger: T211–T213, T215. Nachfolger: T223.

## T218 — Stream-Index, Zeitgraph, spektrale/Dirichlet-Formen (`T218-stream-index-time-graph-spectral-dirichlet-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 Stream | SAT-Zeuge = eine Adresse t; UNSAT-Intervallzeuge (s,e,j) mit q_j≡1 auf [s,e); R_j=|E_j|−#{t:t,t+1∈E_j}; Sprung t←max_{j:q_j(t)=1}J_j(t) sound, #Sprünge ≤ΣR_j (400 Instanzen, 0 Verletzungen) | BEWIESEN (+Skript) | 9–14 | — | kurz |
| §1 Zeitgraph | S_{k+1}=I₂⊗S_k+E₀₁⊗B_k; L_{k+1}=I₂⊗L_k+E₀₁⊗J; (S⊗A)^h=S^h⊗A^h; jeder Schnitt des Strahls hat Erreichbarkeitsrang 1; rank H=rank A | BEWIESEN | 15–19 | — | decide (kleine k) |
| §1 Spektral/Dirichlet | Pfad-Laplace λ_k=2−2cos(πk/T), λ₁~π²·2^{−2n²}; Minimalenergie Q(F^T(x₀))/T (T=4-Beispiel konsistent) | BEWIESEN | 20–21 | — | schwer |
| §2 Korrekturen | "P=NP ⇒ EXPTIME=E": E⊊EXP unbedingt (Hierarchie), also selbst P≠NP; korrektes Ziel P=NP ⇒ D_U∈DTIME(2^{O(n)}) = (B)/(W); rank H=rank A gibt keine Kompression; Spektral-/Dirichlet-Skalare = Reformulierung (qᵀL_Tq und T·E_min = D_U(x)); Stream-Sprünge = Backtracking fester Ordnung (ODD-Weite), Σ R_j ≥ max_j|E_j|/2^{ℓ_j} | WIDERLEGT (die genannte Implikation und "spectrum/energy do not help" später durch T220 zu weit); BEWIESEN (Rest) | 25–35 | — | n.a. |

- Rücknahme: "Spectrum/energy do not help" zu breit (T220 §1, akzeptiert).
- Vorgänger: T207 §5, T183 §43. Nachfolger: T219, T220, T221.

## T219 — Schwarzes-Loch-Analogien auf Korpusobjekte (`T219-black-hole-analogies-mapped-to-corpus-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Tabelle | Scheinhorizont ↔ induktive Invariante (I: x₀∈I, I(x)⇒I(F x), I∩Accept=∅; T183.65: unter P=NP keine Invariante der Größe ≤B); Penrose ↔ Schnittschranke #SAT ≤ Σ_kU_L(k)U_R(k) (T215); Holographie ↔ Interface-Separator h(k) (T216); No-Hair ↔ Beobachtungsquotient V_Q, r_Q=H_max+1 (T207); Ereignishorizont ↔ D_U(x)=Q(F^T x₀) (T218); Oberflächengravitation ↔ Spektrallücke λ₁~π²2^{−2n²} | Klassifikation (keine neue Aussage); physikalische Aussagen EXTERN (Eigentümer, NOT REVIEWED) | 7–14 | — | n.a. |
| Verdikt | Gesuchtes Objekt = lokal prüfbare Invariante; kompakte Existenz auf D_U-Diagonale = (B)/(W); unter P=NP ausgeschlossen (183.65) | OFFEN | 16–19 | — | n.a. |

- Vorgänger: T183.65, T207, T215, T216, T218. Nachfolger: T220.

## T220 — Duale Energieschranken: Potential (oben), Fluss (unten) (`T220-dual-energy-bounds-potential-flow-witnesses-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | Leitwert T je Kante, Randwerte u(x₀)=0, akzeptierende Enden 1: min_uE_T(u)=Q∈{0,1}; Kantenungleichung Tδ²≥2fδ−f²/T; Σf_ab(u_b−u_a)=I_Q; 2I_Q−Σf²/T ≤ Q ≤ E_T(u), beide angenommen (Thomson/Dirichlet); U<1 ⇒ Q=0, L>0 ⇒ Q=1 | BEWIESEN (kurze Beweise); Eigentümerlauf 1404 Fälle CLAIMED (NOT REPRODUCED) | 7–13, 3–5 | — | kurz |
| Korrektur zu T218 | "Spektrum/Energie helfen nicht" zu breit: approximative duale Schranken genügen als Zeugen | BEWIESEN (Korrektur akzeptiert) | 13 | — | n.a. |
| §2 | Flusszeuge (Akzeptseite) = succinct Tableau = (B) auf Akzeptseite; Potentialzeuge (Rejektseite): E_T(u)<1 ⇒ nahezu konstant auf Komponenten (Cauchy–Schwarz), kompakt = (approximative) induktive Invariante (Scheinhorizont); Dualität paart genau die zwei Zertifikatsfamilien aus T198 §3 | BEWIESEN (Klassifikation) | 15–22 | — | n.a. |
| Verdikt | Kompaktheitsverpflichtung = succinct Fluss/Potential der Größe 2^{o(n²)} = (B); unbedingt nicht-relativierend | OFFEN | 24–28 | — | n.a. |

- Vorgänger: T198, T218, T219. Nachfolger: T222, T225.

## T221 — Energie auf Ω; Universal-Blow-up × Kontraktionsweite (`T221-energy-on-omega-blowup-width-combination-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | E_Ω(x)=Σ_C(Σ_{v∈C}x_v−1)² ganzzahlig: SAT ⇔ min E_Ω=0, UNSAT ⇔ min E_Ω ≥1; Ω als Infrastruktur (Architekturkorrektur akzeptiert) | BEWIESEN | 9–10 | — | kurz |
| §2 Blow-up × T215 | Jede Basis B: tw(H_B) ≥ 2tw(G)+1 (zitiertes Theorem aus T174 §1, "Every Basis Sees the Blow-Up"); Kontraktions-, Junction-Tree-, faktorisierte-Join- und feste-Ordnung-Methoden auf Ω kosten ≥2^{Ω(tw(G))} für jede Basiswahl; D_U-Tableau tw(G)=Θ(min(Zeit,Raum)) | BEWIESEN (pro Methode) | 12–15 | formal/wstar/WStarLower.lean:wstar_eq_iff (+ tw_le_of_coeff_tw, wstar_le_two_tw_add_one; Blow-up tw ≤ 2k+1: wstar/Blowup.lean:twLe_blowup) für das zitierte T174-Theorem; die T221-Kombination selbst nicht formalisiert | schwer |
| Limit (T47) | Kubische bipartite Expander: Weite 2tw(G)+1=Ω(v), aber BFS-Färbung in O(v+|E|): Weiteschranke begrenzt Methoden, nicht das Problem | BEWIESEN (Kontrollbeispiel) | 16 | — | n.a. |
| §3 | Selbstvervollständigung muss nicht-weitenbasiert sein (algebraische Auslöschung T199 F_3, T212 F_2 einziger Mechanismus des Korpus); Rest = (B)/(W) | OFFEN | 18–23 | — | n.a. |

- Vorgänger: T174 §1, T215, T218–T220. Nachfolger: T222.

## T222 — Näherungspotential + Budget ⇒ exakte induktive Invariante (`T222-approximate-potential-to-exact-invariant-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| §1 | 2|δ| ≤ Tδ²+1/T (AM–GM), δ ≤ (e_t+1/T)/2=h(t+1)−h(t), h(t)=(B(t)+t/T)/2; R(t,x)=u−h monoton fallend; I={R≤0} enthält (0,x₀), F-abgeschlossen, schließt akzeptierende Enden aus: exakte induktive Invariante; Budgetform B(0)=0, B(T)<1, B(t+1)−B(t) ≥ Tδ² (lokale Π₁-Checks) | BEWIESEN (Zahlenbeispiel T=4, U=9/16: Arithmetik bestätigt) | 9–20 | — | kurz |
| §2 | Kompaktes Näherungspotential s_u + kompaktes Budget s_B ⇒ kompakte exakte Invariante O(s_u+s_B+log T); Näherungspotentiale nicht mächtiger; T183.65 gilt auch für Näherungspotentiale (unter P=NP) | BEWIESEN / BEDINGT (P=NP für Ausschluss) | 21–24 | — | schwer |
| §4 (ersetzt Budgetform) | h_b(t)=b+t/(2T), b∈[0,½); Intervalllänge max(0,δ−1/(2T)) ≤ (T/2)δ²; |∪J_vw| ≤ U/2 < ½, also gibt es b∈[0,½) in keinem J_vw; I_b={u ≤ h_b} exakte induktive Invariante; Wahl von b: ∃b∀Kanten (Σ₂), Bitlänge u-Werte+O(log T); Lauf 312/312 CLAIMED (NOT REPRODUCED), Beweis vollständig | BEWIESEN (Beweis); Lauf CLAIMED | 33–41 | — | kurz |
| Bingo | koopman–lucas-Periodendualität, 379 Synthesen (Eigentümer); nicht zugänglich | CLAIMED/EXTERN (NOT REVIEWED) | 29 | — | n.a. |
| Unbedingte Existenz | kompaktes u für ablehnende D_U-Instanzen = (B) Rejektseite | OFFEN | 24, 41 | — | n.a. |

- Ersetzung: Budgetform §1 durch "eine Konstante genügt" §4 (Z. 33 "supersedes").
- Vorgänger: T66, T183.65, T220. Nachfolger: T224, T225.

## T223 — Klauselprojektoren, Spektralpolynom, Überlappungsordnung (`T223-clause-projectors-spectral-polynomial-overlap-order-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Tab | P_j diagonal, idempotent, kommutierend, symmetrisch; P_Ω=ΠP_j; #SAT=rank P_Ω=tr P_Ω; rank eines Klauselprojektors 3·2^{N−3} (48 für N=7) | BEWIESEN | 13–14 | — | kurz |
| Tab | σ(H_Ω)⊆{0..M}; P_Ω=Π_{k=1}^M(I−H/k); nur auftretende Werte S: P_Ω=Π_{λ∈S}(I−H/λ) (Minimalpolynom) | BEWIESEN | 15–16 | — | kurz |
| Tab | Fano auf A: S={1,7}, rank 0; Vergleichsinstanz S={7}, rank 3 | Fano VERIFIED-Skript (spectral.py); Vergleichsinstanz CLAIMED (nicht geliefert) | 17 | — | decide |
| Tab | #SAT=Σa_ktr(H^k), tr(H^k)=Σ_{j_1..j_k}|E_{j_1}∩…∩E_{j_k}| auf A; Skript 0 Fehler | BEWIESEN (+Skript) | 18 | — | kurz |
| Tab | C ≤ C_Spektrum+poly(N,M)·M^r; C_Spektrum undefiniert | BEWIESEN (wie formuliert); C_Spektrum unklar | 19, 28 | — | n.a. |
| Tab | D_aX_{a⊕b}D_b=|a⟩⟨b|; 340 Matrixeinheiten für 1–4 Bit; Diagonale+Shifts erzeugen volle Matrixalgebra | BEWIESEN | 20 | — | decide |
| §2 | Auf A: p(h(x))=[h(x)=0]; UNSAT ⇒ 1=−Σ_{k=1}^r a_kh^k; k_min^ℚ ≤ |S_Ω| (T213-Gram-Kriterium; Skript 1500 Instanzen: k_ℚ>|S| nie; Fano |S|=2=k_ℚ); Identität nur wahr wenn supp(h)⊆S∪{0} (Π₁-Check "∀x∈A: h(x)∈S∪{0}"); sicheres S={1..M} ⇒ Grad M = Möbius-Summe | BEWIESEN (+Skript) | 24–28 | — | schwer |
| Größe |S| | Zufällig klein: UNSAT |S|=1: 847, 2: 105, 3: 4, 4: 6; Gesetz für |S|=O(1) auf D_U-Kodierungen nicht im Korpus; auf harten Familien nicht gemessen | VERIFIED-Skript (Evidenz); OFFEN | 29 | — | n.a. |
| §3 | Beweissystem (S, Π₁-Support-Check, Grad-|S|-Moment), sound, vollständig (S⊆{1..M}), Größe M^{|S|}; per System; kompaktes S auf Diagonale ausgeschlossen unter P=NP; asymptotische |S|-Schranke für D_U = (B) | BEWIESEN (Klassifikation); OFFEN | 33–35 | — | n.a. |

- Vorgänger: T211, T213, T214, T218, T221. Nachfolger: T228 (Chebyshev, außerhalb des Blocks).

## T224 — Periodische lineare Familie: Grad vs. Kosten (`T224-periodic-linear-family-degree-vs-cost-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Tab | A³=I (A²:(x₂⊕s,x₁⊕x₂)); F=A (n gerade), F=A² (n ungerade) ⇒ F^T=A für T=2^{n²} (2^{n²}≡1 mod 3 gdw n gerade); Q(F^Tx)=Parität von x; u(t,x)=Q(F^{T−t}x): δ≡0, E_T(u)=0, T222-Randbedingungen für x₀=0; Skript 24564 Kantenchecks (3·Σ_{n=2}^{12}2^n), 0 Verletzungen | BEWIESEN (+Skript) | 11–15, 5 | — | decide (n=2..12) |
| Tab | Reeller multilinearer Grad n, 2^n−1 Monome; F_2-Grad 1 (Walsh-Koeffizient −1/2 bei [n]) | BEWIESEN | 16 | — | kurz |
| Tab | Reelle Potentiale vom Grad <n in Schicht T−r: U ≥ (T/r)·2^{n−2} (Cauchy–Schwarz + Parseval), braucht F^r=A | BEWIESEN | 17 | — | schwer |
| Korrektur | U ≥ 2^{n²+n−3} nur für n gerade (r=1); für n ungerade r=2 (F²=A⁴=A): 2^{n²+n−4} | WIDERLEGT (Konstante korrigiert) | 18 | — | n.a. |
| Tab | C_Potential=O(n²) (t mod 3 aus n² Bit + ≤2 lineare Abbildungen) | BEWIESEN | 19 | — | kurz |
| §2 | Kontrollinstanz in P, kein Transfer (T47-Muster): Gradschranken begrenzen Methoden; "kleinster Grad eines Potentials mit U<1" ist kein Kostenmaß (eigener Vorschlag korrigiert); einziges darstellungsfreies Maß = Schaltkreisgröße (siehe Verweis T227, außerhalb des Blocks); D_U nicht linear-periodisch | BEWIESEN (Klassifikation); OFFEN (D_U) | 22–29 | — | n.a. |

- Rücknahme: eigener Messvorschlag aus T222/T223 ("Grad") zurückgenommen (Z. 23). Vorgänger: T222, T223. Nachfolger: T225, T227.

## T225 — Freie Darstellung, Operationskosten, gerichtete Energie ⇔ induktive Relation (`T225-free-representation-cost-directed-energy-invariant-2026-12-01.md`)

| ID | Aussage | Status | Zeile | Lean | Kandidat |
|---|---|---|---|---|---|
| Tab | u: V→ℚ, Darstellung frei; E_T quadratisch in den Werten, kein Gradlimit | BEWIESEN (Definition) | 11 | — | n.a. |
| Tab | Inneres Produkt: HHᵀ=2^nI, Rang 2^n; 2^n−1 Monome in x_iy_i; F_2-Grad 2, reeller Grad 2n; n AND+(n−1) XOR (31 für n=16); Skript n=1..6 | BEWIESEN (+Skript) | 12 | — | decide (n=1..6) |
| Tab | Grad, Termanzahl, Rang scheitern als isolierte Kostenmaße | BEWIESEN | 13 | — | n.a. |
| Tab | u=1−I: E_T^+(u)=0 ⇔ Succ(I)⊆I | BEWIESEN | 14 | — | kurz |
| Tab | Kompaktes gerichtetes Potential mit E^+<1 und beschränkter Bitlänge ⇔ kompakte induktive Relation (bis auf poly Overhead); ⇒ via T222 §4 mit |J_vw|=max(0,δ−1/(2T)) hängt nur von δ⁺ ab; Skript 2000/2000 Zufallsinstanzen | BEWIESEN (+Skript) | 15 | — | kurz |
| §2 | C(u)=Schaltkreisgröße+Verifikation; C_verif Π₁ (coNP), poly nur unter P=NP; Rejektseite von D_U: kleiner Schaltkreis I mit Succ(I)⊆I und Randbedingungen; unter P=NP auf Diagonale ausgeschlossen (183.65); unbedingt OFFEN, nicht-relativierend | BEDINGT (P=NP) / OFFEN | 18–22 | — | n.a. |
| Literatur | Forster 2001: Sign-Rang von IP 2^{Ω(n)}, dennoch lineare Schaltkreise | EXTERN (NOT REVIEWED) | 23 | — | n.a. |

- Vorgänger: T222, T224, T220. Nachfolger: T226 ff. (außerhalb des Blocks).

---

## Liste aller WIDERLEGT-/zurückgenommenen Aussagen im Block

- T183: Vorzeichen Z(x)=−L+Syz (T175, T182) → +L+Syz (Z. 10); Cor 183.4 "Syzygienkompression machtlos" zurückgenommen (Z. 107); Cor 183.5 abgeschwächt (Z. 111); §16 "equivalently" → "implies" (Z. 310); §41/Rem 6AD.66 "cannot come from" zurückgenommen (Z. 864); explizit gelistete Träger für D_U widerlegt (L183.10, Z. 188); K1 endlich widerlegt (Z. 276).
- T184 (durch T189 §1): "Farbseite sitzt exakt bei Q=3/4" nur für zusammenhängende Ausgabeinstanz, sonst (3/4)^m (Z. 95 vs. T189 Z. 32).
- T185 (durch T189 §1): (q).1 als Darstellungsgröße (nur Anzahl invarianter Relationen); (q).2 als "für alle n" (nur unendlich oft, nur explizite Tabellen); H3-Skopus; H4: gekoppelte Schatten nicht projektionserhaltend (Gegenbeispiel Z. 49–55).
- T186 (durch T189 §1/§6.1): Lemma K "L(x) ≥ 2^{Ω(n²)}" und "schließt nichtlineare Darstellungen aus" → nur "unendlich oft" und nur unbedingt explizit konstruierbare Darstellungen.
- T187: (S)-Substitution keine Kongruenz (Gegenbeispiel Diamant, Z. 29–32); Thm 187.1 Schranken müssen uniform sein; §4 Θ→O (T189 §6.2–6.3).
- T188: (1b) explizites Interface-Tupel als kleine Grenze widerlegt (Z. 30–31); (2) Single-Valuedness als Notwendigkeit widerlegt (T189 §6.4); (4) Überspringen für explizites Tableau widerlegt; (P1) für explizite Repräsentationen widerlegt (Z. 90–93); (6) "none" nur Listengesetze (T189 §6.5).
- T189: §4 "iff"→"if" (Z. 130).
- T191: Fill-in-Freiheit der Elimination unabhängiger Mengen widerlegt (Z. 51–56).
- T192: Thm 192.1 (Meyer-Muster) zurückgenommen (Z. 60–66); Behauptung "Route stützt sich auf vermutlich falsche Prämisse" zurückgenommen (Z. 74).
- T193: Äquivalenz mit (B) nur unter D(H)-Entscheidbarkeit (Z. 59–66, GAP).
- T194: R3 (Levin-Suche) REFUTED; R2, R10, Algebrisierung GAP/herabgestuft (Z. 68–71).
- T195: §6.5 Rankingfunktion REFUTED; §2 "any form", W3 "nur in dieser Form", W4, I1/I2, §6.4 GAP (Z. 123–128).
- T196: §2.1 "Boolean-functional quotient" widerlegt/korrigiert; §2.4 widerlegt; §2.5–2.7, 2.9 zurückgenommen/GAP; §8.3 Pauschalaussage widerlegt; §8.1, §8.2(a),(c) GAP (Z. 197–227).
- T197: "LP-Relaxierungen informationsfrei" nur für 3 verschiedene Variablen/Klausel (Z. 62–65); "Bethe-type" zurückgezogen; §3 T138-Kodierung korrigiert (Z. 66–68).
- T198: "stärkeres Beweissystem als T183" zurückgenommen (Z. 55).
- T199: Zeilenbasis-Test syntaktisch → N_eff; Eigentümer-1500-Instanzen-Behauptung zurückgenommen (Z. 5, 61).
- T200: "allgemeines F_3-CSP" eingeengt (Z. 58); "kein Korpusgesetz" nur Beobachtung (Z. 60).
- T201: Σk_i ≥ |A_0| nur im Kostenmodell (Z. 44–47).
- T202: "identisch mit T155 C1" zurückgenommen (Z. 66); Eltern-/Rang-Reparatur → Wurzelschaltkreis (Z. 53–64).
- T203: "verlässt PH / Zählquantor" zurückgenommen (Z. 72–75); Einbettung GAP (Z. 63–66).
- T204: 1a, 1d, 1e, 2a–2d GAPs (Z. 76–83).
- T205: Raum-Korollar widerlegt (Z. 102); (R*) "equivalent in difficulty" nur Reformulierung (Z. 107).
- T206: §3 Vorhersage zurückgenommen (Eigentümerkorrektur, Z. 86–88).
- T207: Korrektur zu T204/T205 (Raumschranke hinreichend, nicht notwendig; Z. 23–26).
- T208: §2 "Schranke für jedes Cook–Reckhow-System nötig" → stärkere Route NP≠coNP (Z. 48).
- T211: rechter Anti-Join trivial; b #P-hart; Eigentümerinstanz kein Test (Z. 39, 60–62).
- T213: Gradportierung nur über F_2 (Z. 17–21).
- T218: "P=NP ⇒ EXPTIME=E" ist selbst P≠NP; "spectrum/energy do not help" durch T220 zurückgenommen.
- T222: Budgetform durch Ein-Konstante-Form ersetzt (Z. 33).
- T224: Konstante 2^{n²+n−3} → 2^{n²+n−4} für ungerade n (Z. 18); eigener Grad-Messvorschlag zurückgenommen (Z. 23).

## DO-NOT-RE-ATTACK-Vermerke im Block

- Keine Vermerke mit dem Wortlaut "DO-NOT-RE-ATTACK" in T181–T225 (rg über alle 45 Dateien, 0 Treffer).
- Sinngemäß bindend: Eigentümer-Anweisung 2026-12-01 "Existenz eines kompakten Zertifikats nicht erneut untersuchen" (T198 Z. 7; wiederholt T202 Z. 7, T203 Z. 7); "T_1 und T_3 fallen, nur T_2 definiert das Ziel" (T208 Z. 40); T185: Untersuchung TERMINIERT (Z. 64–66), T186: TERMINATE (Z. 78), T187: TERMINATE (Z. 84), T192: Route TERMINIERT (Z. 74).

## Zählung (aus den Tabellenzeilen dieser Datei; Teilaussagen als eigene Zeilen)

- Berichte: 45 (T181–T225), je ein Bericht. T183 nur auf Schlüsselaussagen verdichtet (≈60 weitere Lemmata ungezählt).
- Zeilen gesamt 325: BEWIESEN 206 (+2 gemischte T183-Zeilen), BEDINGT 33, OFFEN 26, WIDERLEGT 21, VERIFIED-Skript 13 (+1 "VERIFIED"), EXTERN 13, CLAIMED 4, sonstige 8 (IMPL, Klassifikation, GAP, CONFIRMED, gemischt/Fano-Mischzeilen).
- Lean-formalisiert: 2 (T210 Tab. 1 via ExactOneEquiv.sat_iff_hom/hom_iff_cq; T221 §2 zitiertes T174-Theorem via WStarLower.wstar_eq_iff); 1 teilweise (T209 I3 ~ CutRank.delta_grassmann, nur verwandt). Kein T181–T225-eigener Satz ist sonst in formal/** enthalten (rg: keine Treffer zu Mal'tsev, Koopman, Berlekamp, Diamant, Fano, Überdeckung, Tension).
- Lean-Kandidat: decide 47, kurz 77, schwer 64, n.a. 137.
