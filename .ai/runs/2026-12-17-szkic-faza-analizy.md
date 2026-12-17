# Szkic poglądowy w fazie analizy (spec/szkic.py) + skill szkic-mebla

- Cel: dopisać do `AGENTS.md` wymóg generowania szkicu poglądowego skryptem `spec/szkic.py` (Python stdlib → HTML z SVG), na wzór `polki_pokoj/spec/szkic.py` z brancha `cez/7f70f5bf`. Ustalić jedną komendę SVG → `spec/preview.png` i zrobić skill `szkic-mebla`, który tworzy i odświeża szkic.
- Specyfikacja mebla: nie dotyczy (zasady pracy i narzędzie)
- Status: in-progress

## 2026-12-17

`AGENTS.md`: nowa podsekcja „Szkic poglądowy (faza analizy)” (generator, zawartość, obliczenia, artefakty, `preview.png`, aktualizacja), `spec/szkic.py` w drzewie katalogu i w „Nazewnictwie plików”, punkty w podsumowaniu obowiązków. Decyzja: konwersja przez `rsvg-convert` (librsvg2-bin), bo jest lekkie i renderuje SVG bez przeglądarki. Skrypt skilla wycina `<svg>` z HTML i sprawdza, czy jest poprawnym XML (encje typu `&nbsp;` psują konwersję).
Pułapka: na tej maszynie nie ma żadnego konwertera (rsvg-convert, ImageMagick, Chromium, Inkscape, cairosvg), więc konwersji do PNG nie dało się przetestować. Skrypt przy braku narzędzia kończy się kodem 2. Generowanie przetestowano na szablonie i na `polki_pokoj/spec/szkic.py`.
Zapis do `.claude/skills/` jest zablokowany w tej sesji, więc pliki skilla (`SKILL.md`, `szkic_mebla.py`, `szablon_szkic.py`) czekają w artefaktach na skopiowanie do `.claude/skills/szkic-mebla/`. Do zrobienia: skopiować skill, zainstalować `librsvg2-bin` i sprawdzić `--preview` na `polki_pokoj`.
