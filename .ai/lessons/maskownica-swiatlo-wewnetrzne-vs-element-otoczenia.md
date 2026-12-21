# Maskownica/obudowa elementu otoczenia: porównaj ŚWIATŁO wewnętrzne, nie wymiar zewnętrzny

**Co się stało (wiatrolap_siedzisko, 2026-12-20):** słupek miał 22 cm szerokości „w linii zabudowy 22 cm” i dostał maskownicę (front + bok 18 mm), która miała zakryć tę zabudowę. Bok maskownicy stał na 20,2–22, czyli wchodził w zabudowę (0–22). Wyszło to dopiero po ponownym pomiarze zabudowy (21,5), a w modelu i formatkach było od początku. OpenSCAD nie zgłasza nakładających się brył, a na renderach z kolorami przenikanie było niewidoczne.

**Przyczyna:** porównałem wymiar zewnętrzny mebla z wymiarem chowanego elementu. W środku jest tylko wymiar zewnętrzny minus grubość płyt (i luz).

**Na przyszłość:** gdy mebel chowa element otoczenia (zabudowę, rurę, skrzynkę), zapisz warunek `światło = wymiar zewnętrzny − grubości ścianek ≥ element + luz` dla każdej osi i dodaj go jako `assert()` w pliku `.scad`. Dzięki temu po zmianie pomiaru model sam zgłosi kolizję.
