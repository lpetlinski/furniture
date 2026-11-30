---
name: openscad-render-bez-x-i-mirror
description: Jak renderować openscad w sandboxie bez X (xvfb-run) i dlaczego widok "z przodu" bywa odbity lewo-prawo
metadata:
  type: lessons
---

W tym środowisku nie ma serwera X, więc `openscad -o out.png ...` kończy się błędem "Unable to open a connection to the X server / Can't create OpenGL OffscreenView". Działa `xvfb-run -a openscad -o out.png ...` (Xvfb jest zainstalowany) — zwykły tryb preview (bez `--render`) działa i zachowuje kolory poszczególnych `color(...)`. Tryb `--render` (CGAL) spłaszcza geometrię w jedną siatkę i w tym projekcie gubił kolory poszczególnych modułów — do podglądu z kolorami lepiej zostać przy domyślnym (nie `--render`) trybie, nawet jeśli sufit skośny (cienki wycinek `linear_extrude`) dostaje kreskowany artefakt w preview — to kosmetyczna wada podglądu, nie błąd modelu.

**Mirror lewo-prawo:** kamera `--camera=eyeX,eyeY,eyeZ,centerX,centerY,centerZ` (dokładnie 6 liczb = tryb "eye") z `up=+Z` renderuje "widok z przodu" (oko po stronie pokoju, patrzące w stronę tylnej ściany, czyli `forward=-Y`) z lewo-prawo ODWRÓCONYM w porównaniu do konwencji rysunku technicznego "Widok z przodu" (gdzie obraz-lewo = world-lewo, tak jak widzi stojący w pokoju obserwator) — bo `right = cross(forward, up) = -X`. Żeby dopasować render do konwencji `spec/preview.png` (np. przy porównywaniu rzutów), najprościej wygenerować render, a potem odbić poziomo: `convert render.png -flop render.png`, zamiast kombinować z kątami kamery.
