#!/usr/bin/env python3
# Szkic poglądowy mebla – faza analizy (szablon skilla szkic-mebla).
# Skopiuj do <mebel>/spec/szkic.py i zastąp sekcje "PARAMETRY", "OTOCZENIE", "MEBEL", "WYMIARY", "PRZEKRÓJ".
# Użycie: python3 spec/szkic.py <wyjście.html>     (HTML z osadzonym SVG; wymiary w cm)
#
# Zasady (AGENTS.md, faza analizy):
#  - widok z przodu od strony pokoju: X rośnie w prawo TAK, JAK WIDZI OBSERWATOR (x=0 to lewa ściana),
#  - otoczenie szare i przerywane, płyta 18 mm w kolorze drewna, drzwiczki półprzezroczyste z uchwytem, HDF innym kolorem,
#  - wymiary w świetle liczy skrypt (przedzialy()), nigdy nie wpisuj ich ręcznie.
# Tylko biblioteka standardowa. Teksty: tylko encje XML (&amp; &lt; &gt; &quot;) albo Unicode, bez &nbsp;.
import sys

# ---------- PARAMETRY (z specyfikacji) ----------
TYTUL = "Przykładowy mebel"
W = 120; H = 260        # wymiary ściany/wnęki (cm)
T = 1.8                 # płyta korpusu 18 mm
TB = 0.3                # HDF 3 mm
NOZ = 10                # nóżki
X0, X1 = 0.5, 119.5     # obrys mebla (luz 0,5 przy ścianach)
DOL_TOP = 90            # góra szafki dolnej
GORA_Z0, GORA_TOP = 150, 250   # szafka wisząca
D_DOL, D_GORA = 58, 35  # głębokości (z tyłem)

S = 2.4                 # skala: px na cm
M = 60                  # margines (px)
DREWNO = "#e8d2a8"; DRZWI = "#c9a86a"; HDF = "#6a4"
OTOCZ_FILL = "#ddd"; OTOCZ_STROKE = "#888"; KRESKA = "4,3"
WYM = "#c00"; WYM2 = "#06c"

out = []
def X(x): return M + x * S
def Y(z): return M + (H - z) * S
def rect(x0, z0, x1, z1, fill, stroke="#333", sw=1, dash=None, op=1):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<rect x="{X(x0):.1f}" y="{Y(z1):.1f}" width="{(x1-x0)*S:.1f}" height="{(z1-z0)*S:.1f}" '
               f'fill="{fill}" fill-opacity="{op}" stroke="{stroke}" stroke-width="{sw}"{d}/>')
def text(x, z, t, size=11, color="#222", anchor="middle"):
    out.append(f'<text x="{X(x):.1f}" y="{Y(z):.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}" '
               f'font-family="DejaVu Sans, sans-serif">{t}</text>')
def otoczenie(x0, z0, x1, z1, opis=None):
    """Element otoczenia (nie produkt): szary, przerywany."""
    rect(x0, z0, x1, z1, OTOCZ_FILL, OTOCZ_STROKE, 1, KRESKA)
    if opis: text((x0 + x1) / 2, (z0 + z1) / 2 - 3, opis, 9, "#666")
def plyta(x0, z0, x1, z1): rect(x0, z0, x1, z1, DREWNO)
def drzwi(x0, z0, x1, z1, zawias):
    """Drzwiczki półprzezroczyste; uchwyt po stronie przeciwnej do zawiasu ("L"/"P" – strona obserwatora)."""
    rect(x0 + 0.15, z0 + 0.15, x1 - 0.15, z1 - 0.15, DRZWI, "#5a4220", 1.2, op=0.55)
    hx = x1 - 4 if zawias == "L" else x0 + 4
    zc = (z0 + z1) / 2
    out.append(f'<line x1="{X(hx):.1f}" y1="{Y(zc+6):.1f}" x2="{X(hx):.1f}" y2="{Y(zc-6):.1f}" stroke="#222" stroke-width="3"/>')
def nozki(x0, x1):
    for x in (x0 + 3, x1 - 5): rect(x, 0, x + 2, NOZ, "#777", "#333")
def przedzialy(z_dol, z_gora, n):
    """n równych przedziałów w świetle między wieńcem dolnym (spód na z_dol) a górnym (wierzch na z_gora).
    Zwraca listę (z0, z1) świateł; półki leżą między kolejnymi przedziałami."""
    swiatlo = (z_gora - z_dol - 2 * T - (n - 1) * T) / n
    wynik, z = [], z_dol + T
    for _ in range(n):
        wynik.append((z, z + swiatlo)); z += swiatlo + T
    return wynik
def korpus(x0, x1, z_dol, z_gora, n, opis=""):
    """Korpus: 2 boki, wieniec dolny i górny, n-1 półek; wymiar w świetle wpisany w każdy przedział."""
    plyta(x0, z_dol, x1, z_dol + T); plyta(x0, z_gora - T, x1, z_gora)
    plyta(x0, z_dol + T, x0 + T, z_gora - T); plyta(x1 - T, z_dol + T, x1, z_gora - T)
    p = przedzialy(z_dol, z_gora, n)
    for i, (z0, z1) in enumerate(p):
        if i < n - 1: plyta(x0 + T, z1, x1 - T, z1 + T)
        text((x0 + x1) / 2, (z0 + z1) / 2 - 3, f"{opis} {z1 - z0:.1f}".strip(), 9)
    return p
def wymiar_poziomy(x0, x1, z, etykieta, kolor=WYM, nad=False):
    """Szerokość modułu: linia wymiarowa pod (nad=False) albo nad (nad=True) wysokością z."""
    yy = Y(z) + (-14 if nad else 18)
    out.append(f'<line x1="{X(x0):.1f}" y1="{yy:.1f}" x2="{X(x1):.1f}" y2="{yy:.1f}" stroke="{kolor}"/>')
    for x in (x0, x1):
        out.append(f'<line x1="{X(x):.1f}" y1="{yy-4:.1f}" x2="{X(x):.1f}" y2="{yy+4:.1f}" stroke="{kolor}"/>')
    out.append(f'<text x="{(X(x0)+X(x1))/2:.1f}" y="{yy + (-4 if nad else 14):.1f}" font-size="11" text-anchor="middle" '
               f'fill="{kolor}" font-family="DejaVu Sans, sans-serif">{etykieta}</text>')
def poziom(z, etykieta):
    """Linia poziomu z wysokością z prawej strony widoku."""
    out.append(f'<line x1="{X(W)+8:.1f}" y1="{Y(z):.1f}" x2="{X(W)+22:.1f}" y2="{Y(z):.1f}" stroke="{WYM}"/>')
    out.append(f'<text x="{X(W)+26:.1f}" y="{Y(z)+4:.1f}" font-size="10" fill="{WYM}" font-family="DejaVu Sans, sans-serif">{etykieta}</text>')
def cm(v): return f"{v:g}".replace(".", ",")

# ---------- OTOCZENIE (nie produkt) ----------
rect(0, 0, W, H, "#f4f4f4", "#999", 1, "6,4")                       # ściana
rect(-4, 0, 0, H, "#bbb", "#999"); rect(W, 0, W + 4, H, "#bbb", "#999")  # ściany boczne
otoczenie(20, 0, 100, 0.01)                                         # podłoga (opcjonalnie)
otoczenie(60, 100, 110, 125, "gniazdka (istn.)")

# ---------- MEBEL ----------
nozki(X0, X1)
p_dol = korpus(X0, X1, NOZ, DOL_TOP, 2, "")
mid = (X0 + X1) / 2
drzwi(X0, NOZ + 0.2, mid - 0.15, DOL_TOP - 0.2, "L"); drzwi(mid + 0.15, NOZ + 0.2, X1, DOL_TOP - 0.2, "P")
p_gora = korpus(X0, X1, GORA_Z0, GORA_TOP, 3, "")
drzwi(X0, GORA_Z0 + 0.2, X1, GORA_TOP - 0.2, "L")

# ---------- WYMIARY (cm) ----------
wymiar_poziomy(X0, X1, 0, f"dół {cm(round(X1 - X0, 1))}")                 # szerokości modułów dołu
wymiar_poziomy(X0, X1, H, f"góra {cm(round(X1 - X0, 1))}", WYM2, nad=True)  # i góry osobno
for z, l in [(GORA_TOP, "góra szafki"), (GORA_Z0, "spód szafki"), (DOL_TOP, "blat"), (NOZ, "nóżki")]:
    poziom(z, f"{cm(z)} {l}")

# ---------- PRZEKRÓJ BOCZNY (y = odległość od ściany; gdy głębokość jest istotna) ----------
SP = 1.6                                   # dodatkowe powiększenie przekroju w osi y
OX = M + W * S + 150
def PX(y): return OX + y * S * SP
def PR(y0, z0, y1, z1, fill, stroke="#333", dash=None, op=1):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<rect x="{PX(y0):.1f}" y="{Y(z1):.1f}" width="{(y1-y0)*S*SP:.1f}" height="{(z1-z0)*S:.1f}" '
               f'fill="{fill}" fill-opacity="{op}" stroke="{stroke}"{d}/>')
def PT(y, z, t, size=10, color="#222", anchor="start"):
    out.append(f'<text x="{PX(y):.1f}" y="{Y(z):.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}" '
               f'font-family="DejaVu Sans, sans-serif">{t}</text>')
PR(-4, 0, 0, H, "#bbb", "#999")                                     # ściana tylna (otoczenie)
PT(0, H + 8, "przekrój boczny (ściana po lewej)", 11)
for z0, z1, d, p in [(NOZ, DOL_TOP, D_DOL, p_dol), (GORA_Z0, GORA_TOP, D_GORA, p_gora)]:
    PR(0, z0, TB, z1, HDF, "#363")                                  # HDF od strony ściany
    PR(TB, z0, d - T, z1, "#f3e6cc", "#999", None, 0.6)             # obrys boku
    for z in [z0, z1 - T] + [b for _, b in p[:-1]]: PR(TB, z, d - T, z + T, DREWNO)  # wieńce i półki
    PR(d - T, z0 + 0.2, d, z1 - 0.2, DRZWI, "#5a4220", None, 0.55)   # drzwiczki
    PT(d + 2, z1 - 6, f"głęb. {cm(d)} (z HDF i drzwiami)", 9)
for y in (3, D_DOL - 6): PR(y, 0, y + 1.5, NOZ, "#777")             # nóżki

w = int(OX + max(D_DOL, D_GORA) * S * SP + 200); h = int(2 * M + H * S)
svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">'
       '<rect width="100%" height="100%" fill="#fff"/>' + "".join(out) + '</svg>')
html = f'''<!doctype html><html lang="pl"><meta charset="utf-8"><title>{TYTUL} – szkic</title>
<body style="font-family:sans-serif;background:#fff;margin:20px">
<h2>{TYTUL}: szkic poglądowy</h2>
<p>Widok z przodu od strony pokoju i przekrój boczny, wymiary w cm. Szare i przerywane linie to otoczenie, nie produkt.
Brązowy to płyta 18 mm, półprzezroczyste prostokąty z uchwytem to drzwiczki, zielony to HDF.</p>{svg}</body></html>'''
open(sys.argv[1], "w", encoding="utf-8").write(html)
