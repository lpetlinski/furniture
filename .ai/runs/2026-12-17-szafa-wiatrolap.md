# Szafa w wiatrołapie

- Cel: zaprojektować szafę do wnęki w wiatrołapie (167 × 101 × 275) — faza analizy: specyfikacja + schemat, potem model OpenSCAD i formatki.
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
