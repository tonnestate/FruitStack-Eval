# T81/T82/T83 Wiederholungsprüfung mit lokal vorhandener CJSW-Quelle (2026-11-29)

Quelle gefunden: literature/sources/arXiv-2203.14379/paper.txt (CJSW, "Constructive Separations and Their Consequences", arXiv 2203.14379). Der frühere Verdikt "INCOMPLETE" beruhte auf einem eingefrorenen Snapshot ohne diese Datei. Prüfung durch einen Agenten (gleiche Modellfamilie), nicht unabhängig begutachtet.

## T81 / T82 §2: CJSW-Brücke, DISJ-Brücke, E => P!=NP  [bestätigt, mit Einschränkung]
- CJSW Thm 1.4 (paper.txt Z. 895-925): Beweisstruktur wie in T82 behauptet: unter P=NP liefert Lemma 3.2 (Z. 754-760) bzw. MMW search-MCSP-Streaming für Schaltkreisgröße polylog; Succinct-DISJ ist in coNP, also unter P=NP in P; damit entscheidet ein Streaming-Algorithmus DISJ auf allen kompakten Eingaben. Lemma 2.5 (P=NP => AC0-uniforme Ausgaben haben Größe c(log N)^c) wird in Z. 909 und 948 verwendet.
- Parameter: CJSW-Zeit n(log n)^f mit n=Eingabelänge N und f>=omega(1) (jedes f) entspricht poly-Zeit in der Variablenzahl: (log N)^f = n_var^f, f=O(log n_var) liegt in n_var^{O(log n_var)}. Passt zu T82 §1.
- Einschränkung: CJSW Thm 1.4 verlangt eine polylogtime-uniforme AC0-KONSTRUKTION der Gegenbeispiele. T82 ersetzt sie durch bloße EXISTENZ kompakter Gegenbeispiele (E). Die Implikation E => P!=NP gilt über die kontraponierte Konstruktion (fester Algorithmus A* aus P=NP mit s(n)=2^{ceil(log n)^2} deckt alle polynomgroßen kompakten Eingaben ab), steht aber so nicht in CJSW; sie ist eine Eigenableitung (hier nachvollzogen, keine Lücke gefunden).
- C => E: Schritt "gleiche Konfiguration nach x und y => gleiche Antwort auf Fortsetzung e_i, DISJ(x,e_i)=x_i != y_i=DISJ(y,e_i)" nachgerechnet: korrekt; x||e_i hat Schaltkreisgröße <= C(x)+O(n).

## T82 §4: "C falsch relativ zu Q"  [bestätigt]
- Gute Wahl a ist in PSPACE prüfbar; Schranke bad a <= (K^2/2)(N-1) < 2^m für m > n+2 log2 K nachgerechnet; Horner z<-az+f_i über GF(2^m): Zustand m Bits, keine Kollision auf F_{n,s}.
- Zusatz (aus dem Gedächtnis, nicht geprüft): irreduzibles Polynom vom Grad m ist relativ zu Q ohnehin per Präfixsuche findbar; unrelativiert deterministisch in poly(m) (Shoup 1990, Char. 2).
- C => P!=PSPACE und "jeder Beweis von C oder E muss nicht-relativierend sein": bestätigt. Gilt nur für relativierte Welt, sagt nichts über die reale Welt.

## T83: SLP-Zählung, Interface-Distinktheit, Graph-Map-Grenzen
- P2 (Zählung): 2R log R gegenüber s log s mit R=s/(8n): Faktor ~4n im Exponent, Schaltkreisgröße 8nR ~ 4n*m/log m gegenüber m/log m der Präfixroute: arithmetisch nachgerechnet, korrekt.
- P3 Zahlen (1.218/1.151/1.085; 2.16/2.11/2.06): nachgerechnet, korrekt.
- P4: |Familie| 294 / 4502 / 31096 für R=3,5,7 (n=4): unabhängig neu gezählt (interne reduzierte OBDD-Knoten, MSB-first): identisch.
- P5: Interfaces zeitabhängiger Übergänge paarweise verschieden (Startzustand enthält die Zeit): trivial korrekt; Ones-Count-Test 2^k+1 Typen (2, 9, 65): korrekt. Gilt nur, wenn die Uhr Teil des Zustands ist.
- Nicht neu geprüft: P1 (SLP-Zufallszugriff <= 8nR Gatter), exakte Konstante 4m+1 der Interfacegröße.
- Grenzen: Graph Maps kontrollieren die Schaltkreiskomplexität erzeugter Eingaben (P1), nicht die Existenz von Kollisionen; sie sind relativierend (Black-Box-Zugriff), daher durch das Q-Gegenmodell blockiert.

Keine Obligation ändert sich. P!=NP nicht bewiesen.
