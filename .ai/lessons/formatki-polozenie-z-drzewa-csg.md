# Położenie płyty w układzie świata: echo nie wystarcza, trzeba drzewa CSG

**Co się stało.** Do automatycznej okleiny (krawędź przy innej płycie = bez okleiny) potrzebne jest położenie każdej formatki w świecie. `echo` w `plyta()` zna tylko lokalne `v`/`t`, a w plikach mebli płyty są często w `translate()`/`rotate()`/`mirror()` rodzica (np. całe `duza_garderoba.scad`), a OpenSCAD nie daje dostępu do bieżącej macierzy transformacji.

**Rozwiązanie.** `openscad -o x.csg` (bez renderowania geometrii, sekundy) zapisuje drzewo z pełnymi `multmatrix(...)`. `plyta()` rysuje `union() cube(v)`. Ten `union()` z jednym `cube()` jest znacznikiem, bo moduły użytkownika w CSG są anonimowym `group()`. Skrypt dopasowuje kolejne linie `ECHO: "FORMATKA"` do kolejnych znaczników po wymiarze (kolejność wartościowania jest ta sama) i mnoży macierze w dół drzewa.

**Pułapki.**
- Fronty przylegają do przednich krawędzi korpusu. Gdyby liczyć je jak zwykłe płyty, korpus straciłby okleinę z przodu. Dlatego styki liczy się osobno w grupach korpus/fronty (drugi przebieg z `-D POKAZ_FRONTY=false`).
- Ściany/podłoga/sufit nie są rysowane `plyta()`. Wyciąga się je jako kostki obecne tylko w przebiegu z `POKAZ_OTOCZENIE=true` (porównanie obrysów).
- Nie usuwaj `union()` z `plyta()`: bez niego skill `formatki-mebla` nie znajdzie położeń.
