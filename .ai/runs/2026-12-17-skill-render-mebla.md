# Skill render-mebla

- Cel: skill, który renderuje komplet rzutów mebla — z `<mebel>/render.txt`, a gdy go nie ma, najpierw definiuje rzuty (6 orto z otoczeniem i bez + 3 perspektywy, mebel na 90% kadru) i zapisuje je w `render.txt`.
- Specyfikacja mebla: nie dotyczy (narzędzie); testowane na [wneka_pod_schodami/wneka_pod_schodami.md](../../wneka_pod_schodami/wneka_pod_schodami.md)
- Status: done

## 2026-12-17

Skrypt `render_mebla.py` + `SKILL.md` napisane i przetestowane na `wneka_pod_schodami` (18 rzutów, kalibracja kadru 89,7–90,3%, ok. 9 s). Zapis do `.claude/skills/render-mebla/` był zablokowany przez uprawnienia sesji, więc pliki skilla nie są jeszcze w tym commicie — trafią do repo w kolejnym. Kamery: pomiar obrysu mebla w pikselach (render bez otoczenia), korekta odległości/środka do 90%; widok pionowy z minimalnym odchyleniem w stronę frontu, bo OpenSCAD ma up=+Z. Dodano przełącznik `POKAZ_OTOCZENIE` do `wneka_pod_schodami.scad` i regułę 12 do `AGENTS.md`. Stare rendery `-01..-03` wneki nadpisane nowym kompletem. Do zrobienia: umieścić pliki skilla w `.claude/skills/render-mebla/`.

## 2026-12-17 (2)

Pliki skilla (`SKILL.md`, `render_mebla.py`) skopiowane przez użytkownika do `.claude/skills/render-mebla/` (sesja agenta nie miała prawa zapisu do `.claude/`) i dodane do repo. Sprawdzone: pliki identyczne z przetestowaną wersją, skill wykrywany przez Claude Code. Zadanie zakończone.

## 2026-12-17 (3)

Rozszerzenie na prośbę użytkownika: druga seria rzutów bez frontów (19–36, te same kamery co 01–18) i krawędzie we wszystkich renderach (`--view=edges`). Nowy przełącznik `POKAZ_FRONTY` w `wneka_pod_schodami.scad`; listwy zawiasowe przeniesione z `skrzynie_wieka()` do `skrzynie_korpus()` (są stałe, więc to korpus) — siedzisko ukrywane razem z frontami, bo leży na wiekach. `render.txt` wnęki zdefiniowany od nowa (nowa kolumna "fronty"), 36 rzutów. Zapis do `.claude/` znów zablokowany — nowa wersja skilla czeka w artefaktach na skopiowanie przez użytkownika.

## 2026-12-17 (4)

Nowa wersja skilla (seria bez frontów, krawędzie) skopiowana przez użytkownika do `.claude/skills/render-mebla/` i dodana do repo — pliki identyczne z przetestowaną wersją. Pułapka: `openscad()` w skrypcie usuwa plik wyjściowy przed renderem, więc przy braku openscad pierwszy render znika (przywrócony z gita); do poprawy, jeśli użytkownik zechce (render do pliku tymczasowego i przeniesienie).
