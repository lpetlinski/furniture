# Szuflady Blum w szafa_wiatrolap i polki_pokoj

- Cel: przenieść szuflady w `szafa_wiatrolap` i `polki_pokoj` na standard szuflad Blum (`AGENTS.md`, "Standardy szuflad"; `libs/szuflady_blum.md`): `szuflada()` z `libs/szuflada.scad` zamiast ręcznych skrzynek z płyty 16 mm na prowadnicach kulkowych.
- Specyfikacje: [`szafa_wiatrolap/szafa_wiatrolap.md`](../../szafa_wiatrolap/szafa_wiatrolap.md), [`polki_pokoj/polki_pokoj.md`](../../polki_pokoj/polki_pokoj.md)
- Status: done

## Dziennik

- 2026-12-22: obie szafy na TANDEMBOX antaro C, BLUMOTION. szafa_wiatrolap: 6 szt., NL 550 (korpus 57,9), wysokość z `szuflada_max_wys()` dla połowy pasa 9,8–48,2. polki_pokoj: 3 szt., NL 350 (37,7 do HDF), C wybrane ręcznie (D mieści się z zapasem tylko 0,7 mm). Formatkami szuflad są tylko dna 16 mm. Odświeżone: specyfikacje, szkice + preview.png, formatki (csv/md, ręczna tabela skrzynek w szafie), okucia i koszt orientacyjny (ceny kompletów TANDEMBOX szacunkowe, 380/360 zł), rendery.
  Pułapka: `szuflada()` nie może być w `color()` (okucia tracą kolor), więc w polki_pokoj szuflady są osobnym modułem poza `color("Sienna")` frontów.
