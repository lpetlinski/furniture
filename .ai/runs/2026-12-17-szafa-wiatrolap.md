# Szafa w wiatrołapie

- Cel: zaprojektować szafę do wnęki w wiatrołapie (167 × 101 × 275) — faza analizy: specyfikacja + schemat, potem model OpenSCAD i formatki.
- Specyfikacja mebla: [szafa_wiatrolap/szafa_wiatrolap.md](../../szafa_wiatrolap/szafa_wiatrolap.md)
- Status: in-progress

## 2026-12-17

Spisane ustalenia użytkownika do `szafa_wiatrolap.md` (z oznaczeniem ustalone/propozycja/do decyzji) i narysowany `spec/preview.png` (front, przekrój, widok z góry, wnętrze prawej sekcji). Brak matplotlib/rsvg/openscad na maszynie — schemat generowany skryptem node + @resvg/resvg-js (`spec/preview.js`). Nowe propozycje: głębokość 60 z frontem, cokół 8, podział korpusu na moduł 0–205 + nadstawkę 205–275 (korpusu 273 × 58 nie da się postawić pod sufitem 275). Do zrobienia: potwierdzenie otwartych punktów, potem model `.scad`.
