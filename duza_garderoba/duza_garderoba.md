# Duża garderoba – specyfikacja

Specyfikację spisano wstecznie (2026-12-21) z istniejącego modelu `duza_garderoba.scad`. Opisuje to, co jest w modelu, i nie wprowadza nowych ustaleń. Wymiary są w cm. X liczymy od lewej ściany, tak jak widzi ją osoba stojąca w pokoju i patrząca na daną ścianę. Y (głębokość) to odległość od ściany tylnej, a Z to wysokość od podłogi.

Schemat poglądowy z wymiarami: [`spec/preview.png`](./spec/preview.png). Generuje go `spec/szkic.py` (skill `szkic-mebla`), który zapisuje też `spec/szkic.html`. Na szkicu są obie ściany: widok z przodu, rzut z góry, łańcuchy wymiarów, wymiary w świetle i luzy pod skosem. Ściana B ma dodatkowo przekrój boczny. Rendery są w `render/` (skill `render-mebla`, kamery w `render.txt`).

W modelu ściana B jest przesunięta o 400 w X, żeby obie ściany było widać obok siebie. W `.scad` front (strona pokoju) jest w kierunku −Y, więc +X jest po prawej obserwatora i X-y z modelu odpowiadają X-om ze szkicu.

## 1. Dane wejściowe (otoczenie)

- Poddasze: płaski sufit na **285**, ścianka kolankowa **165**, skos o zasięgu **147** w poziomie (z 165 do 285, ok. 39°).
- **Ściana A (z kominem), szerokość 310.** Lewa ściana pełna. Komin **58 × 49** (wystaje 49 ze ściany) stoi 89,5–147,5 od lewej. Ścianka kolankowa jest po prawej (x = 310), a skos zaczyna się na x = 163.
- **Ściana B (z biurkiem), szerokość 312.** Ścianka kolankowa jest po lewej (x = 0), skos kończy się na x = 147. Od 147 do 312 jest pełna wysokość 285, a prawa ściana jest pełna.
- Model nie określa, jak ściany A i B leżą względem siebie. Układ skosów (A ma skos z prawej, B z lewej) wskazuje, że są to ściany naprzeciw siebie, prostopadłe do ścianki kolankowej. **Do potwierdzenia.**

## 2. Ściana A (z kominem)

| Moduł | X | Z | Głęb. | Opis |
|---|---|---|---|---|
| 1. Regał otwarty | 0–89,5 | 0–250 | 49 (do lica komina) | 6 półek 87,7 × 49 ze spodami na 40, 80, 120, 160, 200 i 240. Półki leżą na lewej ścianie i na dwóch listwach 1,8 × 10 × 250 przy kominie (przód i tył). Nie ma boku ani tyłu. |
| Komin (otoczenie) | 89,5–147,5 | 0–285 | 49 | — |
| 2. Moduł z drążkiem | 147,5–310 | 0–165 | 49 | Płyta górna 162,5 × 49 (163,2–165). Bok 1,8 przy ściance kolankowej. Przegroda na x = 228,75. Przy kominie zamiast boku jest drabinka: dwie listwy 1,8 × 10 (przód i tył) z poprzeczką 150–160. Drążek ø4 na całą szerokość, oś na 155, w połowie głębokości (24,5 od ściany). |
| 2a. Nadstawka | 147,5–257,5 | 165–206,8 | 49 | Półka 110 × 49 na 205–206,8, przegroda 40 na x = 228,75 i listwy drabinki 165–205. |

### Wymiary w świetle (ściana A)

- Regał: od podłogi do 1. półki 40, między półkami 38,2, nad ostatnią półką do sufitu 43,2.
- Moduł z drążkiem: komory szerokie na 79,45 (lewa) i 77,65 (prawa), bo przegroda stoi na 162,5 / 2, a nie w osi. Wysokość pod płytą górną to 163,2. Od osi drążka do płyty górnej jest 8,2.
- Nadstawka: 40 wysokości, komory 79,45 oraz 26,95 do końca półki (dalej jest już skos).

## 3. Ściana B (z biurkiem)

| Moduł | X | Z | Głęb. | Opis |
|---|---|---|---|---|
| 3. Biurko | 0–147 | 64–75,8 | 55 | Blat 147 × 55 (74–75,8) leży na obrzeżach wysokich na 10: lewym 1,8 × 55, tylnym 143,4 × 1,8 i prawym 1,8 × 42 (przy szafie). Nie ma nóg, więc blat trzeba przykręcić do ścian i boku szafy. |
| 4. Półki nad biurkiem | 0–147 | 134–205,8 | 30 | Z prawej regał szeroki na 91,8 (x = 55,2–147), z bokami 71,8 i trzema płytami 88,2 w świetle na 134, 169 i 204. Z lewej, pod skosem, przegroda na x = 53,4 (134–170,8). Dolna półka 53,4 leży na 134, a górna 43,4 (od x = 10) na 169. |
| 5. Szafa z półkami | 147–312 | 0–279 | 42 | Otwarta, bez tyłu i bez frontów. Część dolna ma boki 179 i dno na cokole 10, w środku przegrodę cokołową. Są 4 przedziały po 40 i płyta górna 177,2–179. Część górna ma boki 100 (179–279) postawione na bokach dolnych i 2 półki (219, 260,8). Przedziały mają po 40, a u góry zostaje otwarte 16,4. Przegroda na x = 229,5 we wszystkich przedziałach. |

### Wymiary w świetle (ściana B)

- Biurko: blat na 75,8, od blatu do pierwszej półki 58,2, między obrzeżami 143,4.
- Półki nad biurkiem: 33,2 między płytami, a w regale z prawej 88,2 szerokości.
- Szafa: komory szerokie na 80,7 (lewa) i 78,9 (prawa), przegroda nie stoi w osi. W pionie: cokół 10, 6 przedziałów po 40, otwarte 16,4, do sufitu 6.

### Linie poziome (ściana B, wierzch płyt szafy)

11,8 · 53,6 · 95,4 · 137,2 · 179 · 220,8 · 262,6 · góra boków 279.

## 4. Luzy pod skosem

Skrypt szkicu liczy luzy na najdalszej od wysokiego końca skosu krawędzi elementu (patrz `.ai/lessons/skos-sufitu-sprawdzic-na-calym-rzucie-elementu.md`):

| Element | Luz |
|---|---|
| A: płyta górna modułu z drążkiem przy ściance kolankowej | **0** (płyta kończy się na 165, równo ze ścianką kolankową) |
| A: koniec półki nadstawki (x = 257,5) | 1,1 |
| B: lewa górna półka nad biurkiem (x = 10) | 2,4 |
| B: prawy regał nad biurkiem (x = 55,2) | 4,3 |
| B: szafa do sufitu | 6 |

## 5. Uwagi do modelu (do decyzji, nie zmienione)

1. **Luz 0 przy ściance kolankowej (A).** Płyta górna modułu z drążkiem kończy się na 165, dokładnie na wysokości ścianki kolankowej. Przy nierównym tynku może się nie zmieścić. Reguła repo wymaga ok. 1 cm zapasu.
2. **Brak tyłów i boków.** Żaden moduł nie ma tyłu z HDF. Regał (1) i półki nad biurkiem (4) opierają się na ścianach, a szafa (5) jest otwarta z tyłu. To odbiega od standardu repo (tył HDF 3 mm), więc trzeba ustalić, czy tak ma zostać i jak meble będą usztywnione oraz zakotwione do ściany.
3. **Przegrody nie stoją w osi** (`165/2` i `162,5/2` to lewa krawędź płyty, nie oś), więc komory różnią się o 1,8.
4. **Boki szafy (5)** są dzielone (179 + 100), a część górna nie ma własnego wieńca dolnego, tylko stoi na płycie górnej części dolnej. Szafa nie ma wieńca górnego.
5. **Drążek (A)** przechodzi przez przegrodę modułu. W praktyce będą to dwa drążki po 79,45 / 77,65, montowane w uchwytach.
6. Model nie jest jeszcze zgodny ze standardami pliku `.scad` z `AGENTS.md`: nie ma modułów korpus/front ani okleiny w `plyta()`. Dodano tylko przełącznik `POKAZ_OTOCZENIE` (i pustą zmienną `POKAZ_FRONTY`), których potrzebuje skill `render-mebla`, oraz szary, półprzezroczysty kolor otoczenia. Mebel nie ma frontów, więc rendery 19–36 (seria „bez frontów”) wyglądają tak samo jak 01–18.
