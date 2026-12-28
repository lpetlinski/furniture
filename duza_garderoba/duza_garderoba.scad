use <../libs/plyta.scad>

// Przełączniki (AGENTS.md, reguła 12). Mebel jest otwarty, nie ma frontów: POKAZ_FRONTY jest tylko dla spójności z render-mebla.
POKAZ_OTOCZENIE = true;
POKAZ_FRONTY = true;

WNEKA_P = 163;   // szerokość wnęki prawej ściany A (pomiar 2026-12-28)
H_KOL = 164;     // początek skosu: wysokość ściany kolankowej (2026-12-28; skos kończy się na 285 po 147 w poziomie)
H_PP = H_KOL - 1; // wierzch półki środkowej wnęki prawej: 1 cm zapasu pod początkiem skosu (reguła 11)

if (POKAZ_OTOCZENIE) sciany();

color("white") {
    komin_lewa();
    komin_prawa();
}

translate([400,0,0]) {
    if (POKAZ_OTOCZENIE) sciany2();
    color("white") {
        szafka_prawa();
        biurko();
    }
}

module komin_lewa() {
    wysokosci = [40, 80, 120, 160, 200, 240];
    for(w = wysokosci) {
        plyta([89.5-1.8, 49, 1.8], [0,72-49,w], "wszystkie", "biała", "polki komin");
    }
    
    wysokosc_wspornika = max(wysokosci)+10;
    plyta([1.8, 10, wysokosc_wspornika], [89.5-1.8,72-49,0], "wszystkie", "biała", "polki komin wspornik");
    plyta([1.8, 10, wysokosc_wspornika], [89.5-1.8,72-10,0], "wszystkie", "biała", "polki komin wspornik");
}

module komin_prawa() {
    translate([89.5+58,72-49,0]){
        // dwa drążki ⌀ 4: między nogą przy kominie a przegrodą i między przegrodą a bokiem przy ścianie
        for (d = [[1.8, WNEKA_P/2], [WNEKA_P/2+1.8, WNEKA_P-1.8]]) {
            translate([d[0],49/2,H_PP-10]) {
                rotate([0,90,0]) {
                    cylinder(h=d[1]-d[0], r=2);
                }
            }
        }
        plyta([WNEKA_P, 49, 1.8],[0,0,H_PP-1.8], "wszystkie", "biała", "komin prawa polka srodkowa");
        plyta([1.8, 49, H_PP-1.8], [WNEKA_P-1.8,0,0], "wszystkie", "biała", "komin prawa podstawa");
        plyta([1.8, 49, H_PP-1.8], [WNEKA_P/2,0,0], "wszystkie", "biała", "komin prawa podstawa");
        plyta([1.8, 10, H_PP-1.8], [0,0,0], "wszystkie", "biała", "komin prawa noga");
        plyta([1.8, 10, H_PP-1.8], [0,49-10,0], "wszystkie", "biała", "komin prawa noga");
        plyta([1.8, 49-20, 10], [0,10,H_PP-15], "wszystkie", "biała", "komin prawa wieszak");
        plyta([110, 49, 1.8], [0,0,H_PP+40], "wszystkie", "biała", "komin prawa polka gorna");
        plyta([1.8, 49, 40], [WNEKA_P/2,0,H_PP], "wszystkie", "biała", "komin prawa przegroda");
        plyta([1.8, 10, 40], [0,0,H_PP], "wszystkie", "biała", "komin prawa noga gorna");
        plyta([1.8, 10, 40], [0,49-10,H_PP], "wszystkie", "biała", "komin prawa noga gorna");
    }
}

module szafka_prawa() {
    nozki = 10;
    translate([312-165,60-42,0]) {
        //dol
        plyta([1.8, 42, 4*41.8+nozki+1.8], [0,0,0], "wszystkie", "biała", "regał bok dolny");
        plyta([1.8, 42, 4*41.8+nozki+1.8], [165-1.8,0,0], "wszystkie", "biała", "regał bok dolny");
        for(w = [0: 1: 4]) {
            plyta([165-2*1.8, 42, 1.8], [1.8,0,41.8*w+nozki], ["+Y", "-Y"], "biała", "regał półka");
            if(w>0) {
                plyta([1.8, 42, 40], [(165-1.8)/2,0,41.8*(w-1)+nozki+1.8], ["+Y", "-Y"], "biała", "regał przegroda");
            } else {
                plyta([1.8, 42, nozki], [(165-1.8)/2,0,0], ["-Z", "+Y", "-Y"], "biała", "regał noga");
            }
        }
        //gora
        translate([0,0,4*41.8+nozki+1.8]) {
            plyta([1.8, 42, 100], [0,0,0], "wszystkie", "biała", "regał bok górny");
            plyta([1.8, 42, 100], [165-1.8,0,0], "wszystkie", "biała", "regał bok górny");
            plyta([165-2*1.8, 42, 1.8], [1.8,0,40], ["+Y", "-Y"], "biała", "regał półka");
            plyta([1.8, 42, 40], [(165-1.8)/2,0,0], ["+Y", "-Y"], "biała", "regał przegroda");
            plyta([165-2*1.8, 42, 1.8], [1.8,0,40+41.8], ["+Y", "-Y"], "biała", "regał półka");
            plyta([1.8, 42, 40], [(165-1.8)/2,0,41.8], ["+Y", "-Y"], "biała", "regał przegroda");
        }
        
    }
}

module biurko() {
    translate([0,5,74]) {
        plyta([147, 55, 1.8], [0,0,0], "wszystkie", "biała", "blat biurka");
        plyta([1.8,55,10], [0,0,-10], "wszystkie", "biała", "wspornik blatu");
        plyta([147-1.8*2,1.8,10], [1.8,55-1.8,-10], "wszystkie", "biała", "wspornik blatu");
        plyta([1.8,42,10], [147-1.8,55-42,-10], "wszystkie", "biała", "wspornik blatu");
        
        translate([0,55-30,60]) {
            //prawa szafka
            plyta([90-1.8, 30, 1.8], [57,0,0], ["+Y", "-Y"], "biała", "szafka wisząca prawa półka");
            plyta([90-1.8, 30, 1.8], [57,0,35], ["+Y", "-Y"], "biała", "szafka wisząca prawa półka");
            plyta([90-1.8, 30, 1.8], [57,0,70], ["+Y", "-Y"], "biała", "szafka wisząca prawa półka");
            plyta([1.8, 30, 70+1.8], [147-1.8,0,0], "wszystkie", "biała", "szafka wisząca prawa bok");
            plyta([1.8, 30, 70+1.8], [57-1.8,0,0], "wszystkie", "biała", "szafka wisząca prawa bok");
            
            //lewa szafka
            plyta([1.8, 30, 35+1.8], [57-1.8-1.8,0,0], "wszystkie", "biała", "szafka wisząca lewa bok");
            plyta([57-2*1.8, 30, 1.8], [0,0,0], ["+Y", "-Y", "-X"], "biała", "szafka wisząca lewa dol");
            plyta([47-2*1.8, 30, 1.8], [10,0,35], ["+Y", "-Y", "-X"], "biała", "szafka wisząca lewa gora");
        }
    }
}

module sciany() {
    translate([-10,0,0]) {
        cube([10,72,285]);
    }
    translate([0,72,0]) {
        cube([89.5,10,285]);
    }
    translate([89.5,72-49,0]) {
        cube([10,49,285]);
    }
    translate([89.5,72-49,0]) {
        cube([58,10,285]);
    }
    translate([89.5+58-10,72-49,0]) {
        cube([10,49,285]);
    }
    translate([89.5+58,72,0]) {
        cube([WNEKA_P,10,285]);
    }
    translate([89.5+58+WNEKA_P,0,0]) {
        cube([10,72,H_KOL]);
    }
    translate([89.5+58+WNEKA_P,0,0]) {
        rotate([90,0,180]) {
            linear_extrude(72) {
                polygon([[0, H_KOL], [0, H_KOL+10], [147, 295], [147,285]]);
            }
        }
    }
}

module sciany2() {
    translate([-10,0,0]) {
        cube([10,60,H_KOL]);
    }
    translate([0,60,0]) {
        cube([312,10,285]);
    }
    translate([312,00,0]) {
        cube([10,60,285]);
    }
    
    translate([0,60,0]) {
        rotate([90,0,0]) {
            linear_extrude(60) {
                polygon([[0, H_KOL], [0, H_KOL+10], [147, 295], [147,285]]);
            }
        }
    }
}