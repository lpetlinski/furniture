# Półki w pokoju – specyfikacja (faza analizy, WERSJA ROBOCZA)

Zabudowa ściany z biurkiem: kolumna na segregatory, szafka z drzwiczkami pod wnęką na komputer i wisząca część górna nad wnęką, biurkiem i istniejącą szafką. Wszystkie wymiary są w cm. X liczymy od lewej krawędzi ściany, tak jak widzi ją osoba stojąca w pokoju.

Status fazy: **otwarta**. Zostały 2 punkty do potwierdzenia (sekcja 6). Szkic widoku z przodu generuje `spec/szkic.py` (SVG w HTML); `spec/preview.png` powstanie po zamknięciu analizy.

## 1. Dane wejściowe

- Ściana: 287 × 275, porotherm, **narożniki z obu stron** (ściany boczne po lewej i prawej).
- Biurko: 114 × 61, blat na 76,5. Nad nim dwa monitory 27" (dół ok. 103, góra ok. 139).
- Istniejąca szafka: 38 szer., 60 wys., przy prawej ścianie.
- Komputer: 45 (wys.) × 50 (głęb.) × 19 (szer.). Stoi pionowo, obrócony bokiem: wzdłuż ściany ma 50, w głąb 19. Front i napęd CD patrzą w prawo, szyba w stronę pokoju, porty na górze.
- Bilans szerokości: 55 (kolumna) + 80 (wnęka) + 114 (biurko) + 38 (szafka) = 287, czyli cała ściana.

## 2. Przebieg dyskusji

- Wejście zakładało górę mebla na 275, czyli pod sam sufit. Kolumny 30 × 275 nie da się jednak podnieść z pozycji leżącej, bo jej przekątna to ok. 276,6. **Ustalono podział mebla na dwie części w pionie**: moduł dolny do 150 i górny od 150. Każdy z nich da się postawić bez problemu, więc góra może zostać na 274, z 1 cm luzu na nierówności sufitu.
- Książki nad wnęką: wejściowe 3 × 25 + 2 × 33 nie mieszczą się w 125 cm. **Wybrano 4 równe piętra na książki** (ok. 28,7 w świetle).
- Półki nad biurkiem na 150 / 185 / 220 / 255 zostawiłyby pod górą bezużyteczne piętro ok. 13 cm. Zastąpiono je 3 piętrami po ok. 39, w tych samych liniach co górna kolumna.
- **Drzwiczki:** dolna kolumna (0–150) i szafka pod wnęką mają drzwiczki. Górna kolumna i cała część wisząca są otwarte.
- **Głębokość części górnej: 30**, tak jak kolumna.
- **Półka na 95 nad szafką: zrezygnowano.**
- Narożniki z obu stron, więc przy każdej ścianie bocznej jest luz 0,5, zakryty listwą maskującą.

## 3. Układ (od lewej do prawej)

| Moduł | X | Z | Głęb. | Przedziały (w świetle) | Front |
|---|---|---|---|---|---|
| 1. Kolumna dolna (stojąca) | 0,5–55 | 0–150 | 30 | 4: 2 × 35,55 (0–76,5), 2 × 34,95 (76,5–150): segregatory | 2 drzwiczki po ok. 54,5 × 76: dolne 0–76,5, górne 76,5–150 |
| 2. Kolumna górna (stoi na module 1) | 0,5–55 | 150–274 | 30 | 3 × ok. 38,9: pudła, rzadko używane | otwarta |
| 3. Szafka pod wnęką (stojąca) | 55–135 | 0–76,5 | 30 | 2 × 35,55: segregatory na dole, pudełka wyżej | 2 drzwiczki po ok. 40 × 74,5, pod blatem |
| Wnęka na komputer | 55–135 | 76,5–150 | 30 | komputer na blacie modułu 3, bez frontu | — |
| Biurko (istniejące) | 135–249 | — | 61 | bez zabudowy po bokach | — |
| Szafka (istniejąca) | 249–287 | 0–60 | — | — | — |
| 4. Część wisząca | 55–286,5 | 150–274 | 30 | 3 przedziały, opis niżej | otwarta |

Część wisząca (moduł 4): ścianki boczne na X = 55 i 286,5, przegrody na 135 i 215.

- **55–135, nad wnęką: książki.** 4 piętra po ok. 28,7 w świetle, półki pełnej głębokości.
- **135–215 i 215–286,5, nad biurkiem: pudła.** Po 3 piętra po ok. 38,9 w świetle, półki w liniach ok. 191 i ok. 231, tak jak w kolumnie górnej.

### Linie poziome

- 0: wieniec dolny modułów 1 i 3 bez cokołu. Przy cokole 8 cm segregatory (32 cm) nie zmieszczą się w dwóch przedziałach poniżej 76,5. Do wypoziomowania nóżki regulowane albo podkładki.
- 76,5: półka w module 1 i blat modułu 3, równo z blatem biurka.
- 150: podział. Wieniec górny modułu 1 i wieniec dolny modułu 2 leżą jeden na drugim, dno modułu 4 jest na tej samej wysokości.
- ok. 191 i ok. 231: półki w module 2 i w przedziałach modułu 4 nad biurkiem.
- 274: góra modułów 2 i 4, z 1 cm luzu do sufitu.

### Komputer we wnęce

Komputer stoi 8 cm od lewej ścianki wnęki (tylne porty i kable), na X = 63–113, z 22 cm do krawędzi biurka. Na wysuniętą tackę CD (ok. 15) to wystarczy. Wejściowe „27 cm do biurka” było niemożliwe: 8 + 50 + 27 = 85 > 80. Góra komputera jest na ok. 121,5, więc do dna części wiszącej na 150 zostaje ok. 28,5 nad portami.

## 4. Konstrukcja i mocowanie

- Korpusy z płyty 18 mm, tył HDF 3 mm. Ciężkie rzeczy (segregatory) na dole, lekkie wysoko.
- Każdy moduł jest osobnym korpusem z własnymi ściankami bocznymi. Na styku kolumny i modułów 3 i 4 (X = 55) stoją więc dwie ścianki 18 mm obok siebie. Do skręcenia ze sobą.
- Drzwiczki nakładane na korpus 30. Front modułów 1 i 3 wystaje więc o 1,8 przed część otwartą (moduły 2 i 4). Korpusu nie da się spłycić do 28,2: segregator ma 28,5 głębokości, a w świetle zostałoby 27,9.
- Moduł 2 stoi na module 1: skręcone ze sobą i przykręcone do ściany. Moduł 1 też przykręcony do ściany (zabezpieczenie przed przewróceniem).
- Moduł 4 wisi. Do porothermu kotwy chemiczne z tulejami siatkowymi M8–M10, wiercenie bez udaru. Mocowanie przez listwę nośną w korpusie, z punktami co 40–50 cm, nie na dwóch punktach. Moduł skręcany przez listwę bezpośrednio do kotew, bez zawieszek, więc nie potrzeba luzu na podnoszenie.
- Rozpiętość półek w module 4 to ok. 78 w świetle. Przy książkach do rozważenia listwa wzmacniająca pod tylną krawędzią półki.
- Kable: przepust w tylnej ściance wnęki (HDF modułu 3 lub osobna płyta tylna wnęki) i poziomy kanał z tyłu.
- Formatki: najdłuższa płyta to wieniec moduł 4, ok. 231,5 < 280 (arkusz forplyt.pl), więc się mieści.

## 5. Uwagi o komputerze

Front patrzy w prawo, więc w stronę pokoju zwrócony jest lewy bok obudowy (patrząc od frontu). W większości obudów szyba jest właśnie tam.

## 6. Do potwierdzenia

1. Pomiar na miejscu: czy od lewej ściany do lewej krawędzi biurka jest naprawdę 135 (bez szczelin przy szafce)? Od tego zależy szerokość modułu 3 i wnęki.
2. Czy szyba komputera jest po lewej stronie obudowy (patrząc od frontu)?
