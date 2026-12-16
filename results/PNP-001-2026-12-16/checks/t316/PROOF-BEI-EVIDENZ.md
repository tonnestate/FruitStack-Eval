# PRoof bei Evidenz — Vergleich konstruktiver SAT-Verfahren

## Versuchsplan

Die Untersuchung verwendet den bestehenden `quantum_morpher` aus §5.12G des Manuskripts. Der ternäre Suchplan und die Strategien mit Trellis und Fourier dienen als Kontrollen. Die beiden neuen Strategien setzen die binäre Absorption aus §5.12H und das Prinzip widerlegter Optionen aus T363 im bestehenden Syndromsolver um. RustedDuck bleibt auf `3c6ae534f0b2584842a85c790232dbe6e8a7c22d` festgeschrieben. [Manuskript](../../manuscript/PNP-001_FINAL.md) · [T363](../../theory/T363-recursive-branch-contraction-2026-12-05.md) · [Cargo.toml](Cargo.toml)

Vorhersagen vor Ausführung:

| Prüfung | Umfang | Erwartung | Konsequenz bei Abweichung |
| --- | --- | --- | --- |
| Semantik und Rückrekonstruktion | Vollständige kleine Suite und 1.024 feste Stichproben | Jede unbeschränkte Strategie stimmt mit einem unabhängigen Wahrheitswert-Orakel überein. Jeder SAT-Zeuge erfüllt die ursprünglichen Klauseln. | Lauf abbrechen und erste Instanz als Regression sichern. |
| Abbruch | Je Strategie ein Budget von null, zusätzlich ein gezielter Grenzfall | Aufgebrauchtes Budget liefert `UNKNOWN`, solange kein exakter Abschluss vorliegt. | Abbruchlogik vor der Auswertung korrigieren. |
| Sucharbeit | Dieselben Stichproben für alle Strategien | Binäre Absorption und affine Proben sparen bei manchen Eingaben Zustandsaufrufe. Die Nullhypothese ist, dass keine Eingabe weniger Zustandsaufrufe benötigt. Zusätzliche lokale Arbeit kann den Gewinn überwiegen. | Anzahl der Gewinne, Gleichstände und Verluste sowie Probeaufwand ausweisen. |

Die Stichprobe ist deterministisch und dient der Widerlegung, der Regression und dem paarweisen Vergleich genau dieser Eingaben. Die gemessenen Laufzeiten sind Summen eines lokalen Durchlaufs. Sie erlauben keine Aussage über asymptotische Komplexität oder repräsentative Eingabeverteilungen.

## Konstruktion, Korrektheit und Kosten

Bei der binären Strategie partitionieren `{a}` und `{b,c}` die drei Optionen eines gekoppelten Blocks. Beide Teile sind affine Nebenklassen. Die Absorption entfernt den gewählten Block in beiden Alternativen und liefert zu jeder verbleibenden Lösung einen Port im jeweiligen Teil. Für `UNSAT` muss die Unerfüllbarkeit beider Teile feststehen. Ein unterbrochener Teil liefert `UNKNOWN`, sofern kein anderer Teil einen gültigen Zeugen liefert. Beim Produktschritt müssen alle unabhängigen Faktoren erfüllt sein. Deren Hebungen ergeben gemeinsam einen Zeugen. Ohne Budget endet diese Rekursion, weil jede Alternative und jeder Faktor weniger Live-Blöcke für die weitere Suche übrig lässt. [Solver](examples/quantum_morpher.rs) · [§5.12G–H](../../manuscript/PNP-001_FINAL.md)

Die Paarprobe setzt nach erfolgloser lokaler Reparatur auf der bereits berechneten PHASE–XOR-Relaxation $s=a+\sum_{\ell=1}^{r}t_\ell d_\ell$ auf. Für ein Blockpaar $(i,j)$ hat die lineare Projektion $\pi_{ij}$ vier Bits. Ausgehend von $M_0=\{\pi_{ij}(a)\}$ bildet der Solver $M_{\ell+1}=M_\ell\cup(M_\ell+\pi_{ij}(d_{\ell+1}))$ auf einer 16-Bit-Maske. Die beiden Teile entsprechen genau den Koeffizienten $t_{\ell+1}=0,1$. Per Induktion enthält $M_r$ das genaue Bild der Relaxation. Sei $C=\{0,1,2\}$ die Menge der legalen Ports pro Block und $B=M_r\cap(C\times C)$. Jede echte Lösung projiziert in $B$. Ein Port ohne Partner in $B$ kann daher gelöscht werden. Nach der ersten Löschung wird der verbleibende Zwei-Port-Block affin absorbiert, mit konstruktiver Hebung wie zuvor. Eine volle Projektionsmaske endet früh, da weitere Translationen sie erhalten. [Paarprobe und Regression](examples/quantum_morpher.rs)

Für $b$ Live-Blöcke und höchstens $r\le 2b$ Basisrichtungen betrachtet ein Durchlauf maximal $\binom b2$ Paare, jeweils mit höchstens $r$ Translationen einer Maske und einer konstanten Anzahl an Porttests. Das sind $O((b+1)^3)$ Wortoperationen ohne weitere Gauß-Elimination. Je Zustandsaufruf gehen vor einem weiteren Durchlauf mindestens ein Block und seine drei Optionen aus dem ternären Rest heraus. Damit kostet die zusätzliche Paarprüfung bei $m$ Eingangsklauseln $O((m+1)^4)$ Wortoperationen pro Aufruf, beziehungsweise $O((m+1)^4\log(N+2))$ Bitoperationen bei indiziertem Zugriff mit $O(\log(N+2))$-Bit-Adressen. Die vorhandenen polynomialen Kosten für Eingabe, Elimination, Memoisierung, Absorption und Hebung bleiben zu berechnen. Für die binären Strategien gilt weiterhin die obere Schranke $2^{m+1}-1$ für die Zustandsaufrufe und damit eine Gesamtobergrenze $\operatorname{poly}(N)2^m$. Das Aufruflimit in den Messungen zählt Zustandsaufrufe. Die Prüfung aller Rückgaben gegen die Eingabe ist davon getrennt. [§5.12G–H](../../manuscript/PNP-001_FINAL.md) · [Versuchsprogramm](examples/proof_evidence/mod.rs)

## Beobachtungen

Die vollständige Suite prüft alle 1.024 Teilmengen der zehn möglichen Klauseln mit drei benannten Variablen und Wiederholungen in Klauseln. Sechs Rust-Tests bestanden insgesamt, darunter eine gezielte Regression, in der die gemeinsame Paarprojektion einen Port sicher entfernt. In der zusätzlichen Stichprobe lösten alle fünf Strategien dieselben 672 SAT- und 352 UNSAT-Fälle korrekt. Jede Strategie benötigte genau einen Aufruf pro Fall, insgesamt 3.440 Absorptionen und keine Verzweigungen. Die Stichprobe belegt daher keinen Suchvorteil. [Tests und Stichproben](examples/proof_evidence/mod.rs) · [Rohdaten](/root/PNP-001-proof-bei-evidenz/messdaten.txt)

Für einen Vergleich an tatsächlich verzweigenden Zuständen kamen die drei bereits als minimal und unerfüllbar geprüften historischen Kerne hinzu. Die Löschung der jeweils ersten Klausel ergibt aufgrund der Minimalität eine erfüllbare Kontrolle. Je Zelle stehen Ergebnis und Zustandsaufrufe bei einem Limit von 32. Jeder zurückgegebene Zeuge wurde unabhängig auf seiner Eingabe geprüft. [Historisches Register](../export/pnp001-sac-counterexamples-34-2026-12-05.json)

| Eingabe | Ternär | Adaptiv | Dual zuerst | Binär | Binär mit Paarprobe |
| --- | --- | --- | --- | --- | --- |
| Kern, 83 Klauseln | UNKNOWN / 32 | UNKNOWN / 32 | UNKNOWN / 32 | UNKNOWN / 32 | UNKNOWN / 32 |
| Kontrolle, 82 Klauseln | SAT / 6 | SAT / 6 | SAT / 6 | SAT / 6 | SAT / 6 |
| Kern, 115 Klauseln | UNKNOWN / 32 | UNKNOWN / 32 | UNKNOWN / 32 | UNKNOWN / 32 | UNKNOWN / 32 |
| Kontrolle, 114 Klauseln | UNKNOWN / 32 | SAT / 31 | SAT / 31 | UNKNOWN / 32 | UNKNOWN / 32 |
| Kern, 120 Klauseln | UNKNOWN / 32 | UNKNOWN / 32 | UNKNOWN / 32 | UNKNOWN / 32 | UNKNOWN / 32 |
| Kontrolle, 119 Klauseln | UNKNOWN / 32 | UNKNOWN / 32 | UNKNOWN / 32 | UNKNOWN / 32 | UNKNOWN / 32 |

Die Paarstrategie prüfte in den sechs historischen Läufen insgesamt 236.852 Paare und entfernte dabei keinen Port. Eine Zählung als bloßer Aufruf pro Zustand würde diesen Zusatzaufwand verdecken. Die alte affine Basis genügt zur effizienten Berechnung jedes Paartests. Die Messdaten liefern für diese Eingaben keinen Gewinn durch die Tests und keine universelle Obergrenze für die Suche.

Für den Satz über amortisierte Arbeit wäre ein unabhängig polynomial beschränkter Anfangswert der Potentialfunktion und ein Nachweis nötig, dass die tatsächlichen Kosten aller erzeugten Alternativen und erfolglosen Tests durch die Abnahme dieses Potentials bezahlt werden. Weder die Prüfung auf Paarkonsistenz noch ihre polynomialen lokalen Kosten liefern diese globale Ungleichung. Offen bleibt damit ein uniformes polynomiales Bitbudget bis zum verifizierten Zeugen für jede erfüllbare Eingabe. Satz 12.9 würde ein solches Budget mit dem festen Takt und der Eingabeverifikation in einen totalen Entscheider überführen. [V17, Satz 11.5](../../manuscript/PNP-001-V17-2026-12-02.md) · [FINAL, §12.14](../../manuscript/PNP-001_FINAL.md)

## Gegenprobe zur Schnittstellenkomposition im RGB-Stream

`cargo run --offline --release --example quantum_morpher -- --hypergraph-audit` misst die erreichbaren Entscheidungsknoten der aktuellen Nachricht unmittelbar nach dem Einlesen des letzten Sternfelds. Die beiden festen Ordnungen bearbeiten dieselben Klauseln. Für die verschachtelte Namensordnung werden lediglich die Variablen umbenannt. `--fields` verwendet den ursprünglichen Hypergraphen. Alle vier Ausführungen prüfen ihre rekonstruierten Zeugen gegen die Eingabeklauseln. [Versuchsprogramm](examples/graph_stream/boundary_audit.rs)

Für $k\ge 2$ beginnen die Klauseln mit je einer Exact-One-Kante $(a_i,u_i,v_i)$ pro Index mit privaten Variablen $u_i,v_i$. Es folgen $k$ Sternfelder $(x,a_i,b_i)$. Nach dem Messschnitt folgt für jedes $a_i,b_i,x$ eine Kante mit zwei neuen privaten Variablen. Jede solche Kante lässt für beide Werte der gemeinsamen Variablen eine Fortsetzung zu. Die Kanten nach dem Schnitt halten alle $a_i,b_i,x$ zu diesem Zeitpunkt in der Schnittstelle. Vier abschließende Kanten $(g_0,g_1,g_4)$, $(g_2,g_3,g_5)$, $(g_4,g_5,g_6)$ und $(x,g_0,z)$ verhindern im getesteten Reaktor, dass die affine Vorverarbeitung den Stream durch einen sofortigen Zeugenabschluss überspringt. Dieser Zusatz erlaubt beide Werte von $x$, wie $g_0=g_1=g_3=g_5=g_6=0$, $g_2=g_4=1$ und $z=1-x$ zeigen. Die Gegenprobe prüft, dass der Stream tatsächlich erreicht wird. Die Familie ist zusammenhängend und hat $4k+5$ Klauseln sowie $8k+11$ Variablen. [Instanzgenerator](examples/graph_stream/boundary_audit.rs)

Am Schnitt ist die Nachricht $\bigwedge_i E(x,a_i,b_i)$. In Namens- und Ankunftsordnung stehen sämtliche $a_i$ vor $x$ und sämtlichen $b_i$. Für jeden der $2^k$ Präfixwerte $a$ gilt bei $x=0$ genau eine Fortsetzung $b_i=1-a_i$ für alle $i$. Die Restfunktionen sind also paarweise verschieden. Sie können auch nicht paarweise komplementär sein, denn bei $x=0$ gibt es für $k\ge 2$ einen dritten $b$-Vektor, den beide Restfunktionen verwerfen. Jede Restfunktion verlangt daher auch mit komplementierten Kanten einen eigenen erreichbaren Knoten. Die Eingabelänge beträgt $O(k\log k)$ Bit. Damit ist der Arbeitsaufwand dieser beiden festen Streamordnungen auf einer erfüllbaren Familie superpolynomial.

Die alternative Ordnung $a_1,b_1,\ldots,a_k,b_k,x$ benötigt am selben Schnitt höchstens $5k-1$ Knoten. Nach einem vollständigen Paarblock bleibt entweder nur $x=0$, nur $x=1$ oder keine Fortsetzung möglich. Vor $a_1$ gibt es eine Restfunktion und vor $b_1$ höchstens zwei. Bei späteren Paaren gibt es höchstens zwei nichtleere Restfunktionen vor $a_i$ und höchstens drei vor $b_i$, denn bei $x=1$ müssen beide Werte des Paars null sein. Auf der letzten Ebene genügt mit komplementierten Kanten ein Knoten für $x$ und $\neg x$.

Die Min-Degree-Elimination in `--fields` berechnet aus dem gesamten Eingabegraphen auf dieser Familie durchgehend Randbreite zwei. Der Variablenprimalgraph ist ein Baum aus Dreiecken, die sich an einzelnen Knoten berühren. In einem Graphen der Baumweite höchstens zwei existiert ein Knoten vom Grad höchstens zwei. Seine Elimination und die mögliche Kante zwischen seinen beiden Nachbarn ergeben einen Minor und erhalten die Breitenschranke. Für eine berechnete Eliminationsbreite $w$ arbeiten die lokalen Konjunktionen, Projektionen und Zeugenabbildungen auf höchstens $w+1$ Variablen je Feld. Bei einem Paar von Operanden sind höchstens $O(4^{w+1})$ Knotenpaare zu behandeln. Einschließlich der polynomialen Kosten der Ordnung, der affinen Vorverarbeitung, der kleinen exakten Walsh-Operationen und der Zeugenprüfung ergibt sich eine Schranke von $2^{O(w)}\operatorname{poly}(N)$ für die Bitkosten. Insbesondere genügt $w=O(\log N)$. Die Ordnung hat hier Zugriff auf alle Klauseln, auch auf die nach dem Messschnitt. [Feldelimination](examples/graph_stream/fields.rs)

| $k$ | Klauseln | Variablen | Namensordnung | Ankunftsordnung | Verschachtelte Namensordnung | Feldbreite |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 2 | 13 | 27 | 11 | 12 | 9 | 2 |
| 4 | 21 | 43 | 49 | 60 | 19 | 2 |
| 8 | 37 | 75 | 773 | 1.020 | 39 | 2 |
| 12 | 53 | 107 | 12.297 | 16.380 | 59 | 2 |

Die ersten drei Messspalten nach der Variablenzahl zählen erreichbare Entscheidungsknoten am Schnitt. Die letzte Spalte zählt die maximale Zahl späterer Nachbarn bei der Feldelimination. Die 18 Rust-Tests umfassen den Vergleich aller drei Ausführungsmodi des Streams mit einem unabhängigen Orakel auf den 1.024 Teilmengen der zehn kleinen Klauseln. Die zusätzliche deterministische Stichprobe ergab übereinstimmend 672 SAT- und 352 UNSAT-Fälle. Für die Vier-Feld-Kette mit $a=1$ ergab sich der geprüfte Zeuge `1001001`, beim Vier-Dreiecke-Beispiel erkannte die affine Vorverarbeitung mit Defektprüfung den Widerspruch. [Orakel und Tests](examples/proof_evidence/mod.rs)

Der belegte Engpass liegt im Aufbau der globalen Randnachricht vor der Zeugenhebung. Die Feldelimination behebt ihn auf dieser Familie. Für allgemeine Eingaben bleibt zu zeigen, dass der Reaktor exakte Randnachrichten samt Hebung mit einem uniform polynomialen Arbeitsbudget erzeugen kann. Eine solche Schranke muss auch die Wahl der Ordnung, versuchte Darstellungswechsel und Neubildungen der Randnachrichten bezahlen. [T261](../../theory/T261-universal-rank-bound-and-asymptotic-boundary-2026-12-02.md) · [T262](../../theory/T262-ub4-derived-by-structural-induction-2026-12-02.md) · [V26-Integration von T363](../../theory/consolidation/T363-V26-INTEGRATION-2026-12-06.md)

## Gegenprobe zu lokalen Uhren und Abschirmung

`FieldStream` behält seine Eliminationsordnung, solange sich die Variablenmenge nicht ändert. Eine einzelne Feldnachricht ist bei unveränderter Operandenliste wiederverwendbar. Die Gegenprobe prüft, ob die bisherige Ordnung nach neuen Kanten weiterhin geringe Kosten hat. Sie ruft den persistenten Prototyp direkt über den Rust-Test auf. `--fields` führt die Feldelimination für eine vollständige Eingabe aus. [Implementierung und Test](examples/graph_stream/fields.rs)

Zu Beginn gibt es für jede der $2k+1$ Variablen $v\in\{x,a_1,\ldots,a_k,b_1,\ldots,b_k\}$ eine private Kante $E(v,s_v,t_v)$. Die Namensordnung löst beim Gleichstand zuerst $x$ auf. Das Update fügt $k$ Klauseln $E(x,a_i,b_i)$ hinzu und verwendet dabei ausschließlich vorhandene Variablen. Der endgültige Primalgraph besteht aus einem Baum von Dreiecken mit $3k+1$ Klauseln und $6k+3$ Variablen. Eine frisch berechnete Min-Degree-Elimination hat deshalb Breite zwei.

Die bisherige Ordnung eliminiert weiterhin zuerst $x$ und erzeugt die Nachricht

$$
M(a,b,s_x,t_x)=\exists x\left[E(x,s_x,t_x)\land\bigwedge_{i=1}^{k}E(x,a_i,b_i)\right].
$$

Die Einschränkung $s_x=1,t_x=0$ erzwingt $x=0$ und reduziert die Nachricht auf $\bigwedge_i(a_i\oplus b_i)$. In der bisherigen Ordnung kommen sämtliche $a_i$ vor den $b_i$. Jeder Wert des $a$-Vektors bestimmt eine andere, punktförmige Restfunktion auf $b$. Für $k\ge 2$ lehnen je zwei solche Restfunktionen mindestens einen gemeinsamen dritten $b$-Vektor ab, sind also auch bei komplementierten Kanten verschieden. Jede benötigt ihren eigenen erreichbaren Entscheidungsknoten. Das Fixieren von Variablen kann die Zahl der Knoten eines geordneten Entscheidungsdiagramms nicht erhöhen. Damit braucht bereits $M$ mindestens $2^k$ Knoten. Auf Eingaben mit $O(k\log k)$ Bit ist der Aufbau dieser Nachricht in der persistenten Ordnung superpolynomial. Die neue Ordnung benötigt für dieselbe Instanz polynomiale Arbeit.

| $k$ | Knoten in der ersten Nachricht bei alter Ordnung | Kontraktionsanfragen beim Update | Kontraktionsanfragen bei frischer Ordnung | Kontraktionsanfragen bei unveränderter Wiederholung |
| ---: | ---: | ---: | ---: | ---: |
| 2 | 13 | 136 | 50 | 0 |
| 4 | 51 | 480 | 92 | 0 |
| 8 | 775 | 5.560 | 176 | 0 |
| 12 | 12.299 | 82.736 | 260 | 0 |

Alle unbeschränkten Durchläufe und Wiederholungen lieferten verifizierte Zeugen. Bei $k=12$ und jeweils 1.024 lokalen und globalen Kontraktionsanfragen als Obergrenze lieferte der persistente Lauf für die Anfangseingabe einen Zeugen und beim Update `UNKNOWN`. Der frische Lauf auf der endgültigen Eingabe lieferte mit demselben Limit einen verifizierten Zeugen. `cargo test --offline --example quantum_morpher -- --nocapture` bestand alle 19 Tests.

Die Uhr zählt Kontraktionsanfragen am Entscheidungsdiagramm. Eingabescans, Feldverwaltung, Vorverarbeitung und Zeugenprüfung verursachen darüber hinaus Arbeit. Selbst die Wiederholung mit null Kontraktionsanfragen liest und prüft die Klauseln vollständig. Für V17 muss die Gesamtarbeitsbilanz diese Kosten sowie die Kosten für die Prüfung und gegebenenfalls Neuberechnung der Feldordnung enthalten.

Der Beweis für beliebiges $k$, die kumulative Kostenbilanz und die Grenze expliziter Schnittstellen stehen in [Algorithmus 3 – adaptive Feldordnung](ALGORITHM-3-ADAPTIVE-ORDER.md).
