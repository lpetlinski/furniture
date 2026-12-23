# wneka_pod_schodami — lista formatek

<!-- formatki-mebla:start (sekcja generowana przez skill formatki-mebla — nie edytuj ręcznie) -->

## Lista dla hurtowni (wygenerowana z `wneka_pod_schodami.scad`)

Wymiary w cm (zaokrąglone do 0,05 cm), długość ≥ szerokość; grubość w mm (jak w nazwie materiału). Okleina: liczba oklejonych krawędzi na długości / na szerokości (0–2), zgodnie z parametrem `okleina` w `plyta()` (domyślnie 4 krawędzie, HDF bez okleiny). Ta sama lista jest w `formatki.csv`.

### MDF lakierowany 18 mm

| Lp | Długość [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 1 | 179,4 | 44,6 | 1 | 0 | 0 | front regału |
| 2 | 132,1 | 53 | 2 | 0 | 0 | drzwi szafy ×2 |
| 3 | 111,4 | 37 | 1 | 0 | 0 | front skrzyni |
| 4 | 65,6 | 37 | 1 | 0 | 0 | front skrzyni |
| 5 | 44,6 | 29,05 | 1 | 0 | 0 | front nad regałem (gładki, trapez: 29.1 przy ścianie, 0.4 przy otwartym boku) |

### płyta 18 mm

| Lp | Długość [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 6 | 178,2 | 44,7 | 2 | 1 | 0 | bok regału ×2 |
| 7 | 128,9 | 102,9 | 2 | 1 | 0 | bok szafy ×2 |
| 8 | 112 | 102,9 | 1 | 0 | 0 | wieniec dolny skrzyni |
| 9 | 112 | 8 | 1 | 0 | 0 | cokół |
| 10 | 108,4 | 33,4 | 1 | 1 | 0 | ścianka przednia skrzyni |
| 11 | 107 | 102,9 | 2 | 1 | 2 | wieniec dolny szafy, wieniec górny szafy |
| 12 | 107 | 8 | 1 | 0 | 0 | cokół |
| 13 | 103,2 | 44,7 | 1 | 1 | 2 | wieniec górny regału |
| 14 | 102,9 | 66 | 1 | 0 | 0 | wieniec dolny skrzyni |
| 15 | 102,9 | 44,7 | 1 | 1 | 1 | płyta stała pod regałem |
| 16 | 102,9 | 33,4 | 3 | 1 | 0 | bok skrzyni ×3 |
| 17 | 102,9 | 33,4 | 1 | 0 | 0 | bok skrzyni |
| 18 | 101,1 | 10 | 1 | 1 | 0 | listwa oporowa wieka |
| 19 | 99,6 | 44,7 | 3 | 1 | 0 | półka regału ×3 |
| 20 | 92,1 | 66,4 | 1 | 2 | 2 | wieko |
| 21 | 92,1 | 65,4 | 1 | 2 | 2 | wieko |
| 22 | 67 | 10 | 1 | 1 | 2 | listwa zawiasowa |
| 23 | 66 | 10 | 1 | 1 | 2 | listwa zawiasowa |
| 24 | 66 | 8 | 1 | 0 | 0 | cokół |
| 25 | 62,4 | 33,4 | 1 | 1 | 0 | ścianka przednia skrzyni |

### płyta 3 mm

| Lp | Długość [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 26 | 180,9 | 102,3 | 1 | 0 | 0 | tył regału HDF |
| 27 | 131,6 | 106,1 | 1 | 0 | 0 | tył HDF |
| 28 | 111,1 | 36,1 | 1 | 0 | 0 | tył HDF |
| 29 | 65,1 | 36,1 | 1 | 0 | 0 | tył HDF |

### Podsumowanie

| Materiał | Formatek | Powierzchnia [m²] | Okleina [mb] |
|---|---:|---:|---:|
| MDF lakierowany 18 mm | 6 | 2,98 | 0,0 |
| płyta 18 mm | 27 | 14,16 | 32,6 |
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
| Oklejanie ABS z obrzeżem | 31,6 mb | 5,0 zł/mb | 158 |
| Blum Clip top Blumotion 110°, nakładany, z prowadnikiem (drzwi szafy 2 × 3) | 6 szt. | 32 zł | 192 |
| Blum Clip top 110° do wiek na listwie zawiasowej (2 wieka × 2) + ogranicznik kąta | 4 szt. | 37 zł | 148 |
| Podnośnik / amortyzator gazowy do wieka (Blum nie ma okucia do skrzyń) | 4 szt. | 40 zł | 160 |
| Uchwyty meblowe 128 mm (drzwi szafy) | 2 szt. | 25 zł | 50 |
| Złącza, wkręty, kołki, gwoździki do HDF (komplet) | 1 szt. | 70 zł | 70 |

| Podsumowanie | Koszt [zł] |
|---|---:|
| Płyty i fronty | 2297 |
| Cięcie | 119 |
| Okleina | 158 |
| Okucia | 620 |
| **Razem (orientacyjnie)** | **3190** |

<!-- koszt-orientacyjny:end -->
