# Szuflady GTV (klasa standard) obok Blum (klasa premium)

- Cel: dodać GTV Modern Box PRO i GTV AXIS PRO do standardu szuflad i ustawić GTV jako domyślne; w fazie analizy ustalać klasę okuć szuflad (premium Blum: kuchnia i miejsca intensywnie używane; standard GTV: pokój, łazienka, wiatrołap itp.). Przenieść szafa_wiatrolap i polki_pokoj na GTV (koszt).
- Specyfikacja: brak (zadanie biblioteczne); przewodnik `libs/szuflady.md` (wcześniej `libs/szuflady_blum.md`), reguła `AGENTS.md`, "Standardy szuflad". Meble: `szafa_wiatrolap/szafa_wiatrolap.md`, `polki_pokoj/polki_pokoj.md`.
- Status: in-progress

## Dziennik

- 2026-12-22: `libs/szuflada.scad`: systemy "modernbox" (domyślny, stalowe boki, formatką dno) i "axis" (prowadnice podszufladowe, skrzynka z płyty 16 mm: boki, przód, tył, dno, okleina górnych krawędzi), `szuflada_klasa()`, `szuflada_nazwa()`, domyślny napęd per klasa. Przewodnik przemianowany na `libs/szuflady.md` z sekcją "Klasa: premium czy standard". AGENTS.md: krok w fazie analizy i reguły 1–5 szuflad. szafa_wiatrolap i polki_pokoj na Modern Box PRO C (te same NL 550 / 350 i wysokości), odświeżone specyfikacje, szkice, preview, formatki, okucia i koszt.
  Pułapka: WebSearch i WebFetch zablokowane, więc wszystkie liczby GTV to założenia na wzór Blum (`[WERYFIKUJ GTV]`). Ceny kompletów GTV (150 / 140 zł) też szacunkowe.
  Do zrobienia: sprawdzić liczby GTV w karcie technicznej gtv.com.pl i poprawić sekcję "Dane systemów"; potem odświeżyć formatki obu mebli.
