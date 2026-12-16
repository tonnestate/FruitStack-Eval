# Vollständiger Beweis: algebraischer Zertifikattransport

## Aussage und Voraussetzungen

Sei R ein kommutativer Ring, q₁,…,qₘ ∈ R und r₁,…,rₛ ∈ R. Für alle i seien Koeffizienten Mᵢⱼ ∈ R und eine gültige Identität

    rᵢ = Σⱼ₌₁ᵐ Mᵢⱼ qⱼ                                                (1)

gegeben. Außerdem seien a₁,…,aₛ ∈ R und eine gültige Identität

    f = Σᵢ₌₁ˢ aᵢ rᵢ.                                                  (2)

gegeben. Definiere pⱼ = Σᵢ₌₁ˢ aᵢ Mᵢⱼ. Dann gilt

    f = Σⱼ₌₁ᵐ pⱼ qⱼ.                                                  (3)

Insbesondere ist f ein Element des Ideals (q₁,…,qₘ). Dies gilt für den booleschen Funktionenring Bₙ als Spezialfall.

## Beweis

Setze (1) für jedes rᵢ in (2) ein. Wegen Distributivität, Vertauschbarkeit endlicher Summen und Assoziativität gilt

    f = Σᵢ aᵢ (Σⱼ Mᵢⱼqⱼ)
      = Σᵢ Σⱼ (aᵢMᵢⱼ)qⱼ
      = Σⱼ Σᵢ (aᵢMᵢⱼ)qⱼ
      = Σⱼ (Σᵢ aᵢMᵢⱼ)qⱼ
      = Σⱼ pⱼqⱼ.

Damit ist (3) bewiesen. Die Identität gilt unabhängig davon, ob die gemeinsame Nullstellenmenge leer ist. □

Für jeden gemeinsamen Nullpunkt x der qⱼ folgt durch Auswertung unmittelbar f(x)=Σⱼ pⱼ(x)qⱼ(x)=0. Hat man mehrere Transportstufen, wird der Satz auf die Ausgangsidentität jeder Stufe angewandt. Vollständige Induktion über die endliche Anzahl der Stufen beweist die Korrektheit der Verkettung. Die Reihenfolge der rein formalen Koeffizientenverknüpfungen ändert das Ergebnis wegen Assoziativität und Distributivität nicht.

## Konstruktionskosten

Für gegebene Koeffizienten als gemeinsam genutzte DAGs und E tatsächlich vorhandene Einträge Mᵢⱼ benötigt die Konstruktion aller pⱼ höchstens E Multiplikationsknoten und E Summenknoten, zuzüglich O(m) Ausgabeverweise. Sie benötigt O(E+m) Zeit und Speicher für diese zusätzlichen Knoten, wenn die Eingabeknoten unverändert referenziert werden. Dies ist eine Aussage zur Konstruktion der **Darstellung**, nicht zur selbstständigen Verifikation beliebiger Eingabeidentitäten oder zur Suche nach ihnen. Über mehrere Stufen ist die Summe der jeweiligen E und Ausgabegrößen anzusetzen; eine bereits exponentiell große Eingabe wird dadurch nicht klein. Explizites Ausmultiplizieren kann exponentiell viele Monome erzeugen.

Die Identitäten (1) und (2) müssen ihrerseits bereits beweisbar sein. Werden sie durch deterministisch prüfbare lokale Ableitungen geliefert, kann man diese Ableitungen beibehalten und die oben gezeigten endlichen Distributivitäts- und Summenschritte anhängen. Die Prüfung dieses vollständigen Ableitungsprotokolls muss anhand der tatsächlich implementierten Regeln und seiner Länge erfolgen. Ein solcher allgemeiner Protokollprüfer ist im vorliegenden Stand noch nicht implementiert.

## Formale Prüfung und Grenze

[Transport.lean](Transport.lean) beweist den Satz `transport_finite` für beliebige endliche Indexmengen und beliebige kommutative Ringe. Lean 4.35.0 mit Mathlib hat die Datei ohne `sorry` geprüft. Der Beweis setzt die Identitäten (1) und (2) voraus; Lean beweist weder, dass ein Verfahren sie auf einer gegebenen Eingabe effizient findet, noch einen Vorteil gegenüber anderen Beweissystemen.

Dieser Satz beweist daher korrekten Transport **vorhandener** Zertifikate. Er beweist nicht, dass die gesuchten Zertifikate kurz sind, dass ihre Erzeugung effizient ist, dass alle heterogenen Systeme effizient übersetzbar sind oder dass ein gemischter Algorithmus schneller ist. Ein solcher allgemeiner Leistungsbeweis liegt bislang nicht vor.
