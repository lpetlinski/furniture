# Wiatrołap – siedzisko: lista formatek

Źródło: `wiatrolap_siedzisko.scad` (wymiary z `echo` modułu `plyta()`), specyfikacja: [`wiatrolap_siedzisko.md`](./wiatrolap_siedzisko.md). Wymiary w mm, kolejność: długość × szerokość.

Wszystko z płyty laminowanej 18 mm, bez HDF: słupek ma plecy 18 mm, a siedziska są przykręcone kątownikami do płyty na ścianie. Wszystkie formatki mieszczą się w arkuszu 2800 × 2100. Okleina krawędzi jest ustalona w `wiatrolap_siedzisko.scad` (lista dla hurtowni niżej). Dolne krawędzie stojące na płytkach (boki siedzisk, plecy i bok lewy słupka, płyta na ścianie) mają obrzeże ABS 2 mm. **Wycięcie na gniazdko w boku lewym słupka (dół) okleić ręcznie** (krawędzie wewnętrzne wycięcia są widoczne, a lista formatek ich nie obejmuje). Kolor płyty do ustalenia z wykonawcą.

## Słupek w narożniku (24 × 22, korpus do 256 cm)

| Element | Wymiar | Szt. | Uwagi |
|---|---|---|---|
| Plecy | 2560 × 240 | 1 | na całą wysokość korpusu, stoją na płytkach; na nich zawiasy drzwi L |
| Bok lewy – dół | 882 × 202 | 1 | od płytek do półki 90; **wycięcie na gniazdko** od przedniej krawędzi: 75 mm w głąb × 100 mm wys., od 230 do 330 mm nad podłogą |
| Bok lewy – góra | 774 × 202 | 1 | między półką 175 a wieńcem górnym |
| Półka pełna / wieniec górny | 240 × 202 | 3 | pod drzwiami (90), nad drzwiami (175), wieniec górny (256); leżą na bokach lewych |
| Półka w części otwartej | 222 × 202 | 2 | na ok. 50 i 216; między bokiem lewym a prawą krawędzią |
| Maskownica – bok | 220 × 190 | 1 | 256–275, na całą głębokość (pod zabudową nie ma pleców); **docinana do sufitu na miejscu** |
| Maskownica – front | 222 × 190 | 1 | jw.; montaż na stałe |

## Drzwi narożne L (fronty)

| Element | Wymiar | Szt. | Uwagi |
|---|---|---|---|
| Skrzydło boczne | 846 × 200 | 1 | wpuszczone przed plecy, w licu ich krawędzi; 3 zawiasy puszkowe wpuszczane 110° z cichym domykiem |
| Skrzydło frontowe | 846 × 217 | 1 | sklejone ze skrzydłem bocznym pod kątem 90° (wpust i klej albo profil narożny); 5 mm luzu do ściany lewej |

## Siedziska (2 szt. po 800, głęb. 350, bez wieńca dolnego)

| Element | Wymiar | Szt. | Uwagi |
|---|---|---|---|
| Bok siedziska dla dorosłych | 402 × 350 | 2 | stoi na płytkach, siedzisko leży na bokach (wierzch 420) |
| Bok siedziska dla dzieci | 350 × 282 | 2 | jw. (wierzch 300) |
| Siedzisko | 800 × 350 | 2 | dorośli + dzieci |
| Półka na buty | 764 × 350 | 2 | po jednej na siedzisko, dzieli wysokość na 2 równe poziomy (dorośli 192 mm, dzieci 132 mm w świetle) |

## Płyta na ścianie i półka

| Element | Wymiar | Szt. | Uwagi |
|---|---|---|---|
| Płyta na ścianie | 1900 × 1600 | 1 | od podłogi do 190, dosunięta do pleców słupka; mocowanie do ściany tylko w miejscach bez rur i kabli |
| Półka na szaliki i czapki | 1600 × 182 | 1 | wierzch na 190, bez rantu, na wspornikach do płyty (od ściany 200) |

## Okucia i dodatki (orientacyjnie)

- Zawiasy puszkowe do drzwi wpuszczanych, 110°, z cichym domykiem: 3 szt.
- Uchwyt albo system „push” do drzwi L: 1 szt. (do ustalenia).
- Haczyki: 7 szt. na 170 (od 50 cm od narożnika, co 20 cm) + 4 szt. na 115 (nad siedziskiem dla dzieci).
- Wsporniki półki na szaliki: 3–4 szt.
- Kątowniki do przykręcenia siedzisk do płyty na ścianie: 4–6 szt.
- Zabezpieczenie słupka przed przewróceniem (1–2 wkręty u góry pleców w miejscu sprawdzonym wykrywaczem albo skręcenie z siedziskiem).
- Stopki pod boki siedzisk i słupka.
- Poduszki: 2 szt., ok. 780 × 330, grubość 50 (dorośli) i 30 (dzieci).

<!-- formatki-mebla:start (sekcja generowana przez skill formatki-mebla — nie edytuj ręcznie) -->

## Lista dla hurtowni (wygenerowana z `wiatrolap_siedzisko.scad`)

Wymiary w mm (zaokrąglone do 0,5 mm), długość ≥ szerokość. Okleina: liczba oklejonych krawędzi na długości / na szerokości (0–2), zgodnie z parametrem `okleina` w `plyta()` (domyślnie 4 krawędzie, HDF bez okleiny). Ta sama lista jest w `formatki.csv`.

### płyta 18 mm

| Lp | Długość | Szerokość | Szt. | Okleina dł. | Okleina szer. | Elementy |
|---:|---:|---:|---:|:---:|:---:|---|
| 1 | 2560 | 240 | 1 | 1 | 1 | plecy słupka |
| 2 | 1900 | 1600 | 1 | 1 | 2 | płyta na ścianie |
| 3 | 1600 | 182 | 1 | 1 | 2 | półka na szaliki |
| 4 | 882 | 202 | 1 | 1 | 1 | bok lewy słupka – dół |
| 5 | 846 | 217 | 1 | 1 | 2 | drzwi L – skrzydło frontowe |
| 6 | 846 | 200 | 1 | 2 | 2 | drzwi L – skrzydło boczne |
| 7 | 800 | 350 | 1 | 1 | 2 | siedzisko |
| 8 | 800 | 350 | 1 | 1 | 1 | siedzisko |
| 9 | 774 | 202 | 1 | 1 | 0 | bok lewy słupka – góra |
| 10 | 764 | 350 | 2 | 1 | 0 | półka na buty ×2 |
| 11 | 402 | 350 | 2 | 1 | 1 | bok siedziska ×2 |
| 12 | 350 | 282 | 2 | 1 | 1 | bok siedziska ×2 |
| 13 | 240 | 202 | 3 | 1 | 1 | półka słupka pełna ×2, wieniec górny słupka |
| 14 | 222 | 202 | 2 | 1 | 1 | półka słupka otwarta ×2 |
| 15 | 222 | 190 | 1 | 0 | 0 | maskownica – front |
| 16 | 220 | 190 | 1 | 0 | 1 | maskownica – bok |

### Podsumowanie

| Materiał | Formatek | Powierzchnia [m²] | Okleina [mb] |
|---|---:|---:|---:|
| płyta 18 mm | 22 | 6,53 | 24,4 |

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
| płyta 18 mm (+20% na rozkrój) | 6,53 m² | 55 zł/m² | 431 |
| Cięcie (szacunek: długość + szerokość każdej formatki) | 22,5 mb | 2,5 zł/mb | 56 |
| Oklejanie ABS z obrzeżem | 24,4 mb | 5,0 zł/mb | 122 |
| Blum Clip top Blumotion 110°, wpuszczany, z prowadnikiem (drzwi L) | 3 szt. | 35 zł | 105 |
| Uchwyt meblowy do drzwi L | 1 szt. | 25 zł | 25 |
| Profil narożny aluminiowy do sklejenia skrzydeł drzwi L | 1 szt. | 40 zł | 40 |
| Haczyki (7 na 170 + 4 na 115) | 11 szt. | 10 zł | 110 |
| Wsporniki półki na szaliki | 4 szt. | 15 zł | 60 |
| Kątowniki do siedzisk | 6 szt. | 3 zł | 18 |
| Stopki pod boki siedzisk i słupka | 8 szt. | 2 zł | 16 |
| Złącza, wkręty, kołki (komplet) | 1 szt. | 40 zł | 40 |

| Podsumowanie | Koszt [zł] |
|---|---:|
| Płyty i fronty | 431 |
| Cięcie | 56 |
| Okleina | 122 |
| Okucia | 414 |
| **Razem (orientacyjnie)** | **1020** |

<!-- koszt-orientacyjny:end -->
