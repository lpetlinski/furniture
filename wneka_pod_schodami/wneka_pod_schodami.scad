use <../libs/plyta.scad>

// Wymiary wnęki i konstrukcji (cm), patrz wneka_pod_schodami.md
//
// Orientacja osi X: obserwator stojący w pokoju i patrzący na wnękę ma kamerę
// forward=-Y, up=+Z — przy takim ustawieniu "prawo" na ekranie odpowiada
// kierunkowi -X (patrz .ai/lessons/openscad-x-lewo-prawo-kamera.md). Dlatego
// X rośnie od strony PRAWEJ (ściana z drzwiami, regał) do strony LEWEJ
// (szafa) — czyli wzrost X = ruch w lewo na renderze "z przodu", a nie w
// prawo. To jest zamierzone i zweryfikowane renderem; nie "poprawiaj" tego
// z powrotem bez ponownego sprawdzenia kamerą.
W = 285;           // cała szerokość wnęki
D = 105;           // głębokość wnęki
T = 1.8;           // grubość płyty korpusowej (18mm)
TB = 0.3;          // grubość HDF tyłu (3mm)
H_COKOL = 8;       // wysokość cokołu
ZAK = 0.75 * T;    // zakładka płyty HDF na wieńce/ścianki (żeby dało się przybić, ale nie wystawała poza mebel)
D_KORP = D - TB;   // głębokość korpusu (wieńce/ścianki/wieko) — tył HDF jest doklejony od zewnątrz, od strony ściany, więc korpus jest o jego grubość krótszy, żeby całość (korpus + tył) zmieściła się w głębokości D
LUZ_WIEKA = 0.5;           // 5mm luzu z każdej strony wieka, żeby nie obcierało o otaczające meble
GL_LISTWY_ZAWIASOWEJ = 10; // głębokość stałej listwy z tyłu wieka, na której przykręcane są zawiasy

// Kolejność od X=0 (prawa strona wnęki, ściana z drzwiami) do X=W (lewa strona, szafa)
X_REGAL = 0;         SZ_REGAL = 45;
X_SKRZ2 = 0;         SZ_SKRZ2 = 112;      // 45 (płyta stała pod regałem) + 67 (wieko)
SZ_PLYTA2 = 45;      SZ_WIEKO2 = 67;      // plyta2 sąsiaduje z regałem (X niskie), wieko2 ze skrzynią 1 (X wysokie)
X_SKRZ1 = X_SKRZ2 + SZ_SKRZ2;   SZ_SKRZ1 = 66;              // 112
X_SZAFA = X_SKRZ1 + SZ_SKRZ1;   SZ_SZAFA = 107;  H_SZAFA = 140.5;   // 178
H_SKRZYNIA = 45;                          // wysokość skrzyń (z cokołem)
H_REGAL = 225;                             // całkowita wysokość regału ze skrzynią 2 — ograniczona skosem sufitu: przy otwartym/dalszym brzegu regału (X=SZ_REGAL=45, licząc od ściany) skos daje tylko ok. 226cm, więc 225cm zostawia ok. 1cm luzu (dawniej błędnie 228cm, czyli nad skosem)

POKAZ_OTOCZENIE = true;   // false = sam mebel, bez ścian/sufitu/adnotacji (używane przy renderach: -D POKAZ_OTOCZENIE=false)
POKAZ_FRONTY = true;      // false = bez frontów (drzwi szafy, wieka skrzyń + leżące na nich siedzisko), widać wnętrza korpusów

if (POKAZ_OTOCZENIE) sciany();

color("LightSkyBlue") szafa_korpus();
color("BurlyWood")    skrzynie_korpus();
color("PaleGreen")    regal_korpus();
color("DimGray")      cokol();
if (POKAZ_FRONTY) {
    color("SkyBlue")    szafa_fronty();
    color("SandyBrown") skrzynie_wieka();
    color("LightPink")  siedzisko();
}

// === Ograniczenia otoczenia (nie produkt) ===

module sciany() {
    grubosc = 10;
    wys_sciany = 270;

    color([0.7, 0.7, 0.7, 0.35]) {
        // podłoga
        translate([-grubosc, -grubosc, -1]) {
            cube([W + 2*grubosc, D + 2*grubosc, 1]);
        }
        // ściana prawa (z drzwiami wejściowymi) — przy regale, X niskie
        translate([-grubosc, 0, 0]) {
            cube([grubosc, D, wys_sciany]);
        }
        // ściana tylna
        translate([0, -grubosc, 0]) {
            cube([W, grubosc, wys_sciany]);
        }
        // ściana lewa — przy szafie, X wysokie
        translate([W, 0, 0]) {
            cube([grubosc, D, wys_sciany]);
        }
        // sufit skośny (schody) — płasko na 140,5 na odcinku szafy [X_SZAFA,W], dalej skos w dół do 255 przy ścianie prawej (X=0)
        rotate([90, 0, 0]) {
            translate([0, 0, -D]) {
                linear_extrude(height = D) {
                    polygon([[X_SZAFA, H_SZAFA], [W, H_SZAFA], [W, wys_sciany], [0, wys_sciany], [0, 255]]);
                }
            }
        }
    }

    // zasięg otwartych drzwi wejściowych w prawej ścianie (85cm, przy X=0) — adnotacja, nie element mebla
    color([1, 0, 0, 0.25]) {
        translate([0, D, 0]) {
            cube([85, 85, 0.3]);
        }
    }
}

// === Szafa za drzwiami (odkurzacze, mop, wiadro, chemia) — w rogu przy ścianie lewej i tylnej ===

module szafa_korpus() {
    z0 = H_COKOL;
    topZ = H_SZAFA;
    z_sciana = z0 + T;
    wys = topZ - 2*T - z0;

    // wieniec dolny — na całą szerokość i głębokość korpusu (D_KORP); ścianki boczne stoją na nim (nie na nóżkach/wkrętach)
    plyta([SZ_SZAFA, D_KORP, T], [X_SZAFA, TB, z0]);
    // wieniec górny — na całą szerokość szafy, sięga do ściany lewej (bez odstępu)
    plyta([SZ_SZAFA, D_KORP, T], [X_SZAFA, TB, topZ - T]);
    // ścianki boczne
    plyta([T, D_KORP, wys], [X_SZAFA, TB, z_sciana]);
    plyta([T, D_KORP, wys], [X_SZAFA + SZ_SZAFA - T, TB, z_sciana]);
    // tył HDF, doklejony od zewnątrz (od ściany, Y=0) — korpus zaczyna się za nim, od Y=TB (patrz D_KORP)
    plyta_hdf_tyl(SZ_SZAFA - 2*T, wys, X_SZAFA + T, z_sciana);
}

module szafa_fronty() {
    z0 = H_COKOL;
    wys = H_SZAFA - z0;
    szczelina = 0.4;
    szer_drzwi = (SZ_SZAFA - szczelina) / 2;

    // drzwi wpuszczane (nie nakładane) — kończą się na tej samej głębokości Y = D co front
    // skrzyni i widoczny bok regału (wspólna, płaska linia frontu całej zabudowy)
    front_frezowany([szer_drzwi, T, wys], [X_SZAFA, D - T, z0]);
    front_frezowany([szer_drzwi, T, wys], [X_SZAFA + szer_drzwi + szczelina, D - T, z0]);
}

// === Skrzynie 1 i 2 (otwierane od góry, wspólne wnętrze skrzyni 2 ciągnie się pod regał) ===

module skrzynka_box(x0, szer) {
    z0 = H_COKOL;
    topZ = H_SKRZYNIA;
    z_sciana = z0 + T;
    wys = topZ - 2*T - z0;

    // wieniec dolny — na całą szerokość i głębokość korpusu (D_KORP); ścianki boczne stoją na nim
    plyta([szer, D_KORP, T], [x0, TB, z0]);
    // ścianki boczne
    plyta([T, D_KORP, wys], [x0, TB, z_sciana]);
    plyta([T, D_KORP, wys], [x0 + szer - T, TB, z_sciana]);
    // front (zwrócony do pokoju) — frezowany, widoczny
    front_frezowany([szer - 2*T, T, wys], [x0 + T, D - T, z_sciana]);
    // tył HDF, doklejony od zewnątrz (od ściany, Y=0) — korpus zaczyna się za nim, od Y=TB
    plyta_hdf_tyl(szer - 2*T, wys, x0 + T, z_sciana);
}

module skrzynie_korpus() {
    skrzynka_box(X_SKRZ1, SZ_SKRZ1);
    skrzynka_box(X_SKRZ2, SZ_SKRZ2);
    // listwy zawiasowe są stałe (nieotwierane), więc należą do korpusu, nie do frontów
    listwa_zawiasowa(X_SKRZ1, SZ_SKRZ1, H_SKRZYNIA);
    listwa_zawiasowa(X_SKRZ2 + SZ_PLYTA2, SZ_WIEKO2, H_SKRZYNIA);
}

module skrzynie_wieka() {
    topZ = H_SKRZYNIA;
    wieko(X_SKRZ1, SZ_SKRZ1, topZ);
    wieko(X_SKRZ2 + SZ_PLYTA2, SZ_WIEKO2, topZ);
}

// stała listwa z tyłu otworu skrzyni (nieotwierana), na której przykręcane są zawiasy wieka —
// wieko samo jest pomniejszone o jej głębokość, bo zawias potrzebuje pełnego, stałego oparcia
module listwa_zawiasowa(x0, szer, topZ) {
    plyta([szer, GL_LISTWY_ZAWIASOWEJ, T], [x0, TB, topZ - T]);
}

// wieko skrzyni: pomniejszone o 5mm luzu z każdej strony (żeby nie obcierało o sąsiednie meble)
// i o głębokość listwy zawiasowej od tyłu (patrz listwa_zawiasowa)
module wieko(x0, szer, topZ) {
    plyta([szer - 2*LUZ_WIEKA, D_KORP - GL_LISTWY_ZAWIASOWEJ, T], [x0 + LUZ_WIEKA, TB + GL_LISTWY_ZAWIASOWEJ, topZ - T]);
}

// płyta stała nad częścią skrzyni 2, na której stoi regał (nieotwierana, więc liczy się do korpusu, nie do wiek)
// pełni też rolę wieńca dolnego dla regału — regał stoi na niej, nie na nóżkach
module skrzynia2_plyta_stala() {
    topZ = H_SKRZYNIA;
    plyta([SZ_PLYTA2, D_KORP, T], [X_SKRZ2, TB, topZ - T]);
}

// === Regał (stoi na skrzyni 2, dostęp z boku — otwarta strona zwrócona w stronę skrzyń) ===

module regal_korpus() {
    skrzynia2_plyta_stala();

    z0 = H_SKRZYNIA;
    topZ = H_REGAL;
    wys = topZ - T - z0;
    x_korp = X_REGAL + TB; // korpus regału zaczyna się za tyłem HDF (doklejonym od ściany, patrz D_KORP)
    sz_korp = SZ_REGAL - TB;

    // Regał jest "obrócony bokiem": jego funkcjonalny tył to strona NAPRZECIW otwarcia
    // (czyli strona przy ścianie, X niskie), a obie ścianki "przód/tył" w sensie osi Y
    // (przy ścianie tylnej wnęki i zwrócona do pokoju) są tu funkcjonalnie BOKAMI regału —
    // dostęp jest z trzeciej strony (otwarty bok od skrzyń, X wysokie).

    // tył (HDF) — strona przy ścianie, naprzeciw otwartego boku od skrzyń;
    // zakładka na obie ścianki boczne (Y) i na wieńce (góra / płyta stała skrzyni 2)
    plyta([TB, D - 2*T + 2*ZAK, wys + 2*ZAK], [X_REGAL, T - ZAK, z0 - ZAK]);
    // ścianka boczna przy ścianie tylnej wnęki (lewa, patrząc od strony skrzyń)
    plyta([sz_korp, T, wys], [x_korp, 0, z0]);
    // ścianka boczna zwrócona do pokoju (prawa, patrząc od strony skrzyń) — zamknięta, widoczna, dostęp jest z boku, nie z przodu
    front_frezowany([sz_korp, T, wys], [x_korp, D - T, z0]);
    // góra — na całą szerokość i głębokość regału (wieniec górny), spoczywa na obu ściankach bocznych
    plyta([sz_korp, D, T], [x_korp, 0, topZ - T]);

    // 3 środkowe półki (razem z płytą stałą skrzyni 2 i górą dają 4 równe przestrzenie po 45,75cm)
    // zredukowane o grubość obu ścianek bocznych (Y) — otwarty bok (od skrzyń, X wysokie) sięga do samego brzegu regału
    wysokosc_polki = (topZ - z0) / 4;
    for (i = [1 : 1 : 3]) {
        poziom = z0 + i * wysokosc_polki;
        plyta([sz_korp, D - 2*T, T], [x_korp, T, poziom - T]);
    }
}

// Płyta HDF tyłu z zakładką 3/4 grubości T na otaczające wieńce/ścianki (żeby dało się ją przybić),
// ale bez wystawania poza obrys mebla. szer_wew/wys_wew to wymiary wnęki (światła) między ściankami
// i wieńcami; x0/z0 to narożnik tej wnęki (bez zakładki). zaklad_lewo/prawo pozwala wyłączyć zakładkę
// po stronie, która nie ma własnej ścianki (otwarty bok, np. w regale).
module plyta_hdf_tyl(szer_wew, wys_wew, x0, z0, zaklad_lewo = true, zaklad_prawo = true) {
    dx0 = zaklad_lewo ? ZAK : 0;
    dx1 = zaklad_prawo ? ZAK : 0;
    plyta([szer_wew + dx0 + dx1, TB, wys_wew + 2*ZAK], [x0 - dx0, 0, z0 - ZAK]);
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
    x0 = X_SKRZ2 + SZ_PLYTA2; // początek wieka skrzyni 2 (pomijając część pod regałem)
    szer = SZ_WIEKO2 + SZ_SKRZ1;
    wys_poduszki = 8;
    translate([x0, TB, H_SKRZYNIA]) {
        cube([szer, D_KORP, wys_poduszki]);
    }
}
