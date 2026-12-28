#!/usr/bin/env python3
# Szkic poglądowy – szafa w wiatrołapie (skill szkic-mebla).
# Użycie: python3 spec/szkic.py <wyjście.html>     (HTML z osadzonym SVG; wymiary w cm)
#
# Widoki:
#  - z przodu od strony wiatrołapu, z frontami: x = 0 to lewa ściana wnęki, X rośnie w prawo tak, jak widzi
#    obserwator (w szafa_wiatrolap.scad odwrotnie: sekcja lewa ma najwyższe X, patrz AGENTS.md reguła 6),
#  - z przodu bez frontów (wnętrze) z wymiarami w świetle w każdym przedziale,
#  - przekrój boczny części wieszakowej (y = odległość od tylnej ściany wnęki),
#  - rzut z góry z łukami otwarcia drzwi.
# Tylko biblioteka standardowa. Teksty: tylko encje XML albo Unicode, bez &nbsp;.
import sys

# ---------- PARAMETRY (ze specyfikacji szafa_wiatrolap.md, zgodne z szafa_wiatrolap.scad) ----------
TYTUL = "Szafa w wiatrołapie"
W, D, H = 166.4, 101, 276.2      # wnęka: szerokość, głębokość, wysokość
T = 1.8                          # płyta korpusu 18 mm
TB = 0.3                         # HDF 3 mm, doklejony od zewnątrz
TF = 1.8                         # fronty MDF 18 mm
GL_SZAFY = 60                    # głębokość szafy z frontem
D_KORP = GL_SZAFY - TF - TB      # głębokość płyt korpusu
BLENDA = 3                       # blendy boczne przy obu ścianach (od dołu szafy, nad cokołem, do góry szafy); bez blendy górnej
LUZ_SUFIT = 0.5                  # luz montażowy pod sufitem
KW = W - 2 * BLENDA              # szerokość korpusów
KOL = KW / 3                     # kolumna frontów (3 równe)
H_COKOL = 8                      # korpus na nóżkach kuchennych; od frontu tylko cokół cofnięty 4 cm, wentylacja
COKOL_COFN = 4
NOZKA_FI = 3                     # nóżka kuchenna (poglądowo), oś 5 cm od krawędzi korpusu
NOZKA_OD_KRAW = 5
Z_SZUFLADY = 50                  # pas szuflad 8–50 (2 fronty po 21)
Z_PODZIAL = 205                  # moduł dolny 8–205, nadstawka 205–275,7
Z_GORA = H - LUZ_SUFIT           # góra korpusu, frontów i blend bocznych (0,5 pod sufitem)
SZCZ = 0.4                       # szczelina frontów (standard, szczelina_frontu() w libs/plyta.scad)
def front_zakres(a, b, sasiad_a, sasiad_b):
    """Jak front_zakres() w libs/plyta.scad: pole [a, b] -> (początek, koniec) frontu.
    "front" = połowa szczeliny, "wolna" = 0, cokolwiek innego (ściana, blenda...) = pełna szczelina."""
    od = lambda s: SZCZ / 2 if s == "front" else (0 if s == "wolna" else SZCZ)
    return a + od(sasiad_a), b - od(sasiad_b)
RAMKA, ODSTEP_FREZOW = 6, 0.6   # standardowy podwójny frez-ramka: 6 cm od krawędzi, druga linia 0,6 dalej
Z_DRAZEK = 165                   # drążek części wieszakowej (sekcje lewa + środkowa)
POLKI_WIESZ = [Z_SZUFLADY, 180]  # wierzchy półek w module dolnym części wieszakowej
POLKI_PRAWA = [Z_SZUFLADY, 80, 105, 130, 155, 180]   # wierzchy półek w module dolnym sekcji prawej (bez szuflad wewn.)
POLKA_NADST = 240                # półka w obu nadstawkach
LUSTRO = (33, 128); Z_LUSTRO = 62   # lustro na środkowych drzwiach
UCHWYT = 16                      # uchwyt (rozstaw 128 mm)
Z_UCHWYTY_DRZWI = [100, Z_PODZIAL + 5]   # dół pionowych uchwytów drzwi
ZAWIASY = {"L": "L", "S": "P", "P": "P"}  # strona zawiasów kolumn (lewa, środkowa, prawa) – jak widzi obserwator
ZAWIASY_Z = [70, 127, 185, 220, 260]      # orientacyjne wysokości zawiasów (drzwi 155 – 3, górne – 2)

S = 2.4                 # px na cm
M = 60                  # margines (px)
TOP = 50                # px na tytuł
DREWNO = "#e8d2a8"; DRZWI = "#c9a86a"; HDF = "#6a4"; MDF = "#efe9df"
OTOCZ_FILL = "#ddd"; OTOCZ_STROKE = "#888"; KRESKA = "4,3"
WYM = "#c00"; WYM2 = "#06c"; ZAWIAS = "#c0392b"; OKUCIE = "#555"

# ---------- WYLICZENIA ----------
X_KOL = [BLENDA + i * KOL for i in range(4)]     # granice kolumn (od lewej ściany)
X_WIESZ = (X_KOL[0], X_KOL[2])                    # korpus wieszakowy: sekcje lewa + środkowa
X_PRAWA = (X_KOL[2], X_KOL[3])                    # korpus sekcji prawej
Z_SZUFLADA_SRODEK = H_COKOL + (Z_SZUFLADY - H_COKOL) / 2
# szuflady GTV AXIS PRO B (bok 120 mm; system 13,9 nad płytą), NL 55: 2 w pionie co połowę pasa od wieńca dolnego do półki 50
H_SKRZ, NL = 13.9, 55
PODZ_SZ = (Z_SZUFLADY - T - (H_COKOL + T)) / 2
SKRZYNKI = [(z, z + H_SKRZ) for z in (H_COKOL + T, H_COKOL + T + PODZ_SZ)]

def swiatla(z_dol, z_gora, polki):
    """Przedziały w świetle w korpusie z wieńcem dolnym (spód z_dol) i górnym (wierzch z_gora);
    polki = wierzchy półek. Zwraca listę (z0, z1)."""
    granice = [z_dol + T] + [p for p in sorted(polki)] + [z_gora]
    spody = [p - T for p in sorted(polki)] + [z_gora - T]
    return [(granice[i], spody[i]) for i in range(len(spody))]

out = []
def cm(v): return f"{round(v, 1):g}".replace(".", ",")
def line(px0, py0, px1, py1, color, sw=1, dash=None):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<line x1="{px0:.1f}" y1="{py0:.1f}" x2="{px1:.1f}" y2="{py1:.1f}" stroke="{color}" stroke-width="{sw}"{d}/>')
def ptext(px, py, t, size=10, color="#222", anchor="middle", bold=False):
    b = ' font-weight="bold"' if bold else ''
    out.append(f'<text x="{px:.1f}" y="{py:.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}"{b} '
               f'font-family="DejaVu Sans, sans-serif">{t}</text>')
def prect(px, py, pw, ph, fill, stroke="#333", sw=1, dash=None, op=1):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<rect x="{px:.1f}" y="{py:.1f}" width="{pw:.1f}" height="{ph:.1f}" fill="{fill}" '
               f'fill-opacity="{op}" stroke="{stroke}" stroke-width="{sw}"{d}/>')

class Widok:
    """Widok pionowy: poziomo dowolna oś (x albo y) w cm od ox (px), pionowo z od podłogi."""
    def __init__(self, ox): self.ox = ox
    def X(self, x): return self.ox + x * S
    def Y(self, z): return TOP + M + (H - z) * S
    def rect(self, x0, z0, x1, z1, fill, stroke="#333", sw=1, dash=None, op=1):
        prect(self.X(x0), self.Y(z1), (x1 - x0) * S, (z1 - z0) * S, fill, stroke, sw, dash, op)
    def text(self, x, z, t, size=10, color="#222", anchor="middle", bold=False):
        ptext(self.X(x), self.Y(z), t, size, color, anchor, bold)
    def plyta(self, x0, z0, x1, z1, fill=DREWNO): self.rect(x0, z0, x1, z1, fill)
    def otoczenie(self, x0, z0, x1, z1): self.rect(x0, z0, x1, z1, OTOCZ_FILL, OTOCZ_STROKE, 1, KRESKA)
    def wymiar(self, x0, x1, z, etykieta, kolor=WYM, dy=18):
        yy = self.Y(z) + dy
        line(self.X(x0), yy, self.X(x1), yy, kolor)
        for x in (x0, x1): line(self.X(x), yy - 4, self.X(x), yy + 4, kolor)
        ptext((self.X(x0) + self.X(x1)) / 2, yy + (14 if dy > 0 else -4), etykieta, 10, kolor)
    def poziom(self, xp, z, etykieta, kolor=WYM, dy=0):
        line(self.X(xp) + 8, self.Y(z), self.X(xp) + 22, self.Y(z), kolor)
        ptext(self.X(xp) + 26, self.Y(z) + 4 + dy, etykieta, 10, kolor, "start")

def wneka(v, opis_sciany=True):
    """Otoczenie widoku z przodu: ściany boczne, sufit, podłoga, tylna ściana w tle."""
    v.rect(0, 0, W, H, "#f6f6f6", "#aaa", 1, "6,4")
    v.otoczenie(-6, 0, 0, H + 6); v.otoczenie(W, 0, W + 6, H + 6); v.otoczenie(-6, H, W + 6, H + 6)
    v.otoczenie(-6, -3, W + 6, 0)
    if opis_sciany: v.text(W / 2, H + 9, "sufit (otoczenie)", 9, "#666")

def blendy(v):
    v.plyta(0, H_COKOL, BLENDA, Z_GORA, MDF); v.plyta(W - BLENDA, H_COKOL, W, Z_GORA, MDF)

def cokol(v):
    v.rect(0, 0, W, H_COKOL, "#cfcac2")          # cokół od ściany do ściany (pod blendami też)
    n = 12
    for i in range(n):
        xc = (i + 0.5) * W / n
        v.rect(xc - 3.5, 2.75, xc + 3.5, 5.25, "#666", "#444")

# ---------- WIDOK 1: Z PRZODU, Z FRONTAMI ----------
v1 = Widok(M + 70)
ptext(v1.X(W / 2), TOP + 20, "WIDOK Z PRZODU (od strony wiatrołapu)", 13, "#333", bold=True)
wneka(v1)
cokol(v1)
blendy(v1)
# pasy frontów: (dół, góra, szuflada?, sąsiad pod, sąsiad nad); pod szufladą dolną cofnięty cokół = "wolna"
pasy = [(H_COKOL, Z_SZUFLADA_SRODEK, True, "wolna", "front"),
        (Z_SZUFLADA_SRODEK, Z_SZUFLADY, True, "front", "front"),
        (Z_SZUFLADY, Z_PODZIAL, False, "front", "front"),
        (Z_PODZIAL, Z_GORA, False, "front", "wolna")]
def kolumna(k):
    """Zakres frontów kolumny k (0 = lewa) w x: skrajne mają pełną szczelinę od blendy."""
    return front_zakres(X_KOL[k], X_KOL[k + 1], "blenda" if k == 0 else "front", "blenda" if k == 2 else "front")
for k, strona in enumerate(ZAWIASY.values()):
    x0, x1 = kolumna(k)
    for za, zb, szuflada, sa, sb in pasy:
        z0, z1 = front_zakres(za, zb, sa, sb)
        v1.rect(x0, z0, x1, z1, DRZWI, "#5a4220", 1.2, op=0.55)
        for r in (RAMKA, RAMKA + ODSTEP_FREZOW):                               # podwójny frez-ramka
            v1.rect(x0 + r, z0 + r, x1 - r, z1 - r, "none", "#8a6d3b", 0.8)
        if szuflada:                                                     # uchwyt szuflady: poziomo na środku
            zc, xc = (z0 + z1) / 2, (x0 + x1) / 2
            line(v1.X(xc - UCHWYT / 2), v1.Y(zc), v1.X(xc + UCHWYT / 2), v1.Y(zc), OKUCIE, 3)
    hx = X_KOL[k + 1] - 4 if strona == "L" else X_KOL[k] + 4                     # uchwyt drzwi po stronie otwierania
    for zu in Z_UCHWYTY_DRZWI: line(v1.X(hx), v1.Y(zu), v1.X(hx), v1.Y(zu + UCHWYT), OKUCIE, 3)
    zx = X_KOL[k] + 0.8 if strona == "L" else X_KOL[k + 1] - 0.8                 # zawiasy
    for zz in ZAWIASY_Z: v1.rect(zx - 0.6, zz - 3, zx + 0.6, zz + 3, ZAWIAS, ZAWIAS)
# lustro na środkowych drzwiach
lx0 = X_KOL[1] + (KOL - LUSTRO[0]) / 2
v1.rect(lx0, Z_LUSTRO, lx0 + LUSTRO[0], Z_LUSTRO + LUSTRO[1], "#cfe3ee", "#5a8aa5", 1.5)
v1.text(lx0 + LUSTRO[0] / 2, Z_LUSTRO + LUSTRO[1] / 2 + 4, "lustro", 10, "#2d5c78")
v1.text(lx0 + LUSTRO[0] / 2, Z_LUSTRO + LUSTRO[1] / 2 - 4, f"{cm(LUSTRO[0])} × {cm(LUSTRO[1])}", 9, "#2d5c78")
# wymiary
for k in range(3): v1.wymiar(*kolumna(k), 0, f"front {cm(kolumna(k)[1] - kolumna(k)[0])}", dy=20)
v1.wymiar(0, BLENDA, 0, cm(BLENDA), dy=20); v1.wymiar(W - BLENDA, W, 0, cm(BLENDA), dy=20)
v1.wymiar(0, W, 0, f"wnęka {cm(W)}", WYM2, dy=42)
for z, l in [(H, "sufit"), (Z_GORA, "korpus"), (Z_LUSTRO + LUSTRO[1], "lustro"),
             (Z_PODZIAL, "podział modułów"), (Z_LUSTRO, "lustro"), (Z_SZUFLADY, "szuflady"),
             (Z_SZUFLADA_SRODEK, ""), (H_COKOL, "cokół")]:
    v1.poziom(W + 6, z, f"{cm(z)} {l}".strip(), dy=-4 if z == H else (5 if z == Z_GORA else 0))

# ---------- WIDOK 2: Z PRZODU, BEZ FRONTÓW (wnętrze) ----------
v2 = Widok(v1.X(W) + 190)
ptext(v2.X(W / 2), TOP + 20, "WNĘTRZE (bez frontów), światła w cm", 13, "#333", bold=True)
wneka(v2)
cokol(v2)
blendy(v2)
def korpus(v, xa, xb, z_dol, z_gora, polki, opisy=None, bez_swiatla=()):
    """Skrzynka: wieniec dolny i górny na całą szerokość, boki na wieńcu, półki; światła wpisane."""
    v.rect(xa, z_dol, xb, z_gora, "#f6efe2", "#999")                     # HDF w tle (widok od frontu)
    v.plyta(xa, z_dol, xb, z_dol + T); v.plyta(xa, z_gora - T, xb, z_gora)
    v.plyta(xa, z_dol + T, xa + T, z_gora - T); v.plyta(xb - T, z_dol + T, xb, z_gora - T)
    for p in polki: v.plyta(xa + T, p - T, xb - T, p)
    sw = swiatla(z_dol, z_gora, polki)
    for i, (z0, z1) in enumerate(sw):
        opis = opisy[i] if opisy and i < len(opisy) else ""
        zt = (z0 + z1) / 2
        if opis: v.text((xa + xb) / 2, zt + 2, opis, 9, "#555")
        if i in bez_swiatla: continue                                    # przedział zasłonięty (np. szufladami)
        v.text((xa + xb) / 2, zt - 7, cm(z1 - z0), 10, "#222", bold=True)
    return sw
# moduł dolny
korpus(v2, *X_WIESZ, H_COKOL, Z_PODZIAL, POLKI_WIESZ, ["", "wieszaki (drążek 165)", "półka"], bez_swiatla=(0,))
korpus(v2, *X_PRAWA, H_COKOL, Z_PODZIAL, POLKI_PRAWA, bez_swiatla=(0,))
# nadstawki
korpus(v2, *X_WIESZ, Z_PODZIAL, Z_GORA, [POLKA_NADST])
korpus(v2, *X_PRAWA, Z_PODZIAL, Z_GORA, [POLKA_NADST])
# przegroda środkowa tylko w strefie szuflad + szuflady
xs = X_KOL[1]
v2.plyta(xs - T / 2, H_COKOL + T, xs + T / 2, Z_SZUFLADY - T)
for xa, xb in [(X_WIESZ[0] + T, xs - T / 2), (xs + T / 2, X_WIESZ[1] - T), (X_PRAWA[0] + T, X_PRAWA[1] - T)]:
    for z0, z1 in SKRZYNKI:
        v2.rect(xa + 1.3, z0, xb - 1.3, z1, "#d9dcdf", "#7a7f85")
        v2.text((xa + xb) / 2, (z0 + z1) / 2 - 2, f"AXIS PRO B, LW {cm(xb - xa)}", 8, "#555")
# drążek
v2.rect(X_WIESZ[0] + T, Z_DRAZEK - 0.75, X_WIESZ[1] - T, Z_DRAZEK + 0.75, "#888", "#444")
v2.text(sum(X_WIESZ) / 2, Z_DRAZEK + 3, f"drążek owalny 30×15, {cm(X_WIESZ[1] - X_WIESZ[0] - 2 * T)}, bez wspornika", 8, "#444")
# wymiary
v2.wymiar(*X_WIESZ, 0, f"korpus wieszakowy {cm(X_WIESZ[1] - X_WIESZ[0])} (św. {cm(X_WIESZ[1] - X_WIESZ[0] - 2 * T)})", dy=20)
v2.wymiar(*X_PRAWA, 0, f"prawy {cm(KOL)}", dy=20)
v2.wymiar(BLENDA, W - BLENDA, 0, f"korpusy {cm(KW)}", WYM2, dy=42)
for z in sorted({H_COKOL, Z_SZUFLADY, 80, 105, 130, 155, Z_DRAZEK, 180, Z_PODZIAL, POLKA_NADST, Z_GORA}):
    v2.poziom(W + 36, z, cm(z) + (" drążek" if z == Z_DRAZEK else ""))

# ---------- WIDOK 3: PRZEKRÓJ BOCZNY CZĘŚCI WIESZAKOWEJ ----------
SP = 1.0
v3 = Widok(v2.X(W) + 230)
ptext(v3.X(D / 2), TOP + 20, "PRZEKRÓJ – część wieszakowa", 13, "#333", bold=True)
v3.otoczenie(-6, 0, 0, H + 6); v3.otoczenie(-6, H, D + 10, H + 6); v3.otoczenie(-6, -3, D + 10, 0)
v3.text(-3, H + 9, "ściana tylna", 9, "#666", "end")
v3.rect(GL_SZAFY, 0, D, H, "#fafafa", "#aaa", 1, "6,4")
v3.text((GL_SZAFY + D) / 2, 150, "wolna część", 9, "#666"); v3.text((GL_SZAFY + D) / 2, 143, "wnęki", 9, "#666")
y_f = TB + D_KORP                                         # tylna płaszczyzna frontów
for z0, z1, polki in [(H_COKOL, Z_PODZIAL, POLKI_WIESZ), (Z_PODZIAL, Z_GORA, [POLKA_NADST])]:
    v3.rect(0, z0 + T - 0.75 * T, TB, z1 - T + 0.75 * T, HDF, "#363")          # HDF z zakładką
    v3.rect(TB, z0, y_f, z1, "#f3e6cc", "#999", op=0.6)                       # obrys boku
    for z in [z0, z1 - T] + [p - T for p in polki]: v3.plyta(TB, z, y_f, z + T)
v3.rect(y_f - COKOL_COFN - T, 0, y_f - COKOL_COFN, H_COKOL, "#cfcac2")          # listwa cokołu (cofnięta)
for yn in (TB + NOZKA_OD_KRAW, y_f - COKOL_COFN - T - NOZKA_FI):                 # nóżki kuchenne (bez ramy cokołu)
    v3.rect(yn - NOZKA_FI / 2, 0, yn + NOZKA_FI / 2, H_COKOL, "#b8bcc0", "#555")
v3.text((TB + y_f) / 2, 3, "nóżki kuchenne", 8, "#555")
for z0, z1 in SKRZYNKI:
    v3.rect(y_f - NL, z0, y_f, z1, "#d9dcdf", "#7a7f85")                         # skrzynki stalowe, NL 550
for za, zb, _, sa, sb in pasy:
    z0, z1 = front_zakres(za, zb, sa, sb)
    v3.rect(y_f, z0, GL_SZAFY, z1, DRZWI, "#5a4220", 1, op=0.8)
out.append(f'<ellipse cx="{v3.X(TB + D_KORP / 2):.1f}" cy="{v3.Y(Z_DRAZEK):.1f}" rx="{1.5 * S:.1f}" ry="{0.75 * S:.1f}" fill="#888" stroke="#333"/>')
v3.rect(TB + 6, Z_DRAZEK - 110, y_f - 6, Z_DRAZEK, "#dfe9f2", "#6b8fb0", 1, "6,4", 0.5)
v3.text(TB + D_KORP / 2, Z_DRAZEK - 50, "ubrania", 9, "#456")
v3.text(TB + D_KORP / 2, Z_DRAZEK - 57, f"do 110 (dół {cm(Z_DRAZEK - 110)})", 9, "#456")
v3.text(TB + D_KORP / 2, H_COKOL + 9, "buty", 9, "#555"); v3.text(TB + D_KORP / 2, Z_SZUFLADA_SRODEK + 8, "buty", 9, "#555")
v3.wymiar(0, GL_SZAFY, 0, f"{cm(GL_SZAFY)} z frontem", WYM, dy=20)
v3.wymiar(GL_SZAFY, D, 0, f"≈{cm(D - GL_SZAFY)}", WYM, dy=20)
v3.wymiar(TB, y_f, 0, f"korpus {cm(D_KORP)}", WYM, dy=42)
v3.wymiar(0, D, 0, f"głębokość wnęki {cm(D)}", WYM2, dy=64)
v3.text(D + 4, 20, "HDF 0,3 przy ścianie,", 8, "#363", "start")
v3.text(D + 4, 14, f"front {cm(TF)}, cokół cofn. {cm(COKOL_COFN)}", 8, "#363", "start")
v3.text(D + 4, 8, "pokój →", 9, "#333", "start")

# ---------- WIDOK 4: RZUT Z GÓRY (pod widokiem z przodu) ----------
PY0 = v1.Y(0) + 110
def PX(x): return v1.X(x)
def PY(y): return PY0 + y * S      # y = odległość od tylnej ściany
ptext(PX(W / 2), PY0 - 22, "RZUT Z GÓRY", 13, "#333", bold=True)
prect(PX(-6), PY(-6), (W + 12) * S, 6 * S, OTOCZ_FILL, OTOCZ_STROKE, 1, KRESKA)
prect(PX(-6), PY(0), 6 * S, D * S, OTOCZ_FILL, OTOCZ_STROKE, 1, KRESKA)
prect(PX(W), PY(0), 6 * S, D * S, OTOCZ_FILL, OTOCZ_STROKE, 1, KRESKA)
prect(PX(0), PY(GL_SZAFY), W * S, (D - GL_SZAFY) * S, "#fafafa", "#aaa", 1, "6,4")
for xa, xb in (X_WIESZ, X_PRAWA):
    prect(PX(xa), PY(0), (xb - xa) * S, TB * S, HDF, "#363")
    prect(PX(xa), PY(TB), (xb - xa) * S, D_KORP * S, "#f3e6cc", "#333")
line(PX(X_KOL[1]), PY(TB), PX(X_KOL[1]), PY(y_f), "#999", 1, "5,4")
ptext(PX(X_KOL[1]), PY(y_f * 0.25), "przegroda tylko przy szufladach", 9, "#666")
ptext(PX(sum(X_WIESZ) / 2), PY(y_f * 0.65), "część wieszakowa (sekcja lewa + środkowa)", 9, "#444")
ptext(PX(sum(X_PRAWA) / 2), PY(y_f / 2) + 4, "półki", 9, "#444")
for k in range(3):
    fx0, fx1 = kolumna(k)
    prect(PX(fx0), PY(y_f), (fx1 - fx0) * S, TF * S, DRZWI, "#5a4220", 1, None, 0.8)
prect(PX(0), PY(y_f), BLENDA * S, TF * S, MDF, "#333"); prect(PX(W - BLENDA), PY(y_f), BLENDA * S, TF * S, MDF, "#333")
for k, strona in enumerate(ZAWIASY.values()):        # łuki otwarcia drzwi (90°)
    hx = X_KOL[k] if strona == "L" else X_KOL[k + 1]
    ex = X_KOL[k + 1] if strona == "L" else X_KOL[k]
    sweep = 1 if strona == "L" else 0
    out.append(f'<path d="M {PX(ex):.1f} {PY(GL_SZAFY):.1f} A {KOL * S:.1f} {KOL * S:.1f} 0 0 {sweep} '
               f'{PX(hx):.1f} {PY(GL_SZAFY + KOL):.1f}" fill="none" stroke="{ZAWIAS}" stroke-dasharray="6,4" stroke-width="1.2"/>')
    line(PX(hx), PY(GL_SZAFY), PX(hx), PY(GL_SZAFY + KOL), ZAWIAS, 2)
line(PX(0), PY(D), PX(W), PY(D), "#888", 1, "8,4")
ptext(PX(W / 2), PY(D) - 4, "lico wnęki", 9, "#666")
ptext(PX(W / 2), PY(D + 18), f"otwarte drzwi wystają ok. {cm(GL_SZAFY + KOL - D)} poza lico wnęki", 10, ZAWIAS)
def wym_pion(px, y0, y1, etykieta):
    line(px, PY(y0), px, PY(y1), WYM)
    for y in (y0, y1): line(px - 4, PY(y), px + 4, PY(y), WYM)
    ptext(px + 6, (PY(y0) + PY(y1)) / 2 + 4, etykieta, 10, WYM, "start")
wym_pion(PX(W + 6) + 16, 0, GL_SZAFY, cm(GL_SZAFY))
wym_pion(PX(W + 6) + 16, GL_SZAFY, D, f"≈{cm(D - GL_SZAFY)}")
wym_pion(PX(W + 6) + 70, 0, D, cm(D))

# ---------- LEGENDA ----------
lx, ly = v2.X(0), PY0 + 10
leg = [(DRZWI, "fronty MDF lakierowany mat, biały, podwójny frez-ramka 6 od krawędzi"),
       (MDF, f"blendy boczne 3 cm przy obu ścianach (od dołu do góry szafy); bez blendy górnej, luz {cm(LUZ_SUFIT)} pod sufitem"),
       (DREWNO, "płyta korpusu 18 mm"), (HDF, "tył HDF 3 mm, doklejony od strony ściany"),
       (ZAWIAS, "zawiasy z cichym domykaniem: lewe drzwi z lewej, środkowe i prawe z prawej"),
       (OKUCIE, "uchwyty 128 mm: w drzwiach pionowo przy krawędzi otwierania, w szufladach poziomo na środku"),
       ("#d9dcdf", f"szuflady GTV AXIS PRO B (bok 120 mm, bez relingów), NL {cm(NL * 10)}, cichy domyk; dno i tył płyta 16 mm"),
       (OTOCZ_FILL, "otoczenie (ściany, sufit, podłoga) – nie produkt")]
for i, (kol, opis) in enumerate(leg):
    prect(lx, ly + i * 22, 18, 14, kol, "#333", 1, KRESKA if kol == OTOCZ_FILL else None)
    ptext(lx + 26, ly + i * 22 + 11, opis, 11, "#222", "start")
ly2 = ly + len(leg) * 22 + 16
for i, t in enumerate(["Korpus na nóżkach kuchennych (10 szt.), od frontu tylko cokół od ściany do ściany, na klipsach. Wentylacja: szczeliny w cokole. Bez LED.",
                       f"Korpus w dwóch modułach: dolny {cm(H_COKOL)}–{cm(Z_PODZIAL)} i nadstawka {cm(Z_PODZIAL)}–{cm(Z_GORA)} (montaż, wnoszenie).",
                       f"Szczeliny {cm(SZCZ * 10)} mm między frontami i od blend; dół szuflad dolnych i góra drzwi górnych równo z korpusem."]):
    ptext(lx, ly2 + i * 18, t, 11, "#222", "start")

w = int(v3.X(D) + 190); h = int(max(PY(D + 30), ly2 + 60) + M)
svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">'
       '<rect width="100%" height="100%" fill="#fff"/>'
       f'<text x="{M}" y="{TOP - 10}" font-size="18" font-weight="bold" font-family="DejaVu Sans, sans-serif" fill="#222">'
       f'{TYTUL}: wnęka {cm(W)} × {cm(D)} × {cm(H)} (wymiary w cm)</text>'
       + "".join(out) + '</svg>')
html = f'''<!doctype html><html lang="pl"><meta charset="utf-8"><title>{TYTUL} – szkic</title>
<body style="font-family:sans-serif;background:#fff;margin:20px">
<h2>{TYTUL}: szkic poglądowy</h2>
<p>Widok z przodu od strony wiatrołapu (z frontami i bez), przekrój boczny części wieszakowej i rzut z góry, wymiary w cm.
Szare i przerywane linie to otoczenie, nie produkt. Brązowy to płyta 18 mm, półprzezroczyste prostokąty z uchwytami to fronty,
zielony to HDF.</p>{svg}</body></html>'''
open(sys.argv[1], "w", encoding="utf-8").write(html)
