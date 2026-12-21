#!/usr/bin/env python3
# Szkic poglądowy dużej garderoby (skill szkic-mebla), odtworzony z modelu duza_garderoba.scad.
# Dwie ściany: A (z kominem) i B (z biurkiem). Każda ma widok z przodu od strony pokoju, rzut z góry
# i komplet wymiarów; ściana B ma też przekrój boczny (blat, półki nad biurkiem, szafa w tle).
# Użycie: python3 spec/szkic.py <wyjście.html>     (HTML z osadzonym SVG; wymiary w cm)
# preview.png: python3 .claude/skills/szkic-mebla/szkic_mebla.py duza_garderoba --preview
#
# X rośnie w prawo tak, jak widzi obserwator w pokoju (x=0 to lewa ściana). W duza_garderoba.scad
# front jest w -Y, więc tam też +X jest po prawej obserwatora i X-y się zgadzają.
# Wymiary w świetle i luzy pod skosem liczy skrypt z parametrów; nie wpisuj ich ręcznie.
import sys

# ======================= PARAMETRY (z duza_garderoba.md / .scad) =======================
TYTUL = "Duża garderoba"
T = 1.8                          # płyta 18 mm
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
MOD_X0 = KOM_X0 + KOM_W          # 147,5 – moduł z drążkiem
MOD_W, MOD_GL = 162.5, 49
MOD_H = 165                      # wierzch płyty górnej modułu
DRAZEK_Z, DRAZEK_R = 155, 2      # oś drążka
POPRZ_Z0, POPRZ_H = 150, 10      # poprzeczka drabinki przy kominie
NAD_H = 40                       # nadstawka nad modułem
NAD_W = 110                      # półka nadstawki (od komina)

# --- ściana B (z biurkiem), skos przy lewej ---
B_W = 312
BIU_W, BIU_GL = 147, 55          # blat
BIU_Z = 74                       # spód blatu
OBRZ = 10                        # obrzeże (oskrzynienie) pod blatem
OBRZ_P_GL = 42                   # prawe obrzeże (przy szafie)
POL_Z0 = BIU_Z + 60              # 134 – spód najniższej półki nad biurkiem
POL_GL, POL_DZ = 30, 35          # głębokość półek, rozstaw osi płyt
POL_PX0 = 57                     # lewa krawędź wnętrza prawego regału nad biurkiem
POL_LX0_GORA = 10                # górna lewa półka zaczyna się 10 od ściany (skos)
SZ_X0, SZ_W, SZ_GL = 147, 165, 42
NOZKI = 10                       # cokół (dno szafy na 10)
SZ_PRZ = 40                      # światło przedziałów szafy
SZ_N_DOL = 4                     # przedziały części dolnej
SZ_GORA_H = 100                  # boki nadstawki szafy

# ======================= OBLICZENIA =======================
def sufit_A(x): return H_POK if x <= A_W - SKOS else KOLANO + (A_W - x) * (H_POK - KOLANO) / SKOS
def sufit_B(x): return H_POK if x >= SKOS else KOLANO + x * (H_POK - KOLANO) / SKOS

REG_PW = REG_W - T                                   # szerokość półek regału
WSP_H = max(REG_POLKI) + 10
MOD_PRZ = MOD_X0 + MOD_W / 2                         # lewa krawędź przegrody modułu (jak w .scad)
MOD_X1 = MOD_X0 + MOD_W
MOD_SW_L = MOD_PRZ - (MOD_X0 + T)                    # światła komór modułu
MOD_SW_P = (MOD_X1 - T) - (MOD_PRZ + T)
NAD_Z = MOD_H + NAD_H                                # spód półki nadstawki
NAD_X1 = MOD_X0 + NAD_W

POL_Z = [POL_Z0 + i * POL_DZ for i in range(3)]      # spody płyt regału nad biurkiem
POL_TOP = POL_Z[-1] + T
POL_SW = POL_DZ - T                                  # światło półek
POL_LP = POL_PX0 - 2 * T                             # lewa przegroda: x = 53,4
SZ_X1 = SZ_X0 + SZ_W
SZ_DZ = SZ_PRZ + T
SZ_Z = [NOZKI + i * SZ_DZ for i in range(SZ_N_DOL + 1)]   # spody płyt części dolnej
SZ_DOL_TOP = SZ_Z[-1] + T                            # 179
SZ_ZG = [SZ_DOL_TOP + SZ_PRZ, SZ_DOL_TOP + SZ_PRZ + SZ_DZ]  # półki nadstawki
SZ_TOP = SZ_DOL_TOP + SZ_GORA_H                      # 279
SZ_PRZEG = SZ_X0 + SZ_W / 2                          # lewa krawędź przegrody szafy
SZ_SW_L = SZ_PRZEG - (SZ_X0 + T)
SZ_SW_P = (SZ_X1 - T) - (SZ_PRZEG + T)

# luzy pod skosem (sprawdzane na najdalszej od wysokiego końca krawędzi elementu)
LUZY = [
    ("A: płyta górna modułu przy ściance kolankowej", sufit_A(MOD_X1) - MOD_H),
    ("A: koniec półki nadstawki (x = %s)" % f"{NAD_X1:g}".replace(".", ","), sufit_A(NAD_X1) - (NAD_Z + T)),
    ("A: przegroda nadstawki", sufit_A(MOD_PRZ + T) - NAD_Z),
    ("B: lewa dolna półka nad biurkiem (x = 0)", sufit_B(0) - (POL_Z[0] + T)),
    ("B: lewa górna półka (x = 10)", sufit_B(POL_LX0_GORA) - (POL_Z[1] + T)),
    ("B: prawy regał nad biurkiem (x = 55,2)", sufit_B(POL_LP + T) - POL_TOP),
    ("B: szafa do sufitu", H_POK - SZ_TOP),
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

# ------------------------------------------------------------------ ŚCIANA A
OXA = 150; OYA = 110
FA = Widok(OXA, OYA, H_POK + 15)                        # widok z przodu
tytul_widoku(FA, -10, H_POK + 22, "Ściana A (z kominem): widok z przodu od strony pokoju")
# otoczenie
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
zs = [0] + REG_POLKI + [WSP_H]
for a, b in zip([0] + [z + T for z in REG_POLKI], REG_POLKI + [None]):
    if b is not None: text(FA, REG_PW / 2, (a + b) / 2, f"{cm(b - a)} w świetle", 9, dy=3)
text(FA, REG_PW / 2, REG_POLKI[-1] + T + 14, f"{cm(H_POK - REG_POLKI[-1] - T)} do sufitu", 9, "#666", dy=3)
text(FA, REG_PW / 2, H_POK - 8, "1. regał otwarty", 10, bold=True)
text(FA, REG_PW / 2, H_POK - 15, "(półki na lewej ścianie", 8, "#555")
text(FA, REG_PW / 2, H_POK - 20, f"i listwach {cm(T)} × {cm(WSP_GL)} przy kominie)", 8, "#555")
# 2. moduł z drążkiem
plyta(FA, MOD_X0, MOD_H - T, MOD_X1, MOD_H)                     # płyta górna
plyta(FA, MOD_X1 - T, 0, MOD_X1, MOD_H - T)                     # bok przy ściance kolankowej
plyta(FA, MOD_PRZ, 0, MOD_PRZ + T, MOD_H - T)                   # przegroda
plyta(FA, MOD_X0, 0, MOD_X0 + T, MOD_H - T)                     # listwa drabinki przy kominie
ukryta(FA, MOD_X0, POPRZ_Z0, MOD_X0 + T, POPRZ_Z0 + POPRZ_H)
rect(FA, MOD_X0 + T, DRAZEK_Z - DRAZEK_R, MOD_X1 - T, DRAZEK_Z + DRAZEK_R, "#999", "#444")   # drążek
plyta(FA, MOD_X0, NAD_Z, NAD_X1, NAD_Z + T)                     # półka nadstawki
plyta(FA, MOD_PRZ, MOD_H, MOD_PRZ + T, NAD_Z)                   # przegroda nadstawki
plyta(FA, MOD_X0, MOD_H, MOD_X0 + T, NAD_Z)                     # listwa nadstawki
for x0, x1, xn in [(MOD_X0 + T, MOD_PRZ, MOD_PRZ), (MOD_PRZ + T, MOD_X1 - T, NAD_X1)]:
    xc = (x0 + x1) / 2
    text(FA, xc, 95, "wieszaki", 10, "#555")
    text(FA, xc, 85, f"{cm(MOD_H - T)} w świetle", 9)
    text(FA, xc, 77, f"drążek ø{cm(2 * DRAZEK_R)}, oś {cm(DRAZEK_Z)}", 8, "#555")
    text(FA, (x0 + xn) / 2, (MOD_H + NAD_Z) / 2, f"{cm(NAD_H)} w świetle", 9, dy=3)
text(FA, (MOD_X0 + MOD_X1) / 2, 118, "2. moduł z drążkiem", 10, bold=True)
text(FA, MOD_X0 + 3, POPRZ_Z0 - 5, "poprzeczka drabinki (za listwą)", 8, "#8a6a3a", "start")

# wymiary poziome pod widokiem
lancuch_h(FA, [0, REG_PW, REG_W, KOM_X0 + KOM_W, MOD_X1], 0, 22, opisy={2: f"komin {cm(KOM_W)}", 3: f"moduł {cm(MOD_W)}"})
lancuch_h(FA, [MOD_X0, MOD_X0 + T, MOD_PRZ, MOD_PRZ + T, MOD_X1 - T, MOD_X1], 0, 44, WYM2)
text(FA, MOD_X0 - 2, 0, "w świetle:", 9, WYM2, "end", dy=44 - 3)
text(FA, REG_W, 0, f"listwa {cm(T)}", 8, WYM, dy=22 + 12)
wym_h(FA, 0, A_W, 0, f"ściana A {cm(A_W)}", 66, "#000")
# wymiary poziome nad widokiem
wym_h(FA, MOD_X0, NAD_X1, NAD_Z + T, f"półka nadstawki {cm(NAD_W)}", -10, WYM2)
wym_h(FA, x_sk, A_W, H_POK, f"zasięg skosu {cm(SKOS)}", -26, "#666")
wym_h(FA, 0, x_sk, H_POK, f"płaski sufit {cm(x_sk)}", -26, "#666")
# łańcuch pionowy regału (z lewej) i listwy
lancuch_v(FA, 0, [0] + sum([[z, z + T] for z in REG_POLKI], []) + [H_POK], -30)
wym_v(FA, 0, 0, WSP_H, f"listwy przy kominie {cm(WSP_H)}", -55, WYM2)
wym_v(FA, 0, 0, H_POK, f"wysokość pomieszczenia {cm(H_POK)}", -80, "#000")
# łańcuch pionowy modułu (z prawej)
lancuch_v(FA, A_W, [0, DRAZEK_Z, MOD_H - T, MOD_H], 30, opisy={1: f"{cm(MOD_H - T - DRAZEK_Z)}"})
wym_v(FA, A_W, 0, KOLANO, f"ścianka kolankowa {cm(KOLANO)}", 55, "#000")
lancuch_v(FA, NAD_X1, [MOD_H, NAD_Z, NAD_Z + T], 14, WYM2)
wym_v(FA, A_W, POPRZ_Z0, POPRZ_Z0 + POPRZ_H, "", 30)
poziom(FA, MOD_X1 - T, A_W + 62, DRAZEK_Z, f"{cm(DRAZEK_Z)} oś drążka")
poziom(FA, MOD_X1 - T, A_W + 62, MOD_H - T, f"{cm(MOD_H - T)}–{cm(MOD_H)} płyta górna")
poziom(FA, NAD_X1, A_W + 62, NAD_Z, f"{cm(NAD_Z)}–{cm(NAD_Z + T)} półka nadstawki")
poziom(FA, MOD_X0, A_W + 62, POPRZ_Z0, f"{cm(POPRZ_Z0)}–{cm(POPRZ_Z0 + POPRZ_H)} poprzeczka")
poziom(FA, x_sk, A_W + 62, H_POK, f"{cm(H_POK)} sufit")
for z in REG_POLKI:
    poziom(FA, REG_PW, REG_W + 4, z + T, "", "#c88")
text(FA, 1, REG_POLKI[-1] + T + 4, "półki regału: spody na " + ", ".join(cm(z) for z in REG_POLKI), 8, WYM, "start")

# rzut z góry ściany A
PA = Widok(OXA, OYA + (H_POK + 15) * S + 130, 0, plan=True)
tytul_widoku(PA, -10, -16, "Ściana A: rzut z góry (pokój na dole)")
otoczenie(PA, -6, -6, 0, REG_GL + 20); otoczenie(PA, A_W, -6, A_W + 6, REG_GL + 20)
otoczenie(PA, 0, -6, KOM_X0, 0); otoczenie(PA, MOD_X0, -6, A_W, 0)
otoczenie(PA, KOM_X0, -6, KOM_X0 + KOM_W, KOM_GL, f"komin {cm(KOM_W)} × {cm(KOM_GL)}")
plyta(PA, 0, 0, REG_PW, REG_GL, 0.8)
plyta(PA, REG_PW, 0, REG_W, WSP_GL); plyta(PA, REG_PW, REG_GL - WSP_GL, REG_W, REG_GL)
text(PA, REG_PW / 2, REG_GL / 2, f"półki {cm(REG_PW)} × {cm(REG_GL)}", 9, dy=3)
plyta(PA, MOD_X0, 0, MOD_X1, MOD_GL, 0.8)
ukryta(PA, MOD_PRZ, 0, MOD_PRZ + T, MOD_GL); ukryta(PA, MOD_X0, POPRZ_H, MOD_X0 + T, MOD_GL - POPRZ_H)
line(PA, MOD_X0 + T, MOD_GL / 2, MOD_X1 - T, MOD_GL / 2, "#555", 2, "6,3")
text(PA, (MOD_X0 + MOD_PRZ) / 2, MOD_GL / 2 - 4, f"płyta górna {cm(MOD_W)} × {cm(MOD_GL)}", 9)
text(PA, (MOD_PRZ + MOD_X1) / 2, MOD_GL / 2 - 4, f"drążek w osi ({cm(MOD_GL / 2)} od ściany)", 9)
rect(PA, MOD_X0, 0, NAD_X1, MOD_GL, "none", WYM2, 1, "8,3")
text(PA, (MOD_X0 + NAD_X1) / 2, MOD_GL - 4, f"półka nadstawki {cm(NAD_W)} × {cm(MOD_GL)} (wyżej)", 8, WYM2)
lancuch_v(PA, 0, [0, REG_GL], -18)
lancuch_v(PA, REG_W, [0, WSP_GL, REG_GL - WSP_GL, REG_GL], 0, WYM2, 14)
lancuch_v(PA, A_W, [0, MOD_GL], 18)
lancuch_v(PA, MOD_X0, [0, POPRZ_H, MOD_GL - POPRZ_H, MOD_GL], 0, WYM2, 14)
text(PA, REG_W + 1, WSP_GL + 7, "listwy", 8, WYM2, "start")
text(PA, MOD_X0 + 2, POPRZ_H + 7, "drabinka", 8, WYM2, "start")
lancuch_h(PA, [0, REG_PW, REG_W, KOM_X0 + KOM_W, MOD_PRZ, MOD_PRZ + T, MOD_X1], REG_GL + 20, 18)

# ------------------------------------------------------------------ ŚCIANA B
OYB = PA.Y(REG_GL + 20) + 170
FB = Widok(OXA, OYB, H_POK + 15)
tytul_widoku(FB, -10, H_POK + 22, "Ściana B (z biurkiem): widok z przodu od strony pokoju")
poly(FB, [(0, 0), (B_W, 0), (B_W, H_POK), (SKOS, H_POK), (0, KOLANO)], "#f5f5f5", "#aaa", "6,4")
otoczenie(FB, -6, 0, 0, KOLANO)
otoczenie(FB, B_W, 0, B_W + 6, H_POK)
poly(FB, [(-6, KOLANO), (0, KOLANO), (SKOS, H_POK), (B_W + 6, H_POK), (B_W + 6, H_POK + 8),
          (SKOS, H_POK + 8), (-6, KOLANO + 6)], OTOCZ)
text(FB, SKOS / 2 - 22, (H_POK + KOLANO) / 2 + 12, "skos sufitu", 9, "#666")
# 3. biurko
plyta(FB, 0, BIU_Z, BIU_W, BIU_Z + T)
plyta(FB, 0, BIU_Z - OBRZ, T, BIU_Z); plyta(FB, BIU_W - T, BIU_Z - OBRZ, BIU_W, BIU_Z)
ukryta(FB, T, BIU_Z - OBRZ, BIU_W - T, BIU_Z)
text(FB, BIU_W / 2, BIU_Z - 6, f"obrzeże {cm(OBRZ)} przy ścianie (z tyłu)", 8, "#8a6a3a")
text(FB, BIU_W / 2, 40, "3. biurko (blat na obrzeżach,", 10, bold=True)
text(FB, BIU_W / 2, 33, "przykręcony do ścian i boku szafy)", 9, "#555")
text(FB, BIU_W / 2, (BIU_Z + T + POL_Z0) / 2, f"{cm(POL_Z0 - BIU_Z - T)} nad blatem", 9, dy=3)
# 4. półki nad biurkiem
for z in POL_Z: plyta(FB, POL_PX0, z, BIU_W - T, z + T)
plyta(FB, POL_PX0 - T, POL_Z0, POL_PX0, POL_TOP); plyta(FB, BIU_W - T, POL_Z0, BIU_W, POL_TOP)
plyta(FB, POL_LP, POL_Z0, POL_LP + T, POL_Z[1] + T)
plyta(FB, 0, POL_Z[0], POL_LP, POL_Z[0] + T)
plyta(FB, POL_LX0_GORA, POL_Z[1], POL_LP, POL_Z[1] + T)
for i in range(2):
    a, b = POL_Z[i] + T, POL_Z[i + 1]
    text(FB, (POL_PX0 + BIU_W - T) / 2, (a + b) / 2, f"{cm(b - a)} w świetle", 9, dy=3)
text(FB, POL_LP / 2 + 5, (POL_Z[0] + T + POL_Z[1]) / 2, f"{cm(POL_Z[1] - POL_Z[0] - T)}", 9, dy=3)
text(FB, (POL_PX0 + BIU_W) / 2, POL_TOP + 13, "4. półki nad biurkiem (gł. 30)", 10, bold=True)
# 5. szafa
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
lancuch_h(FB, [0, BIU_W, SZ_X1], 0, 22, opisy={0: f"biurko {cm(BIU_W)}", 1: f"szafa {cm(SZ_W)}"})
lancuch_h(FB, [SZ_X0, SZ_X0 + T, SZ_PRZEG, SZ_PRZEG + T, SZ_X1 - T, SZ_X1], 0, 44, WYM2)
lancuch_h(FB, [0, T, BIU_W - T, BIU_W], BIU_Z - OBRZ, 16, WYM2)
wym_h(FB, 0, B_W, 0, f"ściana B {cm(B_W)}", 66, "#000")
lancuch_h(FB, [0, POL_LP, POL_LP + T, POL_PX0, BIU_W - T, BIU_W], POL_Z0, 18, WYM2, 14)
lancuch_h(FB, [POL_LX0_GORA, POL_LP], POL_Z[1] + T, -8, WYM2)
wym_h(FB, 0, POL_LX0_GORA, POL_Z[1] + T, "", -8, WYM2)
text(FB, POL_LX0_GORA / 2, POL_Z[1] + T, cm(POL_LX0_GORA), 9, WYM2, dy=-12)
wym_h(FB, POL_PX0 - T, BIU_W, POL_TOP, f"regał {cm(BIU_W - POL_PX0 + T)}", -18, WYM)
wym_h(FB, 0, SKOS, H_POK, f"zasięg skosu {cm(SKOS)}", -26, "#666")
wym_h(FB, SKOS, B_W, H_POK, f"płaski sufit {cm(B_W - SKOS)}", -26, "#666")
# łańcuchy pionowe: biurko i półki (z lewej), szafa (z prawej)
lancuch_v(FB, 0, [0, BIU_Z - OBRZ, BIU_Z, BIU_Z + T, POL_Z[0], POL_Z[0] + T, POL_Z[1], POL_Z[1] + T, POL_Z[2], POL_TOP], -30)
wym_v(FB, 0, 0, KOLANO, f"ścianka kolankowa {cm(KOLANO)}", -55, "#000")
wym_v(FB, 0, 0, H_POK, f"wysokość pomieszczenia {cm(H_POK)}", -80, "#000")
lancuch_v(FB, B_W, [0] + sum([[z, z + T] for z in SZ_Z], []) + sum([[z, z + T] for z in SZ_ZG], []) + [SZ_TOP, H_POK], 30)
wym_v(FB, B_W, 0, SZ_DOL_TOP, f"boki dolne {cm(SZ_DOL_TOP)}", 55, WYM2)
wym_v(FB, B_W, SZ_DOL_TOP, SZ_TOP, f"boki górne {cm(SZ_GORA_H)}", 55, WYM2)
wym_v(FB, B_W, 0, SZ_TOP, f"szafa {cm(SZ_TOP)}", 80, "#000")
for z, l in [(BIU_Z - OBRZ, "spód obrzeża"), (BIU_Z + T, "blat (wierzch)")] + \
            [(z, f"półka nad biurkiem (spód)") for z in POL_Z] + [(POL_TOP, "góra regału nad biurkiem")]:
    poziom(FB, 0, -2, z, "")
for z in SZ_Z + SZ_ZG:
    poziom(FB, SZ_X1, B_W + 100, z + T, "")
tekst_px(FB.X(B_W) + 103, FB.Y(SZ_TOP) - 4, "płyty szafy, wierzch:", 9, WYM3)
for i, z in enumerate(SZ_Z + SZ_ZG):
    tekst_px(FB.X(B_W) + 103, FB.Y(z + T) + 3.5, cm(z + T), 9, WYM3)

# przekrój boczny ściany B (przez półki nad biurkiem, x ≈ 100)
X_PRZ = 100
PB = Widok(FB.X(B_W) + 175, OYB, H_POK + 15, sx=1.4)
tytul_widoku(PB, -6, H_POK + 12, f"Ściana B: przekrój boczny (x = {X_PRZ})")
text(PB, -6, H_POK + 12, "ściana tylna po lewej, pokój po prawej", 9, "#555", "start", dy=14)
otoczenie(PB, -5, 0, 0, sufit_B(X_PRZ))
line(PB, -5, sufit_B(X_PRZ), 70, sufit_B(X_PRZ), OTOCZ_S, 1, KRESKA)
text(PB, 66, sufit_B(X_PRZ), f"skos na x = {X_PRZ}: {cm(round(sufit_B(X_PRZ), 1))}", 8, "#666", "end", dy=-4)
rect(PB, 0, 0, SZ_GL, SZ_TOP, "none", WYM2, 1, "8,3")
text(PB, SZ_GL - 1, 30, "szafa (w tle)", 8, WYM2, "end")
plyta(PB, 0, BIU_Z, BIU_GL, BIU_Z + T)
plyta(PB, 0, BIU_Z - OBRZ, T, BIU_Z)
ukryta(PB, T, BIU_Z - OBRZ, BIU_GL, BIU_Z)
for z in POL_Z: plyta(PB, 0, z, POL_GL, z + T)
ukryta(PB, 0, POL_Z0, POL_GL, POL_TOP)
lancuch_h(PB, [0, POL_GL], POL_TOP, -10, WYM)
lancuch_h(PB, [0, SZ_GL], SZ_TOP, -10, WYM2)
lancuch_h(PB, [0, T, BIU_GL], 0, 22, WYM)
text(PB, BIU_GL / 2, BIU_Z + T, f"blat {cm(BIU_GL)}", 9, dy=-4)
text(PB, POL_GL + 2, POL_Z0 + 10, "półki 30", 9, "#222", "start")
text(PB, T + 1, BIU_Z - OBRZ - 6, f"obrzeże tylne {cm(T)} × {cm(OBRZ)}", 8, "#8a6a3a", "start")
lancuch_v(PB, BIU_GL, [0, BIU_Z - OBRZ, BIU_Z, BIU_Z + T, POL_Z0], 22)
lancuch_v(PB, POL_GL, [POL_Z0, POL_Z0 + T, POL_Z[1], POL_Z[1] + T, POL_Z[2], POL_TOP], 60)

# rzut z góry ściany B
PBp = Widok(OXA, OYB + (H_POK + 15) * S + 130, 0, plan=True)
tytul_widoku(PBp, -10, -16, "Ściana B: rzut z góry (pokój na dole)")
otoczenie(PBp, -6, -6, 0, BIU_GL + 15); otoczenie(PBp, B_W, -6, B_W + 6, BIU_GL + 15)
otoczenie(PBp, 0, -6, B_W, 0)
plyta(PBp, 0, 0, BIU_W, BIU_GL, 0.8)
ukryta(PBp, BIU_W - T, 0, BIU_W, OBRZ_P_GL); ukryta(PBp, 0, 0, T, BIU_GL); ukryta(PBp, T, 0, BIU_W - T, T)
plyta(PBp, SZ_X0, 0, SZ_X1, SZ_GL, 0.8)
ukryta(PBp, SZ_PRZEG, 0, SZ_PRZEG + T, SZ_GL)
rect(PBp, 0, 0, BIU_W, POL_GL, "none", WYM2, 1, "8,3")
text(PBp, BIU_W / 2, POL_GL - 4, "półki nad biurkiem, gł. 30 (wyżej)", 8, WYM2)
text(PBp, BIU_W / 2, BIU_GL - 6, f"blat {cm(BIU_W)} × {cm(BIU_GL)}", 9)
text(PBp, (SZ_X0 + SZ_X1) / 2, SZ_GL / 2, f"szafa {cm(SZ_W)} × {cm(SZ_GL)}", 9, dy=3)
text(PBp, BIU_W - 3, OBRZ_P_GL - 3, f"obrzeże prawe gł. {cm(OBRZ_P_GL)}", 8, "#8a6a3a", "end")
lancuch_v(PBp, 0, [0, POL_GL, BIU_GL], -18)
lancuch_v(PBp, B_W, [0, SZ_GL], 18)
lancuch_v(PBp, BIU_W, [0, OBRZ_P_GL], 0, WYM2, 14)
lancuch_h(PBp, [0, BIU_W, SZ_PRZEG, SZ_PRZEG + T, SZ_X1], BIU_GL + 15, 18)

# ------------------------------------------------------------------ luzy, legenda
y_uw = PBp.Y(BIU_GL + 15) + 75
tekst_px(OXA - 60, y_uw, "Luzy pod skosem i do sufitu (liczone przez skrypt; reguła: min. 1 cm):", 11, "#000", bold=True)
for i, (opis, luz) in enumerate(LUZY):
    kol = "#c00" if luz < 1 else "#222"
    tekst_px(OXA - 50, y_uw + 16 * (i + 1), f"• {opis}: {cm(round(luz, 1))} cm" + ("  ← za mało" if luz < 1 else ""), 10, kol)

tekst_px(20, 28, f"{TYTUL}: szkic poglądowy z wymiarami (cm), odtworzony z duza_garderoba.scad", 16, "#000", bold=True)
tekst_px(20, 48, "szare/przerywane = otoczenie (ściany, komin, skos), nie produkt · brązowe = płyta 18 mm · "
         "brązowe przerywane = elementy zasłonięte · niebieskie przerywane = obrys elementów wyżej/w tle", 10, "#555")
tekst_px(20, 64, "czerwone = wymiary zewnętrzne i łańcuchy · niebieskie = wymiary w świetle i elementów wewnętrznych · "
         "zielone = poziomy od podłogi · płyty 1,8 bez etykiety w łańcuchach", 10, "#555")

w = int(PB.X(80) + 40); h = int(y_uw + 16 * (len(LUZY) + 2))
svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">'
       '<rect width="100%" height="100%" fill="#fff"/>' + "".join(out) + '</svg>')
html = f'''<!doctype html><html lang="pl"><meta charset="utf-8"><title>{TYTUL} – szkic</title>
<body style="font-family:sans-serif;background:#fff;margin:20px">
<h2>{TYTUL}: szkic poglądowy</h2>
<p>Ściana A (z kominem) i ściana B (z biurkiem): widoki z przodu od strony pokoju, rzuty z góry i przekrój boczny ściany B.
Wymiary w cm. Specyfikacja: duza_garderoba.md.</p>{svg}</body></html>'''
open(sys.argv[1], "w", encoding="utf-8").write(html)
