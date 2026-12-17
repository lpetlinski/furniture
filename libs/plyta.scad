module plyta(v, t) {
    grubosc = min(v);
    reszta = (grubosc == v[0]) ? [v[1],v[2]] : (grubosc == v[1]) ? [v[0],v[2]] : [v[0],v[1]];
    echo(max(reszta), min(reszta), grubosc);
    if(t != undef) {
        translate(t) {
            cube(v);
        }
    } else {
        cube(v);
    }
}

// Front z podwójnym frezem w kształcie ramki (dekoracyjna bruzda ok. `ramka` cm od krawędzi,
// dwie równoległe linie frezu w odstępie `odstep_frezow`). Parametry v/t jak w plyta():
// v = [szer, T, wys], t = narożnik formatki. Widoczna (frezowana) strona to ta po stronie
// +Y lokalnego układu formatki (czyli strona v[1], zwykle zewnętrzna/widoczna strona frontu).
// podwojny = false daje pojedynczą linię frezu (jedna ramka w odległości `ramka` od krawędzi).
module front_frezowany(v, t, ramka = 10, szer_frezu = 0.4, odstep_frezow = 0.6, glebokosc_frezu = 0.3, podwojny = true) {
    szer = v[0];
    gl = v[1];
    wys = v[2];
    translate(t == undef ? [0, 0, 0] : t) {
        difference() {
            plyta(v);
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