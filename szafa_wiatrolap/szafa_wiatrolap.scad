use <../libs/plyta.scad>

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

W = 167;            // szerokość wnęki
D = 101;            // głębokość wnęki
H = 275;            // wysokość wnęki (sufit)

T  = 1.8;           // płyta korpusu 18 mm
TB = 0.3;           // HDF tyłu 3 mm
TF = 1.8;           // fronty: MDF lakierowany 18 mm
TS = 1.6;           // boki i przody/tyły skrzynek szuflad: płyta 16 mm
ZAK = 0.75 * T;     // zakładka HDF na boki/wieńce (do przybicia, bez wystawania poza obrys)

GL_SZAFY = 60;                  // głębokość szafy z frontem
D_KORP = GL_SZAFY - TF - TB;    // głębokość płyt korpusu (tył HDF doklejony od zewnątrz — reguła 9)
Y_FRONT = TB + D_KORP;          // tylna płaszczyzna frontów (fronty nakładane na korpus)

LUZ = 0.5;                      // szczelina montażowa przy ścianach bocznych i pod sufitem (do ustalenia z wykonawcą)
SZ_KOL = (W - 2*LUZ) / 3;       // szerokość jednego korpusu/kolumny (3 równe sekcje)
SZ_SWIATLO = SZ_KOL - 2*T;      // światło sekcji między bokami

H_COKOL = 8;                    // cokół widoczny, z wentylacją
Z_PODZIAL = 205;                // podział korpusu: moduł dolny 0–205, nadstawka 205–(H-LUZ)
Z_GORA = H - LUZ;               // góra nadstawki
Z_SZUFLADY = 50;                // górna krawędź pasa szuflad (2 szuflady)
Z_SZUFLADA_SRODEK = H_COKOL + (Z_SZUFLADY - H_COKOL) / 2;   // podział frontów szuflad (2 × 21)
SZCZ = 0.3;                     // szczelina między frontami

Z_DRAZEK = 165;                 // oś drążka (wspólna część wieszakowa: sekcje lewa + środkowa)
Z_POLKA_DRAZEK = 180;           // półka nad drążkiem (górna płaszczyzna); 205 = wieniec modułu dolnego
POLKI_PRAWA = [80, 105, 130, 155, 180];  // półki prawej sekcji (do potwierdzenia z wykonawcą)
Z_POLKA_GORNA = 240;            // półka w nadstawce (wszystkie sekcje)

LUSTRO = [33, 128];             // szer × wys lustra na środkowych drzwiach
Z_LUSTRO = 62;                  // dolna krawędź lustra
GL_LUSTRA = 0.4;                // lustro 4 mm wpuszczone w kieszeń frontu

function x_kol(s) = W - LUZ - (s + 1) * SZ_KOL;   // lewa krawędź (niższe X) kolumny frontów s (0 = lewa)

// Moduł dolny: sekcje lewa i środkowa to JEDEN korpus wieszakowy (wspólna przestrzeń na kurtki,
// bez przegrody w strefie 50–180), sekcja prawa — osobny korpus. Nadstawki: 3 osobne, jak fronty.
X_WIESZ = x_kol(1);             // korpus wieszakowy: od X_WIESZ do W - LUZ
SZ_WIESZ = 2 * SZ_KOL;
X_SRODEK = x_kol(0);            // oś przegród środkowych = styk frontów sekcji lewej i środkowej

// światło między bokiem a przegrodą dla szuflad sekcji s: [x początku, szerokość]
function swiatlo_szuflad(s) =
    s == 0 ? [X_SRODEK + T/2, SZ_KOL - 1.5*T] :
    s == 1 ? [X_WIESZ + T,    SZ_KOL - 1.5*T] :
             [x_kol(2) + T,   SZ_SWIATLO];

POKAZ_OTOCZENIE = true;   // false = sam mebel, bez ścian/sufitu/podłogi (renderowanie: -D POKAZ_OTOCZENIE=false)
POKAZ_FRONTY = true;      // false = bez frontów i szuflad, widać wnętrza (renderowanie: -D POKAZ_FRONTY=false)

if (POKAZ_OTOCZENIE) sciany();

color("DimGray") cokol();
color("BurlyWood") korpus_dolny();
color("Wheat")     wnetrze_wieszakowe();
color("Wheat")     polki_prawe();
color("Silver")    drazek();
for (s = [0 : 2]) {
    color("Tan")   nadstawka(s);
    color("Wheat") polka_nadstawki(s);
}
if (POKAZ_FRONTY) {
    for (s = [0 : 2]) {
        color("SandyBrown") szuflady_skrzynki(s);
        color("Linen")      fronty(s);
    }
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
    // sufit (275) — zaznaczony tylko obrysem na górze ścian, żeby nie zasłaniał rzutu z góry
    color([0.5, 0.5, 0.5, 0.6]) {
        translate([-g, -g, H]) cube([W + 2*g, g, 1]);
        translate([-g, 0, H])  cube([g, D, 1]);
        translate([W, 0, H])   cube([g, D, 1]);
    }
    // podłoga: beżowe płytki drewnopodobne (wnęka + kawałek wiatrołapu)
    color([0.85, 0.77, 0.62, 0.6]) translate([-g, -g, -1]) cube([W + 2*g, D + g + 60, 1]);
}

// === Cokół: listwa frontowa z wentylacją + listwa tylna + poprzeczki (płyta 18 mm na kant) ===

module cokol() {
    szer = W - 2*LUZ;
    wsuniecie = 4;                          // lico cokołu cofnięte względem korpusu
    y_przod = Y_FRONT - wsuniecie - T;
    // listwa frontowa ze szczelinami wentylacyjnymi
    difference() {
        plyta([szer, T, H_COKOL], [LUZ, y_przod, 0]);
        n = 12;
        for (i = [0 : n - 1])
            translate([LUZ + (i + 0.5) * szer / n - 3.5, y_przod - 0.1, 2.75]) cube([7, T + 0.2, 2.5]);
    }
    // listwa tylna
    plyta([szer, T, H_COKOL], [LUZ, TB, 0]);
    // poprzeczki pod bokami korpusów dolnych i pod przegrodą środkową korpusu wieszakowego
    for (x = [LUZ, X_WIESZ - T, X_WIESZ, X_SRODEK - T/2, W - LUZ - T])
        plyta([T, y_przod - TB - T, H_COKOL], [x, TB + T, 0]);
}

// === Korpusy ===

// Skrzynka korpusu: wieniec dolny i górny na całą szerokość i głębokość, boki stoją na wieńcu dolnym,
// tył HDF doklejony od zewnątrz z zakładką ZAK na boki i wieńce.
// Checklista: wieniec dolny, wieniec górny, bok lewy, bok prawy, tył HDF (przód = fronty).
module skrzynka_korpusu(x0, szer, z0, z1) {
    wys_boku = z1 - z0 - 2*T;
    plyta([szer, D_KORP, T], [x0, TB, z0]);                         // wieniec dolny
    plyta([szer, D_KORP, T], [x0, TB, z1 - T]);                     // wieniec górny
    plyta([T, D_KORP, wys_boku], [x0, TB, z0 + T]);                 // bok
    plyta([T, D_KORP, wys_boku], [x0 + szer - T, TB, z0 + T]);      // bok
    plyta([szer - 2*T + 2*ZAK, TB, wys_boku + 2*ZAK], [x0 + T - ZAK, 0, z0 + T - ZAK]);   // tył HDF
}

// moduł dolny 8–205 (górny wieniec = "półka 205"), stoi na cokole:
// korpus wieszakowy (sekcje lewa + środkowa) i korpus sekcji prawej
module korpus_dolny() {
    skrzynka_korpusu(X_WIESZ, SZ_WIESZ, H_COKOL, Z_PODZIAL);
    skrzynka_korpusu(x_kol(2), SZ_KOL, H_COKOL, Z_PODZIAL);
}

// nadstawka 205–274,5 (osobny korpus, bo korpusu 273 × 58 nie da się postawić pod sufitem 275)
module nadstawka(s) {
    skrzynka_korpusu(x_kol(s), SZ_KOL, Z_PODZIAL, Z_GORA);
}

// Wnętrze korpusu wieszakowego: półka 50 nad szufladami i półka 180 nad drążkiem na całą szerokość
// (ok. 107), przegroda środkowa tylko w strefie szuflad (8–50, do niej mocowane są prowadnice)
// i między półką 180 a wieńcem 205 — łączy obie płyty w sztywną "belkę", która nie ugina się na
// rozpiętości 107 i przenosi styk nadstawek. Strefa wieszaków 50–180 jest wspólna, bez przegrody.
module wnetrze_wieszakowe() {
    x = X_WIESZ + T;
    szer = SZ_WIESZ - 2*T;
    plyta([szer, D_KORP, T], [x, TB, Z_SZUFLADY - T]);                                  // półka 50
    plyta([szer, D_KORP, T], [x, TB, Z_POLKA_DRAZEK - T]);                              // półka 180
    plyta([T, D_KORP, Z_SZUFLADY - T - (H_COKOL + T)], [X_SRODEK - T/2, TB, H_COKOL + T]);   // przegroda szuflad
    plyta([T, D_KORP, Z_PODZIAL - T - Z_POLKA_DRAZEK], [X_SRODEK - T/2, TB, Z_POLKA_DRAZEK]); // przegroda nad półką 180
}

// półki sekcji prawej: stała nad szufladami (50) i półki co ok. 25
module polki_prawe() {
    for (z = concat([Z_SZUFLADY], POLKI_PRAWA))
        plyta([SZ_SWIATLO, D_KORP, T], [x_kol(2) + T, TB, z - T]);
}

module polka_nadstawki(s) {
    plyta([SZ_SWIATLO, D_KORP, T], [x_kol(s) + T, TB, Z_POLKA_GORNA - T]);
}

// drążek na ubrania (okucie, nie formatka) — owalny/Ø2,5 stalowy, na całą szerokość korpusu
// wieszakowego, ze środkowym wspornikiem przykręconym do półki 180 (pod przegrodą)
module drazek() {
    szer = SZ_WIESZ - 2*T;
    y = TB + D_KORP / 2;
    translate([X_WIESZ + T, y, Z_DRAZEK]) rotate([0, 90, 0]) cylinder(d = 2.5, h = szer, $fn = 24);
    translate([X_SRODEK - 1, y - 1, Z_DRAZEK]) cube([2, 2, Z_POLKA_DRAZEK - T - Z_DRAZEK]);   // wspornik środkowy
}

// === Fronty (nakładane, 3 kolumny × 3 pasy, frez-ramka 3–5 mm) ===

module fronty(s) {
    x = x_kol(s) + SZCZ / 2;
    szer = SZ_KOL - SZCZ;
    // pasy: [dół, góra, odsunięcie frezu]
    pasy = [[H_COKOL, Z_SZUFLADA_SRODEK, 4.5],     // szuflada dolna
            [Z_SZUFLADA_SRODEK, Z_SZUFLADY, 4.5],  // szuflada górna
            [Z_SZUFLADY, Z_PODZIAL, 7],            // drzwi środkowe
            [Z_PODZIAL, Z_GORA, 7]];               // drzwi górne
    for (p = pasy) {
        z0 = p[0] + SZCZ / 2;
        h = p[1] - p[0] - SZCZ;
        if (s == 1 && p[0] == Z_SZUFLADY) {
            // środkowe drzwi z lustrem: kieszeń na lustro w obrębie ramki frezu
            difference() {
                front_frezowany([szer, TF, h], [x, Y_FRONT, z0], ramka = p[2], podwojny = false);
                translate([x_kol(s) + (SZ_KOL - LUSTRO[0]) / 2, Y_FRONT + TF - GL_LUSTRA, Z_LUSTRO])
                    cube([LUSTRO[0], GL_LUSTRA + 0.1, LUSTRO[1]]);
            }
        } else {
            front_frezowany([szer, TF, h], [x, Y_FRONT, z0], ramka = p[2], podwojny = false);
        }
    }
}

// lustro 4 mm z folią bezpieczną, wpuszczone w kieszeń środkowych drzwi (szkło, nie formatka)
module lustro() {
    color([0.75, 0.88, 0.95])
        translate([x_kol(1) + (SZ_KOL - LUSTRO[0]) / 2, Y_FRONT + TF - GL_LUSTRA, Z_LUSTRO])
            cube([LUSTRO[0], GL_LUSTRA, LUSTRO[1]]);
}

// === Skrzynki szuflad (2 na sekcję, między bokiem a bokiem/przegrodą, prowadnice pełnego wysuwu 1,3 cm z każdej strony) ===
// Checklista skrzynki: dno HDF, bok lewy, bok prawy, przód, tył (front zewnętrzny jest w fronty()).

module szuflady_skrzynki(s) {
    prowadnica = 1.3;
    sw = swiatlo_szuflad(s);
    szer = sw[1] - 2*prowadnica;
    gl = 50;                    // prowadnice 500 mm
    wys = 15;
    x = sw[0] + prowadnica;
    for (z0 = [H_COKOL + T + 1, Z_SZUFLADA_SRODEK + 1.5])
        skrzynka_szuflady(x, Y_FRONT - gl, z0, szer, gl, wys);
}

module skrzynka_szuflady(x, y, z, szer, gl, wys) {
    plyta([szer, gl, TB], [x, y, z]);                                       // dno HDF
    plyta([TS, gl, wys], [x, y, z + TB]);                                   // bok
    plyta([TS, gl, wys], [x + szer - TS, y, z + TB]);                       // bok
    plyta([szer - 2*TS, TS, wys], [x + TS, y, z + TB]);                     // tył
    plyta([szer - 2*TS, TS, wys], [x + TS, y + gl - TS, z + TB]);           // przód
}
