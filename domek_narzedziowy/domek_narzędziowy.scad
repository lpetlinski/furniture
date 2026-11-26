SZEROKOSC = 250;
GLEBOKOSC = 300;
WYSOKOSC = 200;
KAT_DACHU = 85;
DRZWI_SZER = 120;
DRZWI_WYS = 180;
PODLOGA_WYS = 10;

BELKA_SZ = 10;
BELKA_GL = 10;

przod();
translate([0, GLEBOKOSC-2*BELKA_GL, 0]) {
    tyl();
}
translate([0, GLEBOKOSC/3, 0]) {
    srodek(GLEBOKOSC*2/3);
}

translate([0, GLEBOKOSC*2/3, 0]) {
    srodek(GLEBOKOSC/3);
}

//cube([250, 300, 200]);
module przod() {
    //lewy przod
    belkaPrzod();
    //prawy przod
    translate([SZEROKOSC-BELKA_SZ, 0, 0]) {
        belkaPrzod();
    }
    //drzwi lewe
    translate([SZEROKOSC/2-DRZWI_SZER/2-BELKA_SZ, 0, 0]) {
        belkaPrzod();
    }
    // drzwi prawe
    translate([SZEROKOSC/2+DRZWI_SZER/2, 0, 0]) {
        belkaPrzod();
    }
    // drzwi gora
    translate([SZEROKOSC/2-DRZWI_SZER/2, 0, DRZWI_WYS]) {
        cube([DRZWI_SZER, BELKA_GL, BELKA_SZ]);
    }
    // podloga
    translate([0, BELKA_GL, PODLOGA_WYS]) {
        belkaPozioma();
    }
    //gora
    belkaGorna(GLEBOKOSC);
}

module tyl() {
    //lewy tyl
    belkaTyl();
    //prawy tyl
    translate([SZEROKOSC-BELKA_SZ, 0, 0]) {
        belkaTyl();
    }
    // srodek
    for(i=[1:1:2]) {
        translate([SZEROKOSC/3*i, 0, 0]) {
            belkaTyl();
        }
    }
    // podloga
    translate([0, -BELKA_GL, PODLOGA_WYS]) {
        belkaPozioma();
    }
    //gora
    belkaGorna(0);
}

module srodek(glebokosc) {
    //lewy
    belka(glebokosc);
    //prawy
    translate([SZEROKOSC-BELKA_SZ, 0, 0]) {
        belka(glebokosc);
    }
    // podloga
    translate([0, BELKA_GL, PODLOGA_WYS]) {
        belkaPozioma();
    }
    //wsporniki
    translate([SZEROKOSC/3, BELKA_GL, 0]) {
        cube([BELKA_SZ, BELKA_GL, PODLOGA_WYS]);
    }
    translate([SZEROKOSC*2/3, BELKA_GL, 0]) {
        cube([BELKA_SZ, BELKA_GL, PODLOGA_WYS]);
    }
    //gora
    belkaGorna(glebokosc);
}


module belkaPrzod() {
    belka(GLEBOKOSC);
}

module belka(glebokosc) {
    cube([BELKA_SZ, BELKA_GL, WYSOKOSC+glebokosc/tan(KAT_DACHU)]);
}

module belkaTyl() {
    belka(0);
}

module belkaPozioma() {
    cube([SZEROKOSC, BELKA_GL, BELKA_SZ]);
}

module belkaGorna(glebokosc) {
    translate([0, 0, WYSOKOSC+glebokosc/tan(KAT_DACHU)]) {
        cube([SZEROKOSC, BELKA_GL, BELKA_SZ]);
    }
}