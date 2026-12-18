# Skill formatki-mebla: lista formatek dla hurtowni + okleina w plyta()

- Cel: skill, który uruchamia plik `.scad` mebla, zbiera formatki z `plyta()`, grupuje te same wymiary z ilością i zapisuje `formatki.csv` + sekcję w `formatki.md`. Rozszerzenie `libs/plyta.scad` o okleinę krawędzi (domyślnie automatycznie: oklejone widoczne, bez krawędzi przy innych płytach i od tyłu), materiał i nazwę elementu.
- Specyfikacja mebla: nie dotyczy (narzędzie).
- Status: in-progress

## 2026-12-18
- `libs/plyta.scad`: nowe parametry `okleina`, `material`, `nazwa` (też w `front_frezowany`), echo `"FORMATKA", dł, szer, grub, v, okleina, material, nazwa`, znacznik `union() cube(v)` dla drzewa CSG. AGENTS.md: reguły o formatkach generowanych skillem.
- Skrypt i SKILL.md gotowe i przetestowane (szafa_wiatrolap, polki_pokoj, wneka_pod_schodami, duza_garderoba, test z rotate/okleiną ręczną), ale zapis do `.claude/skills/formatki-mebla/` był zablokowany przez uprawnienia sesji, więc pliki czekają w katalogu tymczasowym na przeniesienie.
- Decyzje: okleina liczona w Pythonie z geometrii (styk ≥ 50% krawędzi), fronty osobno od korpusu, otoczenie (ściany/podłoga) też zdejmuje okleinę; wymiary w mm do 0,5 mm; CSV `;` + przecinek dziesiętny + BOM.
- Do zrobienia: przenieść skill do `.claude/skills/formatki-mebla/`, wygenerować formatki istniejących mebli (szafa_wiatrolap ma ręczny `formatki.md`, sekcja zostanie dopisana), oznaczyć `material` frontów MDF.
