#!/usr/bin/env python3
"""Rzuty mebla z pliku OpenSCAD: definiowanie (render.txt) i renderowanie.

Użycie (z korzenia repozytorium):
    python3 .claude/skills/render-mebla/render_mebla.py <katalog_mebla> [--plik X.scad] [--przod +Y] [--wymus-definicje]

Działanie:
  - jeśli <katalog_mebla>/render.txt istnieje -> renderuje zdefiniowane w nim rzuty i kończy,
  - jeśli nie istnieje -> definiuje rzuty (kalibruje kamery tak, by mebel zajmował 90% kadru),
    zapisuje je w render.txt, a potem je renderuje.

Wymagania wobec pliku .scad - dwa przełączniki:
  `POKAZ_OTOCZENIE = true;` + `if (POKAZ_OTOCZENIE) sciany();` (ściany, sufit, adnotacje),
  `POKAZ_FRONTY = true;` + `if (POKAZ_FRONTY) { ...fronty... }` (drzwi, wieka, szuflady).
Rzuty bez otoczenia / bez frontów dostają `-D POKAZ_OTOCZENIE=false` / `-D POKAZ_FRONTY=false`.
Wszystkie rzuty mają włączone pokazywanie krawędzi (`--view=edges`).

OpenSCAD: polecenie z $OPENSCAD (domyślnie `openscad`); jeśli nie ma $DISPLAY, a jest
`xvfb-run`, polecenie jest opakowane w `xvfb-run -a`. Sam Python 3 (stdlib), bez zależności.
"""

import argparse
import math
import os
import shutil
import struct
import subprocess
import sys
import tempfile
import zlib

ZMIENNA_OTOCZENIA = "POKAZ_OTOCZENIE"
ZMIENNA_FRONTOW = "POKAZ_FRONTY"
ROZMIAR = (1600, 1200)            # rozmiar finalnych rzutów (px)
ROZMIAR_KALIBRACJI = (400, 300)   # ta sama proporcja, mniejszy -> szybsza kalibracja
WYPELNIENIE = 0.90                # część kadru zajmowana przez mebel (w ograniczającym wymiarze)
TOLERANCJA = 0.01                 # dopuszczalne odchylenie wypełnienia po kalibracji
SCHEMAT = "Cornfield"             # schemat kolorów OpenSCAD; tło #ffffe5
TLO = (0xFF, 0xFF, 0xE5)
TIMEOUT = 900                     # s na jedno wywołanie openscad

OSIE = {"+X": (1, 0, 0), "-X": (-1, 0, 0), "+Y": (0, 1, 0), "-Y": (0, -1, 0)}


# ---------------------------------------------------------------- wektory
def dodaj(a, b): return tuple(x + y for x, y in zip(a, b))
def razy(a, k): return tuple(x * k for x in a)
def iloczyn(a, b): return sum(x * y for x, y in zip(a, b))
def wektorowy(a, b):
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])
def norm(a):
    d = math.sqrt(iloczyn(a, a))
    return tuple(x / d for x in a)


# ---------------------------------------------------------------- openscad
def polecenie_openscad():
    cmd = os.environ.get("OPENSCAD", "openscad").split()
    if not os.environ.get("DISPLAY") and shutil.which("xvfb-run"):
        cmd = ["xvfb-run", "-a"] + cmd
    return cmd


def openscad(plik_scad, wyjscie, argumenty):
    if os.path.exists(wyjscie):
        os.remove(wyjscie)
    cmd = polecenie_openscad() + ["-o", wyjscie] + argumenty + [plik_scad]
    wynik = subprocess.run(cmd, capture_output=True, text=True, timeout=TIMEOUT)
    if wynik.returncode != 0 or not os.path.exists(wyjscie):
        bledy = "\n".join(l for l in (wynik.stderr or "").splitlines() if not l.startswith("ECHO"))
        sys.exit(f"Błąd openscad ({' '.join(cmd)}):\n{bledy}")


def argumenty_rzutu(oko, cel, projekcja, otoczenie, fronty, rozmiar):
    kamera = ",".join(f"{v:.3f}" for v in tuple(oko) + tuple(cel))
    arg = [f"--camera={kamera}", f"--projection={projekcja}", "--view=edges",
           f"--imgsize={rozmiar[0]},{rozmiar[1]}", f"--colorscheme={SCHEMAT}"]
    if not otoczenie:
        arg += ["-D", f"{ZMIENNA_OTOCZENIA}=false"]
    if not fronty:
        arg += ["-D", f"{ZMIENNA_FRONTOW}=false"]
    return arg


# ---------------------------------------------------------------- STL -> obwiednia mebla
def obwiednia_stl(sciezka):
    with open(sciezka, "rb") as f:
        dane = f.read()
    punkty = []
    if dane[:5] == b"solid" and b"vertex" in dane[:4000]:
        for linia in dane.decode("ascii", "ignore").splitlines():
            linia = linia.strip()
            if linia.startswith("vertex"):
                punkty.append(tuple(float(v) for v in linia.split()[1:4]))
    else:
        n = struct.unpack_from("<I", dane, 80)[0]
        for i in range(n):
            for j in range(3):
                punkty.append(struct.unpack_from("<fff", dane, 84 + i * 50 + 12 + j * 12))
    if not punkty:
        sys.exit("Pusty STL - czy w pliku .scad jest coś poza otoczeniem?")
    return (tuple(min(p[i] for p in punkty) for i in range(3)),
            tuple(max(p[i] for p in punkty) for i in range(3)))


# ---------------------------------------------------------------- PNG -> obwiednia pikseli
def czytaj_png(sciezka):
    with open(sciezka, "rb") as f:
        dane = f.read()
    if dane[:8] != b"\x89PNG\r\n\x1a\n":
        sys.exit(f"{sciezka}: to nie jest PNG")
    pos, idat = 8, b""
    while pos < len(dane):
        dl, typ = struct.unpack_from(">I4s", dane, pos)
        tresc = dane[pos + 8: pos + 8 + dl]
        if typ == b"IHDR":
            szer, wys, glebia, typ_koloru, _, _, przeplot = struct.unpack(">IIBBBBB", tresc)
            if glebia != 8 or przeplot != 0 or typ_koloru not in (2, 6):
                sys.exit(f"{sciezka}: nieobsługiwany wariant PNG")
            bpp = 3 if typ_koloru == 2 else 4
        elif typ == b"IDAT":
            idat += tresc
        pos += 12 + dl
    surowe = zlib.decompress(idat)
    stride = szer * bpp
    wiersze, poprz = [], bytearray(stride)
    for y in range(wys):
        filtr = surowe[y * (stride + 1)]
        w = bytearray(surowe[y * (stride + 1) + 1:(y + 1) * (stride + 1)])
        if filtr == 1:
            for i in range(bpp, stride):
                w[i] = (w[i] + w[i - bpp]) & 255
        elif filtr == 2:
            for i in range(stride):
                w[i] = (w[i] + poprz[i]) & 255
        elif filtr == 3:
            for i in range(stride):
                a = w[i - bpp] if i >= bpp else 0
                w[i] = (w[i] + ((a + poprz[i]) >> 1)) & 255
        elif filtr == 4:
            for i in range(stride):
                a = w[i - bpp] if i >= bpp else 0
                b = poprz[i]
                c = poprz[i - bpp] if i >= bpp else 0
                p = a + b - c
                pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
                w[i] = (w[i] + (a if pa <= pb and pa <= pc else b if pb <= pc else c)) & 255
        wiersze.append(bytes(w))
        poprz = w
    return szer, wys, bpp, wiersze


def obwiednia_pikseli(sciezka):
    """(x0, y0, x1, y1) pikseli innych niż tło (włącznie) albo None, gdy kadr jest pusty."""
    szer, wys, bpp, wiersze = czytaj_png(sciezka)

    def tlo(w, x):
        i = x * bpp
        return abs(w[i] - TLO[0]) <= 6 and abs(w[i + 1] - TLO[1]) <= 6 and abs(w[i + 2] - TLO[2]) <= 6

    x0, y0, x1, y1 = szer, wys, -1, -1
    for y, w in enumerate(wiersze):
        lewy = next((x for x in range(szer) if not tlo(w, x)), None)
        if lewy is None:
            continue
        prawy = next(x for x in range(szer - 1, -1, -1) if not tlo(w, x))
        x0, x1, y0, y1 = min(x0, lewy), max(x1, prawy), min(y0, y), max(y1, y)
    return None if x1 < 0 else (x0, y0, x1, y1)


# ---------------------------------------------------------------- definiowanie rzutów
def kierunki(przod):
    """(opis, projekcja, wektor od celu do oka) dla każdego rzutu; front mebla zwrócony w `przod`."""
    f = OSIE[przod]
    z = (0, 0, 1)
    lewo = wektorowy(f, z)  # po lewej ręce obserwatora stojącego przed frontem i patrzącego na mebel
    # OpenSCAD ma zawsze up=+Z; przy widoku pionowym minimalne odchylenie w stronę frontu ustala
    # orientację kadru: z góry front jest na dole obrazu, a lewa strona mebla po lewej (jak w rzucie z przodu).
    eps = 1e-3
    return [
        ("z przodu", "o", f),
        ("z tyłu", "o", razy(f, -1)),
        ("z lewej", "o", lewo),
        ("z prawej", "o", razy(lewo, -1)),
        ("z góry", "o", norm(dodaj(z, razy(f, eps)))),
        ("z dołu", "o", norm(dodaj(razy(z, -1), razy(f, eps)))),
        ("perspektywa z przodu na wprost", "p", f),
        ("perspektywa 45° od lewej", "p", norm(dodaj(f, lewo))),
        ("perspektywa 45° od prawej", "p", norm(dodaj(f, razy(lewo, -1)))),
    ]


def kalibruj(plik_scad, projekcja, kierunek, cel, mn, mx, tmp):
    """Dobiera odległość kamery i przesunięcie celu tak, by mebel był wyśrodkowany i zajmował
    WYPELNIENIE kadru w ograniczającym wymiarze. Zwraca (oko, cel, wypełnienie)."""
    W, H = ROZMIAR_KALIBRACJI
    przekatna = math.dist(mn, mx)
    pionowy = abs(kierunek[2]) > 0.99
    if not pionowy:
        prawo = norm(wektorowy(razy(kierunek, -1), (0, 0, 1)))
        gora = norm(wektorowy(prawo, razy(kierunek, -1)))
        zasieg_prawo = sum(abs(prawo[i]) * (mx[i] - mn[i]) for i in range(3))
        zasieg_gora = sum(abs(gora[i]) * (mx[i] - mn[i]) for i in range(3))
    odl = 3.0 * przekatna
    png = os.path.join(tmp, "kalibracja.png")
    wyp = None
    for _ in range(15):
        oko = dodaj(cel, razy(kierunek, odl))
        openscad(plik_scad, png, argumenty_rzutu(oko, cel, projekcja, False, True, ROZMIAR_KALIBRACJI))
        bb = obwiednia_pikseli(png)
        if bb is None:
            odl *= 2.0
            continue
        x0, y0, x1, y1 = bb
        w, h = x1 - x0 + 1, y1 - y0 + 1
        wyp = max(w / W, h / H)
        dx = (x0 + x1 + 1) / 2 - W / 2   # px, dodatnie = mebel na prawo od środka
        dy = H / 2 - (y0 + y1 + 1) / 2   # px, dodatnie = mebel powyżej środka
        # w perspektywie pion zostaje nieruszony (oko na połowie wysokości mebla, patrzenie poziome,
        # więc mebel i tak jest symetryczny w pionie); widoki pionowe są ortogonalne i środek
        # obwiedni jest już dokładnie na środku kadru
        do_przesuniecia = not pionowy and (abs(dx) > 1 or (projekcja == "o" and abs(dy) > 1))
        if abs(wyp - WYPELNIENIE) <= TOLERANCJA and not do_przesuniecia:
            return oko, cel, wyp
        if do_przesuniecia:
            swiat_na_px = max(zasieg_prawo / w, zasieg_gora / h)  # dokładne w orto, przybliżone w persp.
            cel = dodaj(cel, razy(prawo, dx * swiat_na_px))
            if projekcja == "o":
                cel = dodaj(cel, razy(gora, dy * swiat_na_px))
        odl *= wyp / WYPELNIENIE
    sys.exit(f"Kalibracja nie zbiegła się (kierunek {kierunek}, projekcja {projekcja}, wypełnienie {wyp}).")


def definiuj(katalog, plik_scad, przod):
    nazwa = os.path.basename(os.path.normpath(katalog))
    with tempfile.TemporaryDirectory() as tmp:
        print("Liczę obwiednię mebla (eksport STL bez otoczenia)...", flush=True)
        stl = os.path.join(tmp, "mebel.stl")
        openscad(plik_scad, stl, ["-D", f"{ZMIENNA_OTOCZENIA}=false"])
        mn, mx = obwiednia_stl(stl)
        print(f"Obwiednia mebla: min={tuple(round(v, 2) for v in mn)} max={tuple(round(v, 2) for v in mx)}")
        srodek = tuple((a + b) / 2 for a, b in zip(mn, mx))
        kamery = []
        for opis, proj, kier in kierunki(przod):
            oko, cel, wyp = kalibruj(plik_scad, proj, kier, srodek, mn, mx, tmp)
            print(f"  {opis}: wypełnienie {wyp:.1%}", flush=True)
            kamery.append((opis, proj, oko, cel))

    linie = [
        f"# Rzuty mebla {nazwa} - zdefiniowane przez skill render-mebla (.claude/skills/render-mebla).",
        "# Kamery skalibrowane tak, by sam mebel (bez otoczenia, z frontami) był wyśrodkowany i zajmował ok. 90% kadru;",
        "# seria bez frontów używa tych samych kamer. Wszystkie rzuty z pokazanymi krawędziami (--view=edges).",
        "# Po zmianie wymiarów mebla usuń ten plik i uruchom skill ponownie, żeby przeliczyć kamery.",
        "# Wiersz: NN | opis | projekcja (o = ortogonalna, p = perspektywa) | otoczenie (tak/nie) | fronty (tak/nie) | oko x,y,z | cel x,y,z",
        f"# Wynik: render/{nazwa}-NN.png",
        f"plik = {os.path.basename(plik_scad)}",
        f"przod = {przod}",
        f"rozmiar = {ROZMIAR[0]},{ROZMIAR[1]}",
    ]
    grupy = [[k for k in kamery if k[1] == "o"], [k for k in kamery if k[1] == "p"]]
    nr = 1
    for fronty in (True, False):
        for grupa in grupy:
            for otoczenie in (True, False):
                for opis, proj, oko, cel in grupa:
                    rodzaj = "rzut " if proj == "o" else ""
                    pelny = (f"{rodzaj}{opis}, {'z otoczeniem' if otoczenie else 'bez otoczenia'}, "
                             f"{'z frontami' if fronty else 'bez frontów'}")
                    linie.append(" | ".join([
                        f"{nr:02d}", pelny, proj, "tak" if otoczenie else "nie", "tak" if fronty else "nie",
                        ",".join(f"{v:.2f}" for v in oko), ",".join(f"{v:.2f}" for v in cel)]))
                    nr += 1
    with open(os.path.join(katalog, "render.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(linie) + "\n")


# ---------------------------------------------------------------- renderowanie
def wczytaj(katalog):
    ustawienia, rzuty = {}, []
    with open(os.path.join(katalog, "render.txt"), encoding="utf-8") as f:
        for linia in f:
            linia = linia.strip()
            if not linia or linia.startswith("#"):
                continue
            if "|" in linia:
                pola = [p.strip() for p in linia.split("|")]
                if len(pola) != 7:
                    sys.exit(f"render.txt: zły wiersz (oczekiwane 7 pól, stary format?): {linia}\n"
                             "Usuń render.txt i uruchom skill ponownie, żeby zdefiniować rzuty od nowa.")
                nr, opis, proj, otoczenie, fronty, oko, cel = pola
                rzuty.append(dict(nr=nr, opis=opis, proj=proj, otoczenie=(otoczenie == "tak"),
                                  fronty=(fronty == "tak"),
                                  oko=[float(v) for v in oko.split(",")],
                                  cel=[float(v) for v in cel.split(",")]))
            else:
                k, v = [p.strip() for p in linia.split("=", 1)]
                ustawienia[k] = v
    return ustawienia, rzuty


def renderuj(katalog):
    ustawienia, rzuty = wczytaj(katalog)
    nazwa = os.path.basename(os.path.normpath(katalog))
    plik_scad = os.path.join(katalog, ustawienia["plik"])
    sprawdz_zmienna(plik_scad)
    rozmiar = tuple(int(v) for v in ustawienia.get("rozmiar", "1600,1200").split(","))
    os.makedirs(os.path.join(katalog, "render"), exist_ok=True)
    for r in rzuty:
        wyj = os.path.join(katalog, "render", f"{nazwa}-{r['nr']}.png")
        openscad(plik_scad, wyj, argumenty_rzutu(r["oko"], r["cel"], r["proj"], r["otoczenie"], r["fronty"], rozmiar))
        print(f"{wyj}  - {r['opis']}", flush=True)


def sprawdz_zmienna(plik_scad):
    with open(plik_scad, encoding="utf-8") as f:
        tresc = f.read()
    for zmienna, co in ((ZMIENNA_OTOCZENIA, "otoczenie (sciany())"), (ZMIENNA_FRONTOW, "fronty")):
        if zmienna not in tresc:
            sys.exit(f"{plik_scad}: brak zmiennej {zmienna}. Dodaj `{zmienna} = true;` "
                     f"i rysuj {co} warunkowo: `if ({zmienna}) ...` (patrz SKILL.md).")


def znajdz_scad(katalog, plik):
    if plik:
        return os.path.join(katalog, plik)
    nazwa = os.path.basename(os.path.normpath(katalog))
    kandydat = os.path.join(katalog, f"{nazwa}.scad")
    if os.path.exists(kandydat):
        return kandydat
    scady = sorted(p for p in os.listdir(katalog) if p.endswith(".scad"))
    if len(scady) == 1:
        return os.path.join(katalog, scady[0])
    sys.exit(f"Nie wiem, który plik .scad renderować w {katalog} ({scady}) - podaj --plik.")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("katalog", help="katalog mebla, np. wneka_pod_schodami")
    ap.add_argument("--plik", help="plik .scad w katalogu (domyślnie <katalog>/<katalog>.scad)")
    ap.add_argument("--przod", choices=sorted(OSIE), default="+Y",
                    help="kierunek, w który zwrócony jest front mebla (domyślnie +Y = strona pokoju)")
    ap.add_argument("--wymus-definicje", action="store_true",
                    help="zdefiniuj rzuty od nowa, nawet jeśli render.txt już istnieje")
    a = ap.parse_args()
    sciezka = os.path.join(a.katalog, "render.txt")
    if a.wymus_definicje or not os.path.exists(sciezka):
        plik_scad = znajdz_scad(a.katalog, a.plik)
        sprawdz_zmienna(plik_scad)
        definiuj(a.katalog, plik_scad, a.przod)
        print(f"Zapisano definicje rzutów: {sciezka}")
    else:
        print(f"Używam istniejących definicji rzutów: {sciezka}")
    renderuj(a.katalog)


if __name__ == "__main__":
    main()
