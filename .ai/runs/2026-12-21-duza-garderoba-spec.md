# Duża garderoba: specyfikacja, szkic i rendery z istniejącego modelu

- Cel: na podstawie istniejącego `duza_garderoba/duza_garderoba.scad` spisać specyfikację, zrobić szkic z kompletem wymiarów (`spec/szkic.py` → `szkic.html`, `preview.png`) i rendery.
- Specyfikacja: [duza_garderoba/duza_garderoba.md](../../duza_garderoba/duza_garderoba.md)
- Status: done

## 2026-12-21
- Spec spisana wstecznie z modelu: ściana A (regał przy kominie, moduł z drążkiem + nadstawka pod skosem) i ściana B (biurko, półki nad biurkiem, szafa 165 × 279).
- Szkic: dwie ściany, widok z przodu, rzut z góry, przekrój boczny ściany B, łańcuchy wymiarów, wymiary w świetle i luzy pod skosem liczone w skrypcie.
- .scad: dodano tylko `POKAZ_OTOCZENIE`/`POKAZ_FRONTY` i szary kolor otoczenia dla skilla render-mebla (front w -Y → `--przod=-Y`). Rendery 01–36.
- Do decyzji użytkownika (spec, sekcja 5): luz 0 płyty górnej przy ściance kolankowej, brak tyłów HDF, przegrody nie w osi, wzajemne położenie ścian A i B.

## 2026-12-21 (zamiana modułów)
- Według rysunku użytkownika szafa z wieszakami i biurko z półkami zamienione miejscami (biurko na A przy kominie 162,5, szafa na B pod skosem 147); oba odbite lustrzanie względem skosu.
- Szafa: pełne boki zamiast drabinki, korpus na cokole + tył HDF, 2 drzwi przez `front_zakres()`, rząd 4 przegródek 34,5 × 30 na dole, wysokość 164 (1 cm do kolana, assert w .scad).
- Szkic przebudowany (przekroje boczne obu ścian, wymiary i szczeliny drzwi), rendery przeliczone (`--wymus-definicje`).
- Do potwierdzenia: głębokość szafy 49, wysokość przegródek 30, otwarta nadstawka.

## 2026-12-21 (głębokość szafy)
- Głębokość szafy z wieszakami zwiększona z 49 do 55 (korpus 52,9, drążek 26,75 od ściany); parametr SW_D w .scad i szkic.py, opis głębokości na szkicu liczony z parametru.
- Szkic, preview.png i rendery odświeżone (kamery z render.txt nadal mieszczą mebel). Spec: uwaga o głębokości zamknięta.

## 2026-12-21 (szuflady)
- Przegródki w szafie z wieszakami zamienione na 4 szuflady o świetle 25, każda z własnym frontem (4 równe pola po 36,75, styki na płytach przegródek, assert). Drzwi 72,9 × 126,1 zaczynają się nad szufladami.
- Skrzynki szuflad (płyta 18, dno HDF, prowadnice 500, luz 1,3) w osobnym module, widoczne też bez frontów. Nadstawka zostaje bez drzwi (decyzja użytkownika).
- Szkic (fronty, skrzynki w przekroju, łańcuchy szerokości frontów), preview.png, rendery i spec odświeżone.
