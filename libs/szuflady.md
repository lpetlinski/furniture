# Szuflady: klasa standard (GTV, domyślnie) i premium (Blum)

Standard szuflad w repozytorium: wybór klasy i systemu, formatki i użycie `libs/szuflada.scad`. Reguła skrócona jest w `AGENTS.md` ("Standardy szuflad").

> **Źródło liczb Blum:** Blum, *Catalogue and technical manual 2024-2025* (EN), [publications.blum.com/2024/catalogue/en/](https://publications.blum.com/2024/catalogue/en/297/): TANDEMBOX antaro s. 297–335, MERIVOBOX s. 251–289 (numer strony = numer w URL). Sprawdzone 2026-12-22. Wymiary cięcia odczytano z opisów rysunków katalogu, więc przed pierwszym zamówieniem porównaj je z rysunkiem albo z konfiguratorem Blum E-SERVICES.
>
> **Liczby GTV (Modern Box PRO, AXIS PRO) nie są jeszcze sprawdzone.** 2026-12-22 sesja nie miała dostępu do sieci, więc wysokości, długości, nośności i wzory cięcia GTV są założeniami na wzór systemów Blum (`[WERYFIKUJ GTV]` w `.scad`). Przed pierwszym zamówieniem trzeba je porównać z kartą techniczną na [gtv.com.pl](https://www.gtv.com.pl/) i poprawić. Niesprawdzone są też luz nad skrzynką (1 cm) i schematyczna geometria rysunku (`[WERYFIKUJ]`). Liczby poprawia się **tylko** w sekcji "Dane systemów" w `libs/szuflada.scad`; tabele niżej je powtarzają.

## Klasa: premium czy standard

W fazie analizy, gdy mebel ma szuflady, najpierw ustal z użytkownikiem klasę okuć. Proponuj ją według tego, jak często szuflady będą otwierane:

| Klasa | Producent | Kiedy | Przykłady |
|---|---|---|---|
| **standard** (domyślnie) | **GTV** | szuflady otwierane kilka razy dziennie albo rzadziej, lekki ładunek | pokój, sypialnia, garderoba, łazienka, wiatrołap, przedpokój, biuro domowe |
| **premium** | **Blum** | szuflady otwierane wiele razy dziennie albo z ciężkim ładunkiem, gdzie trwałość prowadnic i płynność ruchu mają znaczenie | kuchnia (garnki, sztućce, kosz na śmieci), spiżarnia z ciężkimi zapasami, warsztat |

Klasa standard jest wyraźnie tańsza (komplet GTV kosztuje ułamek kompletu Blum). Premium proponuj tam, gdzie się zwraca, i powiedz użytkownikowi, dlaczego. Decyzję (klasa, system) zapisz w specyfikacji mebla. W jednym meblu trzymaj jedną klasę i jeden system, chyba że jest wyraźny powód (np. jedna szuflada na ciężkie garnki).

## Kiedy który system

### Klasa standard: GTV

**Domyślnie: GTV Modern Box PRO** (`"modernbox"`). Skrzynka ze stalowymi bokami i stalowym tyłem, prowadnice pełnego wysuwu z cichym domykiem (albo push-to-open). Ze stolarki zostaje tylko **dno** (płyta 16 mm) i front. Jest odpowiednikiem TANDEMBOX: mało formatek, prosty montaż.

**GTV AXIS PRO** (`"axis"`) to same prowadnice podszufladowe (ukryte pod skrzynką) do skrzynki z płyty 16 mm: boki, przód, tył i dno idą na listę formatek. Wybieraj ją, gdy Modern Box PRO czegoś nie da:

- potrzebna wysokość skrzynki, której Modern Box PRO nie ma (np. bardzo niska albo wysoka szuflada z pełnym bokiem zamiast relingów);
- skrzynka ma być w dekorze mebla (drewniane boki widoczne po wysunięciu);
- nietypowa skrzynka (wycięcia na syfon, przegrody wkręcane w boki).

| Sytuacja | System | Wysokość / uwagi |
|---|---|---|
| zwykła szuflada z frontem (komoda, garderoba, szafka) | Modern Box PRO | **M** |
| płytka szuflada: biżuteria, akcesoria | Modern Box PRO | **N** |
| średnia szuflada: buty, ubrania, zabawki, front ok. 20 cm | Modern Box PRO | **C** (bok N + reling) |
| wysoka szuflada: pościel, front ok. 22 cm i więcej | Modern Box PRO | **D** (bok N + 2 relingi) |
| wysoka szuflada z pełnym bokiem, skrzynka w dekorze, nietypowa skrzynka | **AXIS PRO** | wysokość boku w cm (`h = 15`) |
| głębokość szuflady > 55 cm albo ładunek > 40 kg | klasa premium albo zapytaj | Blum TANDEMBOX (do NL 65, 65 kg) |

### Klasa premium: Blum

**Domyślnie: Blum TANDEMBOX antaro** (`"tandembox"`). Stalowe boki dwuścienne i stalowy tył, prowadnice z pełnym wysuwem i BLUMOTION (cichy domyk). Ze stolarki zostaje tylko **dno** (płyta 16 mm), a przy szufladzie z frontem także sam front. Ma najwięcej wysokości i mało formatek.

**Blum MERIVOBOX** (`"merivobox"`) to nowsza platforma szuflad Blum: prosty bok, nośność do 70 kg i wysokości N/M/K/E. Wysoka szuflada E może mieć reling, BOXCAP albo szklany bok BOXCOVER. Też ma stalowe boki i tył, a ze stolarki zostaje tylko dno. Jest krótsza niż TANDEMBOX (NL do 60 cm) i jej skrzynki są wyższe przy tej samej literze (M 10,8 cm wobec 8,36 cm).

| Sytuacja | System | Wysokość / uwagi |
|---|---|---|
| zwykła szuflada z frontem (kuchnia) | TANDEMBOX | **M** |
| płytka szuflada: sztućce | TANDEMBOX | **N** |
| średnia szuflada, front ok. 20 cm | TANDEMBOX | **K** albo **C** |
| wysoka szuflada: garnki, szuflada wewnętrzna z wysokim przodem | TANDEMBOX | **D** (bok M + relingi), nośność 65 kg |
| szuflada wewnętrzna za drzwiami | TANDEMBOX, `wewnetrzna=true` | stalowy front wewnętrzny; cofnięcie za drzwi (zawiasy) parametrem `cofniecie` |
| ładunek powyżej 65 kg (do 70 kg): ciężkie garnki, narzędzia, zapasy | **MERIVOBOX** | nośność 70 kg (od NL 45, nie dla N) |
| wysoka szuflada z zamkniętym bokiem (BOXCAP) albo szklanym (BOXCOVER), lub życzenie prostego boku MERIVOBOX | **MERIVOBOX** | **E** zamiast TANDEMBOX D; NL do 60 |
| głębokość szuflady > 65 cm, ładunek > 70 kg, nietypowa skrzynka | żaden z dwóch | zapytaj użytkownika (np. MOVENTO z drewnianą skrzynką, LEGRABOX) |

MERIVOBOX wybieraj **tylko** wtedy, gdy TANDEMBOX czegoś nie da (nośność albo wygląd boku), i powiedz użytkownikowi, dlaczego.

LEGRABOX, MOVENTO, starsze TANDEM i inne systemy GTV nie są standardem. Proponuj je tylko wtedy, gdy użytkownik o nie zapyta albo żaden z systemów się nie nadaje.

### Napęd (parametr `ruch`)

Domyślnie (`ruch` pominięty) GTV ma cichy domyk, a Blum BLUMOTION.

- **cichy domyk** (GTV) / **BLUMOTION** (Blum): domyślnie, szuflada z uchwytem.
- **push-to-open** (GTV): front bez uchwytu, otwieranie naciśnięciem; szczelina 4 mm jak w standardzie frontów.
- **TIP-ON BLUMOTION**: front bez uchwytu, otwieranie naciśnięciem. Front musi mieć szczelinę 4 mm (standard frontów i tak to zapewnia).
- **SERVO-DRIVE**: elektryczne otwieranie bez uchwytu. Wymaga zasilania w szafce. Proponuj tylko na życzenie (kuchnia, kosz na śmieci).

## Dane systemów

Oznaczenia (jak u Blum): **LW**: szerokość korpusu w świetle (między bokami), **NL**: długość nominalna szuflady (prowadnicy).

### GTV Modern Box PRO [WERYFIKUJ GTV: cała tabela]

| | |
|---|---|
| Wysokość skrzynki | N 86 · M 118 mm (= wysokość boku) · C 167 · D 199 mm (bok N + 1 / 2 relingi); litery to oznaczenia repo |
| NL (mm) | 270, 300, 350 … 550 |
| Nośność | 40 kg |
| Min. głębokość korpusu w świetle | NL + 10 mm (z zapasem) |
| Formatki | **dno 16 mm: (LW − 75) × (NL − 22) mm** przy tyle stalowym, bez okleiny |
| Okucia z GTV | boki z prowadnicami, tył stalowy, relingi (C, D), mocowania frontu |

### GTV AXIS PRO [WERYFIKUJ GTV: cała tabela]

| | |
|---|---|
| Prowadnice | podszufladowe, pełny wysuw, cichy domyk albo push-to-open, z zatrzaskami |
| NL (mm) | 250, 300, 350 … 550 |
| Nośność | 30 kg |
| Min. głębokość korpusu w świetle | NL + 10 mm |
| Skrzynka | płyta 16 mm, szerokość zewnętrzna **LW − 10 mm**, długość **NL − 10 mm**, spód boków 3 mm nad płytą pod szufladą |
| Formatki | 2 boki (NL − 10) × h; przód (LW − 42) × h; tył (LW − 42) × (h − 29) (stoi na dnie); dno (LW − 42) × (NL − 26), wpuszczone 13 mm nad spodem boków. Okleina: górne krawędzie boków, przodu i tyłu; dno bez okleiny |
| Okucia z GTV | para prowadnic, zatrzaski (sprzęgła) do skrzynki, ewentualnie push-to-open |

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
- Gdy szuflady leżą jedna nad drugą w jednym korpusie (bez półek), miejscem dla szuflady jest odstęp między kolejnymi prowadnicami, czyli zwykle podziałka frontów. `szuflada_max_wys(system, miejsce)` (dla TANDEMBOX skrót `tb_max_wys(miejsce)`) zwraca najwyższą wysokość, która się zmieści (dla AXIS PRO: typową wysokość boku w cm).
- Front zewnętrzny jest zwykłym frontem mebla ("Standardy frontów" w `AGENTS.md`: szczeliny 4 mm, `front_zakres()`), przykręcanym do skrzynki przed licem korpusu. Front zwykle zaczyna się niżej niż skrzynka (zakrywa wieniec/półkę i prowadnicę) i sięga wyżej niż jej bok.

## Użycie w `.scad`

```openscad
use <../libs/plyta.scad>
use <../libs/szuflada.scad>

LW = 56.4;                                // światło korpusu między bokami
GL = 55.2;                                // głębokość korpusu w świetle (od lica do tyłu, bez HDF)
NL = szuflada_nl("modernbox", GL);        // największa NL, która się mieści -> 50

module szuflady() {
    for (i = [0 : 2])
        translate([X_SWIATLO, Y_LICO, Z_WIENIEC + i * 20])     // lewy bok światła, lico korpusu, góra płyty pod szufladą
            szuflada("modernbox", lw = LW, nl = NL, h = szuflada_max_wys("modernbox", 20), gl = GL,
                     nazwa = str("szuflada ", i + 1));
}
if (POKAZ_FRONTY) szuflady();             // szuflady to elementy ruchome: rysujemy je razem z frontami
```

- Układ lokalny: x = 0..LW (światło), y = 0 to lico korpusu (skrzynka idzie w −Y, wysuw w +Y), z = 0 to góra płyty pod szufladą. Dla modułu otwieranego w inną stronę obróć wywołanie (`rotate`).
- Nie owijaj `szuflada()` w `color()`, bo okucia stracą kolor stali. Kolor płyt ustawia się parametrem `kolor`.
- Płyty szuflady (dno; w AXIS PRO cała skrzynka) idą przez `plyta()`, więc skill `formatki-mebla` sam je zbierze. Okucia trafiają do logu jako `ECHO: "OKUCIE", system, opis, ilość`. Na ich podstawie składa się zamówienie u dystrybutora GTV albo Blum.
- `gl` (opcjonalne) włącza `assert`, który pilnuje minimalnej głębokości korpusu (z uwzględnieniem `cofniecie`).
