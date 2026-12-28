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
W = 286.3;         // cała szerokość wnęki (pomiar 2026-12-28)
D = 104.7;         // głębokość wnęki (pomiar 2026-12-28)
T = 1.8;           // grubość płyty korpusowej (18mm)
TB = 0.3;          // grubość HDF tyłu (3mm)
H_COKOL = 8;       // wysokość cokołu
ZAK = 0.75 * T;    // zakładka płyty HDF na wieńce/ścianki (żeby dało się przybić, ale nie wystawała poza mebel)
D_KORP = D - TB - T; // głębokość korpusu (wieńce/ścianki) — od ściany: tył HDF doklejony od zewnątrz, od pokoju: front 18mm przykręcony do gotowego korpusu; korpus jest krótszy o obie grubości, żeby całość (tył + korpus + front) zmieściła się w głębokości D
Y_FRONT = D - T;     // lico korpusu od strony pokoju = tylna płaszczyzna frontów; fronty leżą w Y = [Y_FRONT, D]
SZ = szczelina_frontu();   // 4mm przerwy między frontami i od innych obiektów (standard, libs/plyta.scad)
GL_LISTWY_ZAWIASOWEJ = 10; // głębokość stałej listwy z tyłu wieka, na której przykręcane są zawiasy
MAT_FRONT = "MDF lakierowany 18 mm"; // fronty frezowane (drzwi szafy, fronty skrzyń, front regału): frez wymaga MDF, krawędzie lakierowane, bez okleiny

// Okleina (AGENTS.md, "Standardy okleiny"): krawędzie widoczne z pokoju albo po otwarciu drzwi/wieka; wieka
// (płyta laminowana) na obwodzie; bez okleiny krawędzie przy ścianach, przy HDF, przy innych płytach i zasłonięte
// na stałe frontem przykręconym do korpusu (przednie krawędzie korpusów skrzyń i regału). Wyjątek: w wieńcach
// (i płytach w ich roli: listwy zawiasowe, płyta stała pod regałem) z widoczną krawędzią oklejone są też
// krawędzie stykające się z nią (pkt 7); tylne krawędzie wieńców zakrywa zakładka HDF, więc zostają bez okleiny.

// Kolejność od X=0 (prawa strona wnęki, ściana z drzwiami) do X=W (lewa strona, szafa)
X_REGAL = 0;         SZ_REGAL = 45;
X_SKRZ2 = 0;         SZ_SKRZ2 = 112;      // 45 (płyta stała pod regałem) + 67 (wieko)
SZ_PLYTA2 = 45;      SZ_WIEKO2 = 67;      // plyta2 sąsiaduje z regałem (X niskie), wieko2 ze skrzynią 1 (X wysokie)
SZ_SZAFA = 107.4;  H_SZAFA = 140.3;       // szafa zajmuje całą niską część wnęki (płaski sufit nad nią)
X_SKRZ1 = X_SKRZ2 + SZ_SKRZ2;   SZ_SKRZ1 = W - SZ_SZAFA - SZ_SKRZ2;   // 112; skrzynia 1 bierze resztę szerokości (66,9)
X_SZAFA = X_SKRZ1 + SZ_SKRZ1;   // 178,9
H_SKRZYNIA = 45;                          // wysokość skrzyń (z cokołem)
H_SUFIT_PRAWA = 256;                       // wysokość skosu sufitu przy ścianie prawej (X=0); skos opada do H_SZAFA przy X=X_SZAFA
H_REGAL = 225;                             // całkowita wysokość regału ze skrzynią 2 — ograniczona skosem sufitu: przy otwartym/dalszym brzegu regału (X=SZ_REGAL=45, licząc od ściany) skos daje ok. 226,9cm, więc 225cm zostawia ok. 1,9cm luzu (dawniej błędnie 228cm, czyli nad skosem)

WYSIEG_LISTWY_OPOROWEJ = 2;  // o ile listwa pod płytą stałą wystaje spod niej w stronę wieka 2 — na tym występie wieko opiera się prawym brzegiem
SZ_LISTWY_OPOROWEJ = 10;     // szerokość tej listwy (8 cm pod płytą stałą, przykręcona do niej od spodu, + 2 cm występu)

// skos sufitu (schody): wysokość nad podłogą w funkcji X, prosta od (0, H_SUFIT_PRAWA) do (X_SZAFA, H_SZAFA)
function sufit_z(x) = H_SUFIT_PRAWA - (H_SUFIT_PRAWA - H_SZAFA) * x / X_SZAFA;
KAT_SKOSU = atan((H_SUFIT_PRAWA - H_SZAFA) / X_SZAFA);   // ok. 32,8°

POKAZ_OTOCZENIE = true;   // false = sam mebel, bez ścian/sufitu/adnotacji (używane przy renderach: -D POKAZ_OTOCZENIE=false)
POKAZ_FRONTY = true;      // false = bez frontów (drzwi szafy, wieka skrzyń + leżące na nich siedzisko), widać wnętrza korpusów

if (POKAZ_OTOCZENIE) sciany();

color("LightSkyBlue") szafa_korpus();
color("BurlyWood")    skrzynie_korpus();
color("PaleGreen")    regal_korpus();
color("DimGray")      cokol();
// stałe fronty skrzyń i regału (przykręcone do gotowych korpusów, nie otwierają się — dlatego poza POKAZ_FRONTY)
color("Peru")         skrzynie_fronty();
color("MediumSeaGreen") regal_front();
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
        // sufit skośny (schody) — płasko na H_SZAFA na odcinku szafy [X_SZAFA,W], dalej skos w górę do H_SUFIT_PRAWA przy ścianie prawej (X=0)
        rotate([90, 0, 0]) {
            translate([0, 0, -D]) {
                linear_extrude(height = D) {
                    polygon([[X_SZAFA, H_SZAFA], [W, H_SZAFA], [W, wys_sciany], [0, wys_sciany], [0, H_SUFIT_PRAWA]]);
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

    // wieniec dolny — na całą szerokość i głębokość korpusu (D_KORP, kończy się przed drzwiami); ścianki boczne stoją na nim (nie na nóżkach/wkrętach)
    // okleina: przód widoczny po otwarciu drzwi, więc też oba końce (pkt 7)
    plyta([SZ_SZAFA, D_KORP, T], [X_SZAFA, TB, z0], okleina = ["+Y", "+X", "-X"], nazwa = "wieniec dolny szafy");
    // wieniec górny — na całą szerokość szafy, sięga do ściany lewej (bez odstępu); też kończy się przed drzwiami
    // okleina: przód, prawy koniec (-X, nad skrzynią 1 bok szafy jest widoczny pod skosem) i lewy koniec przy ścianie
    // (pkt 7); tył bez okleiny — zachodzi na niego HDF
    plyta([SZ_SZAFA, D_KORP, T], [X_SZAFA, TB, topZ - T], okleina = ["+Y", "+X", "-X"], nazwa = "wieniec górny szafy");
    // ścianki boczne
    plyta([T, D_KORP, wys], [X_SZAFA, TB, z_sciana], okleina = ["+Y"], nazwa = "bok szafy");
    plyta([T, D_KORP, wys], [X_SZAFA + SZ_SZAFA - T, TB, z_sciana], okleina = ["+Y"], nazwa = "bok szafy");
    // tył HDF, doklejony od zewnątrz (od ściany, Y=0) — korpus zaczyna się za nim, od Y=TB (patrz D_KORP)
    plyta_hdf_tyl(SZ_SZAFA - 2*T, wys, X_SZAFA + T, z_sciana);
}

module szafa_fronty() {
    // drzwi nakładane na lico korpusu (Y_FRONT..D) — ta sama płaszczyzna co fronty skrzyń i regału.
    // X: od frontu skrzyni 1 (szczelina dzielona) do ściany lewej (pełna szczelina), 4mm między drzwiami.
    // Z: dół równo z korpusem (cokół pod spodem jest cofnięty), góra 4mm pod sufitem.
    zx = front_zakres(X_SZAFA, W, "front", "sciana");
    zz = front_zakres(H_COKOL, H_SZAFA, "wolna", "sufit");
    szer_drzwi = (zx[1] - SZ) / 2;
    front_frezowany([szer_drzwi, T, zz[1]], [zx[0], Y_FRONT, zz[0]], okleina = "brak", material = MAT_FRONT, nazwa = "drzwi szafy");
    front_frezowany([szer_drzwi, T, zz[1]], [zx[0] + szer_drzwi + SZ, Y_FRONT, zz[0]], okleina = "brak", material = MAT_FRONT,
                    nazwa = "drzwi szafy");
}

// === Skrzynie 1 i 2 (otwierane od góry, wspólne wnętrze skrzyni 2 ciągnie się pod regał) ===

// gora_okl_x0 / gora_okl_x1 — czy okleić górną krawędź boku przy x0 / przy x0+szer (widoczna po otwarciu
// wieka); false, gdy nad bokiem leży płyta stała
module skrzynka_box(x0, szer, gora_okl_x0 = true, gora_okl_x1 = true) {
    z0 = H_COKOL;
    topZ = H_SKRZYNIA;
    z_sciana = z0 + T;
    wys = topZ - 2*T - z0;

    // wieniec dolny — na całą szerokość i głębokość korpusu (D_KORP); ścianki boczne stoją na nim
    // (przód zasłonięty frontem skrzyni, końce przy ścianie/sąsiednim korpusie — bez okleiny)
    plyta([szer, D_KORP, T], [x0, TB, z0], okleina = "brak", nazwa = "wieniec dolny skrzyni");
    // ścianki boczne (przód zasłonięty frontem skrzyni; góra widoczna po otwarciu wieka)
    plyta([T, D_KORP, wys], [x0, TB, z_sciana], okleina = gora_okl_x0 ? ["+Z"] : "brak", nazwa = "bok skrzyni");
    plyta([T, D_KORP, wys], [x0 + szer - T, TB, z_sciana], okleina = gora_okl_x1 ? ["+Z"] : "brak", nazwa = "bok skrzyni");
    // ścianka przednia korpusu (zwykła płyta, zasłonięta frontem przykręconym od pokoju, patrz skrzynie_fronty)
    plyta([szer - 2*T, T, wys], [x0 + T, Y_FRONT - T, z_sciana], okleina = ["+Z"], nazwa = "ścianka przednia skrzyni");
    // tył HDF, doklejony od zewnątrz (od ściany, Y=0) — korpus zaczyna się za nim, od Y=TB
    plyta_hdf_tyl(szer - 2*T, wys, x0 + T, z_sciana);
}

module skrzynie_korpus() {
    skrzynka_box(X_SKRZ1, SZ_SKRZ1);
    skrzynka_box(X_SKRZ2, SZ_SKRZ2, gora_okl_x0 = false);   // bok przy ścianie prawej leży pod płytą stałą regału
    // listwy zawiasowe są stałe (nieotwierane), więc należą do korpusu, nie do frontów
    listwa_zawiasowa(X_SKRZ1, SZ_SKRZ1, H_SKRZYNIA);
    listwa_zawiasowa(X_SKRZ2 + SZ_PLYTA2, SZ_WIEKO2, H_SKRZYNIA);
}

// fronty skrzyń: przykręcone od pokoju do lica gotowego korpusu (Y_FRONT..D), nie są jego ścianką.
// Góra frontu równo z górą wieka, więc wieka (cofnięte za front) nie są widoczne z przodu.
// X: skrzynia 2 od ściany prawej, skrzynia 1 do drzwi szafy; między frontami 4mm.
module skrzynie_fronty() {
    zz = front_zakres(H_COKOL, H_SKRZYNIA, "wolna", "wolna");
    zx2 = front_zakres(X_SKRZ2, X_SKRZ2 + SZ_SKRZ2, "sciana", "front");
    zx1 = front_zakres(X_SKRZ1, X_SKRZ1 + SZ_SKRZ1, "front", "front");
    front_frezowany([zx2[1], T, zz[1]], [zx2[0], Y_FRONT, zz[0]], okleina = "brak", material = MAT_FRONT, nazwa = "front skrzyni");
    front_frezowany([zx1[1], T, zz[1]], [zx1[0], Y_FRONT, zz[0]], okleina = "brak", material = MAT_FRONT, nazwa = "front skrzyni");
}

// zakresy wiek [x0, szer] — wspólne dla wiek i siedziska
// wieko 1: od wieka 2 (front, szczelina dzielona) do boku korpusu szafy (pełna szczelina)
// wieko 2: od płyty stałej pod regałem (korpus, pełna szczelina) do wieka 1
function wieko1_x() = front_zakres(X_SKRZ1, X_SKRZ1 + SZ_SKRZ1, "front", "korpus");
function wieko2_x() = front_zakres(X_SKRZ2 + SZ_PLYTA2, X_SKRZ1, "korpus", "front");
// Y: od listwy zawiasowej (korpus, 4mm) do frontu skrzyni (front, 4mm — wieko chowa się za nim)
function wieko_y() = [TB + GL_LISTWY_ZAWIASOWEJ + SZ, Y_FRONT - SZ - (TB + GL_LISTWY_ZAWIASOWEJ + SZ)];

module skrzynie_wieka() {
    topZ = H_SKRZYNIA;
    wieko(wieko1_x(), topZ);
    wieko(wieko2_x(), topZ);
}

// stała listwa z tyłu otworu skrzyni (nieotwierana), na której przykręcane są zawiasy wieka —
// wieko samo jest pomniejszone o jej głębokość, bo zawias potrzebuje pełnego, stałego oparcia
module listwa_zawiasowa(x0, szer, topZ) {
    // okleina: krawędź od strony wieka widoczna, więc też oba końce (w roli wieńca górnego, pkt 7);
    // tył bez okleiny — zachodzi na niego HDF skrzyni
    plyta([szer, GL_LISTWY_ZAWIASOWEJ, T], [x0, TB, topZ - T], okleina = ["+Y", "+X", "-X"], nazwa = "listwa zawiasowa");
}

// wieko skrzyni: zx = [x0, szer] (patrz wieko1_x/wieko2_x); w Y od listwy zawiasowej do frontu
// skrzyni, z 4mm szczeliny z każdej strony (standard frontów)
module wieko(zx, topZ) {
    zy = wieko_y();
    plyta([zx[1], zy[1], T], [zx[0], zy[0], topZ - T], okleina = "wszystkie", nazwa = "wieko");
}

// płyta stała nad częścią skrzyni 2, na której stoi regał (nieotwierana, więc liczy się do korpusu, nie do wiek)
// pełni też rolę wieńca dolnego dla regału — regał stoi na niej, nie na nóżkach
module skrzynia2_plyta_stala() {
    topZ = H_SKRZYNIA;
    // zaczyna się za HDF tyłu regału (X = TB), który schodzi z zakładką ZAK na jej górną krawędź przy ścianie
    // (regał ma korpus od X = TB, a jego HDF leży na X 0..TB) — bez tego HDF wchodziłby w płytę stałą
    // okleina: koniec od strony wieka 2 (+X) widoczny, więc też przód zasłonięty frontem (pkt 7); tył bez okleiny —
    // zachodzi na niego HDF skrzyni 2; koniec przy ścianie prawej (-X) nie styka się z widoczną krawędzią
    plyta([SZ_PLYTA2 - TB, D_KORP, T], [X_SKRZ2 + TB, TB, topZ - T], okleina = ["+X", "+Y"], nazwa = "płyta stała pod regałem");
    listwa_oporowa_wieka2();
}

// listwa oporowa pod prawym brzegiem wieka 2: wnętrze skrzyni 2 ciągnie się pod regał bez przegrody, więc
// prawy brzeg wieka (przy płycie stałej) nie miałby się na czym oprzeć. Listwa jest przykręcona od spodu do
// płyty stałej i wystaje spod niej o WYSIEG_LISTWY_OPOROWEJ na całej głębokości — wieko (zaczynające się 4 mm
// za płytą stałą) leży na tym występie. W Y od HDF tyłu skrzyni do ścianki przedniej skrzyni.
// okleina: tylko krawędź występu (+X), widoczna po otwarciu wieka; reszta pod płytą stałą albo przy HDF/ściance
module listwa_oporowa_wieka2() {
    x1 = X_SKRZ2 + SZ_PLYTA2 + WYSIEG_LISTWY_OPOROWEJ;
    plyta([SZ_LISTWY_OPOROWEJ, Y_FRONT - T - TB, T], [x1 - SZ_LISTWY_OPOROWEJ, TB, H_SKRZYNIA - 2*T], okleina = ["+X"],
          nazwa = "listwa oporowa wieka");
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

    // W osi Y korpus regału kończy się na Y_FRONT — od pokoju jest do niego przykręcony front (regal_front).

    // tył (HDF) — strona przy ścianie, naprzeciw otwartego boku od skrzyń;
    // zakładka na obie ścianki boczne (Y) i na wieńce (góra / płyta stała skrzyni 2)
    plyta([TB, Y_FRONT - 2*T + 2*ZAK, wys + 2*ZAK], [X_REGAL, T - ZAK, z0 - ZAK], nazwa = "tył regału HDF");
    // ścianka boczna przy ścianie tylnej wnęki (lewa, patrząc od strony skrzyń)
    plyta([sz_korp, T, wys], [x_korp, 0, z0], okleina = ["+X"], nazwa = "bok regału");   // okleina: otwarty bok (+X)
    // ścianka boczna od strony pokoju (prawa, patrząc od strony skrzyń) — zwykła płyta korpusu, zasłonięta frontem
    plyta([sz_korp, T, wys], [x_korp, Y_FRONT - T, z0], okleina = ["+X"], nazwa = "bok regału");
    // góra — na całą szerokość i głębokość korpusu regału (wieniec górny), spoczywa na obu ściankach bocznych
    // okleina: otwarty bok (+X) i stykające się z nim krawędzie przy ścianie tylnej (-Y) i przy froncie (+Y), pkt 7;
    // tył regału (-X) bez okleiny — zachodzi na niego HDF, a wierzch jest pod skosem
    plyta([sz_korp, Y_FRONT, T], [x_korp, 0, topZ - T], okleina = ["+X", "+Y", "-Y"], nazwa = "wieniec górny regału");

    // 3 środkowe półki (razem z płytą stałą skrzyni 2 i górą dają 4 równe przestrzenie po 45,75cm)
    // zredukowane o grubość obu ścianek bocznych (Y) — otwarty bok (od skrzyń, X wysokie) sięga do samego brzegu regału
    wysokosc_polki = (topZ - z0) / 4;
    for (i = [1 : 1 : 3]) {
        poziom = z0 + i * wysokosc_polki;
        plyta([sz_korp, Y_FRONT - 2*T, T], [x_korp, T, poziom - T], okleina = ["+X"], nazwa = "półka regału");
    }
}

// front regału: przykręcony od pokoju do gotowego korpusu (do ścianki bocznej od strony pokoju).
// X: 4mm od ściany prawej, przy otwartym boku równo z korpusem (wolna krawędź).
// Z: 4mm nad frontem skrzyni 2 (pełna szczelina po stronie regału, bo front skrzyni kończy się równo z korpusem —
// nad resztą jego długości jest cofnięte wieko), u góry szczelina dzielona z frontem nad regałem.
module regal_front() {
    zx = front_zakres(X_REGAL, X_REGAL + SZ_REGAL, "sciana", "wolna");
    zz = front_zakres(H_SKRZYNIA, H_REGAL, "front skrzyni", "front");
    front_frezowany([zx[1], T, zz[1]], [zx[0], Y_FRONT, zz[0]], okleina = "brak", material = MAT_FRONT, nazwa = "front regału");
    front_nad_regalem();
}

// front nad regałem: zabudowa trójkąta między górą regału a skosem sufitu, w płaszczyźnie frontów.
// Gładki (bez frezu) MDF lakierowany, przykręcony na kątowniki do wieńca górnego regału; stały, nie otwiera się.
// X: jak front regału (4mm od ściany prawej, równo z otwartym bokiem regału).
// Z: dół — szczelina dzielona z frontem regału; góra — równoległa do skosu, 4mm od niego (prostopadle).
// Formatka to prostokąt (obrys), z którego wycina się trapez: wysokość przy ścianie `wys`, przy otwartym boku `wys_k`.
module front_nad_regalem() {
    zx = front_zakres(X_REGAL, X_REGAL + SZ_REGAL, "sciana", "wolna");
    xa = zx[0];
    xb = zx[0] + zx[1];
    z0 = front_zakres(H_REGAL, sufit_z(xa), "front", "sufit")[0];
    function gora(x) = sufit_z(x) - SZ / cos(KAT_SKOSU);
    wys = gora(xa) - z0;
    wys_k = gora(xb) - z0;
    assert(wys_k > 0, "front nad regałem: skos schodzi poniżej dołu frontu przed otwartym bokiem regału");
    // render(): bez niego podgląd OpenSCAD (OpenCSG) pokazuje intersection jako pełny prostokąt
    render() intersection() {
        plyta([zx[1], T, wys], [xa, Y_FRONT, z0], okleina = "brak", material = MAT_FRONT,
              nazwa = str("front nad regałem (gładki, trapez: ", round(wys * 10) / 10, " przy ścianie, ",
                          round(wys_k * 10) / 10, " przy otwartym boku)"));
        // obrys trapezu (XZ), wyciągnięty na całą głębokość
        rotate([90, 0, 0]) {
            translate([0, 0, -D - 1]) {
                linear_extrude(height = D + 2) {
                    polygon([[xa, z0 - 1], [xb, z0 - 1], [xb, gora(xb)], [xa, gora(xa)]]);
                }
            }
        }
    }
}

// Płyta HDF tyłu z zakładką 3/4 grubości T na otaczające wieńce/ścianki (żeby dało się ją przybić),
// ale bez wystawania poza obrys mebla. szer_wew/wys_wew to wymiary wnęki (światła) między ściankami
// i wieńcami; x0/z0 to narożnik tej wnęki (bez zakładki). zaklad_lewo/prawo pozwala wyłączyć zakładkę
// po stronie, która nie ma własnej ścianki (otwarty bok, np. w regale).
module plyta_hdf_tyl(szer_wew, wys_wew, x0, z0, zaklad_lewo = true, zaklad_prawo = true) {
    dx0 = zaklad_lewo ? ZAK : 0;
    dx1 = zaklad_prawo ? ZAK : 0;
    plyta([szer_wew + dx0 + dx1, TB, wys_wew + 2*ZAK], [x0 - dx0, 0, z0 - ZAK], nazwa = "tył HDF");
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
    plyta([szer, T, H_COKOL], [x0, D - wsuniecie - T, 0], okleina = "brak", nazwa = "cokół");   // krawędzie przy podłodze, korpusie i sąsiednich listwach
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
    // na obu wiekach: od początku wieka 2 do końca wieka 1
    x0 = wieko2_x()[0];
    szer = wieko1_x()[0] + wieko1_x()[1] - x0;
    zy = wieko_y();
    wys_poduszki = 8;
    translate([x0, zy[0], H_SKRZYNIA]) {
        cube([szer, zy[1], wys_poduszki]);
    }
}
