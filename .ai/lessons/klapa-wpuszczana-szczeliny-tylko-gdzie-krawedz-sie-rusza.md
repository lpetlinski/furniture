# Klapa wpuszczana: szczelina tylko tam, gdzie krawędź się przesuwa

Kontekst: klapa opadająca nad rozdzielnicą w `wiatrolap_siedzisko` dostała szczelinę 4 mm ze standardu frontów na trzech krawędziach (`front_zakres(..., "korpus", ...)`). Użytkownik uznał je za zbędne. Poprosił też, żeby klapa była dopasowana do tego, co zasłania, a nie do przypadkowych półek.

- Przy zawiasie u dołu dolna krawędź stoi w miejscu, a krawędzie prostopadłe do osi obrotu (np. przy plecach) przesuwają się tylko wzdłuż płyty obok. Szczelina 4 mm jest tam zbędna.
- Luz jest potrzebny tylko przy krawędzi naprzeciw zawiasu. Wystarczy w nim zmieścić `sqrt(h² + T²) − h` (narożnik zewnętrzny przy obrocie wychodzi tyle wyżej), np. 2 mm, i sprawdzić to `assert`em.
- Półki wokół klapy licz z wymiarów tego, co klapa zasłania (np. `ROZDZ`), a nie wpisuj ich na sztywno.
