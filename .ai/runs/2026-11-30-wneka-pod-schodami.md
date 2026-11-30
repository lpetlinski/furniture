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
