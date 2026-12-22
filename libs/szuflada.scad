// Szuflady: klasa standard GTV (domyślnie) i premium Blum.
//   GTV AXIS PRO ("axis", domyślnie, bez relingów) i GTV Modern Box PRO ("modernbox") — klasa standard;
//   Blum TANDEMBOX antaro ("tandembox") i MERIVOBOX ("merivobox") — klasa premium (np. kuchnia).
// Wszystkie cztery to systemy "box": stalowe boki z prowadnicami, ze stolarki dno (GTV: też tył z płyty).
// Standard, wybór klasy i systemu, formatki: libs/szuflady.md oraz AGENTS.md, "Standardy szuflad".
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
// Płyty szuflady (dno, a w GTV także tył) są rysowane przez plyta() i trafiają na listę formatek.
// Okucia (boki, prowadnice, złączki, tył stalowy Blum, front wewnętrzny, relingi) są rysowane jako bryły
// pomocnicze i wypisywane w logu jako:
//   ECHO: "OKUCIE", <system>, <opis>, <ilość kompletów>
// (skill formatki-mebla je pomija; służą do zamówienia okuć).
//
// Źródła liczb (sprawdzone 2026-12-22):
//   Blum: "Catalogue and technical manual 2024-2025" (EN), publications.blum.com/2024/catalogue/en/
//     (numer strony = numer w URL): TANDEMBOX antaro s. 297–335, MERIVOBOX s. 251–289. Wymiary cięcia czytane
//     z opisów rysunków katalogu; przed pierwszym zamówieniem porównaj z konfiguratorem Blum E-SERVICES.
//   GTV Modern Box PRO: instrukcja/karta techniczna "Modern_Box_PRO__instrukcja_finał.pdf"
//     (assets.gtv.com.pl/assets/attachments/karta_techniczna/, link na stronie produktu gtv.com.pl/produkt/
//     PB-MBPRO-KPL500C-30): s. 1 parametry, s. 4 złączki tylne, s. 6 wymiary montażowe, s. 7 wymiary
//     elementów z płyty 16 mm; katalog drawer-system-MODERN_BOX_PRO-EN_PL.pdf (gtv.com.pl/wp-content/uploads/
//     2025/04/) s. 7–10; strony produktów PB-MBPRO-KPL500A/B/C-30 (wysokość boku i z relingiem).
//   GTV AXIS PRO: karta techniczna "Axis_Pro_karta techniczna 06_24.pdf" (api2.gtv.com.pl/pimcore/assets/
//     attachments/instrukcja/): s. 1 parametry, s. 6–7 wymiary montażowe, s. 8 wymiary elementów z płyty
//     16 mm, s. 11 push to open; strony produktów PB-AXISPRO-KPL350A/B/C/D (wysokość boku).
// [WERYFIKUJ] = wartość nie pochodzi z katalogu (luz Blum albo geometria rysunku).
// Popraw liczby TYLKO tutaj (patrz szuflady.md).

use <plyta.scad>

// ============================================================================================
// Dane systemów (jedyne miejsce z liczbami producentów)
// ============================================================================================

function szuflada_systemy() = ["modernbox", "axis", "tandembox", "merivobox"];
// "premium" (Blum) albo "standard" (GTV); wybór klasy: szuflady.md, "Klasa: premium czy standard"
function szuflada_klasa(system) = system == "tandembox" || system == "merivobox" ? "premium" : "standard";
function szuflada_nazwa(system) =
    system == "modernbox" ? "GTV Modern Box PRO" : system == "axis" ? "GTV AXIS PRO" :
    system == "merivobox" ? "Blum MERIVOBOX" : "Blum TANDEMBOX antaro";
function _ruch_domyslny(system) = szuflada_klasa(system) == "premium" ? "BLUMOTION" : "cichy domyk";

// --- GTV Modern Box PRO (instrukcja s. 1, 4, 6, 7) ---
//   Bok stalowy 84 mm we wszystkich wysokościach. Komplety: A niska H 84 (sam bok), B średnia H 135
//   (bok + reling), C wysoka H 199 (bok + 2 relingi), D 167 — opcja: komplet A + złączka tylna D +
//   reling kwadratowy PB-MBPRO-RELKW.
//   Wysokość systemu nad płytą pod szufladą (wym. montażowe s. 6): A 100 · B 150 · C 214 · D 182 mm;
//   minimalna wysokość w świetle nad płytą: A 105 · B 160 · C 224 · D 192 mm.
//   NL 300–550 mm co 50, nośność 40 kg, pełny wysuw, cichy domyk (push-to-open w dokumentacji brak),
//   regulacja ±1,5 mm, 60 000 cykli.
//   Min. głębokość korpusu w świetle: NL + 3 mm (szuflada wewnętrzna: NL + 10 mm).
//   Z płyty 16 mm (s. 7): dno (LW − 75) × (NL − 24), tył (LW − 87) × H, H = A 84 · B 135 · C 199 · D 167 mm.
//   Tył stoi na dnie, mocowany stalowymi złączkami ścianki tylnej.
//   Szuflada wewnętrzna: zestaw PB-MBPRO-ZESWEW-A/B/C/D (panel frontu cięty na LW − 98, reling LW − 95).
//   Uwaga producenta: szerokość szuflady nie powinna przekraczać długości nominalnej prowadnicy.
// --- GTV AXIS PRO (karta techniczna s. 1, 6–8, 11) ---
//   Bok stalowy 14 mm, pełny (bez relingów): A niska 86 · B średnia 120 · C wysoka 168 · D bardzo wysoka
//   200 mm (karta wymienia też H 68 — brak wymiarów montażowych, biblioteka go nie obsługuje).
//   Wysokość systemu nad płytą pod szufladą (s. 6–7): A 107 · B 139 · C 190 · D 222 mm;
//   minimalna wysokość w świetle nad płytą: A 115 · B 147 · C 198 · D 230 mm.
//   NL 250–600 mm co 50, nośność 40 kg, pełny wysuw, cichy domyk albo push to open (komplety P2O),
//   regulacja ±2 mm, 60 000 cykli. Reling wzdłużny (opcja) zalecany dla frontów wyższych niż 284 mm.
//   Min. głębokość korpusu w świetle: NL + 10 mm (s. 8).
//   Z płyty 16 mm (s. 8): dno (LW − 75) × (NL − 24), tył (LW − 87) × H, H = A 84 · B 116 · C 167 · D 199 mm.
//   Push to open: pręt synchronizujący cięty na LW − 127 (s. 11).
//   Uwaga producenta: szerokość szuflady nie może przekraczać długości nominalnej prowadnicy; przy
//   przekroczeniu zalecany synchronizator PB-AXISPRO-SYNCHRO-P2O (s. 6) — szuflada() dodaje go wtedy do okuć
//   (pręt cięty na LW − 127, s. 11; nazwa sugeruje wariant push to open — potwierdź u sprzedawcy dla cichego domyku).
// --- Blum TANDEMBOX antaro (s. 297–335) ---
//   Wysokość boku: N 68,5 · M 83,6 · K 115,6 mm.
//   C, D = bok M (83,6) + relingi podłużne (gallery); wysokość skrzynki C 167, D 199 mm (= wysokość tyłu
//   z płyty w tabelach cięcia). Wariant "D – k" (bok K + reling) pomijamy.
//   NL 270–650 mm (270 tylko 30 kg, 650 tylko 65 kg); nośność 30 / 65 kg.
//   Dno 16 mm: szerokość LW − 75, długość NL − 22 (tył stalowy) albo NL − 24 (tył z płyty).
//   Tył z płyty 16 mm (opcja, nieużywana w bibliotece): szerokość LW − 87, wysokość M 84, K 116, C 167, D 199.
//   Front wewnętrzny (szuflada wewnętrzna) to profil Blum cięty na LW − 132 — okucie, nie formatka.
// --- Blum MERIVOBOX (s. 251–289) ---
//   Wysokość skrzynki (system, od spodu prowadnicy): N 85,5 · M 108 · K 146 · E 209 mm
//   (szuflada wewnętrzna o 2 mm niższa: M 106, K 144, E 207). Bok: N 68,5 · M 91 · K 129 · E 91 + reling /
//   BOXCAP / BOXCOVER (szkło).
//   NL: N 400–550 (tylko 40 kg), M i E 270–600, K 300–600; nośność 40 / 70 kg (70 kg od NL 450).
//   Dno 16 mm: szerokość LW − 51, długość NL − 22 (tył stalowy) albo NL − 26 (tył z płyty).
//   Tył z płyty (opcja, nieużywana): wysokość N 60,5 · M 83 · K 121 · E 184 mm.
//   Tył stalowy N: nie współpracuje z SERVO-DRIVE. Front wewnętrzny: profil cięty na LW − 126 (okucie).
// Obu systemów Blum: minimalna głębokość korpusu w świetle = NL + 3 mm.
_TS = 1.6;              // płyta dna i tyłu
function szuflada_wysokosci(system) =
    system == "merivobox" ? ["N", "M", "K", "E"] :
    system == "tandembox" ? ["N", "M", "K", "C", "D"] :
    system == "modernbox" ? ["A", "B", "D", "C"] :      // rosnąco wg wysokości (D 167 < C 199)
                            ["A", "B", "C", "D"];
// [litera, wysokość skrzynki nad płytą, wysokość boku, spód boku nad płytą, min. miejsce w pionie] [cm]
// min. miejsce: GTV z wymiarów montażowych; Blum = wysokość + luz 1 cm [WERYFIKUJ — brak w katalogu]
function _wys_tab(system) =
    system == "merivobox" ?
        [["N", 8.55, 6.85, 1.7, 9.55], ["M", 10.8, 9.1, 1.7, 11.8], ["K", 14.6, 12.9, 1.7, 15.6],
         ["E", 20.9, 9.1, 1.7, 21.9]] :
    system == "modernbox" ?
        [["A", 10.0, 8.4, 1.6, 10.5], ["B", 15.0, 8.4, 1.6, 16.0], ["D", 18.2, 8.4, 1.6, 19.2],
         ["C", 21.4, 8.4, 1.6, 22.4]] :
    system == "axis" ?
        [["A", 10.7, 8.6, 2.1, 11.5], ["B", 13.9, 12.0, 1.9, 14.7], ["C", 19.0, 16.8, 2.2, 19.8],
         ["D", 22.2, 20.0, 2.2, 23.0]] :
        [["N", 6.85, 6.85, 0, 7.85], ["M", 8.36, 8.36, 0, 9.36], ["K", 11.56, 11.56, 0, 12.56],
         ["C", 16.7, 8.36, 0, 17.7], ["D", 19.9, 8.36, 0, 20.9]];
function _wiersz(system, h) =
    let (r = [for (p = _wys_tab(system)) if (p[0] == h) p])
    assert(len(r) == 1, str(system, ": nieznana wysokość ", h, " (dozwolone: ", szuflada_wysokosci(system), ")"))
    r[0];
function _wys_boku(system, h) = _wiersz(system, h)[2];
function _z_boku(system, h) = _wiersz(system, h)[3];
// liczba relingów nad bokiem po każdej stronie (rysunek schematyczny; MERIVOBOX E: reling albo BOXCAP)
function _relingi(system, h) =
    system == "merivobox" ? (h == "E" ? 1 : 0) :
    system == "modernbox" ? (h == "B" || h == "D" ? 1 : h == "C" ? 2 : 0) :
    system == "axis" ? 0 :
    (h == "C" ? 1 : h == "D" ? 2 : 0);
// długości nominalne [cm] dla wysokości h i nośności kg
function szuflada_nle(system, h, kg) =
    let (lista = system == "merivobox" ?
             (h == "N" ? [40, 45, 50, 55] : h == "K" ? [30, 35, 40, 45, 50, 55, 60] : [27, 30, 35, 40, 45, 50, 55, 60]) :
             system == "modernbox" ? [30, 35, 40, 45, 50, 55] :
             system == "axis" ? [25, 30, 35, 40, 45, 50, 55, 60] :
             [27, 30, 35, 40, 45, 50, 55, 60, 65])
    [for (n = lista) if (kg == undef || _nl_nosnosc_ok(system, h, n, kg)) n];
function _nl_nosnosc_ok(system, h, nl, kg) =
    system == "merivobox" ? (kg == 40 || (kg == 70 && nl >= 45 && h != "N")) :
    system == "tandembox" ? (kg == 30 ? nl <= 60 : nl >= 30) :
    kg == 40;
function szuflada_nosnosci(system) =
    system == "merivobox" ? [40, 70] : system == "tandembox" ? [30, 65] : [40];
// dno [szerokość, długość] [cm]; Blum przy tyle stalowym, GTV przy tyle z płyty
function _dno(system, lw, nl) =
    system == "merivobox" ? [lw - 5.1, nl - 2.2] :
    system == "tandembox" ? [lw - 7.5, nl - 2.2] :
    [lw - 7.5, nl - 2.4];
function _dno_grubosc(system) = _TS;
// tył z płyty 16 mm [szerokość, wysokość] [cm] (GTV); undef = tył stalowy (Blum)
function _tyl(system, lw, h) =
    system == "modernbox" ? [lw - 8.7, h == "A" ? 8.4 : h == "B" ? 13.5 : h == "C" ? 19.9 : 16.7] :
    system == "axis"      ? [lw - 8.7, h == "A" ? 8.4 : h == "B" ? 11.6 : h == "C" ? 16.7 : 19.9] :
    undef;
// Geometria rysunku (schematyczna, nie wpływa na formatki) [WERYFIKUJ]:
function _bok_x(system) =                 // zakres X stalowego boku od boku korpusu
    system == "merivobox" ? [0.9, 2.4] : system == "axis" ? [1.3, 2.7] : [1.3, 2.9];
function _dno_z(system) = system == "merivobox" ? 1.8 : 1.3;   // spód dna nad płytą pod szufladą

// Minimalna głębokość korpusu w świetle (od lica do tyłu, bez HDF) dla danego NL.
function szuflada_min_glebokosc(nl, system = "tandembox") = nl + (system == "axis" ? 1.0 : 0.3);

// ============================================================================================
// Funkcje pomocnicze do planowania w pliku mebla
// ============================================================================================

// Wysokość skrzynki od płyty pod szufladą do górnej krawędzi boku/relingu (cm); h = litera wysokości.
function szuflada_wys(system, h) = _wiersz(system, h)[1];

// Minimalne miejsce w pionie, którego potrzebuje skrzynka nad płytą pod nią (GTV: z wymiarów montażowych,
// Blum: wysokość + luz 1 cm).
function szuflada_min_miejsce(system, h) = _wiersz(system, h)[4];

// Najwyższa wysokość (litera) mieszcząca się w `miejsce` cm w pionie (np. podziałka frontów, gdy
// szuflady leżą jedna nad drugą). undef, gdy nawet najniższa się nie mieści.
function szuflada_max_wys(system, miejsce) =
    let (ok = [for (h = szuflada_wysokosci(system)) if (szuflada_min_miejsce(system, h) <= miejsce) h])
    len(ok) == 0 ? undef : ok[len(ok) - 1];
function tb_max_wys(miejsce) = szuflada_max_wys("tandembox", miejsce);

// Największa długość nominalna, która mieści się w głębokości `gl` (cm, w świetle od lica do tyłu korpusu).
// cofniecie = o ile skrzynka jest cofnięta za lico (szuflada wewnętrzna za drzwiami); h, kg = wysokość
// i nośność, gdy ograniczają listę NL (np. MERIVOBOX N, 70 kg od NL 45).
function szuflada_nl(system, gl, cofniecie = 0, h, kg) =
    let (ok = [for (n = szuflada_nle(system, h, kg)) if (szuflada_min_glebokosc(n, system) + cofniecie <= gl) n])
    assert(len(ok) > 0, str("szuflada_nl(): głębokość ", gl, " cm za mała dla systemu ", system))
    ok[len(ok) - 1];

// Czy szerokość szuflady mieści się w zaleceniu GTV (szerokość ≤ długość nominalna prowadnicy).
function szuflada_szer_ok(system, lw, nl) = szuflada_klasa(system) == "premium" || lw <= nl;

// ============================================================================================
// Moduł główny
// ============================================================================================

// szuflada(system, lw, nl, h, ...)
//   system     — "axis" (domyślnie, GTV AXIS PRO) | "modernbox" (GTV Modern Box PRO, z relingami) |
//                "tandembox" | "merivobox" (Blum, klasa premium);
//   lw         — szerokość korpusu w świetle (cm);
//   nl         — długość nominalna (cm), z listy systemu; zwykle szuflada_nl(system, głębokość);
//   h          — litera wysokości: Modern Box PRO / AXIS PRO "A" | "B" | "C" | "D",
//                TANDEMBOX "N" | "M" | "K" | "C" | "D", MERIVOBOX "N" | "M" | "K" | "E";
//   nosnosc    — kg; undef = niższa nośność systemu (TANDEMBOX dla NL 65 — 65);
//   ruch       — undef = domyślny napęd systemu ("cichy domyk" GTV, "BLUMOTION" Blum); inne: "push to open"
//                (tylko AXIS PRO), "TIP-ON BLUMOTION", "SERVO-DRIVE" (Blum);
//   wewnetrzna — true = szuflada wewnętrzna za drzwiami (front wewnętrzny z zestawu producenta);
//   cofniecie  — o ile skrzynka jest cofnięta za lico (cm), np. szuflada wewnętrzna za drzwiami na zawiasach;
//   gl         — opcjonalnie głębokość korpusu w świetle (cm); jeśli podana, sprawdzana jest minimalna głębokość;
//   nazwa      — opis do listy formatek (np. "szuflada 1 lewa");
//   kolor      — kolor płyt skrzynki. Nie owijaj szuflada() w color(): zewnętrzny color() w OpenSCAD
//                przykrywa wewnętrzne, więc okucia straciłyby swój (stalowy) kolor.
module szuflada(system = "axis", lw, nl, h, nosnosc, ruch, wewnetrzna = false,
                cofniecie = 0, gl, nazwa = "szuflada", kolor = "BurlyWood") {
    assert(len([for (s = szuflada_systemy()) if (s == system) s]) == 1,
           str("szuflada(): nieznany system ", system, " (", szuflada_systemy(), ")"));
    assert(lw != undef && nl != undef && h != undef, "szuflada(): podaj lw, nl i h");
    kg = nosnosc != undef ? nosnosc : system == "tandembox" && nl == 65 ? 65 : szuflada_nosnosci(system)[0];
    assert(len([for (k = szuflada_nosnosci(system)) if (k == kg) k]) == 1,
           str(system, ": nośność ", kg, " spoza ", szuflada_nosnosci(system)));
    assert(len([for (n = szuflada_nle(system, h, kg)) if (n == nl) n]) == 1,
           str(system, " ", h, " ", kg, " kg: NL ", nl, " spoza listy ", szuflada_nle(system, h, kg)));
    if (gl != undef)
        assert(szuflada_min_glebokosc(nl, system) + cofniecie <= gl,
               str("szuflada(): NL ", nl, " + cofnięcie ", cofniecie, " nie mieści się w głębokości ", gl,
                   " (min. ", szuflada_min_glebokosc(nl, system) + cofniecie, ")"));
    mv = ruch != undef ? ruch : _ruch_domyslny(system);
    assert(!(system == "modernbox" && mv == "push to open"),
           "GTV Modern Box PRO: push to open nie występuje w dokumentacji — użyj AXIS PRO");
    // szerokość > NL: AXIS PRO dostaje synchronizator (zalecenie GTV), Modern Box PRO tylko ostrzeżenie
    synchro = system == "axis" && !szuflada_szer_ok(system, lw, nl);
    if (!szuflada_szer_ok(system, lw, nl) && !synchro)
        echo(str("UWAGA: ", szuflada_nazwa(system), " — szerokość ", lw, " cm większa niż NL ", nl,
                 " cm; producent zaleca szerokość ≤ NL"));

    H = szuflada_wys(system, h);
    Hb = _wys_boku(system, h);
    zb = _z_boku(system, h);
    nr = _relingi(system, h);
    dno = _dno(system, lw, nl);
    tyl = _tyl(system, lw, h);
    bx = _bok_x(system);
    dz = _dno_z(system);
    echo("OKUCIE", szuflada_nazwa(system),
         str("komplet ", h, " NL", nl * 10, " ", kg, " kg ", mv, " (boki z prowadnicami, ",
             tyl == undef ? str("tył stalowy ", h, " szer. ", lw * 10, " mm") : "złączki tyłu",
             ", mocowania frontu)",
             wewnetrzna ? " + front wewnętrzny" : "",
             synchro ? str(" + synchronizator PB-AXISPRO-SYNCHRO-P2O (pręt cięty na ", lw * 10 - 127, " mm)") : "",
             nr == 0 ? "" : system == "merivobox" ? " + reling / BOXCAP / BOXCOVER" :
             system == "modernbox" && h == "D" ? " + reling kwadratowy i złączka tylna D" : " + relingi"), 1);

    translate([0, -cofniecie, 0]) {
        color(kolor) {
            // dno
            plyta([dno[0], dno[1], _dno_grubosc(system)], [(lw - dno[0]) / 2, -nl + 1.0, dz],
                  okleina = "brak", nazwa = str(nazwa, " — dno ", szuflada_nazwa(system)));
            // tył z płyty (GTV): stoi na dnie, górna krawędź widoczna po wysunięciu — oklejona
            if (tyl != undef)
                plyta([tyl[0], _TS, tyl[1]], [(lw - tyl[0]) / 2, -nl + 1.0, dz + _TS],
                      okleina = ["+Z"], nazwa = str(nazwa, " — tył ", szuflada_nazwa(system)));
        }
        color("Gainsboro") {
            // prowadnice (przy bokach korpusu) i stalowe boki
            for (x = [0, lw]) _mirror_x(x == 0 ? undef : lw) {
                translate([0, -nl, 0]) cube([bx[0], nl, dz]);                      // prowadnica
                translate([bx[0], -nl, zb]) cube([bx[1] - bx[0], nl, Hb]);          // bok stalowy
            }
            // tył stalowy (Blum)
            if (tyl == undef) translate([bx[1], -nl, dz]) cube([lw - 2 * bx[1], 1.0, H - dz]);
            // front wewnętrzny (szuflada wewnętrzna)
            if (wewnetrzna) translate([bx[1], -1.0, dz]) cube([lw - 2 * bx[1], 1.0, H - dz]);
            // relingi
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
