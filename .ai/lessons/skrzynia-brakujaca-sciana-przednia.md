---
name: skrzynia-brakujaca-sciana-przednia
description: Skrzynia otwierana od góry potrzebuje 4 ścianek (dno/wieniec + 2 boki + przód) + tył HDF — nie 3
metadata:
  type: lessons
---

`skrzynka_box()` w `wneka_pod_schodami.scad` rysowała wieniec dolny, dwie ścianki boczne i tył HDF — ale nie miała ścianki PRZEDNIEJ (zwróconej do pokoju). Błąd przeszedł przez kilka iteracji (w tym dwie poprawki konstrukcyjne dotyczące innych elementów tego samego modułu) niezauważony, bo wieko (otwierane od góry) wizualnie "zakrywa" górę skrzyni na renderach z typowego kąta, więc brak przedniej ścianki nie był oczywisty na pierwszy rzut oka — widać go tylko patrząc od frontu/z boku, pod wiekiem.

**Przyczyna:** przy projektowaniu skrzyni otwieranej od góry łatwo myśleć w kategoriach "dno + 2 boki + tył" (bo to jest to, co się widzi przy wizualizacji otwartego wnętrza) i zapomnieć, że taka skrzynia, w przeciwieństwie do regału czy szafy z drzwiami, i tak potrzebuje WSZYSTKICH czterech ścian — przedniej też, mimo że nie ma w niej żadnych drzwi/frontu otwieranego.

**Co zrobić inaczej następnym razem:** przy każdym nowym module "skrzynkowym" (box) wypisać explicite listę ścian jako checklistę (dno/wieniec dolny, 2 boki, przód, tył, góra/wieko) i sprawdzić w kodzie, że każda pozycja ma odpowiadający jej wywołanie `plyta()` — nie ufać, że "wygląda dobrze" na renderze z jednego kąta, bo brakujące ścianki po stronie, która akurat nie jest widoczna z tego kąta (tu: przód, zasłonięty wiekiem i poduszką siedziska na renderach), łatwo przeoczyć.
