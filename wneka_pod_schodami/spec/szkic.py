#!/usr/bin/env python3
# Szkic poglądowy zabudowy wnęki pod schodami (skill szkic-mebla), parametry z wneka_pod_schodami.md.
# Użycie: python3 spec/szkic.py <wyjście.html>     (HTML z osadzonym SVG; wymiary w cm)
#
# Widok z przodu od strony pokoju: x rośnie w prawo TAK, JAK WIDZI OBSERWATOR (x=0 to lewa ściana, przy szafie).
# W pliku .scad oś X biegnie odwrotnie (X=0 przy prawej ścianie), więc x_szkic = W - X_scad.
# Tylko biblioteka standardowa. Teksty: tylko encje XML albo Unicode, bez &nbsp;.
import sys

# ---------- PARAMETRY (z specyfikacji) ----------
TYTUL = "Wnęka pod schodami"
W = 286.3; D = 104.7             # szerokość i głębokość wnęki (pomiar 2026-12-28)
H_SZAFA = 140.3                  # sufit płaski nad szafą (niska część, lewe 107,4 cm)
H_SUFIT_PRAWA = 256              # skos sufitu przy prawej ścianie
T = 1.8; TB = 0.3                # płyta 18 mm, HDF 3 mm
ZAK = 0.75 * T                   # zakładka HDF na wieńce
SZ = 0.4                         # szczelina frontów 4 mm (standard)
H_COKOL = 8; WSUNIECIE_COKOLU = 3
H_SKRZ = 45                      # skrzynie z cokołem = wysokość siedziska
H_REGAL = 225                    # regał ze skrzynią 2
N_POLEK = 4                      # przedziały regału nad płytą stałą
SZ_SZAFA = 107.4; SZ_WIEKO2 = 67; SZ_REGAL = 45
SZ_SKRZ1 = W - SZ_SZAFA - SZ_WIEKO2 - SZ_REGAL   # skrzynia 1 bierze resztę szerokości (66,9)
GL_LISTWY_ZAW = 10               # stała listwa pod zawiasy wieka
WYSIEG_OPOR = 2; SZ_OPOR = 10    # listwa oporowa pod płytą stałą: 2 cm występu, 10 cm szerokości
H_PODUSZKI = 8

# granice modułów od lewej (obserwator)
X_SZAFA0, X_SZAFA1 = 0, SZ_SZAFA
X_SK1_0, X_SK1_1 = X_SZAFA1, X_SZAFA1 + SZ_SKRZ1
X_SK2_0, X_SK2_1 = X_SK1_1, W                 # skrzynia 2 = wieko 67 + płyta stała pod regałem 45
X_REG0, X_REG1 = W - SZ_REGAL, W

def sufit_z(x):
    """Wysokość sufitu nad podłogą w punkcie x (od lewej): płasko nad szafą, dalej skos do prawej ściany."""
    if x <= X_SZAFA1: return H_SZAFA
    return H_SZAFA + (H_SUFIT_PRAWA - H_SZAFA) * (x - X_SZAFA1) / (W - X_SZAFA1)
COS_SKOSU = ((W - X_SZAFA1) ** 2 / ((W - X_SZAFA1) ** 2 + (H_SUFIT_PRAWA - H_SZAFA) ** 2)) ** 0.5

def odsuniecie(sasiad): return SZ / 2 if sasiad == "front" else 0 if sasiad == "wolna" else SZ
def front_zakres(a, b, sa, sb):
    """Jak front_zakres() w libs/plyta.scad, zwraca (początek, koniec)."""
    return a + odsuniecie(sa), b - odsuniecie(sb)

D_KORP = D - TB - T; Y_FRONT = D - T

S = 2.4                 # skala widoku z przodu: px na cm
M = 60; TOP = 85        # margines i miejsce na tytuł
H_RYS = 270
DREWNO = "#e8d2a8"; FRONT = "#c9a86a"; FRONT_KR = "#5a4220"; HDF = "#6a4"; COKOL = "#a08a6a"
PODUSZKA = "#e8a8a0"
OTOCZ_FILL = "#ddd"; OTOCZ_STROKE = "#888"; KRESKA = "4,3"
WYM = "#c00"; WYM2 = "#06c"

out = []
def cm(v): return f"{round(v, 1):g}".replace(".", ",")

class Widok:
    """Układ współrzędnych jednego rysunku: (u, z) w cm -> px."""
    def __init__(self, ox, oy, su, sz, u0=0, ztop=H_RYS):
        self.ox, self.oy, self.su, self.sz, self.u0, self.ztop = ox, oy, su, sz, u0, ztop
    def X(self, u): return self.ox + (u - self.u0) * self.su
    def Y(self, z): return self.oy + (self.ztop - z) * self.sz
    def rect(self, u0, z0, u1, z1, fill, stroke="#333", sw=1, dash=None, op=1):
        d = f' stroke-dasharray="{dash}"' if dash else ''
        out.append(f'<rect x="{self.X(u0):.1f}" y="{self.Y(z1):.1f}" width="{(u1-u0)*self.su:.1f}" '
                   f'height="{(z1-z0)*self.sz:.1f}" fill="{fill}" fill-opacity="{op}" stroke="{stroke}" stroke-width="{sw}"{d}/>')
    def poly(self, pts, fill, stroke="#333", sw=1, dash=None, op=1):
        d = f' stroke-dasharray="{dash}"' if dash else ''
        p = " ".join(f"{self.X(u):.1f},{self.Y(z):.1f}" for u, z in pts)
        out.append(f'<polygon points="{p}" fill="{fill}" fill-opacity="{op}" stroke="{stroke}" stroke-width="{sw}"{d}/>')
    def line(self, u0, z0, u1, z1, color, sw=1, dash=None):
        d = f' stroke-dasharray="{dash}"' if dash else ''
        out.append(f'<line x1="{self.X(u0):.1f}" y1="{self.Y(z0):.1f}" x2="{self.X(u1):.1f}" y2="{self.Y(z1):.1f}" '
                   f'stroke="{color}" stroke-width="{sw}"{d}/>')
    def text(self, u, z, t, size=11, color="#222", anchor="middle", bold=False):
        b = ' font-weight="bold"' if bold else ''
        out.append(f'<text x="{self.X(u):.1f}" y="{self.Y(z):.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}"{b} '
                   f'font-family="DejaVu Sans, sans-serif">{t}</text>')
    def plyta(self, u0, z0, u1, z1): self.rect(u0, z0, u1, z1, DREWNO)
    def front(self, u0, z0, u1, z1, uchwyt=None):
        """Front półprzezroczysty; uchwyt "L"/"P" = po której stronie frontu (bez uchwytu: front stały)."""
        self.rect(u0, z0, u1, z1, FRONT, FRONT_KR, 1.2, op=0.55)
        if uchwyt:
            hu = u0 + 4 if uchwyt == "L" else u1 - 4
            zc = (z0 + z1) / 2
            self.line(hu, zc - 6, hu, zc + 6, "#222", 3)
    def wymiar_poziomy(self, u0, u1, z, etykieta, kolor=WYM, dy=18):
        yy = self.Y(z) + dy
        out.append(f'<line x1="{self.X(u0):.1f}" y1="{yy:.1f}" x2="{self.X(u1):.1f}" y2="{yy:.1f}" stroke="{kolor}"/>')
        for u in (u0, u1):
            out.append(f'<line x1="{self.X(u):.1f}" y1="{yy-4:.1f}" x2="{self.X(u):.1f}" y2="{yy+4:.1f}" stroke="{kolor}"/>')
        ty = yy - 4 if dy < 0 else yy + 14
        out.append(f'<text x="{(self.X(u0)+self.X(u1))/2:.1f}" y="{ty:.1f}" font-size="11" text-anchor="middle" '
                   f'fill="{kolor}" font-family="DejaVu Sans, sans-serif">{etykieta}</text>')
    def poziom(self, u_prawa, z, etykieta, dz=0):
        x0 = self.X(u_prawa)
        out.append(f'<line x1="{x0+8:.1f}" y1="{self.Y(z):.1f}" x2="{x0+22:.1f}" y2="{self.Y(z):.1f}" stroke="{WYM}"/>')
        out.append(f'<text x="{x0+26:.1f}" y="{self.Y(z)+4-dz:.1f}" font-size="10" fill="{WYM}" '
                   f'font-family="DejaVu Sans, sans-serif">{etykieta}</text>')

def przedzialy(z_dol, z_gora, n):
    """n równych przedziałów w świetle między wieńcem dolnym (spód na z_dol) a górnym (wierzch na z_gora)."""
    swiatlo = (z_gora - z_dol - 2 * T - (n - 1) * T) / n
    wynik, z = [], z_dol + T
    for _ in range(n):
        wynik.append((z, z + swiatlo)); z += swiatlo + T
    return wynik

# wspólne zakresy frontów
DRZWI = front_zakres(X_SZAFA0, X_SZAFA1, "sciana", "front")
DRZWI_Z = front_zakres(H_COKOL, H_SZAFA, "wolna", "sufit")
F_SK1 = front_zakres(X_SK1_0, X_SK1_1, "front", "front")
F_SK2 = front_zakres(X_SK2_0, X_SK2_1, "front", "sciana")
F_REG = front_zakres(X_REG0, X_REG1, "wolna", "sciana")
F_REG_Z = front_zakres(H_SKRZ, H_REGAL, "front skrzyni", "front")
F_NAD_Z0 = front_zakres(H_REGAL, H_SUFIT_PRAWA, "front", "sufit")[0]
def f_nad_gora(x): return sufit_z(x) - SZ / COS_SKOSU
WIEKO1 = front_zakres(X_SK1_0, X_SK1_1, "korpus", "front")      # od boku szafy do wieka 2
WIEKO2 = front_zakres(X_SK2_0, X_REG0, "front", "korpus")        # do płyty stałej pod regałem
POL_REG = przedzialy(H_SKRZ - T, H_REGAL, N_POLEK)

# ================= WIDOK Z PRZODU =================
V = Widok(M, TOP, S, S)
# otoczenie: ściany boczne, sufit (skos), podłoga
V.rect(-4, 0, 0, H_RYS, "#bbb", "#999"); V.rect(W, 0, W + 4, H_RYS, "#bbb", "#999")
V.poly([(0, H_SZAFA), (X_SZAFA1, H_SZAFA), (W, H_SUFIT_PRAWA), (W, H_RYS), (0, H_RYS)], OTOCZ_FILL, OTOCZ_STROKE, 1, KRESKA)
V.text(120, 230, "sufit skośny (schody), nie produkt", 10, "#666")
V.line(-4, 0, W + 4, 0, "#888", 1, KRESKA)
V.text(4, H_SZAFA + 25, "ściana lewa", 9, "#666", "start"); V.text(W - 4, 200, "ściana prawa (drzwi)", 9, "#666", "end")

# korpusy (widoczne przez półprzezroczyste fronty)
V.rect(0, 0, W, H_COKOL, COKOL, "#333")                         # cokół (wsunięty 3 cm)
V.text(W / 2, 2.5, f"cokół {cm(H_COKOL)}, wsunięty {cm(WSUNIECIE_COKOLU)}, kratki w froncie", 8, "#fff")
for x0, x1, z1 in [(X_SZAFA0, X_SZAFA1, H_SZAFA), (X_SK1_0, X_SK1_1, H_SKRZ), (X_SK2_0, X_SK2_1, H_SKRZ)]:
    V.plyta(x0, H_COKOL, x1, H_COKOL + T)
    V.plyta(x0, H_COKOL + T, x0 + T, z1 - T); V.plyta(x1 - T, H_COKOL + T, x1, z1 - T)
V.plyta(X_SZAFA0, H_SZAFA - T, X_SZAFA1, H_SZAFA)              # wieniec górny szafy
V.plyta(X_REG0, H_SKRZ - T, X_REG1 - TB, H_SKRZ)               # płyta stała pod regałem
V.rect(X_REG0 - WYSIEG_OPOR, H_SKRZ - 2 * T, X_REG0 - WYSIEG_OPOR + SZ_OPOR, H_SKRZ - T, DREWNO, "#333", 1, "3,2")
V.plyta(X_REG0, H_SKRZ, X_REG1 - TB, H_REGAL)                  # bok regału od pokoju (za frontem)
V.rect(X_REG1 - TB, H_SKRZ - T - ZAK, X_REG1, H_REGAL - T + ZAK, HDF, "#363")
for z0, z1 in POL_REG[:-1]: V.line(X_REG0, z1 + T / 2, X_REG1 - TB, z1 + T / 2, "#7a6a50", 1, "5,3")
for z0, z1 in POL_REG: V.text((X_REG0 + X_REG1) / 2, (z0 + z1) / 2 + 4, f"{cm(z1 - z0)}", 9, "#333")
V.text((X_REG0 + X_REG1) / 2, H_SKRZ + 8, "półki (przerywane)", 7, "#333")

# poduszka siedziska (dekoracja, nie formatka)
V.rect(WIEKO1[0], H_SKRZ, WIEKO2[1], H_SKRZ + H_PODUSZKI, PODUSZKA, "#a66", 1, op=0.9)
V.text((WIEKO1[0] + WIEKO2[1]) / 2, H_SKRZ + 2.5, "siedzisko (poduszka)", 9, "#622")

# fronty
szer_drzwi = (DRZWI[1] - DRZWI[0] - SZ) / 2
V.front(DRZWI[0], DRZWI_Z[0], DRZWI[0] + szer_drzwi, DRZWI_Z[1], "P")
V.front(DRZWI[1] - szer_drzwi, DRZWI_Z[0], DRZWI[1], DRZWI_Z[1], "L")
V.front(F_SK1[0], H_COKOL, F_SK1[1], H_SKRZ); V.front(F_SK2[0], H_COKOL, F_SK2[1], H_SKRZ)
V.front(F_REG[0], F_REG_Z[0], F_REG[1], F_REG_Z[1])
V.poly([(F_REG[0], F_NAD_Z0), (F_REG[1], F_NAD_Z0), (F_REG[1], f_nad_gora(F_REG[1])), (F_REG[0], f_nad_gora(F_REG[0]))],
       "#d8c8a8", FRONT_KR, 1.2, op=0.9)
V.text(X_SZAFA1 / 2, 95, "szafa za drzwiami", 12, bold=True)
V.text(X_SZAFA1 / 2, 82, "odkurzacze, mop, wiadro, chemia", 9)
V.text((X_SK1_0 + X_SK1_1) / 2, 30, "skrzynia 1", 11, bold=True); V.text((X_SK1_0 + X_SK1_1) / 2, 22, "wieko od góry", 9)
V.text((X_SK2_0 + X_REG0) / 2, 30, "skrzynia 2", 11, bold=True)
V.text((X_SK2_0 + X_REG0) / 2, 22, "wnętrze ciągnie się pod regał", 9)
V.text((X_REG0 + X_REG1) / 2, 150, "regał", 11, bold=True); V.text((X_REG0 + X_REG1) / 2, 142, "dostęp z boku", 8)
V.text((X_REG0 + X_REG1) / 2, 134, "(od skrzyń)", 8)
V.text(X_REG0 - 2, F_NAD_Z0 + 6, "front nad regałem: gładki MDF →", 9, "#5a4220", "end")
V.text(X_REG0 - 2, F_NAD_Z0 - 4, f"trapez {cm(f_nad_gora(F_REG[1]) - F_NAD_Z0)}–{cm(f_nad_gora(F_REG[0]) - F_NAD_Z0)}, na kątowniki", 9, "#5a4220", "end")

# wymiary
V.wymiar_poziomy(X_SZAFA0, X_SZAFA1, 0, f"szafa {cm(SZ_SZAFA)}")
V.wymiar_poziomy(X_SK1_0, X_SK1_1, 0, f"skrz. 1 {cm(SZ_SKRZ1)}")
V.wymiar_poziomy(X_SK2_0, X_SK2_1, 0, f"skrzynia 2 {cm(X_SK2_1 - X_SK2_0)} (wieko {cm(SZ_WIEKO2)} + pod regałem {cm(SZ_REGAL)})")
V.wymiar_poziomy(0, W, 0, f"{cm(W)} cała wnęka", WYM, 38)
V.wymiar_poziomy(X_REG0, X_REG1, H_RYS, f"regał {cm(SZ_REGAL)}", WYM2, -10)
for z, l, dz in [(sufit_z(W), "sufit przy ścianie", 0), (H_REGAL, "góra regału", -4), (H_SZAFA, "szafa / sufit", 0),
                 (H_SKRZ, "siedzisko, skrzynie", 0), (H_COKOL, "cokół", 0)]:
    V.poziom(W + 4, z, f"{cm(z)} {l}", dz)

# ================= PRZEKRÓJ BOCZNY skrzyni 2 (y = odległość od ściany tylnej) =================
SP = 1.6
OXP = M + (W + 4) * S + 170
P = Widok(OXP, TOP, S * SP, S, u0=-4)
P.text(0, H_RYS - 4, "przekrój boczny skrzyni 2 (przez wieko)", 11, anchor="start", bold=True)
P.text(0, H_RYS - 14, "ściana tylna po lewej, pokój po prawej", 9, "#666", "start")
P.rect(-4, 0, 0, 150, "#bbb", "#999"); P.line(-4, 0, D + 10, 0, "#888", 1, KRESKA)
# regał za przekrojem (obrys)
P.rect(0, H_SKRZ, Y_FRONT, H_REGAL, "none", "#3a6", 1, "5,3"); P.text(Y_FRONT / 2, 120, "regał za przekrojem", 9, "#3a6")
P.rect(Y_FRONT, F_REG_Z[0], D, F_REG_Z[1], "none", FRONT_KR, 1, "5,3")
P.rect(Y_FRONT, F_NAD_Z0, D, f_nad_gora(F_REG[0]), "none", FRONT_KR, 1, "5,3")
P.text(D + 3, F_NAD_Z0 + 8, "front nad regałem", 9, FRONT_KR, "start")
P.text(D + 3, F_NAD_Z0 - 2, "(przy ścianie prawej)", 9, FRONT_KR, "start")
P.text(D + 3, 140, "front regału", 9, FRONT_KR, "start")
# skrzynia
P.rect(D - WSUNIECIE_COKOLU - T, 0, D - WSUNIECIE_COKOLU, H_COKOL, COKOL)
P.plyta(TB, H_COKOL, TB + D_KORP, H_COKOL + T)                                      # wieniec dolny
P.rect(TB, H_COKOL + T, TB + D_KORP, H_SKRZ - T, "#f3e6cc", "#999", 1, None, 0.6)    # obrys boku
P.rect(0, H_COKOL + T - ZAK, TB, H_SKRZ - T + ZAK, HDF, "#363")                     # HDF
P.plyta(Y_FRONT - T, H_COKOL + T, Y_FRONT, H_SKRZ - T)                               # ścianka przednia
P.plyta(TB, H_SKRZ - T, TB + GL_LISTWY_ZAW, H_SKRZ)                                  # listwa zawiasowa
P.rect(TB, H_SKRZ - 2 * T, Y_FRONT - T, H_SKRZ - T, DREWNO, "#333", 1, "3,2")       # listwa oporowa (za przekrojem)
wy0 = TB + GL_LISTWY_ZAW + SZ; wy1 = Y_FRONT - SZ
P.rect(wy0, H_SKRZ - T, wy1, H_SKRZ, FRONT, FRONT_KR, 1.2, None, 0.7)               # wieko
P.rect(Y_FRONT, H_COKOL, D, H_SKRZ, FRONT, FRONT_KR, 1.2, None, 0.55)               # front skrzyni
P.rect(wy0, H_SKRZ, wy1, H_SKRZ + H_PODUSZKI, PODUSZKA, "#a66", 1, None, 0.9)
P.text(D + 3, H_SKRZ - 4, "front skrzyni (do wierzchu wieka)", 9, "#222", "start")
P.text(D + 3, H_SKRZ - 14, "wieko cofnięte 4 mm za front", 9, "#222", "start")
P.text(D + 3, H_COKOL / 2, f"cokół wsunięty {cm(WSUNIECIE_COKOLU)}", 9, "#222", "start")
P.text(wy0 + 2, H_SKRZ + H_PODUSZKI + 3, f"wieko {cm(wy1 - wy0)} (za listwą zawiasową {cm(GL_LISTWY_ZAW)})", 9, "#222", "start")
P.text(45, 28, "wnętrze skrzyni 2", 10); P.text(45, 21, f"{cm(H_SKRZ - H_COKOL - 2 * T)} w świetle", 9)
P.text(45, H_SKRZ - 2 * T - 4.5, "listwa oporowa (przerywana, za przekrojem)", 8, "#555")
P.text(-2, -8, "0", 9, WYM); P.text(D, -8, cm(D), 9, WYM)

# ================= DETAL A: oparcie wieka 2 przy regale (przekrój poprzeczny, widok od pokoju) =================
SD = 13
U0, U1 = 214, W + 4
Z_BOT_D, Z_TOP_D = 30, 58
OYD = TOP + H_RYS * S + 110
A = Widok(M, OYD, SD, SD, u0=U0, ztop=Z_TOP_D)
A.text(U0, Z_TOP_D + 3, "detal A: oparcie prawego brzegu wieka skrzyni 2 (przekrój w połowie głębokości, widok od pokoju)", 12,
       anchor="start", bold=True)
A.rect(W, Z_BOT_D, W + 4, Z_TOP_D, "#bbb", "#999"); A.text(W + 2, Z_BOT_D + 1, "ściana", 9, "#555")
A.plyta(X_SK2_1 - T, Z_BOT_D, X_SK2_1, H_SKRZ - T)                                               # bok skrzyni 2 przy ścianie
A.plyta(X_REG0, H_SKRZ - T, X_REG1 - TB, H_SKRZ)                                                 # płyta stała
A.rect(X_REG1 - TB, H_SKRZ - T - ZAK, X_REG1, Z_TOP_D, HDF, "#363")                              # HDF regału
lo0, lo1 = X_REG0 - WYSIEG_OPOR, X_REG0 - WYSIEG_OPOR + SZ_OPOR
A.rect(lo1 - SZ_OPOR, H_SKRZ - 2 * T, lo1, H_SKRZ - T, "#d9b77a", "#333", 1.5)                  # listwa oporowa
w2 = WIEKO2
A.rect(U0, H_SKRZ - T, w2[1], H_SKRZ, FRONT, FRONT_KR, 1.2, None, 0.7)                         # wieko 2 (urwane z lewej)
A.rect(U0, H_SKRZ, w2[1], H_SKRZ + H_PODUSZKI, PODUSZKA, "#a66", 1, None, 0.9)
A.line(X_REG0, H_SKRZ, X_REG0, Z_TOP_D, "#3a6", 1, "5,3")
A.text((X_REG0 + W) / 2, 52, "regał stoi na płycie stałej", 11, "#3a6")
A.text((X_REG0 + W) / 2, H_SKRZ - T + 0.5, f"płyta stała pod regałem {cm(X_REG1 - TB - X_REG0)}", 10)
A.text((U0 + w2[1]) / 2, H_SKRZ - T + 0.5, f"wieko 2 ({cm(w2[1] - w2[0])}) →", 10)
A.text((U0 + w2[1]) / 2, H_SKRZ + 3.5, "siedzisko (poduszka)", 10, "#622")
A.text((X_REG0 + W) / 2, 34, "wspólne wnętrze skrzyni 2 (bez przegrody pod brzegiem wieka)", 11, "#555")
A.text(lo1 + 1, H_SKRZ - 2 * T + 0.4, f"listwa oporowa 18 mm × {cm(SZ_OPOR)}, przykręcona od spodu do płyty stałej,", 10, "#222", "start")
A.text(lo1 + 1, H_SKRZ - 2 * T - 1.3, f"na całej głębokości skrzyni ({cm(Y_FRONT - T - TB)}); wieko leży na jej występie", 10, "#222", "start")
# wymiary: występ i szczelina nad, oparcie i część pod płytą pod spodem
A.wymiar_poziomy(lo0, X_REG0, H_SKRZ + H_PODUSZKI, f"występ {cm(WYSIEG_OPOR)}", WYM, -8)
A.wymiar_poziomy(lo0, w2[1], H_SKRZ - 2 * T, f"oparcie wieka {cm(w2[1] - lo0)}", WYM2, 18)
A.wymiar_poziomy(w2[1], X_REG0, H_SKRZ - 2 * T, f"{cm(SZ * 10)} mm", WYM2, 46)
A.wymiar_poziomy(X_REG0, lo1, H_SKRZ - 2 * T, f"pod płytą {cm(SZ_OPOR - WYSIEG_OPOR)}", WYM2, 74)

out.insert(0, f'<text x="{M}" y="30" font-size="18" font-weight="bold" font-family="DejaVu Sans, sans-serif">'
              f'{TYTUL}: widok z przodu, przekrój boczny i detal (wymiary w cm)</text>')
out.insert(1, f'<text x="{M}" y="50" font-size="10" fill="#666" font-family="DejaVu Sans, sans-serif">szare/przerywane = otoczenie '
              '(nie produkt) · jasne drewno = płyta 18 mm · półprzezroczyste = fronty MDF lakierowane (z uchwytem: drzwi) · '
              'zielone = HDF · różowe = poduszka</text>')
w = int(max(OXP + (D + 4) * S * SP + 220, M + (U1 - U0) * SD + 40)); h = int(OYD + (Z_TOP_D - Z_BOT_D) * SD + 60)
svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">'
       '<rect width="100%" height="100%" fill="#fff"/>' + "".join(out) + '</svg>')
html = f'''<!doctype html><html lang="pl"><meta charset="utf-8"><title>{TYTUL}: szkic</title>
<body style="font-family:sans-serif;background:#fff;margin:20px">
<h2>{TYTUL}: szkic poglądowy</h2>
<p>Widok z przodu od strony pokoju (lewo i prawo jak widzi obserwator), przekrój boczny skrzyni 2 i detal oparcia wieka
przy regale, wymiary w cm. Szare i przerywane linie to otoczenie, nie produkt.</p>{svg}</body></html>'''
open(sys.argv[1], "w", encoding="utf-8").write(html)
