#!/usr/bin/env python3
"""Lista formatek mebla z pliku OpenSCAD: zgrupowane wymiary, ilości i okleina.

Użycie (z korzenia repozytorium):
    python3 .claude/skills/formatki-mebla/formatki_mebla.py <katalog_mebla> [--plik X.scad]
        [--przod +Y] [--wyjscie KATALOG] [--pokrycie 0.5]

Działanie:
  1. Uruchamia openscad trzy razy z eksportem drzewa CSG (szybko, bez renderowania geometrii):
     z frontami i bez (`-D POKAZ_FRONTY=false`), bez otoczenia, oraz raz z otoczeniem.
  2. Z logu zbiera linie `ECHO: "FORMATKA", ...` wypisywane przez moduł plyta() z libs/plyta.scad,
     a z drzewa CSG — położenie każdej formatki w układzie świata (macierze multmatrix nad
     znacznikiem `union() { cube(...) }` z plyta()).
  3. Okleina: dla formatek z jawnym parametrem `okleina` — tak, jak podano. Dla pozostałych
     (automatycznie): oklejona jest każda krawędź, poza:
       - krawędziami przylegającymi do innej płyty mebla albo do otoczenia — ściany, podłogi,
         sufitu (pokrytymi w >= --pokrycie powierzchni); z płyt mebla liczą się tylko te z tej
         samej grupy: korpus z korpusem, fronty z frontami (front nie zasłania krawędzi korpusu,
         bo się otwiera). Otoczenie = kostki z trzeciego przebiegu z POKAZ_OTOCZENIE=true;
       - krawędziami od tyłu mebla (normalna przeciwna do --przod);
       - wszystkimi krawędziami płyt cieńszych niż 8 mm (HDF).
  4. Grupuje formatki po (materiał, grubość, długość, szerokość, okleina) i zapisuje
     <katalog>/formatki.csv (dla hurtowni) i sekcję między znacznikami w <katalog>/formatki.md.

Wymiary w pliku .scad w cm, na liście w mm, zaokrąglone do 0,5 mm. Sam Python 3 (stdlib).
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
ZMIENNA_FRONTOW = "POKAZ_FRONTY"
EPS = 0.01                 # cm — tolerancja styku płyt (echo/CSG mają 6 cyfr znaczących)
MIN_OKLEJANA = 0.8         # cm — płyt cieńszych (HDF 3 mm) nie okleja się
TIMEOUT = 600
ZNACZNIK_POCZ = "<!-- formatki-mebla:start (sekcja generowana przez skill formatki-mebla — nie edytuj ręcznie) -->"
ZNACZNIK_KON = "<!-- formatki-mebla:end -->"
SCIANY = ("+X", "-X", "+Y", "-Y", "+Z", "-Z")


def blad(msg):
    print("BŁĄD: " + msg, file=sys.stderr)
    sys.exit(1)


# ---------- OpenSCAD ----------

def uruchom_openscad(plik, fronty, otoczenie=False):
    cmd = os.environ.get("OPENSCAD", "openscad")
    with tempfile.TemporaryDirectory() as tmp:
        wyj = os.path.join(tmp, "m.csg")
        args = [cmd, "-o", wyj]
        if not otoczenie:
            args += ["-D", ZMIENNA_OTOCZENIA + "=false"]
        if not fronty:
            args += ["-D", ZMIENNA_FRONTOW + "=false"]
        args.append(plik)
        try:
            p = subprocess.run(args, capture_output=True, text=True, timeout=TIMEOUT)
        except FileNotFoundError:
            blad("nie znaleziono polecenia '%s' (ustaw $OPENSCAD)" % cmd)
        if p.returncode != 0 or not os.path.exists(wyj):
            blad("openscad zakończył się błędem:\n" + p.stderr)
        with open(wyj, encoding="utf-8") as f:
            csg = f.read()
    return p.stderr, csg


def _literal(s):
    """Wartość z logu OpenSCAD -> Python (undef/true/false poza napisami)."""
    czesci = re.split(r'("(?:[^"\\]|\\.)*")', s)
    for i in range(0, len(czesci), 2):
        czesci[i] = re.sub(r"\bundef\b", "None", czesci[i])
        czesci[i] = re.sub(r"\btrue\b", "True", czesci[i])
        czesci[i] = re.sub(r"\bfalse\b", "False", czesci[i])
    return ast.literal_eval("[" + "".join(czesci) + "]")


def parsuj_echo(log):
    wynik = []
    stary_format = 0
    for linia in log.splitlines():
        if not linia.startswith("ECHO: "):
            continue
        tresc = linia[len("ECHO: "):]
        if tresc.startswith('"FORMATKA"'):
            w = _literal(tresc)
            wynik.append({"v": [float(x) for x in w[4]], "okleina": w[5], "material": w[6], "nazwa": w[7]})
        elif re.fullmatch(r"[\d.e+-]+, [\d.e+-]+, [\d.e+-]+", tresc):
            stary_format += 1
    if not wynik and stary_format:
        blad("w logu są tylko stare linie echo z plyta() (3 liczby) — plik używa starej wersji libs/plyta.scad?")
    return wynik


def _mnoz(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(4)) for j in range(4)] for i in range(4)]


JEDNOSTKOWA = [[1.0 if i == j else 0.0 for j in range(4)] for i in range(4)]
RE_WEZEL = re.compile(r"^(\w+)\((.*)\)\s*([{;])$")


def parsuj_csg(csg, wszystkie=False):
    """Zwraca listę (macierz_świata, size) dla każdego cube() bezpośrednio w union() (znacznik plyta()),
    a z wszystkie=True — dla każdego cube() w drzewie."""
    stos = [(JEDNOSTKOWA, "root")]
    kostki = []
    for surowa in csg.splitlines():
        linia = surowa.strip()
        if not linia:
            continue
        if linia == "}":
            stos.pop()
            continue
        m = RE_WEZEL.match(linia)
        if not m:
            continue
        nazwa, argumenty, koniec = m.groups()
        macierz = stos[-1][0]
        if nazwa == "multmatrix":
            macierz = _mnoz(macierz, ast.literal_eval(argumenty))
        if koniec == "{":
            stos.append((macierz, nazwa))
        elif nazwa == "cube" and (wszystkie or stos[-1][1] == "union"):
            size = [float(x) for x in ast.literal_eval(re.search(r"size\s*=\s*(\[[^\]]*\])", argumenty).group(1))]
            if "center = true" in argumenty:
                if not wszystkie:
                    blad("cube(center=true) w znaczniku plyta() — nieobsługiwane")
                macierz = _mnoz(macierz, [[1, 0, 0, -size[0] / 2], [0, 1, 0, -size[1] / 2],
                                          [0, 0, 1, -size[2] / 2], [0, 0, 0, 1]])
            kostki.append((macierz, size))
    return kostki


def polacz(echa, kostki):
    """Dopasowuje echa plyta() do kostek CSG po kolei (ta sama kolejność wartościowania) i po wymiarze."""
    j = 0
    for e in echa:
        while j < len(kostki) and any(abs(a - b) > 1e-3 * max(1, abs(a)) for a, b in zip(kostki[j][1], e["v"])):
            j += 1
        if j == len(kostki):
            blad("nie udało się dopasować formatki %s do drzewa CSG" % e["v"])
        e["macierz"] = kostki[j][0]
        j += 1


# ---------- geometria ----------

def przelicz(e):
    """Uzupełnia: obrys w świecie, oś grubości, mapowanie osi lokalnych na światowe."""
    v, m = e["v"], e["macierz"]
    rogi = []
    for i in range(8):
        p = [v[0] * (i & 1), v[1] * ((i >> 1) & 1), v[2] * ((i >> 2) & 1)]
        rogi.append([sum(m[r][k] * p[k] for k in range(3)) + m[r][3] for r in range(3)])
    e["min"] = [min(r[a] for r in rogi) for a in range(3)]
    e["max"] = [max(r[a] for r in rogi) for a in range(3)]
    # obrót osiowy? każda kolumna macierzy ma dokładnie jeden niezerowy element ±1
    osiowy = True
    e["os_swiata"] = [None] * 3    # lokalna oś -> (oś świata, znak)
    for k in range(3):
        kol = [m[r][k] for r in range(3)]
        nz = [r for r in range(3) if abs(kol[r]) > 1e-6]
        if len(nz) != 1 or abs(abs(kol[nz[0]]) - 1) > 1e-6:
            osiowy = False
            break
        e["os_swiata"][k] = (nz[0], 1 if kol[nz[0]] > 0 else -1)
    e["osiowy"] = osiowy
    e["os_grub"] = min(range(3), key=lambda k: v[k])       # lokalna
    e["grubosc"] = v[e["os_grub"]]
    e["dl"], e["szer"] = sorted((v[k] for k in range(3) if k != e["os_grub"]), reverse=True)
    return e


def klucz_obrysu(e):
    return tuple(round(x, 2) for x in e["min"] + e["max"])


def pokrycie(e, os, znak, inne):
    """Część powierzchni krawędzi (ściana świata os/znak) przylegająca do płyt z `inne`."""
    c = e["max"][os] if znak > 0 else e["min"][os]
    pozostale = [a for a in range(3) if a != os]
    pole = 1.0
    for a in pozostale:
        pole *= e["max"][a] - e["min"][a]
    if pole <= 0:
        return 0.0
    suma = 0.0
    for b in inne:
        if b is e:
            continue
        # b musi sięgać poza płaszczyznę ściany na zewnątrz płyty i zaczynać się nie dalej niż na niej
        if znak > 0:
            styka = b["min"][os] <= c + EPS and b["max"][os] > c + EPS
        else:
            styka = b["max"][os] >= c - EPS and b["min"][os] < c - EPS
        if not styka:
            continue
        wspolne = 1.0
        for a in pozostale:
            d = min(e["max"][a], b["max"][a]) - max(e["min"][a], b["min"][a])
            if d <= EPS:
                wspolne = 0.0
                break
            wspolne *= d
        suma += wspolne
    return min(1.0, suma / pole)


def okleina_jawna(e):
    o = e["okleina"]
    if isinstance(o, str):
        o = {"brak": [], "wszystkie": [s for s in SCIANY if "XYZ".index(s[1]) != e["os_grub"]]}.get(o.lower(), [o])
    sciany = []
    for s in o:
        if s not in SCIANY:
            blad("nieznana ściana okleiny %r w formatce %s (dozwolone: %s, 'brak', 'wszystkie')"
                 % (s, e["v"], ", ".join(SCIANY)))
        k = "XYZ".index(s[1])
        if k != e["os_grub"]:
            sciany.append(k)       # lokalna oś normalnej krawędzi
    return sciany


def policz_okleine(plyty, otoczenie, przod, prog):
    os_tylu = "XYZ".index(przod[1])
    znak_tylu = -1 if przod[0] == "+" else 1
    ostrzezenia = []
    for e in plyty:
        osie_krawedzi = [k for k in range(3) if k != e["os_grub"]]
        if e["okleina"] is not None:
            oklejone = okleina_jawna(e)          # lista lokalnych osi normalnych (z powtórzeniami ±)
            e["tryb"] = "ręcznie"
        elif e["grubosc"] < MIN_OKLEJANA:
            oklejone = []
            e["tryb"] = "auto"
        elif not e["osiowy"]:
            oklejone = osie_krawedzi * 2
            e["tryb"] = "auto"
            ostrzezenia.append("formatka %s obrócona nie o wielokrotność 90° — przyjęto okleinę na wszystkich "
                               "krawędziach; podaj `okleina` ręcznie" % fmt_wymiar(e))
        else:
            oklejone = []
            grupa = [b for b in plyty if b["front"] == e["front"]] + otoczenie
            for k in osie_krawedzi:
                os, zn = e["os_swiata"][k]
                for znak in (1, -1):
                    znak_swiata = zn * znak
                    if os == os_tylu and znak_swiata == znak_tylu:
                        continue
                    if pokrycie(e, os, znak_swiata, grupa) >= prog:
                        continue
                    oklejone.append(k)
            e["tryb"] = "auto"
        # krawędź o normalnej wzdłuż osi "szerokości" ma długość = dł -> krawędź długa
        dl_k = sum(1 for k in oklejone if not _os_jest_dlugosc(e, k))
        e["okl_dl"] = dl_k
        e["okl_szer"] = len(oklejone) - dl_k
    return ostrzezenia


def _os_jest_dlugosc(e, k):
    """Czy lokalna oś k jest osią długości formatki (przy kwadracie: pierwsza z osi krawędzi)."""
    osie = [a for a in range(3) if a != e["os_grub"]]
    a, b = osie
    os_dl = a if e["v"][a] >= e["v"][b] else b
    return k == os_dl


# ---------- wyjście ----------

def mm(x_cm):
    return round(x_cm * 20) / 2      # cm -> mm, do 0,5 mm


def liczba(x):
    return ("%d" % x if x == int(x) else "%.1f" % x).replace(".", ",")


def fmt_wymiar(e):
    return "%s × %s × %s mm" % (liczba(mm(e["dl"])), liczba(mm(e["szer"])), liczba(mm(e["grubosc"])))


def nazwa_materialu(e):
    return e["material"] or "płyta %s mm" % liczba(mm(e["grubosc"]))


def grupuj(plyty):
    grupy = OrderedDict()
    for e in plyty:
        k = (nazwa_materialu(e), mm(e["grubosc"]), mm(e["dl"]), mm(e["szer"]), e["okl_dl"], e["okl_szer"])
        g = grupy.setdefault(k, {"szt": 0, "nazwy": OrderedDict(), "front": False, "recznie": False})
        g["szt"] += 1
        if e["nazwa"]:
            g["nazwy"][e["nazwa"]] = g["nazwy"].get(e["nazwa"], 0) + 1
        g["front"] |= e["front"]
        g["recznie"] |= e["tryb"] == "ręcznie"
    kolejnosc = sorted(grupy.items(), key=lambda kv: (-kv[0][1], kv[0][0], -kv[0][2], -kv[0][3], -kv[0][4], -kv[0][5]))
    return kolejnosc


def opis_elementow(g):
    czesci = ["%s ×%d" % (n, c) if c > 1 else n for n, c in g["nazwy"].items()]
    if g["front"]:
        czesci.append("front")
    if g["recznie"]:
        czesci.append("okleina ręcznie")
    return ", ".join(czesci)


def zapisz_csv(sciezka, grupy):
    buf = io.StringIO()
    w = csv.writer(buf, delimiter=";", lineterminator="\n")
    w.writerow(["Lp", "Materiał", "Grubość [mm]", "Długość [mm]", "Szerokość [mm]", "Ilość [szt.]",
                "Okleina na długości (0-2)", "Okleina na szerokości (0-2)", "Elementy"])
    for i, (k, g) in enumerate(grupy, 1):
        mat, grub, dl, szer, od, osz = k
        w.writerow([i, mat, liczba(grub), liczba(dl), liczba(szer), g["szt"], od, osz, opis_elementow(g)])
    with open(sciezka, "w", encoding="utf-8-sig") as f:      # BOM -> Excel poprawnie czyta polskie znaki
        f.write(buf.getvalue())


def sekcja_md(grupy, plik_scad, przod, prog, ostrzezenia):
    linie = [ZNACZNIK_POCZ, "",
             "## Lista dla hurtowni (wygenerowana z `%s`)" % os.path.basename(plik_scad), "",
             "Wymiary w mm (zaokrąglone do 0,5 mm), długość ≥ szerokość. Okleina: liczba oklejonych krawędzi "
             "na długości / na szerokości (0–2). Automatycznie oklejone są wszystkie krawędzie poza: "
             "przylegającymi do innej płyty mebla albo do ściany/podłogi/sufitu (≥ %d%% krawędzi; fronty liczone "
             "osobno od korpusu), "
             "tylnymi (front mebla: %s) i krawędziami płyt < 8 mm (HDF). Ta sama lista jest w `formatki.csv`."
             % (round(prog * 100), przod), ""]
    mat_poprz = None
    sumy = OrderedDict()
    for i, (k, g) in enumerate(grupy, 1):
        mat, grub, dl, szer, od, osz = k
        if mat != mat_poprz:
            linie += ["", "### %s" % mat, "",
                      "| Lp | Długość | Szerokość | Szt. | Okleina dł. | Okleina szer. | Elementy |",
                      "|---:|---:|---:|---:|:---:|:---:|---|"]
            mat_poprz = mat
        linie.append("| %d | %s | %s | %d | %d | %d | %s |" % (
            i, liczba(dl), liczba(szer), g["szt"], od, osz, opis_elementow(g)))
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
    if os.path.exists(sciezka):
        with open(sciezka, encoding="utf-8") as f:
            tresc = f.read()
        if ZNACZNIK_POCZ in tresc and ZNACZNIK_KON in tresc:
            przed = tresc[:tresc.index(ZNACZNIK_POCZ)]
            po = tresc[tresc.index(ZNACZNIK_KON) + len(ZNACZNIK_KON):].lstrip("\n")
            tresc = przed + sekcja + (("\n" + po) if po else "")
            nowy = False
        else:
            tresc = tresc.rstrip("\n") + "\n\n" + sekcja
            nowy = True
    else:
        tresc = "# %s — lista formatek\n\n%s" % (tytul, sekcja)
        nowy = False
    with open(sciezka, "w", encoding="utf-8") as f:
        f.write(tresc)
    return nowy


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("katalog")
    ap.add_argument("--plik", help="plik .scad (domyślnie <katalog>/<katalog>.scad albo jedyny .scad)")
    ap.add_argument("--przod", default="+Y", choices=["+Y", "-Y", "+X", "-X"],
                    help="kierunek frontu mebla; krawędzie po przeciwnej stronie to tył (domyślnie +Y)")
    ap.add_argument("--wyjscie", help="katalog na formatki.md/.csv (domyślnie katalog mebla)")
    ap.add_argument("--pokrycie", type=float, default=0.5,
                    help="minimalna część krawędzi przylegająca do innej płyty, by jej nie oklejać (domyślnie 0.5)")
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
    for zm in (ZMIENNA_OTOCZENIA, ZMIENNA_FRONTOW):
        if not re.search(r"\b%s\s*=(?!=)" % zm, zrodlo):
            ostrzezenia.append("plik nie ma przełącznika `%s` — %s" % (zm, (
                "formatki z otoczenia (jeśli rysowane plyta()) trafią na listę" if zm == ZMIENNA_OTOCZENIA else
                "nie da się odróżnić frontów od korpusu, więc fronty przylegające do korpusu zdejmą okleinę "
                "z jego przednich krawędzi")))

    log, csg = uruchom_openscad(plik, fronty=True)
    plyty = parsuj_echo(log)
    if not plyty:
        blad("w logu openscad nie ma żadnej linii FORMATKA — czy plik używa plyta() z libs/plyta.scad?")
    polacz(plyty, parsuj_csg(csg))
    for e in plyty:
        przelicz(e)

    log2, csg2 = uruchom_openscad(plik, fronty=False)
    bez_frontow = parsuj_echo(log2)
    polacz(bez_frontow, parsuj_csg(csg2))
    korpus = {}
    for e in bez_frontow:
        przelicz(e)
        korpus[klucz_obrysu(e)] = korpus.get(klucz_obrysu(e), 0) + 1
    for e in plyty:
        k = klucz_obrysu(e)
        e["front"] = korpus.get(k, 0) == 0
        if not e["front"]:
            korpus[k] -= 1

    # otoczenie (ściany, podłoga, sufit): kostki obecne tylko w przebiegu z POKAZ_OTOCZENIE
    _, csg3 = uruchom_openscad(plik, fronty=True, otoczenie=True)
    meblowe = {}
    for m, size in parsuj_csg(csg, wszystkie=True):
        k = klucz_obrysu(przelicz({"v": size, "macierz": m}))
        meblowe[k] = meblowe.get(k, 0) + 1
    otoczenie = []
    for m, size in parsuj_csg(csg3, wszystkie=True):
        o = przelicz({"v": size, "macierz": m})
        k = klucz_obrysu(o)
        if meblowe.get(k, 0):
            meblowe[k] -= 1
        else:
            otoczenie.append(o)

    ostrzezenia += policz_okleine(plyty, otoczenie, a.przod, a.pokrycie)
    for e in plyty:
        if mm(e["dl"]) > 2800 or mm(e["szer"]) > 2100:
            ostrzezenia.append("formatka %s przekracza arkusz płyty 2800 × 2100 mm" % fmt_wymiar(e))
    grupy = grupuj(plyty)

    wyj = a.wyjscie or katalog
    os.makedirs(wyj, exist_ok=True)
    p_csv = os.path.join(wyj, "formatki.csv")
    p_md = os.path.join(wyj, "formatki.md")
    zapisz_csv(p_csv, grupy)
    dopisano = zapisz_md(p_md, sekcja_md(grupy, plik, a.przod, a.pokrycie, ostrzezenia), nazwa)

    print("Formatek: %d (%d pozycji po zgrupowaniu, w tym frontów: %d szt.)"
          % (len(plyty), len(grupy), sum(1 for e in plyty if e["front"])))
    print("Zapisano: %s" % p_csv)
    print("Zapisano: %s%s" % (p_md, " (sekcja dopisana na końcu — plik miał ręczną treść bez znaczników)"
                              if dopisano else ""))
    for o in ostrzezenia:
        print("UWAGA: " + o)


if __name__ == "__main__":
    main()
