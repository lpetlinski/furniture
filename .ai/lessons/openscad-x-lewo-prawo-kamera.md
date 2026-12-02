---
name: openscad-x-lewo-prawo-kamera
description: Dlaczego "lewo/prawo" ze specyfikacji trzeba mapować na X w odwrotnej kolejności niż się intuicyjnie wydaje, dla kamery "obserwator w pokoju"
metadata:
  type: lessons
---

W `wneka_pod_schodami.scad` (faza 2) pierwszy szkic przypisał X=0 do elementu opisanego w specyfikacji jako "najbardziej po lewej" (szafa) i X=W do elementu "najbardziej po prawej" (regał) — czyli po prostu przepisał kolejność z tabeli w specyfikacji 1:1 na rosnące X. Render z kamerą "obserwator w pokoju" (`--camera=eyeX,D+duzo,wysokosc,centerX,0,wysokosc`, patrz [[openscad-render-bez-x-i-mirror]]) pokazał mebel odbity: szafa wyszła po prawej stronie obrazu, regał po lewej — dokładnie odwrotnie niż w specyfikacji.

**Przyczyna:** dla tej kamery `forward=(0,-1,0)`, `up=(0,0,1)`, więc wektor "prawo na ekranie" = `cross(forward,up) = (-1,0,0)`, czyli świat-**minus**-X. Punkt o MNIEJSZYM X wypada bardziej w prawo na ekranie, punkt o WIĘKSZYM X — bardziej w lewo. To jest odwrotność naiwnego oczekiwania "X rośnie w prawo, tak jak na papierze/w Excelu".

**Co zrobić inaczej następnym razem:** zanim zacznie się przypisywać stałe `X_...` elementom z tabeli "od lewej do prawej", trzeba ustalić, że element "najbardziej po lewej" (z punktu widzenia obserwatora w pokoju, patrzącego na mebel) musi mieć **największe** X, a element "najbardziej po prawej" — **najmniejsze** X. Dotyczy to też wszystkiego, co jest przestrzennie powiązane z tą osią w tym samym module: ścian otoczenia (`ściana lewa`/`ściana prawa`), skosu sufitu, adnotacji typu zasięg otwartych drzwi — wszystko musi być konsekwentnie przesunięte, bo inaczej punkt 1 naprawi się tylko częściowo (np. mebel będzie po properties stronie, ale sufit będzie się skosić w złą stronę). Najbezpieczniej: narysować szkic z jedną stałą o wartości testowej, wyrenderować kamerą z `.ai/lessons/openscad-render-bez-x-i-mirror.md` PRZED rozpisaniem wszystkich modułów, i dopiero potem rozpisywać resztę korpusów.

Dodatkowa pułapka przy takiej zamianie: elementy z jedną otwartą stroną (bez własnej ścianki, np. regał z dostępem z boku) mają formatki (tył, front, półki) przesunięte o `+T` względem tej strony, która ma panel — jeśli zmienia się, które X jest "stroną z panelem", trzeba też przesunąć te `+T` na drugi koniec, inaczej panel i otwór zamieniają się miejscami.
