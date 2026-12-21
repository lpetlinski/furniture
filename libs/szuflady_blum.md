# Szuflady: Blum TANDEMBOX (domyślnie) i MERIVOBOX

Standard szuflad w repozytorium: przewodnik wyboru systemu, formatki i użycie `libs/szuflada.scad`. Reguła skrócona jest w `AGENTS.md` ("Standardy szuflad").

> **Status liczb: DO WERYFIKACJI.** Plik powstał 2026-12-21 bez dostępu do sieci, więc dokumentacji Blum (katalog, instrukcje montażu, konfigurator E-SERVICES) nie udało się sprawdzić. Wszystkie wymiary systemów są wpisane z wiedzy ogólnej. Przed pierwszym zamówieniem okuć i formatek sprawdź je w aktualnym katalogu Blum. Poprawiaj je **tylko** w sekcji "Dane systemów" w `libs/szuflada.scad`; w tabelach niżej są tylko powtórzone. Po weryfikacji usuń tę ramkę i znaczniki `[WERYFIKUJ]` w `.scad`.

## Kiedy który system

**Domyślnie: TANDEMBOX antaro.** Stalowe boki dwuścienne i stalowy tył, prowadnice z pełnym wysuwem i BLUMOTION (cichy domyk). Ze stolarki zostaje tylko **dno** (płyta 16 mm), a przy szufladzie z frontem także sam front. Jest tani, sprawdzony, ma najwięcej wysokości i mało formatek.

**MERIVOBOX** to nowsza platforma szuflad Blum: smuklejszy, prosty bok, wyższa nośność (do 70 kg) i jedna prowadnica dla wszystkich wysokości. Też ma stalowe boki i tył, a ze stolarki zostaje tylko dno.

| Sytuacja | System | Wysokość / uwagi |
|---|---|---|
| zwykła szuflada z frontem (komoda, garderoba, kuchnia) | TANDEMBOX | **M** |
| płytka szuflada: sztućce, biżuteria, akcesoria | TANDEMBOX | **N** |
| średnia szuflada: ubrania, zabawki, front ok. 20 cm | TANDEMBOX | **K** albo **C** |
| wysoka szuflada: garnki, pościel, szuflada wewnętrzna z wysokim przodem | TANDEMBOX | **D** (relingi albo BOXSIDE), nośność 65 kg |
| szuflada wewnętrzna za drzwiami | TANDEMBOX, `wewnetrzna=true` | stalowy front wewnętrzny; cofnięcie za drzwi (zawiasy) parametrem `cofniecie` |
| ładunek powyżej 65 kg (do 70 kg): ciężkie garnki, narzędzia, zapasy | **MERIVOBOX** | nośność 70 kg |
| użytkownik chce smukłego, nowoczesnego boku albo pełnej ścianki boku w wysokiej szufladzie zamiast relingów | **MERIVOBOX** | **E** zamiast TANDEMBOX D |
| głębokość szuflady > 65 cm, ładunek > 70 kg, nietypowa skrzynka | żaden z dwóch | zapytaj użytkownika (np. MOVENTO z drewnianą skrzynką, LEGRABOX) |

MERIVOBOX wybieraj **tylko** wtedy, gdy TANDEMBOX czegoś nie da (nośność albo wygląd boku), i powiedz użytkownikowi, dlaczego. W jednym meblu nie mieszaj systemów bez potrzeby: wygląd boków i fronty wewnętrzne mają być spójne.

LEGRABOX, MOVENTO i starsze TANDEM nie są standardem. Proponuj je tylko wtedy, gdy użytkownik o nie zapyta albo żaden z dwóch systemów się nie nadaje.

### Napęd (parametr `ruch`)

- **BLUMOTION**: domyślnie, szuflada z uchwytem.
- **TIP-ON BLUMOTION**: front bez uchwytu, otwieranie naciśnięciem. Front musi mieć szczelinę 4 mm (standard frontów i tak to zapewnia).
- **SERVO-DRIVE**: elektryczne otwieranie bez uchwytu. Wymaga zasilania w szafce. Proponuj tylko na życzenie (kuchnia, kosz na śmieci).

## Dane systemów `[WERYFIKUJ]`

Oznaczenia Blum: **LW**: szerokość korpusu w świetle (między bokami), **NL**: długość nominalna szuflady (prowadnicy).

### TANDEMBOX antaro

| | |
|---|---|
| Wysokości (cm) | N 6,85 · M 8,3 · K 11,5 · C 14,55 (bok M + reling/BOXCAP) · D 20,3 (bok M + 2 relingi albo BOXSIDE) |
| NL (cm) | 27, 30, 35, 40, 45, 50, 55, 60, 65 |
| Nośność | 30 kg (standard), 65 kg |
| Min. głębokość korpusu w świetle | NL + 3 mm |
| Formatki | **dno 16 mm: (LW − 75) × (NL − 24) mm**, bez okleiny (krawędzie schowane w bokach i za frontem) |
| Okucia z Blum | boki z prowadnicami, tył stalowy w szerokości LW, front wewnętrzny stalowy (szuflada wewnętrzna), relingi/BOXCAP/BOXSIDE (C, D), mocowania frontu |

### MERIVOBOX (liczby najmniej pewne, sprawdź w pierwszej kolejności)

| | |
|---|---|
| Wysokości (cm) | M 9,1 · K 12,8 · E 17,8 |
| NL (cm) | 27, 30, 35, 40, 45, 50, 55, 60, 65 |
| Nośność | 40 kg (standard), 70 kg |
| Min. głębokość korpusu w świetle | NL + 3 mm |
| Formatki | **dno 16 mm: (LW − 35) × (NL − 10) mm**, bez okleiny |
| Okucia z Blum | boki z prowadnicami, tył stalowy, front wewnętrzny stalowy (szuflada wewnętrzna), BOXCAP (E), mocowania frontu |

### Planowanie w pionie

- Skrzynka zajmuje od płyty pod nią (z = 0) do `szuflada_wys(system, h)`. Nad nią musi zostać luz: `szuflada_min_miejsce()` (wysokość + 1 cm, `[WERYFIKUJ]`).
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
