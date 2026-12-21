# Szafa w wiatrołapie — lista formatek

Źródło: `szafa_wiatrolap.scad` (wymiary z `echo` modułu `plyta()`), specyfikacja: [`szafa_wiatrolap.md`](./szafa_wiatrolap.md). Wymiary w mm, zaokrąglone do 0,5 mm; kolejność: długość × szerokość.

Konstrukcja: korpus wieszakowy (sekcje lewa + środkowa, bez przegrody powyżej półki 50) i korpus sekcji prawej — każdy jako moduł dolny (8–205 cm, na cokole) i nadstawka (205–272 cm). Blendy 3 cm przy obu ścianach (od podłogi do sufitu) i pod sufitem. Fronty w 3 kolumnach po ok. 53,7 cm. Wszystkie formatki mieszczą się w arkuszu 2800 × 2100 (płyta) i 2850 × 2070 (HDF).

## Korpus — płyta laminowana 18 mm (kolor wnętrza do ustalenia)

| Element | Wymiar | Szt. | Uwagi |
|---|---|---|---|
| Bok modułu dolnego | 1934 × 579 | 4 | stoi na wieńcu dolnym (2 korpusy) |
| Bok nadstawki | 634 × 579 | 4 | 2 nadstawki |
| Wieniec korpusu wieszakowego (dolny/górny) | 1073,5 × 579 | 4 | moduł dolny ×2, nadstawka ×2; wieniec górny modułu dolnego = „półka 205” |
| Wieniec korpusu prawego (dolny/górny) | 579 × 536,5 | 4 | moduł dolny ×2, nadstawka ×2 |
| Półka części wieszakowej | 1037,5 × 579 | 3 | 50 (nad szufladami), 180 (nad drążkiem), 240 (nadstawka) — bez podparcia w środku, na lekkie rzeczy |
| Przegroda środkowa — strefa szuflad | 579 × 384 | 1 | między wieńcem dolnym a półką 50; do niej mocowane prowadnice |
| Półka sekcji prawej | 579 × 500,5 | 6 | 50, 105, 130, 155, 180, 240 |
| Listwa dystansowa (sekcja prawa) | 579 × 532 | 1 | po stronie zawiasów, przy szufladach wewnętrznych 50–105 |
| Front szuflady wewnętrznej | 478,5 × 262 | 2 | płyta korpusowa, cofnięty ok. 2 cm za lico korpusu |
| Cokół — listwa frontowa | 1610 × 80 | 1 | ze szczelinami wentylacyjnymi 70 × 25 (12 szt.), cofnięta 4 cm za lico korpusu |
| Cokół — listwa tylna | 1610 × 80 | 1 | |
| Cokół — poprzeczka | 503 × 80 | 5 | pod bokami korpusów dolnych i pod przegrodą środkową |

## Tyły — HDF 3 mm

| Element | Wymiar | Szt. | Uwagi |
|---|---|---|---|
| Tył korpusu wieszakowego — moduł dolny | 1961 × 1064,5 | 1 | doklejony od zewnątrz, zakładka 13,5 mm na boki i wieńce |
| Tył korpusu prawego — moduł dolny | 1961 × 527,5 | 1 | jw. |
| Tył nadstawki wieszakowej | 1064,5 × 661 | 1 | jw. |
| Tył nadstawki prawej | 661 × 527,5 | 1 | jw. |

## Fronty i blendy — MDF lakierowany mat 18 mm (Flügger Dawn 01 — potrzebny kod NCS / próbka)

Szczeliny wg standardu (`front_zakres()` w `libs/plyta.scad`): 4 mm między frontami i 4 mm od blend (boczne i górna); dół szuflad dolnych równo z korpusem (pod nim cofnięty cokół). Fronty kolumn skrajnych są o 2 mm węższe niż środkowej (pełna szczelina od blendy). Frez: pojedynczy rowek 3–5 mm w formie ramki — drzwi 7 cm od krawędzi, szuflady 4,5 cm.

| Element | Wymiar | Szt. | Uwagi |
|---|---|---|---|
| Front szuflady dolnej — kolumny skrajne / środkowa | 530,5 × 208 / 532,5 × 208 | 2 + 1 | pas 8–29 cm, dół równo z korpusem |
| Front szuflady górnej — kolumny skrajne / środkowa | 530,5 × 206 / 532,5 × 206 | 2 + 1 | pas 29–50 cm |
| Drzwi środkowe — kolumny skrajne / środkowa | 1546 × 530,5 / 1546 × 532,5 | 2 + 1 | pas 50–205 cm; 3 zawiasy z cichym domykaniem; środkowe z kieszenią na lustro |
| Drzwi górne — kolumny skrajne / środkowa | 664 × 530,5 / 664 × 532,5 | 2 + 1 | pas 205–272 cm, 4 mm pod blendą górną; otwierane do boku, 2 zawiasy |
| Blenda boczna | 2750 × 30 | 2 | od podłogi do sufitu, przy obu ścianach |
| Blenda górna | 1610 × 30 | 1 | pod sufitem, między blendami bocznymi |

Zawiasy: lewe drzwi z lewej, środkowe i prawe z prawej (oba pasy). Drzwi lewe i środkowe stykają się bez ścianki za nimi (wspólna część wieszakowa).

## Skrzynki szuflad (8 szt.)

| Element | Wymiar | Szt. | Materiał |
|---|---|---|---|
| Bok skrzynki — szuflady dolne | 500 × 150 | 12 | płyta 16 mm |
| Przód/tył skrzynki — szuflady dolne, sekcje lewa i środkowa | 451,5 × 150 | 8 | płyta 16 mm |
| Przód/tył skrzynki — szuflady dolne, sekcja prawa | 442,5 × 150 | 4 | płyta 16 mm |
| Dno — szuflady dolne, sekcje lewa i środkowa | 500 × 483,5 | 4 | HDF 3 mm |
| Dno — szuflady dolne, sekcja prawa | 500 × 474,5 | 2 | HDF 3 mm |
| Bok skrzynki — szuflady wewnętrzne | 450 × 150 | 4 | płyta 16 mm |
| Przód/tył skrzynki — szuflady wewnętrzne | 424,5 × 150 | 4 | płyta 16 mm |
| Dno — szuflady wewnętrzne | 456,5 × 450 | 2 | HDF 3 mm |

Szerokości skrzynek zakładają prowadnice pełnego wysuwu (dolne 500 mm, wewnętrzne 450 mm), 13 mm z każdej strony — dopasować do konkretnych prowadnic wykonawcy.

## Pozostałe elementy (nie formatki)

- Lustro 4 mm, 330 × 1280, z folią bezpieczną, wpuszczone w kieszeń środkowych drzwi (62–190 cm od podłogi).
- Drążek stalowy owalny 30 × 15, dł. ok. 1037 mm — 1 szt. (na 165 cm), bez wspornika środkowego.
- Prowadnice pełnego wysuwu: 500 mm — 6 kpl., 450 mm — 2 kpl.
- Zawiasy z cichym domykaniem — 15 szt. (3 drzwi × 3 + 3 drzwi × 2).
- Uchwyty — 12 szt., jeden model, rozstaw 128 mm (model do ustalenia z wykonawcą): 6 w drzwiach (pionowo), 6 w szufladach (poziomo, na środku frontu).

<!-- formatki-mebla:start (sekcja generowana przez skill formatki-mebla — nie edytuj ręcznie) -->

## Lista dla hurtowni (wygenerowana z `szafa_wiatrolap.scad`)

Wymiary w mm (zaokrąglone do 0,5 mm), długość ≥ szerokość. Okleina: liczba oklejonych krawędzi na długości / na szerokości (0–2), zgodnie z parametrem `okleina` w `plyta()` (domyślnie 4 krawędzie, HDF bez okleiny). Ta sama lista jest w `formatki.csv`.

### płyta 18 mm

| Lp | Długość | Szerokość | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 1 | 2750 | 30 | 2 | 2 | 2 |  |
| 2 | 1934 | 579 | 4 | 2 | 2 |  |
| 3 | 1610 | 80 | 2 | 2 | 2 |  |
| 4 | 1610 | 30 | 1 | 2 | 2 |  |
| 5 | 1546 | 532,5 | 1 | 2 | 2 |  |
| 6 | 1546 | 530,5 | 2 | 2 | 2 |  |
| 7 | 1073,5 | 579 | 4 | 2 | 2 |  |
| 8 | 1037,5 | 579 | 3 | 2 | 2 |  |
| 9 | 664 | 532,5 | 1 | 2 | 2 |  |
| 10 | 664 | 530,5 | 2 | 2 | 2 |  |
| 11 | 634 | 579 | 4 | 2 | 2 |  |
| 12 | 579 | 536,5 | 4 | 2 | 2 |  |
| 13 | 579 | 532 | 1 | 2 | 2 |  |
| 14 | 579 | 500,5 | 6 | 2 | 2 |  |
| 15 | 579 | 384 | 1 | 2 | 2 |  |
| 16 | 532,5 | 208 | 1 | 2 | 2 |  |
| 17 | 532,5 | 206 | 1 | 2 | 2 |  |
| 18 | 530,5 | 208 | 2 | 2 | 2 |  |
| 19 | 530,5 | 206 | 2 | 2 | 2 |  |
| 20 | 503 | 80 | 5 | 2 | 2 |  |
| 21 | 478,5 | 262 | 2 | 2 | 2 |  |

### płyta 16 mm

| Lp | Długość | Szerokość | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 22 | 500 | 150 | 12 | 2 | 2 |  |
| 23 | 451,5 | 150 | 8 | 2 | 2 |  |
| 24 | 450 | 150 | 4 | 2 | 2 |  |
| 25 | 442,5 | 150 | 4 | 2 | 2 |  |
| 26 | 424,5 | 150 | 4 | 2 | 2 |  |

### płyta 3 mm

| Lp | Długość | Szerokość | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 27 | 1961 | 1064,5 | 1 | 0 | 0 |  |
| 28 | 1961 | 527,5 | 1 | 0 | 0 |  |
| 29 | 1064,5 | 661 | 1 | 0 | 0 |  |
| 30 | 661 | 527,5 | 1 | 0 | 0 |  |
| 31 | 500 | 483,5 | 4 | 0 | 0 |  |
| 32 | 500 | 474,5 | 2 | 0 | 0 |  |
| 33 | 456,5 | 450 | 2 | 0 | 0 |  |

### Podsumowanie

| Materiał | Formatek | Powierzchnia [m²] | Okleina [mb] |
|---|---:|---:|---:|
| płyta 18 mm | 51 | 18,85 | 137,2 |
| płyta 16 mm | 32 | 2,23 | 39,4 |
| płyta 3 mm | 12 | 6,03 | 0,0 |

<!-- formatki-mebla:end -->
