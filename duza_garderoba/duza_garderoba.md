# Duża garderoba – specyfikacja

Zabudowa poddasza na dwóch ścianach:
- **ściana A** z kominem: półki we wnęce po lewej i drążek z półkami we wnęce po prawej,
- **ściana B**: biurko z otwartymi szafkami wiszącymi nad nim i regał na pełną wysokość.

Wszystko jest otwarte, bez frontów i bez tyłu HDF, z płyty białej 18 mm.

Wymiary są w cm. X liczymy od lewej ściany, tak jak widzi ją osoba stojąca w pokoju i patrząca na daną ścianę. Y to odległość od ściany tylnej. Z to wysokość od podłogi.

Status: **specyfikacja odtworzona z gotowego modelu** `duza_garderoba.scad` (2026-12-28). Mebel powstał przed obecnymi standardami, a faza analizy nie miała wtedy zapisu. Liczby poniżej pochodzą z modelu. Schemat poglądowy z wymiarami to [`spec/preview.png`](./spec/preview.png): widoki obu ścian i przekroje boczne. Generuje go `spec/szkic.py` (`python3 .claude/skills/szkic-mebla/szkic_mebla.py duza_garderoba --preview`).

![Szkic poglądowy](./spec/preview.png)

## 1. Dane wejściowe (otoczenie z modelu)

- Sufit płaski na 285. Po stronie ściany kolankowej jest skos, który zaczyna się na wysokości 164 (ściana kolankowa, zmiana z 165 na 164 2026-12-28) i na 147 cm w poziomie wznosi się do 285.
- **Ściana A** ma 310,5 szer.:
  - wnęka lewa 0–89,5,
  - komin 89,5–147,5 (lico komina 49 od ściany tylnej),
  - wnęka prawa 147,5–310,5 (163, pomiar 2026-12-28).
  - Obie wnęki mają głębokość 49 do lica komina. Prawa ściana boczna to ściana kolankowa 164, a skos zaczyna się przy x = 163,5.
- **Ściana B** ma 312 szer. Lewa ściana boczna to ściana kolankowa 164, a skos kończy się (285) przy x = 147.
- A i B to ściany naprzeciw siebie w tym samym pokoju (potwierdzone 2026-12-28). Mają różne szerokości (310,5 i 312). Skos tej samej długości jest w A po prawej, a w B po lewej.

## 2. Ściana A: z kominem

| Element | X | Z | Opis |
|---|---|---|---|
| Wnęka lewa: półki | 0–87,7 | spody na 40, 80, 120, 160, 200, 240 | 6 półek 87,7 × 49. Przedziały 38,2 w świetle, nad najwyższą półką 42,2 do sufitu, pod najniższą 40 wolnego miejsca. |
| Wnęka lewa: wsporniki | 87,7–89,5 | 0–250 | 2 listwy 1,8 × 10 × 250 przy kominie, z przodu i z tyłu (y 0–10 i 39–49). Lewy koniec półek leży na kątownikach przykręconych do ściany (2 na półkę). |
| Wnęka prawa: część dolna | 147,5–310,5 | 0–161,2 | Przegroda (x = 229, czyli połowa wnęki liczona od komina do jej lewej krawędzi, więc przedziały mają różne szerokości; tak zostaje, decyzja użytkownika 2026-12-28) i bok przy prawej ścianie, oba na pełną głębokość 49. Przy kominie dwie nogi 1,8 × 10 (przód i tył), między nimi listwa wieszakowa 1,8 × 29 × 10 (Z 148–158). Dwa przedziały na wieszaki: 79,7 i 77,9 w świetle, 151 pod drążkiem. |
| Drążki ⌀ 4 | 149,3–229 i 230,8–308,7 | oś 153 | Dwa drążki na uchwytach, po jednym w każdym przedziale: ok. 79,7 i 77,9. W osi głębokości (24,5 od ściany). |
| Półka środkowa | 147,5–310,5 | 161,2–163 | 163 × 49 na całą wnękę. Wierzch 1 cm pod początkiem skosu (164), bo półka dochodzi do ściany kolankowej. |
| Część górna | 147,5–257,5 | 163–204,8 | Półka górna 110 × 49 na nogach przy kominie (1,8 × 10 × 40, przód i tył) i na przegrodzie 1,8 × 49 × 40 (x = 229). Przedziały 40 w świetle: 79,7 i 26,7 szer. Na prawo od 257,5 jest otwarte miejsce pod skosem. |

Zapas między półką górną a skosem przy jej prawym końcu (x = 257,5) wynosi ok. 2,8.

## 3. Ściana B: biurko i regał

| Element | X | Z | Opis |
|---|---|---|---|
| Biurko | 0–147 | blat 74–75,8 | Blat 147 × 55, przód 5 cm przed licem regału. Leży na ramie wys. 10: lewa listwa przy ścianie (55), tylna przy ścianie (143,4) i prawa przy regale (42). Pod ramą 64 wolnego miejsca, bez nóg. |
| Szafka wisząca prawa | 55,2–147 | 134–205,8 | Głęb. 30, otwarta. Boki 1,8 × 30 × 71,8, 3 półki 88,2 × 30 (na 134, 169, 204). 2 przedziały 33,2 × 88,2 w świetle. |
| Szafka wisząca lewa | 0–55,2 | 134–170,8 | Głęb. 30, otwarta, przy ścianie kolankowej. Bok 1,8 × 30 × 36,8 obok boku szafki prawej, półka dolna 53,4 (od ściany), półka górna 43,4 (od x = 10, bo tam jest skos). 1 przedział 33,2 × 53,4. |
| Regał, część dolna | 147–312 | 0–179 | Głęb. 42, boki 179 do podłogi. 5 półek 161,4 × 42 co 41,8 (spód najniższej na 10), przegroda 1,8 × 42 × 40 między każdą parą półek, pod najniższą noga środkowa 10. 4 × 2 przedziały 40 w świetle, przegroda w osi, więc oba mają 79,8 szer. |
| Regał, część górna | 147–312 | 179–279 | Boki 100 na wierzchu części dolnej. 2 półki (219 i 260,8) i przegrody 40. 2 × 2 przedziały 40 w świetle, nad najwyższą półką 16,4 otwarte do góry boków. 6 cm do sufitu. |

Zapas do skosu: szafka prawa przy x = 55,2 ma 3,6, a półka górna lewej szafki przy x = 10 ma 1,4.

## 4. Konstrukcja i materiały

- Płyta biała 18 mm na wszystko. Brak frontów, brak tyłu HDF, brak cokołu (regał: otwarta przestrzeń 10 pod najniższą półką, oparty na bokach i nodze środkowej).
- Okleina zostaje taka jak w modelu (decyzja użytkownika 2026-12-28): jest na wszystkich krawędziach, z wyjątkiem półek i przegród regału oraz półek szafek wiszących. Te mają oklejony tylko przód i tył (`["+Y","-Y"]`), a półki lewej szafki dodatkowo lewy koniec (`-X`: w półce dolnej przy ścianie kolankowej, w górnej wolny koniec pod skosem). Szczegóły są w `formatki.md`.
- Spoza listy formatek (patrz `formatki.md`): 2 drążki ⌀ 4 z uchwytami i 12 kątowników pod półki wnęki lewej.
- Formatki: 48 szt., 17,44 m² płyty białej (lista dla hurtowni: `formatki.md` / `formatki.csv`). Najdłuższe formatki to wsporniki wnęki lewej 250 × 10 i boki regału 179 × 42.

## 5. Uwagi do modelu

- Mebel powstał przed obecnymi standardami. Okleina zostaje taka jak w modelu (decyzja użytkownika 2026-12-28).
- Mocowania do ścian (kątowniki, wieszaki szafek, mocowanie blatu) nie są zamodelowane, bo dla tego rysunku są niepotrzebne. Kątowniki są na liście elementów w `formatki.md`.
- Poprawki z 2026-12-28:
  - przełączniki `POKAZ_OTOCZENIE` / `POKAZ_FRONTY` (mebel nie ma frontów, więc `POKAZ_FRONTY` niczego nie wyłącza);
  - dwa drążki zamiast jednego;
  - przegroda regału w osi: było `165/2`, jest `(165-1,8)/2`. Formatki się nie zmieniły;
  - wnęka prawa ściany A ma 163, a nie 162,5 (pomiar). Parametr `WNEKA_P` w `.scad` zmienia półkę środkową (163 × 49), położenie przegrody, drążki i ścianę.
- Początek skosu (ściana kolankowa) przeniesiony z 165 na 164 (2026-12-28). Parametr `H_KOL` w `.scad`. Wnęka prawa ściany A została obniżona o 2 cm (`H_PP = H_KOL - 1`): półka środkowa ma wierzch na 163, czyli 1 cm pod skosem, a podstawy i nogi skróciły się do 161,2. Drążki, wieszak i część górna zeszły razem z nią. Ściana B się nie zmieniła, zapasy do skosu są mniejsze, ale wystarczają (3,6 i 1,4).
