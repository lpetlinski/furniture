# Okleina: koniec płyty przy płytszym sąsiednim module jest częściowo widoczny

**Co się stało (2026-12-21).** W `polki_pokoj` wieniec górny kolumny (głęb. 40) dostał okleinę tylko z przodu, bo jego prawy koniec „styka się” z szafką wiszącą 4a. Ale 4a ma głębokość 32,3, więc pasek 7,7 cm końca wieńca jest odsłonięty od strony pokoju. Błąd znalazł dopiero subagent weryfikujący okleiny.

**Przyczyna.** Krawędź uznana za „przy sąsiednim korpusie” bez porównania głębokości (i wysokości) obu modułów.

**Na przyszłość.** Przy każdej krawędzi „przy sąsiedzie” sprawdź, czy sąsiad zasłania ją na CAŁEJ długości (ta sama głębokość, ta sama wysokość, ten sam zakres). Jeśli choć fragment jest widoczny z pomieszczenia, krawędź okleja się w całości (formatka ma jedną okleinę na krawędź). Zasady okleiny: `AGENTS.md`, „Standardy okleiny”.

**Aktualizacja 2026-12-22.** Dla wieńców sprawa jest prostsza: od teraz wieniec z widoczną krawędzią ma oklejone też krawędzie, które się z nią stykają, niezależnie od sąsiada (`AGENTS.md`, "Standardy okleiny", pkt 7). Sprawdzanie zasłonięcia przez sąsiada dotyczy dalej boków, półek i pozostałych płyt.
