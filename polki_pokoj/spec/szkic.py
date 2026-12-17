# Szkic poglądowy (widok z przodu) półek w pokoju – faza analizy.
# Użycie: python3 szkic.py <wyjście.html>   (SVG w HTML; wymiary w cm)
import sys
S=2.4; W=287; H=275; M=60
L0=0.5; R0=286.5; TOP=274; T=1.8; P="#e8d2a8"
def X(x): return M+x*S
def Y(z): return M+(H-z)*S
out=[]
def rect(x0,z0,x1,z1,fill,stroke="#333",sw=1,dash=None,op=1):
    d=f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<rect x="{X(x0):.1f}" y="{Y(z1):.1f}" width="{(x1-x0)*S:.1f}" height="{(z1-z0)*S:.1f}" fill="{fill}" fill-opacity="{op}" stroke="{stroke}" stroke-width="{sw}"{d}/>')
def text(x,z,t,size=11,color="#222"):
    out.append(f'<text x="{X(x):.1f}" y="{Y(z):.1f}" font-size="{size}" text-anchor="middle" fill="{color}" font-family="DejaVu Sans, sans-serif">{t}</text>')
def hline(z,label):
    out.append(f'<line x1="{X(W)+8}" y1="{Y(z):.1f}" x2="{X(W)+22}" y2="{Y(z):.1f}" stroke="#c00"/>')
    out.append(f'<text x="{X(W)+26}" y="{Y(z)+4:.1f}" font-size="10" fill="#c00" font-family="DejaVu Sans">{label}</text>')
def door(x0,z0,x1,z1,hinge):
    # hinge = strona zawiasów (L/P); uchwyt po przeciwnej stronie
    rect(x0+0.15,z0+0.15,x1-0.15,z1-0.15,"#c9a86a","#5a4220",1.2,op=0.55)
    hx = x1-4 if hinge=="L" else x0+4
    out.append(f'<line x1="{X(hx):.1f}" y1="{Y((z0+z1)/2+6):.1f}" x2="{X(hx):.1f}" y2="{Y((z0+z1)/2-6):.1f}" stroke="#222" stroke-width="3"/>')

# --- otoczenie (nie produkt) ---
rect(0,0,W,H,"#f4f4f4","#999",1,"6,4")
rect(-4,0,0,H,"#bbb","#999"); rect(W,0,W+4,H,"#bbb","#999")
text(W/2,-28,"narożniki z obu stron: luz 0,5 przy każdej ścianie bocznej, szczelina 1 cm pod sufitem",10,"#888")
rect(249,0,287,60,"#ddd","#888",1,"4,3"); text(268,30,"szafka",10,"#666"); text(268,22,"(istn.) 38",9,"#666")
rect(135,73.5,249,76.5,"#ccc","#888",1,"4,3"); rect(137,0,140,73.5,"#ccc","#888",1,"4,3"); rect(244,0,247,73.5,"#ccc","#888",1,"4,3")
text(192,60,"biurko 114 × 61, blat 76,5",10,"#666")
rect(135.5,103,192,139,"#bbb","#777",1,"4,3"); rect(192,103,248.5,139,"#bbb","#777",1,"4,3")
text(192,120,"2 × monitor 27&quot; (103–139)",10,"#555")
rect(63,76.5,113,121.5,"#9db4d0","#335",1); text(88,100,"PC 50×45",10); text(88,90,"tył ← → front",9)

# --- moduł 1: kolumna dolna 0,5–55 × 0–150 (drzwiczki) ---
for a,b in [(L0,L0+T),(55-T,55)]: rect(a,0,b,150,P)
for z in [0,37.35,74.7,112.35,148.2]: rect(L0+T,z,55-T,z+T,P)
door(L0,0.2,55,76.35,"L"); door(L0,76.65,55,149.85,"L")
text(27.75,40,"segregatory",9); text(27.75,113,"segregatory",9)
# --- moduł 2: kolumna górna 0,5–55 × 150–274 (otwarta) ---
for a,b in [(L0,L0+T),(55-T,55)]: rect(a,150,b,TOP,P)
for z in [150,190.73,231.47,272.2]: rect(L0+T,z,55-T,z+T,P)
for z0,z1 in [(151.8,190.73),(192.53,231.47),(233.27,272.2)]: text(27.75,(z0+z1)/2-3,"pudła ~39",9)
# --- moduł 3: szafka pod wnęką 55–135 × 0–76,5 (drzwiczki) ---
for a,b in [(55,55+T),(135-T,135)]: rect(a,0,b,76.5,P)
for z in [0,37.35,74.7]: rect(55+T,z,135-T,z+T,P)
door(55,0.2,94.85,74.5,"P"); door(95.15,0.2,135,74.5,"L")
text(95,30,"segr. / pudełka",9)
# --- moduł 4: część wisząca 55–286,5 × 150–274 ---
rect(55,150,R0,150+T,P); rect(55,272.2,R0,TOP,P)
rect(55,150+T,55+T,272.2,P)
for a in [135-T,215-T,R0-T]: rect(a,150+T,a+T,272.2,P)
for z in [180.55,211.1,241.65]: rect(55+T,z,135-T,z+T,P)
for z0,z1 in [(151.8,180.55),(182.35,211.1),(212.9,241.65),(243.45,272.2)]: text(95,(z0+z1)/2-3,"książki ~28,7",9)
for x0,x1 in [(135,215-T),(215,R0-T)]:
    for z in [190.73,231.47]: rect(x0,z,x1,z+T,P)
    for z0,z1 in [(151.8,190.73),(192.53,231.47),(233.27,272.2)]: text((x0+x1)/2,(z0+z1)/2-3,"pudła ~39",9)

# --- wymiary ---
for x0,x1 in [(0,55),(55,135),(135,249),(249,287)]:
    out.append(f'<line x1="{X(x0)}" y1="{Y(0)+18}" x2="{X(x1)}" y2="{Y(0)+18}" stroke="#c00"/>')
    text((x0+x1)/2,-12,f"{x1-x0:g}",11,"#c00")
for x0,x1,l in [(0.5,55,"54,5"),(55,135,"80"),(135,215,"80"),(215,286.5,"71,5")]:
    out.append(f'<line x1="{X(x0)}" y1="{Y(H)-14}" x2="{X(x1)}" y2="{Y(H)-14}" stroke="#06c"/>')
    text((x0+x1)/2,H+8,l,11,"#06c")
for z,l in [(274,"274 góra"),(231.47,"~233"),(190.73,"~193"),(150,"150 podział"),(121.5,"121,5 góra PC"),(76.5,"76,5 blat"),(37.35,"~39")]:
    hline(z,l)

w=int(2*M+W*S+100); h=int(2*M+H*S)
svg=f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">'+"".join(out)+'</svg>'
html=f'''<!doctype html><html lang="pl"><meta charset="utf-8"><title>Półki w pokoju – szkic roboczy</title>
<body style="font-family:sans-serif;background:#fff;margin:20px">
<h2>Półki w pokoju: szkic roboczy v2 (po odpowiedziach)</h2>
<p>Widok z przodu, wymiary w cm. Szare i przerywane linie to otoczenie, nie produkt. Kolor brązowy to płyta 18 mm, ciemniejsze prostokąty z uchwytem to drzwiczki.
Moduły: (1) kolumna dolna 0–150, (2) kolumna górna 150–274, (3) szafka pod wnęką 0–76,5, (4) część wisząca 55–286,5 × 150–274.</p>{svg}</body></html>'''
open(sys.argv[1],"w").write(html)
