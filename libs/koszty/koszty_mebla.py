#!/usr/bin/env python3
"""Koszt orientacyjny mebla: sekcja "Koszt orientacyjny" w <mebel>/formatki.md.

Użycie (z korzenia repozytorium):
    python3 libs/koszty/koszty_mebla.py <katalog_mebla>

Ilości płyt, cięcia i okleiny bierze z <mebel>/formatki.csv (skill formatki-mebla), okucia
z libs/koszty/okucia/<mebel>.json ([[opis, ilość, cena zł], ...]). Ceny płyt i usług są w stałych
niżej (szacunek, PLN brutto) — aktualizuj je, gdy masz cennik. Sekcja jest między znacznikami
<!-- koszt-orientacyjny:start --> / <!-- koszt-orientacyjny:end -->, reszta pliku zostaje.
"""
import csv, json, os, re, sys

CENA_M2 = {"płyta 18 mm": 55, "płyta 16 mm": 50, "płyta 12 mm": 45, "płyta 3 mm": 18,
           "MDF lakierowany 18 mm": 450}
ODPAD = 1.20          # +20% na rozkrój / niepełne arkusze (płyta i HDF)
CIECIE = 2.5          # zł/mb cięcia
OKLEINA = 5.0         # zł/mb oklejania ABS z obrzeżem (średnio 0,8–2 mm)
DATA = "2026-12-21"
P, Q = "<!-- koszt-orientacyjny:start -->", "<!-- koszt-orientacyjny:end -->"


def pl(x, f="%.2f"):
    return (f % x).replace(".", ",")


def main():
    m = sys.argv[1].rstrip("/")
    okucia = json.load(open(os.path.join(os.path.dirname(__file__), "okucia", os.path.basename(m) + ".json"), encoding="utf-8"))
    mat = {}
    for r in csv.DictReader(open(os.path.join(m, "formatki.csv"), encoding="utf-8-sig"), delimiter=";"):
        n = int(r["Ilość [szt.]"])
        # formatki.csv podaje wymiary w cm; dalej liczymy w mm
        L = 10 * float(r["Długość [cm]"].replace(",", ".")); W = 10 * float(r["Szerokość [cm]"].replace(",", "."))
        od = int(r["Okleina na długości (0-2)"]); osz = int(r["Okleina na szerokości (0-2)"])
        d = mat.setdefault(r["Materiał"], [0, 0, 0])
        d[0] += n * L * W / 1e6; d[1] += n * (L + W) / 1000; d[2] += n * (od * L + osz * W) / 1000
    w = ["| Pozycja | Ilość | Cena jedn. | Koszt [zł] |", "|---|---:|---:|---:|"]
    suma = {"plyty": 0, "ciecie": 0, "okleina": 0, "okucia": 0}
    for name, (pole, cie, okl) in mat.items():
        c = CENA_M2[name]
        if name.startswith("MDF"):
            k = pole * c
            w.append("| %s – fronty z lakierni (frez, lakier, cięcie) | %s m² | %d zł/m² | %.0f |" % (name, pl(pole), c, k))
        else:
            k = pole * ODPAD * c
            w.append("| %s (+%d%% na rozkrój) | %s m² | %d zł/m² | %.0f |" % (name, round((ODPAD - 1) * 100), pl(pole), c, k))
            suma["ciecie"] += cie * CIECIE
        suma["plyty"] += k
        suma["okleina"] += okl * OKLEINA
    tc = sum(v[1] for n, v in mat.items() if not n.startswith("MDF")); to = sum(v[2] for v in mat.values())
    w.append("| Cięcie (szacunek: długość + szerokość każdej formatki) | %s mb | %s zł/mb | %.0f |" % (pl(tc, "%.1f"), pl(CIECIE, "%.1f"), suma["ciecie"]))
    w.append("| Oklejanie ABS z obrzeżem | %s mb | %s zł/mb | %.0f |" % (pl(to, "%.1f"), pl(OKLEINA, "%.1f"), suma["okleina"]))
    for opis, ile, cena in okucia:
        suma["okucia"] += ile * cena
        w.append("| %s | %g szt. | %g zł | %.0f |" % (opis, ile, cena, ile * cena))
    tot = sum(suma.values())
    w += ["", "| Podsumowanie | Koszt [zł] |", "|---|---:|"]
    for k, n in [("plyty", "Płyty i fronty"), ("ciecie", "Cięcie"), ("okleina", "Okleina"), ("okucia", "Okucia")]:
        w.append("| %s | %.0f |" % (n, suma[k]))
    w.append("| **Razem (orientacyjnie)** | **%.0f** |" % round(tot, -1))
    tandem = any("Tandem" in o[0] for o in okucia)
    # Najpierw tabele, pod nimi założenia (układ formatki.md: SKILL.md skilla formatki-mebla).
    sek = P + "\n\n## Koszt orientacyjny (%s)\n\n" % DATA + "\n".join(w) + "\n\n" + (
        "Szacunek do budżetu, nie oferta. Ilości płyt, cięcia i okleiny wzięto z listy dla hurtowni powyżej. "
        "Ceny to średnie z typowych cen detalicznych brutto (forplyt.pl i podobne hurtownie płyt, sklepy z okuciami). "
        "**Nie sprawdzono ich w sieci w dniu wyceny, więc przed zamówieniem trzeba je potwierdzić w aktualnym cenniku.** "
        "Założenia:\n\n"
        "- płyta laminowana 18 mm 55 zł/m², 16 mm 50 zł/m², 12 mm 45 zł/m², HDF 3 mm 18 zł/m², plus 20% na rozkrój i niepełne arkusze;\n"
        "- cięcie 2,5 zł/mb, a długość cięcia to suma długości i szerokości każdej formatki;\n"
        "- oklejanie ABS 5 zł/mb (obrzeże z usługą, średnio dla 0,8–2 mm);\n"
        "- fronty z MDF lakierowanego 450 zł/m² w lakierni (z cięciem i frezem; forplyt ich nie lakieruje);\n"
        "- okucia w średnich cenach sklepowych (źródło przy pozycji, jeśli sprawdzone), pozostałe orientacyjnie.\n") + (
        "\nBlum Tandem to prowadnice podszufladowe. Skrzynki szuflad w modelu są liczone pod prowadnice boczne "
        "(1,3 cm luzu na stronę), więc przed zamówieniem trzeba je przeliczyć według katalogu Blum "
        "(szerokość, wysokość i wpuszczone dno).\n" if tandem else "") + "\n" + Q
    p = os.path.join(m, "formatki.md"); s = open(p, encoding="utf-8").read()
    s = s[:s.index(P)] + sek + s[s.index(Q) + len(Q):] if P in s else s.rstrip("\n") + "\n\n" + sek + "\n"
    open(p, "w", encoding="utf-8").write(s)
    print(m, {k: round(v) for k, v in suma.items()}, "razem", round(tot))


if __name__ == "__main__":
    main()
