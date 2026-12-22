# Standard szuflad Blum (TANDEMBOX / MERIVOBOX)

- Cel: ustandaryzować szuflady. Domyślnie Blum TANDEMBOX antaro, MERIVOBOX gdy TANDEMBOX nie wystarcza (pierwotnie błędnie MOVENTO). Przewodnik wyboru, formatki, moduł `szuflada()` w `libs/` rysujący szufladę i wypisujący formatki przez `plyta()`.
- Specyfikacja: brak (zadanie biblioteczne); przewodnik: `libs/szuflady_blum.md`, reguła: `AGENTS.md`, "Standardy szuflad".
- Status: done

## Dziennik

- 2026-12-21: `libs/szuflada.scad` (`szuflada()`, `szuflada_nl()`, `tb_max_wys()`, dane systemów w jednym miejscu), `libs/szuflady_blum.md` (kiedy który system, formatki, użycie), sekcja "Standardy szuflad" w `AGENTS.md`. Sprawdzone testowym plikiem: echo FORMATKA/OKUCIE i render (TANDEMBOX M/C/D, wewnętrzna z cofnięciem, MOVENTO).
  Pułapka: zewnętrzny `color()` w OpenSCAD przykrywa kolory wewnątrz, więc kolor płyt jest parametrem `kolor`, a nie wywołaniem `color()` przez mebel.
  Do zrobienia: WebSearch i WebFetch były zablokowane, więc liczby Blum (`[WERYFIKUJ]`) trzeba sprawdzić w katalogu Blum. Istniejące meble (`szafa_wiatrolap`) nie są migrowane.
- 2026-12-21: korekta użytkownika: drugim systemem ma być MERIVOBOX, nie MOVENTO. `szuflada()` przepisana na wspólną implementację dla obu systemów box (stalowe boki i tył, formatką jest tylko dno), dane per system w tabelach funkcji. Dodane `szuflada_max_wys(system, miejsce)`. Przewodnik i AGENTS.md poprawione. Test: echo i render TANDEMBOX M/D oraz MERIVOBOX E/M wewnętrzna.
  Do zrobienia: liczby MERIVOBOX są najmniej pewne i trzeba je zweryfikować w dokumentacji Blum (wciąż brak sieci).
- 2026-12-22: weryfikacja liczb w katalogu Blum 2024-2025 (publications.blum.com, TANDEMBOX antaro s. 297–335, MERIVOBOX s. 251–289). Poprawki: dno przy tyle stalowym NL − 22 (nie − 24, to wartość dla tyłu z płyty); TANDEMBOX M 83,6 / K 115,6 / C 167 / D 199. MERIVOBOX w całości inaczej: wysokości N 85,5 / M 108 / K 146 / E 209, dno LW − 51, NL zależne od wysokości (do 600), 70 kg od NL 450.
  `szuflada_nle()`/`szuflada_nl()` biorą wysokość i nośność, a `szuflada()` sprawdza tę kombinację. Pułapka: katalog online podaje wymiary cięcia jako opisy rysunków, więc odczyt trzeba potwierdzić na rysunku przed zamówieniem. Luz nad skrzynką (1 cm) nadal z założenia.
  Status: zadanie zakończone; migracja istniejących mebli poza zakresem.
