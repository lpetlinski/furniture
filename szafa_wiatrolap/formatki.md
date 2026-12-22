# Szafa w wiatrołapie — lista formatek

Źródło: `szafa_wiatrolap.scad` (wymiary z `echo` modułu `plyta()`), specyfikacja: [`szafa_wiatrolap.md`](./szafa_wiatrolap.md). Wymiary w cm, zaokrąglone do 0,05 cm; kolejność: długość × szerokość. Grubości płyt, szczeliny i frezy w mm.

Konstrukcja: korpus wieszakowy (sekcje lewa + środkowa, bez przegrody powyżej półki 50) i korpus sekcji prawej — każdy jako moduł dolny (8–205 cm, na cokole) i nadstawka (205–272 cm). Blendy 3 cm przy obu ścianach (od podłogi do sufitu) i pod sufitem. Fronty w 3 kolumnach po ok. 53,7 cm. Wszystkie formatki mieszczą się w arkuszu 280 × 210 cm (płyta) i 285 × 207 cm (HDF).

## Korpus — płyta laminowana 18 mm (kolor wnętrza do ustalenia)

| Element | Wymiar | Szt. | Uwagi |
|---|---|---|---|
| Bok modułu dolnego | 193,4 × 57,9 | 4 | stoi na wieńcu dolnym (2 korpusy) |
| Bok nadstawki | 63,4 × 57,9 | 4 | 2 nadstawki |
| Wieniec korpusu wieszakowego (dolny/górny) | 107,35 × 57,9 | 4 | moduł dolny ×2, nadstawka ×2; wieniec górny modułu dolnego = „półka 205” |
| Wieniec korpusu prawego (dolny/górny) | 57,9 × 53,65 | 4 | moduł dolny ×2, nadstawka ×2 |
| Półka części wieszakowej | 103,75 × 57,9 | 3 | 50 (nad szufladami), 180 (nad drążkiem), 240 (nadstawka) — bez podparcia w środku, na lekkie rzeczy |
| Przegroda środkowa — strefa szuflad | 57,9 × 38,4 | 1 | między wieńcem dolnym a półką 50; do niej mocowane prowadnice |
| Półka sekcji prawej | 57,9 × 50,05 | 7 | 50, 80, 105, 130, 155, 180, 240 |
| Cokół — listwa frontowa | 161 × 8 | 1 | ze szczelinami wentylacyjnymi 7 × 2,5 cm (12 szt.), cofnięta 4 cm za lico korpusu |
| Cokół — listwa tylna | 161 × 8 | 1 | |
| Cokół — poprzeczka | 50,3 × 8 | 5 | pod bokami korpusów dolnych i pod przegrodą środkową |

## Tyły — HDF 3 mm

| Element | Wymiar | Szt. | Uwagi |
|---|---|---|---|
| Tył korpusu wieszakowego — moduł dolny | 196,1 × 106,45 | 1 | doklejony od zewnątrz, zakładka 13,5 mm na boki i wieńce |
| Tył korpusu prawego — moduł dolny | 196,1 × 52,75 | 1 | jw. |
| Tył nadstawki wieszakowej | 106,45 × 66,1 | 1 | jw. |
| Tył nadstawki prawej | 66,1 × 52,75 | 1 | jw. |

## Fronty i blendy — MDF lakierowany mat 18 mm (Flügger Dawn 01 — potrzebny kod NCS / próbka)

Szczeliny wg standardu (`front_zakres()` w `libs/plyta.scad`): 4 mm między frontami i 4 mm od blend (boczne i górna); dół szuflad dolnych równo z korpusem (pod nim cofnięty cokół). Fronty kolumn skrajnych są o 2 mm węższe niż środkowej (pełna szczelina od blendy). Frez: pojedynczy rowek 3–5 mm w formie ramki — drzwi 7 cm od krawędzi, szuflady 4,5 cm.

| Element | Wymiar | Szt. | Uwagi |
|---|---|---|---|
| Front szuflady dolnej — kolumny skrajne / środkowa | 53,05 × 20,8 / 53,25 × 20,8 | 2 + 1 | pas 8–29 cm, dół równo z korpusem |
| Front szuflady górnej — kolumny skrajne / środkowa | 53,05 × 20,6 / 53,25 × 20,6 | 2 + 1 | pas 29–50 cm |
| Drzwi środkowe — kolumny skrajne / środkowa | 154,6 × 53,05 / 154,6 × 53,25 | 2 + 1 | pas 50–205 cm; 3 zawiasy z cichym domykaniem; środkowe z kieszenią na lustro |
| Drzwi górne — kolumny skrajne / środkowa | 66,4 × 53,05 / 66,4 × 53,25 | 2 + 1 | pas 205–272 cm, 4 mm pod blendą górną; otwierane do boku, 2 zawiasy |
| Blenda boczna | 275 × 3 | 2 | od podłogi do sufitu, przy obu ścianach |
| Blenda górna | 161 × 3 | 1 | pod sufitem, między blendami bocznymi |

Zawiasy: lewe drzwi z lewej, środkowe i prawe z prawej (oba pasy). Drzwi lewe i środkowe stykają się bez ścianki za nimi (wspólna część wieszakowa).

## Szuflady (6 szt.) — GTV Modern Box PRO D (167 mm), NL 550

Boki, prowadnice, złączki i relingi są z GTV. Ze stolarki są dno i tył z płyty 16 mm.

| Element | Wymiar | Szt. | Materiał |
|---|---|---|---|
| Dno — kolumny lewa i środkowa (LW 51,0) | 52,6 × 43,45 | 4 | płyta 16 mm, bez okleiny |
| Dno — kolumna prawa (LW 50,1) | 52,6 × 42,55 | 2 | płyta 16 mm, bez okleiny |
| Tył — kolumny lewa i środkowa | 42,25 × 16,7 | 4 | płyta 16 mm, oklejona górna krawędź |
| Tył — kolumna prawa | 41,35 × 16,7 | 2 | płyta 16 mm, oklejona górna krawędź |

Wzory GTV (instrukcja Modern Box PRO, s. 7): dno (LW − 7,5) × (NL − 2,4) cm, tył (LW − 8,7) × H cm, dla D H = 16,7 cm. Wymiary dla hurtowni są w tabeli generowanej niżej.

## Uwagi do okleiny

- Okleina płyty laminowanej jest ustalona w `szafa_wiatrolap.scad`. Lista dla hurtowni jest niżej, a ręczne tabele wyżej mają charakter poglądowy.
- Fronty i blendy z MDF lakierowanego nie mają okleiny. Blendy boczne stoją na płytkach (strefa mokra), więc lakiernia ma polakierować także ich dolną krawędź.

## Pozostałe elementy (nie formatki)

- Lustro 4 mm, 33 × 128 cm, z folią bezpieczną, wpuszczone w kieszeń środkowych drzwi (62–190 cm od podłogi).
- Drążek stalowy owalny 30 × 15, dł. ok. 103,7 cm — 1 szt. (na 165 cm), bez wspornika środkowego.
- GTV Modern Box PRO D, NL 550, 40 kg, cichy domyk — 6 kpl. (komplet A + złączka tylna PB-MBPRO-ZLATYLD + reling kwadratowy PB-MBPRO-RELKW550)
- Zawiasy z cichym domykaniem — 15 szt. (3 drzwi × 3 + 3 drzwi × 2).
- Uchwyty — 12 szt., jeden model, rozstaw 128 mm (model do ustalenia z wykonawcą): 6 w drzwiach (pionowo), 6 w szufladach (poziomo, na środku frontu).

<!-- formatki-mebla:start (sekcja generowana przez skill formatki-mebla — nie edytuj ręcznie) -->

## Lista dla hurtowni (wygenerowana z `szafa_wiatrolap.scad`)

Wymiary w cm (zaokrąglone do 0,05 cm), długość ≥ szerokość; grubość w mm (jak w nazwie materiału). Okleina: liczba oklejonych krawędzi na długości / na szerokości (0–2), zgodnie z parametrem `okleina` w `plyta()` (domyślnie 4 krawędzie, HDF bez okleiny). Ta sama lista jest w `formatki.csv`.

### MDF lakierowany 18 mm

| Lp | Długość [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 1 | 275 | 3 | 2 | 0 | 0 | blenda boczna ×2 |
| 2 | 161 | 3 | 1 | 0 | 0 | blenda górna |
| 3 | 154,6 | 53,25 | 1 | 0 | 0 | drzwi z lustrem |
| 4 | 154,6 | 53,05 | 2 | 0 | 0 | drzwi ×2 |
| 5 | 66,4 | 53,25 | 1 | 0 | 0 | drzwi górne |
| 6 | 66,4 | 53,05 | 2 | 0 | 0 | drzwi górne ×2 |
| 7 | 53,25 | 20,8 | 1 | 0 | 0 | front szuflady |
| 8 | 53,25 | 20,6 | 1 | 0 | 0 | front szuflady |
| 9 | 53,05 | 20,8 | 2 | 0 | 0 | front szuflady ×2 |
| 10 | 53,05 | 20,6 | 2 | 0 | 0 | front szuflady ×2 |

### płyta 18 mm

| Lp | Długość [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 11 | 193,4 | 57,9 | 4 | 1 | 0 | bok ×4 |
| 12 | 161 | 8 | 2 | 1 | 0 | cokół – listwa frontowa, cokół – listwa tylna |
| 13 | 107,35 | 57,9 | 4 | 1 | 2 | wieniec dolny ×2, wieniec górny ×2 |
| 14 | 103,75 | 57,9 | 3 | 1 | 0 | półka ×3 |
| 15 | 63,4 | 57,9 | 4 | 1 | 0 | bok ×4 |
| 16 | 57,9 | 53,65 | 4 | 2 | 1 | wieniec dolny ×2, wieniec górny ×2 |
| 17 | 57,9 | 50,05 | 7 | 0 | 1 | półka ×7 |
| 18 | 57,9 | 38,4 | 1 | 0 | 1 | przegroda szuflad |
| 19 | 50,3 | 8 | 5 | 1 | 0 | cokół – poprzeczka ×5 |

### płyta 16 mm

| Lp | Długość [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 20 | 52,6 | 43,45 | 4 | 0 | 0 | szuflada dolna lewa — dno GTV Modern Box PRO, szuflada górna lewa — dno GTV Modern Box PRO, szuflada dolna środkowa — dno GTV Modern Box PRO, szuflada górna środkowa — dno GTV Modern Box PRO |
| 21 | 52,6 | 42,55 | 2 | 0 | 0 | szuflada dolna prawa — dno GTV Modern Box PRO, szuflada górna prawa — dno GTV Modern Box PRO |
| 22 | 42,25 | 16,7 | 4 | 1 | 0 | szuflada dolna lewa — tył GTV Modern Box PRO, szuflada górna lewa — tył GTV Modern Box PRO, szuflada dolna środkowa — tył GTV Modern Box PRO, szuflada górna środkowa — tył GTV Modern Box PRO |
| 23 | 41,35 | 16,7 | 2 | 1 | 0 | szuflada dolna prawa — tył GTV Modern Box PRO, szuflada górna prawa — tył GTV Modern Box PRO |

### płyta 3 mm

| Lp | Długość [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 24 | 196,1 | 106,45 | 1 | 0 | 0 | tył HDF |
| 25 | 196,1 | 52,75 | 1 | 0 | 0 | tył HDF |
| 26 | 106,45 | 66,1 | 1 | 0 | 0 | tył HDF |
| 27 | 66,1 | 52,75 | 1 | 0 | 0 | tył HDF |

### Podsumowanie

| Materiał | Formatek | Powierzchnia [m²] | Okleina [mb] |
|---|---:|---:|---:|
| MDF lakierowany 18 mm | 15 | 4,39 | 0,0 |
| płyta 18 mm | 34 | 14,19 | 38,7 |
| płyta 16 mm | 12 | 1,78 | 2,5 |
| płyta 3 mm | 4 | 4,17 | 0,0 |

<!-- formatki-mebla:end -->

<!-- koszt-orientacyjny:start -->

## Koszt orientacyjny (2026-12-21)

Szacunek do budżetu, nie oferta. Ilości płyt, cięcia i okleiny wzięto z listy formatek powyżej (`formatki.csv`). Ceny to średnie z typowych cen detalicznych brutto (forplyt.pl i podobne hurtownie płyt, sklepy z okuciami Blum). **Nie sprawdzono ich w sieci w dniu wyceny, więc przed zamówieniem trzeba je potwierdzić w aktualnym cenniku.** Wylicza je `libs/koszty/koszty_mebla.py`. Założenia:

- płyta laminowana 18 mm 55 zł/m², 16 mm 50 zł/m², 12 mm 45 zł/m², HDF 3 mm 18 zł/m², plus 20% na rozkrój i niepełne arkusze;
- cięcie 2,5 zł/mb, a długość cięcia to suma długości i szerokości każdej formatki;
- oklejanie ABS 5 zł/mb (obrzeże z usługą, średnio dla 0,8–2 mm);
- fronty z MDF lakierowanego 450 zł/m² w lakierni (z cięciem i frezem; forplyt ich nie lakieruje);
- okucia Blum w średnich cenach sklepowych, pozostałe okucia orientacyjnie.

| Pozycja | Ilość | Cena jedn. | Koszt [zł] |
|---|---:|---:|---:|
| MDF lakierowany 18 mm – fronty z lakierni (frez, lakier, cięcie) | 4,39 m² | 450 zł/m² | 1978 |
| płyta 18 mm (+20% na rozkrój) | 14,19 m² | 55 zł/m² | 936 |
| płyta 16 mm (+20% na rozkrój) | 1,78 m² | 50 zł/m² | 107 |
| płyta 3 mm (+20% na rozkrój) | 4,17 m² | 18 zł/m² | 90 |
| Cięcie (szacunek: długość + szerokość każdej formatki) | 63,3 mb | 2,5 zł/mb | 158 |
| Oklejanie ABS z obrzeżem | 41,2 mb | 5,0 zł/mb | 206 |
| Blum Clip top Blumotion 110°, nakładany, z prowadnikiem (3 drzwi × 3 + 3 drzwi górne × 2) | 15 szt. | 32 zł | 480 |
| GTV Modern Box PRO D (komplet A NL 550 + złączka tylna D + reling kwadratowy), cichy domyk, 40 kg | 6 szt. | 150 zł | 900 |
| Uchwyty meblowe 128 mm (6 drzwi + 6 szuflad) | 12 szt. | 25 zł | 300 |
| Drążek owalny ok. 104 cm z 2 wspornikami | 1 szt. | 40 zł | 40 |
| Złącza, wkręty, kołki, gwoździki do HDF (komplet) | 1 szt. | 80 zł | 80 |

| Podsumowanie | Koszt [zł] |
|---|---:|
| Płyty i fronty | 3111 |
| Cięcie | 158 |
| Okleina | 206 |
| Okucia | 1800 |
| **Razem (orientacyjnie)** | **5280** |

<!-- koszt-orientacyjny:end -->
