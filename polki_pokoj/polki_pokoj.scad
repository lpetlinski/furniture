use <../libs/plyta.scad>

// Półki w pokoju — model OpenSCAD (faza 2). Specyfikacja: polki_pokoj.md, schemat: spec/preview.png.
// Jednostki: cm.
//
// Osie:
//  - Y: od ściany tylnej (Y=0) w stronę pokoju.
//  - Z: od podłogi w górę.
//  - X: liczony od PRAWEJ ściany. Specyfikacja opisuje układ "od lewej do prawej" (x_spec od lewej
//    ściany), a dla kamery "obserwator w pokoju" (forward=-Y, up=+Z) prawo na ekranie to -X
//    (patrz .ai/lessons/openscad-x-lewo-prawo-kamera.md). Dlatego X = W - x_spec: element po lewej
//    stronie obserwatora ma WYŻSZY X. Wszystkie pozycje poniżej podajemy w x_spec (jak w specyfikacji)
//    i przeliczamy funkcją xm().
//
// Tył: ODSTĘPSTWO od reguły 7 z AGENTS.md (świadome, uzgodnione w specyfikacji, sekcja 4).
// Z powodu ogrzewania podłogowego za meblem jest kanał powietrza SZCZ=2 cm: boki dochodzą do ściany
// (głębokość GL=32), HDF jest wpuszczony we frez w bokach 2 cm od ściany, a wieńce i półki kończą
// się na HDF (nie ma zakładki HDF na zewnątrz korpusu).

// === Wymiary ===
W = 287;            // szerokość ściany
H = 275;            // wysokość pomieszczenia
T = 1.8;            // płyta korpusowa i fronty 18 mm
TB = 0.3;           // HDF 3 mm
FREZ = 0.8;         // głębokość frezu w boku na HDF
SZCZ = 2;           // kanał powietrza/kabli między ścianą a HDF
GL = 32;            // głębokość boków (do ściany)
Y_KORP = SZCZ + TB; // od tej głębokości zaczynają się wieńce i półki (przed HDF)
D_POL = GL - Y_KORP; // głębokość wieńców i półek (29,7)
SZCZ_FR = 0.3;      // szczelina między frontami / na obwodzie (po 0,15 z każdej strony)

NOZ = 10;           // wysokość nóżek (otwarte, bez cokołu)
PODZ = 160;         // podział modułów dolnych i górnych
TOP = 274;          // góra mebla (1 cm do sufitu)
BLAT = 76.5;        // blat szafki pod wnęką = dno wnęki na komputer

H_LISTWY = 10;      // wysokość listwy nośnej szafek wiszących
Z_LISTWY = TOP - T - H_LISTWY; // listwa tuż pod wieńcem górnym

// Zakresy modułów w x_spec (od lewej ściany), patrz specyfikacja sekcja 3
KOL = [0.5, 55];          // moduły 1 i 2 (kolumna)
SZ3 = [55, 133.5];        // moduł 3 (szafka pod wnęką)
W4A = [55, 133.5];        // szafka wisząca 4a (książki)
W4B = [133.5, 210];       // szafka wisząca 4b (pudła)
W4C = [210, 286.5];       // szafka wisząca 4c (pudła)

POKAZ_OTOCZENIE = true;   // false = sam mebel (renderowanie: -D POKAZ_OTOCZENIE=false)
POKAZ_FRONTY = true;      // false = bez drzwiczek, widać wnętrza (-D POKAZ_FRONTY=false)

// === Funkcje pomocnicze ===
function xm(x_spec) = W - x_spec;              // przeliczenie x_spec -> X modelu
function x0m(r) = xm(r[1]);                    // najniższy X modelu dla zakresu [lewo, prawo] ze specyfikacji
function szer(r) = r[1] - r[0];
// z-bottomy n-1 półek dzielących przestrzeń między wieńcami [z0, z1] na n równych przedziałów w świetle
function swiatlo(z0, z1, n) = (z1 - z0 - (n + 1) * T) / n;
function polki(z0, z1, n) = [for (i = [1 : n - 1]) z0 + T + i * swiatlo(z0, z1, n) + (i - 1) * T];

// === Scena ===
if (POKAZ_OTOCZENIE) otoczenie();

color("BurlyWood")   kolumna_dolna_korpus();
color("Tan")         kolumna_gorna_korpus();
color("Wheat")       szafka_pod_wneka_korpus();
color("NavajoWhite") szafki_wiszace_korpus();
color("DimGray")     nozki();
if (POKAZ_FRONTY) {
    color("SaddleBrown") kolumna_fronty();
    color("Sienna")      szafka_pod_wneka_fronty();
}

// === Otoczenie (nie produkt): ściany, sufit, biurko, monitory, istniejąca szafka, komputer ===

module otoczenie() {
    g = 10;
    color([0.7, 0.7, 0.7, 0.3]) {
        translate([-g, -g, -1]) cube([W + 2*g, 120 + g, 1]);   // podłoga
        translate([-g, -g, 0])  cube([W + 2*g, g, H]);          // ściana tylna (porotherm)
        translate([-g, 0, 0])   cube([g, 120, H]);               // ściana prawa (x_spec = 287)
        translate([W, 0, 0])    cube([g, 120, H]);               // ściana lewa (x_spec = 0)
        // sufit (275) — tylko ramka 5 cm przy ścianach, żeby nie zasłaniał mebla w rzucie z góry
        difference() {
            translate([-g, -g, H]) cube([W + 2*g, 120 + g, 1]);
            translate([5, 5, H - 1]) cube([W - 10, 120, 3]);
        }
    }
    // istniejące meble i sprzęt — szare/niebieskie, półprzezroczyste
    color([0.55, 0.55, 0.55, 0.5]) {
        // biurko 114 × 61, blat 76,5 (x_spec 134–248)
        translate([xm(248), 0, BLAT - 3]) cube([114, 61, 3]);
        for (xs = [136, 243]) translate([xm(xs + 3), 3, 0]) cube([3, 55, BLAT - 3]);
        // dwa monitory 27" (103–139), ok. 15 cm od ściany
        translate([xm(247.5), 15, 103]) cube([113, 2, 36]);
        // istniejąca szafka 38 × 60 (x_spec 249–287)
        translate([xm(287), 0, 0]) cube([38, 40, 60]);
    }
    // komputer 50 (wzdłuż ściany) × 19 (w głąb) × 45, na blacie modułu 3, 8 cm od lewej ścianki wnęki
    color([0.4, 0.55, 0.8, 0.6]) translate([xm(113), 8, BLAT]) cube([50, 19, 45]);
}

// === Wspólny korpus modułu ===
// r       — zakres [lewo, prawo] w x_spec
// z0, z1  — dół i góra korpusu (wieniec dolny od z0, wieniec górny kończy się na z1)
// z_polek — lista z-dołów półek
// wiszacy — szafka wisząca (4a–4c): inna konstrukcja niż stojąca, patrz niżej
// dol_miedzy / gora_miedzy — wieniec dolny / górny wpuszczony między boki (zamiast na całą szerokość);
//   w szafkach wiszących oba zawsze; w kolumnie na styku modułów 1 i 2 (ze względów wizualnych —
//   boki kolumny tworzą ciągłą linię na wysokości podziału, nośność się nie zmienia, bo ciężar
//   modułu 2 i tak schodzi przez boki modułu 1 na jego wieniec dolny)
// gl_gory — głębokość wieńca górnego od frontu (domyślnie D_POL — kończy się na HDF)
//
// Konstrukcja zależy od tego, gdzie idzie ciężar (AGENTS.md pkt 7):
//  - stojący: wieńce na całą szerokość; boki stoją NA wieńcu dolnym, wieniec górny leży na bokach —
//    ciężar przechodzi przez wieńce na nóżki;
//  - wiszący: boki na całą wysokość, wieńce dolny i górny WPUSZCZONE MIĘDZY boki i przykręcone do nich —
//    szafka wisi na bokach (listwa nośna w wycięciach boków), więc wieńce i półki obciążają boki.
//    Wieniec dolny dochodzi do ściany (brak wlotu powietrza od dołu, nie widać szczeliny).
//
// Checklista skrzynki (AGENTS.md pkt 10): wieniec dolny ✓, 2 boki ✓, wieniec górny ✓, tył HDF ✓,
// przód = drzwiczki w modułach 1, 2, 3 (osobne moduły frontów) albo otwarty (szafki wiszące 4a–4c).
module korpus(r, z0, z1, z_polek, wiszacy = false, dol_miedzy = false, gora_miedzy = false, gl_gory = D_POL) {
    x0 = x0m(r);
    s = szer(r);
    dm = wiszacy || dol_miedzy;
    gm = wiszacy || gora_miedzy;
    // boki: na wieńcu dolnym / pod wieńcem górnym, chyba że dany wieniec jest między bokami
    z_bok = dm ? z0 : z0 + T;
    h_bok = (gm ? z1 : z1 - T) - z_bok;
    // wieńce: na całą szerokość albo między bokami
    function xw(m) = m ? x0 + T : x0;
    function sw(m) = m ? s - 2*T : s;

    // wieniec dolny
    if (wiszacy)
        plyta([sw(dm), GL, T], [xw(dm), 0, z0]);        // do ściany
    else
        plyta([sw(dm), D_POL, T], [xw(dm), Y_KORP, z0]); // za nim szczelina wlotowa 2,3 cm
    // wieniec górny
    plyta([sw(gm), gl_gory, T], [xw(gm), GL - gl_gory, z1 - T]);
    // boki — do ściany (Y=0..GL), zasłaniają kanał za HDF; w wiszących wycięcie na listwę nośną
    for (xb = [x0, x0 + s - T]) {
        if (wiszacy)
            difference() {
                plyta([T, GL, h_bok], [xb, 0, z_bok]);
                translate([xb - 0.1, -0.1, Z_LISTWY]) cube([T + 0.2, SZCZ + 0.1, H_LISTWY + 0.1]);
            }
        else
            plyta([T, GL, h_bok], [xb, 0, z_bok]);
    }
    // tył HDF — we frezie w bokach, SZCZ od ściany (przybity do tylnych krawędzi wieńców);
    // w wiszących stoi na wieńcu dolnym, który dochodzi do ściany
    z_hdf0 = wiszacy ? z0 + T : z0;
    plyta([s - 2*T + 2*FREZ, TB, z1 - z_hdf0], [x0 + T - FREZ, SZCZ, z_hdf0]);
    // półki — stałe, przykręcane przez boki
    for (zp = z_polek) plyta([s - 2*T, D_POL, T], [x0 + T, Y_KORP, zp]);
}

// === Moduł 1: kolumna dolna (segregatory, 4 przedziały, drzwiczki) ===
module kolumna_dolna_korpus() {
    korpus(KOL, NOZ, PODZ, polki(NOZ, PODZ, 4), gora_miedzy = true);   // wieniec górny między bokami (styk z modułem 2)
}

// === Moduł 2: kolumna górna (stoi na module 1; segregatory, 3 przedziały, drzwiczki) ===
module kolumna_gorna_korpus() {
    korpus(KOL, PODZ, TOP, polki(PODZ, TOP, 3), dol_miedzy = true);    // wieniec dolny między bokami (styk z modułem 1)
}

// === Moduł 3: szafka pod wnęką (segregatory + pudełka, drzwiczki); wieniec górny = blat wnęki ===
module szafka_pod_wneka_korpus() {
    // półka w linii z pierwszą półką kolumny
    korpus(SZ3, NOZ, BLAT, [polki(NOZ, PODZ, 4)[0]], gl_gory = D_POL + T);  // blat wysunięty do lica drzwiczek
    listwa_maskujaca_wneki();
}

// Wyjmowana listwa maskująca szczelinę za blatem wnęki (z otworami wentylacyjnymi/przepustem kablowym).
// Płyta 12 mm, leży w szczelinie między bokami modułu 3, równo z blatem. Element stały (nie front).
module listwa_maskujaca_wneki() {
    t12 = 1.2;
    x0 = x0m(SZ3);
    plyta([szer(SZ3) - 2*T, Y_KORP, t12], [x0 + T, 0, BLAT - t12]);
}

// === Moduły 4a–4c: trzy osobne szafki wiszące (otwarte) + wspólna listwa nośna ===
module szafki_wiszace_korpus() {
    korpus(W4A, PODZ, TOP, polki(PODZ, TOP, 4), wiszacy = true);
    korpus(W4B, PODZ, TOP, polki(PODZ, TOP, 3), wiszacy = true);
    korpus(W4C, PODZ, TOP, polki(PODZ, TOP, 3), wiszacy = true);
    // wspólna listwa nośna na ścianie (kotwy chemiczne co 40–50 cm), przechodzi przez wycięcia w bokach
    plyta([W4C[1] - W4A[0], T, H_LISTWY], [xm(W4C[1]), 0, Z_LISTWY]);
    // wewnętrzne listwy montażowe (przed HDF, pod wieńcem górnym) — przez nie i HDF szafka jest
    // przykręcana do listwy nośnej
    for (r = [W4A, W4B, W4C])
        plyta([szer(r) - 2*T, T, H_LISTWY], [x0m(r) + T, Y_KORP, Z_LISTWY]);
}

// === Nóżki regulowane 10 cm pod modułami 1 i 3 (nie formatki) ===
module nozki() {
    for (r = [KOL, SZ3])
        for (xs = [r[0] + 4, r[1] - 4], y = [Y_KORP + 3, GL - 4])
            translate([xm(xs), y, 0]) cylinder(h = NOZ, r = 1.5, $fn = 24);
}

// === Fronty (drzwiczki nakładane 18 mm, lico na Y = GL..GL+T) ===

// drzwiczki na zakres x_spec [a,b] i wysokość [z0,z1], ze szczeliną SZCZ_FR/2 na obwodzie
module drzwiczki(a, b, z0, z1) {
    s = SZCZ_FR / 2;
    plyta([b - a - 2*s, T, z1 - z0 - 2*s], [xm(b) + s, GL, z0 + s]);
}

module kolumna_fronty() {
    // moduł 1: dwoje drzwiczek, styk na osi drugiej półki (ok. 85); zawiasy po lewej (od ściany)
    z_styk = polki(NOZ, PODZ, 4)[1] + T/2;
    drzwiczki(KOL[0], KOL[1], NOZ, z_styk);
    drzwiczki(KOL[0], KOL[1], z_styk, PODZ);
    // moduł 2: jedne drzwiczki na całą wysokość
    drzwiczki(KOL[0], KOL[1], PODZ, TOP);
}

module szafka_pod_wneka_fronty() {
    // dwoje drzwiczek pod blatem (blat wysunięty do lica drzwiczek)
    srodek = (SZ3[0] + SZ3[1]) / 2;
    drzwiczki(SZ3[0], srodek, NOZ, BLAT - T);
    drzwiczki(srodek, SZ3[1], NOZ, BLAT - T);
}
