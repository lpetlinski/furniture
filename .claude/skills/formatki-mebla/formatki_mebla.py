#!/usr/bin/env python3
"""Lista formatek mebla z pliku OpenSCAD: zgrupowane wymiary, ilości i okleina.

Użycie (z korzenia repozytorium):
    python3 .claude/skills/formatki-mebla/formatki_mebla.py <katalog_mebla> [--plik X.scad] [--wyjscie KATALOG]

Działanie:
  1. Uruchamia openscad raz (eksport CSG, bez renderowania geometrii) z `-D POKAZ_OTOCZENIE=false`,
     żeby na liście nie znalazły się płyty otoczenia.
  2. Zbiera z logu linie wypisywane przez plyta() z libs/plyta.scad:
       ECHO: "FORMATKA", długość, szerokość, grubość, okleina dł., okleina szer., material, nazwa, słoje
     (słoje = true: długość jest wzdłuż słojów, parametr `slojenie` w plyta()). Okleina jest już rozstrzygnięta w pliku .scad (parametr `okleina` w plyta(), domyślnie
     4 krawędzie, HDF bez okleiny) — skrypt niczego nie wylicza, tylko liczy i grupuje.
  3. Grupuje formatki po (materiał, grubość, długość, szerokość, okleina) i zapisuje
     <katalog>/formatki.csv (dla hurtowni) i sekcję między znacznikami w <katalog>/formatki.md.

Wymiary w pliku .scad w cm i na liście też w cm (zaokrąglone do 0,05 cm, czyli 0,5 mm); grubość płyty
w mm, jak w nazwie materiału. Sam Python 3 (stdlib).
"""

import argparse
import ast
import csv
import io
import os
import re
import subprocess
import sys
import tempfile
from collections import OrderedDict

ZMIENNA_OTOCZENIA = "POKAZ_OTOCZENIE"
TIMEOUT = 600
ARKUSZ = (2800, 2100)      # mm, maks. formatka płyty laminowanej w forplyt.pl
ARKUSZ_HDF = (2850, 2070)  # mm, maks. formatka HDF
ZNACZNIK_POCZ = "<!-- formatki-mebla:start (sekcja generowana przez skill formatki-mebla — nie edytuj ręcznie) -->"
ZNACZNIK_KON = "<!-- formatki-mebla:end -->"
# Jedyna ręczna sekcja formatki.md, przed listą dla hurtowni (patrz SKILL.md, "Układ formatki.md").
SZABLON_POZOSTALE = ("## Pozostałe elementy (nie formatki)\n\n"
                     "- do uzupełnienia ze specyfikacji: okucia, uchwyty, drążki, lustra, nóżki itp. z ilościami\n")


def blad(msg):
    print("BŁĄD: " + msg, file=sys.stderr)
    sys.exit(1)


def uruchom_openscad(plik):
    cmd = os.environ.get("OPENSCAD", "openscad")
    with tempfile.TemporaryDirectory() as tmp:
        args = [cmd, "-o", os.path.join(tmp, "m.csg"), "-D", ZMIENNA_OTOCZENIA + "=false", plik]
        try:
            p = subprocess.run(args, capture_output=True, text=True, timeout=TIMEOUT)
        except FileNotFoundError:
            blad("nie znaleziono polecenia '%s' (ustaw $OPENSCAD)" % cmd)
    if p.returncode != 0:
        blad("openscad zakończył się błędem:\n" + p.stderr)
    return p.stderr


def _literal(s):
    """Wartości z linii ECHO OpenSCAD -> lista Pythona (poza napisami undef -> None, true/false -> True/False)."""
    czesci = re.split(r'("(?:[^"\\]|\\.)*")', s)
    for i in range(0, len(czesci), 2):
        czesci[i] = re.sub(r"\bundef\b", "None", czesci[i])
        czesci[i] = re.sub(r"\btrue\b", "True", re.sub(r"\bfalse\b", "False", czesci[i]))
    return ast.literal_eval("[" + "".join(czesci) + "]")


def parsuj_echo(log):
    plyty = []
    stary_format = 0
    for linia in log.splitlines():
        if not linia.startswith("ECHO: "):
            continue
        tresc = linia[len("ECHO: "):]
        if tresc.startswith('"FORMATKA"'):
            pola = _literal(tresc)
            _, dl, szer, grub, okl_dl, okl_szer, material, nazwa = pola[:8]
            slojenie = bool(pola[8]) if len(pola) > 8 else False
            plyty.append({"dl": mm(dl), "szer": mm(szer), "grub": mm(grub), "okl_dl": okl_dl,
                          "okl_szer": okl_szer, "material": material, "nazwa": nazwa, "slojenie": slojenie})
        elif re.fullmatch(r"[\d.e+-]+, [\d.e+-]+, [\d.e+-]+", tresc):
            stary_format += 1
    if not plyty and stary_format:
        blad("w logu są tylko stare linie echo z plyta() (3 liczby) — plik używa starej wersji plyta()?")
    if not plyty:
        blad("w logu openscad nie ma żadnej linii FORMATKA — czy plik używa plyta() z libs/plyta.scad?")
    return plyty


def mm(x_cm):
    return round(x_cm * 20) / 2      # cm -> mm, do 0,5 mm


def liczba(x):
    return ("%d" % x if x == int(x) else "%.1f" % x).replace(".", ",")


def cm(x_mm):
    """mm (wewnętrznie, do 0,5 mm) -> napis w cm z przecinkiem, bez zbędnych zer (np. 1073,5 -> "107,35")."""
    return ("%.2f" % (x_mm / 10)).rstrip("0").rstrip(".").replace(".", ",")


def nazwa_materialu(e):
    return e["material"] or "płyta %s mm" % liczba(e["grub"])


def grupuj(plyty):
    grupy = OrderedDict()
    for e in plyty:
        k = (nazwa_materialu(e), e["grub"], e["dl"], e["szer"], e["okl_dl"], e["okl_szer"], e["slojenie"])
        g = grupy.setdefault(k, {"szt": 0, "nazwy": OrderedDict()})
        g["szt"] += 1
        if e["nazwa"]:
            g["nazwy"][e["nazwa"]] = g["nazwy"].get(e["nazwa"], 0) + 1
    return sorted(grupy.items(), key=lambda kv: (-kv[0][1], kv[0][0], -max(kv[0][2], kv[0][3]),
                                                 -kv[0][2], -kv[0][3], -kv[0][4], -kv[0][5]))


def materialy_ze_slojami(grupy):
    return {k[0] for k, g in grupy if k[6]}


def opis_slojow(sl):
    return "wzdłuż długości" if sl else ""


def opis_elementow(g):
    return ", ".join("%s ×%d" % (n, c) if c > 1 else n for n, c in g["nazwy"].items())


def zapisz_csv(sciezka, grupy):
    buf = io.StringIO()
    w = csv.writer(buf, delimiter=";", lineterminator="\n")
    naglowek = ["Lp", "Materiał", "Grubość [mm]", "Długość [cm]", "Szerokość [cm]", "Ilość [szt.]",
                "Okleina na długości (0-2)", "Okleina na szerokości (0-2)", "Elementy"]
    ze_slojami = bool(materialy_ze_slojami(grupy))
    if ze_slojami:
        naglowek.insert(6, "Kierunek słojów")
    w.writerow(naglowek)
    for i, (k, g) in enumerate(grupy, 1):
        mat, grub, dl, szer, od, osz, sl = k
        wiersz = [i, mat, liczba(grub), cm(dl), cm(szer), g["szt"], od, osz, opis_elementow(g)]
        if ze_slojami:
            wiersz.insert(6, opis_slojow(sl))
        w.writerow(wiersz)
    with open(sciezka, "w", encoding="utf-8-sig") as f:      # BOM -> Excel poprawnie czyta polskie znaki
        f.write(buf.getvalue())


def sekcja_md(grupy, ostrzezenia):
    linie = [ZNACZNIK_POCZ, "", "## Lista dla hurtowni"]
    mat_poprz = None
    sumy = OrderedDict()
    ze_slojami = materialy_ze_slojami(grupy)
    for i, (k, g) in enumerate(grupy, 1):
        mat, grub, dl, szer, od, osz, sl = k
        if mat != mat_poprz:
            linie += ["", "### %s" % mat, ""]
            if mat in ze_slojami:
                linie += ["Długość wzdłuż słojów, szerokość w poprzek.", "",
                          "| Lp | Długość (wzdłuż słojów) [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |"]
            else:
                linie += ["| Lp | Długość [cm] | Szerokość [cm] | Szt. | Okleina dł. | Okleina szer. | Elementy |"]
            linie += ["|---:|---:|---:|---:|:---:|:---:|---|"]
            mat_poprz = mat
        linie.append("| %d | %s | %s | %d | %d | %d | %s |" % (
            i, cm(dl), cm(szer), g["szt"], od, osz, opis_elementow(g)))
        s = sumy.setdefault(mat, [0, 0.0, 0.0])
        s[0] += g["szt"]
        s[1] += g["szt"] * dl * szer / 1e6
        s[2] += g["szt"] * (od * dl + osz * szer) / 1000
    linie += ["", "### Podsumowanie", "", "| Materiał | Formatek | Powierzchnia [m²] | Okleina [mb] |",
              "|---|---:|---:|---:|"]
    for mat, (n, pole, okl) in sumy.items():
        linie.append("| %s | %d | %s | %s |" % (mat, n, ("%.2f" % pole).replace(".", ","),
                                               ("%.1f" % okl).replace(".", ",")))
    if ostrzezenia:
        linie += ["", "Uwagi:", ""] + ["- " + o for o in ostrzezenia]
    linie += ["", ZNACZNIK_KON]
    return "\n".join(linie) + "\n"


def zapisz_md(sciezka, sekcja, tytul):
    """Zwraca True, gdy sekcja została dopisana na końcu pliku z ręczną treścią bez znaczników."""
    dopisano = False
    if os.path.exists(sciezka):
        with open(sciezka, encoding="utf-8") as f:
            tresc = f.read()
        if ZNACZNIK_POCZ in tresc and ZNACZNIK_KON in tresc:
            przed = tresc[:tresc.index(ZNACZNIK_POCZ)]
            po = tresc[tresc.index(ZNACZNIK_KON) + len(ZNACZNIK_KON):].lstrip("\n")
            tresc = przed + sekcja + (("\n" + po) if po else "")
        else:
            tresc = tresc.rstrip("\n") + "\n\n" + sekcja
            dopisano = True
    else:
        tresc = "# %s — lista formatek\n\n%s\n%s" % (tytul, SZABLON_POZOSTALE, sekcja)
    with open(sciezka, "w", encoding="utf-8") as f:
        f.write(tresc)
    return dopisano


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("katalog")
    ap.add_argument("--plik", help="plik .scad (domyślnie <katalog>/<katalog>.scad albo jedyny .scad)")
    ap.add_argument("--wyjscie", help="katalog na formatki.md/.csv (domyślnie katalog mebla)")
    a = ap.parse_args()

    katalog = a.katalog.rstrip("/")
    nazwa = os.path.basename(os.path.abspath(katalog))
    if a.plik:
        plik = a.plik if os.path.exists(a.plik) else os.path.join(katalog, a.plik)
    else:
        plik = os.path.join(katalog, nazwa + ".scad")
        if not os.path.exists(plik):
            scady = [f for f in os.listdir(katalog) if f.endswith(".scad")]
            if len(scady) != 1:
                blad("nie wiem, który plik .scad wziąć (%s) — podaj --plik" % ", ".join(scady))
            plik = os.path.join(katalog, scady[0])
    with open(plik, encoding="utf-8") as f:
        zrodlo = f.read()

    ostrzezenia = []
    if not re.search(r"\b%s\s*=(?!=)" % ZMIENNA_OTOCZENIA, zrodlo):
        ostrzezenia.append("plik nie ma przełącznika `%s` — płyty otoczenia rysowane plyta() trafią na listę"
                           % ZMIENNA_OTOCZENIA)

    plyty = parsuj_echo(uruchom_openscad(plik))
    for e in plyty:
        maks = ARKUSZ_HDF if e["grub"] < 8 else ARKUSZ
        if e["dl"] > maks[0] or e["szer"] > maks[1]:
            ostrzezenia.append("formatka %s × %s cm (grub. %s mm) przekracza arkusz %s × %s cm"
                               % (cm(e["dl"]), cm(e["szer"]), liczba(e["grub"]), cm(maks[0]), cm(maks[1])))
    grupy = grupuj(plyty)
    ze_slojami = materialy_ze_slojami(grupy)
    for k, g in grupy:
        if k[0] in ze_slojami and not k[6]:
            ostrzezenia.append("formatka %s × %s cm (%s) z materiału %s nie ma kierunku słojów (`slojenie` w plyta())"
                               % (cm(k[2]), cm(k[3]), opis_elementow(g), k[0]))

    wyj = a.wyjscie or katalog
    os.makedirs(wyj, exist_ok=True)
    p_csv = os.path.join(wyj, "formatki.csv")
    p_md = os.path.join(wyj, "formatki.md")
    zapisz_csv(p_csv, grupy)
    dopisano = zapisz_md(p_md, sekcja_md(grupy, ostrzezenia), nazwa)

    print("Formatek: %d (%d pozycji po zgrupowaniu)" % (len(plyty), len(grupy)))
    print("Zapisano: %s" % p_csv)
    print("Zapisano: %s%s" % (p_md, " (sekcja dopisana na końcu — plik miał ręczną treść bez znaczników)"
                              if dopisano else ""))
    for o in ostrzezenia:
        print("UWAGA: " + o)


if __name__ == "__main__":
    main()
