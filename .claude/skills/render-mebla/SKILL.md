---
name: render-mebla
description: Renderuje komplet rzutów mebla z jego pliku OpenSCAD do <mebel>/render/. Używa rzutów zdefiniowanych w <mebel>/render.txt, a gdy ich nie ma — najpierw je definiuje (6 rzutów ortogonalnych + 3 perspektywy, każdy z otoczeniem i bez, w dwóch seriach: z frontami i bez frontów; krawędzie widoczne; kamery skalibrowane tak, by mebel zajmował 90% kadru) i zapisuje w render.txt. Użyj, gdy użytkownik prosi o rendery/rzuty mebla albo o ich odświeżenie po zmianie modelu.
---

# Rendery mebla

Argument: katalog mebla (np. `wneka_pod_schodami`). Jeśli go nie podano, ustal z kontekstu rozmowy, o który mebel chodzi; jeśli nie da się — zapytaj.

Cała praca jest w skrypcie `render_mebla.py` obok tego pliku (sam Python 3, bez zależności). Uruchamiaj go z korzenia repozytorium:

```
python3 .claude/skills/render-mebla/render_mebla.py <katalog_mebla> [--plik X.scad] [--przod +Y]
```

## Przebieg

1. **Rzuty już zdefiniowane** (`<katalog_mebla>/render.txt` istnieje) → uruchom skrypt bez dodatkowych opcji. Wyrenderuje rzuty z `render.txt` do `<katalog_mebla>/render/` i na tym koniec. Nie zmieniaj `render.txt`.
2. **Rzuty niezdefiniowane** (brak `render.txt`) → przygotuj plik `.scad` (niżej) i uruchom skrypt. Sam zdefiniuje rzuty, zapisze je w `render.txt`, a potem je wyrenderuje. Na koniec obejrzyj (Read) przynajmniej rzut z przodu bez otoczenia i rzut z góry z otoczeniem: czy mebel nie jest odbity lewo-prawo, czy front jest tam, gdzie powinien.

### Przygotowanie pliku .scad (tylko przy definiowaniu)

- **Przełączniki otoczenia i frontów.** Skrypt renderuje wersje bez otoczenia przez `-D POKAZ_OTOCZENIE=false`, a bez frontów przez `-D POKAZ_FRONTY=false`. Jeśli plik nie ma tych zmiennych, dodaj je:
  ```
  POKAZ_OTOCZENIE = true;   // false = sam mebel, bez ścian/sufitu/adnotacji (renderowanie: -D POKAZ_OTOCZENIE=false)
  POKAZ_FRONTY = true;      // false = bez frontów, widać wnętrza korpusów (renderowanie: -D POKAZ_FRONTY=false)

  if (POKAZ_OTOCZENIE) sciany();
  ...korpusy...
  if (POKAZ_FRONTY) {
      ...fronty...
  }
  ```
  Do otoczenia należy wszystko, co nie jest meblem (ściany, podłoga, sufit, adnotacje typu zasięg drzwi). Jeśli jakiś element otoczenia jest rysowany poza `sciany()`, też go obejmij tym warunkiem — inaczej kalibracja kadru policzy go jako część mebla. Do frontów należy wszystko, co się otwiera albo zasłania wnętrze: drzwi, wieka, szuflady (a także to, co na nich leży, np. poduszka na wiekach). Stałe elementy korpusu (np. listwa zawiasowa, stała płyta, przednia ścianka skrzyni) zostają. Jeśli fronty są wymieszane z korpusem w jednym module, rozdziel je do osobnego modułu (to i tak wymóg `AGENTS.md`). To jedyne zmiany w `.scad`, jakie robi ten skill.
- **Plik.** Domyślnie `<katalog>/<katalog>.scad`, a gdy go nie ma — jedyny `.scad` w katalogu. Przy kilku plikach podaj `--plik`.
- **Front.** Domyślnie front mebla (strona pokoju) jest w kierunku `+Y`, zgodnie z konwencją repozytorium. Jeśli w danym pliku jest inaczej (sprawdź w specyfikacji i w `sciany()`), podaj `--przod -Y|+X|-X`.

## Jakie rzuty powstają

Pliki `render/<katalog>-NN.png` (1600×1200 px, z widocznymi krawędziami — `--view=edges`); opis każdego numeru jest w `render.txt`. Dwie serie z tymi samymi kamerami — 01–18 z frontami, 19–36 bez frontów:

| z frontami | bez frontów | rzut |
|----|----|------|
| 01–06 | 19–24 | ortogonalne z otoczeniem: przód, tył, lewa, prawa, góra, dół |
| 07–12 | 25–30 | te same ortogonalne bez otoczenia |
| 13–15 | 31–33 | perspektywy z otoczeniem: z przodu na wprost, 45° od lewej, 45° od prawej (oko na połowie wysokości mebla) |
| 16–18 | 34–36 | te same perspektywy bez otoczenia |

- "Lewa/prawa" to strony z punktu widzenia obserwatora stojącego przed frontem (przy froncie `+Y` lewa = `+X`, patrz `.ai/lessons/openscad-x-lewo-prawo-kamera.md`). Rzut z góry ma front na dole kadru, rzut z dołu — na górze; w obu lewa strona mebla jest po lewej, tak jak w rzucie z przodu.
- Kadrowanie: dla każdego kierunku skrypt renderuje sam mebel (bez otoczenia, z frontami) w małej rozdzielczości, mierzy obrys mebla w pikselach i poprawia odległość i środek kamery, aż mebel jest wyśrodkowany i zajmuje 90% (±1%) kadru w ograniczającym wymiarze (szerokość albo wysokość). Wersje z otoczeniem i bez frontów używają tej samej kamery, więc ściany mogą wychodzić poza kadr. W perspektywach oko stoi na połowie wysokości mebla i patrzy poziomo, więc wyśrodkowanie jest tylko w poziomie (w pionie mebel i tak jest symetryczny).

## Uwagi

- OpenSCAD: polecenie z `$OPENSCAD` (domyślnie `openscad`); bez `$DISPLAY`, gdy jest `xvfb-run`, skrypt sam go użyje (patrz `.ai/lessons/openscad-render-bez-x-i-mirror.md`). Rendery są w trybie preview (z kolorami), schemat kolorów `Cornfield`.
- Stary format `render.txt` (6 pól w wierszu, bez kolumny frontów) skrypt odrzuca z komunikatem — wtedy zdefiniuj rzuty od nowa (`--wymus-definicje`). Gdy wymiary mebla się zmienią, kamery z `render.txt` przestają pasować: usuń `render.txt` (albo użyj `--wymus-definicje`) i uruchom skill ponownie — ale tylko gdy użytkownik o to prosi albo rzuty wyraźnie nie mieszczą mebla.
- Skrypt nadpisuje pliki `render/<katalog>-NN.png` o tych samych numerach. Starsze rendery o innych numerach zostają — wspomnij o nich użytkownikowi, nie usuwaj ich sam.
- Na koniec podaj użytkownikowi listę wygenerowanych plików (wypisuje ją skrypt).
