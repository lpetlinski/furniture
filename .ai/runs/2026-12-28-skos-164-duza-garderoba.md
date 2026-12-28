# Początek skosu 164 w duza_garderoba

Cel: przenieść początek skosu (ścianę kolankową) z 165 na 164 i dopasować do niego meble.
Specyfikacja: [duza_garderoba/duza_garderoba.md](../../duza_garderoba/duza_garderoba.md)
Status: done

## 2026-12-28
- `.scad`: parametry `H_KOL = 164` (ściany, skos) i `H_PP = H_KOL - 1` (wierzch półki środkowej wnęki prawej ściany A). Skos dalej kończy się na 285 po 147 w poziomie, więc jest trochę bardziej stromy.
- Półka środkowa dochodzi do ściany kolankowej. Przy 165 kolidowałaby ze skosem, dlatego jest obniżona o 2 cm i ma 1 cm zapasu (reguła 11). Podstawy i nogi mają teraz 161,2, a drążki, wieszak i część górna zeszły o 2 cm. Ściana B bez zmian, zapasy do skosu 3,6 i 1,4.
- Spec, szkic, `preview.png`, formatki odświeżone (48 szt., 17,44 m²).
