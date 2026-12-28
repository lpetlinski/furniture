# Klapa wpuszczana: szczelina tylko tam, gdzie krawędź się przesuwa

Kontekst: klapa opadająca nad rozdzielnicą w `wiatrolap_siedzisko` dostała szczelinę 4 mm ze standardu frontów na trzech krawędziach (`front_zakres(..., "korpus", ...)`). Użytkownik uznał je za zbędne.

- Przy zawiasie u dołu dolna krawędź stoi w miejscu, a krawędzie prostopadłe do osi obrotu (np. przy plecach) przesuwają się tylko wzdłuż płyty obok. Szczelina 4 mm jest tam zbędna.
- Luz jest potrzebny tylko przy krawędzi naprzeciw zawiasu. Wystarczy w nim zmieścić `sqrt(h² + T²) − h` (narożnik zewnętrzny przy obrocie wychodzi tyle wyżej), np. 2 mm, i sprawdzić to `assert`em.
- „Usuń szczeliny” znaczy tylko szczeliny przy klapie. Nie przesuwaj przy okazji półek i nie zmniejszaj zapasów do innych elementów (np. 3 cm do drzwiczek rozdzielnicy). Użytkownik musiał to cofać.
