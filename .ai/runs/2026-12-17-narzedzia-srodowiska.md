# Narzędzia środowiska do pracy nad meblami

Cel: sprawdzić, jakich narzędzi brakuje do wszystkich faz (analiza / model OpenSCAD / rzuty i formatki), i zaktualizować wnioski po ich doinstalowaniu.
Specyfikacja mebla: nie dotyczy.
Status: done

## 2026-12-17
Brakowało natywnego OpenSCAD/xvfb (był tylko w Dockerze), narzędzi SVG→PNG do `spec/preview.png` (resvg doinstalowywany do tmp przy każdej turze), pip/venv i pandoc. Użytkownik doinstalował przez apt: openscad xvfb xauth librsvg2-bin imagemagick fonts-dejavu python3-pip python3-venv pandoc — wszystko zweryfikowane (render PNG i eksport STL `szafa_wiatrolap`, SVG→PNG, venv z pip).
Zaktualizowano `.ai/lessons/openscad-docker-init-xvfb.md` i wpis w `.ai/lessons.md`: Docker już niepotrzebny. Uwaga: OpenSCAD z apt to nadal 2021.01 (bez Manifold) — nowszy AppImage tylko gdyby modele zrobiły się ciężkie.
