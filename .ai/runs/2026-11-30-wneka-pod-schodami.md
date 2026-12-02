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
