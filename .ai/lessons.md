# Lessons

Ten plik jest skróconym indeksem wniosków zapisanych w `.ai/lessons/`. Każdy wpis to jedna linia z linkiem do pełnej notatki.

Zasady prowadzenia tego pliku i katalogu `.ai/lessons/` opisane są w `AGENTS.md` / `CLAUDE.md` (sekcja "Lessons").

## Indeks

<!-- Dodawaj nowe wpisy na końcu listy, w formacie:
- YYYY-MM-DD — krótki opis wniosku → [lessons/slug.md](lessons/slug.md)
-->
- 2026-11-30 — cokół rysowany jako lity klocek zamiast płyty 18mm na kant → [lessons/cokol-plyta-nie-lity-klocek.md](lessons/cokol-plyta-nie-lity-klocek.md)
- 2026-11-30 — render OpenSCAD bez X (xvfb-run) i mirror lewo-prawo widoku z przodu → [lessons/openscad-render-bez-x-i-mirror.md](lessons/openscad-render-bez-x-i-mirror.md)
- 2026-12-02 — dlaczego "lewo/prawo" ze specyfikacji trzeba mapować na X w odwrotnej kolejności dla kamery "obserwator w pokoju" → [lessons/openscad-x-lewo-prawo-kamera.md](lessons/openscad-x-lewo-prawo-kamera.md)
- 2026-12-02 — dla mebla z dostępem "z boku" tył to strona naprzeciw otwarcia, nie strona przy prawdziwej ścianie tylnej pomieszczenia → [lessons/regal-obrocony-bokiem-tyl-vs-bok.md](lessons/regal-obrocony-bokiem-tyl-vs-bok.md)
- 2026-12-02 — skrzynia otwierana od góry potrzebuje 4 ścianek (dno/wieniec + 2 boki + przód) + tył HDF, nie 3 → [lessons/skrzynia-brakujaca-sciana-przednia.md](lessons/skrzynia-brakujaca-sciana-przednia.md)
- 2026-12-02 — element pod skosem trzeba sprawdzić na całym jego rzucie (zwłaszcza na najdalszym brzegu), nie tylko przy ścianie → [lessons/skos-sufitu-sprawdzic-na-calym-rzucie-elementu.md](lessons/skos-sufitu-sprawdzic-na-calym-rzucie-elementu.md)
- 2026-12-17 — korpus pod sam sufit: przekątna boku SAMEGO korpusu (bez cokołu) vs wysokość pomieszczenia, plus podniesienie na cokół → [lessons/korpus-pod-sufit-przekatna-przy-stawianiu.md](lessons/korpus-pod-sufit-przekatna-przy-stawianiu.md)
- 2026-12-17 — OpenSCAD w Dockerze (brak openscad/EGL na maszynie): uruchamiać z `docker run --init`, bo xvfb-run jako PID 1 wisi (od 2026-12-17 OpenSCAD jest natywnie, Docker niepotrzebny) → [lessons/openscad-docker-init-xvfb.md](lessons/openscad-docker-init-xvfb.md)
- 2026-12-17 — ogrzewanie podłogowe: zapytaj o podłogę na starcie; nóżki ~10 cm zmieniają siatkę wysokości (segregator = 34–35 w świetle); szczelina 2 cm za tyłem maskowana bokami do ściany i cofniętym HDF → [lessons/ogrzewanie-podlogowe-nozki-i-szczelina-za-tylem.md](lessons/ogrzewanie-podlogowe-nozki-i-szczelina-za-tylem.md)
- 2026-12-17 — pełna płyta sufitu w otoczeniu zasłania mebel w rzucie z góry; rysuj sufit jako ramkę przy ścianach → [lessons/sufit-otoczenia-zaslania-rzut-z-gory.md](lessons/sufit-otoczenia-zaslania-rzut-z-gory.md)
- 2026-12-18 — szafka wisząca ma wieńce wpuszczone między boki (ciężar wisi na bokach), odwrotnie niż stojąca → [lessons/szafka-wiszaca-wience-miedzy-bokami.md](lessons/szafka-wiszaca-wience-miedzy-bokami.md)
- 2026-12-19 — moduł bez boku/tyłu albo z drzwiami narożnymi: wypisz ścianki nośne w każdej strefie wysokości, zanim pokażesz koncepcję → [lessons/konstrukcja-sciezka-obciazenia-przy-brakujacych-scianach.md](lessons/konstrukcja-sciezka-obciazenia-przy-brakujacych-scianach.md)
- 2026-12-20 — mebel chowający element otoczenia: światło wewnętrzne (wymiar − płyty) ≥ element + luz, jako assert() w .scad → [lessons/maskownica-swiatlo-wewnetrzne-vs-element-otoczenia.md](lessons/maskownica-swiatlo-wewnetrzne-vs-element-otoczenia.md)
- 2026-12-18 — okleina zawsze jawnie w `.scad` (`plyta(okleina=...)`, domyślnie 4 krawędzie), skill nie wylicza jej z geometrii → [lessons/okleina-jawnie-w-scad.md](lessons/okleina-jawnie-w-scad.md)
- 2026-12-21 — krawędź przy płytszym (niższym) sąsiednim module jest częściowo widoczna, więc okleja się ją w całości → [lessons/okleina-konce-przy-plytszym-sasiedzie.md](lessons/okleina-konce-przy-plytszym-sasiedzie.md)
- 2026-12-21 — zewnętrzny `color()` przykrywa kolory wewnątrz modułu; moduł wielokolorowy (szuflada: płyta + okucia) dostaje parametr `kolor` → [lessons/openscad-zewnetrzny-color-przykrywa.md](lessons/openscad-zewnetrzny-color-przykrywa.md)
- 2026-12-23 — płyta przycięta `intersection()` (front pod skos) w podglądzie wygląda jak pełny prostokąt; owiń w `render()` i opisz kształt w nazwie formatki → [lessons/openscad-intersection-w-podgladzie-render.md](lessons/openscad-intersection-w-podgladzie-render.md)
- 2026-12-28 — drzwiczki maskujące nad istniejącymi drzwiczkami z zawiasem po tej samej stronie blokują ich otwarcie; rysuj rzut obu otwartych, klapa opadająca omija kolizję → [lessons/maskownica-drzwiczek-zawias-po-tej-samej-stronie.md](lessons/maskownica-drzwiczek-zawias-po-tej-samej-stronie.md)
- 2026-12-28 — klapa wpuszczana: szczelina tylko przy krawędzi naprzeciw zawiasu (luz na obrót); nie ruszaj przy tym półek ani zapasów → [lessons/klapa-wpuszczana-szczeliny-tylko-gdzie-krawedz-sie-rusza.md](lessons/klapa-wpuszczana-szczeliny-tylko-gdzie-krawedz-sie-rusza.md)
