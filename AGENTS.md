# AGENTS.md

Instrukcje dla agentów AI pracujących w tym repozytorium. Repozytorium zawiera modele OpenSCAD (`.scad`) elementów domu i wyposażenia (domek, garderoby, spiżarnia, szopka itd.) oraz bibliotekę wspólną w `libs/`.

Ten plik jest zsynchronizowany z `CLAUDE.md` — jeśli zmieniasz jedno, zaktualizuj też drugie, treść ma być identyczna.

## Struktura `.ai/`

Katalog `.ai/` to pamięć projektu: specyfikacje (SDD), dzienniki zadań i wnioski. **Każdy agent pracujący w tym repo musi z niego korzystać zgodnie z poniższymi zasadami — to nie jest opcjonalne.**

```
.ai/
├── specs/
│   ├── YYYY-MM-DD-slug.md     # aktywne specyfikacje
│   ├── implemented/           # specyfikacje w pełni wdrożone
│   └── archive/                # specyfikacje nieaktualne / zarzucone / zastąpione
├── runs/
│   └── YYYY-MM-DD-slug.md     # dziennik jednego zadania, uzupełniany przyrostowo
├── lessons.md                  # indeks wniosków
└── lessons/
    └── slug.md                 # pojedyncze wnioski / ustalenia / usprawnienia
```

### `.ai/specs/` — specyfikacje (Spec-Driven Development)

- Nazwa pliku specyfikacji: `YYYY-MM-DD-slug.md`, gdzie data to dzień utworzenia specyfikacji.
- Gdy specyfikacja zostanie w pełni wdrożona, przenieś jej plik do `.ai/specs/implemented/` (bez zmiany nazwy).
- Gdy specyfikacja jest nieaktualna, zarzucona lub zastąpiona inną — przenieś ją do `.ai/specs/archive/` (bez zmiany nazwy).
- Jeśli zadanie, które wykonujesz, realizuje jakąś specyfikację, zawsze linkuj do niej z dziennika zadania (`.ai/runs/...`).

### `.ai/runs/` — dzienniki zadań wykonywanych z AI

Jeden plik na zadanie, uzupełniany przyrostowo przez cały czas trwania zadania (nawet jeśli praca trwa kilka dni lub jest przejmowana przez kogoś innego).

**Zasady:**

1. **Utworzenie pliku.** Utwórz `.ai/runs/YYYY-MM-DD-slug.md` przy *pierwszym commicie* danego zadania. Data w nazwie to dzień rozpoczęcia zadania — nie dzień danego commita.
2. **Jeden plik na całe zadanie.** Nie zmieniaj nazwy pliku i nie twórz nowego pliku dla tego samego zadania w kolejnej sesji, nawet jeśli praca trwa wiele dni.
3. **Stały nagłówek na początku pliku**, aktualizowany na bieżąco:
   - cel/cele zadania,
   - link do specyfikacji w `.ai/specs/` (jeśli istnieje),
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

Trzy zasady z [10 tips from Boris Cherny](https://ykdojo.github.io/claude-code-tips/content/boris-claude-code-tips), dopasowane do istniejącego przepływu SDD:

- **Planowanie złożonych zadań.** Zanim zaczniesz implementację złożonego zadania, przygotuj plan w specyfikacji (`.ai/specs/...`) — dopiero potem przechodź do kodu. Jeśli w trakcie pracy plan się rozjeżdża z rzeczywistością, wróć i zaktualizuj specyfikację, zamiast przepychać się przez problem w kodzie na siłę. Dla podzadań wymagających dużej ilości niezależnej pracy rozważ subagentów, żeby nie zaśmiecać głównego kontekstu.
- **Weryfikacja zmian.** Przed commitem/zakończeniem zadania skrytykuj własne rozwiązanie jak recenzent: czy to naprawdę poprawne i czyste rozwiązanie problemu, czy tylko prowizorka, która "działa"? Jeśli to prowizorka — przepisz na czystsze rozwiązanie, zamiast łatać dalej.
- **Wnioski po poprawkach.** Oprócz zapisu w `.ai/lessons/` (patrz wyżej), jeśli poprawka albo korekta od użytkownika wynika z błędnego sposobu pracy, a nie tylko błędu w konkretnym pliku — dopisz trwałą regułę bezpośrednio do `AGENTS.md`/`CLAUDE.md`, żeby ten błąd się nie powtórzył w kolejnych zadaniach.

## Podsumowanie obowiązków agenta

- Zaczynasz zadanie → sprawdź, czy istnieje dotycząca go specyfikacja w `.ai/specs/`; jeśli zadanie jest kontynuacją, znajdź i przeczytaj istniejący plik w `.ai/runs/`.
- Pierwszy commit zadania → utwórz `.ai/runs/YYYY-MM-DD-slug.md` z nagłówkiem (cel, link do spec, `Status: in-progress`).
- Każdy kolejny commit → dopisz 2–5-liniowy wpis do tego samego pliku, w tym samym commicie co zmiany kodu.
- Zakończenie zadania → ustaw `Status: done` w nagłówku; jeśli realizowało specyfikację, przenieś ją do `.ai/specs/implemented/`.
- Napotkany nietrywialny błąd, pułapka lub usprawnienie → zapisz notatkę w `.ai/lessons/` i dodaj wpis do `.ai/lessons.md`.
