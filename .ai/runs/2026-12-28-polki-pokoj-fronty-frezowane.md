# Półki w pokoju — fronty frezowane

Cel: zmienić fronty `polki_pokoj` na frezowane MDF lakierowany, tak jak w `szafa_wiatrolap` i `wneka_pod_schodami`.
Specyfikacja: [polki_pokoj/polki_pokoj.md](../../polki_pokoj/polki_pokoj.md)
Status: done

## 2026-12-28
- Drzwiczki i fronty szuflad: `front_frezowany()` (pojedynczy rowek, ramka 7 cm drzwi / 4,5 cm szuflady — wzór `szafa_wiatrolap`), `MDF lakierowany 18 mm`, bez okleiny. Blenda: gładki MDF lakierowany (jak blendy w `szafa_wiatrolap`), żeby nie odstawała kolorem.
- Zaktualizowane: spec (sekcja 5 + blenda), `spec/szkic.py` (frez-ramka, v9) → `szkic.html`, `preview.png`; formatki.md/csv i koszt (fronty z lakierni 450 zł/m² → razem ok. 3100 zł); rendery.
- Frez 3 mm jest ledwo widoczny na renderach OpenSCAD (tak samo w `szafa_wiatrolap`). Kolor lakieru do ustalenia z lakiernią.
