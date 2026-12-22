# Szuflady: klasa standard (GTV, domyślnie) i premium (Blum)

Standard szuflad w repozytorium: wybór klasy i systemu, formatki i użycie `libs/szuflada.scad`. Reguła skrócona jest w `AGENTS.md` ("Standardy szuflad").

> **Źródło liczb Blum:** Blum, *Catalogue and technical manual 2024-2025* (EN), [publications.blum.com/2024/catalogue/en/](https://publications.blum.com/2024/catalogue/en/297/): TANDEMBOX antaro s. 297–335, MERIVOBOX s. 251–289 (numer strony = numer w URL). Sprawdzone 2026-12-22. Wymiary cięcia odczytano z opisów rysunków katalogu, więc przed pierwszym zamówieniem porównaj je z rysunkiem albo z konfiguratorem Blum E-SERVICES.
>
> **Źródła liczb GTV** (sprawdzone 2026-12-22):
> - Modern Box PRO: [instrukcja / karta techniczna](https://assets.gtv.com.pl/assets/attachments/karta_techniczna/Modern_Box_PRO__instrukcja_fina%C5%82.pdf) (s. 1 parametry, s. 6 wymiary montażowe, s. 7 wymiary elementów z płyty), [katalog systemu](https://gtv.com.pl/wp-content/uploads/2025/04/drawer-system-MODERN_BOX_PRO-EN_PL.pdf) (s. 7–10) i strony produktów, np. [PB-MBPRO-KPL500C-30](https://gtv.com.pl/produkt/PB-MBPRO-KPL500C-30).
> - AXIS PRO: [karta techniczna 06/24](https://api2.gtv.com.pl/pimcore/assets/attachments/instrukcja/Axis_Pro_karta%20techniczna%2006_24.pdf) (s. 1 parametry, s. 6–7 wymiary montażowe, s. 8 wymiary elementów z płyty, s. 11 push to open) i strony produktów, np. [PB-AXISPRO-KPL350C](https://gtv.com.pl/en/produkt/PB-AXISPRO-KPL350C).
> - Ceny GTV nie są publikowane przez producenta. Orientacyjne ceny brutto kompletów ze sklepu [belmeb.pl](https://www.belmeb.pl/p/zestawy-szuflad-gtv) (2026-12-22, kolor biały, płyta 16 mm): AXIS PRO NL 350 — A 81 · B 86 · C 99 · D 105 zł; NL 550 — A 96 · B 99 · C 117 · D 123 zł. Modern Box PRO NL 350 — A 104 · B 115 · C 118 zł; NL 550 — A 120 · B 111 · C 124 zł. Synchronizatora AXIS PRO w belmeb.pl nie ma.
>
> Niesprawdzone zostały tylko luz nad skrzynką Blum (1 cm) i schematyczna geometria rysunku (`[WERYFIKUJ]`). Liczby poprawia się **tylko** w sekcji "Dane systemów" w `libs/szuflada.scad`; tabele niżej je powtarzają.

## Klasa: premium czy standard

W fazie analizy, gdy mebel ma szuflady, najpierw ustal z użytkownikiem klasę okuć. Proponuj ją według tego, jak często szuflady będą otwierane:

| Klasa | Producent | Kiedy | Przykłady |
|---|---|---|---|
| **standard** (domyślnie) | **GTV** | szuflady otwierane kilka razy dziennie albo rzadziej, lekki ładunek | pokój, sypialnia, garderoba, łazienka, wiatrołap, przedpokój, biuro domowe |
| **premium** | **Blum** | szuflady otwierane wiele razy dziennie albo z ciężkim ładunkiem, gdzie trwałość prowadnic i płynność ruchu mają znaczenie | kuchnia (garnki, sztućce, kosz na śmieci), spiżarnia z ciężkimi zapasami, warsztat |

Klasa standard jest wyraźnie tańsza (komplet GTV kosztuje ułamek kompletu Blum). Premium proponuj tam, gdzie się zwraca, i powiedz użytkownikowi, dlaczego. Decyzję (klasa, system) zapisz w specyfikacji mebla. W jednym meblu trzymaj jedną klasę i jeden system, chyba że jest wyraźny powód (np. jedna szuflada na ciężkie garnki).

## Kiedy który system

### Klasa standard: GTV

Oba systemy GTV mają stalowe boki z prowadnicami pełnego wysuwu, nośność 40 kg i cichy domyk. Ze stolarki są **dno i tył z płyty 16 mm** (tył stoi na dnie, mocowany stalowymi złączkami) oraz front.

**Domyślnie: GTV AXIS PRO** (`"axis"`). Cienki (14 mm) pełny bok stalowy **bez relingów** we wszystkich wysokościach: A 86, B 120, C 168, D 200 mm. NL 250–600, cichy domyk albo push to open. Domyślny, bo w meblach w tym repo nie chcemy relingów (ustalenie użytkownika 2026-12-22).

**GTV Modern Box PRO** (`"modernbox"`) ma bok 84 mm, a wyższe szuflady powstają z relingów: A 84 (sam bok), B 135 (bok + reling), D 167 (bok + reling kwadratowy, opcja), C 199 (bok + 2 relingi). NL 300–550, tylko cichy domyk. Proponuj go tylko na życzenie użytkownika (np. gdy relingi mu nie przeszkadzają, a chce systemu polecanego przez GTV do kuchni).

**Szerokość szuflady ≤ NL.** GTV pisze, że szerokość szuflady nie może (Modern Box PRO: nie powinna) przekraczać długości nominalnej prowadnicy. Przy AXIS PRO zalecany jest wtedy synchronizator PB-AXISPRO-SYNCHRO-P2O, a `szuflada()` dodaje go do okuć sama. Przy Modern Box PRO `szuflada()` tylko ostrzega (`UWAGA`).

| Sytuacja | System | Wysokość / uwagi |
|---|---|---|
| płytka szuflada: akcesoria, biżuteria | AXIS PRO | **A** (86, min. 115 w pionie) |
| zwykła szuflada z frontem (komoda, garderoba, szafka), buty | AXIS PRO | **B** (120, min. 147 w pionie) |
| średnia szuflada: ubrania, zabawki, front ok. 20 cm | AXIS PRO | **C** (168, min. 198 w pionie) |
| wysoka szuflada: pościel, front ok. 23 cm i więcej | AXIS PRO | **D** (200, min. 230 w pionie); reling wzdłużny (opcja) zalecany dla frontu > 284 mm |
| szuflada szersza niż NL | AXIS PRO | synchronizator dodawany automatycznie |
| użytkownik chce Modern Box PRO (relingi) | Modern Box PRO | A 84 · B 135 · D 167 · C 199 |
| głębokość szuflady > NL 600 albo ładunek > 40 kg | klasa premium albo zapytaj | Blum TANDEMBOX (do NL 65, 65 kg) |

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
- **push to open** (tylko GTV AXIS PRO, komplety P2O): front bez uchwytu, otwieranie naciśnięciem; szczelina 4 mm jak w standardzie frontów. Modern Box PRO z `ruch = "push to open"` zatrzymuje się błędem.
- **TIP-ON BLUMOTION**: front bez uchwytu, otwieranie naciśnięciem. Front musi mieć szczelinę 4 mm (standard frontów i tak to zapewnia).
- **SERVO-DRIVE**: elektryczne otwieranie bez uchwytu. Wymaga zasilania w szafce. Proponuj tylko na życzenie (kuchnia, kosz na śmieci).

## Dane systemów

Oznaczenia (jak u Blum): **LW**: szerokość korpusu w świetle (między bokami), **NL**: długość nominalna szuflady (prowadnicy).

### GTV Modern Box PRO (instrukcja s. 1, 4, 6, 7)

| | |
|---|---|
| Wysokość skrzynki (H) | A 84 (sam bok) · B 135 (bok + reling) · D 167 (bok + reling kwadratowy + złączka tylna D, opcja) · C 199 (bok + 2 relingi); bok zawsze 84 mm |
| Wysokość systemu nad płytą / min. miejsce w pionie | A 100 / 105 · B 150 / 160 · D 182 / 192 · C 214 / 224 mm |
| NL (mm) | 300, 350 … 550 |
| Nośność | 40 kg; 60 000 cykli |
| Napęd | cichy domyk (push to open w dokumentacji brak) |
| Min. głębokość korpusu w świetle | NL + 3 mm (szuflada wewnętrzna NL + 10 mm) |
| Formatki (płyta 16 mm) | **dno (LW − 75) × (NL − 24)**, bez okleiny; **tył (LW − 87) × H**, H = A 84 · B 135 · D 167 · C 199, oklejona górna krawędź |
| Szerokość | szerokość szuflady nie powinna przekraczać NL |
| Okucia z GTV | komplet (boki z prowadnicami, złączki tyłu, złączki frontu, zaślepki, relingi B/C); D: komplet A + złączka tylna PB-MBPRO-ZLATYLD + reling PB-MBPRO-RELKW; szuflada wewnętrzna: zestaw PB-MBPRO-ZESWEW (panel cięty na LW − 98) |

### GTV AXIS PRO (karta techniczna s. 1, 6–8, 11)

| | |
|---|---|
| Wysokość boku | A 86 · B 120 · C 168 · D 200 mm (pełny bok 14 mm, bez relingów; karta wymienia też H 68 bez wymiarów montażowych, biblioteka go nie obsługuje) |
| Wysokość systemu nad płytą / min. miejsce w pionie | A 107 / 115 · B 139 / 147 · C 190 / 198 · D 222 / 230 mm |
| NL (mm) | 250, 300 … 600 |
| Nośność | 40 kg; 60 000 cykli |
| Napęd | cichy domyk albo push to open (komplety P2O, pręt synchronizujący cięty na LW − 127) |
| Min. głębokość korpusu w świetle | NL + 10 mm |
| Formatki (płyta 16 mm) | **dno (LW − 75) × (NL − 24)**, bez okleiny; **tył (LW − 87) × H**, H = A 84 · B 116 · C 167 · D 199, oklejona górna krawędź |
| Szerokość | szerokość szuflady nie może przekraczać NL; przy przekroczeniu synchronizator PB-AXISPRO-SYNCHRO-P2O |
| Okucia z GTV | komplet (boki z prowadnicami, złączki tyłu, złączki frontu, zaślepki); opcjonalnie reling wzdłużny (zalecany dla frontów wyższych niż 284 mm) |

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

- Skrzynka zajmuje od płyty pod nią (z = 0) do `szuflada_wys(system, h)`. Minimalne miejsce w pionie zwraca `szuflada_min_miejsce()`: dla GTV z wymiarów montażowych producenta, dla Blum wysokość + 1 cm (tego luzu nie ma w katalogu, przyjęty z zapasem).
- Gdy szuflady leżą jedna nad drugą w jednym korpusie (bez półek), miejscem dla szuflady jest odstęp między kolejnymi prowadnicami, czyli zwykle podziałka frontów. `szuflada_max_wys(system, miejsce)` (dla TANDEMBOX skrót `tb_max_wys(miejsce)`) zwraca najwyższą wysokość, która się zmieści .
- Front zewnętrzny jest zwykłym frontem mebla ("Standardy frontów" w `AGENTS.md`: szczeliny 4 mm, `front_zakres()`), przykręcanym do skrzynki przed licem korpusu. Front zwykle zaczyna się niżej niż skrzynka (zakrywa wieniec/półkę i prowadnicę) i sięga wyżej niż jej bok.

## Użycie w `.scad`

```openscad
use <../libs/plyta.scad>
use <../libs/szuflada.scad>

LW = 56.4;                                // światło korpusu między bokami
GL = 55.2;                                // głębokość korpusu w świetle (od lica do tyłu, bez HDF)
NL = szuflada_nl("axis", GL);             // największa NL, która się mieści -> 50

module szuflady() {
    for (i = [0 : 2])
        translate([X_SWIATLO, Y_LICO, Z_WIENIEC + i * 20])     // lewy bok światła, lico korpusu, góra płyty pod szufladą
            szuflada("axis", lw = LW, nl = NL, h = szuflada_max_wys("axis", 20), gl = GL,
                     nazwa = str("szuflada ", i + 1));
}
if (POKAZ_FRONTY) szuflady();             // szuflady to elementy ruchome: rysujemy je razem z frontami
```

- Układ lokalny: x = 0..LW (światło), y = 0 to lico korpusu (skrzynka idzie w −Y, wysuw w +Y), z = 0 to góra płyty pod szufladą. Dla modułu otwieranego w inną stronę obróć wywołanie (`rotate`).
- Nie owijaj `szuflada()` w `color()`, bo okucia stracą kolor stali. Kolor płyt ustawia się parametrem `kolor`.
- Płyty szuflady (dno, a w GTV także tył) idą przez `plyta()`, więc skill `formatki-mebla` sam je zbierze. Okucia trafiają do logu jako `ECHO: "OKUCIE", system, opis, ilość`. Na ich podstawie składa się zamówienie u dystrybutora GTV albo Blum.
- `gl` (opcjonalne) włącza `assert`, który pilnuje minimalnej głębokości korpusu (z uwzględnieniem `cofniecie`).
