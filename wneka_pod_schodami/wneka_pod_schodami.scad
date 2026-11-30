use <../libs/plyta.scad>

// Wymiary wnęki i konstrukcji (cm), patrz wneka_pod_schodami.md
W = 285;           // cała szerokość wnęki
D = 105;           // głębokość wnęki
T = 1.8;           // grubość płyty korpusowej (18mm)
TB = 0.3;          // grubość HDF tyłu (3mm)
H_COKOL = 8;       // wysokość cokołu

X_SZAFA = 0;        SZ_SZAFA = 107;      H_SZAFA = 140.5;
X_SKRZ1 = 107;       SZ_SKRZ1 = 66;
X_SKRZ2 = 173;       SZ_SKRZ2 = 112;     // 67 (wieko) + 45 (pod regałem)
SZ_WIEKO2 = 67;      SZ_PLYTA2 = 45;
H_SKRZYNIA = 45;                          // wysokość skrzyń (z cokołem)
X_REGAL = 240;       SZ_REGAL = 45;
H_REGAL = 228;                             // całkowita wysokość regału ze skrzynią 2

sciany();

color("LightSkyBlue") szafa_korpus();
color("SkyBlue")      szafa_fronty();
color("BurlyWood")    skrzynie_korpus();
color("SandyBrown")   skrzynie_wieka();
color("PaleGreen")    regal_korpus();
color("DimGray")      cokol();
color("LightPink")    siedzisko();

// === Ograniczenia otoczenia (nie produkt) ===

module sciany() {
    grubosc = 10;
    wys_sciany = 270;

    color([0.7, 0.7, 0.7, 0.35]) {
        // podłoga
        translate([-grubosc, -grubosc, -1]) {
            cube([W + 2*grubosc, D + 2*grubosc, 1]);
        }
        // ściana lewa
        translate([-grubosc, 0, 0]) {
            cube([grubosc, D, wys_sciany]);
        }
        // ściana tylna
        translate([0, -grubosc, 0]) {
            cube([W, grubosc, wys_sciany]);
        }
        // ściana prawa
        translate([W, 0, 0]) {
            cube([grubosc, D, wys_sciany]);
        }
        // sufit skośny (schody) — od 140,5 na odcinku [0,107], dalej skos do 255 przy prawej ścianie
        rotate([90, 0, 0]) {
            translate([0, 0, -D]) {
                linear_extrude(height = D) {
                    polygon([[0, H_SZAFA], [X_SKRZ1, H_SZAFA], [W, 255], [W, wys_sciany], [0, wys_sciany]]);
                }
            }
        }
    }

    // zasięg otwartych drzwi wejściowych w prawej ścianie (85cm) — adnotacja, nie element mebla
    color([1, 0, 0, 0.25]) {
        translate([W - 85, D, 0]) {
            cube([85, 85, 0.3]);
        }
    }
}

// === Szafa za drzwiami (odkurzacze, mop, wiadro, chemia) ===

module szafa_korpus() {
    z0 = H_COKOL;
    wys = H_SZAFA - T - z0;

    plyta([T, D, wys], [X_SZAFA, 0, z0]);
    plyta([T, D, wys], [X_SZAFA + SZ_SZAFA - T, 0, z0]);
    plyta([SZ_SZAFA - 2*T, D, T], [X_SZAFA + T, 0, z0]);
    plyta([SZ_SZAFA - 2*T, D, T], [X_SZAFA + T, 0, H_SZAFA - T]);
    plyta([SZ_SZAFA - 2*T, TB, wys - T], [X_SZAFA + T, 0, z0 + T]);
}

module szafa_fronty() {
    z0 = H_COKOL;
    wys = H_SZAFA - z0;
    szczelina = 0.4;
    szer_drzwi = (SZ_SZAFA - szczelina) / 2;

    plyta([szer_drzwi, T, wys], [X_SZAFA, D, z0]);
    plyta([szer_drzwi, T, wys], [X_SZAFA + szer_drzwi + szczelina, D, z0]);
}

// === Skrzynie 1 i 2 (otwierane od góry, wspólne wnętrze skrzyni 2 ciągnie się pod regał) ===

module skrzynka_box(x0, szer) {
    z0 = H_COKOL;
    topZ = H_SKRZYNIA;
    wys = topZ - T - z0;

    plyta([T, D, wys], [x0, 0, z0]);
    plyta([T, D, wys], [x0 + szer - T, 0, z0]);
    plyta([szer - 2*T, D, T], [x0 + T, 0, z0]);
    plyta([szer - 2*T, TB, wys - T], [x0 + T, 0, z0 + T]);
}

module skrzynie_korpus() {
    skrzynka_box(X_SKRZ1, SZ_SKRZ1);
    skrzynka_box(X_SKRZ2, SZ_SKRZ2);
}

module skrzynie_wieka() {
    topZ = H_SKRZYNIA;
    plyta([SZ_SKRZ1, D, T], [X_SKRZ1, 0, topZ - T]);
    plyta([SZ_WIEKO2, D, T], [X_SKRZ2, 0, topZ - T]);
}

// płyta stała nad częścią skrzyni 2, na której stoi regał (nieotwierana, więc liczy się do korpusu, nie do wiek)
module skrzynia2_plyta_stala() {
    topZ = H_SKRZYNIA;
    plyta([SZ_PLYTA2, D, T], [X_SKRZ2 + SZ_WIEKO2, 0, topZ - T]);
}

// === Regał (stoi na skrzyni 2, dostęp z boku — otwarta strona zwrócona w stronę skrzyń) ===

module regal_korpus() {
    skrzynia2_plyta_stala();

    z0 = H_SKRZYNIA;
    topZ = H_REGAL;
    wys = topZ - T - z0;
    szer_pelna = SZ_REGAL - T; // zredukowana o grubość prawego boku (lewa strona otwarta, bez własnego boku)

    // tył (HDF)
    plyta([szer_pelna, TB, wys], [X_REGAL, 0, z0]);
    // front zwrócony do pokoju (zamknięty — dostęp jest z boku, nie z przodu)
    plyta([szer_pelna, T, wys], [X_REGAL, D - T, z0]);
    // prawy bok (przy ścianie)
    plyta([T, D, wys], [X_REGAL + SZ_REGAL - T, 0, z0]);
    // góra
    plyta([SZ_REGAL, D, T], [X_REGAL, 0, topZ - T]);

    // 3 środkowe półki (razem z płytą stałą skrzyni 2 i górą dają 4 równe przestrzenie po 45,75cm)
    wysokosc_polki = (topZ - z0) / 4;
    for (i = [1 : 1 : 3]) {
        poziom = z0 + i * wysokosc_polki;
        plyta([szer_pelna, D, T], [X_REGAL, 0, poziom - T]);
    }
}

// === Cokół (listwy, z kratkami wentylacyjnymi tylko w froncie) ===

module cokol() {
    wsuniecie = 3; // cokół wsunięty względem frontu mebla
    cokol_listwa(X_SZAFA, SZ_SZAFA, wsuniecie);
    cokol_listwa(X_SKRZ1, SZ_SKRZ1, wsuniecie);
    cokol_listwa(X_SKRZ2, SZ_SKRZ2, wsuniecie);
}

// listwa cokołu to płyta (grubość T) stojąca na kant, wsunięta względem frontu
module cokol_listwa(x0, szer, wsuniecie) {
    plyta([szer, T, H_COKOL], [x0, D - wsuniecie - T, 0]);
    kratka_wentylacyjna(x0, szer, wsuniecie);
}

module kratka_wentylacyjna(x0, szer, wsuniecie) {
    liczba = max(2, floor(szer / 25));
    odstep = szer / liczba;
    szer_kratki = odstep * 0.6;
    for (i = [0 : 1 : liczba - 1]) {
        translate([x0 + i * odstep + (odstep - szer_kratki) / 2, D - wsuniecie - T - 0.1, H_COKOL * 0.25]) {
            cube([szer_kratki, 0.1, H_COKOL * 0.5]);
        }
    }
}

// === Siedzisko na wiekach skrzyń (poduszka, element dekoracyjny — nie formatka) ===

module siedzisko() {
    szer = SZ_SKRZ1 + SZ_WIEKO2;
    wys_poduszki = 8;
    translate([X_SKRZ1, 0, H_SKRZYNIA]) {
        cube([szer, D, wys_poduszki]);
    }
}
