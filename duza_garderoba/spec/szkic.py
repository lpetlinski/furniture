#!/usr/bin/env python3
# Szkic poglądowy dużej garderoby (skill szkic-mebla), zgodny z duza_garderoba.scad.
# Dwie ściany: A (z kominem: regał, biurko z półkami) i B (szafa z wieszakami pod skosem, szafa z półkami).
# Każda ściana ma widok z przodu od strony pokoju, przekrój boczny, rzut z góry i komplet wymiarów.
# Użycie: python3 spec/szkic.py <wyjście.html>     (HTML z osadzonym SVG; wymiary w cm)
# preview.png: python3 .claude/skills/szkic-mebla/szkic_mebla.py duza_garderoba --preview
#
# X rośnie w prawo tak, jak widzi obserwator w pokoju (x=0 to lewa ściana). W duza_garderoba.scad
# front jest w -Y, więc tam też +X jest po prawej obserwatora i X-y się zgadzają.
# Wymiary w świetle, szczeliny drzwi i luzy pod skosem liczy skrypt z parametrów; nie wpisuj ich ręcznie.
import sys

# ======================= PARAMETRY (z duza_garderoba.md / .scad) =======================
TYTUL = "Duża garderoba"
T = 1.8                          # płyta 18 mm
TB = 0.3                         # HDF 3 mm
SZCZ = 0.4                       # szczelina frontów 4 mm
H_POK = 285                      # wysokość pomieszczenia (płaski sufit)
KOLANO = 165                     # ścianka kolankowa
SKOS = 147                       # poziomy zasięg skosu (od 165 do 285)

# --- ściana A (z kominem), x = 0 lewa ściana, skos przy prawej ---
A_W = 89.5 + 58 + 162.5          # 310
REG_W = 89.5                     # regał od lewej ściany do komina
REG_GL = 49
REG_POLKI = [40, 80, 120, 160, 200, 240]   # spody półek
WSP_GL = 10                      # wsporniki (listwy) przy kominie: przód i tył
KOM_X0, KOM_W, KOM_GL = 89.5, 58, 49
BIU_X0 = KOM_X0 + KOM_W          # 147,5 – biurko od komina do ścianki kolankowej
BIU_X1 = A_W
BIU_GL = 55                      # blat
BIU_Z = 74                       # spód blatu
OBRZ = 10                        # obrzeże pod blatem
POL_Z0 = BIU_Z + 60              # 134 – spód najniższej półki nad biurkiem
POL_GL, POL_DZ = 30, 35          # głębokość półek, rozstaw płyt
POL_REG_SW = 88.2                # regał nad biurkiem przy kominie: światło
POL_G_DO_KOLANA = 10             # górna niska półka kończy się 10 od ścianki kolankowej

# --- ściana B (szafy), skos przy lewej ---
B_W = 312
SW_W, SW_D = 147, 55             # szafa z wieszakami: szerokość, głębokość z tyłem i drzwiami
SW_COKOL, SW_COKOL_COFN = 10, 5
SW_H = KOLANO - 1                # 164: 1 cm do ścianki kolankowej
SW_POLKA_SW = 25                 # światło rzędu 4 szuflad na dole
SZUF_LUZ, SZUF_H, SZUF_DL, SZUF_PODN = 1.3, 18, 50, 1.5   # skrzynka szuflady: luz na prowadnicę, wys. boków, długość, podniesienie
SW_DRAZEK_Z = 155
SW_NAD_H = 40                    # nadstawka: światło
SW_NAD_X0 = 52.5                 # półka nadstawki od x = 52,5 (skos)
SZ_X0, SZ_W, SZ_GL = 147, 165, 42   # szafa z półkami
NOZKI = 10                       # cokół (dno szafy na 10)
SZ_PRZ = 40                      # światło przedziałów szafy
SZ_N_DOL = 4
SZ_GORA_H = 100

# ======================= OBLICZENIA =======================
def sufit_A(x): return H_POK if x <= A_W - SKOS else KOLANO + (A_W - x) * (H_POK - KOLANO) / SKOS
def sufit_B(x): return H_POK if x >= SKOS else KOLANO + x * (H_POK - KOLANO) / SKOS

REG_PW = REG_W - T
WSP_H = max(REG_POLKI) + 10
POL_Z = [POL_Z0 + i * POL_DZ for i in range(3)]      # spody płyt regału nad biurkiem
POL_TOP = POL_Z[-1] + T
POL_XR1 = BIU_X0 + POL_REG_SW + 2 * T                # prawa krawędź regału nad biurkiem
POL_G_X1 = BIU_X1 - POL_G_DO_KOLANA                  # koniec górnej niskiej półki

SW_D_KORP = SW_D - TB - T                            # korpus bez tyłu i drzwi
SW_PRZEG = (SW_W - T) / 2                            # przegroda w osi (lewa krawędź)
SW_KOM = SW_PRZEG - T                                # światło komory
SW_WG = SW_H - T                                     # spód wieńca górnego
SW_ZP = SW_COKOL + T + SW_POLKA_SW                   # spód półki nad przegródkami
SW_PRZEGR = [T + (SW_KOM - T) / 2, SW_PRZEG + T + (SW_KOM - T) / 2]   # przegródki dolne
SW_PRZEGR_SW = (SW_KOM - T) / 2                      # światło przegródki
SW_NAD_Z = SW_H + SW_NAD_H                           # spód półki nadstawki
def front_zakres(a, b, sa, sb):
    o = lambda s: SZCZ / 2 if s == "front" else 0 if s == "wolna" else SZCZ
    return a + o(sa), b - o(sb)
SW_DRZWI = [front_zakres(0, SW_W / 2, "sciana", "front"), front_zakres(SW_W / 2, SW_W, "front", "korpus")]
SW_ZGR = SW_ZP + T / 2                               # granica frontów szuflad i drzwi (oś półki)
SW_DRZWI_Z = front_zakres(SW_ZGR, SW_H, "front", "wolna")
SW_SZUF_XS = [i * SW_W / 4 for i in range(5)]        # 4 równe pola frontów szuflad
SW_SZUF = [front_zakres(SW_SZUF_XS[i], SW_SZUF_XS[i + 1], "sciana" if i == 0 else "front", "korpus" if i == 3 else "front") for i in range(4)]
SW_SZUF_Z = front_zakres(SW_COKOL, SW_ZGR, "wolna", "front")
SZUF_SZ = SW_PRZEGR_SW - 2 * SZUF_LUZ                # szerokość skrzynki
SZUF_Z0 = SW_COKOL + T + SZUF_PODN                   # spód skrzynki (dno HDF)
SZUF_Z1 = SZUF_Z0 + TB + SZUF_H

SZ_X1 = SZ_X0 + SZ_W
SZ_DZ = SZ_PRZ + T
SZ_Z = [NOZKI + i * SZ_DZ for i in range(SZ_N_DOL + 1)]
SZ_DOL_TOP = SZ_Z[-1] + T
SZ_ZG = [SZ_DOL_TOP + SZ_PRZ, SZ_DOL_TOP + SZ_PRZ + SZ_DZ]
SZ_TOP = SZ_DOL_TOP + SZ_GORA_H
SZ_PRZEG = SZ_X0 + SZ_W / 2

def cm_(v): return f"{round(v, 2):g}".replace(".", ",")
LUZY = [
    ("A: regał nad biurkiem przy kominie (x = %s)" % cm_(POL_XR1), sufit_A(POL_XR1) - POL_TOP),
    ("A: koniec górnej niskiej półki (x = %s)" % cm_(POL_G_X1), sufit_A(POL_G_X1) - (POL_Z[1] + T)),
    ("A: niska półka dolna przy ściance kolankowej", sufit_A(BIU_X1) - (POL_Z[0] + T)),
    ("B: szafa z wieszakami przy ściance kolankowej (x = 0)", sufit_B(0) - SW_H),
    ("B: koniec półki nadstawki (x = %s)" % cm_(SW_NAD_X0), sufit_B(SW_NAD_X0) - (SW_NAD_Z + T)),
    ("B: szafa z półkami do sufitu", H_POK - SZ_TOP),
]

# ======================= RYSOWANIE =======================
S = 2.6
DREWNO = "#e8d2a8"; OTOCZ = "#e2e2e2"; OTOCZ_S = "#888"; KRESKA = "5,3"
WYM = "#c00"; WYM2 = "#06c"; WYM3 = "#080"; FONT = 'font-family="DejaVu Sans, sans-serif"'
out = []

def cm(v):
    s = f"{round(v, 2):g}"
    return s.replace(".", ",")

class Widok:
    """Widok: poziomo x (cm), pionowo z (front/przekrój, w górę) albo d (rzut z góry, d = odległość od ściany tylnej, w dół)."""
    def __init__(s, ox, oy, vmax, plan=False, sx=1.0):
        s.ox, s.oy, s.vmax, s.plan, s.sx = ox, oy, vmax, plan, sx
    def X(s, x): return s.ox + x * S * s.sx
    def Y(s, v): return s.oy + (v * S if s.plan else (s.vmax - v) * S)

def rect(w, x0, v0, x1, v1, fill, stroke="#333", sw=1, dash=None, op=1):
    xa, xb = sorted((w.X(x0), w.X(x1))); ya, yb = sorted((w.Y(v0), w.Y(v1)))
    d = f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<rect x="{xa:.1f}" y="{ya:.1f}" width="{xb-xa:.1f}" height="{yb-ya:.1f}" fill="{fill}" '
               f'fill-opacity="{op}" stroke="{stroke}" stroke-width="{sw}"{d}/>')
def poly(w, pts, fill, stroke=OTOCZ_S, dash=KRESKA, op=1):
    p = " ".join(f"{w.X(x):.1f},{w.Y(v):.1f}" for x, v in pts)
    out.append(f'<polygon points="{p}" fill="{fill}" fill-opacity="{op}" stroke="{stroke}" stroke-dasharray="{dash}"/>')
def line(w, x0, v0, x1, v1, kolor="#333", sw=1, dash=None):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<line x1="{w.X(x0):.1f}" y1="{w.Y(v0):.1f}" x2="{w.X(x1):.1f}" y2="{w.Y(v1):.1f}" stroke="{kolor}" stroke-width="{sw}"{d}/>')
def text(w, x, v, t, size=10, color="#222", anchor="middle", dy=0, bold=False):
    b = ' font-weight="bold"' if bold else ''
    out.append(f'<text x="{w.X(x):.1f}" y="{w.Y(v)+dy:.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}"{b} {FONT}>{t}</text>')
def tekst_px(x, y, t, size=10, color="#222", anchor="start", bold=False):
    b = ' font-weight="bold"' if bold else ''
    out.append(f'<text x="{x:.1f}" y="{y:.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}"{b} {FONT}>{t}</text>')
def plyta(w, x0, v0, x1, v1, op=1): rect(w, x0, v0, x1, v1, DREWNO, op=op)
def ukryta(w, x0, v0, x1, v1, kolor="#8a6a3a"): rect(w, x0, v0, x1, v1, "none", kolor, 1, "3,2")
def otoczenie(w, x0, v0, x1, v1, opis=None, size=9):
    rect(w, x0, v0, x1, v1, OTOCZ, OTOCZ_S, 1, KRESKA)
    if opis: text(w, (x0 + x1) / 2, (v0 + v1) / 2, opis, size, "#666", dy=4)

def wym_h(w, x0, x1, v, etykieta, dy, kolor=WYM, size=10):
    """Wymiar poziomy: linia przesunięta o dy px od poziomu v (linie pomocnicze od v)."""
    y0 = w.Y(v); y = y0 + dy
    out.append(f'<line x1="{w.X(x0):.1f}" y1="{y:.1f}" x2="{w.X(x1):.1f}" y2="{y:.1f}" stroke="{kolor}"/>')
    for x in (x0, x1):
        out.append(f'<line x1="{w.X(x):.1f}" y1="{y0:.1f}" x2="{w.X(x):.1f}" y2="{y + (4 if dy > 0 else -4):.1f}" '
                   f'stroke="{kolor}" stroke-width="0.5" stroke-dasharray="2,2"/>')
        out.append(f'<line x1="{w.X(x)-3:.1f}" y1="{y+3:.1f}" x2="{w.X(x)+3:.1f}" y2="{y-3:.1f}" stroke="{kolor}" stroke-width="1.3"/>')
    if etykieta:
        tekst_px((w.X(x0) + w.X(x1)) / 2, y - 3, etykieta, size, kolor, "middle")
def lancuch_h(w, xs, v, dy, kolor=WYM, min_px=22, size=10, opisy=None):
    for i, (a, b) in enumerate(zip(xs, xs[1:])):
        e = cm(b - a) if (abs(b - a) * S * w.sx >= min_px) else ""
        if opisy and opisy.get(i): e = opisy[i] if e else ""
        wym_h(w, a, b, v, e, dy, kolor, size)
def wym_v(w, x, v0, v1, etykieta, dx, kolor=WYM, size=10):
    """Wymiar pionowy: linia przesunięta o dx px od x; etykieta obrócona wzdłuż linii."""
    x0 = w.X(x); xx = x0 + dx
    out.append(f'<line x1="{xx:.1f}" y1="{w.Y(v0):.1f}" x2="{xx:.1f}" y2="{w.Y(v1):.1f}" stroke="{kolor}"/>')
    for v in (v0, v1):
        out.append(f'<line x1="{x0:.1f}" y1="{w.Y(v):.1f}" x2="{xx + (4 if dx > 0 else -4):.1f}" y2="{w.Y(v):.1f}" '
                   f'stroke="{kolor}" stroke-width="0.5" stroke-dasharray="2,2"/>')
        out.append(f'<line x1="{xx-3:.1f}" y1="{w.Y(v)+3:.1f}" x2="{xx+3:.1f}" y2="{w.Y(v)-3:.1f}" stroke="{kolor}" stroke-width="1.3"/>')
    if etykieta:
        cy = (w.Y(v0) + w.Y(v1)) / 2; cx = xx - 4
        out.append(f'<text x="{cx:.1f}" y="{cy:.1f}" font-size="{size}" text-anchor="middle" fill="{kolor}" {FONT} '
                   f'transform="rotate(-90 {cx:.1f} {cy:.1f})">{etykieta}</text>')
def lancuch_v(w, x, vs, dx, kolor=WYM, min_px=16, size=10, opisy=None):
    for i, (a, b) in enumerate(zip(vs, vs[1:])):
        e = cm(abs(b - a)) if abs(b - a) * S >= min_px else ""
        if opisy and opisy.get(i) and e: e = opisy[i]
        wym_v(w, x, a, b, e, dx, kolor, size)
def poziom(w, x_od, x, v, etykieta, kolor=WYM3):
    """Kreska poziomu z wysokością od podłogi, opis po prawej."""
    out.append(f'<line x1="{w.X(x_od):.1f}" y1="{w.Y(v):.1f}" x2="{w.X(x):.1f}" y2="{w.Y(v):.1f}" stroke="{kolor}" '
               f'stroke-width="0.6" stroke-dasharray="1,3"/>')
    tekst_px(w.X(x) + 3, w.Y(v) + 3.5, etykieta, 9, kolor)

def tytul_widoku(w, x, v, t): text(w, x, v, t, 12, "#000", "start", bold=True)
def drzwi(w, x0, z0, x1, z1, zawias):
    """Drzwi półprzezroczyste (widać wnętrze i jego wymiary); uchwyt po stronie przeciwnej do zawiasu."""
    rect(w, x0, z0, x1, z1, "#7fb0e0", "#245", 1.4, op=0.18)
    hx = x1 - 4 if zawias == "L" else x0 + 4
    line(w, hx, 95, hx, 115, "#222", 3)

# ------------------------------------------------------------------ ŚCIANA A
OXA = 150; OYA = 110
FA = Widok(OXA, OYA, H_POK + 15)
tytul_widoku(FA, -10, H_POK + 22, "Ściana A (z kominem): widok z przodu od strony pokoju")
x_sk = A_W - SKOS
poly(FA, [(0, 0), (A_W, 0), (A_W, KOLANO), (x_sk, H_POK), (0, H_POK)], "#f5f5f5", "#aaa", "6,4")
otoczenie(FA, -6, 0, 0, H_POK)
otoczenie(FA, A_W, 0, A_W + 6, KOLANO)
poly(FA, [(-6, H_POK), (x_sk, H_POK), (A_W, KOLANO), (A_W + 6, KOLANO), (A_W + 6, KOLANO + 6),
          (x_sk, H_POK + 8), (-6, H_POK + 8)], OTOCZ)
text(FA, (x_sk + A_W) / 2 + 22, (H_POK + KOLANO) / 2 + 12, "skos sufitu", 9, "#666")
otoczenie(FA, KOM_X0, 0, KOM_X0 + KOM_W, H_POK)
for i, t in enumerate(["komin", f"{cm(KOM_W)} × {cm(KOM_GL)}", "(wystaje", "ze ściany)"]):
    text(FA, KOM_X0 + KOM_W / 2, 150 - i * 6, t, 9, "#666")
# 1. regał przy kominie
for z in REG_POLKI: plyta(FA, 0, z, REG_PW, z + T)
plyta(FA, REG_PW, 0, REG_W, WSP_H)
for a, b in zip([0] + [z + T for z in REG_POLKI], REG_POLKI):
    text(FA, REG_PW / 2, (a + b) / 2, f"{cm(b - a)} w świetle", 9, dy=3)
text(FA, REG_PW / 2, REG_POLKI[-1] + T + 14, f"{cm(H_POK - REG_POLKI[-1] - T)} do sufitu", 9, "#666", dy=3)
text(FA, REG_PW / 2, H_POK - 8, "1. regał otwarty", 10, bold=True)
text(FA, REG_PW / 2, H_POK - 15, "(półki na lewej ścianie", 8, "#555")
text(FA, REG_PW / 2, H_POK - 20, f"i listwach {cm(T)} × {cm(WSP_GL)} przy kominie)", 8, "#555")
text(FA, 1, REG_POLKI[-1] + T + 4, "półki regału: spody na " + ", ".join(cm(z) for z in REG_POLKI), 8, WYM, "start")
# 2. biurko
plyta(FA, BIU_X0, BIU_Z, BIU_X1, BIU_Z + T)
plyta(FA, BIU_X0, BIU_Z - OBRZ, BIU_X0 + T, BIU_Z); plyta(FA, BIU_X1 - T, BIU_Z - OBRZ, BIU_X1, BIU_Z)
ukryta(FA, BIU_X0 + T, BIU_Z - OBRZ, BIU_X1 - T, BIU_Z)
text(FA, (BIU_X0 + BIU_X1) / 2, BIU_Z - 6, f"obrzeże {cm(OBRZ)} przy ścianie (z tyłu)", 8, "#8a6a3a")
text(FA, (BIU_X0 + BIU_X1) / 2, 40, "2. biurko (blat na obrzeżach,", 10, bold=True)
text(FA, (BIU_X0 + BIU_X1) / 2, 33, "przykręcony do komina i ścianki kolankowej)", 9, "#555")
text(FA, (BIU_X0 + BIU_X1) / 2, (BIU_Z + T + POL_Z0) / 2, f"{cm(POL_Z0 - BIU_Z - T)} nad blatem", 9, dy=3)
# 3. półki nad biurkiem
for z in POL_Z: plyta(FA, BIU_X0 + T, z, POL_XR1 - T, z + T)
plyta(FA, BIU_X0, POL_Z0, BIU_X0 + T, POL_TOP); plyta(FA, POL_XR1 - T, POL_Z0, POL_XR1, POL_TOP)
plyta(FA, POL_XR1, POL_Z0, POL_XR1 + T, POL_Z[1] + T)
plyta(FA, POL_XR1 + T, POL_Z[0], BIU_X1, POL_Z[0] + T)
plyta(FA, POL_XR1 + T, POL_Z[1], POL_G_X1, POL_Z[1] + T)
for i in range(2):
    a, b = POL_Z[i] + T, POL_Z[i + 1]
    text(FA, (BIU_X0 + POL_XR1) / 2, (a + b) / 2, f"{cm(b - a)} w świetle", 9, dy=3)
text(FA, (POL_XR1 + BIU_X1) / 2 - 8, (POL_Z[0] + T + POL_Z[1]) / 2, cm(POL_Z[1] - POL_Z[0] - T), 9, dy=3)
text(FA, (BIU_X0 + POL_XR1) / 2, POL_TOP + 13, "3. półki nad biurkiem (gł. 30)", 10, bold=True)
# wymiary poziome
lancuch_h(FA, [0, REG_PW, REG_W, BIU_X0, BIU_X1], 0, 22, opisy={2: f"komin {cm(KOM_W)}", 3: f"biurko {cm(BIU_X1 - BIU_X0)}"})
text(FA, REG_W, 0, f"listwa {cm(T)}", 8, WYM, dy=22 + 12)
lancuch_h(FA, [BIU_X0, BIU_X0 + T, BIU_X1 - T, BIU_X1], BIU_Z - OBRZ, 16, WYM2)
wym_h(FA, 0, A_W, 0, f"ściana A {cm(A_W)}", 66, "#000")
lancuch_h(FA, [BIU_X0, BIU_X0 + T, POL_XR1 - T, POL_XR1, POL_XR1 + T, BIU_X1], POL_Z0, 18, WYM2, 14)
lancuch_h(FA, [POL_XR1 + T, POL_G_X1, BIU_X1], POL_Z[1] + T, -8, WYM2, 14)
wym_h(FA, BIU_X0, POL_XR1, POL_TOP, f"regał {cm(POL_XR1 - BIU_X0)}", -18, WYM)
wym_h(FA, x_sk, A_W, H_POK, f"zasięg skosu {cm(SKOS)}", -26, "#666")
wym_h(FA, 0, x_sk, H_POK, f"płaski sufit {cm(x_sk)}", -26, "#666")
# wymiary pionowe
lancuch_v(FA, 0, [0] + sum([[z, z + T] for z in REG_POLKI], []) + [H_POK], -30)
wym_v(FA, 0, 0, WSP_H, f"listwy przy kominie {cm(WSP_H)}", -55, WYM2)
wym_v(FA, 0, 0, H_POK, f"wysokość pomieszczenia {cm(H_POK)}", -80, "#000")
lancuch_v(FA, A_W, [0, BIU_Z - OBRZ, BIU_Z, BIU_Z + T, POL_Z[0], POL_Z[0] + T, POL_Z[1], POL_Z[1] + T, POL_Z[2], POL_TOP], 30)
wym_v(FA, A_W, 0, KOLANO, f"ścianka kolankowa {cm(KOLANO)}", 55, "#000")
for z, l in [(BIU_Z + T, "blat"), (BIU_Z - OBRZ, "obrzeże"), (POL_Z[0], "półka"), (POL_Z[1], "półka"), (POL_TOP, "góra regału")]:
    poziom(FA, BIU_X1, A_W + 30, z, f"{cm(z)} {l}")

# przekrój boczny A (przez biurko i regał nad nim)
XA_PRZ = 200
PAs = Widok(FA.X(A_W) + 240, OYA, H_POK + 15, sx=1.4)
tytul_widoku(PAs, -6, H_POK + 22, f"Ściana A: przekrój boczny (x = {XA_PRZ})")
text(PAs, -6, H_POK + 22, "ściana tylna po lewej, pokój po prawej", 9, "#555", "start", dy=14)
otoczenie(PAs, -5, 0, 0, sufit_A(XA_PRZ))
line(PAs, -5, sufit_A(XA_PRZ), 70, sufit_A(XA_PRZ), OTOCZ_S, 1, KRESKA)
text(PAs, 66, sufit_A(XA_PRZ), f"skos na x = {XA_PRZ}: {cm(round(sufit_A(XA_PRZ), 1))}", 8, "#666", "end", dy=-4)
rect(PAs, 0, 0, KOM_GL, H_POK, "none", "#999", 1, "8,3")
text(PAs, KOM_GL - 1, 30, "lico komina (w tle)", 8, "#888", "end")
plyta(PAs, 0, BIU_Z, BIU_GL, BIU_Z + T)
plyta(PAs, 0, BIU_Z - OBRZ, T, BIU_Z)
ukryta(PAs, T, BIU_Z - OBRZ, BIU_GL, BIU_Z)
for z in POL_Z: plyta(PAs, 0, z, POL_GL, z + T)
ukryta(PAs, 0, POL_Z0, POL_GL, POL_TOP)
lancuch_h(PAs, [0, POL_GL], POL_TOP, -10)
lancuch_h(PAs, [0, T, KOM_GL, BIU_GL], 0, 22, min_px=14)
text(PAs, BIU_GL / 2, BIU_Z + T, f"blat {cm(BIU_GL)}", 9, dy=-4)
text(PAs, T + 1, BIU_Z - OBRZ - 6, f"obrzeże tylne {cm(T)} × {cm(OBRZ)}", 8, "#8a6a3a", "start")
text(PAs, KOM_GL, 0, "blat wystaje 6 przed komin", 8, "#555", "middle", dy=38)
lancuch_v(PAs, BIU_GL, [0, BIU_Z - OBRZ, BIU_Z, BIU_Z + T, POL_Z0], 22)
lancuch_v(PAs, POL_GL, [POL_Z0, POL_Z0 + T, POL_Z[1], POL_Z[1] + T, POL_Z[2], POL_TOP], 60)

# rzut z góry A
PA = Widok(OXA, OYA + (H_POK + 15) * S + 130, 0, plan=True)
tytul_widoku(PA, -10, -16, "Ściana A: rzut z góry (pokój na dole)")
otoczenie(PA, -6, -6, 0, BIU_GL + 15); otoczenie(PA, A_W, -6, A_W + 6, BIU_GL + 15)
otoczenie(PA, 0, -6, KOM_X0, 0); otoczenie(PA, BIU_X0, -6, A_W, 0)
otoczenie(PA, KOM_X0, -6, KOM_X0 + KOM_W, KOM_GL, f"komin {cm(KOM_W)} × {cm(KOM_GL)}")
plyta(PA, 0, 0, REG_PW, REG_GL, 0.8)
plyta(PA, REG_PW, 0, REG_W, WSP_GL); plyta(PA, REG_PW, REG_GL - WSP_GL, REG_W, REG_GL)
text(PA, REG_PW / 2, REG_GL / 2, f"półki {cm(REG_PW)} × {cm(REG_GL)}", 9, dy=3)
plyta(PA, BIU_X0, 0, BIU_X1, BIU_GL, 0.8)
ukryta(PA, BIU_X0, 0, BIU_X0 + T, KOM_GL); ukryta(PA, BIU_X1 - T, 0, BIU_X1, BIU_GL); ukryta(PA, BIU_X0 + T, 0, BIU_X1 - T, T)
rect(PA, BIU_X0, 0, BIU_X1, POL_GL, "none", WYM2, 1, "8,3")
text(PA, (BIU_X0 + BIU_X1) / 2, POL_GL - 4, "półki nad biurkiem, gł. 30 (wyżej)", 8, WYM2)
text(PA, (BIU_X0 + BIU_X1) / 2, BIU_GL - 6, f"blat {cm(BIU_X1 - BIU_X0)} × {cm(BIU_GL)}", 9)
text(PA, BIU_X0 + 3, KOM_GL - 3, f"obrzeże przy kominie gł. {cm(KOM_GL)}", 8, "#8a6a3a", "start")
lancuch_v(PA, 0, [0, REG_GL], -18)
lancuch_v(PA, REG_W, [0, WSP_GL, REG_GL - WSP_GL, REG_GL], 0, WYM2, 14)
lancuch_v(PA, A_W, [0, POL_GL, BIU_GL], 18)
text(PA, REG_W + 1, WSP_GL + 7, "listwy", 8, WYM2, "start")
lancuch_h(PA, [0, REG_PW, REG_W, BIU_X0, BIU_X1], BIU_GL + 15, 18)

# ------------------------------------------------------------------ ŚCIANA B
OYB = PA.Y(BIU_GL + 15) + 170
FB = Widok(OXA, OYB, H_POK + 15)
tytul_widoku(FB, -10, H_POK + 22, "Ściana B (szafy): widok z przodu od strony pokoju")
poly(FB, [(0, 0), (B_W, 0), (B_W, H_POK), (SKOS, H_POK), (0, KOLANO)], "#f5f5f5", "#aaa", "6,4")
otoczenie(FB, -6, 0, 0, KOLANO)
otoczenie(FB, B_W, 0, B_W + 6, H_POK)
poly(FB, [(-6, KOLANO), (0, KOLANO), (SKOS, H_POK), (B_W + 6, H_POK), (B_W + 6, H_POK + 8),
          (SKOS, H_POK + 8), (-6, KOLANO + 6)], OTOCZ)
text(FB, SKOS / 2 - 30, (H_POK + KOLANO) / 2 + 12, "skos sufitu", 9, "#666")
# 4. szafa z wieszakami
rect(FB, 0, 0, SW_W, SW_COKOL, "#d8c19a", "#333")                       # cokół (cofnięty)
plyta(FB, 0, SW_COKOL, SW_W, SW_COKOL + T); plyta(FB, 0, SW_WG, SW_W, SW_H)
plyta(FB, 0, SW_COKOL + T, T, SW_WG); plyta(FB, SW_W - T, SW_COKOL + T, SW_W, SW_WG)
plyta(FB, SW_PRZEG, SW_COKOL + T, SW_PRZEG + T, SW_WG)
for xk in (T, SW_PRZEG + T):
    plyta(FB, xk, SW_ZP, xk + SW_KOM, SW_ZP + T)
    rect(FB, xk, SW_DRAZEK_Z - 1.25, xk + SW_KOM, SW_DRAZEK_Z + 1.25, "#999", "#444")
    xc = xk + SW_KOM / 2
    text(FB, xc, 135, "wieszaki", 10, "#555")
    text(FB, xc, 127, f"{cm(SW_WG - SW_ZP - T)} w świetle", 9)
    text(FB, xc, 120, f"drążek ø2,5, oś {cm(SW_DRAZEK_Z)}", 8, "#555")
for xp in SW_PRZEGR: plyta(FB, xp, SW_COKOL + T, xp + T, SW_ZP)
for x0 in (T, SW_PRZEGR[0] + T, SW_PRZEG + T, SW_PRZEGR[1] + T):
    rect(FB, x0 + SZUF_LUZ, SZUF_Z0, x0 + SZUF_LUZ + SZUF_SZ, SZUF_Z1, "none", "#8a6a3a", 1, "3,2")   # skrzynka
    text(FB, x0 + SW_PRZEGR_SW / 2, SZUF_Z1 - 5, f"szuflada", 8, dy=3)
    text(FB, x0 + SW_PRZEGR_SW / 2, SZUF_Z1 - 11, f"{cm(SW_PRZEGR_SW)} × {cm(SW_POLKA_SW)}", 8, dy=3)
text(FB, SW_W / 2, SW_COKOL / 2, f"cokół cofnięty {cm(SW_COKOL_COFN)}", 8, "#555", dy=3)
# nadstawka
plyta(FB, SW_W - T, SW_H, SW_W, SW_NAD_Z + T)
plyta(FB, SW_PRZEG, SW_H, SW_PRZEG + T, SW_NAD_Z)
plyta(FB, SW_NAD_X0, SW_NAD_Z, SW_W - T, SW_NAD_Z + T)
text(FB, (SW_PRZEG + T + SW_W - T) / 2, (SW_H + SW_NAD_Z) / 2, f"{cm(SW_NAD_H)} w świetle", 9, dy=3)
text(FB, (SW_NAD_X0 + SW_PRZEG) / 2 + 4, SW_H + 6, f"{cm(SW_NAD_H)}", 9)
text(FB, (SW_PRZEG + T + SW_W - T) / 2, SW_H + 8, "nadstawka (otwarta)", 8, "#555")
# drzwi
for (a, b), zaw in zip(SW_DRZWI, "LP"): drzwi(FB, a, SW_DRZWI_Z[0], b, SW_DRZWI_Z[1], zaw)
for a, b in SW_SZUF:
    rect(FB, a, SW_SZUF_Z[0], b, SW_SZUF_Z[1], "#7fb0e0", "#245", 1.4, op=0.18)
    line(FB, (a + b) / 2 - 6, SW_SZUF_Z[1] - 4, (a + b) / 2 + 6, SW_SZUF_Z[1] - 4, "#222", 3)
text(FB, SW_W / 2, 75, f"4. szafa z wieszakami, gł. {cm(SW_D)}", 10, bold=True)
text(FB, SW_W / 2, 68, "korpus + tył HDF, 2 drzwi nad 4 szufladami (fronty półprzezroczyste)", 8, "#555")
# 5. szafa z półkami
plyta(FB, SZ_X0, 0, SZ_X0 + T, SZ_DOL_TOP); plyta(FB, SZ_X1 - T, 0, SZ_X1, SZ_DOL_TOP)
for z in SZ_Z: plyta(FB, SZ_X0 + T, z, SZ_X1 - T, z + T)
plyta(FB, SZ_PRZEG, 0, SZ_PRZEG + T, NOZKI)
for z in SZ_Z[:-1]: plyta(FB, SZ_PRZEG, z + T, SZ_PRZEG + T, z + T + SZ_PRZ)
plyta(FB, SZ_X0, SZ_DOL_TOP, SZ_X0 + T, SZ_TOP); plyta(FB, SZ_X1 - T, SZ_DOL_TOP, SZ_X1, SZ_TOP)
for z in SZ_ZG: plyta(FB, SZ_X0 + T, z, SZ_X1 - T, z + T)
plyta(FB, SZ_PRZEG, SZ_DOL_TOP, SZ_PRZEG + T, SZ_ZG[0]); plyta(FB, SZ_PRZEG, SZ_ZG[0] + T, SZ_PRZEG + T, SZ_ZG[1])
przedz = [(z + T, z + T + SZ_PRZ) for z in SZ_Z[:-1]] + [(SZ_DOL_TOP, SZ_ZG[0]), (SZ_ZG[0] + T, SZ_ZG[1])]
for a, b in przedz:
    for x0, x1 in [(SZ_X0 + T, SZ_PRZEG), (SZ_PRZEG + T, SZ_X1 - T)]:
        text(FB, (x0 + x1) / 2, (a + b) / 2, f"{cm(b - a)}", 9, dy=3)
for x0, x1 in [(SZ_X0 + T, SZ_PRZEG), (SZ_PRZEG + T, SZ_X1 - T)]:
    text(FB, (x0 + x1) / 2, SZ_ZG[1] + T + 3, f"{cm(SZ_TOP - SZ_ZG[1] - T)} otwarte", 8, "#555", dy=3)
    text(FB, (x0 + x1) / 2, NOZKI / 2, "cokół", 8, "#555", dy=3)
text(FB, (SZ_X0 + SZ_X1) / 2, SZ_TOP - 7, "5. szafa z półkami, gł. 42 (bez tyłu, otwarta)", 10, bold=True)
# wymiary poziome
lancuch_h(FB, [0, SW_W, SZ_X1], 0, 22, opisy={0: f"szafa z wieszakami {cm(SW_W)}", 1: f"szafa z półkami {cm(SZ_W)}"})
lancuch_h(FB, [0, T, SW_PRZEGR[0], SW_PRZEGR[0] + T, SW_PRZEG, SW_PRZEG + T, SW_PRZEGR[1], SW_PRZEGR[1] + T, SW_W - T, SW_W], 0, 44, WYM2, 14)
lancuch_h(FB, [SZ_X0, SZ_X0 + T, SZ_PRZEG, SZ_PRZEG + T, SZ_X1 - T, SZ_X1], 0, 44, WYM2)
lancuch_h(FB, [0, T, SW_PRZEG, SW_PRZEG + T, SW_W - T, SW_W], SW_ZP + T, -16, WYM2, 14)
wym_h(FB, 0, B_W, 0, f"ściana B {cm(B_W)}", 66, "#000")
# drzwi: szerokości i szczeliny (nad szafą, pod nadstawką)
d = SW_DRZWI
lancuch_h(FB, [0, d[0][0], d[0][1], d[1][0], d[1][1], SW_W], 0, 90, "#245", 14,
          opisy={1: f"drzwi {cm(d[0][1] - d[0][0])}", 3: f"drzwi {cm(d[1][1] - d[1][0])}"})
lancuch_h(FB, [0] + [x for ab in SW_SZUF for x in ab] + [SW_W], 0, 116, "#245", 14,
          opisy={i: f"{cm(SW_SZUF[i // 2][1] - SW_SZUF[i // 2][0])}" for i in (1, 3, 5, 7)})
text(FB, SW_W / 2, 0, "fronty szuflad (4 równe pola)", 8, "#245", dy=128)
text(FB, SW_W / 2, 0, f"szczeliny frontów {cm(SZCZ * 10)} mm: przy ścianie, między frontami, przy szafie z półkami", 8, "#245", dy=140)
wym_h(FB, SW_NAD_X0, SW_W - T, SW_NAD_Z + T, f"półka nadstawki {cm(SW_W - T - SW_NAD_X0)}", -10, WYM2)
wym_h(FB, 0, SW_NAD_X0, SW_NAD_Z + T, cm(SW_NAD_X0), -10, "#666")
wym_h(FB, 0, SKOS, H_POK, f"zasięg skosu {cm(SKOS)}", -26, "#666")
wym_h(FB, SKOS, B_W, H_POK, f"płaski sufit {cm(B_W - SKOS)}", -26, "#666")
# wymiary pionowe: szafa z wieszakami (z lewej), szafa z półkami (z prawej)
lancuch_v(FB, 0, [0, SW_COKOL, SW_COKOL + T, SW_ZP, SW_ZP + T, SW_DRAZEK_Z, SW_WG, SW_H, SW_NAD_Z, SW_NAD_Z + T], -30,
          opisy={5: cm(SW_WG - SW_DRAZEK_Z)})
wym_v(FB, 0, SW_DRZWI_Z[0], SW_DRZWI_Z[1], f"drzwi {cm(SW_DRZWI_Z[1] - SW_DRZWI_Z[0])}", -55, "#245")
wym_v(FB, 0, SW_SZUF_Z[0], SW_SZUF_Z[1], cm(SW_SZUF_Z[1] - SW_SZUF_Z[0]), -55, "#245")
wym_v(FB, 0, 0, KOLANO, f"ścianka kolankowa {cm(KOLANO)}", -80, "#000")
wym_v(FB, 0, 0, H_POK, f"wysokość pomieszczenia {cm(H_POK)}", -105, "#000")
lancuch_v(FB, B_W, [0] + sum([[z, z + T] for z in SZ_Z], []) + sum([[z, z + T] for z in SZ_ZG], []) + [SZ_TOP, H_POK], 30)
wym_v(FB, B_W, 0, SZ_DOL_TOP, f"boki dolne {cm(SZ_DOL_TOP)}", 55, WYM2)
wym_v(FB, B_W, SZ_DOL_TOP, SZ_TOP, f"boki górne {cm(SZ_GORA_H)}", 55, WYM2)
wym_v(FB, B_W, 0, SZ_TOP, f"szafa {cm(SZ_TOP)}", 80, "#000")
for z in SZ_Z + SZ_ZG:
    poziom(FB, SZ_X1, B_W + 100, z + T, "")
tekst_px(FB.X(B_W) + 103, FB.Y(SZ_TOP) - 4, "płyty szafy, wierzch:", 9, WYM3)
for z in SZ_Z + SZ_ZG:
    tekst_px(FB.X(B_W) + 103, FB.Y(z + T) + 3.5, cm(z + T), 9, WYM3)

# przekrój boczny B (przez szafę z wieszakami)
XB_PRZ = 100
PBs = Widok(FB.X(B_W) + 175, OYB, H_POK + 15, sx=1.4)
tytul_widoku(PBs, -6, H_POK + 22, f"Ściana B: przekrój boczny (x = {XB_PRZ})")
text(PBs, -6, H_POK + 22, "ściana tylna po lewej, pokój po prawej", 9, "#555", "start", dy=14)
otoczenie(PBs, -5, 0, 0, sufit_B(XB_PRZ))
line(PBs, -5, sufit_B(XB_PRZ), 70, sufit_B(XB_PRZ), OTOCZ_S, 1, KRESKA)
text(PBs, 66, sufit_B(XB_PRZ), f"skos na x = {XB_PRZ}: {cm(round(sufit_B(XB_PRZ), 1))}", 8, "#666", "end", dy=-4)
rect(PBs, 0, 0, SZ_GL, SZ_TOP, "none", WYM2, 1, "8,3")
text(PBs, SZ_GL - 1, 250, "szafa z półkami (w tle)", 8, WYM2, "end")
yk0, yk1 = TB, TB + SW_D_KORP
rect(PBs, 0, SW_COKOL + T - 1.35, TB, SW_WG + 1.35, "#6a4", "#363")                 # HDF
plyta(PBs, yk0, 0, yk0 + T, SW_COKOL); plyta(PBs, yk1 - SW_COKOL_COFN - T, 0, yk1 - SW_COKOL_COFN, SW_COKOL)
for z in (SW_COKOL, SW_ZP, SW_WG): plyta(PBs, yk0, z, yk1, z + T)
rect(PBs, yk0, SW_COKOL + T, yk1, SW_WG, "#f3e6cc", "#999", op=0.5)                  # obrys boku/przegrody
out.append(f'<circle cx="{PBs.X(yk0 + SW_D_KORP / 2):.1f}" cy="{PBs.Y(SW_DRAZEK_Z):.1f}" r="{1.25 * S * 1.4:.1f}" fill="#999" stroke="#444"/>')
rect(PBs, yk1, SW_DRZWI_Z[0], SW_D, SW_DRZWI_Z[1], "#7fb0e0", "#245", 1.2, op=0.6)    # drzwi
rect(PBs, yk1, SW_SZUF_Z[0], SW_D, SW_SZUF_Z[1], "#7fb0e0", "#245", 1.2, op=0.6)      # front szuflady
plyta(PBs, yk1 - SZUF_DL, SZUF_Z0, yk1, SZUF_Z0 + TB); rect(PBs, yk1 - SZUF_DL, SZUF_Z0 + TB, yk1, SZUF_Z1, "#ead9b8", "#8a6a3a")
plyta(PBs, yk1 - SZUF_DL, SZUF_Z0 + TB, yk1 - SZUF_DL + T, SZUF_Z1); plyta(PBs, yk1 - T, SZUF_Z0 + TB, yk1, SZUF_Z1)
plyta(PBs, yk0, SW_H, yk1, SW_H + T + SW_NAD_H)                                     # bok nadstawki (widok)
rect(PBs, yk0, SW_H, yk1, SW_NAD_Z, "#f3e6cc", "#999", op=0.9)
plyta(PBs, yk0, SW_NAD_Z, yk1, SW_NAD_Z + T)
lancuch_h(PBs, [0, TB, yk1 - SW_COKOL_COFN, yk1, SW_D], 0, 22, min_px=14)
text(PBs, TB, 0, "HDF 0,3", 8, "#363", "start", dy=36)
text(PBs, yk1, 0, f"korpus {cm(SW_D_KORP)}, drzwi {cm(T)}", 8, "#222", "middle", dy=48)
lancuch_v(PBs, SW_D, [0, SW_COKOL, SW_COKOL + T, SW_ZP, SW_ZP + T, SW_DRAZEK_Z, SW_WG, SW_H, SW_NAD_Z, SW_NAD_Z + T], 22,
          opisy={5: cm(SW_WG - SW_DRAZEK_Z)})
text(PBs, yk0 + SW_D_KORP / 2, SW_DRAZEK_Z, f"drążek w osi ({cm(TB + SW_D_KORP / 2)} od ściany)", 8, "#444", dy=-8)
text(PBs, yk1 - SZUF_DL / 2, SZUF_Z0 + 8, f"skrzynka {cm(SZUF_DL)} × {cm(SZUF_H)}", 8, "#555")
lancuch_h(PBs, [yk1 - SZUF_DL, yk1], SZUF_Z1, -6, "#8a6a3a")

# rzut z góry B
PBp = Widok(OXA, OYB + (H_POK + 15) * S + 215, 0, plan=True)
tytul_widoku(PBp, -10, -16, "Ściana B: rzut z góry (pokój na dole)")
otoczenie(PBp, -6, -6, 0, SW_D + 15); otoczenie(PBp, B_W, -6, B_W + 6, SW_D + 15)
otoczenie(PBp, 0, -6, B_W, 0)
rect(PBp, 0, 0, SW_W, TB, "#6a4", "#363")
plyta(PBp, 0, TB, SW_W, TB + SW_D_KORP, 0.8)
ukryta(PBp, SW_PRZEG, TB, SW_PRZEG + T, TB + SW_D_KORP)
line(PBp, T, TB + SW_D_KORP / 2, SW_W - T, TB + SW_D_KORP / 2, "#555", 2, "6,3")
for a, b in SW_SZUF: rect(PBp, a, TB + SW_D_KORP, b, SW_D, "#7fb0e0", "#245", 1.2, op=0.6)
text(PBp, SW_W / 2, SW_D / 2 - 6, f"szafa z wieszakami {cm(SW_W)} × {cm(SW_D)}", 9)
plyta(PBp, SZ_X0, 0, SZ_X1, SZ_GL, 0.8)
ukryta(PBp, SZ_PRZEG, 0, SZ_PRZEG + T, SZ_GL)
text(PBp, (SZ_X0 + SZ_X1) / 2, SZ_GL / 2, f"szafa z półkami {cm(SZ_W)} × {cm(SZ_GL)}", 9, dy=3)
lancuch_v(PBp, 0, [0, TB, TB + SW_D_KORP, SW_D], -18, min_px=14)
lancuch_v(PBp, B_W, [0, SZ_GL], 18)
lancuch_h(PBp, [0, SW_W, SZ_PRZEG, SZ_PRZEG + T, SZ_X1], SW_D + 15, 18)

# ------------------------------------------------------------------ luzy, legenda
y_uw = PBp.Y(SW_D + 15) + 75
tekst_px(OXA - 60, y_uw, "Luzy pod skosem i do sufitu (liczone przez skrypt; reguła: min. 1 cm):", 11, "#000", bold=True)
for i, (opis, luz) in enumerate(LUZY):
    kol = "#c00" if luz < 1 else "#222"
    tekst_px(OXA - 50, y_uw + 16 * (i + 1), f"• {opis}: {cm(round(luz, 1))} cm" + ("  ← za mało" if luz < 1 else ""), 10, kol)

tekst_px(20, 28, f"{TYTUL}: szkic poglądowy z wymiarami (cm), zgodny z duza_garderoba.scad", 16, "#000", bold=True)
tekst_px(20, 48, "szare/przerywane = otoczenie (ściany, komin, skos), nie produkt · brązowe = płyta 18 mm · niebieskie = drzwi · zielone = HDF · "
         "brązowe przerywane = elementy zasłonięte · niebieskie przerywane = obrys elementów wyżej/w tle", 10, "#555")
tekst_px(20, 64, "czerwone = wymiary zewnętrzne i łańcuchy · niebieskie = wymiary w świetle i elementów wewnętrznych · "
         "zielone = poziomy od podłogi · płyty 1,8 bez etykiety w łańcuchach", 10, "#555")

w = int(max(PAs.X(80), PBs.X(80)) + 40); h = int(y_uw + 16 * (len(LUZY) + 2))
svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">'
       '<rect width="100%" height="100%" fill="#fff"/>' + "".join(out) + '</svg>')
html = f'''<!doctype html><html lang="pl"><meta charset="utf-8"><title>{TYTUL} – szkic</title>
<body style="font-family:sans-serif;background:#fff;margin:20px">
<h2>{TYTUL}: szkic poglądowy</h2>
<p>Ściana A (z kominem: regał, biurko z półkami) i ściana B (szafa z wieszakami z drzwiami, szafa z półkami):
widoki z przodu od strony pokoju, przekroje boczne i rzuty z góry. Wymiary w cm. Specyfikacja: duza_garderoba.md.</p>{svg}</body></html>'''
open(sys.argv[1], "w", encoding="utf-8").write(html)
