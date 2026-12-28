# Wnęka pod schodami

Cel: zaprojektować zabudowę wnęki pod schodami w pokoju (szafa za drzwiami na sprzęt do sprzątania, dwie skrzynie otwierane od góry z siedziskiem do czytania, regał obrócony bokiem).

Specyfikacja: [`wneka_pod_schodami/wneka_pod_schodami.md`](../../wneka_pod_schodami/wneka_pod_schodami.md)

Status: in-progress

## Wpisy

### 2026-11-30

Zapisano specyfikację fazy analizy na podstawie wymiarów wnęki, przebiegu dyskusji i rysunku koncepcyjnego przesłanego przez użytkownika (`wneka_pod_schodami-szkic.png`). Potwierdzono z użytkownikiem cztery otwarte punkty: szerokość regału (45 cm), układ półek (5 równych, ~44 cm), wysokość siedziska (45 cm z cokołem), umiejscowienie kratek wentylacyjnych (tylko front). Faza analizy zamknięta — kolejny krok to model OpenSCAD.

### 2026-11-30 (2)

Brakował wymagany `spec/preview.png` — istniejący rysunek koncepcyjny (`wneka_pod_schodami-szkic.png`) leżał w katalogu głównym mebla pod inną nazwą. Jego treść jest zgodna z ostatecznymi ustaleniami (sekcja 3–5 specyfikacji), więc przeniesiono go bez zmian na `spec/preview.png` i zaktualizowano odnośnik w `wneka_pod_schodami.md`. Faza analizy pozostaje zamknięta.

### 2026-11-30 (3)

Użytkownik zgłosił problem: regał miał dostęp tylko z boku, więc najniższa półka (chemia) przy podłodze byłaby trudna do sięgnięcia. Po dyskusji (regał vs. osobna skrzynia) ustalono: regał nie ma własnego dna/cokołu, lecz stoi na skrzyni 2 — jej wnętrze ciągnie się dalej pod regał (bez trzeciej, osobnej skrzyni/wieka), dostęp przez istniejące wieko skrzyni 2 (sięganie w głąb); w tej głębszej części mieszczą się krzesła składane, nie chemia (ta zostaje w szafie). Nad skrzynią 2 zostają 4 (nie 5) równe półki po ok. 45,75 cm. Zaktualizowano `wneka_pod_schodami.md` (sekcje 2–6) i wygenerowano nowy `spec/preview.png` (front/góra/przekrój regału) odzwierciedlający ten układ — wygenerowany skryptem SVG→PNG (ImageMagick + DejaVu Sans), nie zapisany w repo. Faza analizy zamknięta ponownie.

### 2026-11-30 (4)

Faza 2: utworzono `wneka_pod_schodami.scad` (ograniczenia otoczenia: ściany, sufit skośny, adnotacja zasięgu drzwi; moduły szafy, skrzyń, regału, cokołu z kratkami, siedziska — wszystkie formatki przez `plyta()` z `libs/plyta.scad`). Interpretacja "regał obrócony bokiem, dostęp z boku": front regału (strona pokoju) i prawy bok (przy ścianie) są zamknięte, lewy bok (przy skrzyni 2) jest otwarty — to jedyna strona z panelem pominiętym; wymaga potwierdzenia z użytkownikiem przy przeglądzie rzutów. Po pierwszym szkicu poprawiono błąd: cokół był rysowany jako lity klocek 8×8cm (nie formatka) — przebudowany na płytę 18mm stojącą na kant, wsuniętą 3cm od frontu. Zweryfikowano geometrię renderami OpenSCAD (`xvfb-run openscad`, bez środowiska X) w widoku ortho z przodu i z boku regału — wymiary i otwarta strona regału zgodne ze specyfikacją. Zapisano `render/wneka_pod_schodami-01.png` (widok ogólny z otoczeniem) i `-02.png` (detal regału z otwartym bokiem).

### 2026-12-02

Przegląd `.scad` przez użytkownika wykrył 6 błędów: (1) cały układ odbity lewo-prawo względem specyfikacji — przyczyna: kamera "obserwator w pokoju" ma `prawo-na-ekranie = -X`, a model przypisywał X rosnąco zgodnie z kolejnością z tabeli specyfikacji (szafa=lewa=X niskie), co przy tej kamerze renderuje się odwrotnie; (2)-(3) po poprawieniu (1) okazało się, że bez przesunięcia o `+T` formatek regału (tył/front/półki) względem strony z panelem, panel ściany i otwarty bok zamieniają się miejscami — poprawione; (4) wieniec górny szafy był wcięty między ścianki boczne (nie sięgał ściany lewej) — zmieniony na pełną szerokość; (5) ścianki boczne szafy/skrzyń stały bezpośrednio na cokole (dno wcięte między nimi, nie pod nimi) — dodano pełnowymiarowy wieniec dolny, ścianki stoją na nim; (6) płyta HDF tyłu była dopasowana flush (zero zakładki) do ścianek i wieńców — dodano zakładkę 3/4×T przez nowy moduł `plyta_hdf_tyl()`. Cały plik `wneka_pod_schodami.scad` przepisany; poprawność zweryfikowana przez odczyt `echo()` z `plyta()` dla każdej formatki (porównanie z ręcznym przeliczeniem) oraz renderami (`render/-01.png`, `-02.png`, zastąpione). Dodano uwagę konstrukcyjną o wieńcach/zakładce HDF do `wneka_pod_schodami.md` (sekcja 4) oraz dwie trwałe reguły do `AGENTS.md`/`CLAUDE.md` (oś X vs. kamera; wieńce dolne/górne + zakładka HDF) i nowy wniosek `.ai/lessons/openscad-x-lewo-prawo-kamera.md`. Do zrobienia: faza 3 (lista formatek `formatki.md`) wciąż nie istnieje.

### 2026-12-02 (2)

Użytkownik zgłosił, że poprawka (3) z poprzedniego wpisu była tylko połowiczna: grubości T/TB były przypisane do dobrych *geometrycznie* paneli (bok=18mm, tył=3mm), ale do ZŁYCH paneli *funkcjonalnie* — regał jest "obrócony bokiem" (otwarcie w stronę skrzyń, czyli w osi X, nie w stronę pokoju jak reszta mebli w osi Y), więc jego funkcjonalny "tył" to strona NAPRZECIW otwarcia (X niskie, przy ścianie), a obie ścianki w osi Y (przy ścianie tylnej pomieszczenia i zwrócona do pokoju) są funkcjonalnie jego BOKAMI. Moduł `regal_korpus()` mechanicznie skopiował przypisanie "tył = Y niskie" z innych modułów (szafa/skrzynie, gdzie to się zgadza, bo ich otwarcie jest w +Y) — stąd błąd. Przepisano moduł: tył (HDF 3mm, zakładka 3/4T) teraz przy X niskie, dwie ścianki boczne (18mm, pełne wymiary) w osi Y, półki zwężone o grubość obu ścianek bocznych (Y, nie X). Zweryfikowano przez `echo()` (183.9×104.1×0.3 dla tyłu, 181.2×45×1.8 dla ścianek, 101.4×45×1.8 dla półek) oraz renderem z osobnymi kolorami per panel (debug, nie commitowany) — backdrop widoczny od strony skrzyń jest teraz czerwony/HDF, nie żółty/18mm. Dodano trwałą regułę do `AGENTS.md` (pkt 8: tył = strona naprzeciw otwarcia) i wniosek `.ai/lessons/regal-obrocony-bokiem-tyl-vs-bok.md`. Rendery `-01`/`-02` zastąpione.

### 2026-12-02 (3)

Kolejna runda poprawek od użytkownika: (1) grubość tyłu HDF (3mm) nie była odjęta od głębokości korpusu — tył jest doklejony od zewnątrz (od strony ściany), więc wieńce/ścianki/wieko muszą być krótsze o tę grubość, żeby korpus+tył zmieściły się w dostępnej głębokości; dodano globalną stałą `D_KORP = D - TB` (dla szafy/skrzyń, oś Y) i analogiczne pomniejszenie `SZ_REGAL - TB` dla regału (jego tył jest w osi X, patrz poprzedni wpis o "obróconym bokiem"); (2) `skrzynka_box()` nie miała ścianki przedniej — dodano (front frezowany, patrz niżej); (3) wieka skrzyń pomniejszone o 5mm luzu z każdej strony (żeby nie obcierały o sąsiednie korpusy) i o 10cm głębokości z tyłu, gdzie zamiast wieka jest stała listwa pod zawiasy (`listwa_zawiasowa()` + `wieko()`, nowe moduły); (4) dodano `front_frezowany()` do `libs/plyta.scad` (podwójny frez w kształcie ramki ok. 10cm od krawędzi, difference() dwóch pierścieni `ramka_frezu()`) — zastosowany na froncie szafy, froncie skrzyń i widocznym boku regału. Zweryfikowano przez `echo()` z `plyta()` dla każdej formatki (np. wieko skrzyni 1: 94,7×65×1,8, dokładnie zgodne z 66−1 i 104,7−10) oraz renderem (`render/-01.png`, `-02.png` zastąpione, nowy `-03.png` — detal frontów skrzyń z frezem). Dodano trwałe reguły do `AGENTS.md` (pkt 9: grubość tyłu odejmować od głębokości korpusu; pkt 10: checklista 4 ścianek skrzynki) i wniosek `.ai/lessons/skrzynia-brakujaca-sciana-przednia.md`.

Druga część prośby — "zmień głębokość mebli tak, aby cały mebel... skończył się na równo ze skosem" — wymagała wyjaśnienia; zadano pytanie użytkownikowi (CEZ:ASK). Odpowiedź: to dwie niezależne rzeczy — (1) regał faktycznie przekracza dostępną wysokość skosu, trzeba to poprawić (nie głębokość, wysokość); (2) fronty szafy/skrzyń/regału mają kończyć się na tej samej głębokości Y (wspólna, płaska linia frontu), nie o fizyczne stykanie się ze skosem.

### 2026-12-02 (4)

Po odpowiedzi użytkownika zaimplementowano obie poprawki. (1) `H_REGAL` zmieniony z 228 na 225cm — przy otwartym/dalszym brzegu regału (X=45, licząc od ściany) skos sufitu daje tylko ok. 226,05cm (policzone z równania prostej skosu), więc 228cm kolidowało; 225cm zostawia ok. 1cm luzu i daje przy tym czystszy podział półek (4×45cm zamiast 4×45,75cm). (2) Front szafy (drzwi) przesunięty z Y=D (nakładany, protruding o T) na Y=D-T (wpuszczany, flush) — teraz kończy się na tej samej głębokości Y co front skrzyni i widoczny bok regału (obie te formatki już wcześniej były przy Y=D-T..D). Zweryfikowano renderem (`render/-01.png` — widać, że regał mieści się pod skosem; `-02.png`, `-03.png` zastąpione) oraz przeliczeniem wysokości skosu w Pythonie. Zaktualizowano `wneka_pod_schodami.md` (sekcje 3, 4, 5 — nowa wysokość regału i uzasadnienie, wspólna płaszczyzna frontów). Dodano trwałą regułę do `AGENTS.md` (pkt 11: sprawdzać skos na całym rzucie elementu) i wniosek `.ai/lessons/skos-sufitu-sprawdzic-na-calym-rzucie-elementu.md`.

Do zrobienia: faza 3 (`formatki.md`) wciąż nie istnieje.

### 2026-12-21

Uwagi użytkownika do `.scad`: (1) wieńce szafy wchodziły pod drzwi, (2) front skrzyń był ścianką korpusu, a wieka było widać od przodu, (3) front regału był ścianką korpusu. Teraz korpusy kończą się na `Y_FRONT = D - T` (`D_KORP = D - TB - T` = 102,9). Skrzynie mają zwykłą ściankę przednią, a regał zwykły bok od pokoju. Fronty frezowane (`skrzynie_fronty()`, `regal_front()`, drzwi szafy) są przykręcone do lica. Front skrzyni sięga do górnej płaszczyzny wieka, a wieka są cofnięte za niego. Nowy standard szczelin 4 mm: sekcja "Standardy frontów" w `AGENTS.md` i funkcje `szczelina_frontu()`/`front_zakres()` w `libs/plyta.scad` (dawne `LUZ_WIEKA` 5 mm usunięte). Fronty skrzyń i regału nie otwierają się, więc są rysowane poza `POKAZ_FRONTY` (reguła 12). Zweryfikowano przez echo `plyta()` (drzwi 53×132,1, fronty skrzyń 111,4/65,6×37, front regału 44,6×179,8, wieka 66,4/65,4×92,1) i komplet renderów 01–36. Dalej brak `formatki.md` (faza 3).

### 2026-12-23

Uwagi użytkownika do skrzyni 2: prawy brzeg wieka nie opierał się na niczym (wnętrze ciągnie się pod regał bez przegrody). Dodano `listwa_oporowa_wieka2()`: listwę 10 × 101,1 przykręconą od spodu do płyty stałej, wystającą 2 cm w stronę wieka. Dodano też `front_nad_regalem()`: gładki front z MDF lakierowanego (bez frezu) w trójkącie pod skosem. To `plyta()` przycięta `intersection()` do trapezu, owinięta w `render()` (bez tego podgląd pokazywał pełny prostokąt, zapisano wniosek). Nowe `H_SUFIT_PRAWA`, `sufit_z()`, `KAT_SKOSU` zastępują wpisane 255. Front regału u góry ma teraz szczelinę dzieloną (224,8). Odświeżono formatki i rendery 01–36, kamery skalibrowano od nowa (mebel jest wyższy). `spec/szkic.py` nie istnieje (mebel sprzed standardu), więc `preview.png` nie jest odświeżony.

### 2026-12-23 (2)

Utworzono `spec/szkic.py` (skill `szkic-mebla`) i wygenerowano z niego `spec/szkic.html` oraz nowy `spec/preview.png`. Stary obrazek (regał 228, bez frontów) powstał skryptem spoza repo. Szkic ma widok z przodu (fronty półprzezroczyste, trapezowy front nad regałem), przekrój boczny skrzyni 2 i powiększony detal A z listwą oporową pod wiekiem. Szkic przelicza X na konwencję obserwatora (x = W − X_scad), szczeliny liczy kopią `front_zakres()`. Po tym commicie: merge do main i push.

### 2026-12-28

Pomiar wnęki od użytkownika: 286,3 × 104,7, niska część 107,4 szer. × 140,3 wys., najwyżej 256 (wcześniej 285 × 105, 107 × 140,5, 255). Zaktualizowano `W`, `D`, `SZ_SZAFA`, `H_SZAFA`, `H_SUFIT_PRAWA` w `.scad` i `spec/szkic.py`. Szafa = cała niska część, regał zostaje 45, a skrzynia 1 bierze resztę (66,9, liczona z `W`, nie wpisana). Regał 225 mieści się pod skosem z luzem 1,9 (sufit przy otwartym boku 226,9). Odświeżono specyfikację, szkic, `preview.png`, formatki, koszt i rendery 01–36.
