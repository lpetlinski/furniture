# Półki w pokoju – specyfikacja (faza analizy, WERSJA ROBOCZA)

Zabudowa ściany z biurkiem: kolumna na segregatory, wnęka na komputer z szafką pod spodem i wisząca część górna nad wnęką, biurkiem i istniejącą szafką. Wszystkie wymiary są w cm. X liczymy od lewej krawędzi ściany, tak jak widzi ją osoba stojąca w pokoju.

Status fazy: **otwarta**. Trwa dyskusja, a schematu `spec/preview.png` jeszcze nie ma.

## 1. Dane wejściowe

- Ściana: 287 × 275, porotherm.
- Biurko: 114 × 61, blat na 76,5. Nad nim dwa monitory 27" (dół ok. 103, góra ok. 139).
- Istniejąca szafka: 38 szer., 60 wys., przy prawym końcu ściany.
- Komputer: 45 (wys.) × 50 (głęb.) × 19 (szer.). Stoi pionowo, obrócony bokiem: wzdłuż ściany ma 50, w głąb 19. Front i napęd CD patrzą w prawo, szyba w stronę pokoju, porty na górze.
- Bilans szerokości: 55 (kolumna) + 80 (wnęka) + 114 (biurko) + 38 (szafka) = 287, czyli cała ściana bez zapasu.

## 2. Układ (od lewej do prawej), propozycja robocza

| Element | X | Wysokość | Głębokość | Przeznaczenie |
|---|---|---|---|---|
| Kolumna (stojąca) | 0–55 | 0–272 | 30 | 7 przedziałów: 4 dolne na segregatory, 3 górne na pudła |
| Szafka pod wnęką (stojąca) | 55–135 | 0–76,5 | 30 | na dole segregatory, wyżej pudełka |
| Wnęka na komputer (bez frontu) | 55–135 | 76,5–150 | 30 | komputer na blacie szafki |
| Biurko (istniejące) | 135–249 | — | 61 | bez zabudowy po bokach |
| Półka nad szafką | 249–287 | blat na 95 | ok. 30 | laptop, Switch 2 |
| Część górna (wisząca) | 55–287 | 150–272 | 30 (do ustalenia) | 3 przedziały: 55–135 / 135–215 / 215–287 |

Szkic roboczy widoku z przodu z tymi liniami jest w artefaktach zadania (`polki_pokoj-szkic.html`). Do repozytorium trafi jako `spec/preview.png` po zamknięciu analizy.

### Wspólne linie poziome (propozycja)

Półki kolumny, szafki pod wnęką i części górnej leżą na tych samych wysokościach, więc cała ściana czyta się jako jeden mebel:

- 0: wieniec dolny bez cokołu (ewentualnie nóżki regulowane ok. 1 cm). Przy cokole 8 cm segregatory (32 cm) nie zmieszczą się w dwóch przedziałach poniżej 76,5.
- ok. 38: półka (kolumna i szafka pod wnęką).
- 76,5: blat szafki pod wnęką, równo z blatem biurka, i półka w kolumnie.
- ok. 114: półka w kolumnie.
- 150: dno części górnej i półka w kolumnie.
- ok. 191 i ok. 231: półki w kolumnie i w przedziałach nad biurkiem.
- 272: góra całości.

Wychodzą z tego przedziały w świetle: ok. 35,5 (dwa dolne), ok. 35,8 (dwa nad blatem) i ok. 38,3 (trzy górne). Segregator A4 ma 32 × 28,5, więc się mieści.

## 3. Problemy znalezione przy przeliczaniu wejścia

1. **Góra na 275 = sufit.** Mebel na pełną wysokość nie da się postawić. Kolumnę o głębokości 30 i wysokości 275 trzeba podnosić z pozycji leżącej, a jej przekątna to √(275² + 30²) ≈ 276,6, więc zaczepi o sufit. Do tego dochodzą nierówności podłogi i sufitu. Część wisząca potrzebuje z kolei luzu na nasunięcie na listwę lub zawieszki (ok. 1,5–2 cm). Propozycja: góra na 272, a szczelinę do sufitu zostawić albo zakryć blendą.
2. **Książki nad wnęką się nie mieszczą.** Między 150 a 275 jest 125 cm. Trzy piętra po 25 i dwa po 33 w świetle plus 5 płyt dają ok. 150. Przy górze na 272 w świetle zostaje ok. 118,4. Możliwe warianty:
   - (A, proponowany) 3 piętra po ok. 25 i 1 piętro ok. 38. Półka nad książkami trafia w linię ok. 231 z resztą ściany.
   - (B) 4 piętra po ok. 28 (same książki).
   - (C) 3 piętra po ok. 25 i 2 niskie po ok. 18.
3. **Półki nad biurkiem na 150 / 185 / 220 / 255 przy górze 272.** Ostatnie piętro miałoby ok. 13 cm w świetle, więc jest bezużyteczne. Propozycja: 3 piętra po ok. 38 (półki na ok. 191 i ok. 231), w tych samych liniach co kolumna.
4. **Komputer we wnęce: 8 + 50 + 27 = 85, a wnęka ma 80.** Gdy komputer stoi 8 cm od ścianki kolumny, front kończy się na X = 113, czyli ok. 22 cm przed krawędzią biurka (135), nie 27. Na tackę CD to wystarczy, bo wysuwa się na ok. 15 cm. Za tyłem są tylne porty (zasilanie, karta graficzna), więc 8 cm to rozsądne minimum i nie należy go zmniejszać.
5. **Biurko i szafka zajmują ścianę bez zapasu.** Jeżeli po obu stronach ściany są ściany boczne (narożniki), mebel nie może mieć szerokości 287 co do milimetra. Potrzebny jest luz rzędu 0,5–1 cm z każdej strony, zakryty listwą lub blendą. Jeśli z któregoś boku jest otwarta przestrzeń, problem znika.
6. **Monitory.** Dwa ekrany 27" 16:9 mają razem ok. 123 cm szerokości, a biurko 114. Pewnie stoją pod kątem albo wystają. Nie przeszkadza to zabudowie, bo dno części górnej na 150 jest 11 cm nad górą monitorów.
7. **Szyba komputera.** Front patrzy w prawo, więc w stronę pokoju zwrócony jest lewy bok obudowy (patrząc od frontu). Większość obudów ma szybę właśnie po lewej, ale trzeba to sprawdzić na konkretnej obudowie.

## 4. Konstrukcja i mocowanie (z danych wejściowych)

- Korpus z płyty 18 mm, tył HDF 3 mm. Ciężkie rzeczy na dole, lekkie wysoko.
- Kolumna i szafka pod wnęką stoją na podłodze. Kolumnę trzeba dodatkowo przykręcić do ściany (zabezpieczenie przed przewróceniem).
- Część górna wisi. Do porothermu kotwy chemiczne z tulejami siatkowymi M8–M10, wiercenie bez udaru. Mocowanie przez listwę nośną z punktami co 40–50 cm, nie na dwóch punktach.
- Kable: przepust w tylnej ściance wnęki i poziomy kanał z tyłu.
- Rozpiętość półek części górnej to ok. 78 cm w świetle. Przy 18 mm i książkach na granicy akceptowalnego ugięcia (kilka mm). Do rozważenia listwa wzmacniająca pod tylną krawędzią półek z książkami.

## 5. Do ustalenia z użytkownikiem

1. Czy ściana jest między dwiema ścianami bocznymi (narożniki z obu stron)? Od tego zależą luzy montażowe (pkt 3.5).
2. Czy po lewej od biurka jest naprawdę 135 cm wolnego (bez szczelin przy szafce)? Trzeba zmierzyć na miejscu.
3. Czy dolne części (kolumna 0–150, szafka pod wnęką) mają drzwiczki, czy zostają otwarte?
4. Wariant książek nad wnęką (pkt 3.2: A / B / C).
5. Góra mebla na 272 zamiast 275 (pkt 3.1), z blendą do sufitu czy bez?
6. Głębokość części górnej: 30 jak kolumna (jedna płaszczyzna frontów) czy płycej (25)? Półki na książki pełne czy płytsze (18–20)?
7. Jak zamocować półkę na 95 nad szafką: na wsporniku ukrytym w ścianie, czy na bocznej ściance zwisającej z części górnej? Czy pudełko na gry stoi na szafce, czy na tej półce?
8. Czy szyba komputera jest po lewej stronie obudowy (patrząc od frontu)? (pkt 3.7)
