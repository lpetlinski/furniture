# Szuflady GTV (klasa standard) obok Blum (klasa premium)

- Cel: dodać GTV Modern Box PRO i GTV AXIS PRO do standardu szuflad i ustawić GTV jako domyślne (ostatecznie AXIS PRO, bez relingów); w fazie analizy ustalać klasę okuć szuflad (premium Blum: kuchnia i miejsca intensywnie używane; standard GTV: pokój, łazienka, wiatrołap itp.). Przenieść szafa_wiatrolap i polki_pokoj na GTV (koszt).
- Specyfikacja: brak (zadanie biblioteczne); przewodnik `libs/szuflady.md` (wcześniej `libs/szuflady_blum.md`), reguła `AGENTS.md`, "Standardy szuflad". Meble: `szafa_wiatrolap/szafa_wiatrolap.md`, `polki_pokoj/polki_pokoj.md`.
- Status: done

## Dziennik

- 2026-12-22: `libs/szuflada.scad`: systemy "modernbox" (domyślny, stalowe boki, formatką dno) i "axis" (prowadnice podszufladowe, skrzynka z płyty 16 mm: boki, przód, tył, dno, okleina górnych krawędzi), `szuflada_klasa()`, `szuflada_nazwa()`, domyślny napęd per klasa. Przewodnik przemianowany na `libs/szuflady.md` z sekcją "Klasa: premium czy standard". AGENTS.md: krok w fazie analizy i reguły 1–5 szuflad. szafa_wiatrolap i polki_pokoj na Modern Box PRO C (te same NL 550 / 350 i wysokości), odświeżone specyfikacje, szkice, preview, formatki, okucia i koszt.
  Pułapka: WebSearch i WebFetch zablokowane, więc wszystkie liczby GTV to założenia na wzór Blum (`[WERYFIKUJ GTV]`). Ceny kompletów GTV (150 / 140 zł) też szacunkowe.
  Do zrobienia: sprawdzić liczby GTV w karcie technicznej gtv.com.pl i poprawić sekcję "Dane systemów"; potem odświeżyć formatki obu mebli.
- 2026-12-22: weryfikacja GTV w kartach technicznych (Modern Box PRO: instrukcja s. 1–7 i katalog; AXIS PRO: karta 06/24 s. 1–11; źródła w `libs/szuflada.scad` i `libs/szuflady.md`). Założenia były w dużej części błędne: AXIS PRO to też system box (bok 14 mm, A 86 / B 120 / C 168 / D 200), nie prowadnice podszufladowe; oba systemy GTV mają tył z płyty 16 mm (formatka (LW − 87) × H), dno (LW − 75) × (NL − 24), wysokości Modern Box A 84 / B 135 / D 167 / C 199, min. miejsce w pionie z wymiarów montażowych (zastąpiło luz 1 cm), min. głębokość NL + 3 (MB) / NL + 10 (AXIS), szerokość szuflady ≤ NL.
  Szafa_wiatrolap: Modern Box PRO D, NL 550. Polki_pokoj: szuflada 74,9 > NL 35, więc wg decyzji użytkownika AXIS PRO C + synchronizator PB-AXISPRO-SYNCHRO-P2O (szuflada() dodaje go sama). Odświeżone specyfikacje, szkice, preview, formatki, okucia, koszt, rendery. Ceny GTV nieopublikowane — nadal szacunek.
  Do zrobienia: decyzja o merge do main; potwierdzić u sprzedawcy synchronizator przy cichym domyku.
- 2026-12-22: zmiana ustaleń: domyślnym systemem jest GTV AXIS PRO (użytkownik nie chce relingów), Modern Box PRO tylko na życzenie. `szuflada()` domyślnie "axis", przewodnik i AGENTS.md poprawione. szafa_wiatrolap na AXIS PRO B (bok 120, C się nie mieści w 19,2), NL 550; polki_pokoj bez zmian (AXIS PRO C + synchronizator). Odświeżone specyfikacje, szkice, preview, formatki, koszt, rendery. Merge do main i push.
