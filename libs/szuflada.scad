// Szuflady na systemach Blum: TANDEMBOX antaro (domyślnie) i MERIVOBOX (gdy TANDEMBOX się nie nadaje).
// Standard, wybór systemu i formatki: libs/szuflady_blum.md oraz AGENTS.md, "Standardy szuflad".
//
//   use <../libs/szuflada.scad>
//
// Jednostki: cm (jak w całym repo). Układ lokalny szuflady (ustaw go translate() w pliku mebla):
//   x = 0 .. LW   — światło korpusu między bokami (LW = szerokość w świetle),
//   y = 0         — lico korpusu (płaszczyzna, do której przykręca się front); skrzynka idzie w -Y,
//   z = 0         — górna powierzchnia płyty pod szufladą (wieniec dolny, półka, dno korpusu).
// Szuflada otwiera się w +Y. Front zewnętrzny NIE jest rysowany: to zwykły front z pliku mebla
// (plyta() + front_zakres() z libs/plyta.scad), leżący w y = [0, T] przed licem korpusu.
//
// Oba systemy mają stalowe boki z prowadnicami i stalowy tył; ze stolarki jest tylko dno, rysowane
// przez plyta() (trafia na listę formatek). Okucia (boki, prowadnice, tył, front wewnętrzny, relingi)
// są rysowane jako bryły pomocnicze i wypisywane w logu jako:
//   ECHO: "OKUCIE", <system>, <opis>, <ilość kompletów>
// (skill formatki-mebla je pomija; służą do zamówienia okuć).
//
// Źródło liczb: Blum, "Catalogue and technical manual 2024-2025" (EN), publications.blum.com/2024/catalogue/en/
// (numer strony = numer w URL): TANDEMBOX antaro s. 297–335, MERIVOBOX s. 251–289; sprawdzone 2026-12-22.
// Wymiary cięcia są czytane z opisów rysunków katalogu. Przed pierwszym zamówieniem porównaj je z rysunkiem
// albo z konfiguratorem Blum E-SERVICES. [WERYFIKUJ] = wartość nie pochodzi z katalogu (luz albo geometria rysunku).
// Popraw liczby TYLKO tutaj (patrz szuflady_blum.md).

use <plyta.scad>

// ============================================================================================
// Dane systemów (jedyne miejsce z liczbami Blum)
// ============================================================================================

function szuflada_systemy() = ["tandembox", "merivobox"];

// --- TANDEMBOX antaro (s. 297–335) ---
//   Wysokość boku: N 68,5 · M 83,6 · K 115,6 mm.
//   C, D = bok M (83,6) + relingi podłużne (gallery); wysokość skrzynki C 167, D 199 mm (= wysokość tyłu
//   z płyty w tabelach cięcia). Wariant "D – k" (bok K + reling) pomijamy.
//   NL 270–650 mm (270 tylko 30 kg, 650 tylko 65 kg); nośność 30 / 65 kg.
//   Dno 16 mm: szerokość LW − 75, długość NL − 22 (tył stalowy) albo NL − 24 (tył z płyty).
//   Tył z płyty 16 mm (opcja, nieużywana w bibliotece): szerokość LW − 87, wysokość M 84, K 116, C 167, D 199.
//   Front wewnętrzny (szuflada wewnętrzna) to profil Blum cięty na LW − 132 — okucie, nie formatka.
// --- MERIVOBOX (s. 251–289) ---
//   Wysokość skrzynki (system, od spodu prowadnicy): N 85,5 · M 108 · K 146 · E 209 mm
//   (szuflada wewnętrzna o 2 mm niższa: M 106, K 144, E 207). Bok: N 68,5 · M 91 · K 129 · E 91 + reling /
//   BOXCAP / BOXCOVER (szkło).
//   NL: N 400–550 (tylko 40 kg), M i E 270–600, K 300–600; nośność 40 / 70 kg (70 kg od NL 450).
//   Dno 16 mm: szerokość LW − 51, długość NL − 22 (tył stalowy) albo NL − 26 (tył z płyty).
//   Tył z płyty (opcja, nieużywana): wysokość N 60,5 · M 83 · K 121 · E 184 mm.
//   Tył stalowy N: nie współpracuje z SERVO-DRIVE. Front wewnętrzny: profil cięty na LW − 126 (okucie).
// Obu systemów: minimalna głębokość korpusu w świetle = NL + 3 mm.
function szuflada_wysokosci(system) =
    system == "merivobox" ? ["N", "M", "K", "E"] : ["N", "M", "K", "C", "D"];
// [litera, wysokość skrzynki, wysokość stalowego boku, spód boku nad płytą] [cm]
function _wys_tab(system) =
    system == "merivobox" ?
        [["N", 8.55, 6.85, 1.7], ["M", 10.8, 9.1, 1.7], ["K", 14.6, 12.9, 1.7], ["E", 20.9, 9.1, 1.7]] :
        [["N", 6.85, 6.85, 0], ["M", 8.36, 8.36, 0], ["K", 11.56, 11.56, 0], ["C", 16.7, 8.36, 0], ["D", 19.9, 8.36, 0]];
function _wiersz(system, h) =
    let (r = [for (p = _wys_tab(system)) if (p[0] == h) p])
    assert(len(r) == 1, str(system, ": nieznana wysokość ", h, " (dozwolone: ", szuflada_wysokosci(system), ")"))
    r[0];
function _wys_boku(system, h) = _wiersz(system, h)[2];
function _z_boku(system, h) = _wiersz(system, h)[3];
// liczba relingów nad bokiem po każdej stronie (rysunek schematyczny; MERIVOBOX E: reling albo BOXCAP)
function _relingi(system, h) =
    system == "tandembox" ? (h == "C" ? 1 : h == "D" ? 2 : 0) : (h == "E" ? 1 : 0);
// długości nominalne [cm] dla wysokości h i nośności kg
function szuflada_nle(system, h = "M", kg) =
    let (lista = system == "merivobox" ?
             (h == "N" ? [40, 45, 50, 55] : h == "K" ? [30, 35, 40, 45, 50, 55, 60] : [27, 30, 35, 40, 45, 50, 55, 60]) :
             [27, 30, 35, 40, 45, 50, 55, 60, 65])
    [for (n = lista) if (kg == undef || _nl_nosnosc_ok(system, h, n, kg)) n];
function _nl_nosnosc_ok(system, h, nl, kg) =
    system == "merivobox" ? (kg == 40 || (kg == 70 && nl >= 45 && h != "N")) :
    (kg == 30 ? nl <= 60 : nl >= 30);
function szuflada_nosnosci(system) = system == "merivobox" ? [40, 70] : [30, 65];
// dno [szerokość, długość] [cm] przy tyle stalowym
function _dno(system, lw, nl) =
    system == "merivobox" ? [lw - 5.1, nl - 2.2] : [lw - 7.5, nl - 2.2];
function _dno_grubosc(system) = 1.6;
// Geometria rysunku (schematyczna, nie wpływa na formatki) [WERYFIKUJ]:
function _bok_x(system) = system == "merivobox" ? [0.9, 2.4] : [1.3, 2.9];  // zakres X stalowego boku od boku korpusu
function _dno_z(system) = system == "merivobox" ? 1.8 : 1.3;               // spód dna nad płytą pod szufladą
function _luz_gora(system) = 1.0;       // minimalny wolny luz nad skrzynką [WERYFIKUJ — brak w katalogu]

// Minimalna głębokość korpusu w świetle (od lica do tyłu, bez HDF) dla danego NL: NL + 3 mm.
function szuflada_min_glebokosc(nl) = nl + 0.3;

// ============================================================================================
// Funkcje pomocnicze do planowania w pliku mebla
// ============================================================================================

// Wysokość skrzynki od płyty pod szufladą do górnej krawędzi boku/relingu (cm); h = litera wysokości.
function szuflada_wys(system, h) = _wiersz(system, h)[1];

// Minimalne miejsce w pionie, którego potrzebuje skrzynka (wysokość + luz nad nią).
function szuflada_min_miejsce(system, h) = szuflada_wys(system, h) + _luz_gora(system);

// Najwyższa wysokość (litera) mieszcząca się w `miejsce` cm w pionie (np. podziałka frontów, gdy
// szuflady leżą jedna nad drugą). undef, gdy nawet najniższa się nie mieści.
function szuflada_max_wys(system, miejsce) =
    let (ok = [for (h = szuflada_wysokosci(system)) if (szuflada_min_miejsce(system, h) <= miejsce) h])
    len(ok) == 0 ? undef : ok[len(ok) - 1];
function tb_max_wys(miejsce) = szuflada_max_wys("tandembox", miejsce);

// Największa długość nominalna, która mieści się w głębokości `gl` (cm, w świetle od lica do tyłu korpusu).
// cofniecie = o ile skrzynka jest cofnięta za lico (szuflada wewnętrzna za drzwiami); h, kg = wysokość
// i nośność, gdy ograniczają listę NL (np. MERIVOBOX N, 70 kg od NL 45).
function szuflada_nl(system, gl, cofniecie = 0, h = "M", kg) =
    let (ok = [for (n = szuflada_nle(system, h, kg)) if (szuflada_min_glebokosc(n) + cofniecie <= gl) n])
    assert(len(ok) > 0, str("szuflada_nl(): głębokość ", gl, " cm za mała dla systemu ", system))
    ok[len(ok) - 1];

// ============================================================================================
// Moduł główny
// ============================================================================================

// szuflada(system, lw, nl, h, ...)
//   system     — "tandembox" (domyślnie) albo "merivobox";
//   lw         — szerokość korpusu w świetle (cm);
//   nl         — długość nominalna (cm), z listy systemu; zwykle szuflada_nl(system, głębokość);
//   h          — litera wysokości: TANDEMBOX "N" | "M" | "K" | "C" | "D", MERIVOBOX "N" | "M" | "K" | "E";
//   nosnosc    — kg; undef = niższa nośność systemu (30 TANDEMBOX, a dla NL 65 — 65 / 40 MERIVOBOX);
//   ruch       — "BLUMOTION" (domyślnie, z uchwytem) | "TIP-ON BLUMOTION" (bez uchwytu) | "SERVO-DRIVE";
//   wewnetrzna — true = szuflada wewnętrzna za drzwiami, ze stalowym frontem wewnętrznym;
//   cofniecie  — o ile skrzynka jest cofnięta za lico (cm), np. szuflada wewnętrzna za drzwiami na zawiasach;
//   gl         — opcjonalnie głębokość korpusu w świetle (cm); jeśli podana, sprawdzana jest minimalna głębokość;
//   nazwa      — opis do listy formatek (np. "szuflada 1 lewa");
//   kolor      — kolor płyt skrzynki. Nie owijaj szuflada() w color(): zewnętrzny color() w OpenSCAD
//                przykrywa wewnętrzne, więc okucia straciłyby swój (stalowy) kolor.
module szuflada(system = "tandembox", lw, nl, h = "M", nosnosc, ruch = "BLUMOTION", wewnetrzna = false,
                cofniecie = 0, gl, nazwa = "szuflada", kolor = "BurlyWood") {
    assert(len([for (s = szuflada_systemy()) if (s == system) s]) == 1,
           str("szuflada(): nieznany system ", system, " (", szuflada_systemy(), ")"));
    assert(lw != undef && nl != undef, "szuflada(): podaj lw i nl");
    kg = nosnosc != undef ? nosnosc : system == "tandembox" && nl == 65 ? 65 : szuflada_nosnosci(system)[0];
    assert(len([for (k = szuflada_nosnosci(system)) if (k == kg) k]) == 1,
           str(system, ": nośność ", kg, " spoza ", szuflada_nosnosci(system)));
    assert(len([for (n = szuflada_nle(system, h, kg)) if (n == nl) n]) == 1,
           str(system, " ", h, " ", kg, " kg: NL ", nl, " spoza listy ", szuflada_nle(system, h, kg)));
    if (gl != undef)
        assert(szuflada_min_glebokosc(nl) + cofniecie <= gl,
               str("szuflada(): NL ", nl, " + cofnięcie ", cofniecie, " nie mieści się w głębokości ", gl,
                   " (min. ", szuflada_min_glebokosc(nl) + cofniecie, ")"));

    H = szuflada_wys(system, h);
    Hb = _wys_boku(system, h);
    zb = _z_boku(system, h);
    nr = _relingi(system, h);
    dno = _dno(system, lw, nl);
    bx = _bok_x(system);
    dz = _dno_z(system);
    echo("OKUCIE", system == "merivobox" ? "Blum MERIVOBOX" : "Blum TANDEMBOX antaro",
         str("komplet boków ", h, " NL", nl * 10, " ", kg, " kg ", ruch, " + prowadnice + tył stalowy ", h,
             " szer. ", lw * 10, " mm", wewnetrzna ? " + front wewnętrzny stalowy" : "",
             nr == 0 ? "" : system == "merivobox" ? " + reling / BOXCAP / BOXCOVER" : " + relingi podłużne (gallery)"), 1);

    translate([0, -cofniecie, 0]) {
        // dno — jedyna formatka szuflady
        color(kolor)
            plyta([dno[0], dno[1], _dno_grubosc(system)], [(lw - dno[0]) / 2, -dno[1], dz],
                  okleina = "brak", nazwa = str(nazwa, " — dno ", system == "merivobox" ? "MERIVOBOX" : "TANDEMBOX"));

        color("Gainsboro") {
            // prowadnice (przy bokach korpusu) i stalowe boki
            for (x = [0, lw]) _mirror_x(x == 0 ? undef : lw) {
                translate([0, -nl, 0]) cube([bx[0], nl, dz]);                      // prowadnica
                translate([bx[0], -nl, zb]) cube([bx[1] - bx[0], nl, Hb]);          // bok stalowy
            }
            // tył stalowy
            translate([bx[1], -nl, dz]) cube([lw - 2 * bx[1], 1.0, H - dz]);
            // front wewnętrzny stalowy (szuflada wewnętrzna)
            if (wewnetrzna) translate([bx[1], -1.0, dz]) cube([lw - 2 * bx[1], 1.0, H - dz]);
            // relingi (TANDEMBOX C/D, MERIVOBOX E)
            if (nr > 0) {
                zr = nr == 1 ? [H - 0.6] : [(zb + Hb + H) / 2, H - 0.6];
                for (x = [bx[0] + 0.5, lw - bx[0] - 1.1], z = zr)
                    translate([x, -nl + 1.0, z]) cube([0.6, nl - 1.0, 0.6]);
            }
        }
    }
}

// Odbicie lustrzane tak, by element narysowany przy x = 0 trafił przy x = lw (undef = bez odbicia).
module _mirror_x(lw) {
    if (lw == undef) children();
    else translate([lw, 0, 0]) mirror([1, 0, 0]) children();
}
