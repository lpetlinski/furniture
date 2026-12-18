# Szafka wisząca: wieńce między bokami, nie boki na wieńcach

**Co się stało.** W `polki_pokoj.scad` szafki wiszące 4a–4c zbudowano tak jak stojące: wieniec dolny na całą szerokość, boki stojące na nim, wieniec górny leżący na bokach. Użytkownik poprawił, że w szafce wiszącej jest odwrotnie.

**Przyczyna.** Reguła 7 z `AGENTS.md` (boki stoją na wieńcu dolnym) wynika z tego, że ciężar mebla stojącego schodzi przez wieńce na cokół lub nóżki. Szafka wisząca wisi na bokach, bo to do nich montuje się zawieszki albo listwę nośną. Ciężar wieńców, półek i zawartości musi więc przejść na boki. Wieniec dolny wpuszczony między boki i przykręcony do nich jest podparty przez boki. Wieniec dolny, na którym stoją boki, ciągnąłby całe obciążenie na wkrętach w dół.

**Co robić.** Przed rozpisaniem korpusu ustal, gdzie idzie ciężar: na podłogę (stojący, boki na wieńcu dolnym) czy na mocowania ścienne (wiszący, wieńce między bokami na całą wysokość). W `polki_pokoj.scad` służy do tego parametr `wiszacy` w module `korpus()`.
