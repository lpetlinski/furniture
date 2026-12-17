---
name: szkic-mebla
description: Tworzy i odświeża szkic poglądowy mebla z fazy analizy. Szkic generuje skrypt <mebel>/spec/szkic.py (czysty Python, HTML z osadzonym SVG): widok z przodu od strony pokoju, przekrój boczny, otoczenie przerywane, wymiary w cm liczone z parametrów. Po każdej iteracji zapisuje szkic w <mebel>/spec/szkic.html (w repo) i kopiuje go do artefaktów sesji, a przy zamknięciu fazy analizy (i po każdej późniejszej zmianie ustaleń) robi z niego <mebel>/spec/preview.png. Użyj w fazie analizy mebla, gdy trzeba pokazać albo odświeżyć szkic albo preview.png.
---

# Szkic poglądowy mebla

Argument: katalog mebla (np. `polki_pokoj`). Jeśli go nie podano, ustal z kontekstu rozmowy, o który mebel chodzi; jeśli nie da się, zapytaj.

Zasady, które szkic musi spełniać, są w `AGENTS.md` (faza analizy, punkt „Szkic poglądowy”). Ten skill to narzędzia do nich:

- `szablon_szkic.py`: szablon `spec/szkic.py` z gotowymi funkcjami (`plyta`, `drzwi`, `nozki`, `otoczenie`, `przedzialy`, `korpus`, `wymiar_poziomy`, `poziom`, przekrój `PR`/`PT`),
- `szkic_mebla.py`: uruchamia `spec/szkic.py`, zapisuje wynik w `spec/szkic.html`, kopiuje go do artefaktów i opcjonalnie robi `spec/preview.png`.

Uruchamiaj z korzenia repozytorium:

```
python3 .claude/skills/szkic-mebla/szkic_mebla.py <katalog_mebla>            # szkic -> <katalog_mebla>/spec/szkic.html + kopia w $CEZ_ARTIFACTS_DIR/<mebel>-szkic.html
python3 .claude/skills/szkic-mebla/szkic_mebla.py <katalog_mebla> --preview  # + <katalog_mebla>/spec/preview.png
```

## Przebieg

1. **Brak `spec/szkic.py`.** Skopiuj `szablon_szkic.py` do `<katalog_mebla>/spec/szkic.py` i przepisz sekcje PARAMETRY / OTOCZENIE / MEBEL / WYMIARY / PRZEKRÓJ według specyfikacji `<katalog_mebla>/<katalog_mebla>.md`. Wzorcowy, gotowy przykład to `polki_pokoj/spec/szkic.py`.
   - Parametry (wysokości, grubość płyty, liczba przedziałów, szerokości) wpisz raz na górze. Wymiary w świetle licz funkcjami (`przedzialy()`/`korpus()`), nigdy nie wpisuj ich ręcznie.
   - X rośnie w prawo tak, jak widzi obserwator w pokoju: x=0 to lewa ściana. To jest inna konwencja niż w OpenSCAD (patrz `AGENTS.md`, reguła 6), więc nie kopiuj X-ów z pliku `.scad` bez przeliczenia.
   - Przekrój boczny dodaj, gdy głębokość jest istotna (tył/HDF, szczeliny, drzwiczki, nóżki); w innym przypadku usuń tę sekcję.
2. **Każda iteracja analizy.** Zaktualizuj parametry w `spec/szkic.py` razem ze specyfikacją i uruchom `szkic_mebla.py <katalog>` (bez `--preview`). Szkic trafia do `spec/szkic.html` (commitowany razem ze `szkic.py` i specyfikacją), a kopia do `$CEZ_ARTIFACTS_DIR/<mebel>-szkic.html`, więc użytkownik widzi go od razu.
3. **Zamknięcie fazy analizy oraz każda zmiana ustaleń w fazie 2 lub 3.** Uruchom z `--preview` i zacommituj `spec/szkic.py`, `spec/szkic.html` i `spec/preview.png` razem ze specyfikacją. Obejrzyj PNG (Read): sprawdź, czy lewo i prawo się zgadzają, czy wymiary są czytelne i czy nic nie wychodzi poza kadr.

## Konwersja do PNG

Skrypt wycina z HTML element `<svg>` i wywołuje:

```
rsvg-convert --background-color=white -o <katalog>/spec/preview.png <szkic.svg>
```

Gdy `rsvg-convert` nie jest zainstalowany, skrypt kończy się kodem 2. **Nie pomijaj tego kroku i nie podmieniaj go innym obrazkiem.** Powiedz użytkownikowi, że brakuje narzędzia, i poproś o instalację (`sudo apt install librsvg2-bin`; na macOS `brew install librsvg`). W HTML-u szkicu używaj tylko encji XML (`&amp; &lt; &gt; &quot;`) albo znaków Unicode, bo encje tylko-HTML (`&nbsp;`) psują SVG. Skrypt to sprawdza i zgłasza.
