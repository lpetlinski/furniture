# Półki w pokoju — kanał za plecami 1,6 cm

Cel: zmienić szczelinę (kanał powietrza/kabli) między ścianą a HDF w `polki_pokoj` z 2 cm na 1,6 cm.
Specyfikacja: [polki_pokoj/polki_pokoj.md](../../polki_pokoj/polki_pokoj.md)
Status: done

## 2026-12-29
- `SZCZ = 1.6` w `.scad`; szkic liczy kanał z parametru (`SZCZ`, `TB`, `GL_W = 30 + SZCZ + TB`), v11 → `szkic.html`, `preview.png`.
- Decyzja: boki modułów stojących zostają 40 (fronty dalej 41,8 od ściany), więc w środku jest 38,1 zamiast 37,7. Półki szafek wiszących zostają 30, więc szafki mają 31,9 zamiast 32,3. Szuflady dalej NL 350.
- Spec (pkt 13 i sekcje 3–5), formatki.md/csv i koszt (razem 3097 zł) oraz rendery odświeżone. Do sprawdzenia: czy zawieszki obsługują tył cofnięty o 1,6 cm.

## 2026-12-29 (2)
- Na życzenie użytkownika szafki wiszące wracają do 32,3 od ściany (`GL_W = 32.3`), a ich półki i wieńce górne są pogłębione do 30,4. Cofnięcie względem frontów znów ok. 9,5.
- Spec, szkic (`szkic.html`, `preview.png`), formatki.md/csv, koszt (razem 3102 zł) i rendery odświeżone.
