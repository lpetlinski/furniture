# Półki w pokoju – specyfikacja (faza analizy)

Zabudowa ściany z biurkiem obejmuje:
- kolumnę na segregatory z drzwiczkami na całej wysokości,
- szafkę z drzwiczkami pod wnęką na komputer,
- wiszącą część górną nad wnęką, biurkiem i istniejącą szafką.

Wszystkie wymiary są w cm. X liczymy od lewej ściany, tak jak widzi ją osoba stojąca w pokoju. Y to odległość od ściany tylnej. Z to wysokość od podłogi.

Status fazy: **zamknięta** (2026-12-17). Schemat poglądowy z wymiarami: [`spec/preview.png`](./spec/preview.png), czyli widok z przodu i przekrój boczny kolumny. Generuje go `spec/szkic.py`, a komenda jest w nagłówku skryptu. Po każdej zmianie ustaleń wygeneruj go ponownie.

## 1. Dane wejściowe

- Ściana: **286,4 × 277** (pomiar 2026-12-28; wcześniej przyjęto 287 × 275), porotherm, **narożniki z obu stron**.
- Podłoga drewniana z **ogrzewaniem podłogowym**. Pod meblami i za nimi musi krążyć powietrze.
- Biurko: 114 × 61, blat na 76,5. **Od prawej ściany do lewej krawędzi biurka zmierzono 152,6** (2026-12-28), więc od lewej ściany do biurka jest 286,4 − 152,6 = 133,8 (wcześniej przyjęto 134). Nad biurkiem dwa monitory 27" (dół ok. 103, góra ok. 139).
- Istniejąca szafka: 38 szer., 60 wys., przy prawej ścianie (133,8 + 114 + 38 = 285,8, więc zostaje 0,6 luzu).
- Drukarka: 42,5 szer. × 16 wys. (z włożonymi kartkami ok. 34) × 31 głęb. (z kartkami ok. 41, z rozłożonym podajnikiem ok. 39). Ma być łatwo dostępna.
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
10. **Zmiany z 2026-12-18:**
    - **Szafki wiszące są płytsze od modułów stojących:** półki mają 30 cm, a cała szafka 32,3 od ściany (2 cm kanału i HDF), czyli jest cofnięta o ok. 9,5 względem frontów kolumny i szafki pod wnęką. (Najpierw ustalono półki 20; potem pogłębiono je do 30, żeby mieściły się większe albumy i pudła.)
    - **Drukarka jest w kolumnie, za drzwiczkami.** Inne miejsca odpadły: wnęka obok komputera ma tylko ok. 20 cm, nad komputerem zasłoniłaby porty, na istniejącej szafce jest za wąsko (ok. 38 cm), a szafka pod wnęką jest za płytka i za nisko. Żeby drukarka (31) zmieściła się za zamkniętymi drzwiczkami, kolumna ma boki 34 zamiast 32 (w środku 31,7). Trzeci przedział od dołu ma 37,5 w świetle (taca z kartkami 34). Pozostałe przedziały kolumny dolnej mają po 34,5. Kolumna ma teraz 6 przedziałów na segregatory zamiast 7.
    - **Szafka pod wnęką ma szufladę:** górny przedział (26,6) zamieniono na szufladę na prowadnicach.
    - **Szafka pod wnęką jest pogłębiona do 34**, tak samo jak kolumna, więc fronty wszystkich modułów stojących są w jednej linii.
    - **Blenda 3 cm przy lewej ścianie.** Kolumna jest odsunięta od lewej ściany o 3 cm (X = 3–55, szerokość 52). Szczelinę zasłania blenda z MDF lakierowanego 18 mm (jak fronty, bez frezu) w płaszczyźnie drzwiczek, 3 × 264 (od nóżek do góry kolumny), przykręcona do boku kolumny przez listewki dystansowe. Dzięki niej drzwiczki kolumny (zawiasy od strony ściany) otwierają się swobodnie, ponad 90°. W kolumnie jest 48,4 w świetle, więc drukarka (42,5) dalej się mieści.
    - **Szafka pod wnęką ma same szuflady:** zamiast drzwiczek i półki są 3 szuflady o równych frontach (ok. 21,2). Segregatory są tylko w kolumnie.
    - **Moduły stojące (1, 2, 3) pogłębione do 40** (w środku 37,7). Drukarka z rozłożonym podajnikiem potrzebuje ok. 39. Jeśli przy drukowaniu zabraknie miejsca, wystarczy otworzyć drzwiczki (decyzja użytkownika). Fronty stoją 41,8 od ściany.
11. **Zmiany z 2026-12-23:**
    - **Blat szafki pod wnęką dochodzi do ściany** (41,8 głęb., od ściany do lica frontów). Wyjmowana listwa maskująca za blatem jest usunięta. Kable idą przez przepust w blacie przy tylnej krawędzi.
    - **Szafki wiszące wiszą na zawieszkach** (ukryte zawieszki narożne z tworzywa z hakiem stalowym i regulacją, wzór od użytkownika). Usunięto wspólną listwę nośną (płyta 18 mm), wycięcia na nią w bokach i wewnętrzne listwy montażowe.

12. **Pomiar z 2026-12-28:** ściana ma 286,4 × 277, a biurko jest 152,6 od prawej ściany (czyli 133,8 od lewej). Przeliczono układ, zachowując dotychczasowe luzy:
    - **Góra na 276**, nadal 1 cm do sufitu (było 274). Moduł 2 i szafki 4a–4c mają 116 wysokości zamiast 114. Przedziały: kolumna górna, 4b i 4c 3 × ok. 36,3 (było 35,6), 4a 4 × ok. 26,8 (było 26,2).
    - **Szafka pod wnęką ma 78,3** (X 55–133,3, 0,5 luzu do biurka), czyli 74,7 w świetle.
    - **Szafki wiszące:** 4a 55–133,3, a 4b i 4c są równe po 76,3 (133,3–209,6–285,9). Przy prawej ścianie zostaje 0,5 luzu. W świetle: 74,7 / 72,7 / 72,7.
    - Kolumna (moduły 1 i 2) i blenda zostają na X 0–55. Blenda ma 266 wysokości (10–276).
13. **Zmiana z 2026-12-29: kanał za plecami 1,6 zamiast 2 cm.** Głębokość boków modułów stojących zostaje 40 (fronty dalej 41,8 od ściany), więc w środku jest 38,1 zamiast 37,7 (szuflady dalej NL 350). Szafki wiszące zostają 32,3 od ściany (dalej cofnięte o ok. 9,5 względem frontów), a ich półki są pogłębione do 30,4.

## 3. Układ (od lewej do prawej)

| Moduł | X | Z | Przedziały (w świetle) | Front |
|---|---|---|---|---|
| Blenda (stała, płyta 18 mm) | 0–3 | 10–276 | zasłania szczelinę przy lewej ścianie | — |
| 1. Kolumna dolna (na nóżkach), głęb. 40 | 3–55 | 10–160 | od dołu: 34,5 segregatory, 34,5 segregatory, **37,5 drukarka**, 34,5 segregatory | 2 drzwiczki: dolne ok. 52 × 73,5, górne ok. 52 × 76,5, styk na osi półki ok. 83,5; drukarka za górnymi |
| 2. Kolumna górna (stoi na module 1), głęb. 40 | 3–55 | 160–276 | 3 × ok. 36,3: segregatory | 1 drzwiczki ok. 52 × 116 |
| 3. Szafka pod wnęką (na nóżkach), głęb. 40 | 55–133,3 | 10–76,5 | bez półek: **3 szuflady** GTV AXIS PRO C (bok 16,8 wys.) | 3 fronty szuflad ok. 78,1 × 21,2, pod blatem; blat od ściany do lica frontów (41,8 głęb.) |
| Wnęka na komputer | 55–133,3 | 76,5–160 | komputer na blacie modułu 3, bez frontu | — |
| Biurko (istniejące) | 133,8–247,8 | — | bez zabudowy po bokach | — |
| Szafka (istniejąca) | 248,4–286,4 | 0–60 | — | — |
| 4a. Szafka wisząca nad wnęką, głęb. 32,3 | 55–133,3 | 160–276 | 4 × ok. 26,8: książki; 74,7 w świetle | otwarta |
| 4b. Szafka wisząca nad biurkiem, głęb. 32,3 | 133,3–209,6 | 160–276 | 3 × ok. 36,3: pudła; 72,7 w świetle | otwarta |
| 4c. Szafka wisząca nad biurkiem/szafką, głęb. 32,3 | 209,6–285,9 | 160–276 | 3 × ok. 36,3: pudła; 72,7 w świetle | otwarta |

Szafki wiszące 4a, 4b i 4c to osobne korpusy, każdy ma własne boki, wieniec górny i dolny. Stykają się bokami (dwie płyty po 1,8) i są skręcone ze sobą. Półki 4b i 4c leżą w tych samych liniach co półki modułu 2. W 4a są książki na półkach 30,4 cm.

### Linie poziome

- 0–10: nóżki regulowane, otwarte (bez cokołu).
- 10: wieniec dolny modułów 1 i 3.
- ok. 46,3: półka w module 1.
- ok. 82,6 i ok. 121,9: półki pod i nad przedziałem drukarki w module 1.
- 76,5: blat modułu 3, równo z blatem biurka.
- 160: podział. Wieniec górny modułu 1, wieniec dolny modułu 2 i dna szafek 4a–4c.
- ok. 198 i ok. 237: półki modułu 2 i szafek 4b i 4c.
- 276: góra modułu 2 i szafek 4a–4c, 1 cm do sufitu (277).

### Komputer we wnęce

- Położenie: komputer stoi 8 cm od lewej ścianki wnęki (tylne porty i kable), na X = 63–113.
- Odstępy: do biurka zostaje 20,8 cm, na tackę CD (ok. 15) wystarczy. Nad komputerem (góra ok. 121,5) do dna szafki 4a jest ok. 38,5 cm.
- Monitory: do dna szafek 4b i 4c zostaje 21 cm nad nimi.
- Szyba: patrzy na pokój.

## 4. Odsunięcie od ściany i jego maskowanie

Ciepło z podłogi wchodzi pod meble przez otwarte nóżki, nagrzewa się za plecami mebla i musi uchodzić w górę. Dlatego między HDF tyłu a ścianą jest kanał 1,6 cm (do 2026-12-29: 2 cm). Z przodu nie może go być widać.

- **Boki do ściany, HDF cofnięty.** Ścianki boczne dochodzą do ściany. Głębokość boków: moduły stojące (1, 2, 3) 40, szafki wiszące 32,3. HDF jest wpuszczony 1,6 cm od tylnej krawędzi boków (we frezie w bokach albo na listewkach). Wieńce i półki kończą się na HDF.
  - Szczelinę z boku zasłaniają boki, więc ani z pokoju, ani z wnęki nie widać jej w żadnym widoku.
  - Wnętrze od frontu do HDF: moduły stojące 38,1 (drukarka 31, z rozłożonym podajnikiem ok. 39; segregatory 28,5), szafki wiszące 30,4.
- **Dołem:** wieńce dolne modułów 1 i 3 kończą się na HDF. Za nimi zostaje szczelina wlotowa 1,6 cm, niewidoczna, bo jest pod meblem, z tyłu, na wysokości nóżek.
- **Górą kolumny (276):** kanał wychodzi szczeliną za wieńcem górnym, 1 cm pod sufitem. Patrząc z dołu nie da się jej zobaczyć.
- **Za blatem modułu 3 (dno wnęki na 76,5)** szczelinę byłoby widać z góry, dlatego blat dochodzi do ściany i zakrywa kanał. HDF kończy się pod blatem.
  - Kable z wnęki schodzą do kanału za HDF przez przepust w blacie przy tylnej krawędzi (otwór z maskownicą, np. ⌀ 60 mm). Kratka maskownicy wypuszcza też trochę ciepłego powietrza.
- **Szafki wiszące 4a–4c:** boki 32,3 do ściany, wieniec dolny też dochodzi do ściany. Pod nimi nie jest potrzebny wlot powietrza, a dołem nie widać szczeliny.
  - W kanale 1,6 cm za HDF są stalowe szyny zawieszkowe, przykręcone do ściany kotwami (patrz sekcja 5). Jest tam też poziomy kanał kablowy.
- **Wynik:** lica od ściany: fronty modułów stojących 41,8, w jednej linii, a szafki wiszące 32,3, cofnięte o ok. 9,5.

## 5. Konstrukcja i mocowanie

- **Materiały:** korpusy z płyty 18 mm, tył HDF 3 mm (wpuszczony, patrz sekcja 4). Fronty (drzwiczki i fronty szuflad) 18 mm, nakładane.
- **Fronty frezowane (2026-12-28, jak w `szafa_wiatrolap` i `wneka_pod_schodami`):** MDF lakierowany 18 mm, mat, krawędzie lakierowane, bez okleiny (laminowanej płyty wiórowej nie da się frezować). Frez domyślny (AGENTS.md, „Standardy frontów” pkt 4, 2026-12-28): podwójny rowek w formie ramki, zewnętrzna linia 6 cm od krawędzi, druga 0,6 cm dalej, tak samo na drzwiczkach i frontach szuflad. Frez jest dekoracyjny i nie zmienia wymiarów formatek. Blenda przy lewej ścianie jest z tego samego MDF lakierowanego, ale gładka (bez frezu), żeby kolorem nie odstawała od frontów. Kolor lakieru jest do ustalenia z lakiernią. Uchwyty zostają (rozstaw 128 mm).
- **Szczeliny frontów (standard, 2026-12-21):** 4 mm od blendy i między frontami (drzwiczki kolumny / fronty szuflad, drzwiczki nad sobą), 4 mm między szufladami i pod blatem. Dół nad nóżkami i góra kolumny (1 cm pod sufitem) są równo z korpusem, prawa krawędź frontów szuflad (przy biurku) też. Wszystkie drzwiczki kolumny mają tę samą szerokość (51,4), żeby ich krawędzie były w jednej linii.
- **Moduły stojące (1, 3):** każdy jest osobnym korpusem z własnymi ściankami. Moduły 1 i 3 stoją na nóżkach regulowanych (wysokość 10, do poziomowania na drewnianej podłodze). Nóżki kładziemy pod wieńcem dolnym, na którym stoją ścianki boczne.
- **Kolumna (moduły 1 + 2):**
  - Na styku modułów (160) wieniec górny modułu 1 i wieniec dolny modułu 2 są wpuszczone między boki (48,4). Boki kolumny tworzą dzięki temu ciągłą linię przez podział (148,2 + 114,2). To decyzja wizualna, nośność się nie zmienia: moduł 1 dalej stoi bokami na pełnym wieńcu dolnym, a wieniec górny modułu 2 leży na bokach.
  - Pełna segregatorów jest ciężka i wysoka (276), z ciężarem także na samej górze. Moduły 1 i 2 są skręcone ze sobą, a **oba przykręcone do ściany** (zabezpieczenie przed przewróceniem).
  - Górne piętra (do ok. 274) wymagają podnóżka.
  - Drukarka: kabel zasilający i USB przechodzą przez przepust w HDF do kanału za meblem. Przy drukowaniu górne drzwiczki modułu 1 są otwarte, bo wysunięta taca na kartki ma ok. 41.
- **Zawieszki szafek wiszących (2026-12-23):** każda szafka 4a–4c wisi na dwóch ukrytych zawieszkach narożnych (korpus z tworzywa, hak stalowy, regulacja w pionie i w głąb). Zawieszka jest przykręcona do boku w tylnym górnym rogu, przed HDF i pod wieńcem górnym. Jej hak przechodzi przez otwór w HDF i zaczepia o stalową szynę zawieszkową w kanale 1,6 cm za HDF (szyna ok. 1 cm grubości). Przed zakupem sprawdź w karcie zawieszki, czy obsługuje tył cofnięty o 1,6 cm (typowo ok. 2 cm) i czy zakres regulacji w głąb na to pozwala. Boki dochodzą do ściany, więc każda szafka ma własną szynę na szerokość w świetle (74,7 / 72,7 / 72,7). Szyny trzech szafek leżą na jednej poziomej linii, wyznaczonej laserem.
- **Konstrukcja szafek wiszących 4a–4c (odwrotna niż stojących):** boki na całą wysokość (116), wieniec dolny i górny wpuszczone między boki i przykręcone do nich. Szafka wisi na bokach (zawieszki są przykręcone do boków), więc ciężar wieńców i półek przechodzi na boki. W modułach stojących (1, 2, 3) jest odwrotnie: boki stoją na wieńcu dolnym, a ciężar idzie przez wieńce na nóżki.
- **Szafki 4a–4c:** wiszą. Szyny są przykręcone do porothermu kotwami chemicznymi z tulejami siatkowymi M8 co ok. 30–40 cm (wiercenie bez udaru). Montaż kolejno: szafkę zawiesza się na szynie przy zawieszkach wyregulowanych w dół. Nad szafką jest tylko 1 cm do sufitu, więc to musi wystarczyć, żeby hak wszedł nad szynę. Potem podnosi się ją śrubami regulacyjnymi do 276, dociąga do ściany i skręca z sąsiednią.
- **Półki:** przykręcone na stałe wkrętami przez boki własnej szafki (nie na podpórkach). Na stykach szafek nie ma kolizji wkrętów, bo każda półka ma swój bok.
- **Rozpiętość półek:** w szafkach wiszących ok. 73–75 w świetle (72,7 i 74,7). Przy książkach do rozważenia listwa wzmacniająca pod tylną krawędzią.
- **Szuflady (moduł 3, 3 szt., 2026-12-22 według standardu szuflad z `AGENTS.md` i `libs/szuflady.md`):** klasa **standard** (pokój, szuflady używane rzadziej niż w kuchni), czyli GTV zamiast Blum. **GTV AXIS PRO, wysokość C** (pełny bok stalowy 168 mm), **NL 350**, nośność 40 kg, **cichy domyk** (fronty z uchwytem), z **synchronizatorem PB-AXISPRO-SYNCHRO-P2O** (pręt 620 mm). AXIS PRO jest domyślnym systemem GTV (bez relingów). Szuflada (LW 74,7) jest ponad dwa razy szersza niż NL, a GTV pisze, że szerokość nie może przekraczać NL; przy przekroczeniu zaleca synchronizator (decyzja użytkownika 2026-12-22). Nazwa synchronizatora sugeruje wariant push to open, więc jego zgodność z cichym domykiem trzeba potwierdzić u sprzedawcy. Głębokość w świetle od lica do HDF 38,1, a AXIS PRO wymaga NL + 10 mm, więc NL 350. Szuflady leżą jedna nad drugą co 21,0 (światło 62,9 / 3); C wymaga min. 19,8, D (min. 23,0) się nie mieści. Boki stalowe; z płyty 16 mm są dno (bez okleiny) i tył (oklejona górna krawędź). Fronty nakładane 18 mm, równe, ok. 21,2 wysokości. Wcześniej (2026-12-22) Blum TANDEMBOX antaro C; zmieniony na GTV ze względu na koszt.
- **Kable:** przepust w blacie modułu 3 z wnęki do kanału za HDF i poziomy kanał w szczelinie 1,6 cm za szafkami 4a–4c.
- **Formatki:**
  - Najdłuższa płyta korpusu to bok modułu 1, 148,2. Wieńce szafek wiszących mają 74,7 i 72,7, więc pojedynczą płytę łatwo przenieść i zamontować.
  - Boki: moduł 1 148,2 × 40, moduł 2 114,2 × 40, moduł 3 62,9 × 40, szafki 4a–4c 116 × 32,3.
  - Największe drzwiczki: moduł 2, 52 × 116.
  - Blenda: 266 × 3.

## 6. Do potwierdzenia

- **Nośność zawieszek w szafce 4a (książki).** 4 półki po 74,7 z książkami to szacunkowo 100–120 kg, do tego szafka ok. 25 kg, a wszystko wisi na dwóch zawieszkach. Przed zakupem trzeba sprawdzić nośność pary w karcie produktu. Jeśli nie wystarcza, potrzebny jest mocniejszy model (stalowy). Ten sam model musi mieć skok regulacji pionowej, który pozwoli zawiesić szafkę przy 1 cm luzu do sufitu.

## 7. Zamknięcie fazy

Faza analizy jest zamknięta. Wygenerowano `spec/preview.png`: `python3 spec/szkic.py /tmp/p.svg && rsvg-convert -b white -z 1.5 /tmp/p.svg -o spec/preview.png`. Następny krok to model OpenSCAD (`polki_pokoj.scad`).
