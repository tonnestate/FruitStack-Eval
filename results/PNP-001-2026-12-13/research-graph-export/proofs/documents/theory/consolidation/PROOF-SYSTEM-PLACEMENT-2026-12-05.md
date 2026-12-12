# Einordnung des Zyklus T363 §23.21 in Beweissysteme, und Folge für BRL (2026-12-05)

Bearbeiter: Claude (Opus 5.5), Subagent. Methode: Wissenschaftliche Methode aus `/root/.claude/CLAUDE.md`.
Read-only bis auf diese Datei. Keine neuen Experimente, kein Code, keine neuen T-Nummern.

## 0. Kernaussage (Kurzfassung)

- **Lemma Ü (Übersetzung).** Jede UNSAT-Ausgabe der Prozedur aus T363 §23.21 lässt sich in eine
  Refutation im **Polynomial Calculus über F₂ (PC_F₂, mit Boolean-Axiomen)** übersetzen. Das gilt für
  den ganzen Zyklus: Cl/PHASE, XOR/Gauß, Polar-/AND-Kontraktion, FORCE2, die zertifizierten affinen
  Retraktionen §18, §20.2 und §23.14, und die 3^{ν₀}-Auswertung am blockierten Rest.
  Gradschranke: **deg ≤ C₀ + 2ν₀ + δ**. Dabei ist C₀ ≤ 6 eine Konstante, ν₀ die Packungsgröße am
  blockierten Rest und δ die Schachteltiefe echter zweiseitiger Fallsplits (im Zyklus §23.21 ist δ = 0).
  Status: **BEDINGT**. Die Prosa-Herleitung (§2) ist vollständig, aber weder formalisiert noch
  unabhängig geprüft.
- **Untergrenze.** Es gibt explizite UNSAT-Familien in **positiver 1-in-3-Kodierung** mit
  PC_F₂-Grad Ω(N):
  - Lauria–Nordström-Graphen, ZITAT, Primärquelle in dieser Sitzung gelesen;
  - zufällige 3-CNF über Alekhnovich–Razborov, ZITAT über T138; T138 hat die Primärquelle gelesen.
- **Folge.** Auf diesen Familien muss am blockierten Rest **ν₀ ≥ (cN − 6)/2 = Ω(N)** gelten.
  **BRL (ν₀ = O(log N)) ist für den Zyklus in der dokumentierten Form WIDERLEGT, BEDINGT auf Lemma Ü.** [Korrektur PI 2026-12-05 nach `REFUTER-LEMMA-U-2026-12-05.md`: gilt nur für die Fassung ohne §20.2 CSPLIT; mit CSPLIT wächst der Grad um 1 pro bedingtem Commit, δ = 0 war falsch angesetzt.]
  Damit ist auch die 3^{ν₀}-Auswertung dort 2^{Ω(N)}.
- **Kein Ausweg innerhalb der dokumentierten Operatoren.** Die nichtlineare Substitution p := uv ist
  *keine* Extension: Die Vorwärtsabbildung φ(x) = x + λ(x)d ist linear. Die Retraktionen sind
  *affine* PR-artige Regeln und bleiben deshalb gradtreu. Allgemeines PR verlässt PC dagegen.
- **Konfidenz** für „BRL in dokumentierter Form falsch“: **≈ 0.80** (Herleitung in §6).

## 1. Korpus (gelesen, gezielt)

- T363 §16 (Cl, PHASE, affine Barriere), §18 (Retraktion, Identität 18.1, Zertifikat 18.2), §19.2,
  §20.1–20.6, §21.1–21.5, §21.7/21.9 (Z. 652–697: ν₀, 4^{ν₀} → 3^{ν₀}), §23.14, §23.19 (A)–(G),
  §23.20 (1), §23.21.
- FINAL-PROOF-CHAIN-STATUS Z. 40–92: BRL-Aussage „für jeden blockierten Rest ν₀ = O(log N)“.
- Frühere Einordnungen:
  - T150 Z. 7/76–80: das ältere Kopplungsverfahren ist ein Res(⊕)-Subsystem.
  - T208 §1/§3: Porting-Prinzip; die eigenen Gesetze haben PC-Grad ≤ 3.
  - T213 §5: LN „from memory“, ungeprüft.
  - **T138 §2–§5:** Gadget, Substitution und Gradtransfer sind BEWIESEN. Für die
    Exact-One-Kodierung Φ_F zufälliger 3-CNF gilt D_PC^{F₂} = Ω(N); die Quelle ist
    Alekhnovich–Razborov 2003, Kor. 4.7, im Original gelesen.
- Research graph: **nicht abgefragt**. T138, T208 und T213 deckten den Bedarf. Die Lücke ist
  ausdrücklich offen, nicht stillschweigend übergangen.

**Setting aus dem Korpus.**
- Das Positive-1-in-3-Constraint (x, y, z) wird über F₂ als {x+y+z+1, xy, xz, yz} geschrieben.
- Nach Parity-Auflösung arbeitet man auf einem affinen Raum S mit Generatoren q_j = a_j·b_j,
  das sind Produkte affiner Formen.
- Eine Refutation entsteht, wenn Cl die Konstante 1 als Linearkombination erzeugt (§16.1), oder wenn
  alle 3^{ν₀} affinen Systeme am blockierten Rest inkonsistent sind (§21.7/21.9).
- Cl multipliziert *nicht* mit Variablen. Es bildet nur Linearkombinationen der auf S eingeschränkten
  q_j (Grad 2).

## 2. Lemma Ü — Herleitung (Prosa; Status BEDINGT)

**Vorhersage (vor der Herleitung, Regel 3).**

| Teil | Vorhersage | Prior | Ergebnis |
|---|---|---|---|
| Cl/XOR in PC_F₂, Grad O(1) | ja | 0.9 | CONFIRMED (Ü1) |
| Polar-Kontraktion in PC_F₂ ohne Extension | unklar, eher Extension-artig | 0.4 für „ja“ | ja, Grad 3 (Ü2) |
| Retraktionen §18/§20/§23.14 verlassen PC (PR-artig) | ja | 0.55 | **FALSIFIZIERT**: affin, gradtreu (Ü4) |
| 3^{ν₀}-Auswertung = PC-Grad O(ν₀) | ja | 0.9 | CONFIRMED (Ü5) |

### Grundfakten (Standard)

- (F1) In PC_F₂ mit Boolean-Axiomen x_i² = x_i ist der Grad invariant unter affinen
  Koordinatenwechseln und affinen Substitutionen x := Ay + b. Grund: Jede Zeile hat danach höchstens
  denselben Grad. Die Boolean-Axiome der neuen Formen folgen in Grad 2, denn
  (Σx_i)² − Σx_i ≡ Σ(x_i² − x_i) über F₂.
- (F2) Fallsplit auf eine affine Form w: Aus Refutationen von Γ∪{w} und Γ∪{w+1} vom Grad D erhält
  man eine Refutation von Γ vom Grad D+1. Man multipliziert die erste mit (w+1), die zweite mit w und
  benutzt w(w+1) ≡ 0.
- (F3) Eine Ableitung von p aus Γ∪{w+1} vom Grad D liefert w·p aus Γ vom Grad D+1.

### Die Schritte

**Ü1 (Cl, PHASE, XOR).**
- Einschränkung auf S = {e_k = 0} ist die affine Projektion ι∘π. Es gilt
  q∘ι∘π − q ∈ ⟨e_k⟩ mit linearen Multiplikatoren, also Grad 2.
- Eine Linearkombination Σλ_j q_j|_S, die affin ist, ergibt sich ebenso in Grad 2.
- Gauß ist Grad 1.
- Iteration erhöht den Grad nicht: Abgeleitete Zeilen haben Grad ≤ 2 und werden als Prämissen
  wiederverwendet.

**Ü2 (Polar-/AND-Kontraktion, §23.19 (D), §23.20).**
- Die Kontraktion entlang (d, λ, q⋆) mit Δ_d q⋆ ≡ 1 hat die *lineare* Vorwärtsabbildung
  φ(x) = x + λ(x)d nach H = ker λ.
- Für Boolesche Funktionen gilt q(x + t·d) = q(x) + t·Δ_d q(x) (t ∈ F₂), und Δ_dΔ_d ≡ 0 über F₂.
  Daraus folgt die Polynomidentität modulo Boolean-Axiome:

      q_j'∘φ = q_j + q⋆·c_j,   c_j = Δ_d q_j affin, q⋆ ∈ span{q_k}.

  Das ist eine PC-Ableitung vom Grad 3.
- Nach (F1) ist eine Refutation des kontrahierten Systems in y ∈ H, zurückgezogen über das lineare φ,
  eine Refutation in x vom gleichen Grad.
- Induktiv über die Runden: Die Komposition linearer Abbildungen ist linear. Die zurückgezogenen
  Generatoren bleiben vom Grad ≤ 2, weil §23.19 (B) die Gradtreue sichert und lineare Abbildungen den
  Grad erhalten. Jede Runde kostet also Grad 3.
- **Keine Extension-Variable.** p wird eliminiert, nicht eingeführt. Die nichtlineare Umkehrung
  x = y + q⋆(y)d wird nur für die Zeugenrekonstruktion gebraucht, die für UNSAT irrelevant ist.

**Ü3 (FORCE2, §17/§18.2 Schritt 1).**
- Eine einseitige Probe gilt: Cl refutiert S ∧ ℓ = 1, und daraus wird ℓ = 0 geschlossen.
- Nach (F3) ist das Grad ≤ 3+1 = 4.
- Die abgeleitete Tatsache ist affin (Grad 1). Sequentielle Proben akkumulieren deshalb keinen Grad.

**Ü4 (zertifizierte affine Retraktionen).**

- **§18.2.**
  - R(z) = z + ℓ(z)·d mit a·d = 1 ist eine *affine* Abbildung. Es gilt ℓ∘R ≡ 0 identisch.
  - Nach 18.1 gilt q_j∘R = q_j + ℓ·r_j mit affinem r_j.
  - Das Zertifikat verlangt, dass r_j auf S₁ = Cl(S ∧ ℓ = 1) verschwindet. Dann ist r_j aus
    Γ∪{ℓ+1} in Grad ≤ 3 ableitbar, und ℓ·r_j nach (F3) in Grad 4.
  - Sei π eine Refutation von Γ ∧ {ℓ} vom Grad D. Nach (F1) ist π∘R eine Refutation von
    {A∘R : A ∈ Γ}. Jedes A∘R ist aus Γ in Grad ≤ 4 ableitbar. Zusammen ergibt das eine Refutation von
    Γ vom Grad max(D, 4).
- **§23.14 retract3.**
  - Die Abbildung R(z) = z + d_{val(z)} ist quadratisch.
  - Ersetzt wird sie durch R'(z) = z + ℓ·d₁₀ + k·d₀₁ (Ziel t = 00; die anderen Ziele analog). R'
    stimmt mit R auf {ℓk = 0} überein und ist affin.
  - Aus (C1) folgen identisch ℓ∘R' ≡ 0 und k∘R' ≡ 0.
  - Für die Generatoren gilt

        q_j∘R' = q_j + ℓ·Δ_{d₁₀}q_j + k·Δ_{d₀₁}q_j + ℓk·B_{q_j}(d₁₀, d₀₁).

  - Nach (C2) ist Δ_{d_v}q_j eine der Formen k_j, ℓ_j, ℓ_j+k_j+1, die auf S_v = Cl(S ∧ val = v)
    verschwinden.
  - Es gilt ℓ·Δ = ℓ(1+k)·Δ + ℓk·Δ. Der erste Term hat Grad ≤ 3+2. Der zweite liegt im Ideal, weil
    ℓk ein Generator ist. Insgesamt ist das Grad ≤ 5.
- **§20.2 bedingte Retraktion.**
  - Die Richtung hängt vom Ast γ ab: R(z) = z + ℓ(γ·d₁ + (1+γ)·d₀) mit affinem γ.
  - Statt dieser quadratischen Form wird die affine Form R'' = z + ℓ·d₀ + (ℓγ)·(d₁+d₀) benutzt.
    Präziser: Man splittet nach (F2) auf γ und wendet in jedem Ast die §18-Simulation an. Das kostet
    höchstens +1, also Grad ≤ 6.
- **Warum allgemeines PR das nicht erfüllt.**
  - Die Zeugenabbildung von PR/SPR ist x ↦ x auf ¬α und x ↦ x∘ω auf α. Ihr Grad ist |α|+1.
  - Sequentielle PR-Schritte multiplizieren deshalb den Grad.
  - Das ist konsistent mit polynomiellen PR⁻/SBC⁻-Refutationen von PHP (Heule–Kiesl–Biere;
    Bonacina et al., §20 von T363) neben Razborovs PC-Gradschranke.
  - Die T363-Retraktionen sind der *affine* Spezialfall. Bei ihm bleibt der Grad erhalten.

**Ü5 (3^{ν₀}-Auswertung, §21.7/21.9).**
- Man fixiert die 2ν₀ Formen von W₀. Das ist ein Entscheidungsbaum der Tiefe 2ν₀ auf affinen Formen.
- In jedem Blatt wird jeder Defekt affin:
  - entweder (ℓ_j − β)·k_j ∈ Ideal, Grad 2;
  - oder ℓ_j(k_j − ℓ_j − c) ∈ Ideal, Grad 2.
- Danach folgt Gauß.
- Nach (F2) ergibt das Grad ≤ 2 + 2ν₀.

**Zusammensetzung.**
- Jede UNSAT-Ausgabe ist eine PC_F₂-Refutation der Eingabe-Axiome vom Grad ≤ max(6, 2 + 2ν₀) + δ.
- Im Zyklus §23.21 ist δ = 0.
- Die Größe ist poly(N) · N^{O(ν₀)} Monome. Für den Gradschluss wird sie nicht gebraucht.

**Offene Prüfpunkte für Lemma Ü** (darum BEDINGT):
- (i) Unabhängige Prüfung von Ü2 und Ü4, besonders der Polynomidentitäten modulo Boolean-Axiome.
  Lean wäre möglich: Es sind punktweise Identitäten in ≤ 9 Skalaren, analog `shift_prod` und
  `retract_identity`.
- (ii) Ob die Rust-Implementierung `factorsel` Operatoren enthält, die nicht in T363 §16–§23.21
  dokumentiert sind (CSPLIT-Schachtelung, ALLV, Greedy-NAND-Meta-Instanz). Die Meta-Instanz liefert
  nur das Zertifikat d; das Zertifikat wird geprüft, und R bleibt affin. Unkritisch, falls dokumentiert.
  Nicht geprüft, weil Code-Lektüre außerhalb des Auftrags lag.

## 3. Anwendbare Untergrenzen (exakte Aussagen)

**U1 — Lauria–Nordström, CCC 2017 (arXiv:2306.00125). ZITAT, Volltext gelesen 2026-12-05.**
- Kodierung (2.2a–c), Boolesche Variablen x_{v,j}:
  - Σ_j x_{v,j} = 1;
  - x_{v,j}x_{v,j'} = 0 für j ≠ j';
  - x_{u,j}x_{v,j} = 0 für (u, v) ∈ E.
- Thm 3.7: „For any integer k ≥ 3 there is an efficiently constructible family of graphs {G_n} with
  O(k⁴n) vertices of degree O(k²) that do not possess k-colourings, but for which the corresponding
  system of polynomial equations (2.2a)–(2.2c) require degree Ω(n), and hence size exp(Ω(n)), to be
  refuted in polynomial calculus.“
- Kopf von §3: „(over any field)“. Thm 1.1: „regardless of the underlying field“. Der Beweis läuft über
  FPHP auf beschränkt-gradigen bipartiten Graphen [MN15], per PC in konstantem Grad reduziert.

**Transfer nach Positive 1-in-3 (BEWIESEN, elementar; hier hergeleitet).**
- Konstruktion G ↦ P(G):
  - pro Knoten ein Constraint 1-in-3(x_{v,1}, x_{v,2}, x_{v,3});
  - pro Kante und Farbe ein Constraint 1-in-3(x_{u,c}, x_{v,c}, z_{uvc}) mit neuem z.
- Die Konstruktion ist positiv und equisatisfiable. N = 3|V| + 4·3|E| = O(n).
- Substitution z := 1 + x_{u,c} + x_{v,c} ist affin. Unter ihr gilt modulo x² = x:
  - x + y + z + 1 ↦ 0;
  - xz ↦ xy und yz ↦ xy, also (2.2c);
  - die Knoten-Constraints sind über F₂ wörtlich (2.2a) und (2.2b).
- Nach (F1) wird eine PC_F₂-Refutation von P(G) vom Grad D zu einer vom Grad ≤ max(D, 2) für (2.2).
- Daher gilt **deg_PC^{F₂}(P(G_n)) = Ω(n) = Ω(N)**.
- Kein Gradverlust, weil die Reduktion affin ist. Die Strukturerhaltung ist hier trivial.

**U2 — Alekhnovich–Razborov 2003, Kor. 4.7, über T138 §3–§5. ZITAT aus T138.**
- T138 hat das Original gelesen. Ich habe es in dieser Sitzung nicht erneut gelesen; für mich ist das
  also eine geprüfte Korpus-Übernahme.
- Aussage: Für zufällige k-CNF F^k_{n,Δ} (k ≥ 3 fest, Δ ≤ o(n^{(k−2)/2})) hat jede PC-Refutation über
  einem beliebigen Körper w.h.p. Grad Ω(n / (Δ^{2/(k−2)} ln Δ)).
- Die Exact-One-Kodierung Φ_F aus T138 §2 ist positiv: Komplemente laufen über E(x, x̄, f), Konstanten
  über das t,f,g,h-Gadget.
- T138 §4 zeigt mit einer Substitution vom Grad ≤ 2 D ≥ ⌈deg_PC(F)/2⌉. Für k = 3 und Δ = 6 folgt
  **D = Ω(N) w.h.p.**

**Weitere, EXTERN (nicht gelesen, nicht benötigt).**
- Razborov 1998, PHP: PC-Grad ≥ n/2+1 über jedem Körper, laut T138 Z. 37 „recalled“.
- Buss–Grigoriev–Impagliazzo–Pitassi: Tseitin mod p über Charakteristik ≠ p, also z. B. Tseitin mod 3
  über F₂.
- Conneryd–de Rezende–Nordström–Pang–Risse 2025: Colouring auf Zufallsgraphen, ECCC TR25-032, nur
  Suchtreffer.
- Tseitin mod 2 und random XOR sind über F₂ **leicht**, Gauß ist im Zyklus. Diese Familien belasten
  BRL nicht.

## 4. Kodierungsfrage (wann überträgt sich eine Untergrenze?)

- Die Bedingung ist eine Substitution σ von den Variablen der Zielkodierung auf Polynome vom Grad ≤ e
  in den Quellvariablen. Unter σ muss jedes Ziel-Axiom aus den Quell-Axiomen in Grad ≤ e' ableitbar
  sein.
- Dann gilt deg_Ziel ≥ (deg_Quelle − e')/e.
- Für lokale Gadgets mit funktional bestimmten Hilfsvariablen ist e, e' = O(1).
- Bei nicht eindeutigen Hilfsvariablen wählt man eine kanonische lokale Fortsetzung (T138: e = 2).
- U1 hat e = 1. U2 hat e = 2.
- Es scheitert, wenn Hilfsvariablen nur global bestimmt sind, etwa Zähl- oder Summen-Gadgets mit
  unbeschränkter Arität. Es scheitert auch, wenn die Zielkodierung andere Charakteristik verlangt:
  Für Tseitin mod 2 gibt es über F₂ keine Untergrenze.
- Hinweis: Das Eingabeformat des Zyklus (q_j-Produkte nach Parity-Auflösung) unterscheidet sich von
  {x+y+z+1, xy, xz, yz} nur durch eine affine Substitution. Nach (F1) gibt das keinen Gradverlust.

## 5. Urteil pro Kandidatsystem (Hypothese H, H0: „keine polynomielle Übersetzung“)

| System P | H | Begründung | Konfidenz |
|---|---|---|---|
| **PC über F₂, beschränkter Grad** | **CONFIRMED (BEDINGT auf Ü)** | §2. Grad ≤ 6 ohne Restverzweigung; poly. Größe (≤ N⁶ Monome pro Zeile) | 0.85 |
| Nullstellensatz F₂, beschränkter Grad | INCONCLUSIVE, Tendenz FALSIFIED | Iterierte Cl- und Kontraktionsrunden brauchen dynamische Wiederverwendung. Statischer NS kann den Grad pro Runde akkumulieren. Fehlende Prüfung: NS-Gradschranke für k gekoppelte Kontraktionsrunden. Für die Folge irrelevant, weil U1 und U2 schon PC (stärker als NS) beschränken | 0.6 für „nicht konstanter Grad“ |
| Reines Gauß / „linear algebra over F₂“ | FALSIFIED | Das Eingabeformat (xy = 0) und der Cl-Schritt (Beispiel §16.1: xy + (1+x)(1+y) = 1+x+y) sind Grad-2-Schlüsse | 0.95 |
| Res(lin_F₂) = Res(⊕) | INCONCLUSIVE | Die Eingabe sind 2-Klauseln linearer Gleichungen; die Restverzweigung ist ein Paritäts-Entscheidungsbaum. Offen ist, ob Res(⊕) den Schluss „Σλ_j a_j b_j affin ⇒ Gleichung“ polynomiell simuliert. Fehlende Prüfung: eine solche Simulation, oder eine Trennung. Folgenlos: Allgemeine dag-artige Res(⊕)-Untergrenzen sind offen (T150 Z. 80, EXTERN); bekannt sind nur baumartige, reguläre und tiefenbeschränkte | 0.5 |
| AC⁰[2]-Frege | vermutlich CONFIRMED (EXTERN: Simulation PC_F₂ ⊆ AC⁰[2]-Frege nicht geprüft) | Folgenlos: keine superpolynomielle Untergrenze bekannt (T208 §2) | – |
| Extended Frege / Extension | nicht nötig | Ü2 zeigt, dass keine Extension-Variable entsteht | – |

**Gegenrichtung (welche Operatoren könnten P verlassen?).** Geprüft wurden:
- polare und AND-Kontraktion: bleibt drin, weil φ linear ist;
- retract3 mit quadratischem R: bleibt drin über das affine R';
- bedingte Retraktion: bleibt drin;
- Pivot-Suche: ist Meta-Ebene ohne Schlussregel.

Was P verlassen **würde**, falls der Zyklus es aufnähme:
- (a) Extension-Definitionen p := uv als *neue* Variable. Mit Extension ist der Grad frei (T138 Lemma B).
- (b) PR-Retraktionen mit nichtlinearer Zeugenabbildung, d. h. bedingte Zuweisungen auf Konjunktionen.
- (c) Schlüsse in anderer Charakteristik (F₃-Gauß, T199/T208) oder ganzzahlige Schlüsse (Cutting
  Planes). Achtung: U1-Instanzen sind für Cutting Planes **leicht** (LN Prop. 1.3), U2-Instanzen nicht.
- (d) §19.1 existentielle Elimination: kubisch, Grad wächst. Diese Elimination ist nicht im Zyklus.

## 6. Konsequenz für BRL und Konfidenz

**Satz (BEDINGT auf Lemma Ü).**
- Sei F = P(G_n) aus U1 (explizit), oder Φ_F aus U2 (w.h.p.).
- Dann hat jeder Lauf des Zyklus §23.21, mit den Operatoren §16–§23.20 einschließlich der
  zertifizierten affinen Retraktionen, der UNSAT ausgibt, am blockierten Rest
  **ν₀ ≥ (c·N − 6)/2**.
- Gibt er nicht UNSAT aus, ist er unvollständig.
- **BRL ist auf diesen Familien WIDERLEGT.** Die 3^{ν₀}-Auswertung kostet dort 2^{Ω(N)}.
- Die Ersatzformen (a)–(c) aus FINAL-PROOF-CHAIN-STATUS sind betroffen, soweit sie nur Operatoren
  dieser Klasse nutzen: MI-21 mit ν\*-Senkung durch affine Restriktionen.
- Polynomielle Auswertung blockierter Reste ist nur mit einem Operator außerhalb von PC_F₂ mit Grad o(N)
  möglich (§5 a–c).
- Kein Schluss auf P ≠ NP: Das ist eine Untergrenze für *diese* Methode (Cook–Reckhow, T208 §2).

**Konfidenz (hergeleitet).**
- Prior für Ü vor der Analyse: 0.6.
- Jeder der fünf Operator-Typen wurde an den Quellformeln geprüft: 18.1, §23.19 (A)/(D), §23.14 (C1/C2),
  §21.7. Likelihood-Verhältnis ≈ 4, damit Odds 1.5 · 4 = 6 und **P(Ü) ≈ 0.86**.
- Residuum: nicht dokumentierte Operatoren in `factorsel` (Prüfpunkt ii) und Rechenfehler in den
  Identitäten (Prüfpunkt i).
- P(U1 oder U2 korrekt und Transfer korrekt) ≈ 0.97: U1 ist gelesen, der Transfer ist affin und trivial.
- Gesamt **≈ 0.83 → gerundet 0.80** für „BRL in dokumentierter Form falsch“.
- Das Urteil steht auf **prototype**, nicht confirmed, bis zur unabhängigen Refuter-Prüfung von Ü.

**Nächste Probe (discovery, exakt).**
- (1) Lean-Formalisierung von Ü2 und Ü4 als punktweise Identitäten:
  - q(x+λ(x)d) + q(x) + λ(x)·Δ_d q(x) = 0;
  - die retract3-Expansion.
  Datei z. B. `lean/T363_PCSim.lean`. Keine neue T-Nummer nötig.
- (2) Unabhängig davon eine Messprobe, *nur nach Freigabe*: P(G_n) für den kleinsten LN-Graphen durch
  `factorsel` laufen lassen und ν₀ am Rest protokollieren. Vorhersage: ν₀ wächst linear in n.
  Kein Lauf in diesem Auftrag.

## 7. Provenienz-Partition

- **Bekannt (Quelle):**
  - PC-Gradtransfer unter lokalen Substitutionen (Standard; T138);
  - Fallsplit-Kosten +1 (Standard);
  - LN Thm 3.7 (gelesen);
  - AR03 Kor. 4.7 (T138);
  - PR ⊋ PC über PHP (Heule–Kiesl–Biere, EXTERN).
- **Keine Vorarbeit gefunden:**
  - die Übersetzung der T363-Operatoren in PC_F₂;
  - die Beobachtung, dass die affinen Retraktionen gradtreu sind, allgemeines PR dagegen nicht.
  - Gesucht in T150, T208, T213, T138 und T363. Der Research graph wurde nicht abgefragt.
- **Ungesucht:**
  - Literatur zu „affine PR“ / „linear redundancy rules“ und deren PC-Simulation;
  - Res(⊕)-Simulation der Grad-2-Auslöschung.

Quellen: [LN arXiv:2306.00125](https://arxiv.org/abs/2306.00125), [LIPIcs CCC 2017](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.CCC.2017.2), [Conneryd et al. ECCC TR25-032](https://eccc.weizmann.ac.il/report/2025/032/download) (nur Suchtreffer).
