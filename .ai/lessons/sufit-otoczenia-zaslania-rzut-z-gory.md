# Sufit w otoczeniu zasłania rzut z góry

**Co się stało.** W `polki_pokoj.scad` sufit był w `otoczenie()` pełną, półprzezroczystą płytą. W rzutach z góry z otoczeniem (render-mebla, 05 i 23) zasłaniał cały mebel, więc było widać tylko szarą płaszczyznę. Przezroczystość w trybie preview z `--view=edges` nie wystarcza.

**Co robić.** Sufit (i inne poziome ograniczenia nad meblem) rysuj jako ramkę kilka cm przy ścianach, np. `difference()` płyty sufitu i wewnętrznego prostokąta. Wysokość ograniczenia dalej jest widoczna w rzutach z boku i w perspektywie, a rzut z góry pokazuje mebel. Po pierwszym przebiegu render-mebla zawsze obejrzyj rzut z góry z otoczeniem.
