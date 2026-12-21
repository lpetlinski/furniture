# Duża garderoba: specyfikacja, szkic i rendery z istniejącego modelu

- Cel: na podstawie istniejącego `duza_garderoba/duza_garderoba.scad` spisać specyfikację, zrobić szkic z kompletem wymiarów (`spec/szkic.py` → `szkic.html`, `preview.png`) i rendery.
- Specyfikacja: [duza_garderoba/duza_garderoba.md](../../duza_garderoba/duza_garderoba.md)
- Status: done

## 2026-12-21
- Spec spisana wstecznie z modelu: ściana A (regał przy kominie, moduł z drążkiem + nadstawka pod skosem) i ściana B (biurko, półki nad biurkiem, szafa 165 × 279).
- Szkic: dwie ściany, widok z przodu, rzut z góry, przekrój boczny ściany B, łańcuchy wymiarów, wymiary w świetle i luzy pod skosem liczone w skrypcie.
- .scad: dodano tylko `POKAZ_OTOCZENIE`/`POKAZ_FRONTY` i szary kolor otoczenia dla skilla render-mebla (front w -Y → `--przod=-Y`). Rendery 01–36.
- Do decyzji użytkownika (spec, sekcja 5): luz 0 płyty górnej przy ściance kolankowej, brak tyłów HDF, przegrody nie w osi, wzajemne położenie ścian A i B.
