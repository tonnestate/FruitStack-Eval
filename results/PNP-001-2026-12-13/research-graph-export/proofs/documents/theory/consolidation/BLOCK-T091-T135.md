# BLOCK T091-T135 — Konsolidierung (reine Bestandsaufnahme, 2026-12-05)

Nur Lesen/Zusammenfassen vorhandener Berichte. Keine neue Mathematik. Quellen: `/root/fruits/research/PNP-001/theory/T<N>-*.md` und `/root/contracts/T<N>-*.md` (T100, T105-T111, T113-T115 nur als Mandat). Zeilennummern = Zeilen der jeweils genannten Datei (bei Mehrzeilern: Startzeile; "~" = Abschnittsstart, Einzelzeile nicht separat gezählt).

Status-Legende (wie im Bericht, nie hochgestuft): `BEWIESEN-PI` = Bericht sagt PROVED bzw. VERIFIED mit Handbeweis des Berichtsautors (Claude/PI); unabhängige Prüfung nur dort, wo im Text vermerkt. `VSKRIPT` = nur Skript/Brute-Force/endliche Prüfung. `BEDINGT` / `WIDERLEGT` / `OFFEN` / `EXTERN` (fremde Behauptung, nicht selbst geprüft) / `CLAIMED`. "unklar" = Bericht nicht eindeutig.
Lean-Spalte: nur `formal/**` (rg-geprüft: Name existiert dort; Compile-Status wurde NICHT ausgeführt, nur laut Bericht "kein sorry"). Lean-Kandidat: `decide` / `kurz` / `schwer` / `n.a.`.
Namenskollisionen: zwei Dateien T93 (rank-degree / bingo), zwei T101 (L4-Bericht / Z6-Mandat; Z6-Check wurde als T104 abgelegt), zwei T117 (Bericht / Rang-Gesetz-Mandat), zwei T118 (Bericht / PIT-Mandat); "T110-Worker" heißt jetzt T116.

---

## T91 — Generator-width barrier (CHMY-Magnifikation) (`theory/T91-generator-width-barrier-2026-11-29.md`; Mandat `/root/contracts/T91-GENERATOR-WIDTH-BARRIER-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Sec.1 Claim | D eps-fooling aller ROBPs der Breite <= W (eps<1), m=min(N,floor(log2 W)): K=abs(supp D) >= (1-eps) 2^m, also s log(s+n)=Omega(min(N,log W)) | BEWIESEN-PI (elementar; Neuheit nicht geprüft) | 4,8-10 | — | kurz |
| Sec.2(4) | Skript prefix_rop.py: 500 Zufallsinstanzen, N<=10, 0 Verletzungen | VSKRIPT | 11 | — | n.a. |
| Sec.3 CHMY-Anwendung | s >= N^(0.505-o(1)) für T=N^1.01 hängt an versteckter Konstante c in W=exp(O(sqrt t log tq)) und an D mit Komplexität <= s | BEDINGT | 17-18, 33 | — | n.a. |
| Sec.4(b)/(c) | Prefix-Programm in der strukturspezifischen Klasse (nur die P_alpha einer Maschine)? kleinste Unterfamilie | OFFEN (INCOMPLETE) | 21-22 | — | n.a. |
| Sec.4(d) | Breite der P_alpha unter N^0.505: aus lokalen Quellen nicht beweisbar | OFFEN | 23 | — | n.a. |
| Sec.5 G1-Link | abs(supp H) >= (1-eps)W; strukturierte Menge muss Struktur jenseits Breite nutzen | BEDINGT | 25 | — | n.a. |
| CORRECTION (Codex Audit 4) | "log2 w = Theta(sqrt t log(tq))" aus Sec.3 ist REFUTED (Lemma 19 gibt nur Obergrenze) | WIDERLEGT | 33 | — | n.a. |
Schranken: K >= (1-eps)2^m, m=min(N,floor(log2 W)), eps<1 konstant (l.4). Barriere gilt nur, wenn Prefix-Programm in der zu täuschenden Klasse liegt (alle ROBPs Breite <= W); bei q ~ abs(P) Zuständen wird sie leer (l.17). Allgemein t=N^(1+delta): mu >= (1+delta)/2 - o(1) (l.18, bedingt).
Gegenbeispiele: EQ-zweier-Hälften als Enge-Beispiel scheitert (Breite 3 interleaved, l.23).
Korrekturen/Rücknahmen: Aussage Sec.3 "log2 w = Theta(...)" zurückgenommen (l.33, Audit 4, Snapshot f4dbd92).
Verweise: T84 (Alive-Prefix-Menge), T82, T83, T62 Sec.8, G1 (OBL-W-FG); CHMY TR20-103 Lemma 19/Cor 39/Thm 38 (EXTERN, lokal gelesen, Viola [42] nicht lokal).

## T92 — Joint affine gate elimination (OBL-W-C) (`theory/T92-joint-affine-elimination-2026-11-29.md`; Mandat `/root/contracts/T92-JOINT-AFFINE-ELIMINATION-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Sec.2(1)-(2) | Gate g_i=w_i^T x+c_i konstant gdw w_i^T U=0; alle k konstant gdw im U subset ker M; Verlust rank M <= k | BEWIESEN-PI (+ Skript 300 Instanzen, 0 Verletzungen) | 7-8 | — | kurz |
| Sec.2(3) | 2^(N-rank M) > K_t => V_f enthält g mit C(g)>t (Zählung) | BEWIESEN-PI | 9 | — | kurz |
| Korrektur 1 | "ein YES- und ein NO-Instanz überleben" nur BEDINGT auf C(f)<=s | BEDINGT | 22 | — | n.a. |
| Sec.4 | Kombination mit MS Remark 4.3 (Potential s+beta q+alpha I, Koeffizient 4): kein Mechanismus gefunden | OFFEN | 14-19 | — | n.a. |
| Sec.4(i) | Gegenbeispiel: nur disjunkte XOR-Paare affin => eta=1 für jede Menge | BEWIESEN-PI | 15 | — | n.a. |
Schranken: Verlust = rank M <= k; Verhältnis eta=k/rank M (nur rank M>=1; sonst eta:=+inf, l.22). Promise-Schritt trivial wenn s+O(t log t)<N (Mandat l.6).
Korrekturen: l.22-23 (Audit 4): CDJ-Aussagen auf exakte Quellsätze korrigiert (Thm 13 zwei Rewriting-Systeme; Obs 16 Nichtkonfluenz U2/B2); Satz "Barriere aus Quellen" zurückgenommen, nur "keine genannt".
Verweise: MS TR26-260 (Delta W<=10 Delta a, s_0>=4n-10d; EXTERN), CDJ arXiv 2602.17942 / 2604.23958 (EXTERN), T86 Sec.4.1, T129 Package C (Transfer: BARRIER).

## T93 (rank-degree) — Rank-Degree-Konstruktion und Gegenmodelle (`theory/T93-rank-degree-countermodels-2026-11-29.md`; Mandat `/root/contracts/T93-RANK-DEGREE-COUNTERMODELS-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Thm (owner) | V affin Kodim r, R_M|V Grad d, nicht 0 => abgelehnte Tabelle f in V mit Gewicht <= r+d, C(f)=O(h(1+n/log2(h+1))), h=r+d | BEWIESEN-PI | 3-4, 11-12 | — | kurz |
| Sec.4 corrected | J'_z(V)=codim V+nu(R_z|V), nu(P)=min{abs(x): P(x)=1} (Moebius); abgelehnte f=z xor y mit abs(y)<=J' | BEWIESEN-PI | 26 | — | kurz |
| Sec.4 | Korrekt-auf-YES => J'_z(V)=Omega_mu(s-C(z)-1), laufzeitunabhängig | BEWIESEN-PI | 28 | — | n.a. |
| Sec.4 REFUTED | "Gegenmodell 1 hat J_z=0 für z=Eins-Tabelle" mit J_z=codim+deg | WIDERLEGT | 27 | — | n.a. |
| Sec.5(b) | Punktindikator-Maschine (q=N+1 Zustände): J'>=N/2-o(N); uniform: NOT-FOUND | BEDINGT (nichtuniform) | 31, 39 | — | n.a. |
| Sec.5 Antwort | keine Struktur erzwingt r+nu unter c_mu s; Implikation "schnell => kleines J'" nicht aus Zeit beweisbar | OFFEN | 34, 39 | — | n.a. |
| Sec.3 Tabelle | N=6 Brute-Force über alle affinen V: min(codim+deg) Majorität 4/4/4, bent Q 2/2/2, parity 1, Punktindikator 6; codim+deg zentrumsunabhängig | VSKRIPT | 15-24 | — | decide |
| Sec.6 | Orakel-Modell: Aussage "jede Maschine hat (z,V) mit J'<c_mu s" ist FALSCH (Cor.17-Orakelmaschine, J'_0=Theta(s)) | BEDINGT (auf CHMY Cor 17, EXTERN) | 37 | — | n.a. |
Schranken: Blockteilung C(f)<=c1 h(1+n/log2(h+1)), max gates/(...)=4.73 für n<=39 (l.24, Skript); h=0 additive 1. c_mu=mu/(c1(mu+2)) untere (l.30). Zähl-Obergrenze (2mu/(1-mu)+o(1)) s (l.30).
Gegenbeispiele: Majorität (lineare Zeit, J>=floor(N/2)+1, Mandat l.5); bent Q=XOR x_{2i-1}x_{2i} (Mandat l.6); Punktindikator (l.31); Perfect-Decider (Cor 17) J'_0=Theta(s) (l.30).
Korrekturen: Zentrum-Behauptung mit deg zurückgenommen (Mandat l.12-14, Bericht l.27); J -> J' mit nu.
SAT/Zähl: N=6-Tabelle (l.17-24).
Verweise: T94 (D_s), T91, T95 E8, CHMY Cor 17/Rem 18/Lemma 19/Thm 3/15/47 (EXTERN).

## T93 (bingo) — Bingo-Rekonstruktion und ausgeführte Kompositionen (`theory/T93-bingo-reconstruction-2026-11-29.md`)
Lange Sammelnotiz (214 Zeilen), alle Punkte "CLAIMED, gleiche Modellfamilie, nicht unabhängig geprüft" (l.1); Skripte im Scratchpad (session-lokal, l.2). Zeilen sind Abschnittsstarts.
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| §1.1 GF(3)xbinär | Anzahl = #{u in {0,1}^d: Pivots in {0,1}}, d=n-rank_3(A); 600/600 gegen Brute Force | VSKRIPT | 10-11 | — | decide |
| §1.2 Syndrom-Schnitt | rank(M)=abs(U cap V)<=3^lambda; 3600 Schnitte, 14400 Rangchecks, 0 Abweichungen; UNSAT => M=0 | VSKRIPT (+Handbeweis) | 12-14 | — | kurz |
| §1.3 Koopman x Lucas | Periode p^ceil(log_p r), r=Nilpotenzindex; Hypothese Delta nilpotent wesentlich (Gegenbeispiel x->2x mod 3) | BEWIESEN-PI (+900/900) | 15-17 | — | kurz |
| §4 R1 | B-Negation => MCSP[n^2] in DTISP[N polylog N, polylog N]; Umkehrung gilt nicht | BEWIESEN-PI | 26 | — | n.a. |
| §5 Lemma SK | Zustand eine Funktion von u_N=Lx+c => k_u >= N-O(s log(n+s)) | BEWIESEN-PI (Skript 200 Maschinen) | ~40 | — | kurz |
| §6 Lemma D | sum d_i >= N-log2 abs(F_{n,s}) (Warning 1935); Neuheit: folklore [R] | BEWIESEN-PI | ~49 | — | kurz |
| §6 Thm AC | Rückkopplungstiefe l >= n/O(log n)-1 für S=poly(n) | BEWIESEN-PI | ~53 | — | schwer |
| §7 Degree-Rank-Lemma | Deckel: Methode kann nie mehr als ~N AND-Gatter zwingen (R_d(P_t)<=2^S) | BEWIESEN-PI | 59 | — | n.a. |
| §8 Kontrollklasse H_n | Eigenschaften §5-7 gelten für H_n in Streaming[poly,poly]; keine Superpoly-Zeit erzwingbar | BEWIESEN-PI (+Skript n=8) | 67 | — | n.a. |
| §9 Q-C | Short-Witness-Brute-Force = Wiederentdeckung T5 U3 (folklore); Korrektur: "für s=N^Omega(1) falsch" war falsch | BEWIESEN-PI / zurückgenommen | 73 | — | n.a. |
| §11 Algebrisierung von B | B scheitert relativ zu TQBF und dessen multilinearer Erweiterung A~ | BEWIESEN-PI (Skizze, NOT_REVIEWED) | 89 | — | n.a. |
| §12 SoI-Route | Kt-Version des restringierten SoI unbedingt falsch; pnKt-Version impliziert P!=NP | BEDINGT/OFFEN | 95 | — | n.a. |
| §13/§14 | Gemini-Fingerprint-Orakel durch Kernargument widerlegt; Z_T(beta) Gap-Faktor 8 | WIDERLEGT (Fingerprint) / BEWIESEN-PI (Gap) | 104-118 | — | n.a. |
| §16.1 | [ĥ]_m=HC_m über jedem Körper (a_S=0 für abs(S)<m); Skript m=3,4, 0 Abweichungen | BEWIESEN-PI + VSKRIPT | 127 | — | kurz |
| §16.2/16.3 | Matching-Kontrolle; P=NP => HC in VP => #HAM in FP/poly (offen, nicht aus P=NP bekannt) | BEDINGT | 127 | — | n.a. |
| §16 OpenAI-Schranke | L(m)>=exp(c (log m)^2/(loglog m)^2): in §16 UNVERIFIED, in §18 (l.213) als KORREKT gelesen (T120) | EXTERN | 131, 213 | — | n.a. |
Schranken: Lemma D: sum d_i >= N-log2 abs(F_{n,s}) = N-O(s log(n+s)); Thm AC: (S+1)^(l+1) >= N-O(s log(n+s)). Perioden: p^ceil(log_p(D_k+1)) (§1.3, l.16).
Gegenbeispiele: Delta nicht nilpotent x->2x mod 3 (l.15); Cheap-update b_{t+1}=b_t AND x_t (Grad t, ~l.57); Kt-SoI (§12 Test 1); Hankel-Rang-Kontrolle T66 Thm 10.4.
Korrekturen/Rücknahmen: §4 (l.25, owner): erste Fassung ersetzte B durch stärkeres Ziel; D_1=0-Fehler in koop3 (119 Verletzungen, korrigiert, l.17); §9 "s=N^Omega(1) falsch" zurückgenommen; Provenienz-Vermerk nach Merge T117; Fingerprint-Orakel nicht als Ergebnis gewertet.
Verweise: T117 (Merge von T93 §9-12), T119 (§17), T120 (§18), T66, T84, MMW Thm 1.2/1.3 (EXTERN).

## T94 — Minimaler Verschwindungsgrad D_s (`theory/T94-vanishing-degree-Ds-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Claim | D_s=Theta_mu(s) für s=N^mu, 0<mu<1 (L_s={x:C(x)<=s}) | BEWIESEN-PI (Konstanten nicht verfolgt; keine Neuheit) | 3, 13 | — | schwer |
| Untere Schranke | nu(P)=min{abs(x):P(x)=1}<=deg P; Punkt x mit abs(x)<=d, C(x)>s; C(x)<=c1 d(1+n/log2(d+1)) | BEWIESEN-PI | 5 | — | kurz |
| Obere Schranke | Monome Grad<=d übersteigen abs(L_s)<=2^{(2+o(1)) mu n s} bei a>(2+o(1))mu/(1-mu) | BEWIESEN-PI | 6 | — | schwer |
| Corollary | jede korrekt-auf-YES Maschine, die etwas ablehnt, hat deg R_M >= D_s=Omega_mu(s), laufzeitunabhängig; nu(R_M)=Omega_mu(s) | BEWIESEN-PI | 9 | — | n.a. |
| Brute-Force N<=10 | D(L_h)=h+1 (Gewichtsfamilie); B2-Familie n=3: s=0..3: D=1,1,3,5, s=4: keines | VSKRIPT | 11 | — | decide |
Schranken: Konstanten zwischen ~mu/(c1(mu+2)) und ~2mu/(1-mu) (l.7); gültig nur 0<mu<1-o(1); für s>=cN/n (Lupanov) L_s=alles, D_s=inf (l.7).
Verweise: T93 sec.2(b), T93 Sec.4; keine Zeitbindung (reine Gradaussage).

## T95 — Evasion-Ledger (`theory/T95-evasion-ledger-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| E1 | T76-Rekurrenz A_d(L)=O_d(S B^(4(d-1))): schwächste Annahme Triangularität (A3) | VERIFIED scoped (Audit 3) -> BEWIESEN-PI im Modell; Kosten UNKNOWN | 4-6 | — | n.a. |
| E2 | T84 Thm1/3: linearer Zustand S>=N; MT OFFEN; E'-Gadget (P8) schiebt Prädikatkosten in Transition (alpha=1, beta=O(1)) | VSKRIPT/BEDINGT | 7-10 | — | n.a. |
| E3 | T87 g>=N-S-tau_f(F); Orakelgatter: REFUTED im Orakelmodell | BEWIESEN-PI / WIDERLEGT (Orakel) | 11-13 | — | n.a. |
| E4 | T88 r>=(3N/k)^(1/3)-2; zustandsabhängige Updates REFUTED als Schranke (O(n^2) Bits) | BEWIESEN-PI im Modell / WIDERLEGT (allg.) | 14-16 | — | n.a. |
| E5 | T89 S(2vT+1)^2>=N; langreichweitige Verdrahtung: REFUTED im Modell | BEWIESEN-PI im Modell | 17-18 | — | n.a. |
| E6/E7 | T91 / T92 Einträge | siehe T91, T92 | 19-22 | — | n.a. |
| E8 | T93(korr.)/T94: Majorität, bent Q, Punktindikator widerlegen "schnell => kleines J" | WIDERLEGT (Inferenz) | 23-24 | — | n.a. |
| E9 | USCCL-Breitengesetz: Repräsentationsinvariante; K_{n,n}-Trennung zurückgenommen (6(2^n-1)=Theta(n)) | WIDERLEGT/zurückgenommen | 25-26 | — | n.a. |
| E10 | W-C-Potential MS: abs(C0)>=4n-10d treu wiedergegeben (Audit 4); Remark 4.3 = Behauptung der Autoren | EXTERN | 27-28 | — | n.a. |
| Gegenmodell (1) | (x_1+..+x_n)(y_1+..+y_n)=sum x_i y_j: mu fällt Theta(n) bei Kosten 1 (Regelanwendungen) / Theta(n) (instanziierte Größe) | VSKRIPT (exakt) | 33 | — | kurz |
| Gegenmodell (2)-(4) | FFT, Fermat x^q=x, Encoding-Moves | BEDINGT | 34-36 | — | n.a. |
| Restriktionen R1-R3 | mu Lipschitz bzgl. lokaler Rewrites; C(tau) zählt instanziierte Größe; Klasse unter Komposition additiv => dann nur Neuformulierung der Lipschitz-Bedingung | BEWIESEN-PI | 37 | — | n.a. |
| E11 (Zusatz) | Permanente u v^T: Witness-Rang C(n,k) (C(40,20)=137846528820), Kosten O(n) | VSKRIPT (T96) | 39-40 | — | kurz |
Schwächste Annahme je Eintrag: Zusammenfassung l.30. Verweise: T76 App. A/C, T84, T86 Sec.4.1, T87, T88, T89, T91-T96.

## T96 — Permanente mit proportionalen Spalten (`theory/T96-aggregation-equivalence-countermodel-2026-11-29.md`; Mandat `/root/contracts/T96-AGGREGATION-EQUIVALENCE-COUNTERMODEL-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| (1) | A=u v^T: per(A)=n! prod u_i prod v_j, O(n) Operationen | BEWIESEN-PI | 3 | — | kurz |
| (2) | Witness-Matrix am Schnitt nach k Zeilen hat Rang C(n,k) (skalierte Permutationsmatrix) | BEWIESEN-PI (Skript n=2..8, alle k) | 4, 10 | — | kurz |
| (3) | per(A)=(prod lambda_k)(prod m_j!) [z^m] prod_i sum_j u_ij z_j; Zustandsraum prod(m_j+1) | BEWIESEN-PI (+400 Zufallsfälle, 0 Verletzungen) | 6-7, 10 | — | kurz |
| Sec.4 (i)-(iii) | Blockiert als Kostenschranken: USCCL-Breitengesetz, T77/T80-Matrixrang, CJW-Brücke Nerode-Rang (nur für repräsentationserhaltende Algorithmen gültig) | BEWIESEN-PI (Einordnung) | 14-17, 19 | — | n.a. |
| Sec.4 (iv) | T84/T87-L4-Zählgesetz nicht berührt (Aggregat-Nerode, Raumgesetz) | CLAIMED | 18 | — | n.a. |
Zählgesetze: n=40, t=2, m=(20,20): K=441 gegen 2^40 (Mandat l.8; Verhältnis 2.4932e9). Kosten O(n t prod(m_j+1)).
Verweise: T95 E11, T97, T86, T87, T112 (Instruktionskosten), RustedDuck quotient.rs (T97).

## T97 — Implizite Rang-Rekonstruktion unter P=NP (`theory/T97-implicit-rank-reconstruction-2026-11-29.md`; Mandat `/root/contracts/T97-IMPLICIT-RANK-RECONSTRUCTION-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Sec.2 | Unter P=NP: M=M_{:,J}W^{-1}M_{I,:} in poly(m,r) Zeit konstruierbar; Guttman-Rangadditivität, det M_{I+a,J+b}=det W*S_ab | BEWIESEN-PI (VERIFIED) | 4-5 | — | schwer |
| Sec.3 | 147 Zufallsmatrizen F_p, p in {2,3,5}, bis 256x256: Runden = Rang, W stets invertierbar, 0 Verletzungen | VSKRIPT | 7 | — | decide |
| Sec.4 | Permanente: Schnitt-Ränge C(n,k) (n<=6 geprüft); "H => poly TT-Rang" scheitert am ersten Pfeil | BEWIESEN-PI (n<=6) / WIDERLEGT (Implikation) | 9-10, 24 | — | kurz |
| Sec.4 | poly Schnitt-Rang => Produktform | BEWIESEN-PI | 10, 24 | — | n.a. |
| Sec.4 über F(x) | OFFEN | OFFEN | 24 | — | n.a. |
| Sec.5 | RustedDuck-Modulkarte (Commit eae42d8, nur gelesen): quotient.rs = aggregationserhaltend; basis.rs = repräsentationserhaltend | CLAIMED | 13-23 | — | n.a. |
Schranke: Rekonstruktion poly(m, r, t_entry) mit r = Schnitt-Rang; für Permanente r=2^(Omega(m/log m)) (l.10).
Verweise: T96 sec.1(4) (H-Invarianz), T77 HAC-001, T74-T76, RustedDuck-Commit eae42d8.

## T98 — Witness-Selektor, IPS-Automatisierbarkeit unter H, Beweissuche (`theory/T98-witness-selector-proof-search-2026-11-29.md`; Mandat `/root/contracts/T98-WITNESS-SELECTOR-AND-PROOF-SEARCH-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| §0 Hrubes Thm 1 | alpha_n monotone 2-CNF, {alpha-hat} VNP-hart (VNP-komplett char!=2); Cor 2, Prop 3 | EXTERN (lokal gelesen TR15-067) | 6-7 | — | n.a. |
| §0 GP Thm 3.1 | IPS-LB auf Tautologie => VNP!=VP (nur diese Richtung) | EXTERN | 8 | — | n.a. |
| §0 S-T Thm 1.1 | VNP!=VP gdw kein poly IPS-Beweis von lb_IPS-CNF (Formeln nicht notwendig Tautologien) | EXTERN | 9 | — | n.a. |
| (A) Selektor | alpha-hat(x)=W-hat(...) bei Ein-Vorkommen-Bedingung S1 | BEDINGT (VP!=VNP; S1 für T52 UNVERIFIED -> Addendum) | 12-14, 23 | — | n.a. |
| (B) IPS unter H | PIT in P unter H; 'Zertifikat der Größe s' in NP => P => IPS automatisierbar | BEDINGT (H) | 16-17 | — | n.a. |
| (C) Beweissuche-Kette | G1 (EF/IPS-Beweis der Soundness von A), G2 (superpoly IPS-LB aus VP!=VNP) | OFFEN | 19-21 | — | n.a. |
| Addendum §1 | Exact-One-Gadgets: Konstanten (1,0,0,0) über 16 Belegungen; AND 13/9, NOT 6/4, OR 13/9, XOR 23/17, Volladdierer 55/42 Variablen/Klauseln; erschöpfend | VSKRIPT | 24-29 | — (ExactOneEquiv.lean formalisiert die Vier-Formen-Äquivalenz, nicht diese Gadgets) | decide |
| Addendum §1 Konvention | "x_i=1-b_i" (Owner) -> x_i=b_i mit c0=0,c1=1; nach T101 §2 weiter korrigiert | BEWIESEN-PI/korrigiert | 29 | — | n.a. |
| §5 (i) | f^=W^ mit injektiver Abbildung; W^ VNP-hart unbedingt; unter H VNP-komplett (char!=2) | BEDINGT (Hrubes) | 37 | — | n.a. |
| §5 (ii)/(iii) | Multilineare Erweiterung ist die falsche Arithmetisierung für VP/VNP->P/NP; CHEAP-ML als schwächste Zusatzeigenschaft | BEDINGT | 38-39 | — | n.a. |
| §6 | GGLST (arXiv 2610.33938), HLT (arXiv 2605.04544, Thm 18) gelesen auf Aussagenebene | EXTERN | 40-42 | — | n.a. |
Verweise: T52, T41, T99, T101 (korrigiert Addendum §1/§2), T102, T103, Raz TR03-067 (EXTERN, nicht gelesen), Hrubes TR15-067.

## T99 — Permanente als gewichtete 3-Färbungs-Zustandssumme (`theory/T99-permanent-in-colouring-system-2026-11-29.md`; Mandat `/root/contracts/T99-PERMANENT-IN-COLOURING-SYSTEM-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | Gadget-Faktor sum w(c_w)=1-c_u c_v auf allen 4 Eingaben | VSKRIPT | 6 | — | decide |
| §1 | n=2 volle Enumeration; n=3 nur faktorisierte Summe; Z_{G_n}=sum über unabhängige Mengen des Turmgraphen, Monome 7 (n=2), 34 (n=3)=sum_k C(n,k)^2 k!; Grad-n-Anteil=per(X) | VSKRIPT (n=2,3) | 6-8 | — | decide |
| §1 Lemma 6 | G_2: 258 Boolesche Lösungen = eigentliche 3-Färbungen | VSKRIPT | 9 | — | decide |
| allg. n | Identität prod(1-c_u c_v)=Indikator unabhängiger Mengen (Einzeiler Owner, nicht maschinell n>=4) | BEWIESEN-PI | 10 | — | kurz |
| §3(a) BBF | Orakel A mit P^A=(+)P^A und NP^A=EXP^A: Orakel-Evidenz nicht bestätigt | EXTERN | 16 | — | n.a. |
| §4 | Z in VP_F3 => per mod 3 in P/poly; "H => Z in VP" nicht gestützt | BEDINGT | 20 | — | n.a. |
Zählgesetz: Monome = sum_k C(n,k)^2 k! (Turm-Zahlen) (l.8). USCCL ~ n^2 vs Ryser 2^n poly(n): nicht maschinell geprüft (l.22).
Verweise: T96, T98, T100, T103, Manuskript v0.25 Lemma 6/(14)-(15), Burgisser TR06-113 (EXTERN).

## T100 — Owner-Mandat + PI-Checks (nur Mandat) (`/root/contracts/T100-OWNER-INTEGRATED-MANDATE-AND-PI-CHECK-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| P1 | per_n(X)=2^(n^2) f^_n(X,1/2*1), f_n=[Y Permutationsmatrix, Y<=X], char!=2 (n=2,3) | VSKRIPT; später widerlegt (T106 Korrekturnotiz) | 5 | — | decide |
| P2 | Konstanten in syntaktisch multilineare Formel; L_ML(f^_n)>=n^{Omega(log n)} (Raz) | BEDINGT (Raz EXTERN) | 6 | — | n.a. |
| P3 | Übertragung auf Exact-One-Selektor: Lücke (Obligation L4) | OFFEN | 7 | — | n.a. |
| P4 | Gadget Z_{G_n}=partielle Permanente per*_n (7, 34 Monome=Turmzahlen); Gewichte -1,0,1 verhindern Parsimonie | VSKRIPT + Handbeweis | 8 | — | decide |
| P5 | Über F3: UBIT_2(x)=-x(x-1)=1-(x-2)^2, chi=(x-2)^2; nur für p=3 | BEWIESEN-PI | 9 | — | decide |
| P6 | Kanonisches Witness-Blackbox-Orakel: Q>=abs(U)-1=2^m-1 (Nadel-Argument), nur Black-Box | BEWIESEN-PI | 10 | — | n.a. |
| P7 | Z_E in VNP nur falls k=poly, W_X poly-groß; Domänenproblem F3^k | BEDINGT | 11 | — | n.a. |
Korrektur: P1-Identität ist laut T106 Korrekturnotiz (Pkt. 2) für den Booleschen Matching-Indikator FALSCH (n=2: 1/2 statt Indikator); f_n nirgends definiert; aus Beweiskette entfernt (siehe T106).
Verweise: T98, T99, T101, T103, T106, EGLT TR25-080 (Thm 64/Cor 65/Lemma 66 existieren in arXiv v1 nicht, T103 §C).

## T101 (L4) — Ein-Vorkommen / Selektor-Funktion (`theory/T101-L4-one-occurrence-and-selector-fn-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | "T52 => Ein-Vorkommen" ist FALSCH (direkter Compile von AND(x0,x1), AND(NOT x0,x1): x0 in 3 Klauseln) | WIDERLEGT | 5 | — | decide |
| §1 | Entry-Gadget-Compile: jede externe Eingabe in genau 1 Klausel; Volladdierer 55 Var/45 Klauseln eindeutige Erweiterung auf allen 8 Eingaben | VSKRIPT (endlich) | 6 | — | decide |
| §2 Konvention | x_k=b_k (ids x_k=2k, xbar_k=2k+1); korrigiert T98 Addendum §1: (a) "c0/c1 vertauscht => 1-b" FALSCH, (b) Ids "größer" nur hinreichend, (c) Abschlussausgabe zurückgezogen | BEWIESEN-PI | 8-9 | — | n.a. |
| §3 P3 | f_n(X,Y)=[Y Perm.-Matrix, Y<=X] als variableninjektive Einschränkung: n=2 135/111, jedes der 8 Bits in 1 Klausel, alle 2^8 Eingaben; n=3 425/347, 3000 Zufall + 3072 Paare | VSKRIPT (n=3 partiell) | 11-12 | — | decide |
| §3 | Index-Bit-Format nur BEDINGT (Gadget-Argument unverändert, nicht neu gelaufen) | BEDINGT | 12 | — | n.a. |
Verweise: T98 Addendum, T106 (ersetzt P3 für die Entscheidungsfunktion), T52.

## T101 (Z6-Mandat) — Z/6 als gemeinsamer Ring (`/root/contracts/T101-MOD6-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| C1 | Thm 1 über Z6 = Thm 1 über F3 (mod 2 trägt nichts bei); K4-Instanz Boolean-UNSAT, mod 2 affin lösbar, mod 3 nicht | BEWIESEN-PI | 3 | — | decide |
| C2 | tw(H_B6)>=tw(H_B3)>=2tw+1 (Breite Z6) | BEDINGT (Definition H_B) | 4 | — | n.a. |
| C3 | BBR-Grad: symmetrisches P, max n mit P(s)!=0: deg1..5 mod2 1,2,3,4,5; mod3 2,2,6,7,8; mod6 5,8,27,36,53 | VSKRIPT (symmetrisch) | 5 | — | decide |
| C4 | Violationsindikatoren Grad<=3; P6 hat Grad O(sqrt m), =0 gdw F_E(x)=1; keine Größenreduktion | BEDINGT | 6 | — | n.a. |
| C5 | per_6(X)=3 det(X)+4 per(X) über Z6; VP_{Z6}=VP_{F2} x VP_{F3} | BEWIESEN-PI | 7 | — | kurz |
Verweise: T104 (Prüfung), T105, T106 R4.

## T102 — Theorem 12 vs HLT Thm 18 (`theory/T102-theorem12-vs-HLT-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Verdict 1/2 | Thm 12 => Thm 18? NEIN; Thm 18 => Thm 12? NEIN (keine Reduktion bekannt, kein Gegenmodell) | OFFEN (NOT-IMPLIED) | 6-7 | — | n.a. |
| Verdict 3 | gemeinsam: roABP-IPS_LIN, alle Körper/Ordnungen, Selektor-Order-Lift, PR18-Tiling | BEDINGT (HLT EXTERN) | 8 | — | n.a. |
| Verdict 5 | NS-Grad-Lifting gibt roABP-IPS_LIN-Schranke für jede poly-CNF mit linearem NS-Grad (Sokolov, [Sok26] nicht gelesen) | EXTERN | 10 | — | n.a. |
Schranken: Thm 12 = 2^{Omega(n)} (n=#Knoten); HLT 2^{N^{Omega(1)}} (l.8). Verweise: HLT arXiv 2605.04544, lab/acc0-level3/THEOREM-12.md.

## T103 — Hrubes Thm 7 und EGLT-Übersetzung (`theory/T103-hrubes-thm7-and-EGLT-translation-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| A.1 | Q_B(lambda)=prod(z_i-2)^2 ist Indikator "alle z_i Boolesch" auf F3^k, auf dem Würfel identisch 1: Domänenunterschied zu Hrubes Thm 7 | VSKRIPT | 7 | — | decide |
| A.3 | C(Z_{G_n})=O(C(alpha-hat_{R_n}) n^4) (Lemma 5(i)); falls VP!=VNP (char!=2) ist {alpha-hat_{R_n}} hart | BEDINGT | 9 | — | n.a. |
| Verdict A | Thm 7 gibt keine Härte von Z_E | BEWIESEN-PI | 10 | — | n.a. |
| C | EGLT (arXiv 2506.17210) Cor 60 braucht nicht-multilineare konstant-tiefe IPS-LB; haben wir nicht | BEDINGT | 13-16 | — | n.a. |
| C (P5) | über F3: UBIT_2(x)=2x(x-1)=1-(x-2)^2; UBIT_0+UBIT_1=(x-2)^2 | VSKRIPT | 15 | — | decide |
Hinweis: "Thm 64, Cor 65, Lemma 66" des Mandats existieren in arXiv v1 nicht (l.12). Verweise: T99, T100 P5, T98.

## T104 — MOD6 / BBR und Thm 1 über Z6 (`theory/T104-mod6-bbr-and-thm1-over-Z6-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| (a) BBR Thm 2.1/2.2 | MOD_m-Grad von OR_N: O(N^{1/r}), r=#verschiedene Primteiler; symmetrisch Omega(N^{1/r}) | EXTERN (BBR lokal gelesen, Sec. 3-4 nicht) | 4-5 | — | n.a. |
| (a) | Primzahlpotenz: ceil(N/(p-1)) (Smolensky) | EXTERN | 6 | — | n.a. |
| (b) | Razborov/Smolensky, Beigel-Tarui, Williams aus Erinnerung | EXTERN | 8-9 | — | n.a. |
| (c) | Thm 1 über Z6: alle Teilmengen n=4 (16), n=5 (1024), 400 Zufall n=6: Boolean-SAT = F3-Kriterium = Z6-Kriterium; mod 2 allein auf 549 UNSAT-Instanzen erfüllt | VSKRIPT | 11 | — | decide |
Verweise: Z6-Mandat T101 (Namenskollision), T105.

## T105 — Blinde Kerne bei 6 Variablen (Mandat `/root/contracts/T105-BLINDCORE-SIX-AND-PRIME-COUPLING-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| V1 | n=3,4,5: 0 blinde Mengen; n=6: 1350 blinde, 900 minimale Klauselmengen (alle Teilmengen der C(n,3) positiven Exact-One-Klauseln) | VSKRIPT | 3 | — | decide |
| V2 | 5-Klausel-System: Boolean-UNSAT, F3-Lösung (0,0,2,2,2,1), Z6-Lösung (3,3,5,5,5,1) | VSKRIPT | 4 | — | decide |
| V3 | A z=1 lösbar mod 6 gdw mod 3 (CRT) | BEWIESEN-PI | 5 | — | kurz |
| V4 | x^2=x mod 6 hat Lösungen {0,1,3,4} | VSKRIPT | 6 | — | decide |
| V5 | Kein Gleichungssystem über Z6 (mit Hilfsvariablen) hat Projektionsmenge exakt {0,1}: Produktmenge S2 x S3 | BEWIESEN-PI | 7 | — | kurz |
Caveat: "6 Variablen" und "Modulus 6" sind verschiedene Größen, kein struktureller Zusammenhang (l.9). Keine Härte-Aussage (l.10). Offen: Größengesetz erster blinder Kern pro Klauselarität (l.11).

## T106 — Direkte Einschränkung der Exact-One-Entscheidungsfunktion (Mandat `/root/contracts/T106-DIRECT-DECISION-RESTRICTION-AND-ML-BOUND-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| R1 | D_V eingeschränkt = I_n(b)=[supp(b) unabhängig im Turmgraph]; Brute-Force n=2,3 alle b | BEWIESEN-PI + VSKRIPT | 3 | — | decide |
| Caveat-1 | Fixing-Klausel (x_i+c0+c1=1, c0=0,c1=1) kodiert b_i NICHT; korrekt: zwei verschiedene erzwungene Nullvariablen | WIDERLEGT (Formulierung)/korrigiert | 4 | — | n.a. |
| R2 | prod(1+X_i) I-hat_n(X/(1+X))=per*_n(X); divisionsfreie Transformation, Größe O(M*L) | BEWIESEN-PI + VSKRIPT (n=2,3) | 5 | — | kurz |
| R3 | L_ML(D-hat_V)>=n^{Omega(log n)} über Raz; Grad-n-Anteil per Interpolation | BEDINGT (Raz TR03-067 Thm 1, EXTERN) | 6 | — | n.a. |
| R4 | Z6: Reduktion mod 2/3 überträgt die Schranke (CRT) | BEWIESEN-PI | 7 | — | kurz |
| Korrekturnotiz | Identität per_n=2^(n^2) f^_n(X,1/2) gehört nicht zur Kette (falsch für Indikator "perfektes Matching") | WIDERLEGT | 16 | — | n.a. |
Geltungsbereich: nur syntaktisch multilineare Formeln für die multilineare Erweiterung; keine Aussage über allgemeine Schaltkreise/VP/VNP/P!=NP (l.10, 17). Neuheit (Hrubes TR15-067) ungeprüft; Lean nicht begonnen (l.12).

## T107 — Minimum Affine Blindness Law (MABL) (Mandat `/root/contracts/T107-MINIMUM-AFFINE-BLINDNESS-LAW-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Gesetz | B(1,m)=inf; B(2,m)=inf (m gerade), 3 (m ungerade); gcd(k,m)=1, k>=2: k+1; k=3, 3 teilt m: 6; k>=4, gcd(k,m)>1: k+2 | BEWIESEN-PI (L1-L5; L6 Skript) | 3, 5-9 | — | schwer |
| L1 | n=k+1: gcd(k,m)=1 => B=k+1; gcd>1 => B>=k+2 | BEWIESEN-PI | 5 | — | kurz |
| L2 | n=k+2: Klausel = Kante des Komplementgraphen, System z_u+z_v=T-1 | BEWIESEN-PI | 6 | — | kurz |
| L3 | k>=4: G=Dreieck+K_{l,r}; B(k,m)<=k+2 für jedes m; k=4 Beispiel z=(1,1,1,4,-2,-2) | BEWIESEN-PI | 7 | — | decide |
| L4 | k=3: ganzzahlige Lösung (-1,-1,1,1,1,3); B(3,m)=6 für 3 teilt m (aus B(k,m)>=B(k,d)) | BEWIESEN-PI | 8 | — | kurz |
| L6 | 20 Fälle (k,m) erschöpfend gegen Gesetz: 0 Abweichungen (B(3,3)=B(3,6)=B(3,9)=6, B(4,2)=B(4,4)=B(4,6)=6, B(5,5)=7) | VSKRIPT | 10 | — | decide |
Korrekturen: Owner-Tabellenzeile k=2 "Modulo 3: keine blinden Formeln" FALSCH, B(2,3)=3 (Dreieck, z=2) (l.12); Id T106 -> T107 (l.13); "6 nicht vom Ring verursacht" jetzt für 3|m bewiesen (l.14).
Grenzen: Klassifikation aller minimalen Kerne nicht erledigt; keine Kostenaussage (l.16).

## T108 — MABL-Klassifikation (Mandat `/root/contracts/T108-MABL-CLASSIFICATION-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| D1 | n=k+2: System z_u+z_v=c, c=T-1; Komponenten bipartit (l,r) bzw. nichtbipartit | BEWIESEN-PI | 4 | — | kurz |
| D2(a) | alle Komponenten bipartit: lösbar mod m gdw gcd(m,R-1,delta_1..delta_t)=1 | BEWIESEN-PI (Brute Force n=6: 0 Abweichungen, 2^15 Familien) | 6, 8 | — | schwer |
| D2(b) | nichtbipartite Komponente: m=2^e m': Teil mod m' gcd(m',S+2R-2,delta_j)=1; 2-Teil Fallunterscheidung e=0/1/>=2 | BEWIESEN-PI (Fallbuchhaltung nur numerisch, nicht Lean) | 7-8 | — | schwer |
| D3 | k=4,n=6: blind/minimal m=2: 70/60, 3: 26324/171, 4: 60/60, 5: 26324/171, 6: 70/60, 8: 60/60, 9: 26324/171, 12: 60/60 | VSKRIPT | 9 | — | decide |
| D4 | zusätzliche 10 = zwei disjunkte Dreiecke; nicht minimal | BEWIESEN-PI + Enumeration | 10 | — | decide |
| D5 | minimale Kerne k=4,n=6: Dreieck+P3 (60 beschriftet, alle m); ungerade m: 3K_2 (15), D(2,2) (90), K_{1,5} (6): 60+15+90+6=171 | VSKRIPT | 11 | — | decide |
| D6 | k=5,n=7: m=2,3,4: 882 minimale Kerne, m=5: 875 | VSKRIPT | 12 | — | decide |
| D7 | Modulare Spektren; SNF-Kriterium gcd(d_i,m) teilt b'_i (Standard) | VSKRIPT / EXTERN (Standard) | 13 | — | n.a. |
Offen: allgemeine Zählformeln, d>=3-Hypergraphen, k=6,7,8-Klassifikation, Literatur (l.15-19). Keine Kostenaussage.

## T109 — MAOCL: Vier-Familien-Klassifikation (Mandat `/root/contracts/T109-MAOCL-FOUR-FAMILY-CLASSIFICATION-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Statement | n=k+2: jeder minimale blinde Kern hat Komplementgraph in I Stern K_{1,n-1} (gcd(m,k)=1), II Doppelstern D(a,b), a,b>=2 (gcd(m,a,b)=1), III Sternwald c>=3 (gcd(m,c-1,s_1-1..s_c-1)=1), IV K3+K_{1,s}, s=k-2 (gcd(m,3,k)=1) | BEWIESEN-PI (Worker-Handbeweis, unabh. Prüfung offen) | 2, 17-21 | — | schwer |
| M1 | erschöpfend bis Isomorphie n=6,7,8 (nauty-geng 122/888/11302): 4,4,7 Klassen; n=9 (262322 Graphen): 8 Klassen | VSKRIPT | 4, 15 | — | decide |
| M2 | gcd-Bedingungen = Kriterium D2 für m=2..40 | VSKRIPT | 5 | — | decide |
| M3 | Zählformeln n!/abs(Aut): n=6: 6+90+15+60=171; n=7: 7+420+315+140=882; n=8: 5153; geprüft n=6..9 | VSKRIPT | 6-7 | — | decide |
| M4 | C_blind(4,m)=70 für m=2 mod 4, 60 für m=0 mod 4 | VSKRIPT | 8 | — | decide |
| M5 | Beweis des Owners nur Skizze (Zyklen >=5, Durchmesser >=5), universell offen | OFFEN | 9 | — | schwer |
Korrektur (l.18): "für alle n>=4" FALSCH: bei n=5 liegen Bull und C5 außerhalb der Familien; Satz gilt für n>=6 (k>=4). Klassenzahl n>=6: p(n)-p(n-1): 4,4,7,8 (n=6..9 erschöpfend), 12,14,21 (n=10,11,12, Familien gebaut) (l.19).
Verweise: T107, T108, T110 (Zählung), T116 (Worker-Beweis, ehem. "T110").

## T110 — Arithmetisches Hindernis-Spektrum (Mandat `/root/contracts/T110-ARITHMETIC-OBSTRUCTION-SPECTRUM-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| S1 | A*1=k*1; gcd(k,m)=1 => z=k^{-1}*1 löst A z=1 mod m für jedes positive k-näre System; nur Primteiler von k hindern | BEWIESEN-PI (+2063 Zufallsfälle, 0 Verletzungen) | 2 | — | kurz |
| S2 | Spektrum = Vereinigung über Primteiler von k von Schwellen h_p (SNF, Standard) | BEWIESEN-PI (Standard) | 3 | — | n.a. |
| S3 | Delta(H) teilt k für alle vier Familien; minimale Kerne bei n=k+2 hängen nur an rad(m) | BEDINGT (Klassifikation, n=6..9 erschöpfend) | 4 | — | n.a. |
| S4 | Zählformeln k=4..10, m=6: (60,1),(882,4),(2520,1),(32895,8),(188580,6),(1615185,10),(12227787,14) | VSKRIPT / BEDINGT (n=10..12 nur Formel) | 5 | — | decide |
| S5 | Primpotenz-Sensitivität bei größeren n nicht gefunden (Zufallssuche) | OFFEN -> von T111 ersetzt | 6, 17 | — | n.a. |
| P1 | Owner-Beweis der Vier-Familien stimmt strukturell mit Worker-Beweis und geng n=4..9 überein; Text braucht unabh. Prüfung und Lean | BEWIESEN-PI (Prüfung offen) | 12-13 | — | schwer |
| P2 | n=4 (k=2): nur K_{1,3}; n=5 (k=3): vier Klassen K_{1,4}, K3+K2, C5, Bull | VSKRIPT | 14 | — | decide |
| P3 | I(n)=p(n)-p(n-1); 4,4,7,8,12,14,21 für n=6..12 | BEWIESEN-PI/VSKRIPT | 15 | — | kurz |
| P4 | Unfiltrierte beschriftete Summen k=4..10: 171, 882, 5153, 32895, 224185, 1660406, 13183479 | VSKRIPT | 16 | — | decide |
Korrektur: S5 durch T111 (V7) überholt.

## T111 — Primpotenz-sensitiver minimaler Kern (Mandat `/root/contracts/T111-PRIME-POWER-SENSITIVE-MINIMAL-CORE-OWNER-2026-11-29.md`)
Kern (k=4, 8 Variablen, 5 Klauseln, l.2): E1: x2+x4+x5+x6=1; E2: x1+x2+x6+x8=1; E3: x4+x5+x7+x8=1; E4: x1+x3+x4+x5=1; E5: x2+x3+x6+x7=1.
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| V1 | 0 Boolesche Lösungen von 256; 16 Lösungen mod 2; 0 Lösungen mod 4 (von 65536) | VSKRIPT | 3 | — | decide |
| V2 | Zertifikat 2E1+E2+3E3+3E4+E5: Koeffizienten (4,4,4,8,8,4,4,4), RHS 10, 0=2 mod 4 | BEWIESEN-PI | 4 | — | decide |
| V3 | minimal: jede Klausellöschung ergibt Boolean-erfüllbares System | VSKRIPT | 5 | — | decide |
| V4 | konsistent mod m gdw 4 teilt m nicht (m=2..40) | VSKRIPT + BEWIESEN-PI (ungerade via T110 S1) | 6 | — | decide |
| V5 | Substitution x_i -> Summe über t Kopien: n=8t, k=4t, gleiche Spektren; t=2 per Skript, t>=3 nur Beweis | BEWIESEN-PI (t>=3), VSKRIPT (t=2) | 7 | — | kurz |
| V6 | kein primpotenz-sensitiver minimaler Kern n=7,k=4 (<=6 Klauseln: 37751), n=7,k=3 (<=6: 98567), n=8,k=4 (<=4: 420) | VSKRIPT | 8 | — | decide |
| V7 | T110-S5-Vermutung "Boolean-Minimalität beseitigt Primpotenz-Sensitivität" REFUTED für n=k+4 (und unendlich viele (n,k)); bei n=k+2 bleibt Insensitivität bewiesen | WIDERLEGT | 9 | — | n.a. |
Offen: allgemeine Konstruktion für vorgegebene h_p; Spektrenklassifikation; n=k+3 (l.10).

## T112 — Instruktions-Kalibrierung (`theory/T112-instruction-level-calibration-2026-11-29.md`; identisch mit `/root/contracts/T112-INSTRUCTION-LEVEL-CALIBRATION-2026-11-29.md`, cmp gleich)
Status Bericht: CLAIMED (Worker-Fork), KEINE untere Schranke (l.2); alle Zahlen sind Obergrenzen für den Code.
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| (a) | Bit-sliced Check: T_a(n,b,m,k)=2^(n-b)(m(3k-1)+2)+n; 24 Instanzen gemessen=Formel | VSKRIPT | 12 | — | decide |
| (b) | Ryser: T_b(n,w)=3n^2+n+5+(2^n-1)(n+1+(n-1)(7w-2)); n=1..5 gemessen=Formel; n=10,w=64: 4.12e6 | VSKRIPT | 17 | — | decide |
| (c1) | D2-Kriterium auf Komplementgraph: T_c1<=n(6n+6)+25 floor(n/2)+n+23+2t+7[2|m]; 8320 (Graph,m)-Paare n=4..7 alle korrekt | VSKRIPT | 22-23 | — | decide |
| (c2) | Enumeration Z_m^n: T_c2=2n+3+c_tab+4abs(E)m^n+5(m^(n+1)-m)/(m-1)+3(m^n-1)/(m-1); n=12,m=3: 1116 vs 2.8e7 | VSKRIPT | 25-26 | — | decide |
| (d) | T_d(n,w)=M+(N-1)+1+(sum_t a_t (t-1)^+)(7w-2)+1; n=2: 120, n=3: 1664; Größe exponentiell | VSKRIPT | 31-32 | — | decide |
| (e) | CEL: Z_E-Zerlegung, #Lösungen<=k 2^d; T_e Formel; 21 Systeme geprüft; Gatter <=2^(d+1)+k | VSKRIPT | 35-39 | — | decide |
| Literatur | Hoi-Jain-Stephan #X3SAT O(1.1120^n) (gelesen); Twin-Quotient ändert Rate nur um poly/konstanten Faktor (nicht bewiesen) | EXTERN / CLAIMED | 44-46 | — | n.a. |
| Breite/Kosten | Turm-Graph tw~n^2/2 vs Ryser 2^n(n-1)(7w-2): Exponentenlücke (n=10: 2^22 vs 2^50; n=20: 2^33.1 vs 2^200) | VSKRIPT (Rechnung) | 49 | — | kurz |
Verweise: T99, T96, T106 R2, T108 D2, T91.

## T113 — UMSRL: Universal Modular Spectrum Realisation Law (Mandat `/root/contracts/T113-UMSRL-UNIVERSAL-MODULAR-SPECTRUM-REALISATION-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Satz | Für Primzahlen p_1..p_s, Schwellen h_i: minimaler Boolean-UNSAT positiver Exact-One-Kern (Stelligkeit k) mit affin konsistent mod m gdw v_{p_i}(m)<=h_i für alle i | BEWIESEN-PI (analytisch+Rechenprobe); unabh. Prüfung/Priorität OFFEN | 3-7 | — | schwer |
| Konstruktion | r=prod p_i^(h_i+1), a=prod p_i^h_i, b=r-a+1, q=b(r-1)+1, k=C(q-1,r-1), Variablen = r-Teilmengen | BEWIESEN-PI | 9-14 | — | kurz |
| Rechenprobe | Einzelprimzahl r=2,3,4,5 (q=3,7,10,21; n=3,35,210,20349); Mehrprimzahl r=6,12 nur Arithmetik gcd(m,r) teilt q, Matrix n=736281 nicht geprüft | VSKRIPT (partiell) | 18-20 | — | decide |
Grenzen: Größe n=C(q,r) explodiert; T111 mit 8 Variablen weit kleiner (l.22). Keine Komplexitätsaussage.

## T114 — Zyklische Kompression von UMSRL (Mandat `/root/contracts/T114-UMSRL-CYCLIC-COMPRESSION-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Kompression | zyklische Familien S_i={0} u G_i; Gitter={Summe=0 mod r}; n=q(b-1), k=r(b-1) (ohne S'); r=4:20, r=5:84, r=6:155, r=8:144, r=9:342 | VSKRIPT (SNF, Zeugen) für r=2,3,4,5,6,8,9 | 3, 8-9 | — | decide |
| Nachtrag | Gittergleichheit für allgemeines r,s (q>=2r-1): e_k=e_{k+1} mod Gitter; n<=q*s | BEWIESEN-PI; Audit 7b (Codex) bestätigt, Zählhinweis n<=q*s für verschiedene Spalten, q*t zählt Instanzen | 18-27 | — | schwer |
| §4 | "q_min=(r-a+1)(r-1)+1 optimal" | WIDERLEGT | 11-15 | — | n.a. |
Gegenbeispiele zu §4: a=1: q=r+1 (r=3,q=4, Matrix J-I, SNF [1,1,1,3], Spektrum 3 teilt m nicht); anderer Rest c=a*u: r=9,a=3: q=33 (n=99) statt 57 (n=342) (l.13-14).
Verweise: T113, T115. Tabelle 30,180,399 = q*b (l.9), größte Zeile 1.3e16 nicht nachgerechnet.

## T115 — Untere Schranken für primpotenz-sensitive Kerne, optimiertes T113 (Mandat `/root/contracts/T115-MINIMUM-REALISATION-MODULAR-SPECTRA-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| A.2 | Löschzeuge: y_j Einheit => t_j >= p^h+1 | BEWIESEN-PI (unabh. Prüfung OFFEN) | 7 | — | kurz |
| A.3 | p teilt k, also k >= p^h+p | BEWIESEN-PI | 8 | — | kurz |
| A.4 | q >= ceil((4p^h+6)/3) | BEWIESEN-PI | 9 | — | kurz |
| Tabelle | (k,q): p=2: h1 (4,5), h2 (6,8), h3 (10,13), h4 (18,24); p=3: h1 (6,6), h2 (12,14); p=5 h1 (10,9) | BEWIESEN-PI (nachgerechnet) | 10 | — | decide |
| Brute Force | q<=4: kein minimaler Kern mod 2 konsistent / mod 4 inkonsistent (nicht uniform, q=2,3,4: 0 Treffer) | VSKRIPT | 11 | — | decide |
| B | optimiertes T113: q=(s+1)(r-1)+1; s>1; für s=1 q>=r+1; (r,s)=(4,2): q10,n20,k8; (8,4): q36,n144,k32; (9,3): q33,n99,k27; (12,2): q34,n68,k24; (16,8): q136,n1088,k128 | BEWIESEN-PI (im r-regulären Spaltenmodell) / VSKRIPT | 14-17 | — | decide |
Korrektur: Zeile "477->261" nicht reproduzierbar (r=27,s=9: altes q wäre 495); n=2610=q(s+1), gemessen/erwartet 2349=q*s (r=27 nicht per SNF) (l.18). Globale Minimalität NICHT behauptet (T111: 5 statt 10 Klauseln) (l.19).

## T116 — MAOCL: universeller Beweis, MABL-Verifikation (ehem. "T110"-Worker) (`theory/T116-maocl-universal-proof-and-mabl-verification-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Task 1 | D2 unabhängig verifiziert (Brute Force aller z und aller 2^15 / 2^21 Familien, eigenes SNF); n=7: blind 1882328 für m=2,3,4,6,8,9,12 (70840 für m=5), minimal 882 (875 für m=5) | VSKRIPT | 11-12 | — | decide |
| Task 1 Stress | D2==SNF auf allen Klassen ohne isolierten Knoten n=6,7,8 (976+7104+90416 Paare) | VSKRIPT | 13 | — | decide |
| Task 2 | D2(b) 2-Torsion-Buchführung: Lücke? NEIN | BEWIESEN-PI (Worker) | 15-20 | — | schwer |
| Claim A | n>=4: H Boolean-SAT gdw isolierter Knoten oder unabhängige 2-Überdeckung; auch Brute Force n=4..8 + 3000 Zufall n=9 | BEWIESEN-PI | 24-25 | — | schwer |
| Thm T110-1 | n>=6: Boolean-minimal-UNSAT Graphen ohne isolierten Knoten sind genau I,II,III,IV | BEWIESEN-PI (Handbeweis 3.1-3.4, Umkehrung enthalten; keine unabh. Prüfung, Lean NOT-DONE) | 41-42, 49 | — | schwer |
| §3.6 | Klassenzahl N(n)=p(n)-p(n-1): 4,4,7,8,12,14,21 (n=6..12) | BEWIESEN-PI | 45-46 | — | kurz |
| Task 3 | n=8 (k=6): 7 Klassen, 5153; n=9 (k=7): 8 Klassen, 32895 beschriftet; Formeln gegen SNF für alle Familienmitglieder n=6..12, m=2..40 (2730 Paare, 0 Abweichungen) | VSKRIPT | 52-55 | — | decide |
Ausnahmen (l.43): n=5 (k=3): Bull und C5 kantenminimal Boolean-UNSAT, in keiner Familie; n=4 nur K_{1,3}. Owner-Behauptung "alle n>=4" FALSCH. Aut-Aufzählung n=10..12 NOT-CHECKED (l.55). Offen: Aufgaben 4 (d>=3, n=k+3) und 5 (Literatur) (l.56). Verweise: T107-T111 (ID-Kollision, Kopfzeile l.1).

## T117 (Bericht) — Merge T5, T21-T37, T43, T45, T61-T71, T81 mit T93 §9-12 (`theory/T117-diagonalisation-code-of-A-merge-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Tabelle | Q-C Short-Witness-Brute-Force = T5 U3 (folklore); SoI-no-amortization verwandt T66 Thm 10.6; neu: Algebrisierung von B, Cost-Return-Lemma, SoI-Tests 1-4 | CLAIMED (Merge, NOT_REVIEWED) | 6-14 | — | n.a. |
| §2 | "Drei Diagonalen" = REKONSTRUIERTE Zuordnung (T27: D1 Zeit-Hierarchie-Diagonale, D2 reverse Architektur, D3 Alternation-Trading), vom Owner nicht bestätigt | unklar / OFFEN | 17-24 | — | n.a. |
| §3 | D1 relativiert, als Route geschlossen; D2 Lemma S offen; D3 / PO-U (T5 §4) nie geprüft | OFFEN | 27-32 | — | n.a. |
| §4 PO-U | Murray-Williams schließt nur lokale Reduktionen n^{1/2-eps}; Satz "blockiert unbedingt" zurückgenommen | CLAIMED (Rücknahme) | 36-44 | — | n.a. |
| §5 Gradtest | Orakelgatter Fan-in L ist ein Gatter vom Grad bis L=polylog N; T69/T70/T71 bestehen den Test nur wenn Schritt Gatter-Grad<=2 wesentlich nutzt und nicht invariant unter Subschaltkreis-Kollaps | CLAIMED | 47-55 | — | n.a. |
| §6 | Offen nach Blockade-Größe: 1 globaler Kompositionsschritt 5(a)+(b); 2 PO-U; 3 T27 Lemma S, T35 D1; 4 32 frühere Widerlegungen nicht neu auditiert (T64) | OFFEN | 58-61 | — | n.a. |

## T117 (Mandat) — Rang-Gesetz und globale Minimalität von T111 (`/root/contracts/T117-RANK-LAW-AND-GLOBAL-MINIMALITY-OF-T111-OWNER-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Rang-Gesetz | klauselminimales, Boolean-UNSAT, uniformes (k>0) positives Exact-One-System A (q x n): rank_Q(A)=q <= n, modulunabhängig | BEWIESEN-PI | 6 | — | kurz |
| Globale Minimalität | kein (mod 2 konsistent, mod 4 inkonsistent) Kern mit n<=7: k=4,n=7: q=3:105, 4:0, 5:14126 (mod2-ok 9030, mod4-bad 0), 6:23520 (23520, 0), 7:4980 (0); Summe 42731; k=6,n=7: 1 Kern (q=7) | VSKRIPT (C++, unabh. reproduziert); T111 global minimal in n,k,q | 11-13 | — | decide |
Offen: Eindeutigkeit bis Isomorphie; unabh. Prüfung/Lean; Neuheit (l.14). Korrektur übernommen: r=27,s=9 ursprüngliche Klauselzahl 495 (nicht 477) (l.15).

## T118 (Bericht) — OpenAI-Zwei-Uhren, Sechs-Parteien-Motiv, Boolesche Energieschranke (`theory/T118-two-clocks-six-party-boolean-energy-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | Owner-Beschreibung der Quellen [EG] Lemma 12.2 (Massen 1/3,1; H=31/16), [HC] Thm 14.1: korrekt bis auf Detail (Kompressor komprimiert die öffentliche Simulation des Evaluators, nicht B) | EXTERN (Quellen nicht menschengeprüft) | 12-21 | — | n.a. |
| §2 | Boolesche (auslöschungsfreie) Energie: optimal (a,b,c,d)=B(7/9,2/9,5/9,2/3), E_G=155/36 B^2; E_S/E_D=155/72>2 => keine Layout-Ersparnis | VSKRIPT (exakte Rationale) | 23-37 | — | kurz |
| §2 | E_G=(1240B^2-1736Bl+775l^2)/288 für l<=248B/341; >=155/36 (B-0.7l)^2 (l^2-Koeffizient 0.625 statt 0.49) | BEWIESEN-PI (exakt) | 31-32 | — | kurz |
| §2 | Gewichtsunabhängig: H_Bool>=2 | BEWIESEN-PI | 38-39 | — | n.a. |
| §4 | Paarungs-Hindernis: lokale Paarung im Sechs-Parteien-Motiv fügt Breite hinzu (31/32 E_D bis 155/144 E_D) | BEDINGT (Modell) | 58-70 | — | n.a. |
| §5 H118.1-.4 | Motivsuche, Degradationsregime l/B~0.0519, nichtlokale Paarung, Magnifikationscheck | OFFEN | 71-85 | — | n.a. |
Schranke: E_G(l)=E_D=4B^2 bei l/B=0.05186 (l.75). Prüfskript checks/T118_six_party_boolean_energy_check.py (l.9).

## T118 (Mandat) — Quadratisches PIT über F3 (`/root/contracts/T118-QUADRATIC-PIT-LINEAR-REDUCTION-AND-OBSTRUCTION-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | PIT_2(s,t) <=> Nulltest linearer Mehrfachausgabe-Schaltkreise (Größe O(s), n+m=Theta(t)); Baur-Strassen + Jets | BEWIESEN-PI (analytisch, Computerprüfung nicht ausgeführt; unabh. Prüfung offen) | 3-8 | — | schwer |
| §2 | ECCC TR26-313 Thm 2/3 (PIT in NTIME[s^a t^b] => NE not in SIZE oder asize(P_N)>N^kappa) | EXTERN | 10-14 | — | n.a. |
| H1 | randomisierter Nulltest in Õ(s) | BEWIESEN-PI | 17 | — | n.a. |
| H2 | jeder det. Algorithmus mit nur Matrix-Vektor-Zugriff braucht >=min(n,m) Anfragen (Rang-1-Gegenbeispiel); Basislinie s*min(n,m) scharf im Modell | BEWIESEN-PI | 18 | — | kurz |
| H3/H4 | Verbesserung impliziert neue Untergrenze; Matrixmultiplikation offen | OFFEN | 19-20 | — | n.a. |
| §4 | Unter P=NP: MCSP_AND in N polylog N; CC(MCSP_AND)>=N^{1+eps} => P!=NP; Gleichsetzung mit (40a) NICHT bewiesen | BEDINGT | 23 | — | n.a. |

## T119 — Gerichtete Rang-Zwei-Determinantenidentität HC, char 2 (`theory/T119-rooted-rank-two-determinant-char2-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| L1 | char 2, Wurzel r, z_r=0, M_rj=x_rj, M_ij=x_ij(z_i+z_j): HC_m(X)=[prod_{i!=r} z_i] det M; Skripte: m=2..8 alle Permutationen, 66964 Digraphen, 0 Abweichungen; Provenienz Cut&Count/Bjorklund [R] | BEWIESEN-PI/VSKRIPT (Neuheit nicht beansprucht) | 4-8, 11-14 | — | kurz |
| L2 | HC_m = gemischte Diskriminante von Rang-<=2-Matrizen | BEWIESEN-PI (Inspektion) | 15-17 | — | kurz |
| L3 | Rang 1: det(sum z_i u_i v_i^T)=det U det V prod z_i; Gurvits-Dichotomie EXTERN | BEWIESEN-PI / EXTERN | 18-20 | — | kurz |
| L4 | Matching-Kontrolle ist genau Rang 1 (char 2 Per=Det) | BEWIESEN-PI | 21-23 | — | kurz |
| L5 | fest linear kombinierte det M(X,z) an Booleschen z braucht alle K_m=C(m-1,floor(m/2)) balancierten z (m<=7); Bjorklund-Husfeldt O(1.619^m)<K_m; Modellgrenze, keine Komplexitätsaussage | VSKRIPT (m<=7) | 24-28 | — | decide |
| Promise-Variante | Reformulierung stärker als B, nicht substituieren | BEWIESEN-PI | 35-39 | — | n.a. |
| H119.1-3 | gemeinsame Berechnung, Rang-2-Splitting, Gradtest | OFFEN | 41-57 | — | n.a. |

## T120 — HC-Mengen-Indikator-Kontrolle, Overlap-Multilinearisierung (`theory/T120-hc-set-indicator-control-overlap-multilinearisation-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Uploads | check.py {Graphen 4676, Gluing 9352, Soft 200, Monotone Masken 4112, Zufallsschaltkreise 240, Wahrheitstabellenpunkte 10036, Verletzungen 0}; static_overlap {240, 10072, 1915, max_k 4, 0} reproduziert | VSKRIPT | 4-7 | — | n.a. |
| [HC] Thm 1.1 | L_F^[N](HC_N)>=exp(c (log N)^2/(loglog N)^2) in jeder Charakteristik (Gradkomponenten-Border-Größe) | EXTERN (im Original gelesen, nicht menschengeprüft) | 9-14 | — | n.a. |
| C1 | g(x)=[x ist Pfeilmenge eines Hamiltonkreises] in P; [ĝ]_N=HC_N auch char 2; jede Abbildung "Boolesch klein => algebraisch klein für ĝ" widerspräche Thm 1.1; T50 MT als allg. Prinzip FALSCH unter Thm 1.1 | BEDINGT (auf [HC] Thm 1.1) | 28-34 | — | n.a. |
| C2/QT | Quantifizierer-Transfer QT äquivalent zu "P=NP => HC_N hat kleine Gradkomponenten-Schaltkreise" (Reformulierung) | OFFEN | 35-43 | — | n.a. |
| C3 | Overlap-Transfer: Größe ~ s*8^k*O(k) (Kostenbound aus Code abgeleitet, Beweis ausstehend); Overlap k>=Omega((log N)^2/(loglog N)^2)-O(log s) für Boolesche Schaltkreise für g | BEDINGT | 44-51 | — | n.a. |
| C4 | Overlap statisch/syntaktisch: nichts direkt für Streaming-Ziel B | OFFEN | 52-56 | — | n.a. |
| H120.1-3 | Overlap-Untergrenze explizit, Witness-ABP-Kompression, Quantifizierer-Schritt lokal | OFFEN | 57-69 | — | n.a. |
Korrektur: Owner-Schranke in T93 §16/T118 als "unverifiziert" markiert, hier als KORREKT gelesen (l.13).

## T121 — Negativkontrollen für USCCL-Invarianten (`theory/T121-negative-controls-information-loss-energy-barriers-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | AND-Inversion 2^n-1 Urbilder von 0, eines in O(n); Bennett F(x,z)=(x, z xor f(x)) Involution | BEWIESEN-PI (elementar) | 10-13 | — | kurz |
| §1 Curie-Weiss | H(s)=-sum_{i<j} s_i s_j-(1/2) sum s_i; Delta H(k)=2k(n-k)-k; All-down lokales Minimum (Delta H(1)=2n-3>0), Barriere ~n^2/2, Grundzustand All-up in O(n); n=5,10,40 | VSKRIPT/BEWIESEN-PI | 16-18 | — | kurz |
| §1 Barahona/Hajek | EXTERN, stimmen mit Owner | EXTERN | 14-15 | — | n.a. |
| §2 | "Globale Abhängigkeit" erzwingt nichts (PARITY, g, s-t-Zusammenhang, Matching) | BEWIESEN-PI | 19-26 | — | n.a. |
| §3 | Repräsentationsinvariante Barriere = Komplexitätsmaß; muss nicht-natürlich, nicht-relativierend, nicht-algebrisierend, nicht-lokalisierend sein | CLAIMED (Synthese) | 29-36 | — | n.a. |
| H121.1/.2 | Ising-Paar = Det/Per; Barriere vs. Auslöschung (Curie-Weiss O(1) Cut-Kapazität) | OFFEN | 38-49 | — | n.a. |

## T122 — Transkript-Lemma, Syndrom-Kompression (`theory/T122-transcript-lemma-syndrome-compression-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Transkript-Lemma | Produktmenge in der Gleichheitsrelation überdeckt <=1 Diagonalpunkt (B=3 erschöpfend); sum_alpha 2^{w_alpha}>=2^{2B}, log2 L+w_max>=2B; Provenienz: Fooling-Set/Rechteck-Schranke (NK-Komplexität EQ) | BEWIESEN-PI (klassisch) | 6-12 | — | decide |
| Syndrom-Lemma | wt(d)<=r: d=0 gdw s_0..s_{r-1}=0 (Vandermonde); 96748 Vektoren W=16,32,64, 0 unentdeckt; 4-Fehler-Kollision {0,1,2,3} bei r=2; über F_2 genügen s_0 und ungerade s_j: 1+floor(r/2)k Bits | BEWIESEN-PI + VSKRIPT | 16-21 | — | decide |
| Promise-Rechteck | sum_alpha 2^{w_alpha}>=abs(D')/c(K) | BEWIESEN-PI | 22-27 | — | kurz |
| H118.5 | in auslöschungsfreier Form WIDERLEGT (Transkript-Lemma auf Komposit-Schema); überlebende Formen (a)-(c); ersetzt durch H122.1 | WIDERLEGT (als formuliert) | 29-46 | — | n.a. |
| Status-Tabelle | H118.1: nur arithmetische Motive übrig; H118.2: für isoliertes auslöschungsfreies Motiv beantwortet; H118.3: Syndromcheck exakt unter Promise, Promise-Erzeugung kostet die Ersparnis; H118.4 offen | BEWIESEN-PI/OFFEN | 48-55 | — | n.a. |

## T123 — EXPTIME-Reverse-Diagonal (`theory/T123-exptime-reverse-diagonal-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | Affine Gatter-Reduktion: eine Variable z_j pro AND, quadratisches System, eindeutige Lösung (klassisch) | BEWIESEN-PI (klassisch) | 7-11 | — | kurz |
| §3 | P=NP => EXP nicht in P/poly (Karp-Lipton-Meyer, Babai-Fortnow-Lund): Q ("P=NP => kompakte Tableaus") ist unter P=NP falsch, also Q gdw P!=NP: Reformulierung | BEWIESEN-PI (klassisch [R]) | 19-33 | — | schwer |
| §4 | Relativierung/Algebrisierung: Beweis von "P=NP => D in P" nicht-relativierend; ist D in PH, gilt Implikation sofort und D nicht in P ist P!=NP | BEWIESEN-PI | 34-41 | — | n.a. |
| §5 R1-R3 | Rettungsrichtungen; H123.1 (Evaluationskosten-Invariante entlang MMW Thm 1.3 transportiert) | OFFEN | 42-57 | — | n.a. |
| §6 | Keine vollständige Kette; H122.1, H123.1 offen | OFFEN | 59-61 | — | n.a. |
Provenienz: dieselbe Route wie T27 D1/Lemma E (T117 §3), Wiederentdeckung (l.32).

## T124 — Drei-Uhren-Reduktion (`theory/T124-three-clock-quantified-boundary-reduction-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Lemma | D in DTIME(2^{n^3})\DTIME(2^{n^2}) mit Sigma_3-Darstellung (abs(u),abs(v)=2^{O(n)}, abs(j)=n^3, R in 2^{O(n)}): P=NP => D in DTIME(2^{O(n)}), Widerspruch; unbekannter Exponent harmlos; Padding-Form (klassisch) | BEWIESEN-PI (klassisch) | 6-14 | — | schwer |
| §2 OBL-3C | Sigma_3 E not subset DTIME(2^{n^2}); impliziert P!=NP, Umkehrung unbekannt; impliziert Sigma_3 E != E (tally); relativierend falsch (Sigma_3 E^A=E^A=ESPACE) => STÄRKERES Ziel | BEWIESEN-PI (Einordnung) | 17-30 | — | n.a. |
| §3 H124.1 | Savitch-artige drei Uhren: Alternationstiefe poly(M) -> 3 | OFFEN | 42-47 | — | n.a. |
| H124.2 | finiter Test, t<=2^6 | OFFEN | 48-52 | — | n.a. |
| Korrektur 2026-11-30 (T155 B2) | Satz "ESPACE nicht in DTIME(2^{n^2}) (Raum/Zeit-Hierarchie)" in §3 UNGÜLTIG als gesichertes Faktum (P=PSPACE gäbe ESPACE=E); §1-Lemma unberührt | WIDERLEGT (Teilsatz) | 59 | — | n.a. |
| Addendum 2026-11-30 (T183 §23) | unter P=NP: Sigma_{k(n)}TIME(2^{Cn}) in DTIME(2^{O(n a^k)}) (T183 Thm 183.29); weiterhin nicht-relativierend, Lemma 183.31/32; OFFEN | BEDINGT/OFFEN | 61-63 | — | n.a. |

## T125 — Beweissysteme x SAT-Speedup x Exact-One über F3 (`theory/T125-proof-systems-sat-speedup-exact-one-f3-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Skript | 400 Zufallsinstanzen (m<=12): Klausel-Äquivalenz, m<=3r (max d/m=2/3), 2^d-Zählung (289 SAT/111 UNSAT), F3-Zertifikat auf 46 UNSAT | VSKRIPT | 3-8 | — | decide |
| §1 | m<=3r (jede Zeile im Span hat Träger in Vereinigung der Basiszeilen), d=m-r<=2m/3; #SAT in O(2^{2m/3} poly) | BEWIESEN-PI | 14-16 | — | kurz |
| §1 | Zertifikat 1=sum_a 2 delta_a(z) Q_{i(a)}(z) mod <z_j^2-z_j>: korrekt, aber Wahrheitstabellen-Zertifikat der Größe 2^d (trivial) | BEWIESEN-PI | 21-25 | — | n.a. |
| §2 Korrektur | "Exact-One-Übersetzung + ACC-SAT => P!=NP" ist KEINE hinreichende Kette (Williams gibt NEXP not in C, nicht P!=NP) | WIDERLEGT (Owner-Behauptung §5) | 28-35 | — | n.a. |
| §3 | Funktionale Übersetzung mit d<=n+o(n^eps) ist für eps<=1/4 unbedingt UNMÖGLICH (PARITY, Razborov-Smolensky, Tiefe 3 exp(Omega(n^{1/4}))) | BEWIESEN-PI (elementar + Razborov-Smolensky) | 37-44 | — | n.a. |
| §3 nicht-funktional | feinkörnige Reduktion Circuit-SAT -> AND-MOD_3-SAT nicht widerlegt | OFFEN | 45-46 | — | n.a. |
| H125.1/.2 | Rang als Beweiskomplexitätsmaß; gemeinsame Kompression | OFFEN | 49-60 | — | n.a. |

## T126 — Temporale Tableau-Kompression (`theory/T126-temporal-tableau-compression-2026-11-29.md`)
Eigener Titel "T126 (Owner-Vorschlag 'T120 TSCC')" (l.1-3).
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| §1 | C_x der Größe q existiert für alle x => D in Sigma_2 P; P=NP => Sigma_2 P=P | BEWIESEN-PI (klassisch) | 6-9 | Temporal.lean: temporal_lower_bound_abstract (abstrakt, siehe T127) | schwer |
| L126.1 | P=NP => für jedes D in EXP\P und jedes Polynom q haben unendlich viele x keinen Tableau-Schaltkreis der Größe q: Obligation äquivalent zu P!=NP (vakuös) | BEWIESEN-PI (elementar) | 13-22 | — | schwer |
| L126.2 | D in DTIME(2^{n^3})\DTIME(2^{n^2}), P=NP: s(n)>=2^{Omega(n^2)} unendlich oft: EXP-Tableaus exponentiell inkompressibel | BEWIESEN-PI | 24-30 | — | schwer |
| L126.3 | TAB => EXP=Sigma_2 P; TAB <=> EXP in P/poly offen | OFFEN (H126.3) | 32-37 | — | n.a. |
| §3 | Transfer muss nicht-relativierend sein (Orakel A=TQBF) | BEWIESEN-PI | 39-46 | — | n.a. |
| H126.1/.2 | nicht-relativierende Eigenschaft; MCSP-Familie F_D | OFFEN | 49-57 | — | n.a. |

## T127 — Closure-Mission Temporal (`theory/T127-closure-mission-temporal-transition-complexity-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| §1 Temporal Lower Bound Lemma | D in DTIME(T3)\DTIME(T2): unter H haben unendlich viele akzeptierte x s_M(x)>B(abs(x)); Padding-Form von Karp-Lipton-Meyer; bekannte Konsequenz | BEWIESEN-PI (bekannt; Neuheit nein) | 7-23 | formal/temporal/Temporal.lean: temporal_lower_bound_abstract, temporal_lower_bound_T1 (abstrakt, bedingt: hpad), compress_barrier | schwer |
| Lean clock_absorb | (n+2^n)^c <= 2^(n^2) für n>=c+1 | BEWIESEN-PI (Lean, reine Arithmetik) | 82 | formal/temporal/Temporal.lean: clock_absorb | kurz |
| §2 | tw(G[K_m])=m(tw(G)+1)-1, pw analog; 22 Fälle, 0 Abweichungen | VSKRIPT; BEDINGT (Literatur) | 20-25 | — | decide |
| §3 | Informations-/Zustandszählrouten sind für allgemeine Algorithmen WIDERLEGT (MMW Thm 1.2: poly-Raum-Streamer) | WIDERLEGT (als Route) | 27-33 | — | n.a. |
| T127.A | B => [U* not in FP] => P!=NP | BEWIESEN-PI | 36-43 | — | kurz |
| T127.B(a)-(c) | Beweis der mittleren Aussage nicht-relativierend (U*^A not in FP^A falsch für A=TQBF), nicht-lokalisierend | BEWIESEN-PI (Barriere) | 44-50 | — | n.a. |
| §5 | Gradwachstum über F_2 (<=n) ist KEIN Zeitmaß (als Untergrenzenmaß) | WIDERLEGT | 60-62 | — | n.a. |
| H127.1 | Sprung-Komplexität J_{A*}(C,t) in FP unter H | OFFEN | 57-59 | — | n.a. |
| T127.B(b) | Invariante mu: klein für poly Update-Schaltkreise, groß für jede korrekte Search-MCSP-Update; nicht-relativierend/-lokalisierend; Existenz | OFFEN (kleinster Bruchpunkt, RECHENZEIT) | 109-111 | — | n.a. |
Lean-Hinweis (l.80-84): Temporal.lean kompiliert laut Bericht ohne sorry; Axiome nur propext, Quot.sound, Classical.choice; vollständige Formalisierung L0 (nicht gestartet). Namenskollision: verify-T120..T123-Skripte einer anderen Sitzung (l.4). Geschlossene Kette: NICHT erreicht (l.74).

## T128 — Gemeinsame Kompression, Sprungfunktion, Diagonal-Flip (`theory/T128-joint-compression-jump-diagonal-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| (1) Monotonie | K_{t'} subset K_t für t<=t'; J monoton, bot absorbierend | BEWIESEN-PI | 17-19 | formal/temporal/Jump.lean: K_mono, J_monotone, J_none_mono | kurz |
| (2) MMW-Korrespondenz | MMW-Zustand C_i=J(T,i*b) für i>=1; K_path, K_block; Korrekturen a)-c) zum MMW-Text | BEWIESEN-PI (kombinatorischer Kern; Review: i>=1 gilt nur) | 21-34 | Jump.lean: K_path, K_block | kurz |
| (3) Existenz | "K_t(C) nichtleer" ist Sigma_2; coNP-hart für festes s | BEWIESEN-PI | 36-37 | — | n.a. |
| (4) Kanonische Wahl | in FP^{Sigma_2} (adaptive Präfixsuche, O(s log s) Anfragen) | BEWIESEN-PI | 38-45 | — | n.a. |
| (5) Unter H | J in FP; Exponent k' unbekannt (F13) | BEWIESEN-PI (bedingt auf H, Exponent unbekannt) | 46-52 | — | n.a. |
| F13 | H impliziert keine Schranke mit FESTEM Exponent (Beobachtung, kein Satz; Review: "if P!=NP vakuös wahr") | CLAIMED/Barriere | 56-57, Rev.(3) | — | n.a. |
| §3 E_C | E_C unerfüllbar gdw W_C(0..last) ist U-Lauf auf tt(C); Größe O(abs(W_C)+abs(U)+b(m+n)+n^2) (korrigiert) | BEWIESEN-PI (Review: Lücken korrigiert) | 60-75 | — | n.a. |
| §4 | P_A (leere Beweise) Cook-Reckhow-System unter H; EF p-simuliert P_A: OFFEN | BEWIESEN-PI/OFFEN | 77-88 | — | n.a. |
| §5 T128.R | Kette C->J->W_C->E_C->pi_C relativiert (BGS-Kern vom Review bestätigt); Algebrisierungs-Bemerkung nur HEURISTISCH (Korrektur 7) | BEWIESEN-PI (BGS-Kern), CLAIMED (Algebrisierung) | 92-104, Rev.(7) | — | n.a. |
| §6 Diagonal-Flip | t*=min{t:K_t=leer}; D*=D xor [i=t*-1]: s<CC(D*)<=s+n (B2); De Morgan s+2n+3 | BEWIESEN-PI (Review bestätigt); Lean nur Kern | 106-113 | Jump.lean: first_empty, diagonal_flip (s+n-Zählung nur Papier) | kurz |
| §7 | Einbit-Route als Abschluss: WIDERLEGT (unbedingter Satz s<CC(D*)<=s+n); Mechanismus müsste wahre Aussage widerlegen | WIDERLEGT (Abschlussroute) | 114-121 | — | n.a. |
| H128.1 | max_C L(C)<=poly(s) (Mind-Changes des kanonischen Lerners), Test n=3,4 | OFFEN | 60-70 | — | decide |
| §8 | Uhren 2 und 3 in dieser Kette nicht operational, ENTFERNT (F08) | BEWIESEN-PI (Beobachtung) | 122-126 | — | n.a. |
Bruchpunkt (l.117-121): nicht-relativierender, nicht-algebrisierender Schritt gegen alle Kodierungen = T127.B(b). Unabhängiger Review (§12, l.150ff): CONFIRMED / GAP / WRONG (F13-Label, De-Morgan-Zählung) mit Korrekturen.

## T129 — Barriere-Konsolidierung, Hard-Prefix, Gate-Elimination (`theory/T129-barrier-consolidation-hard-prefix-gate-elimination-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Paket A Einbit | s<CC(D*)<=s+n (B2), unabh. Review CONFIRMED | BEWIESEN-PI | 11 | Jump.lean: first_empty, diagonal_flip | kurz |
| COMPRESS-Barriere | PROVED (abstrakt L4) | BEWIESEN-PI | 14 | Temporal.lean: compress_barrier | schwer |
| Temporal Tableau-Lemma | bedingt-computational L4 | BEDINGT | 15 | Temporal.lean: temporal_lower_bound_abstract/_T1, clock_absorb | schwer |
| Sprung-Kern | monoton, Pfadunabhängigkeit, Blockupdate, bot, J monoton | BEWIESEN-PI | 16 | Jump.lean (siehe T128) | kurz |
| Hard-Prefix | k=s(6+2 floor(log2(n+s)))+1; jedes Schaltkreis fixiert ein Präfix, weniger Schaltkreise als 2^k; CC(f)>n^2 | BEWIESEN-PI | 17, 51-71 | Jump.lean: hard_prefix, hard_prefix_padded; Counting.lean: card_desc, hard_prefix_circuits, k_suffices, not_surjective_of_card_lt, exists_prefix_outside | kurz |
| Package B | n^2<CC(f)<=4n^2(6+2 floor(log2(n+n^2)))+n+4=O(n^2 log n); Review: bedingt auf n>=12 (Korrektur von "n>=7") | BEWIESEN-PI | 70-71, 181 | — | schwer |
| Package B (unbed.) | FP^NP-Konstruktion hartes Präfix poly(s): OFFEN (gäbe E^NP-Schranken; anderes Ziel) | OFFEN | 87 | — | n.a. |
| F16 | beste explizite B2-Schranke 4n-O(log n) (MS TR26-260 Thm 1.1), 5n-o(n) für U2 (zitiert, nicht gelesen); ältere 3.1n (Li-Yang, T39/T43) veraltet | EXTERN | 24-31 | — | n.a. |
| Package C | TR26-260-Parameter-Gate-Elimination zu Streaming-Update: BARRIER (Skala, Mehrfachausgabe, Kodierungsumfang) | BEWIESEN-PI (Review bestätigt C2, C2', C3) | 89-123, 181 | — | n.a. |
| H129.1 | Parameterraum-Gate-Elimination mit Superpoly-Ertrag auf Stream-Merge-Tabellen | OFFEN (archiviert, nicht aktiv) | 117, 123 | — | n.a. |
| Status | T127.B(b) OFFEN, RECHENZEIT; kein tragfähiger Kandidat; pausiert | OFFEN | 157-158 | — | n.a. |
Lean-Caveat (l.185): `hard_prefix_circuits` ohne Hypothese k<=2^n (Aliasing für k>2^n). Axiomen-Audit: 16 Sätze, nur Standardaxiome (l.19). Quantitative CC-Obergrenzen (s+n, 4k+n) nur Papier (L1/L2, l.178). Offen/UNVERIFIED nach Review: Kannan 1982, Korten FOCS'21, Chen-Hirahara-Ren / Li STOC'24, GHKK, Lupanov, CHOPRS-Fan-in (l.184).

## T130 — TEOSC: affine Normalform, Restriktionslemma, linearer Intervallbound (`theory/T130-teosc-affine-normal-form-linear-bound-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| 1-5 | G=E(a,b,1)=NOR; ANF; NOT/OR/AND/XOR via G; Gadget eindeutig | BEWIESEN-PI (Lean L3) | 11 | formal/temporal/TEOSC.lean: G_eq_nor, G_anf, not_via_G, or_via_G, and_via_G, xor_via_G, gadget_unique | decide |
| 6 | exakte affine Normalform | BEWIESEN-PI (Lean L3) | 12 | formal/temporal/TEOSCAffine.lean: nf_exact, nf_affine | kurz |
| 7 | Normalform liest z nur unterhalb abs(P) | BEWIESEN-PI (Lean L3/definitorisch) | 13 | TEOSCAffine.lean: nf_local | kurz |
| 8 | eine affine Gleichung kostet <=1 Dimension | BEWIESEN-PI (Lean L3) | 14 | TEOSCAffine.lean: restrict_one | kurz |
| 9 | Coset durch x der Dim >=m-nmul P mit affinen Drähten | BEWIESEN-PI (Lean L3) | 15 | TEOSCAffine.lean: dim_bound | kurz |
| 10 | Dim >=m-nmul P-abs(outs): alle Ausgaben konstant | BEWIESEN-PI (Lean L3) | 16 | TEOSCAffine.lean: fibre_bound | kurz |
| 11 | Fortsetzung: gleicher Zustand bei a + gleicher Suffix => gleicher Folgezustand | BEWIESEN-PI (Lean L3) | 17 | TEOSC.lean / TEOSCAffine.lean: continuation | kurz |
| 12 | Suchausgaben injektiv auf YES-Eingaben | BEWIESEN-PI (Lean L3) | 18 | TEOSC.lean: search_injective | kurz |
| 13 | Q_I+S>=l für korrekten Search-Streamer, dessen Intervallabbildung durch P berechnet wird | BEDINGT (Modellhypothese hprog) | 19, 24 | TEOSCAffine.lean: interval_bound_prog | kurz |
| 14 | globales Q>=N-S (a=0, l=N) | BEDINGT (hprog) | 20 | TEOSCAffine.lean: global_bound | kurz |
Schranke: linear (F19 Dimensionsdeckel, l.26-28); ca. 1 AND pro Update. Neuheit: BEKANNT (Boyar-Peralta-Linie, PDT-Simulation; [UNVERIFIED citation]) (l.32-34). Skript: 3000 Schaltkreise, 339628 Punkte, 0 Fibre-Verletzungen (l.22). Offen: T127.B(b); Paragraph 15 nicht gestartet; Uhren behalten.

## T131 — UCGRL: Cut-Rank-Wachstums- und Regenerationsgesetz (`theory/T131-ucgrl-cut-rank-growth-regeneration-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| UCGRL-1 | rank[A|B]=rank A+dim(B mod cs A) | BEWIESEN-PI (bekannt) | 7 | formal/cutrank/CutRank.lean: rank_fromCols, finrank_sup_eq_add_quot | kurz |
| UCGRL-2 | rho(A')=rho(A)+b+c+iota, iota>=0; 594872 Fälle 0 Fehler | BEWIESEN-PI | 8 | CutRank.lean: two_sided | kurz |
| atomic | Eintrag/Zeile/Spalte ändert Rang um <=1 | BEWIESEN-PI | 9 | CutRank.lean: rank_one_update | kurz |
| UCGRL-6 | rho_T-rho_0=P_T-L_T; M>=P+L; Zyklus M>=2 lambda | BEWIESEN-PI | 10 | CutRank.lean: regeneration_eq, atomic_bound, cycle_bound | kurz |
| UCGRL-8 | Überlappungs-Cut von F_2^m: rho=2^(m-1)-1; maximal für m<=4 | BEWIESEN-PI (Formel), VSKRIPT (Maximalität) | 11 | CutRank.lean: Lcut_rank, Dm_rank | kurz |
| implizite Ops | eine Tensor-/Repartitions-Op ändert rho beliebig (rho 8->0 mit 0 Kanten-Ops) | WIDERLEGT als allg. Gesetz (BARRIER) | 12 | — | n.a. |
| Netto-Rang-Modell | UCGRL-6 verfehlt Projektionsänderung | WIDERLEGT (Vollständigkeit; korrigiert durch T132 UCRPML-7: I=L=1) | 13 | — | n.a. |
Testdaten: 3x3 erschöpfend 512 Matrizen, 25088 Restriktionen, 2048 Splits, 4608 Flips, 3072 Löschungen; Mutationstest 254/2048 Fehler (nicht vakuös) (l.15). Neuheit BEKANNT (Grassmann).

## T132 — UCRPML: Struktur, Projektion, Materialisierung (`theory/T132-ucrpml-structure-projection-materialization-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| L01 | Rang einer Projektion <= Rang der Struktur | BEWIESEN-PI | 7 | CutRank.lean: projection_law | kurz |
| L02 | Rang-Faktorisierung minimal | BEWIESEN-PI | 8 | CutRank.lean: factor_lower, factor_exists | kurz |
| L03/L04 | delta(Q|H)=rank[H;Q]-rank H = dim Quotient = rank Q - dim(Schnitt) | BEWIESEN-PI | 9 | CutRank.lean: delta_eq_quot, delta_grassmann | kurz |
| L05 | delta = dim Q(ker H) | BEWIESEN-PI | 10 | CutRank.lean: delta_eq_ker_image | kurz |
| L06 | Decoder, der Hx und b Extra-Bits sieht, erholt Qx nur wenn b>=delta (beliebige nichtlineare Decoder über F_2) | BEWIESEN-PI | 11 | CutRank.lean: info_lower_bound | kurz |
| L07 | b=delta lineare Bits genügen | BEWIESEN-PI | 12 | CutRank.lean: info_achievable | kurz |
| L09 | Beobachtungsinnovation = Quotientendimension | BEWIESEN-PI | 13 | CutRank.lean: projection_change, innovation_eq_quot | kurz |
| L10/L11 | JOIN-Matrix-Rang = #gemeinsame Nicht-NULL-Schlüssel; Einfügeregel | BEWIESEN-PI (Äquivalenzrelation auf Nicht-NULL; NaN/Collation-Vorbehalt) | 14 | CutRank.lean: join_rank, join_insert | kurz |
| L12 | rho(L)=2^k-1 | BEWIESEN-PI | 15 | CutRank.lean: Lcut_rank | kurz |
| UCRPML-7 | Projektionsänderung mit I=L=1 unsichtbar für Netto-Rang: widerlegt UCGRL-6-Vollständigkeit | WIDERLEGT (Vollständigkeit) | 16 | — | n.a. |
Caveat: delta ist kein Zeitmaß (zählt Bits, nicht Operationen); DuckDB v1.5.5 (d8cdaa33) geholt, Mechanismus nicht geprüft (l.18).

## T133 — CTOC: zertifizierte Krylov-Hülle, RustedDuck (`theory/T133-ctoc-krylov-rustedduck-reverse-transfer-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| Finding 1 | RustedDuck observable.rs @9498f90 nutzt vollen Krylov-Rang r, nicht r_obs; mit Berlekamp-Massey Ordnung r_obs (Beispiel r=7, r_obs=2) | CLAIMED (Verbesserungsvorschlag) | 7-8 | — | n.a. |
| Finding 2 | Native Build scheitert an beiden Mission-Commits: src/database/conflict.rs:289 E0308 | VSKRIPT (Build-Ergebnis) | 9 | — | n.a. |
| Check | T133_krylov_ctoc_check.py: 14 Familien, Hankel-Rang=r_obs=BM-Komplexität, 0 Gegenbeispiele | VSKRIPT | 10 | — | decide |
| Kosten | arithmetisch O(r^2 log t) != Bitkomplexität (Fibonacci t=2^16: 17 Multiplikationen, 45498 Bit; 5-Zyklus t=2^60: 61 Mult.) | VSKRIPT | 11 | — | n.a. |
| Feldabhängigkeit | Krylov-Rang über Q != über F_2 (M=[[0,1,0],[1,1,1],[1,0,0]], b=e0: 3 vs 2) | BEWIESEN-PI (Beispiel) | 12 | — | decide |
| Lean | Krylov.lean (Invarianz, X^t mod p, Hankel=r_obs): nicht geschrieben | OFFEN | 14 | — | schwer |
Status Bericht: CONDITIONAL / checked; Theorie bekannt (Kalman, Ho-Kalman, BM) (l.3).

## T134 — CRGDL: Cut-Rank-Wachstums-Verlangsamung (`theory/T134-crgdl-cut-rank-growth-deceleration-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| CRGDL-1 (L04/L05) | T Rang-1-Ops ändern rho um <=T, also T_k>=abs(a_rho(k)) | BEWIESEN-PI | 22 | formal/cutrank/CutRank.lean: stage_lower, rank_one_update | kurz |
| exakt R1 | T*_R1(k)=rank(Delta_k) (nur Modell R1; EF/NE nur >=) | BEWIESEN-PI (BFS 4672 Matrizen, 0 Abweichungen) | 14, 23 | CutRank.lean: min_updates_lower, rank_one_decomp | kurz |
| EF | T*_EF(k)=abs(supp Delta_k)>=rank Delta_k | BEWIESEN-PI (trivial) | 24 | — | n.a. |
| L06 | v_k=1/T_k<=c/a_rho(k) | BEWIESEN-PI | 25 | CutRank.lean: speed_bound | kurz |
| L07 CRGDL-2 | rho_k=2^k-1 => a_rho=2^k => v_k<=2^(-k) in R1 | BEWIESEN-PI | 26 | CutRank.lean: exp_sprout, Lcut_rank | kurz |
| Überlappungsfamilie | exakte R1-Kosten 3,7,15,...,2^(k+1)-1 (k<=10) | VSKRIPT (kein allg. Beweis) | 27 | — | decide |
| L08 CRGDL-3 | tau(K)-tau(0)>=rho_K-rho_0 (monoton); P+L<=Arbeit | BEWIESEN-PI | 28 | CutRank.lean: cumulative_time, atomic_bound | kurz |
| L11 CRGDL-4 | untere Schranke allein erzwingt keine Verlangsamung (rho=0,5,6; T=5,1) | BEWIESEN-PI (Zeuge) | 29 | CutRank.lean: lower_bound_not_slowdown | decide |
| L11 hinreichend | a_rho(k+1)>T_k => T_{k+1}>T_k | BEWIESEN-PI | 30 | CutRank.lean: slowdown_suff | kurz |
| L12 CRGDL-9 | konstanter Rang, wachsende Kosten (all-ones d x d: rho<=1, EF-Kosten d^2) | BEWIESEN-PI | 32 | CutRank.lean: allOnes_rank_le | kurz |
| CRGDL-6/8 | zertifizierte Hülle: Beobachtungen überspringen Stufen, O(r^2 log t) arithmetisch | BEDINGT (Bitkosten wachsen) | 33 | — | n.a. |
| CRGDL-7 | T*_C>=f(sprout) für jede Algorithmenklasse mit impliziten Ops | WIDERLEGT für C={Tensor, geschlossene Formen}; OFFEN allg. | 34 | — | n.a. |
| L10 | Hülle erhält Beobachtungen | OFFEN (Krylov.lean ausstehend) | 36 | — | schwer |
Gegenbeispiele (l.38-45): P1 Tensor-Op D_{k+1}=D_k tensor d2 (rho=2^k nach k Ops); P2 DuckDB 1.5.5 Ein-Schlüssel-Join (Rang 1, 4194304 Zeilen bei n=2048, 0.236 s vs 0.003 s); P3 Rang hoch, Kosten runter; P4 eine Beobachtung exponentiellen Rangs in O(k); P5/P6 Zeitsprünge; P7 parallel (Rang-1-Updates kommutieren, Tiefe 1).
Wachstumsrichtung (l.47-53): Basis Binärbaum Tiefe 3 (15 Knoten), 4 neue Knoten/Stufe, 8 Stufen: basitonisch rho=4,8,12,15,15,... (Sättigung 15=abs(V_0)); mesotonisch rho=4; akrotonisch rho=1, Stufenkosten 0.
Verweise: T131, T132, T133, T127.B(b) OFFEN.

## T135 — URMGL: OR-Aggregation, Navigations-Overlay, Drei-Ebenen (`theory/T135-urmgl-or-aggregation-overlay-levels-2026-11-29.md`)
| ID | Aussage | Status | Zeile | Lean | Kand. |
|---|---|---|---|---|---|
| OR-Gegenbeispiel | OR-Aggregation kann F_2-Rang erhöhen: Aor (4x3, rank<=2) -> Aor' (3x3: 111/101/011, rank 3) | BEWIESEN-PI (Lean) | 9 | formal/cutrank/CutRank.lean: Aor'_is_or, Aor'_rank, Aor_rank_le, or_aggregation_raises_rank | decide |
| OR-Merge | a v b=a+b+ab; Ersatz von a,b durch a v b erhöht Spandimension um <=1 | BEWIESEN-PI (Lean) | 10 | CutRank.lean: or_merge_le | kurz |
| disjunktes OR=XOR | a*b=0 => keine Erhöhung | BEWIESEN-PI (Lean) | 11 | CutRank.lean: or_merge_disjoint | kurz |
| OR-Merge-Zensus | 4x3: Delta{0:17196,-1:7056,-2:108,+1:216}; 4x4: {0:181896,-1:199440,-2:9720,+1:2160}; jedes +1 hatte überlappende Träger; Delta<=1 immer | VSKRIPT | 12 | — | decide |
| Navigations-Overlay | alle Cross-Cell-Kantenendpunkte in B, s,t in B: Walk mit Kosten c in E gdw im Overlay | BEWIESEN-PI (Lean) + 400 Digraphen | 13 | CutRank.lean: Reach, overlay_sound, overlay_complete_aux, overlay_exact | schwer |
| überlappende Zellen | Exaktheit gdw gemeinsame Knoten in B: 0/400 Abweichungen mit, 10/400 ohne | VSKRIPT | 14 | — | decide |
| algebraisch<=Navigation | rho(S,V\S)<=min(abs(dS),abs(d(V\S))); 32768 Graphen x 20 Schnitte, 0 Verletzungen, strikt 143360, gleich 512000 | BEWIESEN-PI (trivial) + VSKRIPT | 15 | — | kurz |
| URMGL-10 strikte Lücke | Cut-Rank 1, aber 2 Interface-Knoten nötig (Zeuge dist x->z=y->z=2; via a1: x 2, y 6; via a2: x 6, y 2) | BEWIESEN-PI (Zeuge) | 16 | — | decide |
| Kronecker | rank(P tensor M)=rank P*rank M; 3000 Fälle | EXTERN (bekannt) + VSKRIPT | 17 | — | kurz |
| gemischte J/I-Blöcke | fein>=grob (Untermatrix); keine Schranke fein<=d*grob (5/400 Fälle >4*grob) | BEWIESEN-PI (unten) / VSKRIPT (oben) | 18 | — | n.a. |
| C5[K_d] | Cut-Rank 2 für alle d | VSKRIPT | 19 | — | decide |
Lean: 59 Sätze, 0 Fehler, kein sorry; Axiome in {propext, Classical.choice, Quot.sound} (l.21). Unabhängige FruitStack-Verifikation: ausstehend (l.3). Graphify zählt Inter-Community-Kanten (export.py Z.637-648), keine XOR/OR-Aggregation (l.33-35).

---

## SCHLUSSLISTE (Block T091-T135)

### A. WIDERLEGT / zurückgenommene Aussagen (mit Beleg)
1. T91 Sec.3: "log2 w = Theta(sqrt t log(tq))" — REFUTED, Codex Audit 4 (T91 l.33).
2. T93 (rank-degree): "Gegenmodell 1 hat J_z=0 für z=Eins-Tabelle" mit J_z=codim+deg — REFUTED (T93 l.27; Mandat l.12-14); Ersatz J' mit nu.
3. T93 (bingo) §9: "für s=N^Omega(1) ist MMW-Aussage falsch" — zurückgenommen; §13 Gemini-Fingerprint-Orakel durch Kernargument widerlegt (l.104).
4. T95 E3/E4/E5/E9: Orakel-Gate-Version (E3), zustandsabhängige Updates (E4), langreichweitige Verdrahtung (E5) als Schranke REFUTED; K_{n,n}-Trennung (E9) zurückgenommen.
5. T97 Sec.4: Implikation "H => poly TT-Rang => Produktform" — REFUTED am ersten Pfeil (l.10, 24).
6. T98 Addendum §1 / Owner-Text: Konvention "x_i=1-b_i" — durch T101 §2 korrigiert (a)-(c), Abschlussausgabe zurückgezogen (T101 l.9).
7. T100 P1 (per_n=2^(n^2) f^_n(X,1/2)) — für Booleschen Matching-Indikator FALSCH (T106 Korrekturnotiz Pkt. 2, l.16); aus Beweiskette entfernt.
8. T101 (L4): "T52 => Ein-Vorkommen-Eigenschaft" — FALSCH (Gegenbeispiel x0 in 3 Klauseln, l.5).
9. T106 Caveat-1: Fixing-Klausel (x_i,c0,c1) kodiert b_i nicht — korrigiert (l.4).
10. T107: Owner-Tabelle "k=2, Modulo 3: keine blinden Formeln" — falsch, B(2,3)=3 (l.12).
11. T109 (PI-Anweisung): "Vier-Familien für alle n>=4" — falsch bei n=5 (Bull, C5); gilt für n>=6 (T109 l.18; T116 l.43).
12. T110 S5 / T111 V7: Vermutung "Boolean-Minimalität beseitigt Primpotenz-Sensitivität" — REFUTED für n=k+4 (T111 l.9).
13. T114 §4: "q_min=(r-a+1)(r-1)+1 optimal" — FALSCH (Gegenbeispiele a=1 und anderer Rest, l.11-15).
14. T115: Tabellenzeile "477->261" nicht reproduzierbar (altes q=495); n=2610 vs gemessen 2349 (l.18); T117 (Mandat) l.15 übernimmt.
15. T117 (Bericht) §4: "blockiert unbedingt" (PO-U / Alternation-Trading) — zurückgezogen (l.44).
16. T118: Boolesche Version H118.5 — in T122 §3 als formuliert REFUTED (Transkript-Lemma).
17. T120 C1: T50 MT als allgemeines Prinzip FALSCH — nur BEDINGT auf [HC] Thm 1.1 (EXTERN).
18. T124 §3 / H124.1: "ESPACE nicht in DTIME(2^{n^2}) (Raum/Zeit-Hierarchie)" — UNGÜLTIG als gesichertes Faktum (Korrektur 2026-11-30, T155 B2, l.59).
19. T125 §2: Owner-Sec.5 "Exact-One-Übersetzung + ACC-SAT => P!=NP" — keine hinreichende Kette (Korrektur).
20. T127 §3: Zustands-/Informationsrouten zu B für allgemeine Algorithmen REFUTED; §5 Gradwachstum als Zeitmaß REFUTED.
21. T128 §7 / T129: Einbit-Absorption als Abschlussroute REFUTED (unbedingter Satz s<CC(D*)<=s+n); T128 F13-Label (Review: "kein Theorem"), De-Morgan-Zählung (korrigiert auf s+2n+3); T129 "k<=N für n>=7" (korrekt n>=12).
22. T131/T132: UCGRL-6-Netto-Rang-Modell als vollständig — REFUTED durch UCRPML-7; T134 CRGDL-7 für implizite Ops REFUTED.

### B. DO-NOT-RE-ATTACK
Der Block enthält KEINE Berichtszeile mit dem wörtlichen Vermerk "DO-NOT-RE-ATTACK" (gezielte Suche in den gelesenen Abschnitten; die vollständige Lektüre von T93-bingo, T112, T128, T129 war stichprobenhaft). Sinngemäß als geschlossen/blockiert markierte Routen (keine wörtlichen DO-NOT-Vermerke):
- T96 Sec.4: USCCL-Breitengesetz, T77/T80-Matrixrang, CJW-Nerode-Rang als Kostenschranken "blockiert" (nur für repräsentationserhaltende Algorithmen gültig).
- T123 §6 / T126 L126.1: "P=NP => kompakte EXP-Tableaus" ist äquivalent zu P!=NP (kein Schritt zu P!=NP).
- T127 §7 / T128 §7: Einbit-Absorption, reine Zustands-/Informationszählung: BARRIER/REFUTED; T129 Paket C: Gate-Elimination-Transfer BARRIER.
- T129 l.123, 157-158: H129.1 archiviert; T127.B(b) pausiert (RECHENZEIT) bis neuer präziser Mechanismus.

### C. Auffällige Querverweise / Inkonsistenzen
- Mehrfachbelegung von T-Nummern: T93 (2 Berichte), T101 (L4-Bericht vs. Z6-Mandat -> T104), T110 (Mandat Spektrum vs. Worker -> T116), T117 (Bericht vs. Mandat), T118 (Bericht vs. PIT-Mandat), T126 trägt Owner-Namen "T120", T123 "T119 affine gate reduction".
- T98 Addendum Konvention x_i=b_i vs. Owner "x_i=1-b_i" — durch T101 klargestellt.
- T93 §16 "OpenAI-Schranke UNVERIFIED" vs. T120 "KORREKT gelesen" — beide Fassungen stehen.
- T100 P1 steht in T101(L4) als Basis für P1/P2, in T106 als falsch entfernt.
- T110 S5 vs. T111 V7 (siehe A.12).
- T115 "477->261": T117 Mandat bestätigt 495.
