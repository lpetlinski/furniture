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
// UWAGA: liczby oznaczone [WERYFIKUJ] są wpisane z wiedzy ogólnej o systemach Blum, bez sprawdzenia
// w aktualnej dokumentacji (brak dostępu do sieci przy tworzeniu). Przed zamówieniem okuć i formatek
// sprawdź je w katalogu Blum / konfiguratorze E-SERVICES i popraw TYLKO tutaj (patrz szuflady_blum.md).

use <plyta.scad>

// ============================================================================================
// Dane systemów (jedyne miejsce z liczbami Blum)
// ============================================================================================

function szuflada_systemy() = ["tandembox", "merivobox"];

// --- TANDEMBOX antaro [WERYFIKUJ] ---
//   Wysokości [cm]: N 6,85 (płytka: sztućce), M 8,3 (standard), K 11,5, C 14,55 (bok M + 1 reling/BOXCAP),
//   D 20,3 (bok M + 2 relingi albo BOXSIDE: garnki, wysoka szuflada wewnętrzna).
//   NL 27–65 cm; nośność 30 / 65 kg; dno 16 mm: (LW − 7,5) × (NL − 2,4).
// --- MERIVOBOX [WERYFIKUJ — liczby najmniej pewne, sprawdź w pierwszej kolejności] ---
//   Wysokości [cm]: M 9,1 (standard), K 12,8, E 17,8 (wysoka; z BOXCAP/relingiem).
//   NL 27–65 cm; nośność 40 / 70 kg; dno 16 mm: (LW − 3,5) × (NL − 1,0). Bok smukły, ok. 13 mm.
function szuflada_wysokosci(system) =
    system == "merivobox" ? ["M", "K", "E"] : ["N", "M", "K", "C", "D"];
function _wys_tab(system) =
    system == "merivobox" ? [["M", 9.1], ["K", 12.8], ["E", 17.8]] :
    [["N", 6.85], ["M", 8.3], ["K", 11.5], ["C", 14.55], ["D", 20.3]];
// wysokość pełnej stalowej ścianki boku; powyżej niej (TANDEMBOX C/D) są relingi
function _wys_boku(system, h) =
    system == "tandembox" && (h == "C" || h == "D") ? 8.3 : szuflada_wys(system, h);
function _relingi(system, h) =
    system == "tandembox" ? (h == "C" ? 1 : h == "D" ? 2 : 0) : 0;
function szuflada_nle(system) = [27, 30, 35, 40, 45, 50, 55, 60, 65];
function szuflada_nosnosci(system) = system == "merivobox" ? [40, 70] : [30, 65];
function _dno(system, lw, nl) =
    system == "merivobox" ? [lw - 3.5, nl - 1.0] : [lw - 7.5, nl - 2.4];
function _dno_grubosc(system) = 1.6;
// Geometria rysunku (schematyczna, nie wpływa na formatki):
function _bok_x(system) = system == "merivobox" ? [0.4, 1.7] : [1.3, 2.9];  // zakres X stalowego boku od boku korpusu
function _dno_z(system) = 1.3;          // spód dna nad płytą pod szufladą
function _luz_gora(system) = 1.0;       // minimalny wolny luz nad skrzynką [WERYFIKUJ]

// Minimalna głębokość korpusu w świetle (od lica do tyłu, bez HDF) dla danego NL [WERYFIKUJ]: NL + 0,3.
function szuflada_min_glebokosc(nl) = nl + 0.3;

// ============================================================================================
// Funkcje pomocnicze do planowania w pliku mebla
// ============================================================================================

// Wysokość skrzynki od płyty pod szufladą do górnej krawędzi boku/relingu (cm); h = litera wysokości.
function szuflada_wys(system, h) =
    let (r = [for (p = _wys_tab(system)) if (p[0] == h) p[1]])
    assert(len(r) == 1, str(system, ": nieznana wysokość ", h, " (dozwolone: ", szuflada_wysokosci(system), ")"))
    r[0];

// Minimalne miejsce w pionie, którego potrzebuje skrzynka (wysokość + luz nad nią).
function szuflada_min_miejsce(system, h) = szuflada_wys(system, h) + _luz_gora(system);

// Najwyższa wysokość (litera) mieszcząca się w `miejsce` cm w pionie (np. podziałka frontów, gdy
// szuflady leżą jedna nad drugą). undef, gdy nawet najniższa się nie mieści.
function szuflada_max_wys(system, miejsce) =
    let (ok = [for (h = szuflada_wysokosci(system)) if (szuflada_min_miejsce(system, h) <= miejsce) h])
    len(ok) == 0 ? undef : ok[len(ok) - 1];
function tb_max_wys(miejsce) = szuflada_max_wys("tandembox", miejsce);

// Największa długość nominalna, która mieści się w głębokości `gl` (cm, w świetle od lica do tyłu korpusu).
// cofniecie = o ile skrzynka jest cofnięta za lico (szuflada wewnętrzna za drzwiami).
function szuflada_nl(system, gl, cofniecie = 0) =
    let (ok = [for (n = szuflada_nle(system)) if (szuflada_min_glebokosc(n) + cofniecie <= gl) n])
    assert(len(ok) > 0, str("szuflada_nl(): głębokość ", gl, " cm za mała dla systemu ", system))
    ok[len(ok) - 1];

// ============================================================================================
// Moduł główny
// ============================================================================================

// szuflada(system, lw, nl, h, ...)
//   system     — "tandembox" (domyślnie) albo "merivobox";
//   lw         — szerokość korpusu w świetle (cm);
//   nl         — długość nominalna (cm), z listy systemu; zwykle szuflada_nl(system, głębokość);
//   h          — litera wysokości: TANDEMBOX "N" | "M" | "K" | "C" | "D", MERIVOBOX "M" | "K" | "E";
//   nosnosc    — kg; undef = niższa nośność systemu (30 TANDEMBOX / 40 MERIVOBOX);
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
    kg = nosnosc == undef ? szuflada_nosnosci(system)[0] : nosnosc;
    assert(len([for (n = szuflada_nle(system)) if (n == nl) n]) == 1,
           str(system, ": NL ", nl, " spoza listy ", szuflada_nle(system)));
    assert(len([for (k = szuflada_nosnosci(system)) if (k == kg) k]) == 1,
           str(system, ": nośność ", kg, " spoza ", szuflada_nosnosci(system)));
    if (gl != undef)
        assert(szuflada_min_glebokosc(nl) + cofniecie <= gl,
               str("szuflada(): NL ", nl, " + cofnięcie ", cofniecie, " nie mieści się w głębokości ", gl,
                   " (min. ", szuflada_min_glebokosc(nl) + cofniecie, ")"));

    H = szuflada_wys(system, h);
    Hb = _wys_boku(system, h);
    nr = _relingi(system, h);
    dno = _dno(system, lw, nl);
    bx = _bok_x(system);
    dz = _dno_z(system);
    echo("OKUCIE", system == "merivobox" ? "Blum MERIVOBOX" : "Blum TANDEMBOX antaro",
         str("komplet boków ", h, " NL", nl * 10, " ", kg, " kg ", ruch, " + prowadnice + tył stalowy ", h,
             " szer. ", lw * 10, " mm", wewnetrzna ? " + front wewnętrzny stalowy" : "",
             nr == 1 ? " + 1 reling/BOXCAP" : nr == 2 ? " + 2 relingi albo BOXSIDE" : ""), 1);

    translate([0, -cofniecie, 0]) {
        // dno — jedyna formatka szuflady
        color(kolor)
            plyta([dno[0], dno[1], _dno_grubosc(system)], [(lw - dno[0]) / 2, -dno[1], dz],
                  okleina = "brak", nazwa = str(nazwa, " — dno ", system == "merivobox" ? "MERIVOBOX" : "TANDEMBOX"));

        color("Gainsboro") {
            // prowadnice (przy bokach korpusu) i stalowe boki
            for (x = [0, lw]) _mirror_x(x == 0 ? undef : lw) {
                translate([0, -nl, 0]) cube([bx[0], nl, dz]);                      // prowadnica
                translate([bx[0], -nl, 0]) cube([bx[1] - bx[0], nl, Hb]);           // bok stalowy
            }
            // tył stalowy
            translate([bx[1], -nl, dz]) cube([lw - 2 * bx[1], 1.0, H - dz]);
            // front wewnętrzny stalowy (szuflada wewnętrzna)
            if (wewnetrzna) translate([bx[1], -1.0, dz]) cube([lw - 2 * bx[1], 1.0, H - dz]);
            // relingi (TANDEMBOX C/D)
            if (nr > 0) {
                zr = nr == 1 ? [H - 0.6] : [(Hb + H) / 2, H - 0.6];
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
