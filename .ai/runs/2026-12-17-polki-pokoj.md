# Półki w pokoju

Cel: zaprojektować zabudowę ściany 287 × 275 z biurkiem. Składa się z kolumny na segregatory, wnęki na komputer z szafką pod spodem, wiszącej części górnej (książki, pudła) i półki nad istniejącą szafką.

Specyfikacja: [`polki_pokoj/polki_pokoj.md`](../../polki_pokoj/polki_pokoj.md)

Status: in-progress

## Wpisy

### 2026-12-17

Faza analizy, pierwsza iteracja. Zapisano dane wejściowe i roboczy układ we wspólnych liniach poziomych (0 / ~38 / 76,5 / ~114 / 150 / ~191 / ~231 / 272). Przeliczenie wejścia wykazało kilka sprzeczności: góra na 275 = sufit (mebla nie da się postawić), książki 3×25 + 2×33 nie mieszczą się w 125 cm, półka na 255 tuż pod górą, 8 + 50 + 27 = 85 > 80 we wnęce. Opisano je w sekcji 3 specyfikacji razem z propozycjami. Szkic widoku z przodu jest na razie tylko artefaktem HTML, bo w środowisku nie ma narzędzi do PNG (ImageMagick, Pillow, openscad). Do zrobienia: odpowiedzi na pytania z sekcji 5, a potem `spec/preview.png`.
