# Półki w pokoju – specyfikacja (faza analizy)

Zabudowa ściany z biurkiem obejmuje:
- kolumnę na segregatory z drzwiczkami na całej wysokości,
- szafkę z drzwiczkami pod wnęką na komputer,
- wiszącą część górną nad wnęką, biurkiem i istniejącą szafką.

Wszystkie wymiary są w cm. X liczymy od lewej ściany, tak jak widzi ją osoba stojąca w pokoju. Y to odległość od ściany tylnej. Z to wysokość od podłogi.

Status fazy: **zamknięta** (2026-12-17). Schemat poglądowy z wymiarami: [`spec/preview.png`](./spec/preview.png), czyli widok z przodu i przekrój boczny kolumny. Generuje go `spec/szkic.py`, a komenda jest w nagłówku skryptu. Po każdej zmianie ustaleń wygeneruj go ponownie.

## 1. Dane wejściowe

- Ściana: 287 × 275, porotherm, **narożniki z obu stron**.
- Podłoga drewniana z **ogrzewaniem podłogowym**. Pod meblami i za nimi musi krążyć powietrze.
- Biurko: 114 × 61, blat na 76,5, **od lewej ściany do biurka zmierzono 134**. Nad biurkiem dwa monitory 27" (dół ok. 103, góra ok. 139).
- Istniejąca szafka: 38 szer., 60 wys., przy prawej ścianie (134 + 114 + 38 = 286, więc zostaje ok. 1 cm luzu).
- Komputer: 45 (wys.) × 50 (głęb.) × 19 (szer.). Stoi pionowo, obrócony bokiem: wzdłuż ściany ma 50, w głąb 19. Front i napęd CD patrzą w prawo, porty na górze. **Szyba jest na lewym boku obudowy**, więc przy frontem w prawo patrzy na pokój.

## 2. Przebieg dyskusji

1. Góry na 275, czyli pod sam sufit, nie da się postawić: przekątna kolumny 30 × 275 to ok. 276,6. **Mebel jest podzielony w pionie** na moduły dolne i górne, góra na 274 (1 cm luzu do sufitu).
2. Książki nad wnęką: wejściowe 3 × 25 + 2 × 33 się nie mieściły. **Wybrano 4 równe piętra.**
3. Półki nad biurkiem na 150 / 185 / 220 / 255 zastąpiono 3 równymi piętrami, w liniach kolumny.
4. **Głębokość części górnej taka jak kolumny.** **Półkę na 95 nad szafką usunięto.**
5. Przez ogrzewanie podłogowe dolne moduły **stoją na nóżkach 10 cm bez osłony** (pełna cyrkulacja i łatwe sprzątanie). Z nóżkami segregator (32) nie mieścił się w 4 piętrach kolumny do 150. **Podział przeniesiono na 160.**
6. **Cała kolumna jest na segregatory i ma drzwiczki na całej wysokości**, także w module górnym.
7. **Meble są odsunięte od ściany o 2 cm** (kanał wylotu ciepłego powietrza). Sposób maskowania szczeliny opisuje sekcja 4.
8. Po pomiarze 134 cm szafka pod wnęką ma 78,5 szer. (0,5 luzu do biurka). Przegrody części wiszącej przesunięto na 133,5 i 210, więc wyszły trzy prawie równe przedziały.
9. **Część wisząca jest podzielona na 3 osobne szafki (4a, 4b, 4c), każda z własnymi dwoma bokami.** Półki mają być przykręcone na stałe wkrętami przez boki. Przy wspólnej przegrodzie i półkach na tej samej wysokości po obu stronach wkręty z obu stron trafiałyby w to samo miejsce. Do tego jedną szafkę 231,5 × 114 trudno podnieść i zawiesić. Na stykach są teraz dwa boki obok siebie (3,6), tak samo jak przy kolumnie.

## 3. Układ (od lewej do prawej)

| Moduł | X | Z | Przedziały (w świetle) | Front |
|---|---|---|---|---|
| 1. Kolumna dolna (na nóżkach) | 0,5–55 | 10–160 | 4 × ok. 35,2: segregatory | 2 drzwiczki ok. 54,5 × 75, styk na osi półki ok. 85 |
| 2. Kolumna górna (stoi na module 1) | 0,5–55 | 160–274 | 3 × ok. 35,6: segregatory | 1 drzwiczki ok. 54,5 × 114 |
| 3. Szafka pod wnęką (na nóżkach) | 55–133,5 | 10–76,5 | dół ok. 35,2: segregatory; góra ok. 25,9: pudełka (półka w linii z kolumną) | 2 drzwiczki ok. 39 × 64,4, pod blatem; blat wysunięty do lica drzwiczek (31,5 głęb.) |
| Wnęka na komputer | 55–133,5 | 76,5–160 | komputer na blacie modułu 3, bez frontu | — |
| Biurko (istniejące) | 134–248 | — | bez zabudowy po bokach | — |
| Szafka (istniejąca) | ok. 249–287 | 0–60 | — | — |
| 4a. Szafka wisząca nad wnęką | 55–133,5 | 160–274 | 4 × ok. 26,2: książki; 74,9 w świetle | otwarta |
| 4b. Szafka wisząca nad biurkiem | 133,5–210 | 160–274 | 3 × ok. 35,6: pudła; 72,9 w świetle | otwarta |
| 4c. Szafka wisząca nad biurkiem/szafką | 210–286,5 | 160–274 | 3 × ok. 35,6: pudła; 72,9 w świetle | otwarta |

Szafki wiszące 4a, 4b i 4c to osobne korpusy, każdy ma własne boki, wieniec górny i dolny. Stykają się bokami (dwie płyty po 1,8) i są skręcone ze sobą. Półki 4b i 4c leżą w tych samych liniach co półki modułu 2. W 4a są książki na pełną głębokość półek.

### Linie poziome

- 0–10: nóżki regulowane, otwarte (bez cokołu).
- 10: wieniec dolny modułów 1 i 3.
- ok. 47: półka w module 1 i w module 3, w jednej linii.
- 76,5: blat modułu 3, równo z blatem biurka.
- 160: podział. Wieniec górny modułu 1, wieniec dolny modułu 2 i dna szafek 4a–4c.
- ok. 197 i ok. 236: półki modułu 2 i szafek 4b i 4c.
- 274: góra modułu 2 i szafek 4a–4c, 1 cm do sufitu.

### Komputer we wnęce

- Położenie: komputer stoi 8 cm od lewej ścianki wnęki (tylne porty i kable), na X = 63–113.
- Odstępy: do biurka zostaje 21 cm, na tackę CD (ok. 15) wystarczy. Nad komputerem (góra ok. 121,5) do dna szafki 4a jest ok. 38,5 cm.
- Monitory: do dna szafek 4b i 4c zostaje 21 cm nad nimi.
- Szyba: patrzy na pokój.

## 4. Odsunięcie od ściany i jego maskowanie

Ciepło z podłogi wchodzi pod meble przez otwarte nóżki, nagrzewa się za plecami mebla i musi uchodzić w górę. Dlatego między HDF tyłu a ścianą jest kanał 2 cm. Z przodu nie może go być widać.

- **Boki do ściany, HDF cofnięty.** Ścianki boczne wszystkich modułów mają 32 głębokości i dochodzą do ściany. HDF jest wpuszczony 2 cm od tylnej krawędzi boków (we frezie w bokach albo na listewkach). Wieńce i półki kończą się na HDF.
  - Szczelinę z boku zasłaniają boki, więc ani z pokoju, ani z wnęki nie widać jej w żadnym widoku.
  - Wnętrze ma od frontu do HDF ok. 29,7, więc segregatory (28,5) się mieszczą.
- **Dołem:** wieńce dolne modułów 1 i 3 kończą się na HDF. Za nimi zostaje szczelina wlotowa 2 cm, niewidoczna, bo jest pod meblem, z tyłu, na wysokości nóżek.
- **Górą kolumny (274):** kanał wychodzi szczeliną za wieńcem górnym, 1 cm pod sufitem. Patrząc z dołu nie da się jej zobaczyć.
- **Za blatem modułu 3 (dno wnęki na 76,5)** to jedyne miejsce, gdzie szczelinę widać z góry.
  - Rozwiązanie: wyjmowana listwa maskująca z otworami lub szczelinami wentylacyjnymi albo z przepustami.
  - Ta sama szczelina służy jako pionowy kanał kablowy z wnęki w dół.
- **Szafki wiszące 4a–4c:** boki 32 do ściany, wieniec dolny też dochodzi do ściany. Pod nimi nie jest potrzebny wlot powietrza, a dołem nie widać szczeliny.
  - W kanale 2 cm za HDF jest listwa nośna (płyta 18 mm), przykręcona do ściany kotwami. Jest tam też poziomy kanał kablowy.
- **Wynik:** korpusy wszystkich modułów mają lico frontu na 32 od ściany, więc moduł 2 i szafki 4a–4c są w jednej płaszczyźnie. Drzwiczki w modułach 1, 2 i 3 dochodzą do 33,8.

## 5. Konstrukcja i mocowanie

- **Materiały:** korpusy z płyty 18 mm, tył HDF 3 mm (wpuszczony, patrz sekcja 4). Drzwiczki 18 mm, nakładane.
- **Moduły stojące (1, 3):** każdy jest osobnym korpusem z własnymi ściankami. Moduły 1 i 3 stoją na nóżkach regulowanych (wysokość 10, do poziomowania na drewnianej podłodze). Nóżki kładziemy pod wieńcem dolnym, na którym stoją ścianki boczne.
- **Kolumna (moduły 1 + 2):**
  - Na styku modułów (160) wieniec górny modułu 1 i wieniec dolny modułu 2 są wpuszczone między boki (50,9). Boki kolumny tworzą dzięki temu ciągłą linię przez podział (148,2 + 112,2). To decyzja wizualna, nośność się nie zmienia: moduł 1 dalej stoi bokami na pełnym wieńcu dolnym, a wieniec górny modułu 2 leży na bokach.
  - Pełna segregatorów jest ciężka i wysoka (274), z ciężarem także na samej górze. Moduły 1 i 2 są skręcone ze sobą, a **oba przykręcone do ściany** (zabezpieczenie przed przewróceniem).
  - Górne piętra (do ok. 272) wymagają podnóżka.
- **Listwa nośna a boki do ściany:** wspólna listwa nośna (płyta 18 mm, 231,5 × 10, tuż pod wieńcem górnym) leży w kanale 2 cm za HDF. Boki szafek 4a–4c mają w tylnym górnym rogu wycięcie 2 × 10, przez które przechodzi listwa. W każdej szafce przed HDF, pod wieńcem górnym, jest wewnętrzna listwa montażowa 18 mm × 10. Szafkę przykręca się wkrętami przez nią i HDF do listwy nośnej.
- **Konstrukcja szafek wiszących 4a–4c (odwrotna niż stojących):** boki na całą wysokość (114), wieniec dolny i górny wpuszczone między boki i przykręcone do nich. Szafka wisi na bokach (listwa nośna w ich wycięciach), więc ciężar wieńców i półek przechodzi na boki. W modułach stojących (1, 2, 3) jest odwrotnie: boki stoją na wieńcu dolnym, a ciężar idzie przez wieńce na nóżki.
- **Szafki 4a–4c:** wiszą. Do porothermu kotwy chemiczne z tulejami siatkowymi M8–M10, wiercenie bez udaru. Wspólna listwa nośna na całą szerokość (ok. 231) z punktami co 40–50 cm wyznacza jedną poziomą linię dla wszystkich trzech szafek. Montaż kolejno: każda szafka jest dosuwana, przykręcana do listwy (bez zawieszek, więc nie potrzeba luzu na podnoszenie) i skręcana z sąsiednią.
- **Półki:** przykręcone na stałe wkrętami przez boki własnej szafki (nie na podpórkach). Na stykach szafek nie ma kolizji wkrętów, bo każda półka ma swój bok.
- **Rozpiętość półek:** w szafkach wiszących ok. 73–75 w świetle. Przy książkach do rozważenia listwa wzmacniająca pod tylną krawędzią.
- **Listwa maskująca za blatem wnęki:** płyta 12 mm, 74,9 × 2,3, wyjmowana, z otworami wentylacyjnymi lub przepustem kablowym, równo z blatem.
- **Kable:** przepust z wnęki do kanału za HDF i poziomy kanał w szczelinie 2 cm za szafkami 4a–4c.
- **Formatki:**
  - Najdłuższa płyta to bok modułu 1, 150. Wieńce szafek wiszących mają 78,5 i 76,5, więc pojedynczą płytę łatwo przenieść i zamontować.
  - Boki: moduł 1 150, moduł 2 114, szafki 4a–4c 114.
  - Listwa nośna ok. 231 też mieści się w arkuszu 280.
  - Największe drzwiczki: 54,5 × 114.

## 6. Do potwierdzenia

Brak. Wszystkie pytania użytkownika są zamknięte.

## 7. Zamknięcie fazy

Faza analizy jest zamknięta. Wygenerowano `spec/preview.png`: `python3 spec/szkic.py /tmp/p.svg && rsvg-convert -b white -z 1.5 /tmp/p.svg -o spec/preview.png`. Następny krok to model OpenSCAD (`polki_pokoj.scad`).
