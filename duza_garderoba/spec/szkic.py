#!/usr/bin/env python3
# Szkic poglądowy dużej garderoby – odtworzony z modelu duza_garderoba.scad (specyfikacja: ../duza_garderoba.md).
# Dwie ściany: A (z kominem) i B (biurko + regał), obie widziane od strony pokoju; do każdej przekrój boczny.
# Użycie: python3 spec/szkic.py <wyjście.html>     (HTML z osadzonym SVG; wymiary w cm)
# Konwencja: X rośnie w prawo tak, jak widzi obserwator w pokoju (x=0 = lewa ściana).
# W tym modelu ściana tylna jest po stronie +Y, więc X z .scad = X obserwatora (zweryfikowane renderem).
import sys

# ---------- PARAMETRY (ze specyfikacji) ----------
TYTUL = "Duża garderoba"
T = 1.8                     # płyta 18 mm
H_SUF = 285                 # sufit płaski
H_KOL = 164                 # początek skosu: ściana kolankowa (zmiana 165 → 164, 2026-12-28)
SKOS = 147                  # poziomy zasięg skosu (od 164 do 285)

# Ściana A (z kominem), x od lewej ściany
A_WNEKA_L = 89.5            # wnęka lewa: 0–89,5
A_KOMIN = 58                # komin: 89,5–147,5
A_WNEKA_P = 163             # wnęka prawa: 147,5–310,5 (pomiar 2026-12-28)
A_W = A_WNEKA_L + A_KOMIN + A_WNEKA_P
A_GL_WNEKI = 49             # głębokość wnęk (lico komina → ściana)
A_GL_POKOJU = 72            # głębokość ściany bocznej w modelu (od ściany tylnej)
A_POLKI_L = [40, 80, 120, 160, 200, 240]   # spody półek wnęki lewej
A_ZAP = 10                  # wsporniki wyżej od najwyższej półki o tyle
A_NOGA_D = 10               # nogi/wsporniki 1,8 × 10
A_PP_Z = H_KOL - 1          # wnęka prawa: wierzch półki środkowej (1 cm pod początkiem skosu)
A_DRAZEK_Z = A_PP_Z - 10    # oś drążka ⌀ 4
A_PG_SZ = 110               # półka górna wnęki prawej (od lewej krawędzi wnęki)
A_PG_H = 40                 # wysokość przedziału nad półką środkową
A_WIESZAK_H = 10            # listwa wieszakowa przy lewej nodze

# Ściana B (biurko + regał)
B_W = 312
B_GL = 60                   # głębokość ściany bocznej w modelu
R_X0 = 147; R_SZ = 165; R_D = 42   # regał: x 147–312, głęb. 42
R_NOZ = 10; R_PIETRO = 40   # cokół/nogi 10, przedziały w świetle 40
R_N_DOL = 4                 # przedziały części dolnej
R_GORA_H = 100              # boki części górnej
R_N_GORA = 2
BI_Z = 74; BI_SZ = 147; BI_D = 55; BI_RAMA = 10   # biurko: spód blatu 74, rama 10
SW_Z = 134; SW_D = 30; SW_PRZ = 35  # szafki nad biurkiem: spód 134, głęb. 30, rozstaw półek 35
SW_LEWA = 57 - T            # szafka lewa 0–55,2 (bok 53,4–55,2), prawa 55,2–147
SW_LEWA_GORA_X0 = 10        # półka górna lewej szafki zaczyna się 10 od ściany (skos)

S = 2.0; M = 60
DREWNO = "#e8d2a8"; METAL = "#9a9a9a"
OTOCZ_FILL = "#ddd"; OTOCZ_STROKE = "#888"; KRESKA = "4,3"
WYM = "#c00"; WYM2 = "#06c"
H_VIEW = 300

out = []
V = {"ox": M, "oy": 0, "w": 0}
def widok(ox, oy, w): V.update(ox=ox, oy=oy, w=w)
def X(x): return V["ox"] + x * S
def Y(z): return V["oy"] + (H_VIEW - z) * S
def cm(v): return f"{round(v, 1):g}".replace(".", ",")
def rect(x0, z0, x1, z1, fill, stroke="#333", sw=1, dash=None, op=1):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<rect x="{X(x0):.1f}" y="{Y(z1):.1f}" width="{(x1-x0)*S:.1f}" height="{(z1-z0)*S:.1f}" '
               f'fill="{fill}" fill-opacity="{op}" stroke="{stroke}" stroke-width="{sw}"{d}/>')
def poly(pts, fill, stroke, dash=None):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    p = " ".join(f"{X(x):.1f},{Y(z):.1f}" for x, z in pts)
    out.append(f'<polygon points="{p}" fill="{fill}" stroke="{stroke}"{d}/>')
def text(x, z, t, size=10, color="#222", anchor="middle"):
    out.append(f'<text x="{X(x):.1f}" y="{Y(z):.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}" '
               f'font-family="DejaVu Sans, sans-serif">{t}</text>')
def otoczenie(x0, z0, x1, z1, opis=None):
    rect(x0, z0, x1, z1, OTOCZ_FILL, OTOCZ_STROKE, 1, KRESKA)
    if opis: text((x0 + x1) / 2, (z0 + z1) / 2, opis, 9, "#666")
def plyta(x0, z0, x1, z1): rect(x0, z0, x1, z1, DREWNO)
def swiatlo(x0, z0, x1, z1, opis=""):
    """Wpisuje wymiar w świetle (wys., a pod nim szer.) w przedział."""
    text((x0 + x1) / 2, (z0 + z1) / 2 + 1, f"{opis} {cm(z1 - z0)}".strip(), 9)
    text((x0 + x1) / 2, (z0 + z1) / 2 - 8, f"szer. {cm(x1 - x0)}", 8, "#666")
def wymiar_poziomy(x0, x1, z, etykieta, kolor=WYM, nad=False, odst=18):
    yy = Y(z) + (-odst if nad else odst)
    out.append(f'<line x1="{X(x0):.1f}" y1="{yy:.1f}" x2="{X(x1):.1f}" y2="{yy:.1f}" stroke="{kolor}"/>')
    for x in (x0, x1):
        out.append(f'<line x1="{X(x):.1f}" y1="{yy-4:.1f}" x2="{X(x):.1f}" y2="{yy+4:.1f}" stroke="{kolor}"/>')
    out.append(f'<text x="{(X(x0)+X(x1))/2:.1f}" y="{yy + (-4 if nad else 14):.1f}" font-size="11" text-anchor="middle" '
               f'fill="{kolor}" font-family="DejaVu Sans, sans-serif">{etykieta}</text>')
def poziom(z, etykieta, dx=0):
    x = X(V["w"]) + dx
    out.append(f'<line x1="{x+8:.1f}" y1="{Y(z):.1f}" x2="{x+22:.1f}" y2="{Y(z):.1f}" stroke="{WYM}"/>')
    out.append(f'<text x="{x+26:.1f}" y="{Y(z)+4:.1f}" font-size="10" fill="{WYM}" font-family="DejaVu Sans, sans-serif">{etykieta}</text>')
def tytul_widoku(t):
    out.append(f'<text x="{X(0)}" y="{Y(H_VIEW)-4:.1f}" font-size="14" font-weight="bold" font-family="DejaVu Sans, sans-serif">{t}</text>')

# ---------- przekrój boczny (y = odległość od ściany tylnej; ściana po lewej) ----------
SP = 2.0
P = {"ox": 0}
def PX(y): return P["ox"] + y * S * SP
def PR(y0, z0, y1, z1, fill, stroke="#333", dash=None, op=1):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<rect x="{PX(y0):.1f}" y="{Y(z1):.1f}" width="{(y1-y0)*S*SP:.1f}" height="{(z1-z0)*S:.1f}" '
               f'fill="{fill}" fill-opacity="{op}" stroke="{stroke}"{d}/>')
def PT(y, z, t, size=9, color="#222", anchor="start"):
    out.append(f'<text x="{PX(y):.1f}" y="{Y(z):.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}" '
               f'font-family="DejaVu Sans, sans-serif">{t}</text>')
def PWYM(y0, y1, z, etykieta, kolor=WYM):
    yy = Y(z) + 16
    out.append(f'<line x1="{PX(y0):.1f}" y1="{yy:.1f}" x2="{PX(y1):.1f}" y2="{yy:.1f}" stroke="{kolor}"/>')
    for y in (y0, y1):
        out.append(f'<line x1="{PX(y):.1f}" y1="{yy-4:.1f}" x2="{PX(y):.1f}" y2="{yy+4:.1f}" stroke="{kolor}"/>')
    out.append(f'<text x="{(PX(y0)+PX(y1))/2:.1f}" y="{yy+13:.1f}" font-size="10" text-anchor="middle" fill="{kolor}" '
               f'font-family="DejaVu Sans, sans-serif">{etykieta}</text>')

# =====================================================================
# ŚCIANA A – z kominem
# =====================================================================
TOP_A = 90
widok(M, TOP_A, A_W)
tytul_widoku("Ściana A (z kominem) – widok z przodu")
def sufit_A(x): return H_SUF if x <= A_W - SKOS else H_SUF - (x - (A_W - SKOS)) * (H_SUF - H_KOL) / SKOS
# otoczenie
poly([(0, 0), (A_W, 0), (A_W, H_KOL), (A_W - SKOS, H_SUF), (0, H_SUF)], "#f4f4f4", "#999", "6,4")
rect(-4, 0, 0, H_SUF, "#bbb", "#999"); rect(A_W, 0, A_W + 4, H_KOL, "#bbb", "#999")
poly([(A_W - SKOS, H_SUF), (A_W, H_KOL), (A_W + 4, H_KOL), (A_W + 4, H_KOL + 6), (A_W - SKOS, H_SUF + 6)], "#bbb", "#999")
text(A_W - SKOS / 2 + 18, (H_SUF + H_KOL) / 2 + 14, "skos", 9, "#666")
otoczenie(A_WNEKA_L, 0, A_WNEKA_L + A_KOMIN, H_SUF, None)
text(A_WNEKA_L + A_KOMIN / 2, 150, "komin", 10, "#666"); text(A_WNEKA_L + A_KOMIN / 2, 140, "(lico 49 od ściany)", 8, "#666")

# wnęka lewa: 6 półek na dwóch wspornikach przy kominie, lewy koniec na ścianie
ZW = max(A_POLKI_L) + A_ZAP
plyta(A_WNEKA_L - T, 0, A_WNEKA_L, ZW)                     # 2 wsporniki (przód i tył) – w widoku jeden za drugim
for z in A_POLKI_L: plyta(0, z, A_WNEKA_L - T, z + T)
zs = [0] + [z + T for z in A_POLKI_L]
for z0, z1 in zip(zs, A_POLKI_L): swiatlo(0, z0, A_WNEKA_L - T, z1, "półka")
swiatlo(0, A_POLKI_L[-1] + T, A_WNEKA_L - T, sufit_A(0) - 1, "nad")

# wnęka prawa: drążek pod półką środkową, przegroda, półka górna
x0 = A_WNEKA_L + A_KOMIN; x1 = A_W; xp = x0 + A_WNEKA_P / 2
zp = A_PP_Z - T
plyta(x0, 0, x0 + T, zp)                                   # 2 nogi (przód i tył) przy kominie; listwa wieszakowa
                                                           # między nimi jest w widoku zasłonięta (patrz przekrój)
plyta(xp, 0, xp + T, zp); plyta(x1 - T, 0, x1, zp)         # przegroda i bok przy ścianie
plyta(x0, zp, x1, A_PP_Z)                                  # półka środkowa
rect(x0 + T, A_DRAZEK_Z - 2, xp, A_DRAZEK_Z + 2, METAL, "#555")       # dwa drążki ⌀ 4: komin–przegroda
rect(xp + T, A_DRAZEK_Z - 2, x1 - T, A_DRAZEK_Z + 2, METAL, "#555")   # i przegroda–ściana
plyta(x0, A_PP_Z, x0 + T, A_PP_Z + A_PG_H); plyta(xp, A_PP_Z, xp + T, A_PP_Z + A_PG_H)
plyta(x0, A_PP_Z + A_PG_H, x0 + A_PG_SZ, A_PP_Z + A_PG_H + T)
swiatlo(x0 + T, 0, xp, A_DRAZEK_Z - 2, "pod drążkiem"); text((x0 + xp) / 2, 120, f"wys. do półki {cm(zp)}", 8, "#666")
swiatlo(xp + T, 0, x1 - T, A_DRAZEK_Z - 2, "pod drążkiem")
swiatlo(x0 + T, A_PP_Z, xp, A_PP_Z + A_PG_H, "")
swiatlo(xp + T, A_PP_Z, x0 + A_PG_SZ, A_PP_Z + A_PG_H, "")
text(x0 + A_PG_SZ + 18, A_PP_Z + 8, "otwarte", 8, "#666"); text(x0 + A_PG_SZ + 18, A_PP_Z + 1, "pod skos", 8, "#666")
text((x0 + A_PG_SZ / 2), A_PP_Z + A_PG_H + T + 4, f"zapas do skosu {cm(sufit_A(x0 + A_PG_SZ) - (A_PP_Z + A_PG_H + T))}", 8, "#c00")

# wymiary
wymiar_poziomy(0, A_WNEKA_L, 0, f"wnęka {cm(A_WNEKA_L)}")
wymiar_poziomy(A_WNEKA_L, A_WNEKA_L + A_KOMIN, 0, f"komin {cm(A_KOMIN)}")
wymiar_poziomy(x0, x1, 0, f"wnęka {cm(A_WNEKA_P)}")
wymiar_poziomy(0, A_W, 0, f"ściana {cm(A_W)}", WYM, odst=40)
wymiar_poziomy(x0, x0 + A_PG_SZ, H_SUF, f"półka górna {cm(A_PG_SZ)}", WYM2, nad=True, odst=8)
for z, l in [(H_SUF, "sufit"), (ZW, "wsporniki"), (A_PP_Z + A_PG_H + T, "półka górna"), (A_PP_Z, "półka środk."),
             (A_DRAZEK_Z, "drążek"), (H_KOL, "")]:
    if l: poziom(z, f"{cm(z)} {l}")

# przekrój boczny wnęki prawej (przez nogi przy kominie)
P["ox"] = X(A_W) + 140
PR(-4, 0, 0, H_SUF, "#bbb", "#999")
PT(0, H_SUF + 6, "przekrój wnęki prawej (ściana po lewej)", 11)
PR(A_GL_WNEKI, 0, A_GL_WNEKI + 2, H_SUF, OTOCZ_FILL, OTOCZ_STROKE, KRESKA)
PT(A_GL_WNEKI + 3, 270, "lico komina", 8, "#666")
PR(0, 0, A_GL_WNEKI, zp, "#f3e6cc", "#999", None, 0.5)     # obrys przegrody/boku (pełna głęb.)
PR(0, 0, A_NOGA_D, zp, DREWNO); PR(A_GL_WNEKI - A_NOGA_D, 0, A_GL_WNEKI, zp, DREWNO)   # nogi
PR(A_NOGA_D, A_DRAZEK_Z - 5, A_GL_WNEKI - A_NOGA_D, A_DRAZEK_Z + 5, DREWNO)            # listwa wieszakowa
PR(0, zp, A_GL_WNEKI, A_PP_Z, DREWNO)
PR(0, A_PP_Z, A_NOGA_D, A_PP_Z + A_PG_H, DREWNO); PR(A_GL_WNEKI - A_NOGA_D, A_PP_Z, A_GL_WNEKI, A_PP_Z + A_PG_H, DREWNO)
PR(0, A_PP_Z + A_PG_H, A_GL_WNEKI, A_PP_Z + A_PG_H + T, DREWNO)
cx = A_GL_WNEKI / 2
out.append(f'<circle cx="{PX(cx):.1f}" cy="{Y(A_DRAZEK_Z):.1f}" r="{2*S:.1f}" fill="{METAL}" stroke="#555"/>')
PT(A_GL_WNEKI + 3, A_DRAZEK_Z - 3, "drążki ⌀ 4 w osi", 8); PT(A_GL_WNEKI + 3, A_DRAZEK_Z - 12, f"({cm(cx)} od ściany)", 8)
PT(A_GL_WNEKI + 3, 60, "nogi 1,8 × 10", 8); PT(A_GL_WNEKI + 3, 51, "z przodu i z tyłu", 8)
PT(A_GL_WNEKI + 3, 41, "(wnęka lewa: tak samo", 8); PT(A_GL_WNEKI + 3, 32, "wsporniki 10, półki 49)", 8)
PT(A_GL_WNEKI + 3, 22, "bez tyłu HDF", 8)
PWYM(0, A_NOGA_D, 0, "10"); PWYM(0, A_GL_WNEKI, -14, f"głęb. {cm(A_GL_WNEKI)}")

# =====================================================================
# ŚCIANA B – biurko i regał
# =====================================================================
TOP_B = TOP_A + H_VIEW * S + 110
widok(M, TOP_B, B_W)
tytul_widoku("Ściana B (biurko + regał) – widok z przodu")
def sufit_B(x): return H_SUF if x >= SKOS else H_KOL + x * (H_SUF - H_KOL) / SKOS
poly([(0, 0), (B_W, 0), (B_W, H_SUF), (SKOS, H_SUF), (0, H_KOL)], "#f4f4f4", "#999", "6,4")
rect(-4, 0, 0, H_KOL, "#bbb", "#999"); rect(B_W, 0, B_W + 4, H_SUF, "#bbb", "#999")
poly([(0, H_KOL), (SKOS, H_SUF), (SKOS, H_SUF + 6), (-4, H_KOL + 6), (-4, H_KOL)], "#bbb", "#999")
text(SKOS / 2 - 18, (H_SUF + H_KOL) / 2 + 14, "skos", 9, "#666")

# biurko
plyta(0, BI_Z, BI_SZ, BI_Z + T)
plyta(0, BI_Z - BI_RAMA, T, BI_Z); plyta(BI_SZ - T, BI_Z - BI_RAMA, BI_SZ, BI_Z)
plyta(T, BI_Z - BI_RAMA, BI_SZ - T, BI_Z)                  # rama tylna (w widoku za blatem)
text(BI_SZ / 2, BI_Z + T + 4, f"blat {cm(BI_SZ)} × {cm(BI_D)}, wierzch {cm(BI_Z + T)}", 9)
text(BI_SZ / 2, (BI_Z - BI_RAMA) / 2, f"pod ramą {cm(BI_Z - BI_RAMA)}", 9, "#666")
text(BI_SZ / 2, (BI_Z - BI_RAMA) / 2 - 10, "blat na ramie 10, przykręcony do ścian i regału", 8, "#666")

# szafki nad biurkiem (otwarte)
xl = SW_LEWA; zt = SW_Z + 2 * SW_PRZ + T
plyta(xl, SW_Z, xl + T, zt); plyta(BI_SZ - T, SW_Z, BI_SZ, zt)                       # prawa: boki
for i in range(3): plyta(xl + T, SW_Z + i * SW_PRZ, BI_SZ - T, SW_Z + i * SW_PRZ + T)  # prawa: 3 półki
for i in range(2): swiatlo(xl + T, SW_Z + i * SW_PRZ + T, BI_SZ - T, SW_Z + (i + 1) * SW_PRZ, "")
plyta(xl - T, SW_Z, xl, SW_Z + SW_PRZ + T)                                          # lewa: bok
plyta(0, SW_Z, xl - T, SW_Z + T); plyta(SW_LEWA_GORA_X0, SW_Z + SW_PRZ, xl - T, SW_Z + SW_PRZ + T)
swiatlo(0, SW_Z + T, xl - T, SW_Z + SW_PRZ, "")
text((xl + BI_SZ) / 2, zt + 4, f"zapas do skosu przy x={cm(xl)}: {cm(sufit_B(xl) - zt)}", 8, "#c00")
text(xl / 2 + 5, SW_Z + SW_PRZ + T + 5, f"zapas {cm(sufit_B(SW_LEWA_GORA_X0) - (SW_Z + SW_PRZ + T))}", 8, "#c00")

# regał: część dolna (boki do podłogi, 4 piętra × 2) + część górna (boki 100, 2 piętra × 2, góra otwarta)
rx0 = R_X0; rx1 = R_X0 + R_SZ; rxp = rx0 + (R_SZ - T) / 2  # przegroda w osi regału
zdol = R_NOZ + R_N_DOL * (R_PIETRO + T) + T                # wierzch najwyższej półki dolnej = góra boków dolnych
plyta(rx0, 0, rx0 + T, zdol); plyta(rx1 - T, 0, rx1, zdol)
plyta(rxp, 0, rxp + T, R_NOZ)                              # noga środkowa
for i in range(R_N_DOL + 1):
    z = R_NOZ + i * (R_PIETRO + T)
    plyta(rx0 + T, z, rx1 - T, z + T)
    if i < R_N_DOL:
        plyta(rxp, z + T, rxp + T, z + T + R_PIETRO)
        swiatlo(rx0 + T, z + T, rxp, z + T + R_PIETRO); swiatlo(rxp + T, z + T, rx1 - T, z + T + R_PIETRO)
zg = zdol + R_GORA_H
plyta(rx0, zdol, rx0 + T, zg); plyta(rx1 - T, zdol, rx1, zg)
z = zdol
for i in range(R_N_GORA):
    plyta(rxp, z, rxp + T, z + R_PIETRO)
    swiatlo(rx0 + T, z, rxp, z + R_PIETRO); swiatlo(rxp + T, z, rx1 - T, z + R_PIETRO)
    z += R_PIETRO; plyta(rx0 + T, z, rx1 - T, z + T); z += T
text((rx0 + rx1) / 2, (z + zg) / 2 - 3, f"otwarte, {cm(zg - z)} do góry boków", 8, "#666")
text((rx0 + rx1) / 2, R_NOZ / 2 - 3, f"cokół otwarty {cm(R_NOZ)}", 8, "#666")

# wymiary
wymiar_poziomy(0, BI_SZ, 0, f"biurko {cm(BI_SZ)}")
wymiar_poziomy(rx0, rx1, 0, f"regał {cm(R_SZ)}")
wymiar_poziomy(0, B_W, 0, f"ściana {cm(B_W)}", WYM, odst=40)
wymiar_poziomy(0, xl, H_SUF, f"szafka {cm(xl)}", WYM2, nad=True, odst=8)
wymiar_poziomy(xl, BI_SZ, H_SUF, f"szafka {cm(BI_SZ - xl)}", WYM2, nad=True, odst=8)
for z, l in [(H_SUF, "sufit"), (zg, "góra regału"), (zdol, "podział regału"), (zt, "góra szafki"),
             (SW_Z + SW_PRZ + T, ""), (SW_Z, "spód szafek"), (BI_Z + T, "blat"), (R_NOZ, "")]:
    poziom(z, f"{cm(z)} {l}".strip())

# przekrój boczny przy biurku (regał za nim, niebieski obrys)
P["ox"] = X(B_W) + 140
PR(-4, 0, 0, H_SUF, "#bbb", "#999")
PT(0, H_SUF + 6, "przekrój przy biurku (ściana po lewej)", 11)
PR(0, 0, R_D, zg, "none", WYM2, "4,3"); PT(R_D + 2, zg - 8, f"regał {cm(R_D)} (obrys)", 8, WYM2)
PR(0, BI_Z, BI_D, BI_Z + T, DREWNO)
PR(0, BI_Z - BI_RAMA, T, BI_Z, DREWNO)                     # rama tylna
PR(T, BI_Z - BI_RAMA, BI_D, BI_Z, "#f3e6cc", "#999", None, 0.6)   # rama boczna (lewa, pełna głęb.)
PT(BI_D + 2, BI_Z - 4, f"blat {cm(BI_D)}", 8); PT(BI_D + 2, BI_Z - 13, "rama 10 na bokach", 8)
PR(0, SW_Z, SW_D, zt, "#f3e6cc", "#999", None, 0.6)
for i in range(3): PR(0, SW_Z + i * SW_PRZ, SW_D, SW_Z + i * SW_PRZ + T, DREWNO)
PT(SW_D + 2, zt - 8, f"szafki {cm(SW_D)}, otwarte,", 8); PT(SW_D + 2, zt - 17, "bez tyłu HDF", 8)
PWYM(0, SW_D, 0, cm(SW_D), WYM2); PWYM(0, R_D, -14, cm(R_D), WYM2); PWYM(0, BI_D, -28, f"biurko {cm(BI_D)}")

# ---------- SVG / HTML ----------
w = int(P["ox"] + 75 * S * SP + 60); h = int(TOP_B + H_VIEW * S + 140)
legenda = ('<text x="60" y="28" font-size="17" font-weight="bold" font-family="DejaVu Sans, sans-serif">'
           'Duża garderoba – szkic poglądowy z modelu (wymiary w cm)</text>'
           '<text x="60" y="48" font-size="10" fill="#666" font-family="DejaVu Sans, sans-serif">'
           'szare/przerywane = otoczenie (nie produkt) · beżowe = płyta 18 mm biała · szare pełne = drążki · '
           'wszystko otwarte (bez frontów i bez HDF) · w przedziałach: wysokość i szerokość w świetle</text>')
svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">'
       '<rect width="100%" height="100%" fill="#fff"/>' + legenda + "".join(out) + '</svg>')
html = f'''<!doctype html><html lang="pl"><meta charset="utf-8"><title>{TYTUL} – szkic</title>
<body style="font-family:sans-serif;background:#fff;margin:20px">
<h2>{TYTUL}: szkic poglądowy</h2>
<p>Odtworzony z modelu <code>duza_garderoba.scad</code>. Dwie ściany widziane od strony pokoju i przekroje boczne, wymiary w cm.
Szare i przerywane linie to otoczenie, nie produkt. Beżowy to płyta 18 mm.</p>{svg}</body></html>'''
open(sys.argv[1], "w", encoding="utf-8").write(html)
