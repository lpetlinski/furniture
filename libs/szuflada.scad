// Szuflady na systemach Blum: TANDEMBOX antaro (domyślnie) i MOVENTO (gdy TANDEMBOX się nie nadaje).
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
// Płyty (dno, a w MOVENTO też boki, przód i tył skrzynki) są rysowane przez plyta(), więc trafiają na
// listę formatek. Okucia (boki stalowe, prowadnice, tył stalowy, relingi) są rysowane jako bryły
// pomocnicze i wypisywane w logu jako:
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

// --- TANDEMBOX antaro ---
// Wysokości boku/skrzynki [cm] [WERYFIKUJ]:
//   N = 6,85 (niska, szuflady na sztućce/płytkie), M = 8,3 (standard), K = 11,5 (wyższy bok),
//   C = 14,55 (bok M + 1 reling/BOXCAP), D = 20,3 (bok M + 2 relingi albo BOXSIDE; garnki, szuflady wewn. wysokie).
function tb_wysokosci() = ["N", "M", "K", "C", "D"];
function tb_wys(h) =
    h == "N" ? 6.85 :
    h == "M" ? 8.3 :
    h == "K" ? 11.5 :
    h == "C" ? 14.55 :
    h == "D" ? 20.3 :
    assert(false, str("TANDEMBOX: nieznana wysokość ", h, " (dozwolone: ", tb_wysokosci(), ")"));
function tb_wys_boku_stalowego(h) = (h == "C" || h == "D") ? tb_wys("M") : tb_wys(h);
// Długości nominalne NL [cm] [WERYFIKUJ]: 27–65 cm, co 5 cm (plus 27).
function tb_nl() = [27, 30, 35, 40, 45, 50, 55, 60, 65];
// Nośność [kg] [WERYFIKUJ]: 30 kg (standard), 65 kg (szuflady szerokie/ciężkie, garnki, NL >= 45 zalecane).
function tb_nosnosci() = [30, 65];
// Formatki [cm] [WERYFIKUJ]: dno płyta 16 mm, szerokość LW - 7,5, długość NL - 2,4.
function tb_dno(lw, nl) = [lw - 7.5, nl - 2.4];
function tb_dno_grubosc() = 1.6;
// Geometria rysunku (schematyczna, nie wpływa na formatki) [WERYFIKUJ]:
function tb_bok_x() = [1.3, 2.9];   // zakres X stalowego boku liczony od boku korpusu (lustrzanie z drugiej strony)
function tb_dno_z() = 1.3;          // spód dna nad płytą pod szufladą
function tb_luz_gora() = 1.0;       // minimalny wolny luz nad skrzynką (do kolejnej prowadnicy/wieńca)

// --- MOVENTO (prowadnice ukryte pod szufladą drewnianą) ---
// Długości nominalne NL [cm] [WERYFIKUJ]: 25–77 cm.
function mv_nl() = [25, 27, 30, 35, 40, 45, 50, 55, 60, 65, 70, 75, 77];
// Nośność [kg] [WERYFIKUJ]: 40 / 60 / 77 kg.
function mv_nosnosci() = [40, 60, 77];
// Skrzynka drewniana [cm] [WERYFIKUJ] (boki 16 mm):
//   szerokość zewnętrzna skrzynki = LW - 1,0 (po 5 mm luzu z każdej strony),
//   szerokość wewnętrzna (między bokami) = LW - 4,2,
//   długość boków = NL - 1,0,
//   dno cofnięte 13 mm od spodu boków (pod nim chowa się prowadnica).
function mv_bok_grubosc() = 1.6;
function mv_szer_zew(lw) = lw - 1.0;
function mv_szer_wew(lw) = lw - 4.2;
function mv_dl(nl) = nl - 1.0;
function mv_dno_z() = 1.3;
function mv_dno_grubosc() = 1.6;
function mv_min_wys() = 7.0;        // minimalna wysokość boku skrzynki [WERYFIKUJ]
function mv_luz_gora() = 1.0;       // minimalny wolny luz nad skrzynką

// --- wspólne ---
// Minimalna głębokość korpusu w świetle (od lica do tyłu, bez HDF) dla danego NL [WERYFIKUJ]: NL + 0,3
// (BLUMOTION i TIP-ON BLUMOTION).
function szuflada_min_glebokosc(nl) = nl + 0.3;

// ============================================================================================
// Funkcje pomocnicze do planowania w pliku mebla
// ============================================================================================

// Największa długość nominalna, która mieści się w głębokości `gl` (cm, w świetle od lica do tyłu korpusu).
// cofniecie = o ile skrzynka jest cofnięta za lico (szuflada wewnętrzna za drzwiami).
function szuflada_nl(system, gl, cofniecie = 0) =
    let (lista = system == "movento" ? mv_nl() : tb_nl(),
         ok = [for (n = lista) if (szuflada_min_glebokosc(n) + cofniecie <= gl) n])
    assert(len(ok) > 0, str("szuflada_nl(): głębokość ", gl, " cm za mała dla systemu ", system))
    ok[len(ok) - 1];

// Wysokość skrzynki od płyty pod szufladą do górnej krawędzi boku (cm).
// h: dla TANDEMBOX litera wysokości ("M", ...); dla MOVENTO wysokość boku w cm.
function szuflada_wys(system, h) =
    system == "movento" ? h : tb_wys(h);

// Minimalne miejsce w pionie, którego potrzebuje skrzynka (wysokość + luz nad nią).
function szuflada_min_miejsce(system, h) =
    szuflada_wys(system, h) + (system == "movento" ? mv_luz_gora() : tb_luz_gora());

// Najwyższa wysokość TANDEMBOX mieszcząca się w `miejsce` cm w pionie (np. wysokość frontu, gdy
// szuflady leżą jedna nad drugą). undef, gdy nawet N się nie mieści.
function tb_max_wys(miejsce) =
    let (ok = [for (h = ["N", "M", "K", "C", "D"]) if (szuflada_min_miejsce("tandembox", h) <= miejsce) h])
    len(ok) == 0 ? undef : ok[len(ok) - 1];

// ============================================================================================
// Moduł główny
// ============================================================================================

// szuflada(system, lw, nl, h, ...)
//   system     — "tandembox" (domyślnie) albo "movento";
//   lw         — szerokość korpusu w świetle (cm);
//   nl         — długość nominalna (cm), z listy systemu; zwykle szuflada_nl(system, głębokość);
//   h          — TANDEMBOX: "N" | "M" | "K" | "C" | "D"; MOVENTO: wysokość boku skrzynki w cm;
//   nosnosc    — kg; undef = 30 (TANDEMBOX) / 40 (MOVENTO);
//   ruch       — "BLUMOTION" (domyślnie, z uchwytem) | "TIP-ON BLUMOTION" (bez uchwytu) | "SERVO-DRIVE";
//   wewnetrzna — true = szuflada wewnętrzna za drzwiami: TANDEMBOX dostaje stalowy front wewnętrzny,
//                MOVENTO ma przód skrzynki jako jedyny front (bez frontu zewnętrznego);
//   cofniecie  — o ile skrzynka jest cofnięta za lico (cm), np. szuflada wewnętrzna za drzwiami na zawiasach;
//   gl         — opcjonalnie głębokość korpusu w świetle (cm); jeśli podana, sprawdzana jest minimalna głębokość;
//   nazwa      — opis do listy formatek (np. "szuflada 1 lewa");
//   kolor      — kolor płyt skrzynki. Nie owijaj szuflada() w color(): zewnętrzny color() w OpenSCAD
//                przykrywa wewnętrzne, więc okucia straciłyby swój (stalowy) kolor.
module szuflada(system = "tandembox", lw, nl, h = "M", nosnosc, ruch = "BLUMOTION", wewnetrzna = false,
                cofniecie = 0, gl, nazwa = "szuflada", kolor = "BurlyWood") {
    assert(system == "tandembox" || system == "movento",
           str("szuflada(): nieznany system ", system, " (tandembox | movento)"));
    assert(lw != undef && nl != undef, "szuflada(): podaj lw i nl");
    if (gl != undef)
        assert(szuflada_min_glebokosc(nl) + cofniecie <= gl,
               str("szuflada(): NL ", nl, " + cofnięcie ", cofniecie, " nie mieści się w głębokości ", gl,
                   " (min. ", szuflada_min_glebokosc(nl) + cofniecie, ")"));
    translate([0, -cofniecie, 0]) {
        if (system == "tandembox") {
            _tandembox(lw, nl, h, nosnosc == undef ? 30 : nosnosc, ruch, wewnetrzna, nazwa, kolor);
        } else {
            _movento(lw, nl, h, nosnosc == undef ? 40 : nosnosc, ruch, wewnetrzna, nazwa, kolor);
        }
    }
}

// ============================================================================================
// Implementacja
// ============================================================================================

module _tandembox(lw, nl, h, kg, ruch, wewnetrzna, nazwa, kolor) {
    assert(len([for (n = tb_nl()) if (n == nl) n]) == 1, str("TANDEMBOX: NL ", nl, " spoza listy ", tb_nl()));
    assert(len([for (k = tb_nosnosci()) if (k == kg) k]) == 1, str("TANDEMBOX: nośność ", kg, " spoza ", tb_nosnosci()));
    H = tb_wys(h);
    Hb = tb_wys_boku_stalowego(h);
    dno = tb_dno(lw, nl);
    bx = tb_bok_x();
    echo("OKUCIE", "Blum TANDEMBOX antaro",
         str("komplet boków ", h, " NL", nl * 10, " ", kg, " kg ", ruch, " + prowadnice + tył stalowy ", h,
             " szer. ", lw * 10, " mm", wewnetrzna ? " + front wewnętrzny stalowy" : "",
             h == "C" ? " + 1 reling/BOXCAP" : h == "D" ? " + 2 relingi albo BOXSIDE" : ""), 1);

    // dno — jedyna formatka szuflady TANDEMBOX
    color(kolor) plyta([dno[0], dno[1], tb_dno_grubosc()], [(lw - dno[0]) / 2, -nl + (nl - dno[1]), tb_dno_z()],
          okleina = "brak", nazwa = str(nazwa, " — dno TANDEMBOX"));

    color("Gainsboro") {
        // prowadnice (przy bokach korpusu) i stalowe boki
        for (x = [0, lw]) _mirror_x(x == 0 ? undef : lw) {
            translate([0, -nl, 0]) cube([bx[0], nl, tb_dno_z()]);                       // prowadnica
            translate([bx[0], -nl, 0]) cube([bx[1] - bx[0], nl, Hb]);                    // bok stalowy
        }
        // tył stalowy
        translate([bx[1], -nl, tb_dno_z()]) cube([lw - 2 * bx[1], 1.0, H - tb_dno_z()]);
        // front wewnętrzny stalowy (szuflada wewnętrzna)
        if (wewnetrzna) translate([bx[1], -1.0, tb_dno_z()]) cube([lw - 2 * bx[1], 1.0, H - tb_dno_z()]);
        // relingi C/D
        if (h == "C" || h == "D") {
            relingi = h == "C" ? [H - 0.6] : [(Hb + H) / 2, H - 0.6];
            for (x = [bx[0] + 0.5, lw - bx[0] - 1.1], z = relingi)
                translate([x, -nl + 1.0, z]) cube([0.6, nl - 1.0, 0.6]);
        }
    }
}

module _movento(lw, nl, h, kg, ruch, wewnetrzna, nazwa, kolor) {
    assert(len([for (n = mv_nl()) if (n == nl) n]) == 1, str("MOVENTO: NL ", nl, " spoza listy ", mv_nl()));
    assert(len([for (k = mv_nosnosci()) if (k == kg) k]) == 1, str("MOVENTO: nośność ", kg, " spoza ", mv_nosnosci()));
    assert(is_num(h) && h >= mv_min_wys(), str("MOVENTO: h = wysokość boku w cm, min. ", mv_min_wys()));
    tb = mv_bok_grubosc();
    td = mv_dno_grubosc();
    sz = mv_szer_zew(lw);
    sw = mv_szer_wew(lw);
    dl = mv_dl(nl);
    x0 = (lw - sz) / 2;
    echo("OKUCIE", "Blum MOVENTO",
         str("para prowadnic NL", nl * 10, " ", kg, " kg ", ruch, " + sprzęgła (zaczepy) frontu"), 1);

    color(kolor) {
    // boki skrzynki: na całą długość, oklejone u góry, z przodu i z tyłu
    for (x = [x0, x0 + sz - tb])
        plyta([tb, dl, h], [x, -dl, 0], okleina = ["+Z", "+Y", "-Y"], nazwa = str(nazwa, " — bok skrzynki MOVENTO"));
    // przód skrzynki między bokami (przy wewnetrzna=true to jedyny front — oklejony dookoła)
    plyta([sw, tb, h], [x0 + tb, -tb, 0], okleina = wewnetrzna ? "wszystkie" : ["+Z"],
          nazwa = str(nazwa, wewnetrzna ? " — front wewnętrzny MOVENTO" : " — przód skrzynki MOVENTO"));
    // dno między bokami i między przodem a tyłem, cofnięte 13 mm od spodu
    plyta([sw, dl - tb, td], [x0 + tb, -dl, mv_dno_z()], okleina = "brak", nazwa = str(nazwa, " — dno MOVENTO"));
    // tył stoi na dnie, między bokami
    plyta([sw, tb, h - mv_dno_z() - td], [x0 + tb, -dl, mv_dno_z() + td], okleina = ["+Z"],
          nazwa = str(nazwa, " — tył skrzynki MOVENTO"));
    }

    // prowadnice pod dnem, przy bokach skrzynki (okucie, rysunek schematyczny)
    color("Gainsboro")
        for (x = [x0 + tb, x0 + sz - tb - 1.3]) translate([x, -nl, 0]) cube([1.3, nl, mv_dno_z() - 0.1]);
}

// Odbicie lustrzane tak, by element narysowany przy x = 0 trafił przy x = lw (undef = bez odbicia).
module _mirror_x(lw) {
    if (lw == undef) children();
    else translate([lw, 0, 0]) mirror([1, 0, 0]) children();
}
