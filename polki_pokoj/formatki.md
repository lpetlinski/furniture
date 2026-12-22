# polki_pokoj — lista formatek

<!-- formatki-mebla:start (sekcja generowana przez skill formatki-mebla — nie edytuj ręcznie) -->

## Lista dla hurtowni (wygenerowana z `polki_pokoj.scad`)

Wymiary w cm (zaokrąglone do 0,05 cm), długość ≥ szerokość; grubość w mm (jak w nazwie materiału). Okleina: liczba oklejonych krawędzi na długości / na szerokości (0–2), zgodnie z parametrem `okleina` w `plyta()` (domyślnie 4 krawędzie, HDF bez okleiny). Ta sama lista jest w `formatki.csv`.

### płyta 18 mm

| Lp | Długość [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 1 | 264 | 3 | 1 | 1 | 2 | blenda |
| 2 | 231,5 | 10 | 1 | 0 | 0 | listwa nośna |
| 3 | 148,2 | 40 | 2 | 1 | 0 | bok ×2 |
| 4 | 114 | 32,3 | 6 | 1 | 1 | bok szafki wiszącej ×6 |
| 5 | 113,8 | 51,4 | 1 | 2 | 2 | drzwiczki |
| 6 | 112,2 | 40 | 2 | 1 | 0 | bok ×2 |
| 7 | 78,5 | 39,5 | 1 | 1 | 2 | wieniec górny |
| 8 | 78,5 | 37,7 | 1 | 1 | 2 | wieniec dolny |
| 9 | 78,3 | 21,15 | 3 | 2 | 2 | front szuflady ×3 |
| 10 | 76,1 | 51,4 | 1 | 2 | 2 | drzwiczki |
| 11 | 74,9 | 32,3 | 1 | 1 | 2 | wieniec dolny szafki wiszącej |
| 12 | 74,9 | 30 | 1 | 1 | 2 | wieniec górny szafki wiszącej |
| 13 | 74,9 | 30 | 3 | 1 | 0 | półka ×3 |
| 14 | 74,9 | 10 | 1 | 1 | 0 | listwa montażowa |
| 15 | 73,3 | 51,4 | 1 | 2 | 2 | drzwiczki |
| 16 | 72,9 | 32,3 | 2 | 1 | 2 | wieniec dolny szafki wiszącej ×2 |
| 17 | 72,9 | 30 | 2 | 1 | 2 | wieniec górny szafki wiszącej ×2 |
| 18 | 72,9 | 30 | 4 | 1 | 0 | półka ×4 |
| 19 | 72,9 | 10 | 2 | 1 | 0 | listwa montażowa ×2 |
| 20 | 62,9 | 40 | 2 | 1 | 0 | bok ×2 |
| 21 | 52 | 37,7 | 2 | 1 | 2 | wieniec dolny, wieniec górny |
| 22 | 48,4 | 37,7 | 2 | 1 | 2 | wieniec górny, wieniec dolny |
| 23 | 48,4 | 37,7 | 5 | 1 | 0 | półka ×5 |

### płyta 16 mm

| Lp | Długość [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 24 | 69,1 | 15 | 6 | 1 | 0 | tył skrzynki ×3, przód skrzynki ×3 |
| 25 | 35 | 15 | 6 | 1 | 0 | bok skrzynki ×6 |

### płyta 12 mm

| Lp | Długość [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 26 | 74,9 | 2 | 1 | 0 | 0 | listwa maskująca |

### płyta 3 mm

| Lp | Długość [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 27 | 150 | 50 | 1 | 0 | 0 | tył HDF |
| 28 | 114 | 50 | 1 | 0 | 0 | tył HDF |
| 29 | 112,2 | 76,5 | 1 | 0 | 0 | tył HDF |
| 30 | 112,2 | 74,5 | 2 | 0 | 0 | tył HDF ×2 |
| 31 | 76,5 | 66,5 | 1 | 0 | 0 | tył HDF |
| 32 | 72,3 | 35 | 3 | 0 | 0 | dno skrzynki HDF ×3 |

### Podsumowanie

| Materiał | Formatek | Powierzchnia [m²] | Okleina [mb] |
|---|---:|---:|---:|
| płyta 18 mm | 47 | 12,38 | 58,3 |
| płyta 16 mm | 12 | 0,94 | 6,2 |
| płyta 12 mm | 1 | 0,01 | 0,0 |
| płyta 3 mm | 9 | 5,12 | 0,0 |

<!-- formatki-mebla:end -->

<!-- koszt-orientacyjny:start -->

## Koszt orientacyjny (2026-12-21)

Szacunek do budżetu, nie oferta. Ilości płyt, cięcia i okleiny wzięto z listy formatek powyżej (`formatki.csv`). Ceny to średnie z typowych cen detalicznych brutto (forplyt.pl i podobne hurtownie płyt, sklepy z okuciami Blum). **Nie sprawdzono ich w sieci w dniu wyceny, więc przed zamówieniem trzeba je potwierdzić w aktualnym cenniku.** Wylicza je `libs/koszty/koszty_mebla.py`. Założenia:

- płyta laminowana 18 mm 55 zł/m², 16 mm 50 zł/m², 12 mm 45 zł/m², HDF 3 mm 18 zł/m², plus 20% na rozkrój i niepełne arkusze;
- cięcie 2,5 zł/mb, a długość cięcia to suma długości i szerokości każdej formatki;
- oklejanie ABS 5 zł/mb (obrzeże z usługą, średnio dla 0,8–2 mm);
- fronty z MDF lakierowanego 450 zł/m² w lakierni (z cięciem i frezem; forplyt ich nie lakieruje);
- okucia Blum w średnich cenach sklepowych, pozostałe okucia orientacyjnie.

Blum Tandem to prowadnice podszufladowe. Skrzynki szuflad w modelu są liczone pod prowadnice boczne (1,3 cm luzu na stronę), więc przed zamówieniem trzeba je przeliczyć według katalogu Blum (szerokość, wysokość i wpuszczone dno).

| Pozycja | Ilość | Cena jedn. | Koszt [zł] |
|---|---:|---:|---:|
| płyta 18 mm (+20% na rozkrój) | 12,38 m² | 55 zł/m² | 817 |
| płyta 16 mm (+20% na rozkrój) | 0,94 m² | 50 zł/m² | 56 |
| płyta 12 mm (+20% na rozkrój) | 0,01 m² | 45 zł/m² | 1 |
| płyta 3 mm (+20% na rozkrój) | 5,12 m² | 18 zł/m² | 111 |
| Cięcie (szacunek: długość + szerokość każdej formatki) | 78,8 mb | 2,5 zł/mb | 197 |
| Oklejanie ABS z obrzeżem | 64,6 mb | 5,0 zł/mb | 323 |
| Blum Clip top Blumotion 110°, nakładany, z prowadnikiem (drzwiczki 2+2+3) | 7 szt. | 32 zł | 224 |
| Blum Tandem plus Blumotion, pełny wysuw 350 mm, komplet ze sprzęgłami | 3 szt. | 180 zł | 540 |
| Uchwyty meblowe 128 mm (3 drzwiczki + 3 szuflady) | 6 szt. | 25 zł | 150 |
| Nóżki regulowane 10 cm (moduły 1 i 3) | 8 szt. | 4 zł | 32 |
| Kotwy chemiczne M8 z tulejami siatkowymi + wkręty do listwy nośnej | 1 szt. | 100 zł | 100 |
| Złącza, wkręty, kołki, gwoździki do HDF (komplet) | 1 szt. | 60 zł | 60 |

| Podsumowanie | Koszt [zł] |
|---|---:|
| Płyty i fronty | 984 |
| Cięcie | 197 |
| Okleina | 323 |
| Okucia | 1106 |
| **Razem (orientacyjnie)** | **2610** |

<!-- koszt-orientacyjny:end -->
