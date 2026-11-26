GL_SZAFKI = 45;

lazienka();

module lazienka() {
    sciany();
    lustro();
    geberit();
    translate([0,-GL_SZAFKI,0]) {
        szafkaPodZlew();
        zlew3();
    }
    
}

module lustro() {
    translate([60,0,170]) {
        rotate([-90,0,0]) {
            cylinder(h=2, r=50, center=true);
        }
    }
}

module geberit() {
    color("Seashell") {
        translate([120,-20,0]) {
            cube([325-120, 20, 120]);
        }
    }
}

module sciany() {
    //umywalka
    color("white") {
        translate([0,12,0]) {
            rotate([90,0,0]) {
                linear_extrude(12) {
                    polygon([[0,0],[325,0],[325,165],[325-140,286],[0,286]]);
                }
            }
        }
        //wejscie
        translate([-12,-275,0]) {
            //cube([12,275+12,286]);
        }
    }
}

module szafkaPodZlew() {
    translate([0, 0, 40]) {
        cube([120, GL_SZAFKI, 50]);
    }
}

module zlew1() {
    translate([35,GL_SZAFKI/2,90]) {
        color("white") {
            zlewOkragly(15, 38);
        }
    }
    translate([85,GL_SZAFKI/2,90]) {
        color("white") {
            zlewOkragly(15, 38);
        }
    }
}

module zlew2() {
    zlewOwalny(55,35);
}

module zlew3() {
    zlewOwalny(65,35);
}

module zlew4() {
    zlewKwadratowy(50,35);
}

module zlewKwadratowy(dl, gl) {
    color("white") {
        rogi = 5;
        translate([120/2-dl/2,GL_SZAFKI/2-gl/2,90]) {
            difference() {
                linear_extrude(15) {
                    translate([0,rogi/2,0]) {
                        square([dl, gl-rogi]);
                    }
                    translate([rogi/2,0,0]) {
                        square([dl-rogi, gl]);
                    }
                    translate([rogi/2,rogi/2,0]) {
                        circle(d=rogi);
                    }
                    translate([dl-rogi/2,rogi/2,0]) {
                        circle(d=rogi);
                    }
                    translate([dl-rogi/2,gl-rogi/2,0]) {
                        circle(d=rogi);
                    }
                    translate([rogi/2,gl-rogi/2,0]) {
                        circle(d=rogi);
                    }
                }
                translate([2,2,2]) {
                    linear_extrude(15) {
                        translate([0,rogi/2,0]) {
                            square([dl-4, gl-rogi-4]);
                        }
                        translate([rogi/2,0,0]) {
                            square([dl-rogi-4, gl-4]);
                        }
                        translate([rogi/2,rogi/2,0]) {
                            circle(d=rogi);
                        }
                        translate([dl-rogi/2-4,rogi/2,0]) {
                            circle(d=rogi);
                        }
                        translate([dl-rogi/2-4,gl-rogi/2-4,0]) {
                            circle(d=rogi);
                        }
                        translate([rogi/2,gl-rogi/2-4,0]) {
                            circle(d=rogi);
                        }
                    }
                }
            }
        }
    }
}

module zlewOwalny(dl, gl) {
    color("white") {
        szer = dl-gl;
        translate([120/2-szer/2,(GL_SZAFKI-gl)/2,90]) {
            difference() {
                linear_extrude(15) {
                    square([szer,gl]);
                    translate([0,gl/2,0]) {
                        circle(d=gl);
                    }
                    translate([szer,gl/2,0]) {
                        circle(d=gl);
                    }
                }
                translate([0,2,2]) {
                    linear_extrude(15) {
                        square([szer,gl-4]);
                        translate([0,(gl-4)/2,0]) {
                            circle(d=gl-4);
                        }
                        translate([szer,(gl-4)/2,0]) {
                            circle(d=gl-4);
                        }
                    }
                }
            }
        }
    }
}

module zlewOkragly(wys, sred) {
    translate([0,0,wys/2]) {
        difference() {
            cylinder(h=wys, r=sred/2, center=true);
            translate([0, 0, 1]) {
                cylinder(h=wys, r=sred/2-2, center=true);
            }
        }
    }
}