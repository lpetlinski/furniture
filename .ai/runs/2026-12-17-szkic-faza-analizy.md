# Szkic poglądowy w fazie analizy (spec/szkic.py) + skill szkic-mebla

- Cel: dopisać do `AGENTS.md` wymóg generowania szkicu poglądowego skryptem `spec/szkic.py` (Python stdlib → HTML z SVG), na wzór `polki_pokoj/spec/szkic.py` z brancha `cez/7f70f5bf`. Ustalić jedną komendę SVG → `spec/preview.png` i zrobić skill `szkic-mebla`, który tworzy i odświeża szkic.
- Specyfikacja mebla: nie dotyczy (zasady pracy i narzędzie)
- Status: done

## 2026-12-17

`AGENTS.md`: nowa podsekcja „Szkic poglądowy (faza analizy)” (generator, zawartość, obliczenia, artefakty, `preview.png`, aktualizacja), `spec/szkic.py` w drzewie katalogu i w „Nazewnictwie plików”, punkty w podsumowaniu obowiązków. Decyzja: konwersja przez `rsvg-convert` (librsvg2-bin), bo jest lekkie i renderuje SVG bez przeglądarki. Skrypt skilla wycina `<svg>` z HTML i sprawdza, czy jest poprawnym XML (encje typu `&nbsp;` psują konwersję).
Pułapka: na tej maszynie nie ma żadnego konwertera (rsvg-convert, ImageMagick, Chromium, Inkscape, cairosvg), więc konwersji do PNG nie dało się przetestować. Skrypt przy braku narzędzia kończy się kodem 2. Generowanie przetestowano na szablonie i na `polki_pokoj/spec/szkic.py`.
Zapis do `.claude/skills/` jest zablokowany w tej sesji, więc pliki skilla (`SKILL.md`, `szkic_mebla.py`, `szablon_szkic.py`) czekają w artefaktach na skopiowanie do `.claude/skills/szkic-mebla/`. Do zrobienia: skopiować skill, zainstalować `librsvg2-bin` i sprawdzić `--preview` na `polki_pokoj`.

## 2026-12-17 (2)

Na prośbę użytkownika szkic HTML też trafia do repo jako `spec/szkic.html`, commitowany razem ze `szkic.py`, `preview.png` i specyfikacją, i zawsze generowany, nigdy edytowany ręcznie. Kopia nadal ląduje w `$CEZ_ARTIFACTS_DIR/<mebel>-szkic.html`. Poprawione `AGENTS.md` (podsekcja „Szkic poglądowy”, drzewo katalogu, nazewnictwo, podsumowanie) oraz `szkic_mebla.py` i `SKILL.md` w artefaktach (usunięta opcja `--wyjscie`). Do zrobienia bez zmian: skopiować skill do `.claude/skills/szkic-mebla/` i sprawdzić `--preview` po instalacji `librsvg2-bin`.

## 2026-12-17 (3)

Pliki skilla skopiowane przez użytkownika do `.claude/skills/szkic-mebla/` i dodane do repo; zgodne bajt w bajt z przetestowaną wersją, skill wykrywany przez Claude Code. `rsvg-convert` (librsvg2-bin 2.61.3) jest już zainstalowany: `--preview` sprawdzony na szablonie i na `polki_pokoj/spec/szkic.py` (kod 0, poprawne PNG). Poprawki układu szablonu: górny wymiar szerokości nad ścianą, krótszy opis otoczenia. Zadanie zakończone.
