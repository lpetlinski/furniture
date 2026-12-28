use <../libs/plyta.scad>
use <../libs/szuflada.scad>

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
// (głębokość boków GL_* — patrz niżej), HDF jest wpuszczony we frez w bokach 2 cm od ściany, a wieńce i półki kończą
// się na HDF (nie ma zakładki HDF na zewnątrz korpusu).

// === Wymiary ===
W = 286.4;          // szerokość ściany (pomiar 2026-12-28)
H = 277;            // wysokość pomieszczenia (pomiar 2026-12-28)
T = 1.8;            // płyta korpusowa i fronty 18 mm
TB = 0.3;           // HDF 3 mm
FREZ = 0.8;         // głębokość frezu w boku na HDF
SZCZ = 2;           // kanał powietrza/kabli między ścianą a HDF
GL = 40;            // głębokość boków modułów stojących 1, 2, 3 (do ściany): w środku 37,7 — mieści drukarkę 31
                    // (z rozłożonym podajnikiem ok. 39 — wtedy przy drukowaniu otwarte drzwiczki); szafka pod wnęką
                    // ma tę samą głębokość, fronty w jednej linii
GL_W = 30 + SZCZ + TB; // głębokość boków szafek wiszących: półki 30 + kanał + HDF = 32,3
Y_KORP = SZCZ + TB; // od tej głębokości zaczynają się wieńce i półki (przed HDF)
function d_pol(gl) = gl - Y_KORP; // głębokość wieńców i półek przy bokach o głębokości gl
SZ = szczelina_frontu();   // 4 mm między frontami i od innych obiektów (standard, libs/plyta.scad)
MAT_FRONT = "MDF lakierowany 18 mm";   // fronty frezowane i blenda: frez wymaga MDF, krawędzie lakierowane, bez okleiny
RAMKA_DRZWI = 7;          // frez-ramka (pojedynczy rowek) 7 cm od krawędzi drzwiczek — jak w szafa_wiatrolap
RAMKA_SZUFL = 4.5;        // na niskich frontach szuflad (ok. 21) mniejsza ramka: 4,5 cm od krawędzi

NOZ = 10;           // wysokość nóżek (otwarte, bez cokołu)
PODZ = 160;         // podział modułów dolnych i górnych
TOP = H - 1;        // góra mebla (1 cm do sufitu): 276
BLAT = 76.5;        // blat szafki pod wnęką = dno wnęki na komputer

// Zawieszki szafek wiszących (ukryte, narożne, z regulacją): korpus z tworzywa przykręcony do boku w tylnym
// górnym rogu (przed HDF, pod wieńcem górnym), hak przechodzi przez otwór w HDF i zaczepia o stalową szynę
// zawieszkową przykręconą do ściany w kanale SZCZ za HDF. Wymiary orientacyjne, tylko do rysunku.
ZAW = [1.7, 4.5, 6.5];   // korpus zawieszki: grubość (wzdłuż szerokości szafki) × głębokość × wysokość
SZYNA = [1.0, 4.0];      // szyna zawieszkowa: głębokość od ściany × wysokość

// Zakresy modułów w x_spec (od lewej ściany), patrz specyfikacja sekcja 3
KOL = [3, 55];            // moduły 1 i 2 (kolumna) — 3 cm od lewej ściany, w szczelinie blenda
BLENDA = 3;               // szerokość blendy przy lewej ścianie (żeby drzwiczki kolumny otwierały się swobodnie)
function r1(v) = round(v * 10) / 10;   // zaokrąglenie do mm
LUZ = 0.5;                // luz do biurka i do prawej ściany
BIURKO_OD_P = 152.6;      // zmierzone od prawej ściany do lewej krawędzi biurka (2026-12-28)
BIURKO = [r1(W - BIURKO_OD_P), r1(W - BIURKO_OD_P) + 114];   // biurko 114 × 61 (istniejące): 133,8–247,8
SZAFKA_ISTN = [W - 38, W];                                    // istniejąca szafka 38 × 60 przy prawej ścianie
R_WISZ = r1(W - LUZ);                                         // prawa krawędź szafki 4c: 285,9
X_WNEKA = r1(BIURKO[0] - LUZ);                               // prawa krawędź szafki pod wnęką: 133,3
X_4BC = r1((X_WNEKA + R_WISZ) / 2);                          // styk 4b|4c (4b i 4c równe): 209,6
SZ3 = [55, X_WNEKA];        // moduł 3 (szafka pod wnęką)
W4A = [55, X_WNEKA];        // szafka wisząca 4a (książki)
W4B = [X_WNEKA, X_4BC];     // szafka wisząca 4b (pudła)
W4C = [X_4BC, R_WISZ];      // szafka wisząca 4c (pudła)

POKAZ_OTOCZENIE = true;   // false = sam mebel (renderowanie: -D POKAZ_OTOCZENIE=false)
POKAZ_FRONTY = true;      // false = bez drzwiczek, widać wnętrza (-D POKAZ_FRONTY=false)

// === Funkcje pomocnicze ===
function xm(x_spec) = W - x_spec;              // przeliczenie x_spec -> X modelu
function x0m(r) = xm(r[1]);                    // najniższy X modelu dla zakresu [lewo, prawo] ze specyfikacji
function szer(r) = r[1] - r[0];
// z-bottomy n-1 półek dzielących przestrzeń między wieńcami [z0, z1] na n równych przedziałów w świetle
function swiatlo(z0, z1, n) = (z1 - z0 - (n + 1) * T) / n;
function polki(z0, z1, n) = [for (i = [1 : n - 1]) z0 + T + i * swiatlo(z0, z1, n) + (i - 1) * T];
// z-doły półek dla zadanej listy świateł przedziałów (od dołu), nad wieńcem dolnym od z0
function polki_swiatla(z0, sw) = [for (i = [1 : len(sw) - 1]) z0 + T + sum_do(sw, i) + (i - 1) * T];
function sum_do(v, n) = n == 0 ? 0 : v[n - 1] + sum_do(v, n - 1);

// Moduł 1: światła przedziałów od dołu — segregatory, segregatory, drukarka (taca z kartkami 34), segregatory
SW_KOL1 = [34.5, 34.5, 37.5, 34.5];
POLKI_KOL1 = polki_swiatla(NOZ, SW_KOL1);
assert(abs(POLKI_KOL1[2] + T + SW_KOL1[3] + T - PODZ) < 0.01, "światła modułu 1 nie sumują się do wysokości modułu");

// === Scena ===
if (POKAZ_OTOCZENIE) otoczenie();

color("BurlyWood")   kolumna_dolna_korpus();
color("Tan")         kolumna_gorna_korpus();
color("Peru")        blenda();
color("Wheat")       szafka_pod_wneka_korpus();
color("NavajoWhite") szafki_wiszace_korpus();
zawieszki_szafek();                        // okucia: własne kolory
color("DimGray")     nozki();
if (POKAZ_FRONTY) {
    color("SaddleBrown") kolumna_fronty();
    color("Sienna")      szafka_pod_wneka_fronty();
    szafka_pod_wneka_szuflady();           // bez color(): okucia mają własny kolor (parametr kolor)
}

// === Otoczenie (nie produkt): ściany, sufit, biurko, monitory, istniejąca szafka, komputer ===

module otoczenie() {
    g = 10;
    color([0.7, 0.7, 0.7, 0.3]) {
        translate([-g, -g, -1]) cube([W + 2*g, 120 + g, 1]);   // podłoga
        translate([-g, -g, 0])  cube([W + 2*g, g, H]);          // ściana tylna (porotherm)
        translate([-g, 0, 0])   cube([g, 120, H]);               // ściana prawa (x_spec = W)
        translate([W, 0, 0])    cube([g, 120, H]);               // ściana lewa (x_spec = 0)
        // sufit (H) — tylko ramka 5 cm przy ścianach, żeby nie zasłaniał mebla w rzucie z góry
        difference() {
            translate([-g, -g, H]) cube([W + 2*g, 120 + g, 1]);
            translate([5, 5, H - 1]) cube([W - 10, 120, 3]);
        }
    }
    // istniejące meble i sprzęt — szare/niebieskie, półprzezroczyste
    color([0.55, 0.55, 0.55, 0.5]) {
        // biurko 114 × 61, blat 76,5 (x_spec BIURKO)
        translate([xm(BIURKO[1]), 0, BLAT - 3]) cube([114, 61, 3]);
        for (xs = [BIURKO[0] + 2, BIURKO[1] - 5]) translate([xm(xs + 3), 3, 0]) cube([3, 55, BLAT - 3]);
        // dwa monitory 27" (103–139), ok. 15 cm od ściany
        translate([xm(BIURKO[1] - 0.5), 15, 103]) cube([113, 2, 36]);
        // istniejąca szafka 38 × 60 przy prawej ścianie
        translate([xm(SZAFKA_ISTN[1]), 0, 0]) cube([38, 40, 60]);
    }
    // drukarka 42,5 × 31 × 16 (taca z kartkami do 34) — w przedziale 3 kolumny, za drzwiczkami
    color([0.4, 0.55, 0.8, 0.6]) translate([xm((KOL[0] + KOL[1]) / 2 + 21.25), Y_KORP, POLKI_KOL1[1] + T]) cube([42.5, 31, 16]);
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
// gl      — głębokość boków (od ściany)
// gl_gory — głębokość wieńca górnego od HDF (domyślnie d_pol(gl) — do lica korpusu; więcej = wysunięty nad fronty)
// gora_do_sciany — wieniec górny (blat) dochodzi do ściany: zaczyna się na Y=0 zamiast przed HDF, HDF kończy się
//   pod nim (blat modułu 3 zasłania kanał za HDF od góry, bez listwy maskującej)
//
// Konstrukcja zależy od tego, gdzie idzie ciężar (AGENTS.md pkt 7):
//  - stojący: wieńce na całą szerokość; boki stoją NA wieńcu dolnym, wieniec górny leży na bokach —
//    ciężar przechodzi przez wieńce na nóżki;
//  - wiszący: boki na całą wysokość, wieńce dolny i górny WPUSZCZONE MIĘDZY boki i przykręcone do nich —
//    szafka wisi na bokach (zawieszki przykręcone do boków), więc wieńce i półki obciążają boki.
//    Wieniec dolny dochodzi do ściany (brak wlotu powietrza od dołu, nie widać szczeliny).
//
// Checklista skrzynki (AGENTS.md pkt 10): wieniec dolny ✓, 2 boki ✓, wieniec górny ✓, tył HDF ✓,
// przód = drzwiczki w modułach 1, 2, 3 (osobne moduły frontów) albo otwarty (szafki wiszące 4a–4c).
//
// Okleina (AGENTS.md, "Standardy okleiny"): przednie krawędzie boków, wieńców i półek (widoczne po otwarciu
// drzwiczek albo w otwartych szafkach); dolne krawędzie boków szafek wiszących (widać je od dołu); bez okleiny
// krawędzie przy ścianie, przy HDF i przy innych płytach. Wieńce mają widoczny przód, więc oklejone są też
// oba ich końce (pkt 7), także przy bokach i przy sąsiednim module. Tył wieńców bez okleiny: wierzch wieńców
// górnych na wys. TOP (276) jest niewidoczny, a blat modułu 3 dochodzi tylną krawędzią do ściany.
module korpus(r, z0, z1, z_polek, gl = GL, wiszacy = false, dol_miedzy = false, gora_miedzy = false, gl_gory = undef,
              gora_do_sciany = false) {
    dp = d_pol(gl);
    glg = gl_gory == undef ? dp : gl_gory;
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
    okl_w = ["+Y", "+X", "-X"];   // okleina wieńców: przód i oba końce

    // wieniec dolny
    if (wiszacy)
        plyta([sw(dm), gl, T], [xw(dm), 0, z0], okleina = okl_w, nazwa = "wieniec dolny szafki wiszącej");   // do ściany
    else
        plyta([sw(dm), dp, T], [xw(dm), Y_KORP, z0], okleina = okl_w,
              nazwa = "wieniec dolny"); // za nim szczelina wlotowa 2,3 cm
    // wieniec górny (blat modułu 3: do ściany)
    y_gory = gora_do_sciany ? 0 : Y_KORP;
    plyta([sw(gm), glg + Y_KORP - y_gory, T], [xw(gm), y_gory, z1 - T], okleina = okl_w,
          nazwa = wiszacy ? "wieniec górny szafki wiszącej" : "wieniec górny");
    // boki — do ściany (Y=0..gl), zasłaniają kanał za HDF
    for (xb = [x0, x0 + s - T]) {
        if (wiszacy)
            plyta([T, gl, h_bok], [xb, 0, z_bok], okleina = ["+Y", "-Z"], nazwa = "bok szafki wiszącej");
        else
            plyta([T, gl, h_bok], [xb, 0, z_bok], okleina = ["+Y"], nazwa = "bok");
    }
    // tył HDF — we frezie w bokach, SZCZ od ściany (przybity do tylnych krawędzi wieńców);
    // w wiszących stoi na wieńcu dolnym, który dochodzi do ściany; pod blatem dochodzącym do ściany kończy się pod nim
    z_hdf0 = wiszacy ? z0 + T : z0;
    z_hdf1 = gora_do_sciany ? z1 - T : z1;
    plyta([s - 2*T + 2*FREZ, TB, z_hdf1 - z_hdf0], [x0 + T - FREZ, SZCZ, z_hdf0], nazwa = "tył HDF");
    // półki — stałe, przykręcane przez boki
    for (zp = z_polek) plyta([s - 2*T, dp, T], [x0 + T, Y_KORP, zp], okleina = ["+Y"], nazwa = "półka");
}

// === Moduł 1: kolumna dolna (3 przedziały na segregatory + przedział na drukarkę, drzwiczki) ===
module kolumna_dolna_korpus() {
    korpus(KOL, NOZ, PODZ, POLKI_KOL1, gora_miedzy = true);   // wieniec górny między bokami (styk z modułem 2)
}

// === Moduł 2: kolumna górna (stoi na module 1; segregatory, 3 przedziały, drzwiczki) ===
module kolumna_gorna_korpus() {
    // wieniec dolny między bokami (styk z modułem 1)
    korpus(KOL, PODZ, TOP, polki(PODZ, TOP, 3), dol_miedzy = true);
}

// === Blenda przy lewej ścianie: gładki MDF lakierowany 18 mm (jak fronty, bez frezu) w płaszczyźnie drzwiczek kolumny,
// na całą wysokość kolumny ===
// Zasłania 3 cm szczeliny między ścianą a kolumną; dzięki niej drzwiczki (zawiasy od strony ściany) otwierają się
// ponad 90°, nie zahaczając o ścianę. Mocowana do boku kolumny przez listewki dystansowe (nie rysowane).
module blenda() {
    // MDF lakierowany: krawędzie lakierowane, bez okleiny
    plyta([BLENDA, T, TOP - NOZ], [xm(BLENDA), GL, NOZ], okleina = "brak", material = MAT_FRONT, nazwa = "blenda");
}

// === Moduł 3: szafka pod wnęką (3 szuflady); wieniec górny = blat wnęki ===
module szafka_pod_wneka_korpus() {
    // półka w linii z pierwszą półką kolumny
    // bez półek (same szuflady); blat od ściany do lica frontów — zasłania kanał za HDF, kable przez przepust w blacie
    korpus(SZ3, NOZ, BLAT, [], gl_gory = d_pol(GL) + T, gora_do_sciany = true);
}

// === Moduły 4a–4c: trzy osobne szafki wiszące (otwarte), każda na dwóch zawieszkach ===
module szafki_wiszace_korpus() {
    korpus(W4A, PODZ, TOP, polki(PODZ, TOP, 4), gl = GL_W, wiszacy = true);
    korpus(W4B, PODZ, TOP, polki(PODZ, TOP, 3), gl = GL_W, wiszacy = true);
    korpus(W4C, PODZ, TOP, polki(PODZ, TOP, 3), gl = GL_W, wiszacy = true);
}

// Zawieszki i szyny szafek wiszących (okucia, nie formatki). Na każdą szafkę dwie zawieszki, po jednej przy każdym
// boku w tylnym górnym rogu, i jedna szyna zawieszkowa w kanale za HDF, na szerokość szafki w świetle (boki
// dochodzą do ściany, więc szyna nie może przechodzić przez nie). Szyny trzech szafek na jednej wysokości.
module zawieszki_szafek() {
    z_zaw = TOP - T - ZAW[2];
    for (r = [W4A, W4B, W4C]) {
        x0 = x0m(r);
        s = szer(r);
        color("WhiteSmoke") for (xz = [x0 + T, x0 + s - T - ZAW[0]]) {
            translate([xz, Y_KORP, z_zaw]) cube(ZAW);                                   // korpus zawieszki
            translate([xz + 0.3, SZYNA[0], TOP - T - 1.5]) cube([ZAW[0] - 0.6, Y_KORP - SZYNA[0], 1]);  // hak przez HDF
        }
        color("Silver") translate([x0 + T, 0, TOP - T - 1.5 - SZYNA[1]]) cube([s - 2*T, SZYNA[0], SZYNA[1]]);  // szyna
        echo("OKUCIE", "zawieszka", "zawieszka szafki wiszącej, narożna, z regulacją", 2);
        echo("OKUCIE", "szyna zawieszkowa", str("szyna zawieszkowa stalowa, dł. ", s - 2*T, " cm"), 1);
    }
}

// === Nóżki regulowane 10 cm pod modułami 1 i 3 (nie formatki) ===
module nozki() {
    for (m = [[KOL, GL], [SZ3, GL]])
        for (xs = [m[0][0] + 4, m[0][1] - 4], y = [Y_KORP + 3, m[1] - 4])
            translate([xm(xs), y, 0]) cylinder(h = NOZ, r = 1.5, $fn = 24);
}

// === Fronty (drzwiczki i front szuflady nakładane, MDF lakierowany 18 mm z frezem-ramką, lico na Y = gl..gl+T) ===

// drzwiczki na pole x_spec [a,b] i wysokość [z0,z1]; szczeliny wg standardu (front_zakres z libs/plyta.scad):
// sx = [sąsiad z lewej, sąsiad z prawej], sz = [sąsiad pod, sąsiad nad] ("front", "wolna", "blenda", "korpus"...)
// ramka — odległość frezu-ramki od krawędzi (pojedynczy rowek, front_frezowany z libs/plyta.scad)
module drzwiczki(a, b, z0, z1, sx, sz, gl = GL, ramka = RAMKA_DRZWI, nazwa = "drzwiczki") {
    zx = front_zakres(a, b, sx[0], sx[1]);     // w x_spec (od lewej)
    zz = front_zakres(z0, z1, sz[0], sz[1]);
    front_frezowany([zx[1], T, zz[1]], [xm(zx[0] + zx[1]), gl, zz[0]], ramka = ramka, podwojny = false,
                    okleina = "brak", material = MAT_FRONT, nazwa = nazwa);
}

module kolumna_fronty() {
    // moduł 1: dwoje drzwiczek, styk na osi drugiej półki (ok. 83,5); drukarka za górnymi; zawiasy po lewej (od ściany)
    // Z lewej blenda (pełna szczelina). Z prawej dolne drzwiczki sąsiadują z frontami szuflad modułu 3 (po 2 mm);
    // wyżej nie ma frontu, ale wszystkie drzwiczki kolumny mają tę samą szerokość, żeby krawędzie były w jednej linii.
    // Dół nad nóżkami i góra (1 cm pod sufitem) równo z korpusem.
    sx = ["blenda", "front"];
    z_styk = POLKI_KOL1[1] + T/2;
    drzwiczki(KOL[0], KOL[1], NOZ, z_styk, sx, ["wolna", "front"]);
    drzwiczki(KOL[0], KOL[1], z_styk, PODZ, sx, ["front", "front"]);
    // moduł 2: jedne drzwiczki na całą wysokość
    drzwiczki(KOL[0], KOL[1], PODZ, TOP, sx, ["front", "wolna"]);
}

module szafka_pod_wneka_fronty() {
    // 3 szuflady o równych frontach na całą szerokość, pod blatem (blat wysunięty do lica frontów).
    // Szczeliny: z lewej drzwiczki kolumny ("front"), z prawej nic (równo z korpusem); dół równo z korpusem,
    // między frontami 4 mm, pod blatem 4 mm — fronty równej wysokości hf.
    hf = (BLAT - T - NOZ - 3 * SZ) / 3;
    for (i = [0 : 2]) {
        z0 = NOZ + i * (hf + SZ);
        drzwiczki(SZ3[0], SZ3[1], z0, z0 + hf, ["front", "wolna"], ["wolna", "wolna"], ramka = RAMKA_SZUFL,
                  nazwa = "front szuflady");
    }
}

// Szuflady modułu 3: klasa standard (pokój), GTV AXIS PRO (libs/szuflady.md), 3 w pionie między wieńcem dolnym
// a blatem, bez półek. Miejsce dla każdej = 1/3 światła (21,0) → najwyższa mieszcząca się wysokość C (bok 168 mm,
// min. 198 mm w pionie wg GTV). NL — największa w głębokości w świetle od lica (GL) do HDF (Y_KORP): 37,7 → 35
// (AXIS PRO: NL + 10 mm). Szuflada (74,7) jest szersza niż NL, więc GTV zaleca synchronizator — szuflada() dodaje go
// do okuć. AXIS PRO to domyślny system GTV (bez relingów). Cichy domyk (fronty z uchwytem).
SZ_SYSTEM = "axis";
SZ_PODZIALKA = (BLAT - T - (NOZ + T)) / 3;
SZ_WYS = szuflada_max_wys(SZ_SYSTEM, SZ_PODZIALKA);      // -> "C"
SZ_NL = szuflada_nl(SZ_SYSTEM, d_pol(GL), h = SZ_WYS);   // -> 35

// Szuflady ruszają się z frontami, więc rysujemy je razem z nimi (POKAZ_FRONTY). Boki stalowe, z płyty 16 mm
// dno (bez okleiny) i tył (oklejona górna krawędź); okucia w logu jako "OKUCIE".
module szafka_pod_wneka_szuflady() {
    for (i = [0 : 2])
        translate([x0m(SZ3) + T, GL, NOZ + T + i * SZ_PODZIALKA])
            szuflada(SZ_SYSTEM, lw = szer(SZ3) - 2*T, nl = SZ_NL, h = SZ_WYS, gl = d_pol(GL),
                     nazwa = str("szuflada ", i + 1), kolor = "Sienna");
}
