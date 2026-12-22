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
   - `<katalog>/formatki.md`: sekcję między znacznikami `<!-- formatki-mebla:start ... -->` / `<!-- formatki-mebla:end -->` z tabelami per materiał i podsumowaniem (m² płyty, mb okleiny). Ręczna treść poza znacznikami zostaje. Gdy plik istnieje bez znaczników, sekcja jest dopisywana na końcu. Wtedy powiedz użytkownikowi, że stara, ręczna tabela została i może ją usunąć. Sam jej nie usuwaj.
4. Ostrzega (`UWAGA:`) o formatkach większych niż arkusz (280 × 210 cm płyta, 285 × 207 cm HDF) i o braku przełącznika `POKAZ_OTOCZENIE`.

Wymiary w `.scad` są w cm i na liście też w cm (zaokrąglone do 0,05 cm, czyli 0,5 mm), długość ≥ szerokość. Grubość płyty jest w mm, tak jak w nazwie materiału (`płyta 18 mm`).

## Okleina jest zawsze zdefiniowana w pliku .scad

Skrypt niczego nie wylicza z geometrii. Okleinę rozstrzyga `plyta()` w `libs/plyta.scad`:

```
plyta(v, t, okleina, material, nazwa)
```

- `okleina`:
  - pominięta: wszystkie 4 krawędzie, a płyta cieńsza niż 8 mm (HDF) — bez okleiny;
  - lista ścian formatki w jej **lokalnym** układzie, czyli tym samym co `v`, przed `translate`/`rotate` rodzica: `"+X" "-X" "+Y" "-Y" "+Z" "-Z"`, np. `okleina = ["+Y"]` dla boku korpusu oklejonego tylko z przodu;
  - `"wszystkie"` albo `"brak"` (lub `[]`).

  Ściany prostopadłe do grubości (lica) są pomijane, a nieznana nazwa ściany zatrzymuje openscad błędem.
- `material`: np. `"MDF lakierowany"`. Formatki z różnych materiałów idą do osobnych tabel. Domyślnie `"płyta <grubość> mm"`, więc korpus i fronty z płyty 18 mm bez `material` trafią do jednej tabeli.
- `nazwa`: opis elementu do kolumny „Elementy” (np. `"bok korpusu"`).

`front_frezowany()` przyjmuje te same `okleina`, `material`, `nazwa`.

## Po uruchomieniu

- Przejrzyj wynik i wypisane `UWAGA:`. Jeśli wszystkie formatki mają okleinę 2/2, plik mebla nie ma jeszcze ustawionych `okleina=`. Powiedz o tym użytkownikowi. Nie dopisuj ich sam bez ustalenia z nim, które krawędzie są widoczne.
- Na koniec podaj użytkownikowi ścieżki do `formatki.csv` i `formatki.md` oraz krótkie podsumowanie (liczba formatek, materiały).
