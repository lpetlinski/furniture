use <../libs/plyta.scad>
use <../libs/szuflada.scad>

// Szafa w wiatrołapie — wymiary w cm, patrz szafa_wiatrolap.md
//
// Układ osi:
//   Y = 0  — tylna ściana wnęki; front (strona wiatrołapu) w kierunku +Y, lico wnęki na Y = D.
//            Szafa jest wsunięta do końca wnęki (tyłem do tylnej ściany), przed frontami zostaje
//            ok. 41 cm wolnej wnęki.
//   X      — obserwator stojący w wiatrołapie i patrzący na szafę widzi "prawo" w kierunku -X
//            (patrz .ai/lessons/openscad-x-lewo-prawo-kamera.md). Dlatego sekcja LEWA ma
//            NAJWYŻSZE X, a sekcja PRAWA — najniższe. Sekcje numerujemy od lewej: s = 0, 1, 2.
//   Z = 0  — podłoga.

W = 166.4;          // szerokość wnęki
D = 101;            // głębokość wnęki
H = 276.2;          // wysokość wnęki (sufit)

T  = 1.8;           // płyta korpusu 18 mm
TB = 0.3;           // HDF tyłu 3 mm
TF = 1.8;           // fronty: MDF lakierowany 18 mm
MAT_FRONT = "MDF lakierowany 18 mm";   // fronty i blendy boczne: krawędzie lakierowane, bez okleiny

// Okleina (AGENTS.md, "Standardy okleiny"): w korpusie przednie krawędzie boków, wieńców, półek i przegrody
// (widoczne po otwarciu frontów), w wieńcach też oba końce (pkt 7); poza tym bez okleiny krawędzie przy ścianach,
// przy HDF i przy innych płytach.
// Wiatrołap = strefa mokra: dolne krawędzie płyt stojących na płytkach (cokół) oklejone.
ZAK = 0.75 * T;     // zakładka HDF na boki/wieńce (do przybicia, bez wystawania poza obrys)

GL_SZAFY = 60;                  // głębokość szafy z frontem
D_KORP = GL_SZAFY - TF - TB;    // głębokość płyt korpusu (tył HDF doklejony od zewnątrz — reguła 9)
Y_FRONT = TB + D_KORP;          // tylna płaszczyzna frontów (fronty nakładane na korpus)

BLENDA = 3;                     // blendy boczne 3 cm przy obu ścianach (ustalone z wykonawcą); bez blendy górnej
LUZ_SUFIT = 0.5;                // luz montażowy między górą szafy (korpus, fronty, blendy) a sufitem
SZ_KOL = (W - 2*BLENDA) / 3;    // szerokość jednej kolumny frontów (3 równe sekcje, ok. 53,5)
SZ_SWIATLO = SZ_KOL - 2*T;      // światło sekcji między bokami

H_COKOL = 8;                    // cokół widoczny, z wentylacją
Z_PODZIAL = 205;                // podział korpusu: moduł dolny 0–205, nadstawka 205–Z_GORA
Z_GORA = H - LUZ_SUFIT;         // góra nadstawki, frontów i blend: dosunięta do sufitu z luzem 0,5
Z_SZUFLADY = 50;                // górna krawędź pasa szuflad (2 szuflady)
Z_SZUFLADA_SRODEK = H_COKOL + (Z_SZUFLADY - H_COKOL) / 2;   // podział frontów szuflad (2 × 21)

Z_DRAZEK = 165;                 // oś drążka (wspólna część wieszakowa: sekcje lewa + środkowa)
Z_POLKA_DRAZEK = 180;           // półka nad drążkiem (górna płaszczyzna); 205 = wieniec modułu dolnego
POLKI_PRAWA = [80, 105, 130, 155, 180];  // półki prawej sekcji nad półką stałą 50 (bez szuflad wewnętrznych)
Z_POLKA_GORNA = 240;            // półka w nadstawce (wszystkie sekcje)

LUSTRO = [33, 128];             // szer × wys lustra na środkowych drzwiach
Z_LUSTRO = 62;                  // dolna krawędź lustra
GL_LUSTRA = 0.4;                // lustro 4 mm wpuszczone w kieszeń frontu

function x_kol(s) = W - BLENDA - (s + 1) * SZ_KOL;   // lewa krawędź (niższe X) kolumny frontów s (0 = lewa)

// Sekcje lewa i środkowa to JEDEN korpus wieszakowy (moduł dolny i nadstawka), bez przegrody
// powyżej półki 50; sekcja prawa — osobny korpus. Fronty zostają w 3 kolumnach.
X_WIESZ = x_kol(1);             // korpus wieszakowy: od X_WIESZ do W - BLENDA
SZ_WIESZ = 2 * SZ_KOL;
X_SRODEK = x_kol(0);            // oś przegrody szuflad = styk frontów sekcji lewej i środkowej

// światło między bokiem a przegrodą dla szuflad sekcji s: [x początku, szerokość]
function swiatlo_szuflad(s) =
    s == 0 ? [X_SRODEK + T/2, SZ_KOL - 1.5*T] :
    s == 1 ? [X_WIESZ + T,    SZ_KOL - 1.5*T] :
             [x_kol(2) + T,   SZ_SWIATLO];

// Szuflady na buty: klasa standard (wiatrołap), GTV AXIS PRO bez relingów (libs/szuflady.md), 2 w pionie w pasie
// od wieńca dolnego (H_COKOL + T) do półki 50, bez półki między nimi. Miejsce dla każdej = połowa pasa (19,2),
// więc najwyższa mieszcząca się wysokość to B (bok 120 mm, min. 147 mm w pionie wg GTV; C wymaga 198).
// NL — największa w głębokości korpusu (57,9 → 55, AXIS PRO: NL + 10 mm).
SZ_SYSTEM = "axis";
SZ_PODZIALKA = (Z_SZUFLADY - T - (H_COKOL + T)) / 2;     // odstęp prowadnic dwóch szuflad
SZ_WYS = szuflada_max_wys(SZ_SYSTEM, SZ_PODZIALKA);      // -> "B"
SZ_NL = szuflada_nl(SZ_SYSTEM, D_KORP, h = SZ_WYS);      // -> 55
SZ_Z = [H_COKOL + T, H_COKOL + T + SZ_PODZIALKA];        // góra płyty pod szufladą / prowadnica górnej szuflady

POKAZ_OTOCZENIE = true;   // false = sam mebel, bez ścian/sufitu/podłogi (renderowanie: -D POKAZ_OTOCZENIE=false)
POKAZ_FRONTY = true;      // false = bez frontów i szuflad, widać wnętrza (renderowanie: -D POKAZ_FRONTY=false)

if (POKAZ_OTOCZENIE) sciany();

color("DimGray") cokol();
color("Silver")  nozki();
color("BurlyWood") korpus_dolny();
color("Wheat")     wnetrze_wieszakowe();
color("Wheat")     polki_prawe();
color("Silver")    drazek();
color("Tan")       nadstawki();
color("Wheat")     polki_nadstawek();
color("Linen")     blendy();
if (POKAZ_FRONTY) {
    for (s = [0 : 2]) {
        szuflady(s);
        color("Linen")      fronty(s);
    }
    color("DarkGoldenrod") uchwyty_drzwi();
    color("DarkGoldenrod") uchwyty_szuflad();
    lustro();
}

// === Ograniczenia otoczenia (nie produkt) ===

module sciany() {
    g = 10;
    color([0.7, 0.7, 0.7, 0.35]) {
        // ściana tylna wnęki
        translate([-g, -g, 0]) cube([W + 2*g, g, H]);
        // ściany boczne wnęki
        translate([-g, 0, 0]) cube([g, D, H]);
        translate([W, 0, 0])  cube([g, D, H]);
    }
    // sufit (276,2) — zaznaczony tylko obrysem na górze ścian, żeby nie zasłaniał rzutu z góry
    color([0.5, 0.5, 0.5, 0.6]) {
        translate([-g, -g, H]) cube([W + 2*g, g, 1]);
        translate([-g, 0, H])  cube([g, D, 1]);
        translate([W, 0, H])   cube([g, D, 1]);
    }
    // podłoga: beżowe płytki drewnopodobne (wnęka + kawałek wiatrołapu)
    color([0.85, 0.77, 0.62, 0.6]) translate([-g, -g, -1]) cube([W + 2*g, D + g + 60, 1]);
}

// === Podstawa: nóżki kuchenne regulowane + cokół frontowy z wentylacją (płyta 18 mm na kant) ===
// Korpusy dolne stoją na nóżkach kuchennych (bez ramy cokołu pod spodem); od frontu zasłania je
// tylko listwa cokołu, przypinana do nóżek klipsami.

COKOL_COFN = 4;                             // lico cokołu cofnięte względem lica korpusu
NOZKA_FI = 3;                               // stopa/trzon nóżki (poglądowo)
NOZKA_OD_KRAW = 5;                          // oś nóżki od krawędzi korpusu (w X i Y)

module cokol() {
    // od ściany do ściany (także pod blendami bocznymi); końce przy ścianach bez okleiny
    y_przod = Y_FRONT - COKOL_COFN - T;
    difference() {
        plyta([W, T, H_COKOL], [0, y_przod, 0], okleina = ["-Z"], nazwa = "cokół – listwa frontowa");
        n = 12;
        for (i = [0 : n - 1])
            translate([(i + 0.5) * W / n - 3.5, y_przod - 0.1, 2.75]) cube([7, T + 0.2, 2.5]);
    }
}

// osie X nóżek: narożniki obu korpusów dolnych + para pod przegrodą korpusu wieszakowego (rozpiętość ok. 107)
function nozki_x() = [x_kol(2) + NOZKA_OD_KRAW, X_WIESZ - NOZKA_OD_KRAW,
                      X_WIESZ + NOZKA_OD_KRAW, X_SRODEK, W - BLENDA - NOZKA_OD_KRAW];

module nozki() {
    // tylne bliżej ściany, przednie za listwą cokołu (klipsy cokołu na przednich nóżkach)
    ys = [TB + NOZKA_OD_KRAW, Y_FRONT - COKOL_COFN - T - NOZKA_FI];
    for (x = nozki_x(), y = ys)
        translate([x, y, 0]) cylinder(d = NOZKA_FI, h = H_COKOL, $fn = 24);
    echo("OKUCIE", "nóżki kuchenne", str("regulowane, zakres obejmujący ", H_COKOL, " cm, z klipsami cokołu"),
         len(nozki_x()) * len(ys));
}

// === Korpusy ===

// Skrzynka korpusu: wieniec dolny i górny na całą szerokość i głębokość, boki stoją na wieńcu dolnym,
// tył HDF doklejony od zewnątrz z zakładką ZAK na boki i wieńce.
// Checklista: wieniec dolny, wieniec górny, bok lewy, bok prawy, tył HDF (przód = fronty).
module skrzynka_korpusu(x0, szer, z0, z1) {
    wys_boku = z1 - z0 - 2*T;
    // wieńce: przód widoczny po otwarciu frontów, więc oklejone też oba końce (AGENTS.md, okleina pkt 7); tył bez
    // okleiny — wierzch wieńca górnego zasłania nadstawka albo jest 0,5 pod sufitem (niewidoczny), a HDF zachodzi
    // na tylne krawędzie. Boki stoją przy blendach/ścianach albo przy sąsiednim korpusie, więc tylko przód oklejony.
    plyta([szer, D_KORP, T], [x0, TB, z0], okleina = ["+Y", "+X", "-X"], nazwa = "wieniec dolny");     // wieniec dolny
    plyta([szer, D_KORP, T], [x0, TB, z1 - T], okleina = ["+Y", "+X", "-X"], nazwa = "wieniec górny"); // wieniec górny
    plyta([T, D_KORP, wys_boku], [x0, TB, z0 + T], okleina = ["+Y"], nazwa = "bok");                   // bok
    plyta([T, D_KORP, wys_boku], [x0 + szer - T, TB, z0 + T], okleina = ["+Y"], nazwa = "bok");        // bok
    plyta([szer - 2*T + 2*ZAK, TB, wys_boku + 2*ZAK], [x0 + T - ZAK, 0, z0 + T - ZAK], nazwa = "tył HDF");   // tył HDF
}

// moduł dolny 8–205 (górny wieniec = "półka 205"), stoi na nóżkach kuchennych (cokół tylko od frontu):
// korpus wieszakowy (sekcje lewa + środkowa) i korpus sekcji prawej
module korpus_dolny() {
    skrzynka_korpusu(X_WIESZ, SZ_WIESZ, H_COKOL, Z_PODZIAL);
    skrzynka_korpusu(x_kol(2), SZ_KOL, H_COKOL, Z_PODZIAL);
}

// nadstawki 205–275,7 (osobne korpusy — łatwiejszy montaż i wnoszenie; jednolity korpus 265,2 × 58 zmieściłby
// się przy stawianiu pod sufitem 276,2 tylko z ok. 5 cm zapasu, patrz szafa_wiatrolap.md pkt 1):
// wieszakowa (sekcje lewa + środkowa, bez przegrody) i prawa
module nadstawki() {
    skrzynka_korpusu(X_WIESZ, SZ_WIESZ, Z_PODZIAL, Z_GORA);
    skrzynka_korpusu(x_kol(2), SZ_KOL, Z_PODZIAL, Z_GORA);
}

// blendy boczne 3 cm (MDF lakierowany jak fronty, w płaszczyźnie frontów): od dołu szafy (równo z dołem
// korpusu i frontów szuflad, nad cofniętym cokołem) do góry szafy (0,5 pod sufitem, równo z frontami) — maskują
// nierówności ścian i pozwalają drzwiom przy ścianach otworzyć się szerzej. Blendy górnej nie ma (2026-12-28):
// szafa jest dosunięta do sufitu.
module blendy() {
    plyta([BLENDA, TF, Z_GORA - H_COKOL], [0, Y_FRONT, H_COKOL], okleina = "brak", material = MAT_FRONT, nazwa = "blenda boczna");
    plyta([BLENDA, TF, Z_GORA - H_COKOL], [W - BLENDA, Y_FRONT, H_COKOL], okleina = "brak", material = MAT_FRONT, nazwa = "blenda boczna");
}

// Wnętrze korpusu wieszakowego: półka 50 nad szufladami i półka 180 nad drążkiem na całą szerokość
// (ok. 103,3), przegroda środkowa tylko w strefie szuflad (8–50, do niej mocowane są prowadnice).
// Powyżej półki 50 brak przegród (ustalone z wykonawcą).
module wnetrze_wieszakowe() {
    x = X_WIESZ + T;
    szer = SZ_WIESZ - 2*T;
    plyta([szer, D_KORP, T], [x, TB, Z_SZUFLADY - T], okleina = ["+Y"], nazwa = "półka");                // półka 50
    plyta([szer, D_KORP, T], [x, TB, Z_POLKA_DRAZEK - T], okleina = ["+Y"], nazwa = "półka");            // półka 180
    plyta([T, D_KORP, Z_SZUFLADY - T - (H_COKOL + T)], [X_SRODEK - T/2, TB, H_COKOL + T], okleina = ["+Y"],
          nazwa = "przegroda szuflad");   // przegroda szuflad
}

// sekcja prawa: półka stała nad szufladami (50) i półki nad nią
module polki_prawe() {
    for (z = concat([Z_SZUFLADY], POLKI_PRAWA))
        plyta([SZ_SWIATLO, D_KORP, T], [x_kol(2) + T, TB, z - T], okleina = ["+Y"], nazwa = "półka");
}

module polki_nadstawek() {
    plyta([SZ_WIESZ - 2*T, D_KORP, T], [X_WIESZ + T, TB, Z_POLKA_GORNA - T], okleina = ["+Y"], nazwa = "półka");
    plyta([SZ_SWIATLO, D_KORP, T], [x_kol(2) + T, TB, Z_POLKA_GORNA - T], okleina = ["+Y"], nazwa = "półka");
}

// drążek na ubrania (okucie, nie formatka) — stalowy owalny 30 × 15, na całą szerokość korpusu
// wieszakowego (ok. 103,3), bez wspornika środkowego (półka 180 nie ma podparcia w środku)
module drazek() {
    translate([X_WIESZ + T, TB + D_KORP / 2, Z_DRAZEK])
        rotate([0, 90, 0]) cylinder(d = 2.5, h = SZ_WIESZ - 2*T, $fn = 24);
}

// === Fronty (nakładane, 3 kolumny × 3 pasy, frez-ramka 3–5 mm) ===
// Szczeliny wg standardu (libs/plyta.scad, front_zakres): 4 mm między frontami (po 2 mm z każdej strony)
// i pełne 4 mm od blend bocznych; dół frontu szuflady dolnej równo z korpusem (pod nim cofnięty cokół — "wolna"),
// góra drzwi górnych równo z korpusem ("wolna"), czyli 5 mm pod sufitem (luz LUZ_SUFIT ≥ szczelina 4 mm).

// sąsiad kolumny s od strony niskiego X i wysokiego X (kolumna 0 = lewa, przy wysokim X)
function sasiedzi_kol(s) = [s == 2 ? "blenda" : "front", s == 0 ? "blenda" : "front"];

module fronty(s) {
    sx = sasiedzi_kol(s);
    zx = front_zakres(x_kol(s), x_kol(s) + SZ_KOL, sx[0], sx[1]);
    x = zx[0];
    szer = zx[1];
    // pasy: [dół, góra, odsunięcie frezu, sąsiad pod, sąsiad nad]
    pasy = [[H_COKOL, Z_SZUFLADA_SRODEK, 4.5, "wolna", "front"],     // szuflada dolna
            [Z_SZUFLADA_SRODEK, Z_SZUFLADY, 4.5, "front", "front"],  // szuflada górna
            [Z_SZUFLADY, Z_PODZIAL, 7, "front", "front"],            // drzwi środkowe
            [Z_PODZIAL, Z_GORA, 7, "front", "wolna"]];               // drzwi górne (do góry korpusu, 0,5 pod sufitem)
    nazwy = ["front szuflady", "front szuflady", "drzwi", "drzwi górne"];
    for (i = [0 : len(pasy) - 1]) {
        p = pasy[i];
        zz = front_zakres(p[0], p[1], p[3], p[4]);
        z0 = zz[0];
        h = zz[1];
        if (s == 1 && p[0] == Z_SZUFLADY) {
            // środkowe drzwi z lustrem: kieszeń na lustro w obrębie ramki frezu
            difference() {
                front_frezowany([szer, TF, h], [x, Y_FRONT, z0], ramka = p[2], podwojny = false,
                                okleina = "brak", material = MAT_FRONT, nazwa = "drzwi z lustrem");
                translate([x_kol(s) + (SZ_KOL - LUSTRO[0]) / 2, Y_FRONT + TF - GL_LUSTRA, Z_LUSTRO])
                    cube([LUSTRO[0], GL_LUSTRA + 0.1, LUSTRO[1]]);
            }
        } else {
            front_frezowany([szer, TF, h], [x, Y_FRONT, z0], ramka = p[2], podwojny = false,
                            okleina = "brak", material = MAT_FRONT, nazwa = nazwy[i]);
        }
    }
}

// lustro 4 mm z folią bezpieczną, wpuszczone w kieszeń środkowych drzwi (szkło, nie formatka)
module lustro() {
    color([0.75, 0.88, 0.95])
        translate([x_kol(1) + (SZ_KOL - LUSTRO[0]) / 2, Y_FRONT + TF - GL_LUSTRA, Z_LUSTRO])
            cube([LUSTRO[0], GL_LUSTRA, LUSTRO[1]]);
}

// === Szuflady (2 na sekcję, między bokiem a bokiem/przegrodą): GTV AXIS PRO, libs/szuflada.scad ===
// Boki stalowe, z płyty 16 mm dno (bez okleiny) i tył (oklejona górna krawędź); okucia w logu jako "OKUCIE".
// Front zewnętrzny jest w fronty(), uchwyty w uchwyty_szuflad() (cichy domyk).
module szuflady(s) {
    sw = swiatlo_szuflad(s);
    nazwy = ["lewa", "środkowa", "prawa"];
    for (i = [0 : 1])
        translate([sw[0], Y_FRONT, SZ_Z[i]])
            szuflada(SZ_SYSTEM, lw = sw[1], nl = SZ_NL, h = SZ_WYS, gl = D_KORP,
                     nazwa = str("szuflada ", i == 0 ? "dolna " : "górna ", nazwy[s]), kolor = "SandyBrown");
}

// === Uchwyty drzwi (okucia, nie formatki) ===
// Normalne uchwyty pionowe ok. 16 cm (rozstaw 128 mm), 4 cm od krawędzi po stronie otwierania:
// drzwi lewe mają zawiasy z lewej (wysokie X), więc uchwyt przy niskim X; środkowe i prawe — odwrotnie.
// Wysokości: drzwi środkowego pasa 100–116, drzwi górne przy dolnej krawędzi 210–226 (do ustalenia z wykonawcą).
module uchwyty_drzwi() {
    dl = 16;
    for (s = [0 : 2], z0 = [100, Z_PODZIAL + 5]) {
        x = s == 0 ? x_kol(s) + 4 : x_kol(s) + SZ_KOL - 4;
        translate([x - 0.6, Y_FRONT + TF, z0]) cube([1.2, 3, dl]);
    }
}

// Uchwyty szuflad: te same co w drzwiach (ok. 16 cm, rozstaw 128 mm), poziomo, na środku frontu
// (w polu wewnątrz ramki frezu)
module uchwyty_szuflad() {
    dl = 16;
    for (s = [0 : 2], z = [(H_COKOL + Z_SZUFLADA_SRODEK) / 2, (Z_SZUFLADA_SRODEK + Z_SZUFLADY) / 2])
        translate([x_kol(s) + (SZ_KOL - dl) / 2, Y_FRONT + TF, z - 0.6]) cube([dl, 3, 1.2]);
}
