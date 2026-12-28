# Duża garderoba – specyfikacja

Zabudowa poddasza na dwóch ścianach:
- **ściana A** z kominem: półki we wnęce po lewej i drążek z półkami we wnęce po prawej,
- **ściana B**: biurko z otwartymi szafkami wiszącymi nad nim i regał na pełną wysokość.

Wszystko jest otwarte, bez frontów i bez tyłu HDF, z płyty białej 18 mm.

Wymiary są w cm. X liczymy od lewej ściany, tak jak widzi ją osoba stojąca w pokoju i patrząca na daną ścianę. Y to odległość od ściany tylnej. Z to wysokość od podłogi.

Status: **specyfikacja odtworzona z gotowego modelu** `duza_garderoba.scad` (2026-12-28). Mebel powstał przed obecnymi standardami, a faza analizy nie miała wtedy zapisu. Liczby poniżej pochodzą z modelu. Schemat poglądowy z wymiarami to [`spec/preview.png`](./spec/preview.png): widoki obu ścian i przekroje boczne. Generuje go `spec/szkic.py` (`python3 .claude/skills/szkic-mebla/szkic_mebla.py duza_garderoba --preview`).

![Szkic poglądowy](./spec/preview.png)

## 1. Dane wejściowe (otoczenie z modelu)

- Sufit płaski na 285. Po stronie ściany kolankowej (165) jest skos, który na 147 cm w poziomie wznosi się od 165 do 285.
- **Ściana A** ma 310 szer.:
  - wnęka lewa 0–89,5,
  - komin 89,5–147,5 (lico komina 49 od ściany tylnej),
  - wnęka prawa 147,5–310.
  - Obie wnęki mają głębokość 49 do lica komina. Prawa ściana boczna to ściana kolankowa 165, a skos zaczyna się przy x = 163.
- **Ściana B** ma 312 szer. Lewa ściana boczna to ściana kolankowa 165, a skos kończy się (285) przy x = 147.
- Wniosek (do potwierdzenia): A i B to prawdopodobnie ściany naprzeciw siebie w tym samym pokoju. Obie mają ok. 310 szer., a skos tej samej długości jest w A po prawej, a w B po lewej.

## 2. Ściana A: z kominem

| Element | X | Z | Opis |
|---|---|---|---|
| Wnęka lewa: półki | 0–87,7 | spody na 40, 80, 120, 160, 200, 240 | 6 półek 87,7 × 49. Przedziały 38,2 w świetle, nad najwyższą półką 42,2 do sufitu, pod najniższą 40 wolnego miejsca. |
| Wnęka lewa: wsporniki | 87,7–89,5 | 0–250 | 2 listwy 1,8 × 10 × 250 przy kominie, z przodu i z tyłu (y 0–10 i 39–49). Lewy koniec półek opiera się na ścianie. |
| Wnęka prawa: część dolna | 147,5–310 | 0–163,2 | Przegroda (x = 228,75) i bok przy prawej ścianie, oba na pełną głębokość 49. Przy kominie dwie nogi 1,8 × 10 (przód i tył), między nimi listwa wieszakowa 1,8 × 29 × 10 (Z 150–160). Dwa przedziały na wieszaki: 79,4 i 77,6 w świetle, 153 pod drążkiem. |
| Drążek ⌀ 4 | 147,5–310 | oś 155 | Jeden drążek dł. 162,5 przez otwór w przegrodzie, w osi głębokości (24,5 od ściany). |
| Półka środkowa | 147,5–310 | 163,2–165 | 162,5 × 49 na całą wnękę. |
| Część górna | 147,5–257,5 | 165–206,8 | Półka górna 110 × 49 na nogach przy kominie (1,8 × 10 × 40, przód i tył) i na przegrodzie 1,8 × 49 × 40 (x = 228,75). Przedziały 40 w świetle: 79,4 i 26,9 szer. Na prawo od 257,5 jest otwarte miejsce pod skosem. |

Zapas między półką górną a skosem przy jej prawym końcu (x = 257,5) wynosi ok. 1,1.

## 3. Ściana B: biurko i regał

| Element | X | Z | Opis |
|---|---|---|---|
| Biurko | 0–147 | blat 74–75,8 | Blat 147 × 55, przód 5 cm przed licem regału. Leży na ramie wys. 10: lewa listwa przy ścianie (55), tylna przy ścianie (143,4) i prawa przy regale (42). Pod ramą 64 wolnego miejsca, bez nóg. |
| Szafka wisząca prawa | 55,2–147 | 134–205,8 | Głęb. 30, otwarta. Boki 1,8 × 30 × 71,8, 3 półki 88,2 × 30 (na 134, 169, 204). 2 przedziały 33,2 × 88,2 w świetle. |
| Szafka wisząca lewa | 0–55,2 | 134–170,8 | Głęb. 30, otwarta, przy ścianie kolankowej. Bok 1,8 × 30 × 36,8 obok boku szafki prawej, półka dolna 53,4 (od ściany), półka górna 43,4 (od x = 10, bo tam jest skos). 1 przedział 33,2 × 53,4. |
| Regał, część dolna | 147–312 | 0–179 | Głęb. 42, boki 179 do podłogi. 5 półek 161,4 × 42 co 41,8 (spód najniższej na 10), przegroda 1,8 × 42 × 40 między każdą parą półek, pod najniższą noga środkowa 10. 4 × 2 przedziały 40 w świetle: lewe 80,7, prawe 78,9 szer. |
| Regał, część górna | 147–312 | 179–279 | Boki 100 na wierzchu części dolnej. 2 półki (219 i 260,8) i przegrody 40. 2 × 2 przedziały 40 w świetle, nad najwyższą półką 16,4 otwarte do góry boków. 6 cm do sufitu. |

Zapas do skosu: szafka prawa przy x = 55,2 ma 4,3, a półka górna lewej szafki przy x = 10 ma 2,4.

## 4. Konstrukcja i materiały

- Płyta biała 18 mm na wszystko. Brak frontów, brak tyłu HDF, brak cokołu (regał: otwarta przestrzeń 10 pod najniższą półką, oparty na bokach i nodze środkowej).
- Okleina: w modelu jest na wszystkich krawędziach, z wyjątkiem półek i przegród regału oraz półek szafek wiszących. Te mają oklejony tylko przód i tył (`["+Y","-Y"]`), a półki lewej szafki dodatkowo lewy koniec (`-X`: w półce dolnej przy ścianie kolankowej, w górnej wolny koniec pod skosem). Szczegóły są w `formatki.md`.
- Drążek ⌀ 4, dł. ok. 162,5: element spoza listy formatek (patrz `formatki.md`).
- Formatki: 48 szt., 17,46 m² płyty białej (lista dla hurtowni: `formatki.md` / `formatki.csv`). Najdłuższe formatki to wsporniki wnęki lewej 250 × 10 i boki regału 179 × 42.

## 5. Uwagi i rozbieżności ze standardami (nie poprawiane, mebel sprzed standardów)

- Przegroda regału stoi na `165/2` od lewego boku, a nie w osi (`(165-1,8)/2`), więc przedziały mają 80,7 i 78,9.
- Plik `.scad` nie ma przełączników `POKAZ_OTOCZENIE` / `POKAZ_FRONTY` i modułów `korpus`/`fronty`.
- Okleina wieńców i krawędzi przy ścianie nie jest dobrana według obecnych „Standardów okleiny” (prawie wszędzie „wszystkie”).
- Mocowanie do ścian nie jest zamodelowane: lewe końce półek wnęki lewej (ściana A), szafki wiszące i blat biurka (ściana B).

## 6. Do potwierdzenia

- Czy ściany A i B są naprzeciw siebie w tym samym pomieszczeniu (patrz sekcja 1)?
- Na czym opierają się półki wnęki lewej przy ścianie (listwy, kołki, wsporniki)? W modelu tego nie ma.
- Drążek przez przegrodę: jeden drążek z otworem w przegrodzie (jak w modelu) czy dwa krótsze na uchwytach?
