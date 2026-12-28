# Półki w pokoju

Cel: zaprojektować zabudowę ściany 287 × 275 z biurkiem. Składa się z kolumny na segregatory, wnęki na komputer z szafką pod spodem, wiszącej części górnej (książki, pudła) i półki nad istniejącą szafką.

Specyfikacja: [`polki_pokoj/polki_pokoj.md`](../../polki_pokoj/polki_pokoj.md)

Status: in-progress

## Wpisy

### 2026-12-17

Faza analizy, pierwsza iteracja. Zapisano dane wejściowe i roboczy układ we wspólnych liniach poziomych (0 / ~38 / 76,5 / ~114 / 150 / ~191 / ~231 / 272). Przeliczenie wejścia wykazało kilka sprzeczności: góra na 275 = sufit (mebla nie da się postawić), książki 3×25 + 2×33 nie mieszczą się w 125 cm, półka na 255 tuż pod górą, 8 + 50 + 27 = 85 > 80 we wnęce. Opisano je w sekcji 3 specyfikacji razem z propozycjami. Szkic widoku z przodu jest na razie tylko artefaktem HTML, bo w środowisku nie ma narzędzi do PNG (ImageMagick, Pillow, openscad). Do zrobienia: odpowiedzi na pytania z sekcji 5, a potem `spec/preview.png`.

### 2026-12-17 (2)

Wpisano odpowiedzi użytkownika: narożniki z obu stron (luz 0,5 przy każdej ścianie bocznej), podział mebla w pionie na moduł dolny do 150 i górny do 274, książki 4 × ~28,7, drzwiczki w kolumnie dolnej i szafce pod wnęką, głębokość części górnej 30, rezygnacja z półki na 95. Specyfikacja przepisana na 4 moduły ze wspólnymi liniami poziomymi. Generator szkicu przeniesiono do repo (`polki_pokoj/spec/szkic.py`), bo katalog tymczasowy został wyczyszczony. Do zrobienia: pomiar 135 cm i strona szyby, potem `spec/preview.png` i zamknięcie fazy analizy.

### 2026-12-17 (3)

Pomiar: do biurka 134, więc szafka pod wnęką ma 78,5, a przegrody modułu 4 są na 133,5 i 210. Szyba komputera po lewej, potwierdzone. Przez ogrzewanie podłogowe moduły stoją na nóżkach 10 bez osłony. Nóżki zabrały jedno piętro segregatorów, więc podział przeniesiono 150 → 160 (wariant A). Cała kolumna jest na segregatory, z drzwiczkami także w module 2. Odsunięcie 2 cm od ściany jest zamaskowane bokami 32 do ściany i HDF cofniętym o 2 cm; to świadome odstępstwo od reguły 7 (zakładka HDF na zewnątrz). Dopisano wniosek o ogrzewaniu podłogowym. Do zrobienia: `spec/preview.png` (brak narzędzi PNG) i zamknięcie fazy.

### 2026-12-17 (4)

Na prośbę użytkownika część wiszącą (moduł 4) podzielono na 3 osobne szafki 4a/4b/4c z własnymi bokami. Powody: półki mają być przykręcone wkrętami przez boki, a przy wspólnej przegrodzie i półkach na tej samej wysokości wkręty z obu stron kolidują; do tego szafka 231,5 × 114 w jednym kawałku jest trudna w montażu. Wspólna listwa nośna wyznacza jedną linię dla wszystkich trzech. W świetle: 74,9 / 72,9 / 72,9. Zaktualizowano spec i `spec/szkic.py`. Do zrobienia: `spec/preview.png`.

### 2026-12-17 (5)

Wygenerowano `spec/preview.png` z `spec/szkic.py`: skrypt zapisuje teraz także czyste SVG (rozszerzenie .svg), a konwersję robi `rsvg-convert -b white -z 1.5`. Poprawiono kadr: dodano tytuł i legendę w SVG, odsunięto rysunek od tytułu i poszerzono płótno, bo przekrój boczny był ucięty. Faza analizy zamknięta. Do zrobienia: faza 2, model `polki_pokoj.scad`.

### 2026-12-17 (6)

Faza 2: utworzono `polki_pokoj/polki_pokoj.scad`. Zawiera otoczenie (ściany, sufit, biurko, monitory, istniejącą szafkę, komputer), wspólny moduł `korpus()` dla modułów 1, 2, 3 i 4a–4c, osobne moduły frontów oraz przełączniki POKAZ_OTOCZENIE i POKAZ_FRONTY. X = 287 − x_spec, a render z przodu potwierdził kolumnę po lewej. HDF jest wpuszczony 2 cm od ściany, to świadome odstępstwo od reguły 7. Przy modelowaniu wyszło, że wspólna listwa nośna koliduje z bokami dochodzącymi do ściany. Rozwiązanie: wycięcia 2 × 10 w bokach szafek wiszących i wewnętrzne listwy montażowe; dopisano je do specyfikacji, razem z listwą maskującą 12 mm i blatem wysuniętym do lica drzwiczek. Formatki sprawdzono z echo `plyta()`, wszystkie mieszczą się w arkuszach. Do zrobienia: rzuty (render-mebla), potem faza 3 (`formatki.md`).

### 2026-12-17 (7)

Rzuty: skill render-mebla zdefiniował kamery w `polki_pokoj/render.txt` i wyrenderował 36 rzutów do `polki_pokoj/render/`. W pierwszym przebiegu pełna płyta sufitu zasłaniała mebel w rzucie z góry z otoczeniem. Sufit narysowano jako ramkę 5 cm przy ścianach, a rzuty wyrenderowano ponownie z tymi samymi kamerami. Dopisano wniosek do `.ai/lessons/`. Do zrobienia: przegląd rzutów przez użytkownika, potem faza 3 (`formatki.md`).

### 2026-12-18

Poprawka od użytkownika: w szafkach wiszących 4a–4c wieńce dolny i górny są teraz wpuszczone między boki i przykręcone do nich, a boki mają pełną wysokość 114. Mocowanie jest na bokach i to one niosą ciężar. W modułach stojących zostaje jak było: boki na wieńcu dolnym. `korpus()` ma parametr `wiszacy` zamiast `dno_do_sciany` i `wyciecie_listwy`. Formatki sprawdzone w echo: 6 boków 114 × 32, wieńce 74,9 i 72,9. Rzuty wyrenderowane ponownie. Reguła 7 w AGENTS.md uzupełniona o szafki wiszące, dodano wniosek. Do zrobienia: przegląd rzutów, faza 3.

### 2026-12-18 (2)

Poprawka wizualna od użytkownika: w kolumnie wieniec górny modułu 1 i wieniec dolny modułu 2 są teraz wpuszczone między boki, więc boki kolumny tworzą ciągłą linię przez podział na 160. Boki mają teraz 148,2 i 112,2, wieńce na styku 50,9. `korpus()` dostał parametry `dol_miedzy` i `gora_miedzy` (`wiszacy` włącza oba). Rzuty wyrenderowane ponownie, spec uzupełniona. Do zrobienia: przegląd, faza 3.

### 2026-12-18 (3)

Zmiany od użytkownika:
- Szafki wiszące mają półki 20 (boki 22,3 od ściany).
- Szafka pod wnęką: górny przedział (26,6) zamieniono na szufladę (prowadnice 25, skrzynka z płyty 16 mm).
- Drukarka (42,5 × 16/34 × 31/41) stoi w kolumnie za drzwiczkami. Decyzja użytkownika z 3 wariantów; pozostałe miejsca odpadły z powodu szerokości lub portów PC. Kolumna ma przez to boki 34 (w środku 31,7). Przedziały modułu 1: 34,5 / 34,5 / 37,5 (drukarka) / 34,5.

Zaktualizowano kolejno spec (pkt 2.10, tabele, sekcje 4–5), `spec/szkic.py` i `preview.png`, a potem model: parametr `gl` w `korpus()`, `polki_swiatla()` z `assert` sumy, fronty szuflady, drukarka w otoczeniu. Formatki sprawdzono w echo, rzuty wyrenderowano ponownie. Do zrobienia: przegląd, faza 3.

### 2026-12-18 (4)

Szafka pod wnęką (moduł 3) pogłębiona do 34, tak jak kolumna. Fronty modułów stojących są teraz w jednej linii (35,8 od ściany). W modelu jedna stała GL = 34 dla modułów 1–3 (usunięto GL_KOL). Szuflada dostała prowadnice 30 zamiast 25, bo wnętrze ma 31,7. Spec zaktualizowana; szkic bez zmian (przekrój i tak pokazywał kolumnę 34). Rzuty wyrenderowane ponownie. Do zrobienia: przegląd, faza 3.

### 2026-12-18 (5)

Drukarka z rozłożonym podajnikiem potrzebuje ok. 39. Użytkownik wybrał 40 cm głębokości modułów stojących (1, 2, 3); jeśli zabraknie miejsca, otworzy drzwiczki. W środku jest 37,7, fronty stoją 41,8 od ściany, szafki wiszące są cofnięte o ok. 19,5. Szuflada dostała prowadnice 35. Zmieniono stałą GL = 40, spec, `szkic.py` (przekrój: bok 40, zaznaczony podajnik) i `preview.png`. Rzuty wyrenderowane ponownie. Do zrobienia: przegląd, faza 3.

### 2026-12-18 (6)

Zmiany od użytkownika:
- Blenda 3 cm przy lewej ścianie (płyta 18 mm, 3 × 264, w płaszczyźnie drzwiczek), żeby drzwiczki kolumny otwierały się swobodnie. Kolumna ma przez to X 3–55 i szerokość 52 (48,4 w świetle, drukarka 42,5 się mieści).
- Szafka pod wnęką: zamiast drzwiczek i półki są 3 szuflady o równych frontach (ok. 21,6, skrzynki 72,3 × 35 × 15); segregatory są tylko w kolumnie.

W modelu dodano moduł `blenda()` (korpus), a `szuflada_skrzynka(z0, wys)` jest teraz sparametryzowana. Zaktualizowano spec, `szkic.py` i `preview.png`; formatki sprawdzono w echo, rzuty wyrenderowano ponownie. Do zrobienia: przegląd, faza 3.

### 2026-12-18 (7)

Na prośbę użytkownika scalono `main` do gałęzi zadania przed wypchnięciem: przyszła szafa w wiatrołapie i skill `szkic-mebla`. Konflikt był tylko w `.ai/lessons.md`; zostały wpisy z obu stron. Według nowej zasady z `AGENTS.md` dodano `polki_pokoj/spec/szkic.html`. `preview.png` wygenerowano ponownie skryptem skilla (`szkic_mebla.py polki_pokoj --preview`). Do zrobienia: faza 3 (`formatki.md`).

### 2026-12-18 (8)
- Szafki wiszące 4a–4c pogłębione: półki 30 (było 20), boki 32,3 od ściany (`GL_W = 30 + SZCZ + TB`); cofnięcie względem frontów stojących ok. 9,5.
- Zaktualizowane: spec, `spec/szkic.py` + `szkic.html` + `preview.png`, model, komplet renderów 01–36.
- Formatki z echo: boki 114×32,3 (6), wieńce dolne 74,9/72,9×32,3, półki i wieńce górne ×30; openscad bez WARN/ERROR.
- Do zrobienia: faza 3 (`formatki.md`).

### 2026-12-23
- Blat modułu 3 dochodzi do ściany (78,5 × 41,8, `korpus(..., gora_do_sciany = true)`), HDF kończy się pod nim. Usunięto wyjmowaną listwę maskującą za blatem; kable idą przez przepust w blacie.
- Szafki wiszące 4a–4c wiszą na ukrytych zawieszkach narożnych (wzór od użytkownika). Usunięto listwę nośną, wycięcia w bokach i listwy montażowe. Zawieszki i szyny (po jednej na szafkę w kanale za HDF, bo boki dochodzą do ściany) są rysowane jako okucia (`ECHO "OKUCIE"`).
- Odświeżone: spec (pkt 2.11, sekcje 3–6), szkic v7 + preview, formatki, koszt, rendery 01–36.
- Do potwierdzenia: nośność pary zawieszek dla 4a z książkami i skok regulacji przy 1 cm do sufitu.

### 2026-12-28
- Pomiar ściany: 286,4 × 277 (było 287 × 275), biurko 152,6 od prawej ściany, czyli 133,8 od lewej (było 134).
- Spec (pkt 1, nowy 2.12, sekcje 3–6) i szkic v8 przeliczone z zachowaniem luzów: góra 276 (1 cm do sufitu), moduł 2 i 4a–4c po 116, szafka pod wnęką 55–133,3 (78,3), szafki wiszące 55–133,3–209,6–285,9. `szkic.py` liczy położenie biurka, szafki i przegród z parametrów W, H i BIURKO_OD_P.
- Do zrobienia: przenieść nowe wymiary do `polki_pokoj.scad`, potem formatki, koszt i rendery.

### 2026-12-28 (2)
- Model: W = 286,4, H = 277, TOP = H − 1 (276). Biurko, istniejąca szafka i zakresy SZ3/W4A–W4C liczone z BIURKO_OD_P = 152,6 i luzu 0,5 (133,3 / 209,6 / 285,9), bez ręcznych liczb.
- Formatki (55 szt.), koszt (ok. 2464 zł), lista okuć (szyny 72,7/74,7, pręt synchronizatora 620 mm) i rendery 01–36 odświeżone; openscad bez WARN/ERROR. Kamery z render.txt nadal mieszczą mebel.
- Do zrobienia: potwierdzić nośność zawieszek dla 4a.
