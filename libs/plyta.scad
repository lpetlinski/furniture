// Formatka płyty: prostopadłościan v = [x, y, z] (cm) w narożniku t.
//
// Każde wywołanie wypisuje w logu linię, z której skill `formatki-mebla` buduje listę formatek:
//   ECHO: "FORMATKA", <długość>, <szerokość>, <grubość>, <v>, <okleina>, <material>, <nazwa>
// (grubość = najmniejszy wymiar v, długość >= szerokość = pozostałe dwa).
//
// okleina — które krawędzie okleić:
//   undef (domyślnie) = automatycznie, liczy skill z geometrii całego mebla: oklejona jest każda
//     krawędź poza tymi, które przylegają do innej płyty mebla (fronty nie zasłaniają krawędzi
//     korpusu, bo się otwierają) i tymi od tyłu mebla; HDF/płyty < 8 mm nigdy nie są oklejane;
//   lista ścian formatki w jej układzie lokalnym (tym samym co v, przed transformacjami rodzica):
//     "+X", "-X", "+Y", "-Y", "+Z", "-Z" — np. ["+Y"] = tylko krawędź od strony +Y;
//     [] albo "brak" = bez okleiny, "wszystkie" = wszystkie 4 krawędzie.
//   Ściany prostopadłe do grubości (lica) są ignorowane.
// material — opcjonalna nazwa materiału (np. "MDF lakierowany"); formatki grupowane są osobno
//   dla każdego materiału i grubości. undef = "płyta <grubość> mm".
// nazwa — opcjonalny opis elementu (np. "bok korpusu"), trafia do kolumny "Elementy".
module plyta(v, t, okleina, material, nazwa) {
    grubosc = min(v);
    reszta = (grubosc == v[0]) ? [v[1],v[2]] : (grubosc == v[1]) ? [v[0],v[2]] : [v[0],v[1]];
    echo("FORMATKA", max(reszta), min(reszta), grubosc, v, okleina, material, nazwa);
    translate(t == undef ? [0, 0, 0] : t) {
        // union() z jednym cube() jest znacznikiem formatki w drzewie CSG (openscad -o x.csg),
        // po którym skill odnajduje jej położenie w układzie świata — nie usuwać.
        union() cube(v);
    }
}

// Front z podwójnym frezem w kształcie ramki (dekoracyjna bruzda ok. `ramka` cm od krawędzi,
// dwie równoległe linie frezu w odstępie `odstep_frezow`). Parametry v/t jak w plyta():
// v = [szer, T, wys], t = narożnik formatki. Widoczna (frezowana) strona to ta po stronie
// +Y lokalnego układu formatki (czyli strona v[1], zwykle zewnętrzna/widoczna strona frontu).
// podwojny = false daje pojedynczą linię frezu (jedna ramka w odległości `ramka` od krawędzi).
// okleina/material/nazwa — jak w plyta().
module front_frezowany(v, t, ramka = 10, szer_frezu = 0.4, odstep_frezow = 0.6, glebokosc_frezu = 0.3, podwojny = true,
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
