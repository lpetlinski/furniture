# Standard frezu frontów

Cel: ujednolicić frez we frontach frezowanych wszystkich mebli: podwójny frez-ramka 6 cm od krawędzi, jak w `wneka_pod_schodami`.
Specyfikacje: `polki_pokoj/polki_pokoj.md`, `szafa_wiatrolap/szafa_wiatrolap.md`, `wneka_pod_schodami/wneka_pod_schodami.md`.
Status: done

## 2026-12-28
- `libs/plyta.scad`: `frez_ramka()` = 6 jako domyślna `ramka` w `front_frezowany()` (podwójny już był domyślny). AGENTS.md: reguła 4 w "Standardach frontów" — rodzaj frontu ustala się z użytkownikiem w fazie analizy (nie każdy front jest frezowany); podwójny frez 6 cm to domyślny wzór frontu frezowanego, inny tylko gdy ustali go spec.
- `polki_pokoj` i `szafa_wiatrolap`: usunięte nadpisania (pojedynczy rowek 7 / 4,5 cm); `wneka_pod_schodami` przechodzi z 10 na 6 cm przez domyślną wartość. Specyfikacje, `spec/szkic.py` (obie linie frezu) → `szkic.html`, `preview.png`, rendery odświeżone.
- Formatki bez zmian (frez nie zmienia wymiarów; lista FORMATKA porównana z HEAD — identyczna). Lustro w `szafa_wiatrolap` (33 cm na kolumnie 53,5) dalej mieści się w wewnętrznej linii frezu (margines ok. 10 cm > 7 cm).
