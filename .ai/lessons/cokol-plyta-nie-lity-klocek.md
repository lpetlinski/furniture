---
name: cokol-plyta-nie-lity-klocek
description: Cokół/listwa narysowana jako lity klocek (dwa małe wymiary) zamiast płyty 18mm na kant — łatwa pułapka przy plyta()
metadata:
  type: lessons
---

Przy pierwszym szkicu cokołu w `wneka_pod_schodami.scad` listwa cokołu była rysowana jako `plyta([szer, glebokosc=8, H_COKOL=8])` — czyli lity klocek 8×8cm, nie płyta meblowa (żaden z trzech wymiarów nie odpowiadał standardowej grubości 18mm). Błąd nie jest widoczny na pierwszy rzut oka, bo `plyta()` przyjmuje każdy prostopadłościan i tylko echo'uje, który wymiar jest najmniejszy — nie ma walidacji grubości.

**Przyczyna:** dwa z trzech wymiarów cuboidu (głębokość "wsunięcia" i wysokość cokołu) były przypadkiem zbliżonej wielkości (~8cm), więc żaden z nich nie "wyglądał" jak oczywista grubość płyty — łatwo przeoczyć, że brakuje w ogóle wymiaru odpowiadającego grubości materiału (1.8cm).

**Co zrobić inaczej następnym razem:** przy każdym nowym module z `plyta()` sprawdzić, czy JEDEN z trzech przekazanych wymiarów to stała grubość (np. `T=1.8` albo `TB=0.3`) — jeśli żaden z wymiarów nie jest tą stałą, to prawdopodobnie rysuje się lity blok, nie formatkę. Dobra heurystyka: przeszukać plik pod `plyta([` i zweryfikować, że `T` lub `TB` występuje jawnie w każdym wywołaniu (albo w wyrażeniu typu `szer-2*T`), nie tylko w `translate`.
