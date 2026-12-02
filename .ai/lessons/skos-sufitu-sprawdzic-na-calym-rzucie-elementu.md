---
name: skos-sufitu-sprawdzic-na-calym-rzucie-elementu
description: Element pod skośnym sufitem trzeba sprawdzić pod kątem kolizji w CAŁYM swoim rzucie (zwłaszcza na najdalszym brzegu), nie tylko przy ścianie, gdzie skos jest najwyższy
metadata:
  type: lessons
---

W `wneka_pod_schodami.scad` regał (`H_REGAL`) miał wysokość 228cm, dobraną tak, żeby "razem ze skrzynią 2 dać łączną wysokość 228" (ustalenie z fazy analizy) — bez przeliczenia, czy to się mieści pod skosem sufitu w KAŻDYM punkcie szerokości regału (X=0..45, licząc od ściany). Skos w tym miejscu zależy od X: 255cm przy samej ścianie (X=0), opadając do ok. 226cm przy dalszym/otwartym brzegu regału (X=45). Płaski blat regału na wysokości 228cm, czyli ponad dostępne 226cm przy tym brzegu, kolidowałby ze skosem — błąd przeszedł przez fazę analizy i dwie rundy poprawek modelu `.scad`, bo nikt nie przeliczył wysokości skosu w punkcie NAJMNIEJ korzystnym (najdalszym od ściany, gdzie skos jest najniższy), tylko ogólnie "to się zgadzało z wcześniejszym ustaleniem 228cm".

**Przyczyna:** przy elemencie o dużej szerokości stojącym pod skośnym sufitem, wysokość dostępna pod skosem NIE jest stała na całej jego szerokości — trzeba sprawdzić wysokość skosu przy KRAWĘDZI elementu najdalszej od wysokiego końca skosu (tu: brzeg regału otwarty w stronę skrzyń, czyli najdalej od ściany, gdzie skos jest najwyższy), nie tylko przy krawędzi najbliższej wysokiemu końcowi (gdzie zawsze się zmieści, bo tam jest najwięcej miejsca).

**Co zrobić inaczej następnym razem:** dla każdego elementu o płaskim, poziomym blacie stojącego pod skośnym sufitem, policzyć wysokość skosu jako funkcję X (albo Y, zależnie od orientacji skosu) i sprawdzić ją przy WSZYSTKICH krawędziach rzutu elementu, nie tylko przy jednej (np. przy ścianie). Jeśli skos jest liniowy, wystarczy sprawdzić dwa punkty — brzegi elementu — i wziąć mniejszą z dwóch dostępnych wysokości jako limit. Zostawić margines (tu: ok. 1cm) na niedokładności rzeczywistej powierzchni (schody pod spodem rzadko są idealnie płaskie/proste).
