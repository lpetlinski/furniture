# AGENTS.md

Instrukcje dla agentów AI pracujących w tym repozytorium. Repozytorium **nie jest jedną aplikacją** — to zbiór niezależnych projektów mebli na zamówienie (domek, garderoby, spiżarnia, szopka itd.), każdy rysowany parametrycznie w OpenSCAD (`.scad`) we własnym katalogu, plus biblioteka wspólna w `libs/`. Patrz też `README.md` dla ogólnego opisu projektu.

Ten plik jest zsynchronizowany z `CLAUDE.md` — jeśli zmieniasz jedno, zaktualizuj też drugie, treść ma być identyczna.

## Przepływ pracy przy projektowaniu mebla

Projektowanie każdego mebla przechodzi przez trzy fazy:

1. **Analiza.** Punktem wejścia są wymiary ściany/pomieszczenia, miejsce, w którym mebel ma się znaleźć, oraz typ mebla. Ta faza to wiele iteracji i dyskusji nad ostatecznym wyglądem — nie przechodź do rysowania w OpenSCAD, zanim wygląd i wymiary nie są ustalone. Rezultatem fazy jest specyfikacja z wymiarami, zapisana w katalogu mebla jako `specyfikacja.md` (patrz niżej).
2. **Model OpenSCAD.** Na podstawie specyfikacji z fazy 1 powstaje plik `.scad` w katalogu mebla. Musi zawierać zarówno ograniczenia otoczenia (ściany, sufit, inne elementy nie będące częścią mebla — zaznaczone wizualnie tak, by było jasne, że to nie produkt), jak i sam projektowany mebel.
3. **Rzuty i formatki.** Z pliku `.scad` generowane są rzuty (renderowane widoki, np. przez `openscad`) do dalszej dyskusji nad poprawkami oraz lista formatek (wymiary płyt potrzebnych do zbudowania mebla).

Jeśli w trakcie fazy 2 lub 3 okazuje się, że ustalony wygląd trzeba zmienić, wróć do specyfikacji z fazy 1 i ją zaktualizuj — nie rozjeżdżaj modelu ze specyfikacją.

## Struktura katalogu mebla

Każdy mebel albo grupa mebli (np. wyposażenie jednego pomieszczenia) ma własny katalog w korzeniu repozytorium, np. `garderoba/`, `spizarnia/`. W katalogu mebla znajdują się:

```
<nazwa_mebla>/
├── specyfikacja.md       # specyfikacja z fazy analizy (wymiary, wygląd, ustalenia) — jedyne miejsce, gdzie żyje
├── <nazwa_mebla>.scad    # model OpenSCAD: ograniczenia otoczenia (ściany, sufit...) + sam mebel
├── formatki.md / .csv    # lista formatek (nazwa dowolna, ale opisowa)
└── ...                   # rzuty/rendery wygenerowane z modelu, dodatkowe zasoby (np. heightmapy, moduły pomocnicze)
```

`specyfikacja.md` zostaje w katalogu mebla przez cały cykl życia projektu — nie przenosimy jej ani nie archiwizujemy w zależności od tego, czy mebel jest już zaimplementowany; aktualizuj ją w miejscu, gdy ustalenia się zmieniają.

Kod wielokrotnego użytku (np. wspólne moduły do rysowania płyt) trzyma się w `libs/` i jest dołączany (`use`/`include`) z plików mebli — nie duplikuj takiego kodu między katalogami mebli.

## Struktura `.ai/`

Katalog `.ai/` to pamięć projektu: dzienniki zadań i wnioski. Specyfikacje mebli **nie** żyją tutaj — każda specyfikacja trzyma się w katalogu danego mebla jako `specyfikacja.md` (patrz "Struktura katalogu mebla" wyżej). **Każdy agent pracujący w tym repo musi korzystać z `.ai/` zgodnie z poniższymi zasadami — to nie jest opcjonalne.**

```
.ai/
├── runs/
│   └── YYYY-MM-DD-slug.md     # dziennik jednego zadania, uzupełniany przyrostowo
├── lessons.md                  # indeks wniosków
└── lessons/
    └── slug.md                 # pojedyncze wnioski / ustalenia / usprawnienia
```

### `.ai/runs/` — dzienniki zadań wykonywanych z AI

Jeden plik na zadanie, uzupełniany przyrostowo przez cały czas trwania zadania (nawet jeśli praca trwa kilka dni lub jest przejmowana przez kogoś innego).

**Zasady:**

1. **Utworzenie pliku.** Utwórz `.ai/runs/YYYY-MM-DD-slug.md` przy *pierwszym commicie* danego zadania. Data w nazwie to dzień rozpoczęcia zadania — nie dzień danego commita.
2. **Jeden plik na całe zadanie.** Nie zmieniaj nazwy pliku i nie twórz nowego pliku dla tego samego zadania w kolejnej sesji, nawet jeśli praca trwa wiele dni.
3. **Stały nagłówek na początku pliku**, aktualizowany na bieżąco:
   - cel/cele zadania,
   - link do specyfikacji mebla (`<nazwa_mebla>/specyfikacja.md`), jeśli istnieje,
   - linia `Status: in-progress` albo `Status: done`.
   - Status ustawiaj na `done` wyłącznie po faktycznym zakończeniu zadania.
4. **Wpis przy każdym commicie.** Na końcu pliku (nigdy nie modyfikując wcześniejszych wpisów) dopisz wpis o długości 2–5 linii zawierający:
   - datę,
   - co obejmuje ten commit,
   - decyzje podjęte lub pułapki napotkane po drodze,
   - co zostało do zrobienia.
   - Wpis przygotuj **przed commitem** i dołącz go do **tego samego commita**, którego dotyczy — nigdy nie odkładaj tego do końca sesji i nie zbieraj wpisów "zbiorczo" po czasie.
5. **Wznowienie / przejęcie zadania.** Przed kontynuowaniem pracy nad istniejącym zadaniem przeczytaj cały dotychczasowy dziennik w `.ai/runs/...` i kontynuuj zapisy w tym samym pliku.

### `.ai/lessons.md` i `.ai/lessons/` — wnioski i usprawnienia

- `.ai/lessons/slug.md` — pojedyncza notatka z wnioskiem, ustaleniem lub usprawnieniem (np. po naprawieniu nietrywialnego błędu, odkryciu pułapki w OpenSCAD, znalezieniu lepszego sposobu modelowania). Notatka ma być konkretna i zwięzła: co się stało, co było przyczyną, co zrobić inaczej następnym razem.
- `.ai/lessons.md` — jednoliniowy indeks wszystkich wpisów z `.ai/lessons/`, z linkiem do każdego.
- Zapisuj wniosek **w momencie jego odkrycia** (po naprawie błędu, po nietrywialnej decyzji, po czymś, co warto zapamiętać na przyszłość) — nie czekaj do końca zadania.
- Przed rozpoczęciem nietrywialnego zadania przeszukaj `.ai/lessons.md`, czy nie dotyczy go już jakiś zapisany wniosek.

## Planowanie, weryfikacja i wnioski (wskazówki Borisa Cherny'ego)

Trzy zasady z [10 tips from Boris Cherny](https://ykdojo.github.io/claude-code-tips/content/boris-claude-code-tips), dopasowane do istniejącego przepływu:

- **Planowanie złożonych zadań.** Zanim zaczniesz implementację złożonego zadania, przygotuj plan w specyfikacji mebla (`<nazwa_mebla>/specyfikacja.md`) — dopiero potem przechodź do kodu. Jeśli w trakcie pracy plan się rozjeżdża z rzeczywistością, wróć i zaktualizuj specyfikację, zamiast przepychać się przez problem w kodzie na siłę. Dla podzadań wymagających dużej ilości niezależnej pracy rozważ subagentów, żeby nie zaśmiecać głównego kontekstu.
- **Weryfikacja zmian.** Przed commitem/zakończeniem zadania skrytykuj własne rozwiązanie jak recenzent: czy to naprawdę poprawne i czyste rozwiązanie problemu, czy tylko prowizorka, która "działa"? Jeśli to prowizorka — przepisz na czystsze rozwiązanie, zamiast łatać dalej.
- **Wnioski po poprawkach.** Oprócz zapisu w `.ai/lessons/` (patrz wyżej), jeśli poprawka albo korekta od użytkownika wynika z błędnego sposobu pracy, a nie tylko błędu w konkretnym pliku — dopisz trwałą regułę bezpośrednio do `AGENTS.md`/`CLAUDE.md`, żeby ten błąd się nie powtórzył w kolejnych zadaniach.

## Podsumowanie obowiązków agenta

- Zaczynasz zadanie dotyczące mebla → ustal, w której fazie jest (analiza / model OpenSCAD / rzuty i formatki); nie przechodź do modelu, zanim faza analizy nie jest zamknięta specyfikacją z wymiarami.
- Zaczynasz zadanie → sprawdź, czy w katalogu mebla istnieje `specyfikacja.md`; jeśli zadanie jest kontynuacją, znajdź i przeczytaj istniejący plik w `.ai/runs/`.
- Pierwszy commit zadania → utwórz `.ai/runs/YYYY-MM-DD-slug.md` z nagłówkiem (cel, link do spec, `Status: in-progress`).
- Każdy kolejny commit → dopisz 2–5-liniowy wpis do tego samego pliku, w tym samym commicie co zmiany kodu.
- Zakończenie zadania → ustaw `Status: done` w nagłówku.
- Napotkany nietrywialny błąd, pułapka lub usprawnienie → zapisz notatkę w `.ai/lessons/` i dodaj wpis do `.ai/lessons.md`.
