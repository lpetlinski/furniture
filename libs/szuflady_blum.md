# Szuflady: Blum TANDEMBOX (domyślnie) i MERIVOBOX

Standard szuflad w repozytorium: przewodnik wyboru systemu, formatki i użycie `libs/szuflada.scad`. Reguła skrócona jest w `AGENTS.md` ("Standardy szuflad").

> **Źródło liczb:** Blum, *Catalogue and technical manual 2024-2025* (EN), [publications.blum.com/2024/catalogue/en/](https://publications.blum.com/2024/catalogue/en/297/): TANDEMBOX antaro s. 297–335, MERIVOBOX s. 251–289 (numer strony = numer w URL). Sprawdzone 2026-12-22. Wymiary cięcia odczytano z opisów rysunków katalogu, więc przed pierwszym zamówieniem porównaj je z rysunkiem albo z konfiguratorem Blum E-SERVICES. Niesprawdzone zostały tylko luz nad skrzynką (1 cm, w katalogu nie znaleziony) i schematyczna geometria rysunku (`[WERYFIKUJ]` w `.scad`). Liczby poprawia się **tylko** w sekcji "Dane systemów" w `libs/szuflada.scad`; tabele niżej je powtarzają.

## Kiedy który system

**Domyślnie: TANDEMBOX antaro.** Stalowe boki dwuścienne i stalowy tył, prowadnice z pełnym wysuwem i BLUMOTION (cichy domyk). Ze stolarki zostaje tylko **dno** (płyta 16 mm), a przy szufladzie z frontem także sam front. Jest tani, sprawdzony, ma najwięcej wysokości i mało formatek.

**MERIVOBOX** to nowsza platforma szuflad Blum: prosty bok, nośność do 70 kg i wysokości N/M/K/E. Wysoka szuflada E może mieć reling, BOXCAP albo szklany bok BOXCOVER. Też ma stalowe boki i tył, a ze stolarki zostaje tylko dno. Jest krótsza niż TANDEMBOX (NL do 60 cm) i jej skrzynki są wyższe przy tej samej literze (M 10,8 cm wobec 8,36 cm).

| Sytuacja | System | Wysokość / uwagi |
|---|---|---|
| zwykła szuflada z frontem (komoda, garderoba, kuchnia) | TANDEMBOX | **M** |
| płytka szuflada: sztućce, biżuteria, akcesoria | TANDEMBOX | **N** |
| średnia szuflada: ubrania, zabawki, front ok. 20 cm | TANDEMBOX | **K** albo **C** |
| wysoka szuflada: garnki, pościel, szuflada wewnętrzna z wysokim przodem | TANDEMBOX | **D** (bok M + relingi), nośność 65 kg |
| szuflada wewnętrzna za drzwiami | TANDEMBOX, `wewnetrzna=true` | stalowy front wewnętrzny; cofnięcie za drzwi (zawiasy) parametrem `cofniecie` |
| ładunek powyżej 65 kg (do 70 kg): ciężkie garnki, narzędzia, zapasy | **MERIVOBOX** | nośność 70 kg (od NL 45, nie dla N) |
| wysoka szuflada z zamkniętym bokiem (BOXCAP) albo szklanym (BOXCOVER), lub życzenie prostego boku MERIVOBOX | **MERIVOBOX** | **E** zamiast TANDEMBOX D; NL do 60 |
| głębokość szuflady > 65 cm, ładunek > 70 kg, nietypowa skrzynka | żaden z dwóch | zapytaj użytkownika (np. MOVENTO z drewnianą skrzynką, LEGRABOX) |

MERIVOBOX wybieraj **tylko** wtedy, gdy TANDEMBOX czegoś nie da (nośność albo wygląd boku), i powiedz użytkownikowi, dlaczego. W jednym meblu nie mieszaj systemów bez potrzeby: wygląd boków i fronty wewnętrzne mają być spójne.

LEGRABOX, MOVENTO i starsze TANDEM nie są standardem. Proponuj je tylko wtedy, gdy użytkownik o nie zapyta albo żaden z dwóch systemów się nie nadaje.

### Napęd (parametr `ruch`)

- **BLUMOTION**: domyślnie, szuflada z uchwytem.
- **TIP-ON BLUMOTION**: front bez uchwytu, otwieranie naciśnięciem. Front musi mieć szczelinę 4 mm (standard frontów i tak to zapewnia).
- **SERVO-DRIVE**: elektryczne otwieranie bez uchwytu. Wymaga zasilania w szafce. Proponuj tylko na życzenie (kuchnia, kosz na śmieci).

## Dane systemów

Oznaczenia Blum: **LW**: szerokość korpusu w świetle (między bokami), **NL**: długość nominalna szuflady (prowadnicy).

### TANDEMBOX antaro (katalog s. 297–335)

| | |
|---|---|
| Wysokość skrzynki | N 68,5 · M 83,6 · K 115,6 mm (= wysokość boku) · C 167 · D 199 mm (bok M 83,6 + relingi podłużne) |
| NL (mm) | 270, 300, 350 … 600, 650 (270 tylko 30 kg, 650 tylko 65 kg) |
| Nośność | 30 kg, 65 kg |
| Min. głębokość korpusu w świetle | NL + 3 mm |
| Formatki | **dno 16 mm: (LW − 75) × (NL − 22) mm** przy tyle stalowym (NL − 24 przy tyle z płyty), bez okleiny (krawędzie schowane w bokach i za frontem) |
| Tył z płyty (opcja, biblioteka jej nie używa) | 16 mm, szerokość LW − 87, wysokość M 84 · K 116 · C 167 · D 199 mm |
| Okucia z Blum | boki z prowadnicami (profil 578 = 30 kg, 576 = 65 kg), tył stalowy, front wewnętrzny (profil cięty na LW − 132), relingi (C, D), mocowania frontu; przy KB 900–1200 mm stabilizacja boczna |

### MERIVOBOX (katalog s. 251–289)

| | |
|---|---|
| Wysokość skrzynki | N 85,5 · M 108 · K 146 · E 209 mm (szuflada wewnętrzna 2 mm niższa); bok N 68,5 · M 91 · K 129 · E 91 + reling / BOXCAP / BOXCOVER |
| NL (mm) | N 400–550 · M i E 270–600 · K 300–600 |
| Nośność | 40 kg, 70 kg (od NL 450; N tylko 40 kg) |
| Min. głębokość korpusu w świetle | NL + 3 mm |
| Formatki | **dno 16 mm: (LW − 51) × (NL − 22) mm** przy tyle stalowym (NL − 26 przy tyle z płyty), bez okleiny |
| Tył z płyty (opcja, biblioteka jej nie używa) | 16 mm, wysokość N 60,5 · M 83 · K 121 · E 184 mm |
| Okucia z Blum | boki z prowadnicami (profil 450 = 40 kg, 453 = 70 kg), tył stalowy (N: bez SERVO-DRIVE), front wewnętrzny (profil cięty na LW − 126), reling / BOXCAP / BOXCOVER (E), mocowania frontu; przy KB 900–1400 mm stabilizacja boczna |

### Planowanie w pionie

- Skrzynka zajmuje od płyty pod nią (z = 0) do `szuflada_wys(system, h)`. Nad nią musi zostać luz: `szuflada_min_miejsce()` (wysokość + 1 cm; tego luzu nie ma w katalogu, przyjęty z zapasem).
- Gdy szuflady leżą jedna nad drugą w jednym korpusie (bez półek), miejscem dla szuflady jest odstęp między kolejnymi prowadnicami, czyli zwykle podziałka frontów. `szuflada_max_wys(system, miejsce)` (dla TANDEMBOX skrót `tb_max_wys(miejsce)`) zwraca najwyższą wysokość, która się zmieści.
- Front zewnętrzny jest zwykłym frontem mebla ("Standardy frontów" w `AGENTS.md`: szczeliny 4 mm, `front_zakres()`), przykręcanym do skrzynki przed licem korpusu. Front zwykle zaczyna się niżej niż skrzynka (zakrywa wieniec/półkę i prowadnicę) i sięga wyżej niż jej bok.

## Użycie w `.scad`

```openscad
use <../libs/plyta.scad>
use <../libs/szuflada.scad>

LW = 56.4;                                // światło korpusu między bokami
GL = 55.2;                                // głębokość korpusu w świetle (od lica do tyłu, bez HDF)
NL = szuflada_nl("tandembox", GL);        // największa NL, która się mieści -> 50

module szuflady() {
    for (i = [0 : 2])
        translate([X_SWIATLO, Y_LICO, Z_WIENIEC + i * 20])     // lewy bok światła, lico korpusu, góra płyty pod szufladą
            szuflada("tandembox", lw = LW, nl = NL, h = tb_max_wys(20), gl = GL, nazwa = str("szuflada ", i + 1));
}
if (POKAZ_FRONTY) szuflady();             // szuflady to elementy ruchome: rysujemy je razem z frontami
```

- Układ lokalny: x = 0..LW (światło), y = 0 to lico korpusu (skrzynka idzie w −Y, wysuw w +Y), z = 0 to góra płyty pod szufladą. Dla modułu otwieranego w inną stronę obróć wywołanie (`rotate`).
- Nie owijaj `szuflada()` w `color()`, bo okucia stracą kolor stali. Kolor płyt ustawia się parametrem `kolor`.
- Dno idzie przez `plyta()`, więc skill `formatki-mebla` sam je zbierze. Okucia trafiają do logu jako `ECHO: "OKUCIE", system, opis, ilość`. Na ich podstawie składa się zamówienie u dystrybutora Blum.
- `gl` (opcjonalne) włącza `assert`, który pilnuje minimalnej głębokości korpusu (z uwzględnieniem `cofniecie`).
