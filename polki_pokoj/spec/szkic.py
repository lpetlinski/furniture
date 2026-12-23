# Szkic poglądowy półek w pokoju – faza analizy.
# Widok z przodu + przekrój boczny kolumny i szafki pod wnęką.
# Użycie: python3 szkic.py <wyjście.html|wyjście.svg>   (wymiary w cm)
# preview.png:  python3 szkic.py /tmp/p.svg && rsvg-convert -b white -z 1.5 /tmp/p.svg -o spec/preview.png
import sys
S=2.4; W=287; H=275; M=60
L0=3; BLENDA=3; R0=286.5; TOP=274;   # kolumna 3 cm od lewej ściany, w szczelinie blenda
T=1.8; NOZ=10; PODZ=160; P="#e8d2a8"
WNEKA_P=133.5          # prawa krawędź szafki pod wnęką (0,5 luzu do biurka na 134)
PRZEGRODY=[133.5,210]  # styki szafek wiszących 4a|4b|4c
out=[]
def X(x): return M+x*S
def Y(z): return M+40+(H-z)*S   # +40: miejsce na tytuł
def rect(x0,z0,x1,z1,fill,stroke="#333",sw=1,dash=None,op=1):
    d=f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<rect x="{X(x0):.1f}" y="{Y(z1):.1f}" width="{(x1-x0)*S:.1f}" height="{(z1-z0)*S:.1f}" fill="{fill}" fill-opacity="{op}" stroke="{stroke}" stroke-width="{sw}"{d}/>')
def text(x,z,t,size=11,color="#222",anchor="middle"):
    out.append(f'<text x="{X(x):.1f}" y="{Y(z):.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}" font-family="DejaVu Sans, sans-serif">{t}</text>')
def hline(z,label):
    out.append(f'<line x1="{X(W)+8}" y1="{Y(z):.1f}" x2="{X(W)+22}" y2="{Y(z):.1f}" stroke="#c00"/>')
    out.append(f'<text x="{X(W)+26}" y="{Y(z)+4:.1f}" font-size="10" fill="#c00" font-family="DejaVu Sans">{label}</text>')
def door(x0,z0,x1,z1,hinge):
    rect(x0+0.15,z0+0.15,x1-0.15,z1-0.15,"#c9a86a","#5a4220",1.2,op=0.55)
    hx = x1-4 if hinge=="L" else x0+4
    out.append(f'<line x1="{X(hx):.1f}" y1="{Y((z0+z1)/2+6):.1f}" x2="{X(hx):.1f}" y2="{Y((z0+z1)/2-6):.1f}" stroke="#222" stroke-width="3"/>')
def legs(x0,x1):
    for x in (x0+3,x1-5): rect(x,0,x+2,NOZ,"#777","#333")
def shelves(x0,x1,z_bottom,z_top,n):
    """n przedziałów równych w świetle między wieńcem dolnym (z_bottom) a górnym (z_top); zwraca listę (z0,z1) świateł."""
    clear=(z_top-z_bottom-2*T-(n-1)*T)/n
    z=z_bottom+T; out_=[]
    for i in range(n):
        out_.append((z,z+clear)); z+=clear
        if i<n-1: rect(x0,z,x1,z+T,P); z+=T
    return out_
def przedzialy(x0,x1,z_bottom,swiatla):
    """przedziały o zadanych światłach nad wieńcem dolnym (z_bottom); rysuje półki, zwraca (z0,z1) świateł."""
    z=z_bottom+T; out_=[]
    for i,c in enumerate(swiatla):
        out_.append((z,z+c)); z+=c
        if i<len(swiatla)-1: rect(x0,z,x1,z+T,P); z+=T
    return out_
GL_KOL=40; GL_W=32.3   # głębokość boków: kolumna (drukarka 31 w środku), szafki wiszące (półki 30)
K1=[34.5,34.5,37.5,34.5]  # światła modułu 1: segr., segr., drukarka, segr.

# ---------- otoczenie (nie produkt) ----------
rect(0,0,W,H,"#f4f4f4","#999",1,"6,4")
rect(-4,0,0,H,"#bbb","#999"); rect(W,0,W+4,H,"#bbb","#999")
text(W/2,-30,"narożniki z obu stron: blenda 3 przy lewej ścianie, luz 0,5 przy prawej; 1 cm pod sufitem; podłoga drewniana z ogrzewaniem",10,"#888")
rect(249,0,287,60,"#ddd","#888",1,"4,3"); text(268,30,"szafka",10,"#666"); text(268,22,"(istn.) 38",9,"#666")
rect(134,73.5,248,76.5,"#ccc","#888",1,"4,3"); rect(136,0,139,73.5,"#ccc","#888",1,"4,3"); rect(243,0,246,73.5,"#ccc","#888",1,"4,3")
text(191,60,"biurko 114 × 61, blat 76,5",10,"#666")
rect(134.5,103,191,139,"#bbb","#777",1,"4,3"); rect(191,103,247.5,139,"#bbb","#777",1,"4,3")
text(191,120,"2 × monitor 27&quot; (103–139)",10,"#555")
rect(63,76.5,113,121.5,"#9db4d0","#335",1); text(88,100,"PC 50×45",10); text(88,90,"tył ← → front",9)

# ---------- moduł 1: kolumna dolna (nóżki 10, segregatory, drzwiczki) ----------
legs(L0,55)
for a,b in [(L0,L0+T),(55-T,55)]: rect(a,NOZ,b,PODZ,P)
rect(L0+T,NOZ,55-T,NOZ+T,P); rect(L0+T,PODZ-T,55-T,PODZ,P)
k1=przedzialy(L0+T,55-T,NOZ,K1)
for i,(z0,z1) in enumerate(k1):
    if i==2:
        rect(27.75-21.25,z0,27.75+21.25,z0+16,"#9db4d0","#335",1)                 # drukarka 42,5 × 16
        rect(27.75-10,z0+16,27.75+10,z0+34,"#fff","#335",1,"3,2",0.6)           # taca z papierem (do 34)
        text(27.75,z0+5,f"drukarka {z1-z0:.1f}",9)
    else: text(27.75,(z0+z1)/2-3,f"segr. {z1-z0:.1f}",9)
zd=k1[1][1]+T/2  # styk drzwiczek na osi półki
SZ=0.4   # szczelina frontów 4 mm (standard): od blendy pełna, między frontami po 2 mm z każdej strony, dół/góra równo z korpusem
door(L0+SZ,NOZ,55-SZ/2,zd-SZ/2,"L"); door(L0+SZ,zd+SZ/2,55-SZ/2,PODZ-SZ/2,"L")
# ---------- moduł 2: kolumna górna (segregatory, drzwiczki) ----------
for a,b in [(L0,L0+T),(55-T,55)]: rect(a,PODZ,b,TOP,P)
rect(L0+T,PODZ,55-T,PODZ+T,P); rect(L0+T,TOP-T,55-T,TOP,P)
k2=shelves(L0+T,55-T,PODZ,TOP,3)
for z0,z1 in k2: text(27.75,(z0+z1)/2-3,f"segr. {z1-z0:.1f}",9)
door(L0+SZ,PODZ+SZ/2,55-SZ/2,TOP,"L")
rect(0,NOZ,BLENDA,TOP,"#b08850","#5a4220",1.2)   # blenda 3 cm przy lewej ścianie (w płaszczyźnie drzwiczek)
# ---------- moduł 3: szafka pod wnęką (nóżki, 3 szuflady) ----------
legs(55,WNEKA_P)
for a,b in [(55,55+T),(WNEKA_P-T,WNEKA_P)]: rect(a,NOZ,b,76.5,P)
rect(55+T,NOZ,WNEKA_P-T,NOZ+T,P); rect(55,76.5-T,WNEKA_P,76.5,P)
mid=(55+WNEKA_P)/2; hf=(76.5-T-NOZ-3*SZ)/3   # 3 równe fronty szuflad pod blatem: dół równo z korpusem, 4 mm między nimi i pod blatem
for i in range(3):
    z0=NOZ+i*(hf+SZ); z1=z0+hf
    rect(55+SZ/2,z0,WNEKA_P,z1,"#c9a86a","#5a4220",1.2,op=0.55)
    out.append(f'<line x1="{X(mid-8):.1f}" y1="{Y(z1-4):.1f}" x2="{X(mid+8):.1f}" y2="{Y(z1-4):.1f}" stroke="#222" stroke-width="3"/>')
    text(94.25,(z0+z1)/2-4,f"szuflada GTV AXIS PRO C (front {hf:.1f})",9)
# ---------- moduły 4a/4b/4c: trzy osobne szafki wiszące 160–274 ----------
# każda ma własne dwa boki (półki przykręcane wkrętami przez własny bok)
def wiszaca(x0,x1,n,opis,nazwa):
    rect(x0,PODZ,x1,PODZ+T,P); rect(x0,TOP-T,x1,TOP,P)
    rect(x0,PODZ+T,x0+T,TOP-T,P); rect(x1-T,PODZ+T,x1,TOP-T,P)
    for z0,z1 in shelves(x0+T,x1-T,PODZ,TOP,n): text((x0+x1)/2,(z0+z1)/2-3,f"{opis} {z1-z0:.1f}",9)
    text((x0+x1)/2,PODZ+4,f"{nazwa}: {x1-x0-2*T:.1f} w świetle",8,"#555")
xs=[55]+PRZEGRODY+[R0]
wiszaca(xs[0],xs[1],4,"książki","4a")
wiszaca(xs[1],xs[2],3,"pudła","4b")
wiszaca(xs[2],xs[3],3,"pudła","4c")

# ---------- wymiary ----------
for x0,x1,l in [(0,3,"3"),(3,55,"52"),(55,133.5,"78,5"),(134,248,"biurko 114"),(249,287,"38")]:
    out.append(f'<line x1="{X(x0)}" y1="{Y(0)+18}" x2="{X(x1)}" y2="{Y(0)+18}" stroke="#c00"/>')
    text((x0+x1)/2,-12,l,11,"#c00")
for x0,x1,l in [(55,133.5,"78,5"),(133.5,210,"76,5"),(210,286.5,"76,5")]:
    out.append(f'<line x1="{X(x0)}" y1="{Y(H)-14}" x2="{X(x1)}" y2="{Y(H)-14}" stroke="#06c"/>')
    text((x0+x1)/2,H+8,l,11,"#06c")
for z,l in [(274,"274 góra"),(PODZ,"160 podział"),(121.5,"121,5 góra PC"),(76.5,"76,5 blat"),(NOZ,"10 nóżki")]:
    hline(z,l)

# ---------- przekrój boczny (Y = odległość od ściany) ----------
OX=M+W*S+150
def PX(y): return OX+y*S*1.6
def PR(y0,z0,y1,z1,fill,stroke="#333",dash=None,op=1):
    d=f' stroke-dasharray="{dash}"' if dash else ''
    out.append(f'<rect x="{PX(y0):.1f}" y="{Y(z1):.1f}" width="{(y1-y0)*S*1.6:.1f}" height="{(z1-z0)*S:.1f}" fill="{fill}" fill-opacity="{op}" stroke="{stroke}"{d}/>')
def PT(y,z,t,size=10,color="#222",anchor="start"):
    out.append(f'<text x="{PX(y):.1f}" y="{Y(z):.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}" font-family="DejaVu Sans">{t}</text>')
PR(-4,0,0,H,"#bbb","#999")
PT(0,H+20,"przekrój boczny kolumny (ściana po lewej)",11)
PR(0,0,34,0.01,"#000")
PR(0,NOZ,GL_KOL,TOP,"#f3e6cc","#999",None,0.6)             # obrys boku (do ściany)
PR(2,NOZ,2.3,TOP,"#6a4","#363")                            # HDF cofnięty 2 cm
for z in [NOZ, PODZ-T, PODZ, TOP-T]+[z1 for _,z1 in k1[:-1]]+[z1 for _,z1 in k2[:-1]]:
    PR(2.3,z,GL_KOL,z+T,P)
PR(2.3,k1[2][0],33.3,k1[2][0]+16,"#9db4d0","#335")         # drukarka 31 głęb.
PR(33.3,k1[2][0]+10,41.3,k1[2][0]+11,"#9db4d0","#335",None,0.6)  # rozłożony podajnik (do ok. 39)
PR(GL_KOL,NOZ,GL_KOL+T,PODZ,"#c9a86a","#5a4220"); PR(GL_KOL,PODZ,GL_KOL+T,TOP,"#c9a86a","#5a4220")
PR(0,PODZ,GL_W,TOP,"none","#06c","4,3")                    # obrys szafek wiszących (za kolumną)
for y in (3,27): PR(y,0,y+1.5,NOZ,"#777")
for z in (NOZ+3,140,250):
    out.append(f'<line x1="{PX(1)}" y1="{Y(z)}" x2="{PX(1)}" y2="{Y(z+18)}" stroke="#d33" stroke-width="2" marker-end="url(#a)"/>')
PT(44,TOP-30,"szafki wiszące 32,3",9,"#06c"); PT(44,TOP-42,"(półki 30) — niebieski obrys",9,"#06c"); PT(44,TOP-54,"na zawieszkach, szyna w kanale",9,"#06c")
PT(44,TOP-6,"bok 40 do ściany",9); PT(44,TOP-18,"zasłania szczelinę",9)
PT(44,200,"HDF cofnięty 2 cm:",9); PT(44,188,"kanał powietrza",9); PT(44,176,"i kabli za plecami",9)
PT(44,NOZ+4,"nóżki 10, przód",9); PT(44,NOZ-6,"bez osłony",9)
PT(44,PODZ+3,"drzwi 1,8",9); PT(44,k1[2][0]+5,"drukarka 31 (39) w 37,7",9)
PT(0,-12,"0",9,"#c00"); PT(GL_KOL,-12,"40",9,"#c00","middle"); PT(GL_KOL+T,-24,"41,8",9,"#c00","middle")

out.append(f'<text x="{M}" y="24" font-size="16" font-weight="bold" font-family="DejaVu Sans">Półki w pokoju – widok z przodu i przekrój boczny kolumny (wymiary w cm)</text>')
out.append(f'<text x="{M}" y="42" font-size="10" fill="#666" font-family="DejaVu Sans">szare/przerywane = otoczenie (nie produkt) · brązowe = płyta 18 mm · drzwiczki z uchwytem · zielone = HDF</text>')
w=int(OX+300); h=int(2*M+H*S+100)
svg=(f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">'
     '<defs><marker id="a" markerWidth="8" markerHeight="8" refX="4" refY="4" orient="auto"><path d="M0,0 L8,4 L0,8 z" fill="#d33"/></marker></defs>'
     +"".join(out)+'</svg>')
html=f'''<!doctype html><html lang="pl"><meta charset="utf-8"><title>Półki w pokoju – szkic roboczy</title>
<body style="font-family:sans-serif;background:#fff;margin:20px">
<h2>Półki w pokoju: szkic roboczy v7</h2>
<p>Widok z przodu i przekrój boczny kolumny, wymiary w cm. Szare i przerywane linie to otoczenie, nie produkt. Kolor brązowy to płyta 18 mm, ciemniejsze prostokąty z uchwytem to drzwiczki, zielony to HDF.
Moduły: (1) kolumna dolna 10–160, (2) kolumna górna 160–274, (3) szafka pod wnęką 10–76,5, (4a, 4b, 4c) trzy szafki wiszące; blenda 3 cm przy lewej ścianie; 55–286,5 × 160–274.</p>{svg}</body></html>'''
open(sys.argv[1],"w").write(svg if sys.argv[1].endswith(".svg") else html)
