# Meble

Repozytorium projektów mebli na zamówienie, rysowanych parametrycznie w [OpenSCAD](https://openscad.org/). To nie jest jedna aplikacja — każdy mebel (albo grupa mebli, np. wyposażenie jednego pomieszczenia) jest odrębnym, samodzielnym projektem we własnym katalogu.

## Przepływ pracy

Projektowanie każdego mebla przechodzi przez trzy fazy:

1. **Analiza.** Na podstawie wymiarów ściany/pomieszczenia, miejsca przeznaczenia i typu mebla prowadzona jest dyskusja nad ostatecznym wyglądem — zwykle wiele iteracji. Faza kończy się spisaniem specyfikacji z wymiarami.
2. **Model OpenSCAD.** Specyfikacja jest przekładana na plik `.scad`, który zawiera zarówno ograniczenia otoczenia (ściany, sufit, inne elementy niebędące częścią mebla), jak i sam projektowany mebel.
3. **Rzuty i formatki.** Z modelu generowane są rzuty (widoki) do dyskusji nad poprawkami oraz lista formatek — wymiarów płyt potrzebnych do zbudowania mebla.

## Struktura repozytorium

```
.
├── <nazwa_mebla>/        # jeden katalog na mebel (lub grupę mebli), np. garderoba/, spizarnia/
│   ├── <nazwa_mebla>.scad    # model: ograniczenia otoczenia + mebel
│   ├── ...                    # specyfikacja, rzuty, lista formatek
├── libs/                  # wspólne moduły OpenSCAD używane przez modele mebli
└── AGENTS.md / CLAUDE.md  # zasady pracy dla agentów AI w tym repo
```

Aktualne projekty: `domek/`, `domek_narzedziowy/`, `duza_garderoba/`, `garderoba/`, `lazienka_gora/`, `spizarnia/`, `szopka_na_drewno/`.

## Praca z agentami AI

Zasady pracy agentów AI w tym repozytorium (pamięć projektu `.ai/`, specyfikacje, dzienniki zadań, wnioski) są opisane w [`AGENTS.md`](AGENTS.md).

## Wymagania

- [OpenSCAD](https://openscad.org/) do otwierania, edycji i renderowania plików `.scad`.
