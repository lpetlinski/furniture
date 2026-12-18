# Okleina: jawnie w pliku .scad, nie wyliczana z geometrii

**Co się stało.** Pierwsza wersja skilla `formatki-mebla` wyliczała okleinę sama. Krawędź przy innej płycie, ścianie albo od tyłu wychodziła bez okleiny. Położenia płyt brała z `openscad -o x.csg` (macierze `multmatrix` nad znacznikiem `union() cube()` w `plyta()`), a openscad szedł 3 razy: z frontami, bez frontów i z otoczeniem. Działało, ale użytkownik nie chciał, żeby okleina była zgadywana poza plikiem mebla.

**Ustalenie (2026-12-18).** Okleina jest zawsze zdefiniowana w `.scad` parametrem `okleina` w `plyta()`. Bez niego płyta ma 4 krawędzie oklejone (HDF < 8 mm — bez okleiny). `plyta()` sama zamienia ściany na liczbę krawędzi długich i krótkich i wypisuje je w echo. Skill uruchamia openscad raz i tylko grupuje.

**Na przyszłość.** Nie dodawaj automatycznych heurystyk, które zmieniają zamówienie do hurtowni poza plikiem mebla. To, co trafia do hurtowni, ma wynikać wprost z `.scad`. Gdyby jednak wrócić do analizy geometrii, sposób z drzewem CSG (wyżej) działa też dla płyt w `translate`/`rotate`/`mirror`.
