use <../libs/plyta.scad>

// Dwie ściany garderoby: A (z kominem) w X = 0..310, B (z biurkiem) przesunięta o 400 w X.
// Front (strona pokoju) w -Y, więc obserwator w pokoju ma +X po prawej. Specyfikacja: duza_garderoba.md.
POKAZ_OTOCZENIE = true;   // false = sam mebel, bez ścian/sufitu (renderowanie: -D POKAZ_OTOCZENIE=false)
POKAZ_FRONTY = true;      // mebel nie ma frontów; zmienna tylko dla skilla render-mebla

if (POKAZ_OTOCZENIE) color("gray", 0.35) sciany();

color("white") {
    komin_lewa();
    komin_prawa();
}

translate([400,0,0]) {
    if (POKAZ_OTOCZENIE) color("gray", 0.35) sciany2();
    color("white") {
        szafka_prawa();
        biurko();
    }
}

module komin_lewa() {
    wysokosci = [40, 80, 120, 160, 200, 240];
    for(w = wysokosci) {
        translate([0,72-49,w]) {
            plyta([89.5-1.8, 49, 1.8]);
        }
    }
    
    wysokosc_wspornika = max(wysokosci)+10;
    translate([89.5-1.8,72-49,0]) {
        plyta([1.8, 10, wysokosc_wspornika]);
    }
    translate([89.5-1.8,72-10,0]) {
        plyta([1.8, 10, wysokosc_wspornika]);
    }
}

module komin_prawa() {
    translate([89.5+58,72-49,0]){
        translate([0,49/2,155]) {
            rotate([0,90,0]) {
                cylinder(h=162.5, r=2);
            }
        }
        translate([0,0,165-1.8]) {
            plyta([162.5, 49, 1.8]);
        }
        translate([162.5-1.8,0,0]) {
            plyta([1.8, 49, 165-1.8]);
        }
        translate([162.5/2,0,0]) {
            plyta([1.8, 49, 165-1.8]);
        }
        translate([0,0,0]) {
            plyta([1.8, 10, 165-1.8]);
        }
        translate([0,49-10,0]) {
            plyta([1.8, 10, 165-1.8]);
        }
        translate([0,10,165-15]) {
            plyta([1.8, 49-20, 10]);
        }
        translate([0,0,165+40]) {
            plyta([110, 49, 1.8]);
        }
        translate([162.5/2,0,165]) {
            plyta([1.8, 49, 40]);
        }
        translate([0,0,165]) {
            plyta([1.8, 10, 40]);
        }
        translate([0,49-10,165]) {
            plyta([1.8, 10, 40]);
        }
    }
}

module szafka_prawa() {
    nozki = 10;
    translate([312-165,60-42,0]) {
        //dol
        translate([0,0,0]) {
            plyta([1.8, 42, 4*41.8+nozki+1.8]);
        }
        translate([165-1.8,0,0]) {
            plyta([1.8, 42, 4*41.8+nozki+1.8]);
        }
        for(w = [0: 1: 4]) {
            translate([1.8,0,41.8*w+nozki]) {
                plyta([165-2*1.8, 42, 1.8]);
            }
            if(w>0) {
                translate([165/2,0,41.8*(w-1)+nozki+1.8]) {
                    plyta([1.8, 42, 40]);
                }
            } else {
                translate([165/2,0,0]) {
                    plyta([1.8, 42, nozki]);
                }
            }
        }
        //gora
        translate([0,0,4*41.8+nozki+1.8]) {
            translate([0,0,0]) {
                plyta([1.8, 42, 100]);
            }
            translate([165-1.8,0,0]) {
                plyta([1.8, 42, 100]);
            }
            translate([1.8,0,40]) {
                plyta([165-2*1.8, 42, 1.8]);
            }
            translate([165/2,0,0]) {
                plyta([1.8, 42, 40]);
            }
            translate([1.8,0,40+41.8]) {
                plyta([165-2*1.8, 42, 1.8]);
            }
            translate([165/2,0,41.8]) {
                plyta([1.8, 42, 40]);
            }
        }
        
    }
}

module biurko() {
    translate([0,5,74]) {
        plyta([147, 55, 1.8]);
        plyta([1.8,55,10], [0,0,-10]);
        plyta([147-1.8*2,1.8,10], [1.8,55-1.8,-10]);
        plyta([1.8,42,10], [147-1.8,55-42,-10]);
        
        translate([0,55-30,60]) {
            //prawa szafka
            translate([57,0,0]) {
                plyta([90-1.8, 30, 1.8]);
            }
            translate([57,0,35]) {
                plyta([90-1.8, 30, 1.8]);
            }
            translate([57,0,70]) {
                plyta([90-1.8, 30, 1.8]);
            }
            translate([147-1.8,0,0]) {
                plyta([1.8, 30, 70+1.8]);
            }
            translate([57-1.8,0,0]) {
                plyta([1.8, 30, 70+1.8]);
            }
            
            //lewa szafka
            translate([57-1.8-1.8,0,0]) {
                plyta([1.8, 30, 35+1.8]);
            }
            translate([0,0,0]) {
                plyta([57-2*1.8, 30, 1.8]);
            }
            translate([10,0,35]) {
                plyta([47-2*1.8, 30, 1.8]);
            }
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
        cube([162.5,10,285]);
    }
    translate([89.5+58+162.5,0,0]) {
        cube([10,72,165]);
    }
    translate([89.5+58+162.5,0,0]) {
        rotate([90,0,180]) {
            linear_extrude(72) {
                polygon([[0, 165], [0, 175], [147, 295], [147,285]]);
            }
        }
    }
}

module sciany2() {
    translate([-10,0,0]) {
        cube([10,60,165]);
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
                polygon([[0, 165], [0, 175], [147, 295], [147,285]]);
            }
        }
    }
}