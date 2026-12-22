use <../libs/plyta.scad>

// Wiatrołap – siedzisko: model OpenSCAD (faza 2). Specyfikacja: wiatrolap_siedzisko.md, schemat: spec/preview.png.
// Jednostki: cm.
//
// Osie:
//  - Y: od ściany głównej (z drzwiami do garażu, Y=0) w głąb wiatrołapu.
//  - Z: od podłogi w górę.
//  - X: liczony od PRAWEGO narożnika ściany głównej. Specyfikacja podaje x_spec od lewego narożnika (tak, jak widzi
//    obserwator w wiatrołapie), a dla kamery "obserwator w pokoju" (forward=-Y, up=+Z) prawo na ekranie to -X
//    (patrz .ai/lessons/openscad-x-lewo-prawo-kamera.md). Dlatego X = W - x_spec; pozycje podajemy w x_spec i
//    przeliczamy funkcją xm(). Ściana lewa (z drzwiami wejściowymi) leży na X = W.
//
// Konstrukcja (spec, sekcja 3):
//  - słupek w narożniku: plecy 18 mm na całą wysokość i szerokość (kręgosłup), bez prawego boku, bok lewy tylko
//    w dole (z wycięciem na gniazdko) i w górze; w środku drzwi narożne L wpuszczone przed plecy; nad korpusem
//    maskownica zabudowy do sufitu (front + bok);
//  - dwa siedziska bez wieńca dolnego (boki stoją na płytkach), bez HDF – przykręcone kątownikami do płyty na ścianie;
//  - płyta 18 mm na ścianie od podłogi do 190, dosunięta do pleców słupka; na niej haczyki i półka 20.
// Tył HDF: ODSTĘPSTWO od standardu (uzgodnione w spec): słupek ma plecy 18 mm, siedziska nie mają tyłu.

// === Wymiary otoczenia ===
W = 350;              // szerokość ściany głównej
H = 275;              // wysokość pomieszczenia
GLEB = 200;           // od ściany głównej do frontu szafy naprzeciw (ok.)
GAR = [224, 311];     // drzwi do garażu (x_spec), wys. 207
GAR_H = 207;
ZAB = [21.5, 16, 19]; // zabudowa w lewym górnym narożniku: szer. (x_spec od 0), głęb. (Y), wys. (od sufitu) – pomiar 2026-12-20
WE = [41, 181];       // drzwi wejściowe na ścianie lewej (Y od narożnika), wys. 219
WE_H = 219;
// osprzęt na ścianie lewej: [y0, y1, z0, z1]
GNIAZDKO = [15.5, 23.5, 24, 32];
WLACZNIKI = [23, 31, 103, 127];
ROZDZ = [0, 18.5, 103, 123];
ALARM = [4, 16, 138, 149];

// === Wymiary mebla ===
T = 1.8;              // płyta 18 mm (korpus, fronty, płyta na ścianie)
SZ_FR = 0.2;          // szczelina drzwi (na obwodzie)

SL_W = 24;            // słupek: wzdłuż ściany głównej (x_spec 0..24); maskownica w środku 22,2 ≥ zabudowa 21,5 + luz
SL_D = 22;            // słupek: wzdłuż ściany lewej (Y 0..22); min 20,3 (rozdzielnica + drzwi), max 22,5 (włączniki)
SL_TOP = H - ZAB[2];  // korpus słupka do 256, pod zabudowę (przekątna ok. 257 – da się postawić)
SL_ZAMK = [90, 175];  // część zamknięta drzwiami L (rozdzielnica 103–123, alarm 138–149)
SL_POLKI = [50, 216]; // półki w otwartym dole i górze (poza gniazdkiem 24–32)
MASK_TOP = H;         // maskownica docinana do sufitu na miejscu
WYC_GN = [GNIAZDKO[0] - 1, GNIAZDKO[2] - 1, GNIAZDKO[3] + 1]; // wycięcie w boku lewym: od y, z0, z1 (do frontu)

SIEDZ_Y = T + 0.2;    // siedziska tuż przed płytą na ścianie
SIEDZ_D = 35;         // głębokość siedzisk
// siedziska od lewej: [x0_spec, x1_spec, wierzch płyty siedziska, grubość poduszki]
SIEDZ = [[SL_W, SL_W + 80, 42, 5],      // dorośli – z poduszką 47
         [SL_W + 80, SL_W + 160, 30, 3]];  // dzieci (ok. 5 lat) – z poduszką 33
N_POZ = 2;            // poziomy na buty: podłoga + jedna półka

PL = [SL_W, SL_W + 160]; // płyta na ścianie (x_spec)
PL_TOP = 190;            // wierzch płyty = wierzch półki
POLKA_D = 20;            // półka na szaliki i czapki (bez rantu)
HAK_DOR = 170; HAK_DZ = 115; HAK_ROZST = 20;
HAK_START = 50;          // pierwszy haczyk dorosłych poza zasięgiem otwartych drzwi L (do ok. 42 od narożnika)

POKAZ_OTOCZENIE = true;  // false = sam mebel (-D POKAZ_OTOCZENIE=false)
POKAZ_FRONTY = true;     // false = bez drzwi L (-D POKAZ_FRONTY=false)

// === Funkcje pomocnicze ===
function xm(x_spec) = W - x_spec;   // x_spec -> X modelu
// doły półek dzielących wysokość pod siedziskiem (bez wieńca dolnego, od podłogi) na n równych poziomów
function poziom_buty(wys, n) = (wys - T - (n - 1) * T) / n;
function polki_buty(wys, n) = [for (i = [1 : n - 1]) i * poziom_buty(wys, n) + (i - 1) * T];

// płyta o wymiarach w układzie specyfikacji: x_spec od xs0 do xs1, y od y0 (głęb. dy), z od z0 (wys. dz).
// okleina/nazwa — jak w plyta(); uwaga na oś X: X modelu = W - x_spec, więc "+X" to krawędź LEWA (od strony
// x_spec = xs0, ściany lewej), a "-X" — krawędź PRAWA (x_spec = xs1).
//
// Okleina (AGENTS.md, "Standardy okleiny"): krawędzie widoczne (przednie, prawe krawędzie słupka bez prawego
// boku, wolne końce siedzisk, płyty i półki), drzwi L na obwodzie (bez krawędzi sklejenia skrzydeł). Wiatrołap
// to strefa mokra: dolne krawędzie stojące na płytkach oklejone (ABS 2 mm). Bez okleiny krawędzie przy ścianach,
// suficie (maskownica docinana na miejscu) i przy innych płytach — poza wieńcami (wieniec górny słupka,
// siedziska), w których oklejone są też krawędzie stykające się z widoczną (pkt 7).
module plyta_s(xs0, xs1, y0, dy, z0, dz, okleina, nazwa) {
    plyta([xs1 - xs0, dy, dz], [xm(xs1), y0, z0], okleina = okleina, nazwa = nazwa);
}

assert(SL_D <= WLACZNIKI[0] - 0.5, "słupek zachodzi na włączniki");
assert(SL_D - T >= ROZDZ[1], "rozdzielnica nie mieści się za drzwiami słupka");
assert(SIEDZ[1][1] <= GAR[0], "siedziska wchodzą w drzwi do garażu");
assert(SL_W - T >= ZAB[0] + 0.5, "bok maskownicy wchodzi w zabudowę");
assert(SL_D - T >= ZAB[1] + 0.5, "front maskownicy wchodzi w zabudowę");
assert(sqrt(pow(max(SL_W, SL_D), 2) + pow(SL_TOP, 2)) < H - 1, "korpusu słupka nie da się postawić pod sufitem");

// === Scena ===
if (POKAZ_OTOCZENIE) otoczenie();

color("BurlyWood")   slupek_korpus();
color("Peru")        maskownica();
color("Tan")         siedziska();
color("Wheat")       plyta_na_scianie();
color("SteelBlue")   poduszki();
color("DimGray")     haczyki();
if (POKAZ_FRONTY) color("SaddleBrown") drzwi_L();

// === Otoczenie (nie produkt) ===
module otoczenie() {
    g = 10;
    color([0.7, 0.7, 0.7, 0.3]) {
        translate([-g, -g, -1]) cube([W + 2*g, GLEB + g, 1]);                  // podłoga (płytki)
        difference() {                                                       // ściana główna z drzwiami do garażu
            translate([-g, -g, 0]) cube([W + 2*g, g, H]);
            translate([xm(GAR[1]), -g - 1, 0]) cube([GAR[1] - GAR[0], g + 2, GAR_H]);
        }
        translate([-g, 0, 0]) cube([g, GLEB, H]);                            // narożnik po prawej
        difference() {                                                       // ściana lewa z drzwiami wejściowymi
            translate([W, 0, 0]) cube([g, GLEB, H]);
            translate([W - 1, WE[0], 0]) cube([g + 2, WE[1] - WE[0], WE_H]);
        }
        difference() {                                                       // sufit – ramka 5 cm przy ścianach
            translate([-g, -g, H]) cube([W + 2*g, GLEB + g, 1]);
            translate([5, 5, H - 1]) cube([W - 10, GLEB, 3]);
        }
        translate([0, GLEB, 0]) cube([W, 2, 0.5]);                           // linia frontu szafy naprzeciw (pas na podłodze; ściana zasłoniłaby widok z przodu)
    }
    color([0.5, 0.5, 0.5, 0.6]) {
        translate([xm(ZAB[0]), 0, H - ZAB[2]]) cube([ZAB[0], ZAB[1], ZAB[2]]);  // zabudowa (schowana w maskownicy)
        // osprzęt na ścianie lewej (grubość 1 cm przed licem)
        for (e = [GNIAZDKO, WLACZNIKI, ALARM]) translate([W - 1, e[0], e[2]]) cube([1, e[1] - e[0], e[3] - e[2]]);
        translate([W - 0.3, ROZDZ[0], ROZDZ[2]]) cube([0.3, ROZDZ[1] - ROZDZ[0], ROZDZ[3] - ROZDZ[2]]);  // podtynkowa
    }
}

// === Słupek w narożniku: korpus ===
module slupek_korpus() {
    // plecy 18 mm na całą wysokość korpusu i szerokość słupka – kręgosłup, na nich zawiasy drzwi L
    plyta_s(0, SL_W, 0, T, 0, SL_TOP, okleina = ["-X", "-Z"], nazwa = "plecy słupka");   // prawa krawędź widoczna nad płytą na ścianie
    // bok lewy – dół (z wycięciem na gniazdko od frontu) i góra; w środku rozdzielnica i alarm na ścianie
    difference() {
        plyta_s(0, T, T, SL_D - T, 0, SL_ZAMK[0] - T, okleina = ["+Y", "-Z"], nazwa = "bok lewy słupka – dół");
        translate([xm(T) - 1, WYC_GN[0], WYC_GN[1]]) cube([T + 2, SL_D, WYC_GN[2] - WYC_GN[1]]);
    }
    plyta_s(0, T, T, SL_D - T, SL_ZAMK[1] + T, SL_TOP - T - SL_ZAMK[1] - T, okleina = ["+Y"], nazwa = "bok lewy słupka – góra");
    // półki nad i pod drzwiami (leżą na boku lewym), wieniec górny, półki w otwartych częściach (między bokiem a krawędzią)
    // okleina: przód i prawa krawędź (słupek nie ma prawego boku)
    plyta_s(0, SL_W, T, SL_D - T, SL_ZAMK[0] - T, T, okleina = ["+Y", "-X"], nazwa = "półka słupka pełna");
    plyta_s(0, SL_W, T, SL_D - T, SL_ZAMK[1], T, okleina = ["+Y", "-X"], nazwa = "półka słupka pełna");
    // wieniec górny: przód i oba końce (AGENTS.md, okleina pkt 7 — lewy koniec przy ścianie też); tył przy plecach,
    // wierzch pod maskownicą
    plyta_s(0, SL_W, T, SL_D - T, SL_TOP - T, T, okleina = ["+Y", "+X", "-X"], nazwa = "wieniec górny słupka");
    for (z = SL_POLKI) plyta_s(T, SL_W, T, SL_D - T, z, T, okleina = ["+Y", "-X"], nazwa = "półka słupka otwarta");
}

// maskownica zabudowy 256–275: bok prawy na całą głębokość (plecy kończą się pod zabudową) i front między nim a ścianą
module maskownica() {
    // góra docinana do sufitu na miejscu, dół na wieńcu górnym, tył przy ścianie — widoczny tylko przód boku
    plyta_s(SL_W - T, SL_W, 0, SL_D, SL_TOP, MASK_TOP - SL_TOP, okleina = ["+Y"], nazwa = "maskownica – bok");
    plyta_s(0, SL_W - T, SL_D - T, T, SL_TOP, MASK_TOP - SL_TOP, okleina = "brak", nazwa = "maskownica – front");
}

// drzwi narożne L (fronty): skrzydło boczne wpuszczone przed plecy, w licu ich krawędzi (zawiasy puszkowe
// wpuszczane na licu pleców), skrzydło frontowe sklejone z nim pod kątem 90°; między półkami 90 i 175
module drzwi_L() {
    z0 = SL_ZAMK[0] + SZ_FR; dz = SL_ZAMK[1] - SL_ZAMK[0] - 2 * SZ_FR;
    plyta_s(SL_W - T, SL_W, T + SZ_FR, SL_D - T - SZ_FR, z0, dz, okleina = "wszystkie",
            nazwa = "drzwi L – skrzydło boczne");                                       // skrzydło boczne
    plyta_s(0.5, SL_W - T, SL_D - T, T, z0, dz, okleina = ["+X", "+Z", "-Z"],
            nazwa = "drzwi L – skrzydło frontowe");   // skrzydło frontowe (0,5 luzu do ściany lewej); -X = sklejenie
}

// === Siedziska: boki na płytkach, siedzisko na bokach, jedna półka – 2 poziomy na buty ===
module siedziska() {
    for (s = SIEDZ) {
        x0 = s[0]; x1 = s[1]; wys = s[2];
        plyta_s(x0, x0 + T, SIEDZ_Y, SIEDZ_D, 0, wys - T, okleina = ["+Y", "-Z"], nazwa = "bok siedziska");   // bok lewy
        plyta_s(x1 - T, x1, SIEDZ_Y, SIEDZ_D, 0, wys - T, okleina = ["+Y", "-Z"], nazwa = "bok siedziska");   // bok prawy
        // siedzisko (w roli wieńca górnego, AGENTS.md okleina pkt 7): przód i oba końce, także lewy przy wyższym
        // boku sąsiedniego siedziska; tył też — wierzch jest widoczny, a siedzisko nie ma HDF
        plyta_s(x0, x1, SIEDZ_Y, SIEDZ_D, wys - T, T, okleina = "wszystkie", nazwa = "siedzisko");          // siedzisko
        for (z = polki_buty(wys, N_POZ)) plyta_s(x0 + T, x1 - T, SIEDZ_Y, SIEDZ_D, z, T, okleina = ["+Y"], nazwa = "półka na buty");
    }
}

module poduszki() {
    for (s = SIEDZ) translate([xm(s[1]) + 1, SIEDZ_Y + 1, s[2]]) cube([s[1] - s[0] - 2, SIEDZ_D - 2, s[3]]);
}

// === Płyta na ścianie (od podłogi do 190) i półka na szaliki/czapki ===
module plyta_na_scianie() {
    // płyta: lewa krawędź przy plecach słupka; prawa, górna i dolna (płytki) oklejone
    plyta_s(PL[0], PL[1], 0, T, 0, PL_TOP, okleina = ["-X", "+Z", "-Z"], nazwa = "płyta na ścianie");
    // półka: przód i oba końce (z lewej otwarta góra słupka)
    plyta_s(PL[0], PL[1], T, POLKA_D - T, PL_TOP - T, T, okleina = ["+Y", "+X", "-X"], nazwa = "półka na szaliki");
}

module haczyki() {
    for (x = [HAK_START : HAK_ROZST : PL[1] - 5]) hak(x, HAK_DOR);
    for (x = [SIEDZ[1][0] + 10 : HAK_ROZST : SIEDZ[1][1] - 5]) hak(x, HAK_DZ);
}
module hak(x_spec, z) {
    translate([xm(x_spec), T, z]) rotate([-90, 0, 0]) cylinder(h = 6, r = 0.6, $fn = 12);
    translate([xm(x_spec), T + 6, z]) cylinder(h = 2, r = 0.6, $fn = 12);
}
