> **Superseded (6 December 2026):** the content of this file is integrated, with corrections, into `PNP-001_V27_Paper_EN.md` (§6.6–6.7, §8.5–8.6). Use the paper.

# PNP-001 V27 – Abgleich: Satz 12 bis Proposition 17

Stand 6. Dezember 2026. Diese Datei vergleicht die vier Aussagen mit dem, was in `PNP-001_V27_Paper_EN.md` (V27) tatsächlich bewiesen ist. Wo eine Aussage im Paper fehlt, steht der Beweis in Abschnitt 2 dieser Datei.

## 1. Ergebnis je Aussage

| Aussage | in V27 bewiesen? | Stelle | Abweichung |
|---|---|---|---|
| Satz 12 – Selektor | **ja** | Def. 8.3, Satz 8.4, Folgerung danach; Satz 8.1; Satz 9.3 Nr. 8; Prop. 9.7 | In V27 heißt die Auslöseliteral-Festlegung $s=0$, mit einem eigenen $t_i$ je Klausel. Die Gegenüberstellung „Graduntergrenze im Ast $s=1$ ⇒ keine Laufzeituntergrenze“ ist nur sinngemäß enthalten, als Trennung zwischen blinder Festlegung und Astabschluss. Lean deckt nur den Ast $s=0$ ab. |
| Satz 13 / Kor. 14 – Rekonstruktion auf festem Dualraum | **zeitlich ja, Speicher nein** | Satz 6.8, Kor. 6.9, Kor. 8.7 | V27 erreicht $O(m\,d_D\,2^{d_D})$ mit $2^{d_D}=2^{k-\rho}$ ($k=2m$), braucht dafür aber **exponentiellen Speicher** ($m2^{k}$ bzw. $2^{k}$ Bit). Der Beweis mit polynomialem Speicher fehlte und steht unten als **Satz A**. Die Bemerkung nach Kor. 6.9 („Parameter müssen nicht fallen“) ist für Portfestlegungen zu pessimistisch und wird durch Satz A korrigiert. |
| „derselbe beste der vier Exponenten für Zeuge wie Entscheidung“ | **ja** (mit Satz A auch mit polynomialem Speicher) | Kor. 8.7, Satz 9.2 | Die Phasenauswertung kostet einen Faktor $\le n$ (Selbstreduktion; $h$ steigt nicht). Fibonacci und Packung liefern den Zeugen direkt. |
| „Nach T363-Kontraktion: ein Aufruf am Rest + Rückwärts-Lifting“ | **ja** | Verfahren $\mathcal A$ (Satz 9.1), Satz 8.6 | — |
| „Phase D entbehrlich“ | **nicht geprüft** | — | Der Begriff „Phase D“ kommt im Paper nicht vor. Diese Aussage kann ich ohne Quelle nicht bestätigen. |
| Lemma 15 – zwei Blöcke mit drei von vier Punkten derselben Ebene | **sinngemäß ja, nicht als eigenes Lemma** | Lemma 6.4/Satz 6.5 (Absorption); die Wirkung ist in Satz 6.6/6.10 enthalten | Die paarweise Verschmelzung zu einer ganzen Ebene war nicht ausformuliert. Sie steht unten als **Lemma B**. |
| Prop. 17 – Verklebung über eine Schnittstelle mit $2^s$ Werten durch ein lineares System | **nein, in dieser Form nicht** | Prop. 8.5 ist Tabellenverklebung mit Rückzeigern, Kosten $2^{2w}$ | Die Bedingung „ein einziges lineares System“ fehlte. Sie steht unten als **Proposition C**. |
| Schlussabsatz (äußere Schranke vs. konstruktiver Lift; allgemein unbewiesen; keine Untergrenze) | **ja, deckungsgleich** | §11.1, §11.3, §12 | — |

## 2. Ergänzte Beweise

Bezeichnungen wie in V27, §6: Syndromform $\mathrm{SY}(V,(S_j),t)$ mit $V=\mathbb F_2^{k}$ ($k=d_D$ nach Satz 6.3), $|S_j|\le3$. Jedes $s\in S_j$ hat ein Gewicht $w_j(s)\ge1$, die Anzahl seiner Urbilder in $\mathcal A_j$.

### Satz A (Zeuge auf festem Dualraum mit polynomialem Speicher)

**Aussage.** Ein Zeuge wird in $O(m^2k\,2^{k})$ arithmetischen Operationen auf Zahlen mit $O(m+k)$ Bit konstruiert. Der Speicher ist polynomial in $N$. Mit $k=d_D=2m-\rho$ ist das $O^\*(2^{2m-\rho})$.

**Beweis.**
1. *Zählen.* Nach der Fourier-Darstellung (V27, Bemerkung zu Satz 6.8) gilt
   $$\#(t)=2^{-k}\sum_{\lambda\in\mathbb F_2^k}(-1)^{\lambda\cdot t}\prod_{j}\widehat{w_j}(\lambda),\qquad \widehat{w_j}(\lambda)=\sum_{s\in S_j}w_j(s)(-1)^{\lambda\cdot s}.$$
   Man durchläuft $\lambda$ nacheinander. Jeder Summand kostet $O(mk)$, gespeichert werden nur $\lambda$ und eine laufende Summe vom Betrag $\le 3^m\cdot\max w$. Die Zeit ist also $O(mk2^k)$, der Speicher polynomial.
2. *Portfestlegung.* Beim Festlegen von Port $j$ auf $s\in S_j$ wird $S_j$ durch $\{s\}$ ersetzt. Dabei ändern sich nur die lokale Tabelle $w_j$ und damit der Faktor $\widehat{w_j}$. Die Matrix $L$, der Raum $V$ und das Ziel $t$ bleiben gleich, also auch $k$. Darin liegt der Unterschied zur Variablenfestlegung, bei der die Parameter nicht fallen müssen.
3. *Selbstreduktion.* Für $j=1,\dots,m$ wählt man das erste $s\in S_j$, für das die Anzahl der Lösungen positiv bleibt. Wenn $\#(t)>0$ vor Schritt $j$ gilt, dann ist $\#(t)=\sum_{s\in S_j}\#_{j\leftarrow s}(t)$, also hat mindestens ein $s$ eine positive Anzahl. Das kostet höchstens $3m$ Zählungen.
4. *Lift.* Zu jedem $s_j$ wählt man ein Urbild und löst $Kz=(u,c)$ wie in Satz 6.3. Danach folgt das Rückwärts-Lifting nach Satz 8.6, Kosten polynomial. $\square$

**Evidenz.** `supplement/port_fixing_check.py` vergleicht das Verfahren mit Brute Force: 3000 Zufallsinstanzen mit $k\le5$, $m\le6$, davon 1974 lösbar, 0 Fehler, jeder Zeuge geprüft. Das ist Evidenz, kein Beweis.

### Lemma B (Ebenen-Kompensation zweier Blöcke)

**Aussage.** Seien $S_1=a_1+\{0,e,v\}$ und $S_2=a_2+\{0,e,v\}$ mit $P=\langle e,v\rangle$ und $\dim P=2$. Dann gilt
$$S_1+S_2=a_1+a_2+P.$$
Man darf beide Blöcke also durch den affinen Block $a_1+a_2+P$ ersetzen. Diesen absorbiert Lemma 6.4 symbolisch, ohne Aufzählung. Allgemeiner reicht für die Gleichheit, dass beide Blöcke dieselbe Differenzmenge $\{e,v,e+v\}$ haben.

**Lift.** Ein Zielpunkt $p\in a_1+a_2+P$ wird über $p'=p+a_1+a_2$ zerlegt:

| $p'$ | $(s_1,s_2)-(a_1,a_2)$ |
|---|---|
| $0$ | $(0,0)$ |
| $e$ | $(e,0)$ |
| $v$ | $(v,0)$ |
| $e+v$ | $(e,v)$ |

Kosten $O(k)$.

**Beweis.** Es gilt $\{0,e,v\}+\{0,e,v\}=\{0,e,v,e+v\}=P$, die vier Fälle stehen in der Tabelle. Erfüllbarkeit und Lift bleiben erhalten, denn das ist ein Spezialfall der Minkowski-Summe zweier Blöcke. $\square$

**Wirkung.** Ein Paar starrer Blöcke, die nach Satz 6.5 übrig bleiben, wird zu einem affinen Block. Die nachfolgende Absorption senkt $k'$ um 2.

### Proposition C (Verklebung durch ein lineares System)

**Voraussetzung.** Zwei Teile $A$ und $B$ eines Hypergraphen teilen eine Schnittstelle $I\cong\mathbb F_2^{s}$, hat also $2^s$ mögliche Werte. Für jede Seite $X\in\{A,B\}$ sind gegeben:
- die **exakte** Menge der erreichbaren Randwerte $R_X=r_X+U_X$, als affiner Unterraum mit Basis;
- eine berechenbare Liftabbildung $\ell_X:R_X\to$ Teilzeugen mit polynomialen Kosten.

**Aussage.**
1. Ein gemeinsamer Zeuge existiert genau dann, wenn $r_A+r_B\in U_A+U_B$ gilt.
2. Ein gemeinsamer Randwert $\beta=r_A+u_A=r_B+u_B$ ergibt sich aus **einer** Gauß-Elimination des Systems $[U_A\ U_B]\binom{x}{y}=r_A+r_B$. Kosten: $\mathrm{Gauss}(s,\dim U_A+\dim U_B)$.
3. Der gemeinsame Zeuge ist $\ell_A(\beta)\cup\ell_B(\beta)$.

**Beweis.** Die Teilzeugen passen genau dann zusammen, wenn sie auf $I$ übereinstimmen, also wenn $R_A\cap R_B\neq\emptyset$ ist. Das ist die angegebene lineare Bedingung. $\square$

**Grenze.** Das Wort „exakt“ ist wesentlich. Eine affine Gleichung, die nur für alle erreichbaren Randwerte gilt ($R_X\subseteq r_X+U_X$), ist eine **äußere Schranke**. Ein Punkt im Schnitt der Hüllen muss dann nicht erreichbar sein und hat keinen Lift; ein Beispiel ist die Hülllücke in V27, Prop. 7.6. Proposition C gilt genau für Klassen, in denen $R_X$ affin ist, etwa nach Absorption (Satz 6.5), bei gemeinsamer Richtung (Satz 6.6) oder auf der Hülle (hull-exact). Für beliebige nichtlineare Teilrelationen ist der Übergang in polynomialer Gesamtarbeit **nicht bewiesen**. Das ist keine untere Schranke für die evolutionäre Architektur.

## 3. Status

- **Bewiesen in V27:** Satz 12; der Zeitteil von Satz 13 und Korollar 14; die Exponentengleichheit von Zeuge und Entscheidung; die Wirkung von Lemma 15.
- **In dieser Datei ergänzt und bewiesen:** Satz A (polynomialer Speicher), Lemma B (Ebenen-Kompensation), Proposition C (Verklebung durch ein lineares System, mit exakter Voraussetzung).
- **Nicht geprüft:** „Phase D entbehrlich“, weil der Begriff im Paper fehlt. Ebenso der Wortlaut-Abgleich mit dem Astra-Manuskript, das nicht auf dem Server liegt.
- **Noch nicht im Paper:** Satz A, Lemma B und Proposition C stehen nur in dieser Datei.
