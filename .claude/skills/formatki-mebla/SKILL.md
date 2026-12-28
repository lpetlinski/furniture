---
name: formatki-mebla
description: Generuje listę formatek mebla dla hurtowni z jego pliku OpenSCAD — uruchamia openscad, zbiera formatki wypisywane przez plyta() z libs/plyta.scad, grupuje te same wymiary z ilością i okleiną (ile krawędzi na długości/szerokości) i zapisuje <mebel>/formatki.csv oraz sekcję w <mebel>/formatki.md. Użyj, gdy użytkownik prosi o formatki, listę cięcia, zamówienie płyt albo o ich odświeżenie po zmianie modelu.
---

# Formatki mebla

Argument: katalog mebla (np. `szafa_wiatrolap`). Jeśli go nie podano, ustal z kontekstu rozmowy; jeśli się nie da — zapytaj.

Całą pracę robi skrypt `formatki_mebla.py` obok tego pliku (sam Python 3, bez zależności). Zawsze uruchamiaj go na nowo, nie przepisuj starej listy ręcznie. Uruchamiaj z korzenia repozytorium:

```
python3 .claude/skills/formatki-mebla/formatki_mebla.py <katalog_mebla> [--plik X.scad] [--wyjscie KATALOG]
```

## Co robi skrypt

1. Uruchamia openscad raz, z `-D POKAZ_OTOCZENIE=false` (eksport CSG bez renderowania geometrii, trwa sekundy).
2. Zbiera z logu linie `ECHO: "FORMATKA", dł, szer, grub, okleina dł., okleina szer., material, nazwa` wypisywane przez `plyta()`.
3. Grupuje formatki po (materiał, grubość, długość, szerokość, okleina dł., okleina szer.) i liczy sztuki. Zapisuje:
   - `<katalog>/formatki.csv`: separator `;`, przecinek dziesiętny, UTF-8 z BOM (otwiera się w Excelu), gotowy do wysłania do hurtowni;
   - `<katalog>/formatki.md`: sekcję „Lista dla hurtowni” między znacznikami `<!-- formatki-mebla:start ... -->` / `<!-- formatki-mebla:end -->` z tabelami per materiał i podsumowaniem (m² płyty, mb okleiny). Ręczna treść poza znacznikami zostaje. Nowy plik dostaje tytuł i szablon sekcji „Pozostałe elementy (nie formatki)”. Gdy plik istnieje bez znaczników, sekcja jest dopisywana na końcu. Wtedy powiedz użytkownikowi, że stara, ręczna tabela została i może ją usunąć. Sam jej nie usuwaj.
4. Ostrzega (`UWAGA:`) o formatkach większych niż arkusz (280 × 210 cm płyta, 285 × 207 cm HDF) i o braku przełącznika `POKAZ_OTOCZENIE`.

Wymiary w `.scad` są w cm i na liście też w cm (zaokrąglone do 0,05 cm, czyli 0,5 mm), długość ≥ szerokość. Wyjątek: formatka z kierunkiem słojów (`slojenie` w `plyta()`) ma długość wzdłuż słojów i szerokość w poprzek, nawet gdy długość jest mniejsza. Tabela takiego materiału ma nagłówek „Długość (wzdłuż słojów)”, a CSV kolumnę „Kierunek słojów”. Gdy w materiale ze słojami któraś formatka nie ma kierunku, skrypt wypisuje `UWAGA:`. Grubość płyty jest w mm, tak jak w nazwie materiału (`płyta 18 mm`).

## Układ formatki.md

Plik ma dokładnie te sekcje, w tej kolejności:

1. `# <Nazwa mebla> — lista formatek`, bez akapitu wstępnego (bez opisu źródła, konstrukcji, sposobu liczenia).
2. `## Pozostałe elementy (nie formatki)`: jedyna ręczna sekcja i ważna, bo tych rzeczy nie ma na liście dla hurtowni. Wypisz wszystko, co trzeba kupić poza płytami, z ilościami: okucia (prowadnice, zawiasy, nóżki, klipsy cokołu), uchwyty, drążki, lustra, szkło itp. Dane bierz ze specyfikacji `<mebel>.md` i z `ECHO: "OKUCIE"` w logu openscad. Gdy skrypt założył szablon, uzupełnij go.
3. `## Lista dla hurtowni` (generowana): od razu tabele `### <materiał>` i `### Podsumowanie`, bez opisu, z czego i jak powstała.
4. `## Koszt orientacyjny (<data>)` (generowana przez `libs/koszty/koszty_mebla.py`, znaczniki `<!-- koszt-orientacyjny:start/end -->`), jeśli mebel ma wycenę: najpierw tabela pozycji i tabela podsumowania, pod nimi „Założenia:” — sama lista cen jednostkowych (płyta, cięcie, okleina, lakiernia), bez wstępu o źródle cen.

Nie dodawaj ręcznych tabel formatek, opisów konstrukcji, szczelin, frezów, zawiasów ani uwag o okleinie. To jest w specyfikacji `<mebel>.md` i w `.scad`. Lista dla hurtowni jest jedynym źródłem wymiarów formatek.

## Okleina jest zawsze zdefiniowana w pliku .scad

Skrypt niczego nie wylicza z geometrii. Okleinę rozstrzyga `plyta()` w `libs/plyta.scad`:

```
plyta(v, t, okleina, material, nazwa, slojenie)
```

- `okleina`:
  - pominięta: wszystkie 4 krawędzie, a płyta cieńsza niż 8 mm (HDF) — bez okleiny;
  - lista ścian formatki w jej **lokalnym** układzie, czyli tym samym co `v`, przed `translate`/`rotate` rodzica: `"+X" "-X" "+Y" "-Y" "+Z" "-Z"`, np. `okleina = ["+Y"]` dla boku korpusu oklejonego tylko z przodu;
  - `"wszystkie"` albo `"brak"` (lub `[]`).

  Ściany prostopadłe do grubości (lica) są pomijane, a nieznana nazwa ściany zatrzymuje openscad błędem.
- `material`: np. `"MDF lakierowany"`. Formatki z różnych materiałów idą do osobnych tabel. Domyślnie `"płyta <grubość> mm"`, więc korpus i fronty z płyty 18 mm bez `material` trafią do jednej tabeli.
- `nazwa`: opis elementu do kolumny „Elementy” (np. `"bok korpusu"`).
- `slojenie`: dla płyt z dekorem drewna oś lokalna (`"X"`, `"Y"`, `"Z"`, jak `v`), wzdłuż której biegną słoje. Pierwszy wymiar na liście jest wtedy wzdłuż słojów. Bez niego hurtownia może obrócić formatkę.

`front_frezowany()` przyjmuje te same `okleina`, `material`, `nazwa`.

## Po uruchomieniu

- Przejrzyj wynik i wypisane `UWAGA:`. Jeśli wszystkie formatki mają okleinę 2/2, plik mebla nie ma jeszcze ustawionych `okleina=`. Powiedz o tym użytkownikowi. Nie dopisuj ich sam bez ustalenia z nim, które krawędzie są widoczne.
- Sprawdź, czy `formatki.md` ma układ opisany wyżej (w szczególności aktualną sekcję „Pozostałe elementy (nie formatki)”). Jeśli mebel ma wycenę (`libs/koszty/okucia/<mebel>.json`), odśwież ją: `python3 libs/koszty/koszty_mebla.py <katalog_mebla>`, bo liczy się z `formatki.csv`.
- Na koniec podaj użytkownikowi ścieżki do `formatki.csv` i `formatki.md` oraz krótkie podsumowanie (liczba formatek, materiały).
