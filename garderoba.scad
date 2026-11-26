sciany();
okno();
polki();

module sciany() {
    //podloga
    translate([0,-167,-1]) {
        cube([325,167,1]);
    }
    //tyl
    difference() {
        translate([0,0,0]) {
            cube([325,12,285]);
        }
        translate([175,-2,289.09]) {
            rotate([0,39.6,0]) {
                cube([200,20,100]);
            }
        }
    }
    //prawo
    translate([325,-167,0]) {
        cube([25,167+12,165]);
    }
    //lewo
    translate([-12,-167,0]) {
        cube([12,167+12,285]);
    }
    //przod
    *translate([0,-167-12,0]) {
        difference() {
            translate([-12,0,0]) {
                cube([325+12+25,12,285]);
            }
            translate([175,-2,289.09]) {
                rotate([0,39.6,0]) {
                    cube([240,20,110]);
                }
            }
            translate([22.4+6.5,-2,0]) {
                cube([89,20,203]);
            }
        }
    }
    //lewa rekuperacja
    translate([0,-167,0]) {
        cube([22.4,26,285]);
    }
    //prawa rekuperacja
    translate([22.4+6.5+89+11.5,-167,0]) {
        cube([31,26.2,285]);
    }
    // skrzynka
    color("white") {
        translate([0,-10,0]) {
            cube([88.5,10,58.5]);
        }
    }
}

module okno() {
    translate([180,-167,285]) {
        rotate([0,39.6,0]) {
            difference() {
                cube([190,167,10]);
                translate([10,26,-5]) {
                    cube([190-28-10,74,20]);
                }
            }
        }
    }
}

module polki() {
    color("white") {
        wieszak();
    }
    polkiWejscie();
    polkaRozdzielnia();
}

module wieszak() {
    translate([325-60,0,0]) {
        //lewa
        //translate([0,-1.8,0]) {
        //    cube([50,1.8,165]);
        //}
        //prawa
        //translate([0,-167,0]) {
        //    cube([50,1.8,165]);
        //}
        //lewa
        translate([20,-167/2,0]) {
          plyta([40,1.8,165]);
        }
        //drazek
        translate([30,0,150]) {
            rotate([90,0,0]) {
                cylinder(h=167, r=2, center=false);
            }
        }
    }
}

module polkiWejscie() {
    translate([325-60-1.8,-167,0]) {
        translate([0,0,0]) {
            polkiIBoczek(200, 35, 26, 3, 35, 1);
        }
        translate([-35,0,0]) {
            polkiIBoczek(175, 35, 26, 3, 35, 1);
        }
        translate([0,0,0]) {
            polkiBezBoczka(70, 26, 1, 35, 4);
        }
        translate([-70,0,0]) {
            polkiIBoczek(260, 35, 26, 5, 35, 1);
        }
        translate([-105+1.8,0,0]) {
            plyta([1.8 , 26 , 275]);
        }
        //szuflady 1
        translate([-35+1.8, 0, 0]) {
            cube([35-1.8,26,34]);
        }
        translate([-35+1.8, 0, 35]) {
            cube([35-1.8,26,34]);
        }
        //szuflady 2
        translate([-35*2+1.8, 0, 0]) {
            cube([35-1.8,26,34]);
        }
        translate([-35*2+1.8, 0, 35]) {
            cube([35-1.8,26,34]);
        }
        //szuflady 3
        translate([-35*3+1.8, 0, 0]) {
            cube([35-1.8,26,34]);
        }
        translate([-35*3+1.8, 0, 35]) {
            cube([35-1.8,26,34]);
        }
    }
}

module polkiIBoczek(wys, sz, gl, ip, wp, start=0, dol=0) {
    plyta([1.8 , gl , wys], true);
    polkiBezBoczka(sz, gl, ip, wp, start, dol);
}

module polkiBezBoczka(sz, gl, ip, wp, start = 0, dol=0) {
    for(p = [1 : 1: ip]) {
        translate([-sz+1.8,0,(start+p)*wp-dol]) {
            plyta([sz-1.8, gl, 1.8]);
        }
    }
}

module polkaRozdzielnia() {
    gl = 35;
    translate([0,-gl,0]) {
        //lewa
        translate([0,0,59+1.8]) {
            plyta([1.8, gl, 275-59-1.8], true);
        }
        translate([0,0,0]) {
            plyta([1.8,gl,59], true);
        }
        //nad skrzynka
        translate([0,0,59]) {
            plyta([90+1.8,gl,1.8]);
        }
        translate([45,0,59+1.8]) {
            polkiIBoczek(4*35, 45, gl, 3, 35);
        }
        translate([90,0,59+1.8]) {
            polkiIBoczek(275-59-1.8, 45, gl, 3, 35);
        }
        translate([90,0,59+1.8+4*35-45]) {
            polkiBezBoczka(90, gl, 2, 45);
        }
        //prawa
        translate([90,0,0]) {
            plyta([1.8,gl,59]);
        }
        //drugi
        translate([90+35,0,0]) {
            polkiIBoczek(59+4*35+1.8, 35, gl, 4, 36, 1, 13);
        }
        translate([90+35*2,0,0]) {
            polkiIBoczek(275, 35, gl, 4, 36, 1, 13);
        }
        translate([90+70,0,59+1.8+4*35-45]) {
            polkiBezBoczka(70, gl, 2, 45);
        }
        //trzeci
        translate([90+35*3,0,0]) {
            polkiIBoczek(59+4*35+1.8, 35, gl, 4, 36, 1, 13);
        }
        translate([90+35*4,0,0]) {
            polkiIBoczek(235, 35, gl, 4, 36, 1, 13);
        }
        translate([90+70+70,0,59+1.8+4*35-45]) {
            polkiBezBoczka(70, gl, 1, 45);
        }
        //czwarty
        translate([90+35*5,0,0]) {
            polkiIBoczek(200, 35, gl, 4, 36, 1, 13);
        }
        color("BurlyWood") {
            //kosz przed rozdzielnia
            translate([1.8,0,0]) {
                plyta([88, 20, 1.8]);
            }
            translate([1.8+0.5,0,1.8+0.5]) {
                cube([43,20,58-1.8]);
            }
            translate([43+1.8+1,0,1.8+0.5]) {
                cube([43,20,58-1.8]);
            }
            //szuflady na prawo 1
            translate([90+1.8, 0, 0]) {
                cube([35-1.8,35,29]);
            }
            translate([90+1.8, 0, 29]) {
                cube([35-1.8,35,29]);
            }
            //szuflady na prawo 2
            translate([90+1.8+35, 0, 0]) {
                cube([35-1.8,35,29]);
            }
            translate([90+1.8+35, 0, 29]) {
                cube([35-1.8,35,29]);
            }
            //szuflady na prawo 3
            translate([90+1.8+35*2, 0, 0]) {
                cube([35-1.8,35,29]);
            }
            translate([90+1.8+35*2, 0, 29]) {
                cube([35-1.8,35,29]);
            }
            //szuflady na prawo 4
            translate([90+1.8+35*3, 0, 0]) {
                cube([35-1.8,35,29]);
            }
            translate([90+1.8+35*3, 0, 29]) {
                cube([35-1.8,35,29]);
            }
            //szuflady na prawo 5
            translate([90+1.8+35*4, 0, 0]) {
                cube([35-1.8,35,29]);
            }
            translate([90+1.8+35*4, 0, 29]) {
                cube([35-1.8,35,29]);
            }
        }
    }
}

module plyta(vec, trim = false) {
    if(vec[0] == 1.8) {
        echo([max(vec[1], vec[2]), min(vec[1], vec[2]), vec[0]]);
    } else if(vec[1] == 1.8) {
        echo([max(vec[0],vec[2]), min(vec[0],vec[2]), vec[1]]);
    } else {
        echo([max(vec[0], vec[1]), min(vec[0], vec[1]), vec[2]]);
    }
    color("white") {
        cube(vec);
    }
    if(true) {
        if(vec[0] > vec[2]) {
            translate([vec[0]/2-15,0,5]) {
                rotate([90,0,0]) {
                    color("black") {
                        text(str(vec[0]));
                    }
                }
            }
        }
        if(vec[0] < vec[2]) {
            translate([-10,0,vec[2]-10]) {
                rotate([90,0,0]) {
                    color("black") {
                        text(str(vec[2]));
                    }
                }
            }
        }
    }
    if(trim && false) {
        color("BurlyWood") {
            translate([0,0,0]) {
                cube([vec[0],0.5, vec[2]]);
            }
        }
    }
}