# Szafa w wiatrołapie

- Cel: zaprojektować szafę do wnęki w wiatrołapie (166,4 × 101 × 276,2; pierwotnie 167 × 275) — specyfikacja + schemat, model OpenSCAD, formatki i rzuty.
- Specyfikacja mebla: [szafa_wiatrolap/szafa_wiatrolap.md](../../szafa_wiatrolap/szafa_wiatrolap.md)
- Status: in-progress

## 2026-12-17

Spisane ustalenia użytkownika do `szafa_wiatrolap.md` (z oznaczeniem ustalone/propozycja/do decyzji) i narysowany `spec/preview.png` (front, przekrój, widok z góry, wnętrze prawej sekcji). Brak matplotlib/rsvg/openscad na maszynie — schemat generowany skryptem node + @resvg/resvg-js (`spec/preview.js`). Nowe propozycje: głębokość 60 z frontem, cokół 8, podział korpusu na moduł 0–205 + nadstawkę 205–275 (korpusu 273 × 58 nie da się postawić pod sufitem 275). Do zrobienia: potwierdzenie otwartych punktów, potem model `.scad`.

## 2026-12-17 (2)

Użytkownik potwierdził: głębokość 60 z frontem, widoczny cokół 8 (fronty szuflad 2 × ok. 21), podział korpusu na moduł 0–205 + nadstawkę, ramka frezu na szufladach 4–5 cm. Spec i `spec/preview.png` zaktualizowane. Pułapka: katalog tymczasowy z resvg został wyczyszczony między turami — trzeba go instalować od nowa (`NODE_PATH=.../node_modules node szafa_wiatrolap/spec/preview.js <out.png>`). Do zrobienia: propozycje z pkt 6 (zawiasy, LED, wentylacja, uchwyty) i decyzja o zamknięciu fazy analizy.

## 2026-12-17 (3)

Decyzje: zawiasy jak w propozycji (lewe z lewej, środkowe i prawe z prawej, ciche domykanie), wentylacja tylko w cokole, bez LED, uchwyty — pytanie otwarte. Zmiana układu: szafa wsunięta do tylnej ściany, a 41 cm wolnej wnęki zostaje przed frontami (wcześniej zakładałem odwrotnie). Uwaga dopisana do spec: drzwi 55,5 > 41, a skrajne drzwi przy ścianach bocznych otwierają się tylko do ok. 90°, więc potrzebna blenda. Spec i preview zaktualizowane. Do zrobienia: użytkownik wstrzymał model `.scad` — czekać na jego zgodę.

## 2026-12-17 (4)

Użytkownik zaakceptował, że otwarte drzwi wystają ok. 15 cm poza wnękę — wpisane do spec jako ustalone. Sprawa blendy (skrajne drzwi otwierają się tylko do ok. 90° przy ścianach bocznych) zostaje otwarta dla wykonawcy. Model `.scad` nadal wstrzymany do zgody użytkownika.

## 2026-12-17 (5)

Faza 2: `szafa_wiatrolap.scad` (3 kolumny × moduł dolny 8–205 + nadstawka 205–274,5, cokół z wentylacją, półki, drążki, skrzynki szuflad, fronty z pojedynczym frezem, lustro w kieszeni), `formatki.md` (z echo `plyta()`), `render.txt` + 36 rzutów. W `libs/plyta.scad` nowy parametr `podwojny` w `front_frezowany()` (domyślnie jak dotąd). OpenSCAD tylko w Dockerze; pułapka: `xvfb-run` jako PID 1 wisi, potrzebne `docker run --init` (wniosek w lessons; po drodze dwie błędne hipotezy, cofnięte). Sufit w otoczeniu jako obrys, bo płyta zasłaniała rzut z góry. Otwarte: blenda, uchwyty, punkty z pkt 7 specyfikacji.

## 2026-12-17 (6)

Na prośbę użytkownika strefa wieszaków sekcji lewej i środkowej jest wspólna: w module dolnym jeden korpus wieszakowy (110,7 szer.) + osobny korpus prawy; jeden drążek ok. 107 ze wspornikiem środkowym. Przegroda środkowa tylko przy szufladach (prowadnice) i między półką 180 a wieńcem 205 (usztywnienie płyt o rozpiętości 107, przeniesienie styku nadstawek). Fronty i 3 nadstawki bez zmian. Spec, preview, formatki, rendery zaktualizowane.

## 2026-12-18

Naniesione ustalenia z wykonawcą (rysunek od użytkownika): blendy 3 cm przy obu ścianach i pod sufitem (kolumny frontów 53,7 zamiast 55,5, korpus do 272), korpus wieszakowy także w nadstawce, bez przegrody nad półką 180 i bez wspornika drążka (drążek owalny 30 × 15), w prawej sekcji 2 szuflady wewnętrzne 50–105 zamiast półki 80, z listwą dystansową po stronie zawiasów. Spec, preview, formatki, rendery zaktualizowane. Pułapka: wcześniejsze uzasadnienie podziału na moduły liczyło przekątną z cokołem — korpus 264 bez cokołu zmieściłby się (przekątna ok. 270); poprawione w spec i lessons, podział zostaje z powodów montażowych. Otwarte: uchwyty, drzwi górne (zawiasy/podnośniki).

## 2026-12-18 (2)

Użytkownik zapytał o listwę dystansową w prawej sekcji (dodaną przeze mnie, nie było jej na rysunku) — po wyjaśnieniu zdecydował: zostaje. W spec dopisane uzasadnienie (dolny zawias ok. 60 cm w strefie szuflad, kąt otwarcia drzwi przy ścianie ok. 90–100°). Model bez zmian.

## 2026-12-18 (3)

Ustalenia: drzwi górne otwierane do boku (zwykłe zawiasy, bez podnośników), w drzwiach normalne uchwyty. W modelu nowy moduł `uchwyty_drzwi()` (pionowe ok. 16 cm, 4 cm od krawędzi otwierania; położenie do potwierdzenia z wykonawcą), uchwyty szuflad wciąż otwarte. Gałąź przesunięta (ff) do `main` z nowymi zasadami szkicu (`spec/szkic.py`) — schemat tej szafy wciąż z `spec/preview.js`, migracja do decyzji użytkownika. Rendery już natywnym OpenSCAD.

## 2026-12-18 (4)

Uchwyty szuflad takie same jak w drzwiach (rozstaw 128 mm), poziomo na środku frontu, w polu wewnątrz ramki frezu — moduł `uchwyty_szuflad()`. Spec, formatki (12 uchwytów), preview i rendery zaktualizowane. Otwarte: tylko model uchwytów i dokładne położenie uchwytów drzwi (z wykonawcą).

## 2026-12-21

Schemat przeniesiony na nowe zasady szkicu: `spec/preview.js` (node + resvg) zastąpiony `spec/szkic.py` (Python stdlib, skill `szkic-mebla`), wygenerowane `spec/szkic.html` i `spec/preview.png` (rsvg-convert). Widoki: z przodu z frontami (x = 0 przy lewej ścianie, jak widzi obserwator), wnętrze bez frontów ze światłami liczonymi z poziomów półek, przekrój części wieszakowej, rzut z góry z łukami drzwi. Wymiary jak w modelu `.scad` (w tym szczelina frontów 3 mm — nowy standard 4 mm nie był migrowany). Model bez zmian.

## 2026-12-21 (2)

Szczeliny frontów wg standardu: w `.scad` zamiast stałej `SZCZ = 0.3` jest `front_zakres()` z `libs/plyta.scad` — 4 mm między frontami, pełne 4 mm od blend bocznych i górnej, dół szuflad dolnych "wolna" (równo z korpusem nad cofniętym cokołem). Fronty kolumn skrajnych są przez to o 2 mm węższe niż środkowej. Szkic (`front_zakres` w Pythonie), preview, spec, formatki (skill — sekcja generowana dopisana, ręczna tabela frontów uzgodniona) i 36 rzutów odświeżone. Do zrobienia: plik `.scad` nie ma jeszcze parametrów `okleina`/`material` w `plyta()` (lista generowana ma wszędzie 2/2 i fronty w tabeli płyty 18 mm).

## 2026-12-21 (3)

Na prośbę użytkownika w prawej sekcji usunięte 2 szuflady wewnętrzne (50–105) razem z listwą dystansową; zamiast nich wraca półka 80 (półki 50, 80, 105, 130, 155, 180, 240). Model, szkic + preview, spec, formatki (ręczna tabela i sekcja generowana) i 36 rzutów odświeżone. Otwarte jak wcześniej: okleina/materiał w `plyta()`.

## 2026-12-23

Na prośbę użytkownika usunięta rama cokołu (listwa tylna + 5 poprzeczek): korpusy dolne stoją na nóżkach kuchennych (10 szt.: narożniki obu korpusów + para pod przegrodą korpusu wieszakowego), od frontu zostaje tylko listwa cokołu z wentylacją, cofnięta 4 cm, na klipsach do nóżek. Nóżki w `.scad` jako okucie (`ECHO "OKUCIE"`, nie `plyta()`). Spec, szkic + preview, formatki i 36 rzutów odświeżone. Do sprawdzenia przy zakupie: nóżki z regulacją obejmującą 8 cm (typowe kuchenne zaczynają się od 10 cm — wtedy podnieść cokół i przeliczyć pas szuflad).

## 2026-12-23 (2)

Na prośbę użytkownika blendy boczne kończą się równo z dołem szafy (8 cm, dół korpusu i frontów szuflad) zamiast schodzić do podłogi (formatka 267 × 3 zamiast 275 × 3), a listwa cokołu idzie od ściany do ściany (167 zamiast 161, także pod blendami; końce przy ścianach bez okleiny). Model, szkic + preview, spec, formatki (ręczna tabela + sekcja generowana) i 36 rzutów odświeżone. Dolna krawędź blend jest teraz widoczna — lakierowana.

## 2026-12-28

Ponowny pomiar wnęki przez użytkownika: 166,4 × 276,2 (było 167 × 275), głębokość 101 bez zmian. W `.scad` i `spec/szkic.py` zmienione tylko `W` i `H`, reszta liczy się sama: kolumny frontów 53,47 (fronty 52,85 / 53,05), nadstawka 205–273,2 (drzwi górne 67,6), blendy 268,2 i 160,4, cokół 166,4, LW szuflad 50,8 / 49,9 (dalej AXIS PRO B, NL 550). Spec, szkic + preview, formatki + koszt i 36 rzutów odświeżone; kamery w `render.txt` bez zmian (różnica ok. 1 cm).

## 2026-12-28 (2)

Fronty szafy białe (MDF lakierowany mat) zamiast koloru ściany Dawn 01, decyzja użytkownika przy kolorystyce siedziska naprzeciw (wiatrolap_siedzisko: dąb + biała płyta na ścianie). Zmienione spec (sekcja 5) i legenda szkicu, szkic i preview wygenerowane ponownie. Model i formatki bez zmian (materiał MDF nie ma koloru w nazwie). Do ustalenia z lakiernią: odcień bieli dobrany do białej płyty siedziska.

## 2026-12-28 (3)

Na prośbę użytkownika usunięta blenda górna, szafa dosunięta do sufitu z luzem 0,5 (`LUZ_SUFIT`, `Z_GORA = H - LUZ_SUFIT` = 275,7). Nadstawki 205–275,7 (boki 67,1), drzwi górne 70,5 kończą się równo z korpusem (sąsiad "wolna", bo luz 5 mm ≥ szczelina 4 mm), blendy boczne 267,7 kończą się równo z frontami. Spec, szkic + preview, formatki + koszt i 36 rzutów odświeżone; kamery w `render.txt` bez zmian.
