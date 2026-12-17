# OpenSCAD w Dockerze: `docker run --init`, bo xvfb-run jako PID 1 wisi

> **Aktualizacja 2026-12-17 — Docker nie jest już potrzebny.** Na maszynie zainstalowano natywnie (`apt`): `openscad` (2021.01, ta sama wersja co w obrazie), `xvfb`, `xauth`, a do schematów `spec/preview.png` także `librsvg2-bin` (`rsvg-convert`), `imagemagick`, `fonts-dejavu`, oraz `python3-pip`, `python3-venv`, `pandoc`. Skill `render-mebla` działa bez ustawiania `$OPENSCAD` (sam użyje `xvfb-run`, gdy nie ma `$DISPLAY`); sprawdzone na `szafa_wiatrolap` — PNG z `xvfb-run -a openscad` w ok. 0,5 s, eksport STL ok. 2,7 s. Poniższa notatka zostaje jako opis pułapki na wypadek powrotu do Dockera (obraz `meble-openscad:local` nadal istnieje).

**Co się stało:** na maszynie (Ubuntu 26.04) nie było `openscad`, `xvfb-run` ani `libEGL`, a `sudo` wymagało hasła — OpenSCAD postawiony w Dockerze. Ręczne testy przez `docker run ... sh -c 'xvfb-run -a openscad ...'` działały, ale skill `render-mebla` (wywołuje `docker run ... xvfb-run -a openscad ...` bez powłoki) wisiał bez końca — raz na eksporcie STL, raz na PNG. Po drodze dwie błędne hipotezy: "wolny CGAL przez frezy" (eksport z frezami trwa ok. 4 s) i "xvfb-run psuje tylko STL" (wisiało też PNG).

**Przyczyna:** bez powłoki `xvfb-run` jest w kontenerze procesem PID 1, a jego synchronizacja z Xvfb opiera się na sygnale SIGUSR1 — jako PID 1 nie dochodzi do skutku i `xvfb-run` czeka w nieskończoność.

**Rozwiązanie:**
- Obraz: `Dockerfile` z `ubuntu:24.04` i `apt-get install openscad xvfb xauth`, budowany z `docker build --network=host` (bez tej flagi DNS w buildzie nie działa).
- Uruchamiać z `--init` (tini jako PID 1): `OPENSCAD="docker run --init --rm --user 1000:1000 -v $PWD:$PWD -v $TMPDIR:$TMPDIR -w $PWD meble-openscad:local xvfb-run -a openscad"`. `$TMPDIR` trzeba zamontować, bo tam skrypt skilla kładzie pliki tymczasowe.

**Na przyszłość:** gdy coś wisi albo "liczy się długo", najpierw zmierz dokładnie to samo wywołanie w izolacji i porównaj z działającym (tu: `sh -c` vs bez), zanim zmienisz model albo narzędzia pod hipotezę.
