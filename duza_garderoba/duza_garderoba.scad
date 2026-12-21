use <../libs/plyta.scad>

// Dwie ściany garderoby (specyfikacja: duza_garderoba.md):
//  A (z kominem) w X = 0..310: regał przy kominie, biurko z półkami między kominem a ścianką kolankową,
//  B (szafy) przesunięta o 400 w X: szafa z wieszakami pod skosem i szafa z półkami.
// Front (strona pokoju) w -Y, więc obserwator w pokoju ma +X po prawej; krawędź od strony pokoju to "-Y".
POKAZ_OTOCZENIE = true;   // false = sam mebel, bez ścian/sufitu (renderowanie: -D POKAZ_OTOCZENIE=false)
POKAZ_FRONTY = true;      // false = bez drzwi i frontów szuflad szafy z wieszakami (renderowanie: -D POKAZ_FRONTY=false)

T = 1.8;                  // płyta 18 mm
TB = 0.3;                 // HDF 3 mm
ZAK = 0.75 * T;           // zakładka HDF na boki/wieńce
KOLANO = 165;             // ścianka kolankowa
H_POK = 285;              // płaski sufit
SKOS = 147;               // poziomy zasięg skosu
function sufit_od_kolana(d) = KOLANO + d * (H_POK - KOLANO) / SKOS;   // d = odległość od ścianki kolankowej

// --- ściana A: biurko między kominem (x = 147,5) a ścianką kolankową (x = 310), ściana tylna na y = 72
BA_X0 = 89.5 + 58;        // 147,5
BA_X1 = 310;
BA_GL = 55;               // głębokość blatu
BA_Z = 74;                // spód blatu
OBRZ = 10;                // obrzeże pod blatem
KOMIN_GL = 49;
PA_Z0 = BA_Z + 60;        // 134 – spód najniższej półki nad biurkiem
PA_GL = 30;
PA_DZ = 35;
PA_REGAL_SW = 88.2;       // regał nad biurkiem przy kominie: 88,2 w świetle (szer. 91,8)
PA_GORNA_DO_KOLANA = 10;  // górna niska półka kończy się 10 od ścianki kolankowej

// --- ściana B: szafa z wieszakami między ścianką kolankową (x = 0) a szafą z półkami (x = 147), ściana tylna na y = 60
SW_W = 147;
SW_D = 55;                // głębokość z tyłem i drzwiami
SW_D_KORP = SW_D - TB - T;
SW_Y0 = 60 - SW_D;        // lico drzwi (strona pokoju)
SW_YK = SW_Y0 + T;        // lico korpusu
SW_COKOL = 10;
SW_COKOL_COFN = 5;        // cokół cofnięty od lica korpusu
SW_H = KOLANO - 1;        // 164: 1 cm luzu do ścianki kolankowej
SW_PRZEG_X = (SW_W - T) / 2;               // przegroda w osi
SW_POLKA_SW = 25;         // światło rzędu 4 szuflad na dole (każda z własnym frontem)
SZUF_LUZ = 1.3;           // luz na prowadnicę z każdej strony skrzynki szuflady
SZUF_H = 18;              // wysokość boków skrzynki szuflady
SZUF_DL = 50;             // długość skrzynki (prowadnice 500 mm)
SZUF_PODN = 1.5;          // skrzynka podniesiona nad półkę/wieniec (prowadnica)
SW_DRAZEK_Z = 155;        // oś drążków
SW_NAD_H = 40;            // nadstawka (otwarta) na szafie: światło
SW_NAD_X0 = 52.5;         // początek półki nadstawki (od ścianki kolankowej), luz pod skosem sprawdza assert
SW_NAD_TOP = SW_H + SW_NAD_H + T;
assert(sufit_od_kolana(SW_NAD_X0) - SW_NAD_TOP >= 1, "półka nadstawki za blisko skosu");
assert(sufit_od_kolana(0) - SW_H >= 1, "szafa za blisko ścianki kolankowej");

if (POKAZ_OTOCZENIE) color("gray", 0.35) sciany();

color("white") komin_lewa();
color("white") biurko_A();
color("white") polki_nad_biurkiem_A();

translate([400,0,0]) {
    if (POKAZ_OTOCZENIE) color("gray", 0.35) sciany2();
    color("white") szafka_prawa();
    color("LightSkyBlue") szafa_wieszaki_korpus();
    color("LightSkyBlue") szafa_wieszaki_nadstawka();
    color("Wheat") szafa_wieszaki_szuflady();
    if (POKAZ_FRONTY) color("SkyBlue") szafa_wieszaki_fronty();
}

module komin_lewa() {
    wysokosci = [40, 80, 120, 160, 200, 240];
    for(w = wysokosci) {
        translate([0,72-49,w]) {
            plyta([89.5-1.8, 49, 1.8]);
        }
    }
    
    wysokosc_wspornika = max(wysokosci)+10;
    translate([89.5-1.8,72-49,0]) {
        plyta([1.8, 10, wysokosc_wspornika]);
    }
    translate([89.5-1.8,72-10,0]) {
        plyta([1.8, 10, wysokosc_wspornika]);
    }
}

module szafka_prawa() {
    nozki = 10;
    translate([312-165,60-42,0]) {
        //dol
        translate([0,0,0]) {
            plyta([1.8, 42, 4*41.8+nozki+1.8]);
        }
        translate([165-1.8,0,0]) {
            plyta([1.8, 42, 4*41.8+nozki+1.8]);
        }
        for(w = [0: 1: 4]) {
            translate([1.8,0,41.8*w+nozki]) {
                plyta([165-2*1.8, 42, 1.8]);
            }
            if(w>0) {
                translate([165/2,0,41.8*(w-1)+nozki+1.8]) {
                    plyta([1.8, 42, 40]);
                }
            } else {
                translate([165/2,0,0]) {
                    plyta([1.8, 42, nozki]);
                }
            }
        }
        //gora
        translate([0,0,4*41.8+nozki+1.8]) {
            translate([0,0,0]) {
                plyta([1.8, 42, 100]);
            }
            translate([165-1.8,0,0]) {
                plyta([1.8, 42, 100]);
            }
            translate([1.8,0,40]) {
                plyta([165-2*1.8, 42, 1.8]);
            }
            translate([165/2,0,0]) {
                plyta([1.8, 42, 40]);
            }
            translate([1.8,0,40+41.8]) {
                plyta([165-2*1.8, 42, 1.8]);
            }
            translate([165/2,0,41.8]) {
                plyta([1.8, 42, 40]);
            }
        }
        
    }
}

// === Ściana A: biurko między kominem a ścianką kolankową ===
module biurko_A() {
    y0 = 72 - BA_GL;
    w = BA_X1 - BA_X0;
    plyta([w, BA_GL, T], [BA_X0, y0, BA_Z], okleina = "wszystkie", nazwa = "blat biurka");
    // obrzeża pod blatem: przy kominie (do lica komina), przy ściance kolankowej, tylne
    plyta([T, KOMIN_GL, OBRZ], [BA_X0, 72 - KOMIN_GL, BA_Z - OBRZ], okleina = ["-Y"], nazwa = "obrzeże biurka przy kominie");
    plyta([T, BA_GL, OBRZ], [BA_X1 - T, y0, BA_Z - OBRZ], okleina = ["-Y"], nazwa = "obrzeże biurka przy ściance");
    plyta([w - 2*T, T, OBRZ], [BA_X0 + T, 72 - T, BA_Z - OBRZ], okleina = "brak", nazwa = "obrzeże biurka tylne");
}

// Półki nad biurkiem: regał przy kominie (wysoki), niższe półki pod skosem przy ściance kolankowej.
module polki_nad_biurkiem_A() {
    y0 = 72 - PA_GL;
    xr1 = BA_X0 + PA_REGAL_SW + 2*T;     // prawa krawędź regału (239,3)
    h_reg = 2 * PA_DZ + T;               // 71,8
    plyta([T, PA_GL, h_reg], [BA_X0, y0, PA_Z0], okleina = ["-Y"], nazwa = "bok regału nad biurkiem");
    plyta([T, PA_GL, h_reg], [xr1 - T, y0, PA_Z0], okleina = ["-Y"], nazwa = "bok regału nad biurkiem");
    for (i = [0 : 2])
        plyta([PA_REGAL_SW, PA_GL, T], [BA_X0 + T, y0, PA_Z0 + i * PA_DZ], okleina = ["-Y"], nazwa = "półka regału nad biurkiem");
    // przegroda niskich półek i same półki
    plyta([T, PA_GL, PA_DZ + T], [xr1, y0, PA_Z0], okleina = ["-Y"], nazwa = "przegroda półek nad biurkiem");
    plyta([BA_X1 - xr1 - T, PA_GL, T], [xr1 + T, y0, PA_Z0], okleina = ["-Y"], nazwa = "niska półka dolna");
    x_g1 = BA_X1 - PA_GORNA_DO_KOLANA;
    assert(sufit_od_kolana(PA_GORNA_DO_KOLANA) - (PA_Z0 + PA_DZ + T) >= 1, "górna niska półka za blisko skosu");
    plyta([x_g1 - xr1 - T, PA_GL, T], [xr1 + T, y0, PA_Z0 + PA_DZ], okleina = ["-Y"], nazwa = "niska półka górna");
}

// === Ściana B: szafa z wieszakami pod skosem (korpus na cokole, tył HDF, drzwi) ===
module szafa_wieszaki_korpus() {
    yk = SW_YK;                          // lico korpusu
    z_dno = SW_COKOL;
    z_wg = SW_H - T;                     // spód wieńca górnego
    h_bok = z_wg - (z_dno + T);
    // cokół: front cofnięty, tył, dwa boczki
    plyta([SW_W, T, SW_COKOL], [0, yk + SW_COKOL_COFN, 0], okleina = ["-Y"], nazwa = "cokół przód");
    plyta([SW_W, T, SW_COKOL], [0, yk + SW_D_KORP - T, 0], okleina = "brak", nazwa = "cokół tył");
    for (x = [0, SW_W - T])
        plyta([T, SW_D_KORP - SW_COKOL_COFN - 2*T, SW_COKOL], [x, yk + SW_COKOL_COFN + T, 0], okleina = "brak", nazwa = "cokół boczek");
    // wieńce na całą szerokość, boki między nimi (stoją na wieńcu dolnym)
    plyta([SW_W, SW_D_KORP, T], [0, yk, z_dno], okleina = ["-Y", "-X", "+X"], nazwa = "wieniec dolny");
    plyta([SW_W, SW_D_KORP, T], [0, yk, z_wg], okleina = ["-Y", "-X", "+X"], nazwa = "wieniec górny");
    for (x = [0, SW_W - T])
        plyta([T, SW_D_KORP, h_bok], [x, yk, z_dno + T], okleina = ["-Y"], nazwa = "bok szafy z wieszakami");
    plyta([T, SW_D_KORP, h_bok], [SW_PRZEG_X, yk, z_dno + T], okleina = ["-Y"], nazwa = "przegroda");
    // rząd 4 przegródek na dole: półka w każdej komorze + przegródka w połowie komory
    sw_kom = SW_PRZEG_X - T;             // światło komory
    z_p = z_dno + T + SW_POLKA_SW;
    for (xk = [T, SW_PRZEG_X + T]) {
        plyta([sw_kom, SW_D_KORP, T], [xk, yk, z_p], okleina = ["-Y"], nazwa = "półka dolna");
        plyta([T, SW_D_KORP, SW_POLKA_SW], [xk + (sw_kom - T) / 2, yk, z_dno + T], okleina = ["-Y"], nazwa = "przegródka dolna");
        // drążek (nie formatka)
        translate([xk, yk + SW_D_KORP / 2, SW_DRAZEK_Z]) rotate([0, 90, 0]) cylinder(h = sw_kom, r = 1.25, $fn = 24);
    }
    // tył HDF z zakładką na boki i wieńce
    plyta([SW_W - 2*T + 2*ZAK, TB, SW_H - SW_COKOL - 2*T + 2*ZAK], [T - ZAK, 60 - TB, z_dno + T - ZAK], nazwa = "tył HDF");
}

// Nadstawka (otwarta) na wieńcu górnym: bok przy szafie z półkami, przegroda w osi, półka do skosu.
module szafa_wieszaki_nadstawka() {
    yk = SW_YK;
    plyta([T, SW_D_KORP, SW_NAD_H + T], [SW_W - T, yk, SW_H], okleina = ["-Y", "+Z"], nazwa = "bok nadstawki");
    plyta([T, SW_D_KORP, SW_NAD_H], [SW_PRZEG_X, yk, SW_H], okleina = ["-Y"], nazwa = "przegroda nadstawki");
    plyta([SW_W - T - SW_NAD_X0, SW_D_KORP, T], [SW_NAD_X0, yk, SW_H + SW_NAD_H], okleina = ["-Y", "-X"], nazwa = "półka nadstawki");
}

// Skrzynki 4 szuflad w dolnym rzędzie (na prowadnicach, za frontami; widoczne także bez frontów).
module szafa_wieszaki_szuflady() {
    sw_kom = SW_PRZEG_X - T;
    sw_p = (sw_kom - T) / 2;                       // światło przegródki = miejsce na szufladę
    sz = sw_p - 2 * SZUF_LUZ;                      // szerokość skrzynki
    z0 = SW_COKOL + T + SZUF_PODN;
    for (xk = [T, SW_PRZEG_X + T]) for (xp = [xk, xk + sw_p + T]) {
        x0 = xp + SZUF_LUZ;
        plyta([sz, SZUF_DL, TB], [x0, SW_YK, z0], nazwa = "dno szuflady HDF");
        for (x = [x0, x0 + sz - T])
            plyta([T, SZUF_DL, SZUF_H], [x, SW_YK, z0 + TB], okleina = ["+Z"], nazwa = "bok szuflady");
        for (y = [SW_YK, SW_YK + SZUF_DL - T])
            plyta([sz - 2*T, T, SZUF_H], [x0 + T, y, z0 + TB], okleina = ["+Z"], nazwa = "przód/tył skrzynki szuflady");
    }
}

// Fronty: rząd 4 frontów szuflad (każda przegródka swój front) i nad nim 2 skrzydła drzwi szafy.
// Granica szuflady/drzwi leży w osi półki; szerokość dzielona na 4 równe pola (styki frontów wypadają na płytach przegródek).
module szafa_wieszaki_fronty() {
    sw_kom = SW_PRZEG_X - T;
    sw_p = (sw_kom - T) / 2;
    z_gr = SW_COKOL + T + SW_POLKA_SW + T / 2;     // oś półki nad szufladami
    xs = [for (i = [0 : 4]) i * SW_W / 4];
    for (i = [1, 3]) assert(abs(xs[i] - ((i == 3 ? SW_PRZEG_X + T : T) + sw_p + T / 2)) < T / 2 - szczelina_frontu() / 2,
                            "styk frontów szuflad poza płytą przegródki");
    zs = front_zakres(SW_COKOL, z_gr, "wolna", "front");
    for (i = [0 : 3]) {
        xx = front_zakres(xs[i], xs[i + 1], i == 0 ? "sciana" : "front", i == 3 ? "korpus" : "front");
        plyta([xx[1], T, zs[1]], [xx[0], SW_Y0, zs[0]], okleina = "wszystkie", nazwa = "front szuflady");
    }
    zz = front_zakres(z_gr, SW_H, "front", "wolna");
    for (pole = [[0, xs[2], "sciana", "front"], [xs[2], SW_W, "front", "korpus"]]) {
        xx = front_zakres(pole[0], pole[1], pole[2], pole[3]);
        plyta([xx[1], T, zz[1]], [xx[0], SW_Y0, zz[0]], okleina = "wszystkie", nazwa = "drzwi szafy z wieszakami");
    }
}

module sciany() {
    translate([-10,0,0]) {
        cube([10,72,285]);
    }
    translate([0,72,0]) {
        cube([89.5,10,285]);
    }
    translate([89.5,72-49,0]) {
        cube([10,49,285]);
    }
    translate([89.5,72-49,0]) {
        cube([58,10,285]);
    }
    translate([89.5+58-10,72-49,0]) {
        cube([10,49,285]);
    }
    translate([89.5+58,72,0]) {
        cube([162.5,10,285]);
    }
    translate([89.5+58+162.5,0,0]) {
        cube([10,72,165]);
    }
    translate([89.5+58+162.5,0,0]) {
        rotate([90,0,180]) {
            linear_extrude(72) {
                polygon([[0, 165], [0, 175], [147, 295], [147,285]]);
            }
        }
    }
}

module sciany2() {
    translate([-10,0,0]) {
        cube([10,60,165]);
    }
    translate([0,60,0]) {
        cube([312,10,285]);
    }
    translate([312,00,0]) {
        cube([10,60,285]);
    }
    
    translate([0,60,0]) {
        rotate([90,0,0]) {
            linear_extrude(60) {
                polygon([[0, 165], [0, 175], [147, 295], [147,285]]);
            }
        }
    }
}