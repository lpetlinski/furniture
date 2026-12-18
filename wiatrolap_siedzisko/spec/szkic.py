#!/usr/bin/env python3
# Szkic poglądowy – wiatrołap, siedzisko (faza analizy, na razie tylko otoczenie).
# Użycie: python3 spec/szkic.py <wyjście.html>     (HTML z osadzonym SVG; wymiary w cm)
#
# Widok: rozwinięcie dwóch ścian od strony pomieszczenia.
#  - ściana główna (350 × 275): x = 0 w lewym narożniku, rośnie w prawo tak, jak widzi obserwator,
#  - ściana lewa (prostopadła): rozłożona na lewo od narożnika, czyli x = −(odległość od narożnika).
#    Tak widzi ją obserwator, który odwraca się w lewo: narożnik ma po prawej ręce.
# Pod spodem rzut z góry (y = odległość od ściany głównej w głąb pomieszczenia).
# Tylko biblioteka standardowa. Teksty: tylko encje XML albo Unicode, bez &nbsp;.
import sys

# ---------- PARAMETRY (ze specyfikacji wiatrolap_siedzisko.md) ----------
TYTUL = "Wiatrołap – siedzisko"
W = 350; H = 275                    # ściana główna
GAR_X0, GAR_W, GAR_H = 224, 87, 207  # drzwi do garażu (od lewego narożnika)
ZAB_W, ZAB_D, ZAB_H = 22, 18, 18     # zabudowa w lewym górnym narożniku
WE_X0, WE_W, WE_H = 41, 140, 219     # drzwi wejściowe na ścianie lewej (od narożnika)
L_POKAZ = WE_X0 + WE_W + 25          # ile ściany lewej pokazać (długość nieznana)
# osprzęt na ścianie lewej: (od narożnika, szer., od podłogi, wys., opis); wymiary w [] przyjęte, do potwierdzenia
GNIAZDKO = (20, 8, 30, 8, "gniazdko")
WLACZNIKI = (23, 8, 103, 3 * 8, "3 włączniki")
ROZDZ = (0, 18.5, 101, 20, "rozdzielnica")
ALARM = (4, 12, 138, 11, "alarm")

S = 2.0                 # px na cm
M = 70                  # margines
XL = -L_POKAZ           # lewy brzeg rysunku (cm)
OTOCZ_FILL = "#ddd"; OTOCZ_STROKE = "#888"; KRESKA = "4,3"
WYM = "#c00"; WYM2 = "#06c"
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
def otoczenie(x0, z0, x1, z1, opis=None, size=9):
    rect(x0, z0, x1, z1, OTOCZ_FILL, OTOCZ_STROKE, 1, KRESKA)
    if opis: text((x0 + x1) / 2, (z0 + z1) / 2 - 3, opis, size, "#555")
def otwor(x0, z0, x1, z1, opis, zt=None):
    """Otwór drzwiowy (nie produkt): biały, przerywany, z opisem na wysokości zt."""
    rect(x0, z0, x1, z1, "#fff", "#666", 1.5, "8,4")
    zt = (z0 + z1) / 2 if zt is None else zt
    text((x0 + x1) / 2, zt + 6, opis, 11, "#555")
    text((x0 + x1) / 2, zt - 10, f"{cm(x1 - x0)} × {cm(z1 - z0)}", 10, "#555")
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
def cm(v): return f"{v:g}".replace(".", ",")
def osprzet(el):
    """Element na ścianie lewej: od narożnika d, szer. w → x od −d−w do −d."""
    d, w, z, h, opis = el
    otoczenie(-d - w, z, -d, z + h)
    return (-d - w, -d, z, h, opis)

# ---------- ŚCIANA GŁÓWNA ----------
rect(0, 0, W, H, "#f4f4f4", "#999", 1, "6,4")
rect(W, 0, W + 4, H, "#bbb", "#999")                                   # ściana po prawej (nieznana)
text(W / 2, H + 8, f"ŚCIANA GŁÓWNA {cm(W)} × {cm(H)}", 12, "#333")
otwor(GAR_X0, 0, GAR_X0 + GAR_W, GAR_H, "drzwi do garażu")
otoczenie(0, H - ZAB_H, ZAB_W, H)
text(ZAB_W + 2, H - ZAB_H / 2 - 3, f"zabudowa {cm(ZAB_W)} × {cm(ZAB_H)}, głęb. {cm(ZAB_D)}", 9, "#555", "start")
wymiar(0, GAR_X0, 0, cm(GAR_X0))
wymiar(GAR_X0, GAR_X0 + GAR_W, 0, cm(GAR_W))
wymiar(GAR_X0 + GAR_W, W, 0, cm(W - GAR_X0 - GAR_W))
wymiar(0, W, 0, cm(W), WYM2, dy=38)
for z, l in [(H, "sufit"), (H - ZAB_H, "spód zabudowy"), (GAR_H, "drzwi garaż")]:
    poziom(W + 4, z, f"{cm(z)} {l}")

# ---------- NAROŻNIK ----------
line(X(0), Y(H) - 10, X(0), Y(0) + 10, "#333", 2.5)
ptext(X(0), Y(H) - 14, "narożnik 90°", 10, "#333")

# ---------- ŚCIANA LEWA (rozwinięta) ----------
rect(XL, 0, 0, H, "#ececec", "#999", 1, "6,4")
text(XL / 2, H + 8, "ŚCIANA LEWA (rozwinięta, długość ?)", 12, "#333")
otwor(-WE_X0 - WE_W, 0, -WE_X0, WE_H, "drzwi wejściowe", zt=185)
els = [osprzet(e) for e in (GNIAZDKO, WLACZNIKI, ROZDZ, ALARM)]
for z in (103 + 8, 103 + 16):                                         # podział 3 włączników
    line(X(-WLACZNIKI[0] - WLACZNIKI[1]), Y(z), X(-WLACZNIKI[0]), Y(z), OTOCZ_STROKE)
# osprzęt mieści się w wąskim pasie 0–41, więc opisy kładziemy w polu drzwi, z linią do elementu
for (x0, x1, z, h, opis), zl in zip(els, (36, 125, 85, 150)):
    py = Y(zl); px = X(-WE_X0 - 4)
    line(X(x0), Y(z + h / 2), px + 2, py - 3, "#888", 0.8)
    ptext(px, py, f"{opis} {cm(x1 - x0)}×{cm(h)}, {cm(-x1)} od rogu, {cm(z)} od podł.", 9, "#444", "end")
wymiar(-WE_X0, 0, 0, cm(WE_X0))
wymiar(-WE_X0 - WE_W, -WE_X0, 0, cm(WE_W))
poziom(XL, WE_H, f"{cm(WE_H)} drzwi wej.", lewo=True)
poziom(XL, H, f"{cm(H)}", lewo=True)

# ---------- RZUT Z GÓRY ----------
GL = L_POKAZ                                # ile pokazać w głąb
PY0 = Y(0) + 90                             # linia ściany głównej na rzucie (px)
def PY(y): return PY0 + y * S
ptext(X(W / 2), PY0 - 14, "RZUT Z GÓRY (pomieszczenie poniżej ściany głównej)", 12, "#333")
out.append(f'<rect x="{X(0):.1f}" y="{PY(-4):.1f}" width="{W*S:.1f}" height="{4*S:.1f}" fill="#bbb" stroke="#999"/>')
out.append(f'<rect x="{X(-4):.1f}" y="{PY(-4):.1f}" width="{4*S:.1f}" height="{(GL+4)*S:.1f}" fill="#bbb" stroke="#999"/>')
# otwory w ścianach na rzucie
out.append(f'<rect x="{X(GAR_X0):.1f}" y="{PY(-4):.1f}" width="{GAR_W*S:.1f}" height="{4*S:.1f}" fill="#fff" stroke="#666" stroke-dasharray="8,4"/>')
ptext(X(GAR_X0 + GAR_W / 2), PY(-4) - 4, "garaż", 9, "#555")
out.append(f'<rect x="{X(-4):.1f}" y="{PY(WE_X0):.1f}" width="{4*S:.1f}" height="{WE_W*S:.1f}" fill="#fff" stroke="#666" stroke-dasharray="8,4"/>')
ptext(X(-6), PY(WE_X0 + WE_W / 2), "wejście", 9, "#555", "end")
out.append(f'<rect x="{X(0):.1f}" y="{PY(0):.1f}" width="{ZAB_W*S:.1f}" height="{ZAB_D*S:.1f}" fill="{OTOCZ_FILL}" stroke="{OTOCZ_STROKE}" stroke-dasharray="{KRESKA}"/>')
ptext(X(ZAB_W) + 4, PY(ZAB_D / 2) + 4, f"zabudowa pod sufitem {cm(ZAB_W)}×{cm(ZAB_D)}", 9, "#555", "start")
ptext(X(W / 2), PY(GL / 2), "wiatrołap (głębokość pomieszczenia ?)", 11, "#999")
ptext(X(-6), PY(WE_X0 / 2) + 4, f"{cm(WE_X0)}", 10, WYM, "end")

w = int(X(W + 4) + 170); h = int(PY(GL) + M)
svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">'
       '<rect width="100%" height="100%" fill="#fff"/>'
       f'<text x="{ML}" y="{M - 20}" font-size="16" font-family="DejaVu Sans, sans-serif" fill="#222">{TYTUL}: otoczenie (wymiary w cm)</text>'
       + "".join(out) + '</svg>')
html = f'''<!doctype html><html lang="pl"><meta charset="utf-8"><title>{TYTUL} – szkic</title>
<body style="font-family:sans-serif;background:#fff;margin:20px">
<h2>{TYTUL}: szkic poglądowy</h2>
<p>Rozwinięcie ściany lewej i głównej od strony pomieszczenia oraz rzut z góry, wymiary w cm.
Szare i przerywane linie to otoczenie, nie produkt. Mebel jeszcze nie jest narysowany.</p>{svg}</body></html>'''
open(sys.argv[1], "w", encoding="utf-8").write(html)
