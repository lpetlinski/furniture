# Specyfikacja i podgląd dla duza_garderoba

Cel: odtworzyć specyfikację `duza_garderoba.md` i szkic poglądowy (`spec/szkic.py`, `spec/szkic.html`, `spec/preview.png`) z istniejącego modelu `duza_garderoba.scad`.
Specyfikacja: [duza_garderoba/duza_garderoba.md](../../duza_garderoba/duza_garderoba.md)
Status: done

## 2026-12-28
- Dodane `duza_garderoba.md`, `spec/szkic.py`, `spec/szkic.html`, `spec/preview.png`. Wszystkie wymiary są wzięte z `.scad` (dwie ściany: A z kominem i B z biurkiem i regałem, oba przekroje boczne).
- W tym modelu ściana tylna leży po stronie +Y, więc X z `.scad` to X obserwatora (sprawdzone renderem). Odwrócenie z reguły 6 tu nie zachodzi.
- Modelu nie zmieniano. Rozbieżności ze standardami (przegroda regału poza osią, brak przełączników, okleina) i pytania otwarte są w sekcjach 5–6 specyfikacji.

## 2026-12-28 (2)
- Wpisane odpowiedzi użytkownika: A i B to ściany naprzeciw siebie (310 i 312), półki wnęki lewej leżą na kątownikach, drążki są dwa. Okleina zostaje taka jak w modelu, mocowania nie są rysowane.
- `.scad`: dodane `POKAZ_OTOCZENIE`/`POKAZ_FRONTY`, dwa drążki zamiast jednego, przegroda regału w osi (`(165-1.8)/2`). Formatki się nie zmieniły (48 szt.). W `formatki.md` zniknęła uwaga o przełączniku, doszły 2 drążki i 12 kątowników.
- Szkic, `preview.png` i specyfikacja odświeżone.
