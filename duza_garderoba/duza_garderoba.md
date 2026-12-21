# Duża garderoba – specyfikacja

Specyfikację spisano 2026-12-21 z istniejącego modelu `duza_garderoba.scad`. Tego samego dnia zmieniono ją według uwag użytkownika (sekcja 2). Wymiary są w cm. X liczymy od lewej ściany, tak jak widzi ją osoba stojąca w pokoju i patrząca na daną ścianę. Y (głębokość) to odległość od ściany tylnej, a Z to wysokość od podłogi.

Schemat poglądowy z wymiarami: [`spec/preview.png`](./spec/preview.png). Generuje go `spec/szkic.py` (skill `szkic-mebla`), który zapisuje też `spec/szkic.html`. Na szkicu są obie ściany: widok z przodu, przekrój boczny i rzut z góry, łańcuchy wymiarów, wymiary w świetle, szerokości i szczeliny drzwi oraz luzy pod skosem. Rendery są w `render/` (skill `render-mebla`, kamery w `render.txt`): 01–18 z frontami (drzwi i fronty szuflad), 19–36 bez frontów (widać skrzynki szuflad).

W modelu ściana B jest przesunięta o 400 w X, żeby obie ściany było widać obok siebie. W `.scad` front (strona pokoju) jest w kierunku −Y, więc +X jest po prawej obserwatora, a krawędź od strony pokoju w `okleina` to `"-Y"`.

## 1. Dane wejściowe (otoczenie)

- Poddasze: płaski sufit na **285**, ścianka kolankowa **165**, skos o zasięgu **147** w poziomie (z 165 do 285, ok. 39°).
- **Ściana A (z kominem), szerokość 310.** Lewa ściana pełna. Komin **58 × 49** (wystaje 49 ze ściany) stoi 89,5–147,5 od lewej. Ścianka kolankowa jest po prawej (x = 310), a skos zaczyna się na x = 163.
- **Ściana B, szerokość 312.** Ścianka kolankowa jest po lewej (x = 0), skos kończy się na x = 147. Od 147 do 312 jest pełna wysokość 285, a prawa ściana jest pełna.
- Model nie określa, jak ściany A i B leżą względem siebie. Układ skosów (A ma skos z prawej, B z lewej) wskazuje, że są to ściany naprzeciw siebie, prostopadłe do ścianki kolankowej. **Do potwierdzenia.**

## 2. Przebieg ustaleń

1. Specyfikację spisano wstecznie z modelu. Pierwotnie przy kominie stał moduł z drążkiem (bez drzwi, z drabinką z listew zamiast boku przy kominie), a na ścianie B, pod skosem, stało biurko z półkami.
2. **Zmiany z 2026-12-21 (uwagi użytkownika do szkicu):**
   - **Szafa z wieszakami i biurko zamienione miejscami.** Biurko z półkami jest teraz na ścianie A, między kominem a ścianką kolankową, i ma szerokość 162,5. Szafa z wieszakami jest na ścianie B, między ścianką kolankową a szafą z półkami, i ma szerokość 147. Oba moduły są odbite lustrzanie, bo skos jest teraz po drugiej stronie: wysoki regał nad biurkiem stoi przy kominie, a wysoka część szafy przy szafie z półkami.
   - **Szafa ma oba boki pełne** (płyty 18 mm na całą głębokość), bez listew i poprzeczki dawnej drabinki.
   - **Szafa ma drzwi:** dwa skrzydła przykręcone do lica korpusu, ze szczelinami 4 mm (`front_zakres()`).
   - **Na dole szafy jest jeden rząd 4 przegródek:** półka w każdej komorze i przegródka w połowie komory.
   - **Przegródki to szuflady wysokie na 25 (w świetle), każda z własnym frontem.** Drzwi szafy zaczynają się nad nimi, więc szafa ma swoje fronty, a każda szuflada swój. Nadstawka na razie zostaje bez drzwi (decyzja użytkownika).
   - **Głębokość szafy zwiększona do 55** (z 49), żeby wieszaki mieściły się prosto.
   - Przy okazji szafa dostała pełny korpus zgodny ze standardem repo: cokół, wieniec dolny i górny, tył HDF. Ma też 1 cm luzu do ścianki kolankowej, więc znika dawny problem z luzem 0.

## 3. Ściana A (z kominem)

| Moduł | X | Z | Głęb. | Opis |
|---|---|---|---|---|
| 1. Regał otwarty | 0–89,5 | 0–250 | 49 (do lica komina) | 6 półek 87,7 × 49 ze spodami na 40, 80, 120, 160, 200 i 240. Półki leżą na lewej ścianie i na dwóch listwach 1,8 × 10 × 250 przy kominie (przód i tył). Nie ma boku ani tyłu. |
| Komin (otoczenie) | 89,5–147,5 | 0–285 | 49 | — |
| 2. Biurko | 147,5–310 | 64–75,8 | 55 | Blat 162,5 × 55 (74–75,8) leży na obrzeżach wysokich na 10: przy kominie 1,8 × 49 (do lica komina), przy ściance kolankowej 1,8 × 55 i tylnym 158,9 × 1,8. Nie ma nóg, więc blat trzeba przykręcić do komina i ścianki kolankowej. Blat wystaje 6 przed lico komina. |
| 3. Półki nad biurkiem | 147,5–310 | 134–205,8 | 30 | Przy kominie regał szeroki na 91,8 (x = 147,5–239,3), z bokami 71,8 i trzema płytami 88,2 w świetle na 134, 169 i 204. Pod skosem, przy regale, przegroda na x = 239,3 (134–170,8). Niska półka dolna 68,9 leży na 134 i sięga do ścianki kolankowej. Górna 58,9 leży na 169 i kończy się 10 przed ścianką kolankową. |

### Wymiary w świetle (ściana A)

- Regał: od podłogi do 1. półki 40, między półkami 38,2, nad ostatnią półką do sufitu 43,2.
- Biurko: blat na 75,8, między obrzeżami 158,9, od blatu do pierwszej półki 58,2.
- Półki nad biurkiem: 33,2 między płytami, a regał przy kominie ma 88,2 szerokości.

## 4. Ściana B (szafy)

| Moduł | X | Z | Głęb. | Opis |
|---|---|---|---|---|
| 4. Szafa z wieszakami | 0–147 | 0–164 | 55 (tył 0,3 + korpus 52,9 + drzwi 1,8) | Cokół 10 z płyt 18 na kant (przód cofnięty 5 od lica korpusu, tył i dwa boczki). Wieniec dolny 147 × 52,9 na 10–11,8, wieniec górny na 162,2–164. Boki i przegroda w osi (x = 72,6) stoją między wieńcami i mają po 150,4. Dwie komory po 70,8 w świetle mają drążki ø2,5 z osią na 155 (7,2 pod wieńcem górnym), w połowie głębokości korpusu (26,75 od ściany). Na dole jest jeden rząd **4 szuflad w przegródkach 34,5 × 25** (półki 70,8 na 36,8–38,6 i przegródki w połowie komór). Nad szufladami do wieńca górnego jest 123,6 na wieszaki, od półki do osi drążka 116,4. Tył HDF z zakładką 0,75·T na boki i wieńce. |
| 4. Drzwi | 0,4–73,3 i 73,7–146,6 | 37,9–164 | 1,8 | Dwa skrzydła 72,9 × 126,1 przykręcone do lica korpusu. Dół kończy się 2 mm nad osią półki nad szufladami (38,6 − 0,9), więc między drzwiami a frontami szuflad są 4 mm. Góra kończy się równo z korpusem, bo nadstawka jest cofnięta za lico drzwi. Zawiasy po zewnętrznych stronach. |
| 4. Fronty szuflad | 0,4–36,55 · 36,95–73,3 · 73,7–110,05 · 110,45–146,6 | 10–37,5 | 1,8 | 4 fronty 27,5 wysokości. Szerokość szafy jest podzielona na 4 równe pola po 36,75, więc fronty mają 36,15 (skrajne, pełna szczelina przy ścianie i przy szafie z półkami) i 36,35 (środkowe). Styki frontów wypadają na płytach przegródek i przegrody (sprawdza to `assert`). Dół kończy się równo z wieńcem dolnym, bo cokół jest cofnięty. |
| 4. Skrzynki szuflad | w przegródkach | 13,3–31,6 | 50 | Skrzynka 31,9 × 50 × 18 z płyty 18 (2 boki 50 × 18, przód i tył 28,3 × 18) na dnie HDF 31,9 × 50. Ma 1,3 luzu z każdej strony na prowadnice 500 mm i jest podniesiona 1,5 nad półkę. |
| 4a. Nadstawka (otwarta) | 52,5–147 | 164–205,8 | 52,9 | Stoi na wieńcu górnym. Bok 41,8 przy szafie z półkami, przegroda 40 w osi szafy, półka 92,7 na 204–205,8, od x = 52,5 (dalej jest już skos). |
| 5. Szafa z półkami | 147–312 | 0–279 | 42 | Bez zmian. Otwarta, bez tyłu i bez frontów. Część dolna ma boki 179 i dno na cokole 10, w środku przegrodę cokołową. Są 4 przedziały po 40 i płyta górna 177,2–179. Część górna ma boki 100 (179–279) postawione na bokach dolnych i 2 półki (219, 260,8). Przedziały mają po 40, a u góry zostaje otwarte 16,4. Przegroda na x = 229,5 we wszystkich przedziałach. |

### Wymiary w świetle (ściana B)

- Szafa z wieszakami: komory 70,8 × 150,4. W pionie: cokół 10, wieniec 1,8, szuflady 25, półka 1,8, wieszaki 123,6, wieniec 1,8. Nadstawka ma 40 wysokości.
- Szafa z półkami: komory 80,7 (lewa) i 78,9 (prawa). W pionie: cokół 10, 6 przedziałów po 40, otwarte 16,4, do sufitu 6.

### Linie poziome (ściana B, wierzch płyt szafy z półkami)

11,8 · 53,6 · 95,4 · 137,2 · 179 · 220,8 · 262,6 · góra boków 279.

## 5. Luzy pod skosem

Skrypt szkicu liczy luzy na najdalszej od wysokiego końca skosu krawędzi elementu (patrz `.ai/lessons/skos-sufitu-sprawdzic-na-calym-rzucie-elementu.md`). Luzy szafy z wieszakami sprawdzają też `assert()` w `.scad`.

| Element | Luz |
|---|---|
| A: regał nad biurkiem przy kominie (x = 239,3) | 16,9 |
| A: koniec górnej niskiej półki (x = 300) | 2,4 |
| A: niska półka dolna przy ściance kolankowej | 29,2 |
| B: szafa z wieszakami przy ściance kolankowej (x = 0) | 1 |
| B: koniec półki nadstawki (x = 52,5) | 2,1 |
| B: szafa z półkami do sufitu | 6 |

## 6. Uwagi do modelu (do decyzji)

1. **Głębokość szafy z wieszakami to 55** (z drzwiami; zwiększona z 49 na prośbę użytkownika). W środku korpusu jest 52,9, więc wieszak (ok. 45–50) mieści się prosto. Szafa wystaje 13 przed szafę z półkami (42), dlatego prawe skrzydło drzwi ma pełną szczelinę 4 mm od jej boku.
2. **Szuflady mają 25 w świetle** (ustalone przez użytkownika). Nad nimi zostaje 123,6 na wieszaki, czyli miejsce na koszule i marynarki, ale nie na długie płaszcze. Prowadnice (500 mm, montaż boczny, luz 1,3) i skrzynki z płyty 18 to założenie szkicu. Do potwierdzenia przy zamówieniu okuć.
3. Nadstawka szafy na razie zostaje otwarta, bez drzwi (decyzja użytkownika). Jej przód ścina skos, więc ewentualne drzwi trzeba by ściąć pod kątem.
4. Regał (1), biurko (2), półki nad biurkiem (3) i szafa z półkami (5) nie mają tyłów HDF i opierają się na ścianach. To odbiega od standardu repo, więc trzeba ustalić, czy tak ma zostać i jak meble będą zakotwione do ściany.
5. W szafie z półkami (5) przegroda nie stoi w osi (`165/2` to lewa krawędź płyty), więc komory różnią się o 1,8. Boki tej szafy są dzielone (179 + 100), a nie ma wieńca górnego.
6. Nowe moduły (biurko, półki nad biurkiem, szafa z wieszakami) mają okleinę zdefiniowaną w `plyta()`. Stare moduły (regał, szafa z półkami) mają domyślną okleinę na 4 krawędziach.
