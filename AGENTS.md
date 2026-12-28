# AGENTS.md

Instrukcje dla agentów AI pracujących w tym repozytorium. Repozytorium **nie jest jedną aplikacją** — to zbiór niezależnych projektów mebli na zamówienie (domek, garderoby, spiżarnia, szopka itd.), każdy rysowany parametrycznie w OpenSCAD (`.scad`) we własnym katalogu, plus biblioteka wspólna w `libs/`. Patrz też `README.md` dla ogólnego opisu projektu.

Ten plik jest zsynchronizowany z `CLAUDE.md` — jeśli zmieniasz jedno, zaktualizuj też drugie, treść ma być identyczna.

## Przepływ pracy przy projektowaniu mebla

Projektowanie każdego mebla przechodzi przez trzy fazy:

1. **Analiza.** Punktem wejścia są wymiary ściany/pomieszczenia, miejsce, w którym mebel ma się znaleźć, oraz typ mebla. W tej fazie ustal też z użytkownikiem rodzaj frontów (patrz "Standardy frontów" pkt 4). Jeśli mebel ma szuflady, ustal też klasę okuć szuflad: premium (Blum) albo standard (GTV), patrz "Standardy szuflad". Ta faza to wiele iteracji i dyskusji nad ostatecznym wyglądem — nie przechodź do rysowania w OpenSCAD, zanim wygląd i wymiary nie są ustalone. Rezultatem fazy jest specyfikacja z wymiarami, zapisana w katalogu mebla jako `<nazwa_mebla>.md` (patrz niżej), razem ze schematem poglądowym gotowego mebla z wymiarami: `spec/preview.png` (patrz "Struktura katalogu mebla" niżej). Schemat nie jest rysowany ręcznie, tylko generowany skryptem `spec/szkic.py` (patrz "Szkic poglądowy" niżej).
2. **Model OpenSCAD.** Na podstawie specyfikacji z fazy 1 powstaje plik `.scad` w katalogu mebla. Musi zawierać zarówno ograniczenia otoczenia (ściany, sufit, inne elementy nie będące częścią mebla — zaznaczone wizualnie tak, by było jasne, że to nie produkt), jak i sam projektowany mebel.
3. **Rzuty i formatki.** Z pliku `.scad` generowane są rzuty (renderowane widoki, np. przez `openscad`) do dalszej dyskusji nad poprawkami oraz lista formatek (wymiary płyt potrzebnych do zbudowania mebla). Listę formatek generuje skill `formatki-mebla` (`.claude/skills/formatki-mebla/`) z formatek wypisywanych przez `plyta()`: grupuje te same wymiary z ilością i okleiną i zapisuje `formatki.csv` dla hurtowni oraz sekcję w `formatki.md`. Nie przepisuj wymiarów formatek ręcznie.

Jeśli w trakcie fazy 2 lub 3 okazuje się, że ustalony wygląd trzeba zmienić, wróć do specyfikacji z fazy 1 i ją zaktualizuj — nie rozjeżdżaj modelu ze specyfikacją. Razem ze specyfikacją zaktualizuj `spec/szkic.py` i wygeneruj ponownie szkic oraz `spec/preview.png`.

### Szkic poglądowy (faza analizy)

Wzorcowy przykład: `polki_pokoj/spec/szkic.py`. Szkic tworzy i odświeża skill `szkic-mebla` (`.claude/skills/szkic-mebla/`). Zawiera on szablon `szablon_szkic.py` z gotowymi funkcjami i skrypt `szkic_mebla.py`, który generuje szkic do artefaktów i robi z niego `preview.png`.

1. **Generator.** W katalogu mebla powstaje `spec/szkic.py`: skrypt w czystym Pythonie (tylko biblioteka standardowa), który zapisuje plik HTML z osadzonym SVG. Uruchomienie: `python3 spec/szkic.py <wyjście.html>`. Wynik zapisujemy w `spec/szkic.html` i commitujemy razem ze skryptem: skrypt pozwala odtworzyć szkic po każdej zmianie ustaleń, a HTML pozwala go obejrzeć w repo bez uruchamiania czegokolwiek. `spec/szkic.html` zawsze ma odpowiadać aktualnemu `spec/szkic.py`, więc nie edytuj go ręcznie, tylko generuj.
2. **Zawartość szkicu:**
   - widok z przodu od strony pokoju: lewo i prawo tak, jak widzi obserwator (x=0 to lewa ściana; to inna konwencja niż oś X w OpenSCAD, patrz reguła 6 w "Standardach pliku OpenSCAD");
   - przekrój boczny, gdy głębokość jest istotna (tył, szczeliny, drzwiczki, nóżki);
   - otoczenie (ściany, sufit, istniejące meble i sprzęty) szare i przerywane, żeby było jasne, że to nie produkt;
   - płyty 18 mm w kolorze drewna, drzwiczki półprzezroczyste z zaznaczonym uchwytem, HDF innym kolorem;
   - wymiary w cm: szerokości modułów (osobno dół i góra), linie poziome z wysokościami z prawej strony i wymiar w świetle wpisany w każdy przedział.
3. **Obliczenia w skrypcie.** Wymiary w świetle skrypt liczy sam z parametrów (wysokość, grubość płyty, liczba przedziałów), np. funkcją, która rozkłada n równych przedziałów między wieńcami (`przedzialy()` w szablonie). Nie wpisuje się ich ręcznie, żeby szkic pozostał spójny ze specyfikacją po zmianach. Parametry wpisuje się raz, na górze skryptu.
4. **Gdzie pokazać.** Po każdej iteracji analizy szkic trafia do `spec/szkic.html` w repo, a jego kopia do katalogu artefaktów sesji: `$CEZ_ARTIFACTS_DIR/<nazwa_mebla>-szkic.html`, żeby użytkownik widział go od razu. Komenda: `python3 .claude/skills/szkic-mebla/szkic_mebla.py <nazwa_mebla>`.
5. **`spec/preview.png`.** Przy zamknięciu fazy analizy powstaje z tego samego szkicu przez konwersję SVG → PNG narzędziem `rsvg-convert` (pakiet `librsvg2-bin`). Komenda: `python3 .claude/skills/szkic-mebla/szkic_mebla.py <nazwa_mebla> --preview`. Skrypt wycina `<svg>` z HTML i wywołuje `rsvg-convert --background-color=white -o <nazwa_mebla>/spec/preview.png <szkic.svg>`. W tekstach szkicu używaj więc tylko encji XML (`&amp; &lt; &gt; &quot;`) albo znaków Unicode, nie `&nbsp;`. Jeśli `rsvg-convert` nie jest zainstalowany, powiedz o tym użytkownikowi i poproś o instalację (`sudo apt install librsvg2-bin`). Nie pomijaj tego kroku i nie zastępuj PNG innym obrazkiem.
6. **Aktualizacja.** Zmiana ustaleń w trakcie fazy 2 lub 3 oznacza aktualizację `spec/szkic.py`, ponowne wygenerowanie `spec/szkic.html` i `spec/preview.png`. To samo dotyczy specyfikacji `<nazwa_mebla>.md`. Wszystkie cztery pliki commitujemy razem.

## Struktura katalogu mebla

Każdy mebel albo grupa mebli (np. wyposażenie jednego pomieszczenia) ma własny katalog w korzeniu repozytorium, np. `garderoba/`, `spizarnia/`. W katalogu mebla znajdują się:

```
<nazwa_mebla>/
├── <nazwa_mebla>.md      # specyfikacja z fazy analizy (wymiary, wygląd, ustalenia) — jedyne miejsce, gdzie żyje
├── spec/
│   ├── szkic.py          # generator szkicu poglądowego (Python stdlib → HTML z SVG), parametry ze specyfikacji
│   ├── szkic.html        # szkic wygenerowany przez szkic.py (commitowany, nie edytowany ręcznie)
│   └── preview.png       # schemat poglądowy gotowego mebla z wymiarami: szkic.py → SVG → PNG (rsvg-convert)
├── <nazwa_mebla>.scad    # model OpenSCAD: ograniczenia otoczenia (ściany, sufit...) + sam mebel
├── formatki.md           # pozostałe elementy (nie formatki, ręcznie) + lista dla hurtowni (skill formatki-mebla) + koszt orientacyjny
├── formatki.csv          # ta sama lista dla hurtowni (generowana, nie edytować ręcznie)
├── render.txt            # definicje rzutów (kamery) dla skilla render-mebla
├── render/               # rzuty/rendery wygenerowane z modelu
│   └── <nazwa_mebla>-01.png, -02.png, ...  # ponumerowane, jeśli jest więcej niż jeden rzut
└── ...                   # dodatkowe zasoby (np. heightmapy, moduły pomocnicze)
```

Pełne standardy nazewnictwa plików, formatek i pliku `.scad` są opisane w sekcji "Standardy kodowania" niżej.

`<nazwa_mebla>.md` zostaje w katalogu mebla przez cały cykl życia projektu — nie przenosimy go ani nie archiwizujemy w zależności od tego, czy mebel jest już zaimplementowany; aktualizuj go w miejscu, gdy ustalenia się zmieniają. To samo dotyczy `spec/szkic.py` i `spec/preview.png` — gdy wygląd mebla się zmienia (np. w fazie 2 lub 3), zaktualizuj skrypt i wygeneruj schemat ponownie, razem ze specyfikacją.

Kod wielokrotnego użytku (np. wspólne moduły do rysowania płyt) trzyma się w `libs/` i jest dołączany (`use`/`include`) z plików mebli — nie duplikuj takiego kodu między katalogami mebli.

## Standardy kodowania

Poniższe standardy obowiązują nowe pliki i aktualizacje istniejących. Nie migruj nimi wstecznie mebli, które już istnieją w repozytorium, chyba że zadanie wprost o to prosi — część obecnych katalogów (np. `domek/`, `domek_narzedziowy/`) nie jest jeszcze z nimi zgodna.

### Nazewnictwo plików

1. Plik `.scad` ma tę samą nazwę co katalog mebla: `<nazwa_mebla>/<nazwa_mebla>.scad`.
2. Specyfikacja (plik z fazy analizy) to plik `.md` o tej samej nazwie co katalog: `<nazwa_mebla>/<nazwa_mebla>.md`.
3. Schemat poglądowy gotowego mebla z wymiarami (powstaje razem ze specyfikacją w fazie analizy) to plik `<nazwa_mebla>/spec/preview.png`. Generuje go skrypt `<nazwa_mebla>/spec/szkic.py` (patrz "Szkic poglądowy" wyżej), który zapisuje szkic w `<nazwa_mebla>/spec/szkic.html`; ten plik też jest w repo.
4. Rzuty trzymają się w podkatalogu `render/` katalogu mebla i nazywają się tak jak katalog; jeśli jest ich więcej niż jeden, numerujemy je, np. `render/<nazwa_mebla>-01.png`, `render/<nazwa_mebla>-02.png`. Przy jednym rzucie numer można pominąć.
5. Lista formatek to zawsze plik `formatki.md` w katalogu mebla, a jej wersja dla hurtowni to `formatki.csv`. Obie generuje skill `formatki-mebla`. Układ `formatki.md` jest stały (opis w `.claude/skills/formatki-mebla/SKILL.md`, "Układ formatki.md"): tytuł, ręczna lista "Pozostałe elementy (nie formatki)", generowana "Lista dla hurtowni" i ewentualnie "Koszt orientacyjny" (najpierw tabele, pod nimi założenia). Bez ręcznych tabel formatek i opisów konstrukcji: te są w specyfikacji.

### Standardy formatek

1. Formatki muszą mieć standardową grubość płyty meblowej: zwykle 12, 16 lub 18mm (hurtownia [forplyt.pl](https://www.forplyt.pl/) ma też 8, 10, 25 i 32mm — **nie 14mm**, tej grubości nie ma w ofercie). Korpus musi być z płyty 18mm.
2. Maksymalny wymiar pojedynczej formatki ogranicza rozmiar arkusza płyty w hurtowni forplyt.pl: dla płyty laminowanej/wiórowej (8–32mm) arkusz ma **2800 × 2100 mm** — żadna formatka (ani w pionie, ani w poziomie) nie może przekroczyć tego wymiaru.
3. **Kierunek słojów.** Płyty z dekorem drewna (np. dąb) mają w `plyta()` parametr `slojenie` (oś lokalna `"X"`/`"Y"`/`"Z"`, wzdłuż której biegną słoje). Na liście formatek pierwszy wymiar jest wtedy wzdłuż słojów, a drugi w poprzek. Domyślnie elementy pionowe (boki, plecy, drzwi, klapy) mają słoje pionowo, a poziome (półki, wieńce, blaty, siedziska) wzdłuż szerokości mebla. Kierunek ustal w fazie analizy i zapisz w specyfikacji. Płyty jednobarwne (np. biała) są bez kierunku. Wtedy hurtownia może obrócić formatkę, a pierwszy wymiar to dłuższy bok.
4. Tył mebla, o ile nie ustalono inaczej, wykonany jest z płyty HDF 3mm; maksymalny arkusz HDF w forplyt.pl to **2850 × 2070 mm** — tego wymiaru nie może przekroczyć pojedyncza formatka tyłu.

### Standardy frontów

1. **Front przykręcany do gotowego korpusu.** Korpus jest kompletną skrzynką (wieńce, boki, ścianka przednia skrzyni, tył), a front (drzwi, front skrzyni, zaślepka regału od strony pokoju) jest osobną formatką przykręconą do jego lica od strony pokoju. Front nie zastępuje ścianki korpusu. Wieńce, boki i półki kończą się na licu korpusu i nie wchodzą pod front ani na niego. W głębokości mieszczą się więc: tył + korpus + front (np. `D_KORP = D - TB - T`, fronty w `Y = [D - T, D]`).
2. **Wieka chowają się za frontem.** Front skrzyni otwieranej od góry sięga do górnej płaszczyzny wieka, a wieko jest cofnięte za front (ze szczeliną), więc od przodu go nie widać.
3. **Szczelina 4 mm.** Między sąsiednimi frontami jest 4 mm przerwy. Tyle samo jest między frontem a każdym innym obiektem: ścianą, sufitem, sąsiednim korpusem, stałą listwą (np. zawiasową), wiekiem. Wyjątkiem jest krawędź frontu przy krawędzi korpusu, za którą nie ma nic (np. góra frontu skrzyni pod poduszką, dół nad cofniętym cokołem, otwarty bok regału): tam front kończy się równo z korpusem. Szczelin nie wpisuje się liczbami w pliku mebla. Używa się funkcji z `libs/plyta.scad`: `szczelina_frontu()` (0,4 cm) oraz `front_zakres(a, b, sasiad_a, sasiad_b)`, która dla pola `[a, b]` zwraca `[początek, długość]` frontu. Sąsiad `"front"` daje połowę szczeliny (drugi front cofa się o drugą połowę), `"wolna"` daje 0, a cokolwiek innego (`"sciana"`, `"sufit"`, `"korpus"`…) pełną szczelinę. Wzór: `wneka_pod_schodami/wneka_pod_schodami.scad`.
4. **Rodzaj frontu ustala się w fazie analizy.** Nie zakładaj z góry, jak ma wyglądać front. Przy projektowaniu mebla zapytaj użytkownika o rodzaj frontu (np. gładki z płyty laminowanej, gładki MDF lakierowany, frezowany MDF lakierowany, inny) i zapisz odpowiedź w specyfikacji. Gdy front ma być frezowany, a użytkownik nie chce innego wzoru, domyślny frez to **podwójny frez-ramka 6 cm od krawędzi**: dwa równoległe rowki, zewnętrzny 6 cm od krawędzi, drugi 0,6 cm dalej, tak samo na drzwiach, frontach szuflad i skrzyń. Rysuje go `front_frezowany()` z `libs/plyta.scad` z domyślnymi parametrami (`frez_ramka()` = 6). `ramka`/`podwojny` podaje się w pliku mebla tylko wtedy, gdy specyfikacja ustala inny wzór. Szkic (`spec/szkic.py`) rysuje wszystkie linie frezu. Wzór: `wneka_pod_schodami/wneka_pod_schodami.scad`.

### Standardy okleiny

Okleinę każdej płyty ustawia się jawnie parametrem `okleina` w `plyta()` (patrz reguła 4 w "Standardach pliku OpenSCAD"). Krawędź okleja się według tych zasad:

1. **Krawędź widoczna jest oklejona.** Chodzi o krawędź widoczną z pomieszczenia przy zamkniętych frontach albo po otwarciu drzwi, szuflady lub wieka: przednie krawędzie boków, wieńców, półek i przegród, wolne końce półek i siedzisk, krawędzie otwartego boku regału, dolne krawędzie szafek wiszących.
2. **Krawędź niewidoczna nie jest oklejona** (wyjątek: wieńce, patrz pkt 7). Dotyczy to krawędzi:
   - przy ścianie, suficie, podłodze (poza strefą mokrą, patrz pkt 4) i tyle (HDF albo kanał za nim);
   - dochodzącej do innej płyty (połączenie, styk z sąsiednim korpusem);
   - zasłoniętej na stałe przez front przykręcony do korpusu albo przez inną płytę;
   - docinanej na miejscu do ściany lub sufitu;
   - za blendą.
3. **Fronty** (drzwi, fronty szuflad, wieka, blendy):
   - z płyty laminowanej są oklejone na całym obwodzie, z wyjątkiem krawędzi przy ścianie i krawędzi sklejenia (np. skrzydła drzwi narożnych);
   - z MDF lakierowanego są bez okleiny (krawędzie są lakierowane) i mają `material = "MDF lakierowany 18 mm"`. Front frezowany jest zawsze z MDF, bo laminowanej płyty wiórowej nie da się frezować.
4. **Strefa mokra** (wiatrołap, łazienka): dolne krawędzie płyt stojących na podłodze (boki, cokół, płyty na ścianie) są oklejone, chociaż ich nie widać. Obrzeże ABS 2 mm chroni płytę przed wodą z butów.
5. **HDF i dna szuflad** są bez okleiny. W skrzynkach szuflad oklejone są tylko górne krawędzie boków, przodu i tyłu.
6. Okleinę wpisuje się w lokalnym układzie `v`. Gdy plik mebla przelicza osie (np. `X = W - x_spec`), opisz w komentarzu, która ściana (`"+X"`/`"-X"`) to lewa, a która prawa.
7. **Wieńce: oklejone są też krawędzie stykające się z krawędzią widoczną.** Dotyczy wieńców dolnych i górnych, także płyt, które pełnią ich rolę (blat szafki, płyta siedziska leżąca na bokach, stała listwa lub płyta w miejscu wieńca). Gdy wieniec ma choć jedną widoczną krawędź (pkt 1), oklejone są też obie krawędzie, które się z nią stykają w narożnikach. Dotyczy to także krawędzi przy boku korpusu, ścianie, sąsiednim korpusie albo zasłoniętych frontem. Wieniec bez żadnej widocznej krawędzi zostaje bez okleiny.
   - Najczęstszy przypadek: widoczny jest tylko przód wieńca, więc oklejone są przód i oba boki (`["+Y", "+X", "-X"]`).
   - Tylna krawędź (naprzeciw otwarcia) jest oklejona tylko w wieńcu górnym, którego wierzch widać z pomieszczenia (mebel niższy niż sufit, wierzchu nie zakrywa blenda ani inna płyta) i którego tylnej krawędzi HDF nie zakrywa: nie zachodzi na nią, nie dochodzi do jej górnej płaszczyzny albo tyłu nie ma wcale.
   - Krawędź docinana na miejscu do ściany lub sufitu zostaje bez okleiny, bo i tak zostanie ścięta.

### Standardy szuflad

1. **Najpierw klasa okuć: standard (GTV, domyślnie) albo premium (Blum).** W fazie analizy, gdy mebel ma szuflady, ustal z użytkownikiem klasę i zapisz ją w specyfikacji. Rekomenduj ją według tego, jak często szuflady będą używane: **premium (Blum)** do miejsc używanych wiele razy dziennie albo z ciężkim ładunkiem, przede wszystkim kuchnia (też spiżarnia z ciężkimi zapasami, warsztat); **standard (GTV)** do miejsc używanych rzadziej: pokój, sypialnia, garderoba, łazienka, wiatrołap, przedpokój. Standard jest wyraźnie tańszy, więc premium proponuj tylko tam, gdzie się zwraca, i powiedz dlaczego.
2. **System w klasie.** Standard: domyślnie **GTV AXIS PRO** (`"axis"`, cienki pełny bok stalowy **bez relingów**, formatki: dno i tył z płyty 16 mm; szuflada szersza niż NL dostaje synchronizator), a **GTV Modern Box PRO** (`"modernbox"`, bok 84 mm, wyższe szuflady z relingami) tylko na życzenie użytkownika — relingów nie chcemy. Premium: domyślnie **Blum TANDEMBOX antaro**, a **MERIVOBOX** tylko przy ładunku powyżej 65 kg (do 70 kg) albo wysokiej szufladzie z zamkniętym (BOXCAP) lub szklanym (BOXCOVER) bokiem. Gdy żaden system się nie nadaje (np. głębokość powyżej NL 60 cm w GTV albo 65 cm w Blum), zapytaj użytkownika. Przewodnik wyboru (klasa, system, wysokość, nośność, napęd) i dane systemów są w `libs/szuflady.md`. W specyfikacji mebla zapisz dla każdej szuflady klasę, system, wysokość, NL i napęd.
3. **Szuflady rysuje `szuflada()` z `libs/szuflada.scad`** (`use <../libs/szuflada.scad>`), nie ręcznie w pliku mebla. Moduł rysuje skrzynkę z okuciami. Formatki szuflady (dno, a w GTV także tył) idą przez `plyta()` i trafiają na listę formatek. Okucia moduł wypisuje jako `ECHO: "OKUCIE"`. NL dobieraj funkcją `szuflada_nl(system, głębokość)`, a wysokość dla danego miejsca funkcją `szuflada_max_wys(system, miejsce)`. Wymiarów formatek szuflad nie wpisuje się w pliku mebla.
4. Front zewnętrzny szuflady to zwykły front ("Standardy frontów" wyżej), przykręcony do skrzynki przed licem korpusu. Skrzynka kończy się na licu (y = 0 w układzie `szuflada()`). Szuflada wewnętrzna za drzwiami: `wewnetrzna = true` i `cofniecie` za zawiasy/drzwi.
5. Liczby systemów GTV i Blum żyją tylko w sekcji "Dane systemów" w `libs/szuflada.scad`. Liczby Blum pochodzą z katalogu Blum 2024-2025, a GTV z kart technicznych Modern Box PRO i AXIS PRO (źródła opisane w pliku). Gdy producent wyda nowy katalog albo coś się nie zgadza, poprawia się je tam, a nie w pliku mebla.

### Standardy pliku OpenSCAD

1. Każda większa część projektu to osobny moduł (`module`) — nie rysuj dużych fragmentów bezpośrednio w głównym zakresie pliku.
2. Zdefiniuj najpierw moduł rysujący ściany i inne ograniczenia otoczenia (nie będące meblem) i zaznacz go wizualnie (np. inny kolor/przezroczystość), tak by było jasne, że to nie produkt.
3. Mebel rysuj po module ścian, z zachowaniem ograniczeń formatek (grubości i maksymalne wymiary — patrz "Standardy formatek" wyżej). Korpus i fronty muszą być w oddzielnych modułach.
4. Wszystkie płyty rysuj przy pomocy modułu z `libs/plyta.scad` (`use <../libs/plyta.scad>`) — nie twórz równoległych sposobów rysowania płyt wewnątrz pliku mebla. Tylko płyty narysowane przez `plyta()` trafiają na listę formatek. Okleinę krawędzi definiuje się zawsze w pliku `.scad` mebla parametrem `okleina` w `plyta()` (ściany w lokalnym układzie `v`, np. `okleina = ["+Y"]` dla boku oklejonego tylko z przodu; też `"wszystkie"`/`"brak"`). Bez tego parametru płyta ma okleinę na wszystkich 4 krawędziach (HDF < 8 mm — bez okleiny). Skill `formatki-mebla` niczego nie wylicza z geometrii, tylko zbiera to, co wypisuje `plyta()`. Fronty z innego materiału niż korpus oznacz `material = "..."`, żeby trafiły do osobnej tabeli (opis parametrów w `libs/plyta.scad`).
5. Dobrym przykładem stylu kodu (podział na moduły, konsekwentne korzystanie z `plyta()`) jest `duza_garderoba/duza_garderoba.scad` — warto do niego zaglądnąć przed napisaniem nowego pliku `.scad`.
6. **Oś X i strony "lewo/prawo".** Gdy specyfikacja opisuje układ mebla "od lewej do prawej" (tak jak widzi go obserwator stojący w pokoju i patrzący na mebel/wnękę), licz X rosnąco w tym samym kierunku na renderze — ale uwaga: dla kamery `--camera=eyeX,eyeY,eyeZ,centerX,centerY,centerZ` z takim obserwatorem (oko po stronie pokoju, `forward=-Y`, `up=+Z`) prawo na ekranie odpowiada kierunkowi **-X** (`right = cross(forward, up) = (-1,0,0)`), nie +X. Innymi słowy: element, który ma być po lewej stronie obserwatora, musi mieć WYŻSZY X; element po prawej — NIŻSZY X. Przed rysowaniem korpusów zweryfikuj to renderem (patrz `.ai/lessons/openscad-x-lewo-prawo-kamera.md`), zamiast zakładać, że "pierwszy element w specyfikacji = X=0".
7. **Wieńce dolne/górne i zakładka HDF.** Dla mebli stojących na podłodze: wieniec dolny (płyta 18mm na całą szerokość i głębokość danego korpusu) leży na cokole, a ścianki boczne stoją NA nim (nie bezpośrednio na nóżkach/wkrętach) — ciężar przenosi się przez płytę. **Szafki wiszące mają odwrotną konstrukcję:** boki idą na całą wysokość korpusu, a wieniec dolny i górny są wpuszczone MIĘDZY boki i przykręcone do nich. Mocowania (zawieszki, listwa nośna) montuje się do boków i to na nich wisi ciężar, więc wieńce i półki muszą się opierać na bokach, a nie odwrotnie (patrz `.ai/lessons/szafka-wiszaca-wience-miedzy-bokami.md`). Jeśli korpus stoi w rogu przy rzeczywistej ścianie, wieniec górny też jest na całą szerokość i dochodzi do tej ściany (bez odstępu). Płyta HDF tyłu ma zachodzić na otaczające wieńce i ścianki boczne na 3/4 grubości T (czyli na szerokość/wysokość światła + 1.5×T), żeby dało się ją przybić do pełnego materiału — ale nie może wystawać poza zewnętrzny obrys korpusu (zakładka ≤ T z każdej strony). Strona bez własnej ścianki (np. otwarty bok regału z dostępem z boku) nie dostaje zakładki po tej stronie.
8. **"Tył" to strona naprzeciw otwarcia, nie strona przy prawdziwej ścianie tylnej pomieszczenia.** Dla mebli z frontem w stronę pokoju (+Y) te dwie rzeczy się zgadzają, ale dla modułu z nietypową orientacją (np. "obrócony bokiem", dostęp z boku — otwarcie w stronę X) już nie: ustal najpierw, która ścianka leży NAPRZECIW otwarcia tego konkretnego modułu (to jest "tył", HDF 3mm, z zakładką na obie ścianki równoległe do osi otwarcia) — nie kopiuj mechanicznie przypisania "tył = Y niskie" z innych modułów w tym samym pliku. Te dwie ścianki równoległe do osi otwarcia są funkcjonalnie BOKAMI (18mm, pełne wymiary), a półki/wieńce między nimi trzeba zwężyć o ich grubość (w osi równoległej do otwarcia, nie w osi otwarcia). Przy weryfikacji renderem koloruj tymczasowo każdy panel modułu innym kolorem (patrz `.ai/lessons/regal-obrocony-bokiem-tyl-vs-bok.md`) — przy jednym kolorze całego modułu taki błąd nie jest widoczny na oko.
9. **Grubość tyłu (HDF) trzeba odjąć od głębokości korpusu, nie dokładać.** Jeśli tył jest doklejony od zewnątrz (od strony ściany), a nie wpuszczony we frez w ściankach, to wieńce/ścianki/wieko korpusu muszą być krótsze o tę grubość (np. `D_KORP = D - TB`), żeby korpus + tył razem zmieściły się w dostępnej głębokości (nie wystawały poza nią). Dotyczy to osi, w której leży tył danego modułu — dla modułu "obróconego bokiem" (patrz pkt 8) to może być inna oś niż głębokość Y.
10. **Checklista ścian "skrzynki".** Każdy moduł typu "skrzynka" (box) — niezależnie od tego, czy otwiera się od góry, z boku czy ma drzwi z przodu — ma z definicji 4 ścianki (dno/wieniec dolny + 2 boki + przód) + tył (+ ewentualnie wieko/góra). Przy pisaniu takiego modułu wypisz tę listę jako checklistę i sprawdź, że każda pozycja ma odpowiadające wywołanie `plyta()` — brakującą ściankę (najczęściej przednią, bo jest zasłonięta na typowych renderach) łatwo przeoczyć, patrz `.ai/lessons/skrzynia-brakujaca-sciana-przednia.md`.
11. **Skos sufitu: sprawdź wysokość na całym rzucie elementu, nie tylko przy ścianie.** Jeśli skos zależy od X (albo Y), wysokość dostępna NIE jest stała na szerokości/głębokości elementu — policz ją jako funkcję i sprawdź przy WSZYSTKICH krawędziach rzutu elementu (zwłaszcza najdalszej od wysokiego końca skosu), nie tylko tam, gdzie skos jest najwyższy. Zostaw margines (np. 1cm) na niedokładności rzeczywistej powierzchni. Patrz `.ai/lessons/skos-sufitu-sprawdzic-na-calym-rzucie-elementu.md`.
12. **Przełączniki otoczenia i frontów.** Otoczenie (ściany, sufit, adnotacje) rysuj warunkowo: `POKAZ_OTOCZENIE = true;` i `if (POKAZ_OTOCZENIE) sciany();`. Fronty (drzwi, wieka, szuflady — wszystko, co się otwiera) też: `POKAZ_FRONTY = true;` i `if (POKAZ_FRONTY) { ... }`; stałe elementy korpusu (listwy, płyty stałe) nie należą do frontów. Rendery bez otoczenia/frontów powstają przez `-D POKAZ_OTOCZENIE=false` / `-D POKAZ_FRONTY=false` — korzysta z tego skill `render-mebla` (`.claude/skills/render-mebla/`), który renderuje komplet rzutów mebla według `<nazwa_mebla>/render.txt` (a gdy go nie ma — definiuje rzuty i zapisuje je w tym pliku).

## Struktura `.ai/`

Katalog `.ai/` to pamięć projektu: dzienniki zadań i wnioski. Specyfikacje mebli **nie** żyją tutaj — każda specyfikacja trzyma się w katalogu danego mebla jako `<nazwa_mebla>.md` (patrz "Struktura katalogu mebla" wyżej). **Każdy agent pracujący w tym repo musi korzystać z `.ai/` zgodnie z poniższymi zasadami — to nie jest opcjonalne.**

```
.ai/
├── runs/
│   └── YYYY-MM-DD-slug.md     # dziennik jednego zadania, uzupełniany przyrostowo
├── lessons.md                  # indeks wniosków
└── lessons/
    └── slug.md                 # pojedyncze wnioski / ustalenia / usprawnienia
```

### `.ai/runs/` — dzienniki zadań wykonywanych z AI

Jeden plik na zadanie, uzupełniany przyrostowo przez cały czas trwania zadania (nawet jeśli praca trwa kilka dni lub jest przejmowana przez kogoś innego).

**Zasady:**

1. **Utworzenie pliku.** Utwórz `.ai/runs/YYYY-MM-DD-slug.md` przy *pierwszym commicie* danego zadania. Data w nazwie to dzień rozpoczęcia zadania — nie dzień danego commita.
2. **Jeden plik na całe zadanie.** Nie zmieniaj nazwy pliku i nie twórz nowego pliku dla tego samego zadania w kolejnej sesji, nawet jeśli praca trwa wiele dni.
3. **Stały nagłówek na początku pliku**, aktualizowany na bieżąco:
   - cel/cele zadania,
   - link do specyfikacji mebla (`<nazwa_mebla>/<nazwa_mebla>.md`), jeśli istnieje,
   - linia `Status: in-progress` albo `Status: done`.
   - Status ustawiaj na `done` wyłącznie po faktycznym zakończeniu zadania.
4. **Wpis przy każdym commicie.** Na końcu pliku (nigdy nie modyfikując wcześniejszych wpisów) dopisz wpis o długości 2–5 linii zawierający:
   - datę,
   - co obejmuje ten commit,
   - decyzje podjęte lub pułapki napotkane po drodze,
   - co zostało do zrobienia.
   - Wpis przygotuj **przed commitem** i dołącz go do **tego samego commita**, którego dotyczy — nigdy nie odkładaj tego do końca sesji i nie zbieraj wpisów "zbiorczo" po czasie.
5. **Wznowienie / przejęcie zadania.** Przed kontynuowaniem pracy nad istniejącym zadaniem przeczytaj cały dotychczasowy dziennik w `.ai/runs/...` i kontynuuj zapisy w tym samym pliku.

### `.ai/lessons.md` i `.ai/lessons/` — wnioski i usprawnienia

- `.ai/lessons/slug.md` — pojedyncza notatka z wnioskiem, ustaleniem lub usprawnieniem (np. po naprawieniu nietrywialnego błędu, odkryciu pułapki w OpenSCAD, znalezieniu lepszego sposobu modelowania). Notatka ma być konkretna i zwięzła: co się stało, co było przyczyną, co zrobić inaczej następnym razem.
- `.ai/lessons.md` — jednoliniowy indeks wszystkich wpisów z `.ai/lessons/`, z linkiem do każdego.
- Zapisuj wniosek **w momencie jego odkrycia** (po naprawie błędu, po nietrywialnej decyzji, po czymś, co warto zapamiętać na przyszłość) — nie czekaj do końca zadania.
- Przed rozpoczęciem nietrywialnego zadania przeszukaj `.ai/lessons.md`, czy nie dotyczy go już jakiś zapisany wniosek.

## Planowanie, weryfikacja i wnioski (wskazówki Borisa Cherny'ego)

Trzy zasady z [10 tips from Boris Cherny](https://ykdojo.github.io/claude-code-tips/content/boris-claude-code-tips), dopasowane do istniejącego przepływu:

- **Planowanie złożonych zadań.** Zanim zaczniesz implementację złożonego zadania, przygotuj plan w specyfikacji mebla (`<nazwa_mebla>/<nazwa_mebla>.md`) — dopiero potem przechodź do kodu. Jeśli w trakcie pracy plan się rozjeżdża z rzeczywistością, wróć i zaktualizuj specyfikację, zamiast przepychać się przez problem w kodzie na siłę. Dla podzadań wymagających dużej ilości niezależnej pracy rozważ subagentów, żeby nie zaśmiecać głównego kontekstu.
- **Weryfikacja zmian.** Przed commitem/zakończeniem zadania skrytykuj własne rozwiązanie jak recenzent: czy to naprawdę poprawne i czyste rozwiązanie problemu, czy tylko prowizorka, która "działa"? Jeśli to prowizorka — przepisz na czystsze rozwiązanie, zamiast łatać dalej.
- **Wnioski po poprawkach.** Oprócz zapisu w `.ai/lessons/` (patrz wyżej), jeśli poprawka albo korekta od użytkownika wynika z błędnego sposobu pracy, a nie tylko błędu w konkretnym pliku — dopisz trwałą regułę bezpośrednio do `AGENTS.md`/`CLAUDE.md`, żeby ten błąd się nie powtórzył w kolejnych zadaniach.

## Podsumowanie obowiązków agenta

- Zaczynasz zadanie dotyczące mebla → ustal, w której fazie jest (analiza / model OpenSCAD / rzuty i formatki); nie przechodź do modelu, zanim faza analizy nie jest zamknięta specyfikacją z wymiarami i schematem `spec/preview.png` wygenerowanym przez `spec/szkic.py` (skill `szkic-mebla`).
- Mebel z szufladami → w fazie analizy ustal klasę okuć szuflad (premium Blum: kuchnia i miejsca intensywnie używane; standard GTV: pokój, łazienka, wiatrołap itp.) i zapisz ją w specyfikacji.
- Mebel z frontami → w fazie analizy zapytaj, jaki ma być front (gładki laminat, gładki MDF, frezowany MDF, inny), i zapisz to w specyfikacji; dla frezowanego domyślnie podwójny frez 6 cm ("Standardy frontów" pkt 4).
- Każda iteracja analizy → zaktualizuj `spec/szkic.py` i wygeneruj ponownie `spec/szkic.html` (commitowany) i pokaż jego kopię w `$CEZ_ARTIFACTS_DIR/<nazwa_mebla>-szkic.html`.
- Zaczynasz zadanie → sprawdź, czy w katalogu mebla istnieje `<nazwa_mebla>.md`; jeśli zadanie jest kontynuacją, znajdź i przeczytaj istniejący plik w `.ai/runs/`.
- Pierwszy commit zadania → utwórz `.ai/runs/YYYY-MM-DD-slug.md` z nagłówkiem (cel, link do spec, `Status: in-progress`).
- Każdy kolejny commit → dopisz 2–5-liniowy wpis do tego samego pliku, w tym samym commicie co zmiany kodu.
- Zakończenie zadania → ustaw `Status: done` w nagłówku.
- Napotkany nietrywialny błąd, pułapka lub usprawnienie → zapisz notatkę w `.ai/lessons/` i dodaj wpis do `.ai/lessons.md`.
