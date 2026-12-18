---
name: formatki-mebla
description: Generuje listę formatek mebla dla hurtowni z jego pliku OpenSCAD — uruchamia openscad, zbiera formatki wypisywane przez plyta() z libs/plyta.scad, grupuje te same wymiary z ilością i okleiną (ile krawędzi na długości/szerokości) i zapisuje <mebel>/formatki.csv oraz sekcję w <mebel>/formatki.md. Użyj, gdy użytkownik prosi o formatki, listę cięcia, zamówienie płyt albo o ich odświeżenie po zmianie modelu.
---

# Formatki mebla

Argument: katalog mebla (np. `szafa_wiatrolap`). Jeśli go nie podano, ustal z kontekstu rozmowy; jeśli się nie da — zapytaj.

Całą pracę robi skrypt `formatki_mebla.py` obok tego pliku (sam Python 3, bez zależności). Zawsze uruchamiaj go na nowo, nie przepisuj starej listy ręcznie. Uruchamiaj z korzenia repozytorium:

```
python3 .claude/skills/formatki-mebla/formatki_mebla.py <katalog_mebla> [--plik X.scad] [--przod +Y] [--pokrycie 0.5]
```

## Co robi skrypt

1. Uruchamia `openscad -o x.csg` trzy razy: bez otoczenia z frontami, bez otoczenia bez frontów (`-D POKAZ_FRONTY=false`) i raz z otoczeniem. Eksport CSG nie renderuje geometrii, więc trwa sekundy.
2. Z logu bierze linie `ECHO: "FORMATKA", dł, szer, grub, v, okleina, material, nazwa` z `plyta()`. Położenie każdej płyty w układzie świata odczytuje z drzewa CSG, więc działa też dla płyt w `translate`/`rotate`/`mirror`.
3. Liczy okleinę. Gdy `plyta()` ma jawny parametr `okleina`, bierze go bez zmian. W przeciwnym razie okleja każdą krawędź poza:
   - krawędziami przylegającymi (≥ 50% długości) do innej płyty mebla albo do ściany, podłogi czy sufitu z otoczenia. Fronty i korpus liczą się osobno: drzwi przylegające do korpusu nie zdejmują okleiny z jego przednich krawędzi, bo się otwierają. Szuflady (skrzynki) liczą się jako fronty, bo leżą w bloku `POKAZ_FRONTY`;
   - krawędziami od tyłu mebla, czyli po stronie przeciwnej do `--przod`;
   - wszystkimi krawędziami płyt cieńszych niż 8 mm (HDF).
4. Grupuje formatki po (materiał, grubość, długość, szerokość, okleina dł., okleina szer.) i liczy sztuki. Zapisuje:
   - `<katalog>/formatki.csv`: separator `;`, przecinek dziesiętny, UTF-8 z BOM (otwiera się w Excelu), gotowy do wysłania do hurtowni;
   - `<katalog>/formatki.md`: sekcję między znacznikami `<!-- formatki-mebla:start ... -->` / `<!-- formatki-mebla:end -->` z tabelami per materiał i podsumowaniem (m² płyty, mb okleiny). Ręczna treść poza znacznikami zostaje. Gdy plik istnieje bez znaczników, sekcja jest dopisywana na końcu. Wtedy powiedz użytkownikowi, że stara, ręczna tabela została i może ją usunąć. Sam jej nie usuwaj.

Wymiary w `.scad` są w cm, na liście w mm (zaokrąglone do 0,5 mm), długość ≥ szerokość.

## Parametry plyta() (libs/plyta.scad)

```
plyta(v, t, okleina, material, nazwa)
```

- `okleina`: `undef` = automatycznie (jak wyżej). Albo lista ścian formatki w jej **lokalnym** układzie, czyli tym samym co `v`, przed `translate`/`rotate` rodzica: `"+X" "-X" "+Y" "-Y" "+Z" "-Z"`. Do tego `"brak"`/`[]` albo `"wszystkie"`. Ściany prostopadłe do grubości (lica) są pomijane.
- `material`: np. `"MDF lakierowany"`. Formatki z różnych materiałów idą do osobnych tabel. Domyślnie `"płyta <grubość> mm"`, więc korpus i fronty z płyty 18 mm bez `material` trafią do jednej tabeli.
- `nazwa`: opis elementu do kolumny „Elementy” (np. `"bok korpusu"`).

`front_frezowany()` przyjmuje te same `okleina`, `material`, `nazwa`.

## Po uruchomieniu

- Przejrzyj wynik i wypisane `UWAGA:`. Sprawdź zwłaszcza przednie krawędzie korpusu (powinny być oklejone), półki (tylko przód) i fronty (dookoła). Gdy jakaś krawędź jest wyliczona źle (np. widoczna krawędź przy płycie, która jej nie zasłania), dodaj w `.scad` jawne `okleina = [...]` dla tej płyty i uruchom ponownie.
- Brak przełącznika `POKAZ_FRONTY` w pliku oznacza, że fronty nie są odróżniane od korpusu i zdejmą okleinę z jego przednich krawędzi. Dodaj przełącznik tak jak w skillu `render-mebla`.
- Na koniec podaj użytkownikowi ścieżki do `formatki.csv` i `formatki.md` oraz krótkie podsumowanie (liczba formatek, materiały).
