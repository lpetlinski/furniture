# wneka_pod_schodami — lista formatek

<!-- formatki-mebla:start (sekcja generowana przez skill formatki-mebla — nie edytuj ręcznie) -->

## Lista dla hurtowni (wygenerowana z `wneka_pod_schodami.scad`)

Wymiary w mm (zaokrąglone do 0,5 mm), długość ≥ szerokość. Okleina: liczba oklejonych krawędzi na długości / na szerokości (0–2), zgodnie z parametrem `okleina` w `plyta()` (domyślnie 4 krawędzie, HDF bez okleiny). Ta sama lista jest w `formatki.csv`.

### MDF lakierowany 18 mm

| Lp | Długość | Szerokość | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 1 | 1796 | 446 | 1 | 0 | 0 | front regału |
| 2 | 1321 | 530 | 2 | 0 | 0 | drzwi szafy ×2 |
| 3 | 1114 | 370 | 1 | 0 | 0 | front skrzyni |
| 4 | 656 | 370 | 1 | 0 | 0 | front skrzyni |

### płyta 18 mm

| Lp | Długość | Szerokość | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 5 | 1782 | 447 | 2 | 1 | 0 | bok regału ×2 |
| 6 | 1289 | 1029 | 2 | 1 | 0 | bok szafy ×2 |
| 7 | 1120 | 1029 | 1 | 0 | 0 | wieniec dolny skrzyni |
| 8 | 1120 | 80 | 1 | 0 | 0 | cokół |
| 9 | 1084 | 334 | 1 | 1 | 0 | ścianka przednia skrzyni |
| 10 | 1070 | 1029 | 1 | 1 | 1 | wieniec górny szafy |
| 11 | 1070 | 1029 | 1 | 1 | 0 | wieniec dolny szafy |
| 12 | 1070 | 80 | 1 | 0 | 0 | cokół |
| 13 | 1032 | 447 | 1 | 1 | 0 | wieniec górny regału |
| 14 | 1029 | 660 | 1 | 0 | 0 | wieniec dolny skrzyni |
| 15 | 1029 | 447 | 1 | 1 | 0 | płyta stała pod regałem |
| 16 | 1029 | 334 | 3 | 1 | 0 | bok skrzyni ×3 |
| 17 | 1029 | 334 | 1 | 0 | 0 | bok skrzyni |
| 18 | 996 | 447 | 3 | 1 | 0 | półka regału ×3 |
| 19 | 921 | 664 | 1 | 2 | 2 | wieko |
| 20 | 921 | 654 | 1 | 2 | 2 | wieko |
| 21 | 670 | 100 | 1 | 1 | 0 | listwa zawiasowa |
| 22 | 660 | 100 | 1 | 1 | 0 | listwa zawiasowa |
| 23 | 660 | 80 | 1 | 0 | 0 | cokół |
| 24 | 624 | 334 | 1 | 1 | 0 | ścianka przednia skrzyni |

### płyta 3 mm

| Lp | Długość | Szerokość | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 25 | 1809 | 1023 | 1 | 0 | 0 | tył regału HDF |
| 26 | 1316 | 1061 | 1 | 0 | 0 | tył HDF |
| 27 | 1111 | 361 | 1 | 0 | 0 | tył HDF |
| 28 | 651 | 361 | 1 | 0 | 0 | tył HDF |

### Podsumowanie

| Materiał | Formatek | Powierzchnia [m²] | Okleina [mb] |
|---|---:|---:|---:|
| MDF lakierowany 18 mm | 5 | 2,86 | 0,0 |
| płyta 18 mm | 26 | 14,06 | 26,8 |
| płyta 3 mm | 4 | 3,88 | 0,0 |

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
| MDF lakierowany 18 mm – fronty z lakierni (frez, lakier, cięcie) | 2,86 m² | 450 zł/m² | 1285 |
| płyta 18 mm (+20% na rozkrój) | 14,06 m² | 55 zł/m² | 928 |
| płyta 3 mm (+20% na rozkrój) | 3,88 m² | 18 zł/m² | 84 |
| Cięcie (szacunek: długość + szerokość każdej formatki) | 47,7 mb | 2,5 zł/mb | 119 |
| Oklejanie ABS z obrzeżem | 26,8 mb | 5,0 zł/mb | 134 |
| Blum Clip top Blumotion 110°, nakładany, z prowadnikiem (drzwi szafy 2 × 3) | 6 szt. | 32 zł | 192 |
| Blum Clip top 110° do wiek na listwie zawiasowej (2 wieka × 2) + ogranicznik kąta | 4 szt. | 37 zł | 148 |
| Podnośnik / amortyzator gazowy do wieka (Blum nie ma okucia do skrzyń) | 4 szt. | 40 zł | 160 |
| Uchwyty meblowe 128 mm (drzwi szafy) | 2 szt. | 25 zł | 50 |
| Złącza, wkręty, kołki, gwoździki do HDF (komplet) | 1 szt. | 70 zł | 70 |

| Podsumowanie | Koszt [zł] |
|---|---:|
| Płyty i fronty | 2297 |
| Cięcie | 119 |
| Okleina | 134 |
| Okucia | 620 |
| **Razem (orientacyjnie)** | **3170** |

<!-- koszt-orientacyjny:end -->
