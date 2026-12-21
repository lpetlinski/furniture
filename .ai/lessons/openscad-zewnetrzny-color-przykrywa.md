# Zewnętrzny color() przykrywa kolory nadane wewnątrz modułu

**Co się stało:** szuflada z `libs/szuflada.scad` wywołana jako `color("BurlyWood") szuflada(...)` miała stalowe okucia (wewnątrz `color("Gainsboro")`) w kolorze drewna.

**Przyczyna:** w OpenSCAD wygrywa kolor z zewnętrznego `color()`. Wewnętrzne `color()` działa tylko wtedy, gdy wyżej nikt koloru nie ustawił.

**Na przyszłość:** moduł biblioteczny, który ma części w różnych kolorach (płyta i okucia), przyjmuje kolor płyt jako parametr (`kolor`) i sam go nakłada. W pliku mebla nie owija się takiego modułu w `color()`.
