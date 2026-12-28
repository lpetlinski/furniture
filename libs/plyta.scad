// Formatka płyty: prostopadłościan v = [x, y, z] (cm) w narożniku t.
//
// Każde wywołanie wypisuje w logu linię, z której skill `formatki-mebla` buduje listę formatek:
//   ECHO: "FORMATKA", <długość>, <szerokość>, <grubość>, <okleina dł.>, <okleina szer.>, <material>, <nazwa>, <słoje>
// (grubość = najmniejszy wymiar v, długość >= szerokość = pozostałe dwa; okleina = liczba
// oklejonych krawędzi 0-2 na długości i na szerokości; słoje = true, gdy podano `slojenie`).
//
// okleina — które krawędzie okleić; rozstrzygane tutaj, w pliku .scad mebla (skill tylko liczy):
//   undef (domyślnie) = wszystkie 4 krawędzie, a dla płyt cieńszych niż 8 mm (HDF) — żadna;
//   lista ścian formatki w jej układzie lokalnym (tym samym co v, przed transformacjami rodzica):
//     "+X", "-X", "+Y", "-Y", "+Z", "-Z" — np. ["+Y"] = tylko krawędź od strony +Y;
//   "wszystkie" = 4 krawędzie, "brak" albo [] = bez okleiny.
//   Ściany prostopadłe do grubości (lica) są pomijane.
// material — opcjonalna nazwa materiału (np. "MDF lakierowany"); formatki grupowane są osobno
//   dla każdego materiału i grubości. undef = "płyta <grubość> mm".
// nazwa — opcjonalny opis elementu (np. "bok korpusu"), trafia do kolumny "Elementy".
// slojenie — kierunek słojów dla płyt z dekorem drewna: oś lokalna "X", "Y" albo "Z" (jak v), wzdłuż
//   której biegną słoje. Wtedy długość formatki to wymiar wzdłuż słojów (może być mniejszy niż szerokość),
//   a szerokość — w poprzek. undef = bez kierunku (długość >= szerokość, hurtownia może obracać formatkę).
module plyta(v, t, okleina, material, nazwa, slojenie) {
    grubosc = min(v);
    os_grub = v[0] == grubosc ? 0 : v[1] == grubosc ? 1 : 2;
    osie = [for (k = [0 : 2]) if (k != os_grub) k];
    os_sl = slojenie == undef ? undef : okleina_os(str("+", slojenie));
    assert(slojenie == undef || (os_sl >= 0 && os_sl != os_grub),
           str("plyta(): slojenie = ", slojenie, " — musi być \"X\", \"Y\" albo \"Z\" i nie oś grubości"));
    os_dl = os_sl != undef ? os_sl :                           // oś długości formatki: wzdłuż słojów
            v[osie[0]] >= v[osie[1]] ? osie[0] : osie[1];      // albo dłuższy wymiar
    os_sz = osie[0] == os_dl ? osie[1] : osie[0];            // oś szerokości formatki
    sciany = okleina_sciany(okleina == undef ? (grubosc < 0.8 ? "brak" : "wszystkie") : okleina);
    for (s = sciany) assert(len([for (d = OKLEINA_SCIANY) if (d == s) d]) == 1,
                            str("plyta(): nieznana ściana okleiny ", s, " (dozwolone: ", OKLEINA_SCIANY, ", \"wszystkie\", \"brak\")"));
    // krawędź o normalnej wzdłuż osi szerokości biegnie wzdłuż długości -> krawędź długa
    okl_dl = len([for (s = sciany) if (okleina_os(s) == os_sz) s]);
    okl_sz = len([for (s = sciany) if (okleina_os(s) == os_dl) s]);
    echo("FORMATKA", v[os_dl], v[os_sz], grubosc, okl_dl, okl_sz, material, nazwa, slojenie != undef);
    translate(t == undef ? [0, 0, 0] : t) {
        cube(v);
    }
}

OKLEINA_SCIANY = ["+X", "-X", "+Y", "-Y", "+Z", "-Z"];
function okleina_sciany(o) =
    o == "wszystkie" ? OKLEINA_SCIANY :
    o == "brak" ? [] :
    is_string(o) ? [o] : o;
function okleina_os(s) = s[1] == "X" ? 0 : s[1] == "Y" ? 1 : s[1] == "Z" ? 2 : -1;

// === Szczeliny frontów (standard, patrz AGENTS.md, "Standardy frontów") ===
//
// Między sąsiednimi frontami jest 4 mm przerwy, i tyle samo między frontem a każdym innym obiektem:
// ścianą, sufitem, sąsiednim korpusem, stałą listwą itp. Funkcje zamiast stałej, bo zmienne z pliku
// dołączonego przez `use` nie są widoczne w pliku mebla.
function szczelina_frontu() = 0.4;

// O ile krawędź frontu cofa się od granicy swojego pola, zależnie od tego, co jest za tą granicą:
//   "front" = sąsiedni front: każdy z dwóch cofa się o połowę, razem 4 mm;
//   "wolna" = nic, krawędź korpusu z wolną przestrzenią za nią (np. góra skrzyni, dół nad cofniętym
//             cokołem): front kończy się równo z korpusem;
//   cokolwiek innego ("sciana", "sufit", "korpus", ...) = pełna szczelina 4 mm.
function front_odsuniecie(sasiad) =
    sasiad == "front" ? szczelina_frontu() / 2 :
    sasiad == "wolna" ? 0 :
    szczelina_frontu();

// Zakres frontu w jednej osi: pole [a, b] (np. granice modułu), sąsiedzi za granicą a i za granicą b.
// Zwraca [początek, długość] frontu.
function front_zakres(a, b, sasiad_a, sasiad_b) =
    [a + front_odsuniecie(sasiad_a), b - a - front_odsuniecie(sasiad_a) - front_odsuniecie(sasiad_b)];

// Domyślny frez frontów frezowanych (AGENTS.md, "Standardy frontów" pkt 4): podwójny frez-ramka,
// zewnętrzna linia 6 cm od krawędzi frontu, tak samo na drzwiach, frontach szuflad i skrzyń.
// Rodzaj frontu ustala się w specyfikacji mebla; ramka/podwojny nadpisuje się tylko, gdy spec ustala inny wzór.
function frez_ramka() = 6;

// Front z podwójnym frezem w kształcie ramki (dekoracyjna bruzda `ramka` cm od krawędzi,
// dwie równoległe linie frezu w odstępie `odstep_frezow`). Parametry v/t jak w plyta():
// v = [szer, T, wys], t = narożnik formatki. Widoczna (frezowana) strona to ta po stronie
// +Y lokalnego układu formatki (czyli strona v[1], zwykle zewnętrzna/widoczna strona frontu).
// podwojny = false daje pojedynczą linię frezu (jedna ramka w odległości `ramka` od krawędzi).
// okleina/material/nazwa — jak w plyta().
module front_frezowany(v, t, ramka = frez_ramka(), szer_frezu = 0.4, odstep_frezow = 0.6, glebokosc_frezu = 0.3, podwojny = true,
                       okleina, material, nazwa) {
    szer = v[0];
    gl = v[1];
    wys = v[2];
    translate(t == undef ? [0, 0, 0] : t) {
        difference() {
            plyta(v, okleina = okleina, material = material, nazwa = nazwa);
            ramka_frezu(szer, wys, gl, ramka, szer_frezu, glebokosc_frezu);
            if (podwojny) ramka_frezu(szer, wys, gl, ramka + odstep_frezow, szer_frezu, glebokosc_frezu);
        }
    }
}

// Pierścień (obrys ramki) o szerokości linii `w`, w odległości `d` od krawędzi formatki
// szer x wys, wyfrezowany na głębokość `g` od strony +Y (gl = grubość formatki w tej osi).
module ramka_frezu(szer, wys, gl, d, w, g) {
    translate([d - w/2, gl - g, d - w/2]) {
        difference() {
            cube([szer - 2*d + w, g, wys - 2*d + w]);
            translate([w, -0.1, w]) {
                cube([szer - 2*d - w, g + 0.2, wys - 2*d - w]);
            }
        }
    }
}
