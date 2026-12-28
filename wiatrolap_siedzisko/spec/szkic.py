#!/usr/bin/env python3
# Szkic poglądowy – wiatrołap, siedzisko (faza analizy).
# Użycie: python3 spec/szkic.py <wyjście.html>     (HTML z osadzonym SVG; wymiary w cm)
#
# Widok: rozwinięcie dwóch ścian od strony pomieszczenia.
#  - ściana główna (z drzwiami do garażu, 350 × 275): x = 0 w lewym narożniku, rośnie w prawo tak, jak widzi obserwator,
#  - ściana lewa (z drzwiami wejściowymi): rozłożona na lewo od narożnika, czyli x = −(odległość od narożnika).
#    Tak widzi ją obserwator, który odwraca się w lewo: narożnik ma po prawej ręce.
# Pod spodem rzut z góry (y = odległość od ściany głównej w głąb wiatrołapu), z prawej przekrój siedziska dla dorosłych.
# Tylko biblioteka standardowa. Teksty: tylko encje XML albo Unicode, bez &nbsp;.
import sys

# ---------- PARAMETRY (ze specyfikacji wiatrolap_siedzisko.md) ----------
TYTUL = "Wiatrołap – siedzisko"
W = 350; H = 275                    # ściana główna
GAR_X0, GAR_W, GAR_H = 224, 87, 207  # drzwi do garażu (od lewego narożnika), otwierane do garażu
ZAB_W, ZAB_D, ZAB_H = 21.5, 16, 19   # zabudowa w lewym górnym narożniku (pomiar 2026-12-20)
WE_X0, WE_W, WE_H = 41, 140, 219     # drzwi wejściowe na ścianie lewej (od narożnika), otwierane na zewnątrz
L_POKAZ = WE_X0 + WE_W + 25          # ile ściany lewej pokazać
GLEB_W = 200                         # od ściany głównej do frontu szafy naprzeciw (ok., „prawie 2 m”)
# osprzęt na ścianie lewej: (od narożnika, szer., od podłogi, wys., opis)
GNIAZDKO = (15.5, 8, 24, 8, "gniazdko")
WLACZNIKI = (23, 8, 103, 3 * 8, "3 włączniki")
ROZDZ = (0, 18.5, 103, 20, "rozdzielnica")   # podtynkowa, drzwiczki na prawo (zawias od narożnika)
ALARM = (4, 12, 138, 11, "alarm")

T = 1.8                             # płyta 18 mm
SZCZ = 2                            # siedziska od ściany: płyta na ścianie 1,8 + luz 0,2
# słupek w narożniku: x 0..SL_W wzdłuż ściany głównej, y 0..SL_D wzdłuż ściany lewej
SL_W = 24                           # maskownica w środku 24 − 1,8 = 22,2 ≥ zabudowa 21,5 + luz
SL_D = 22                           # zakrywa rozdzielnicę 18,5 + drzwi; max 22,5 przez włączniki (23 od rogu)
SL_TOP = H - ZAB_H                  # korpus słupka pod zabudowę, 256 (przekątna ok. 257 – da się postawić)
# nad korpusem maskownica (front + prawy bok, 18 mm) zakrywa zabudowę aż do sufitu; jeden kawałek do 275 miałby przekątną 275,4 > 275
# bez drzwi: same otwarte półki; bok lewy = panel na ścianie lewej z klapą nad rozdzielnicą i otworem na alarm
# klapa dopasowana do rozdzielnicy: półki tuż pod i nad nią (na całą szerokość); otwarta klapa leży na dolnej
KL_ZAPAS = 1                        # otwarta klapa – dół drzwiczek rozdzielnicy
KL_LUZ = 0.2                        # luz nad klapą na obrót (bez szczelin do pleców i dolnej półki)
SL_KL_POD = ROZDZ[2] - KL_ZAPAS - 2 * T      # 98,4
SL_KL_NAD = ROZDZ[2] + ROZDZ[3] + 1          # 124
KL_Z = (SL_KL_POD + T, SL_KL_NAD - KL_LUZ)   # klapa: między półkami
KL_Y = (T, SL_D)                    # od pleców do wolnej krawędzi słupka
OTW_AL = 0.3                        # luz otworu na alarm w boku lewym
SL_POLKI = [50, 175, 216]           # pozostałe półki (poza gniazdkiem 24–32)
# siedziska (od lewej): (szerokość, wysokość siedziska, liczba poziomów na buty, opis)
# (szerokość, wierzch płyty siedziska, liczba poziomów na buty, opis); boki stoją na płytkach, bez wieńca dolnego
SIEDZ = [(80, 42, 2, "dorośli"), (80, 30, 2, "dzieci")]
POD = [5, 3]                        # grubość poduszek → siedzenie z poduszką 47 / 33 (dzieci ok. 5 lat, na wyrost)
TKANINA = "#8fa9c4"
SIEDZ_D = 35                        # głębokość siedziska (bez HDF – przykręcone do płyty na ścianie)
# płyta na wieszaki i półka
PL_Z1 = 190                         # płyta 18 mm na ścianie: od siedziska dorosłych do półki
PL_Z0 = 0                           # płyta od podłogi (za siedziskami), dosunięta do pleców słupka
POLKA_D = 20                        # głębokość półki na szaliki/czapki (wierzch = PL_Z1)
HAK_DOR, HAK_DZ = 170, 115          # wysokość rzędów haczyków: dorośli, dzieci
HAK_ROZST = 20                      # rozstaw haczyków
HAK_START = 50                      # pierwszy haczyk dorosłych od narożnika

S = 2.0                 # px na cm
M = 70                  # margines
XL = -L_POKAZ           # lewy brzeg rysunku (cm)
DREWNO = "#d9b58a"; DRZWI = "#c19564"; BIALA = "#f6f4ef"   # dąb (słupek, siedziska, półka), biała płyta na ścianie
OTOCZ_FILL = "#ddd"; OTOCZ_STROKE = "#888"; KRESKA = "4,3"
WYM = "#c00"; WYM2 = "#06c"; KOLIZJA = "#e00"
TOP = 40                # px na tytuł

out = []
ML = M + 90            # dodatkowy margines z lewej na poziomy
def X(x): return ML + (x - XL) * S
def Y(z): return TOP + M + (H - z) * S
def rect(x0, z0, x1, z1, fill, stroke="#333", sw=1, dash=None, op=1):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<rect x="{X(x0):.1f}" y="{Y(z1):.1f}" width="{(x1-x0)*S:.1f}" height="{(z1-z0)*S:.1f}" '
               f'fill="{fill}" fill-opacity="{op}" stroke="{stroke}" stroke-width="{sw}"{d}/>')
def text(x, z, t, size=11, color="#222", anchor="middle"):
    out.append(f'<text x="{X(x):.1f}" y="{Y(z):.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}" '
               f'font-family="DejaVu Sans, sans-serif">{t}</text>')
def line(px0, py0, px1, py1, color, sw=1, dash=None):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<line x1="{px0:.1f}" y1="{py0:.1f}" x2="{px1:.1f}" y2="{py1:.1f}" stroke="{color}" stroke-width="{sw}"{d}/>')
def ptext(px, py, t, size=10, color="#222", anchor="middle"):
    out.append(f'<text x="{px:.1f}" y="{py:.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}" '
               f'font-family="DejaVu Sans, sans-serif">{t}</text>')
def prect(px, py, pw, ph, fill, stroke="#333", dash=None, op=1, sw=1):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<rect x="{px:.1f}" y="{py:.1f}" width="{pw:.1f}" height="{ph:.1f}" fill="{fill}" '
               f'fill-opacity="{op}" stroke="{stroke}" stroke-width="{sw}"{d}/>')
def otoczenie(x0, z0, x1, z1, opis=None, size=9):
    rect(x0, z0, x1, z1, OTOCZ_FILL, OTOCZ_STROKE, 1, KRESKA)
    if opis: text((x0 + x1) / 2, (z0 + z1) / 2 - 3, opis, size, "#555")
def otwor(x0, z0, x1, z1, opis, zt=None):
    """Otwór drzwiowy (nie produkt): biały, przerywany, z opisem na wysokości zt."""
    rect(x0, z0, x1, z1, "#fff", "#666", 1.5, "8,4")
    zt = (z0 + z1) / 2 if zt is None else zt
    text((x0 + x1) / 2, zt + 6, opis, 11, "#555")
    text((x0 + x1) / 2, zt - 10, f"{cm(x1 - x0)} × {cm(z1 - z0)}", 10, "#555")
def plyta(x0, z0, x1, z1): rect(x0, z0, x1, z1, DREWNO)
def drzwi(x0, z0, x1, z1, zawias):
    """Drzwiczki półprzezroczyste; uchwyt po stronie przeciwnej do zawiasu ("L"/"P" – strona obserwatora)."""
    rect(x0 + 0.15, z0 + 0.15, x1 - 0.15, z1 - 0.15, DRZWI, "#5a4220", 1.2, op=0.55)
    hx = x1 - 3 if zawias == "L" else x0 + 3
    zc = (z0 + z1) / 2
    line(X(hx), Y(zc + 5), X(hx), Y(zc - 5), "#222", 3)
def poziomy_na_buty(wys, n):
    """n równych poziomów pod siedziskiem bez wieńca dolnego: najniższy to podłoga, między nimi n−1 półek."""
    swiatlo = (wys - T - (n - 1) * T) / n
    wynik, z = [], 0
    for _ in range(n):
        wynik.append((z, z + swiatlo)); z += swiatlo + T
    return wynik
def wymiar(x0, x1, z, etykieta, kolor=WYM, dy=18):
    yy = Y(z) + dy
    line(X(x0), yy, X(x1), yy, kolor)
    for x in (x0, x1): line(X(x), yy - 4, X(x), yy + 4, kolor)
    ptext((X(x0) + X(x1)) / 2, yy + (14 if dy > 0 else -4), etykieta, 10, kolor)
def poziom(xp, z, etykieta, lewo=False):
    """Kreska poziomu przy krawędzi xp z wysokością."""
    if lewo:
        line(X(xp) - 22, Y(z), X(xp) - 8, Y(z), WYM)
        ptext(X(xp) - 26, Y(z) + 4, etykieta, 10, WYM, "end")
    else:
        line(X(xp) + 8, Y(z), X(xp) + 22, Y(z), WYM)
        ptext(X(xp) + 26, Y(z) + 4, etykieta, 10, WYM, "start")
def cm(v): return f"{round(v, 1):g}".replace(".", ",")
def hak(x, z):
    out.append(f'<circle cx="{X(x):.1f}" cy="{Y(z):.1f}" r="3" fill="#444"/>')
    line(X(x), Y(z), X(x), Y(z - 4), "#444", 2)

# ---------- ŚCIANA GŁÓWNA (otoczenie) ----------
rect(0, 0, W, H, "#f4f4f4", "#999", 1, "6,4")
rect(W, 0, W + 4, H, "#bbb", "#999")                                   # narożnik po prawej
text(W / 2, H + 8, f"ŚCIANA GŁÓWNA {cm(W)} × {cm(H)}", 12, "#333")
otwor(GAR_X0, 0, GAR_X0 + GAR_W, GAR_H, "drzwi do garażu", zt=150)
text(GAR_X0 + GAR_W / 2, 125, "otwierane do garażu", 9, "#777")
otoczenie(0, H - ZAB_H, ZAB_W, H)
text(ZAB_W + 2, H - ZAB_H / 2 - 3, f"zabudowa {cm(ZAB_W)} × {cm(ZAB_H)}, głęb. {cm(ZAB_D)} – schowana w maskownicy", 9, "#555", "start")

# ---------- NAROŻNIK ----------
line(X(0), Y(H) - 26, X(0), Y(0) + 10, "#333", 2.5)
ptext(X(0), Y(H) - 30, "narożnik 90°", 10, "#333")

# ---------- ŚCIANA LEWA (rozwinięta, otoczenie) ----------
rect(XL, 0, 0, H, "#ececec", "#999", 1, "6,4")
text(XL / 2, H + 8, "ŚCIANA LEWA (rozwinięta)", 12, "#333")
otwor(-WE_X0 - WE_W, 0, -WE_X0, WE_H, "drzwi wejściowe", zt=195)
text(-WE_X0 - WE_W / 2, 172, "otwierane na zewnątrz", 9, "#777")
def osprzet(el):
    d, w, z, h, opis = el
    otoczenie(-d - w, z, -d, z + h)
    return (-d - w, -d, z, h, opis)
els = [osprzet(e) for e in (GNIAZDKO, WLACZNIKI, ROZDZ, ALARM)]
for z in (103 + 8, 103 + 16):
    line(X(-WLACZNIKI[0] - WLACZNIKI[1]), Y(z), X(-WLACZNIKI[0]), Y(z), OTOCZ_STROKE)
for (x0, x1, z, h, opis), zl in zip(els, (30, 125, 85, 160)):
    py = Y(zl); px = X(-WE_X0 - 4)
    line(X(x0), Y(z + h / 2), px + 2, py - 3, "#888", 0.8)
    ptext(px, py, f"{opis} {cm(x1 - x0)}×{cm(h)}, {cm(-x1)} od rogu, {cm(z)} od podł.", 9, "#444", "end")
# słupek widziany z boku na tle ściany lewej (półprzezroczysty, żeby było widać, co zakrywa): bok lewy = panel
rect(-SL_D, 0, 0, H, DREWNO, "#5a4220", 1.2, op=0.35)
text(-SL_D / 2, SL_TOP + 3, "słupek", 9, "#5a4220")
rect(-KL_Y[1], KL_Z[0], -KL_Y[0], KL_Z[1], DRZWI, "#5a4220", 1.2, op=0.55)       # klapa nad rozdzielnicą
text(-SL_D / 2, KL_Z[1] - 5, "klapa", 7, "#5a4220")
a0, aw, az, ah, _ = ALARM
rect(-a0 - aw - OTW_AL, az - OTW_AL, -a0 + OTW_AL, az + ah + OTW_AL, "none", "#5a4220", 1.2)   # otwór na alarm
for z in (SL_KL_POD, SL_KL_NAD): rect(-SL_D, z, -T, z + T, DREWNO, "#5a4220", 1, op=0.6)
# kolizja z gniazdkiem, gdy w jego pasie wypada półka
gz0, gz1 = GNIAZDKO[2], GNIAZDKO[2] + GNIAZDKO[3]
kol = any(gz0 - T < z < gz1 for z in SL_POLKI + [SL_KL_POD])
if kol:
    rect(-SL_D - 0.5, gz0 - 1, -SL_D + 0.5, gz1 + 1, KOLIZJA, KOLIZJA, 1.5, op=0.7)
    ptext(X(-WE_X0 - 4), Y(14), "kolizja z gniazdkiem", 9, KOLIZJA, "end")
else:
    ptext(X(-WE_X0 - 4), Y(14), "gniazdko w otwartym dole słupka – dostępne", 9, "#363", "end")
# siedzisko dla dorosłych w głębi (między obserwatorem a ścianą lewą, 22 od niej): tylko obrys
rect(-SZCZ - SIEDZ_D, 0, -SZCZ, SIEDZ[0][1], "none", "#5a4220", 1, "3,3")
text(-SZCZ - SIEDZ_D / 2, SIEDZ[0][1] + 3, "siedzisko (w głębi)", 8, "#5a4220")
wymiar(-WE_X0, 0, 0, cm(WE_X0))
wymiar(-WE_X0 - WE_W, -WE_X0, 0, cm(WE_W))
wymiar(-SL_D, 0, H, f"słupek {cm(SL_D)}", WYM2, dy=-14)
poziom(XL, WE_H, f"{cm(WE_H)} drzwi wej.", lewo=True)
poziom(XL, H, f"{cm(H)}", lewo=True)

# ---------- MEBEL: słupek w narożniku ----------
# plecy 18 mm na całą wysokość (kręgosłup), bez prawego boku i bez frontu – same otwarte półki;
# bok lewy = panel na ścianie lewej: dół (otwór na gniazdko) i góra (otwór na alarm), między nimi klapa opadająca
# nad rozdzielnicą (zawiasy u dołu na półce SL_KL_POD, magnesy pod półką SL_KL_NAD); widziana tu krawędzią
rect(0, 0, SL_W, SL_TOP, DREWNO, "#333", 1, op=0.45)                                  # plecy na całą szerokość (widać w głębi)
plyta(0, 0, T, SL_KL_POD); plyta(0, SL_KL_NAD + T, T, SL_TOP - T)                     # bok lewy: dół i góra
rect(0, KL_Z[0], T, KL_Z[1], DRZWI, "#5a4220", 1.2)                                   # klapa (krawędzią)
plyta(0, SL_TOP - T, SL_W, SL_TOP)                                                    # wieniec górny; dołem podłoga
rect(0, SL_TOP, SL_W, H, DREWNO, "#333", 1.2, op=0.85)                                # maskownica zabudowy do sufitu
text(SL_W / 2, SL_TOP + 8, "maskow.", 7, "#333")
for z in (SL_KL_POD, SL_KL_NAD): plyta(0, z, SL_W, z + T)                             # półki pod i nad klapą
for z in SL_POLKI: plyta(T, z, SL_W, z + T)
text(SL_W / 2 + 1, sum(KL_Z) / 2 + 3, "klapa", 7, "#333"); text(SL_W / 2 + 1, sum(KL_Z) / 2 - 4, "w boku", 7, "#333")
text(SL_W / 2 + 1, 158, "alarm", 7, "#333"); text(SL_W / 2 + 1, 151, "w boku", 7, "#333")
text(SL_W / 2, 30, "otwarte", 7, "#333"); text(SL_W / 2, 235, "otwarte", 7, "#333")

# ---------- MEBEL: płyta na wieszaki i półka ----------
PL_X0, PL_X1 = SL_W, SL_W + sum(sz for sz, *_ in SIEDZ)
rect(PL_X0, PL_Z0, PL_X1, PL_Z1 - T, BIALA, "#333", 1)
plyta(PL_X0, PL_Z1 - T, PL_X1, PL_Z1)
text((PL_X0 + PL_X1) / 2, PL_Z1 + 4, f"półka otwarta na szaliki i czapki, głęb. {cm(POLKA_D)}", 10, "#5a4220")
text((PL_X0 + PL_X1) / 2, 140, "biała płyta 18 mm na ścianie pod haczyki", 10, "#5a4220")
d1 = SL_W + SIEDZ[0][0]; k0, k1 = d1, d1 + SIEDZ[1][0]
for xx in range(HAK_START, int(PL_X1) - 4, HAK_ROZST): hak(xx, HAK_DOR)        # dorośli: na całej szerokości płyty
for xx in range(int(k0 + 10), int(k1), HAK_ROZST): hak(xx, HAK_DZ)

# ---------- MEBEL: siedziska z miejscem na buty ----------
x = SL_W
siedz_x = []
for szer, wys, n, opis in SIEDZ:
    x0, x1 = x, x + szer
    siedz_x.append((x0, x1))
    plyta(x0, wys - T, x1, wys)                       # siedzisko leży na bokach
    plyta(x0, 0, x0 + T, wys - T); plyta(x1 - T, 0, x1, wys - T)   # boki stoją na płytkach
    p = poziomy_na_buty(wys, n)
    for i, (z0, z1) in enumerate(p):
        if i < n - 1: plyta(x0 + T, z1, x1 - T, z1 + T)
        text((x0 + x1) / 2, (z0 + z1) / 2 - 3, f"buty {cm(z1 - z0)}", 9)
    pod = POD[len(siedz_x) - 1]
    rect(x0 + 1, wys, x1 - 1, wys + pod, TKANINA, "#456", 1, op=0.8)   # poduszka
    text((x0 + x1) / 2, wys + pod + 4, f"siedzisko – {opis}", 10, "#5a4220")
    x = x1
SIEDZ_KONIEC = x

# ---------- WYMIARY (cm) ----------
wymiar(0, SL_W, 0, cm(SL_W))
for x0, x1 in siedz_x: wymiar(x0, x1, 0, cm(x1 - x0))
wymiar(SIEDZ_KONIEC, GAR_X0, 0, cm(GAR_X0 - SIEDZ_KONIEC))
wymiar(GAR_X0, GAR_X0 + GAR_W, 0, cm(GAR_W))
wymiar(GAR_X0 + GAR_W, W, 0, cm(W - GAR_X0 - GAR_W))
wymiar(0, W, 0, cm(W), WYM2, dy=38)
poziomy = [(H, "sufit"), (SL_TOP, "korpus słupka; wyżej maskownica"), (GAR_H, "drzwi garaż"), (PL_Z1, "półka"),
           (HAK_DOR, "haczyki dorośli"), (HAK_DZ, "haczyki dzieci"), (SIEDZ[0][1], f"siedzisko dorośli (z poduszką {cm(SIEDZ[0][1] + POD[0])})"),
           (SIEDZ[1][1], f"siedzisko dzieci (z poduszką {cm(SIEDZ[1][1] + POD[1])})")]
for z, l in poziomy: poziom(W + 4, z, f"{cm(z)} {l}")

# ---------- PRZEKRÓJ: siedzisko dla dorosłych + płyta + półka ----------
SP = 1.0
OX = X(W + 4) + 230
def PX(y): return OX + y * S * SP
def PR(y0, z0, y1, z1, fill, stroke="#333", dash=None, op=1):
    prect(PX(y0), Y(z1), (y1 - y0) * S * SP, (z1 - z0) * S, fill, stroke, dash, op)
PR(-4, 0, 0, H, "#bbb", "#999")
ptext(PX(0), Y(H) - 14, "przekrój: siedzisko dorośli", 11, "#333", "start")
wys = SIEDZ[0][1]; n = SIEDZ[0][2]
y0, y1 = SZCZ, SZCZ + SIEDZ_D
PR(y0, 0, y1, wys, "#f3e6cc", "#999", None, 0.6)                  # obrys boku (stoi na płytkach)
for z in [wys - T] + [b for _, b in poziomy_na_buty(wys, n)[:-1]]:
    PR(y0, z, y1, z + T, DREWNO)
PR(y0 + 1, wys, y1 - 1, wys + POD[0], TKANINA, "#456", None, 0.8)   # poduszka
PR(0, PL_Z0, T, PL_Z1 - T, BIALA)                                       # płyta na ścianie
PR(T, PL_Z1 - T, POLKA_D, PL_Z1, DREWNO)                                # półka
for z in (HAK_DOR,):
    out.append(f'<path d="M {PX(T):.1f} {Y(z):.1f} h 10 v 8" fill="none" stroke="#444" stroke-width="2"/>')
PR(-0.01, 0, SZCZ, 0.01, "none")
ptext(PX(y1) + 6, Y(wys) + 4, f"głęb. {cm(SIEDZ_D)}, od ściany {cm(SZCZ + SIEDZ_D)}", 9, "#333", "start")
ptext(PX(POLKA_D) + 6, Y(PL_Z1) + 4, f"półka {cm(POLKA_D)}", 9, "#333", "start")
ptext(PX(T) + 14, Y(HAK_DOR) + 4, "haczyk", 9, "#333", "start")

# ---------- RZUT Z GÓRY ----------
GL = L_POKAZ
PY0 = Y(0) + 90
def PY(y): return PY0 + y * S
ptext(X(W / 2), PY0 - 14, "RZUT Z GÓRY (wiatrołap poniżej ściany głównej)", 12, "#333")
prect(X(0), PY(-4), W * S, 4 * S, "#bbb", "#999")
prect(X(W), PY(-4), 4 * S, (GL + 4) * S, "#bbb", "#999")
prect(X(-4), PY(-4), 4 * S, (GL + 4) * S, "#bbb", "#999")
prect(X(GAR_X0), PY(-4), GAR_W * S, 4 * S, "#fff", "#666", "8,4")
ptext(X(GAR_X0 + GAR_W / 2), PY(-4) - 4, "garaż", 9, "#555")
prect(X(-4), PY(WE_X0), 4 * S, WE_W * S, "#fff", "#666", "8,4")
ptext(X(-6), PY(WE_X0 + WE_W / 2), "wejście", 9, "#555", "end")
ptext(X(-6), PY(WE_X0 / 2) + 4, f"{cm(WE_X0)}", 10, WYM, "end")
# meble
# słupek w przekroju przez klapę: plecy, klapa w boku lewym (otwiera się w dół, do wnętrza słupka), bez frontu
prect(X(0), PY(0), SL_W * S, SL_D * S, "#f3e6cc", "#999")
prect(X(0), PY(0), SL_W * S, T * S, DREWNO, "#333")                                 # plecy 18 mm na całą szerokość
prect(X(SL_W), PY(0), (PL_X1 - SL_W) * S, T * S, BIALA, "#333")                      # płyta na ścianie, dosunięta do pleców
prect(X(0), PY(KL_Y[0]), T * S, (KL_Y[1] - KL_Y[0]) * S, DRZWI, "#5a4220", None, 0.8)   # klapa w licu boku lewego
ptext(X(T) + 3, PY(SL_D / 2) + 4, "klapa", 8, "#5a4220", "start")
for (x0, x1), (_, _, _, opis) in zip(siedz_x, SIEDZ):
    prect(X(x0), PY(SZCZ), (x1 - x0) * S, SIEDZ_D * S, DREWNO, "#333")
    ptext(X((x0 + x1) / 2), PY(SZCZ + SIEDZ_D / 2) + 4, f"siedzisko {opis}", 10)
prect(X(PL_X0), PY(0), (PL_X1 - PL_X0) * S, POLKA_D * S, "none", "#5a4220", "6,3")
ptext(X(PL_X1) + 4, PY(POLKA_D) - 4, "półka nad (przerywana)", 9, "#5a4220", "start")
line(X(0), PY(GLEB_W), X(W), PY(GLEB_W), "#888", 1.5, "8,4")
ptext(X(W / 2), PY(GLEB_W) - 6, f"front szafy naprzeciw (szafa_wiatrolap), ok. {cm(GLEB_W)} od ściany", 10, "#777")
yk = SZCZ + SIEDZ_D
line(X(120), PY(yk), X(120), PY(GLEB_W), WYM)
ptext(X(120) + 6, PY((yk + GLEB_W) / 2), f"przejście ok. {cm(GLEB_W - yk)}", 10, WYM, "start")

w = int(PX(POLKA_D + 20) + 140); h = int(PY(GL) + M)
svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">'
       '<rect width="100%" height="100%" fill="#fff"/>'
       f'<text x="{ML}" y="{M - 20}" font-size="16" font-family="DejaVu Sans, sans-serif" fill="#222">{TYTUL}: specyfikacja (wymiary w cm)</text>'
       + "".join(out) + '</svg>')
html = f'''<!doctype html><html lang="pl"><meta charset="utf-8"><title>{TYTUL} – szkic</title>
<body style="font-family:sans-serif;background:#fff;margin:20px">
<h2>{TYTUL}: szkic poglądowy</h2>
<p>Rozwinięcie ściany lewej i głównej od strony wiatrołapu, przekrój siedziska i rzut z góry, wymiary w cm.
Szare i przerywane linie to otoczenie, nie produkt. Brązowy to płyta 18 mm w dekorze dębu, biały to biała płyta na ścianie, ciemniejszy brąz to klapa,
niebieskie to poduszki.</p>{svg}</body></html>'''
open(sys.argv[1], "w", encoding="utf-8").write(html)
