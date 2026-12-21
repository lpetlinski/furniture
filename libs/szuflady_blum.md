# Szuflady: Blum TANDEMBOX (domyślnie) i MOVENTO

Standard szuflad w repozytorium: przewodnik wyboru systemu, formatki i użycie `libs/szuflada.scad`. Reguła skrócona jest w `AGENTS.md` ("Standardy szuflad").

> **Status liczb: DO WERYFIKACJI.** Plik powstał 2026-12-21 bez dostępu do sieci, więc dokumentacji Blum (katalog, instrukcje montażu, konfigurator E-SERVICES) nie udało się sprawdzić. Wszystkie wymiary systemów są wpisane z wiedzy ogólnej. Przed pierwszym zamówieniem okuć i formatek sprawdź je w aktualnym katalogu Blum. Poprawiaj je **tylko** w sekcji "Dane systemów" w `libs/szuflada.scad`; w tabelach niżej są tylko powtórzone. Po weryfikacji usuń tę ramkę i znaczniki `[WERYFIKUJ]` w `.scad`.

## Kiedy który system

**Domyślnie: TANDEMBOX antaro.** Stalowe boki dwuścienne i stalowy tył, prowadnice z pełnym wysuwem i BLUMOTION (cichy domyk). Ze stolarki zostaje tylko **dno** (płyta 16 mm), a przy szufladzie z frontem także sam front. Jest tani, szybki w montażu i ma mało formatek.

| Sytuacja | System | Wysokość / uwagi |
|---|---|---|
| zwykła szuflada z frontem (komoda, garderoba, kuchnia) | TANDEMBOX | **M** |
| płytka szuflada: sztućce, biżuteria, akcesoria | TANDEMBOX | **N** |
| średnia szuflada: ubrania, zabawki, front ok. 20 cm | TANDEMBOX | **K** albo **C** |
| wysoka szuflada: garnki, pościel, szuflada wewnętrzna z wysokim przodem | TANDEMBOX | **D** (relingi albo BOXSIDE), nośność 65 kg |
| szuflada wewnętrzna za drzwiami | TANDEMBOX, `wewnetrzna=true` | stalowy front wewnętrzny; cofnięcie za drzwi (zawiasy) parametrem `cofniecie` |
| ciężki ładunek > 65 kg (do 77 kg) | **MOVENTO** | 60/77 kg |
| głębokość szuflady > 65 cm (NL do 77 cm) | **MOVENTO** | np. szuflady pod schodami, głębokie zabudowy |
| wysokość boku inna niż N/M/K/C/D, bok wyższy niż D bez relingów (pełna drewniana ścianka) | **MOVENTO** | bok w dowolnej wysokości (min. ok. 7 cm) |
| skrzynka z litego drewna / płyty "na pokaz", nietypowy kształt skrzynki (wycięcia na syfon, skosy) | **MOVENTO** | skrzynka cała z płyty, można ją dowolnie wycinać |
| bardzo płytka głębokość < 30 cm | TANDEMBOX NL 27 albo MOVENTO NL 25 | sprawdź `szuflada_nl()` |

MOVENTO wybieraj **tylko** wtedy, gdy TANDEMBOX czegoś nie da: nośności, długości, wysokości albo wyglądu skrzynki. Wtedy powiedz użytkownikowi, dlaczego. MOVENTO ma więcej formatek (cała skrzynka) i więcej pracy przy montażu: wiercenie pod sprzęgła frontu, dokładne wymiary skrzynki.

LEGRABOX (smuklejszy, droższy system box) i starsze TANDEM nie są standardem. Proponuj je tylko wtedy, gdy użytkownik o nie zapyta.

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

### MOVENTO

| | |
|---|---|
| NL (cm) | 25–77 (25, 27, 30, 35 … 75, 77) |
| Nośność | 40 / 60 / 77 kg |
| Min. głębokość korpusu w świetle | NL + 3 mm |
| Boki skrzynki | płyta 16 mm, długość **NL − 10 mm** |
| Szerokość skrzynki | zewnętrzna **LW − 10 mm**, wewnętrzna (między bokami) **LW − 42 mm** |
| Dno | 16 mm, cofnięte **13 mm** od spodu boków (pod nim chowają się prowadnice) |
| Formatki (16 mm) | 2 × bok (NL − 10) × h, okleina: góra + przód + tył · przód skrzynki (LW − 42) × h, okleina: góra (przy szufladzie wewnętrznej: dookoła) · tył (LW − 42) × (h − 13 − 16), stoi na dnie, okleina: góra · dno (LW − 42) × (NL − 10 − 16), bez okleiny |
| Okucia z Blum | para prowadnic, sprzęgła frontu (zaczepy) |

Konstrukcja skrzynki MOVENTO w bibliotece: przód skrzynki i dno między bokami, tył stoi na dnie. Dzięki temu tył nie potrzebuje wycięcia na prowadnicę. Jeśli stolarz robi skrzynkę inaczej (np. dno we wpust), zmień `_movento()` w `libs/szuflada.scad`, a nie plik mebla.

### Planowanie w pionie

- Skrzynka zajmuje od płyty pod nią (z = 0) do `szuflada_wys(system, h)`. Nad nią musi zostać luz: `szuflada_min_miejsce()` (wysokość + 1 cm, `[WERYFIKUJ]`).
- Gdy szuflady leżą jedna nad drugą w jednym korpusie (bez półek), miejscem dla szuflady jest odstęp między kolejnymi prowadnicami, czyli zwykle podziałka frontów. `tb_max_wys(miejsce)` zwraca najwyższą wysokość TANDEMBOX, która się zmieści.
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
- Płyty skrzynki idą przez `plyta()`, więc skill `formatki-mebla` sam je zbierze. Okucia trafiają do logu jako `ECHO: "OKUCIE", system, opis, ilość`. Na ich podstawie składa się zamówienie u dystrybutora Blum.
- `gl` (opcjonalne) włącza `assert`, który pilnuje minimalnej głębokości korpusu (z uwzględnieniem `cofniecie`).
