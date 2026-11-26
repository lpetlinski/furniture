use <../libs/plyta.scad>

mury();

//szafa();

siedzisko();


module mury() {
    //stronaSzafy();
    stronaGarazu();
    
    //wejscie
    translate([-25,0,0]) {
        difference() {
            cube([281+25,25,275]);
            translate([25+101.5,-1,0]) {
                cube([139,30,218.5]);
            }
        }
    }
    translate([127-10,-348-25,0]) {
        //salon
        difference() {
            cube([153.5+10+25,25,275]);
            translate([10+23,-1,0]) {
                cube([90,30,207]);
            }
        }
    }
}
module stronaSzafy() {
    //drzwi
    translate([101.5+139-39,10,0]) {
        cube([39,10,218.5]);
    }
    translate([-25,-166,0]) {
        //wneka
        cube([25,166,275]);
    }
    translate([-25,-166-10,0]) {
        //wneka
        cube([127+25,10,275]);
    }
    translate([127-10,-166-182.5,0]) {
        //wneka
        cube([10,182.5-10,275]);
    }
}

module stronaGarazu() {
    
    translate([281,-348,0]) {
        //garaz
        difference() {
            cube([25,348+25,275]);
            translate([-1,36.5,0]) {
                cube([30,87.5,207]);
            }
        }
    }
}

module szafa() {
    color("white") {
        translate([0,-166,0]) {
            cube([60,166,275]);
        }
    }
}

module siedzisko() {
    translate([281,0,0]) {
        color("white") {
            translate([-20,-20,0]) {
                cube([20,20,275]);
            }
            // siedzisko
            translate([-30-1.8,-20-80,0]) {
                cube([30,80,50]);
            }
            // siedzisko
            translate([-30-1.8,-20-80-80,0]) {
                cube([30,80,30]);
            }
            //plyta
            plyta([1.8,160,170], [-1.8,-180,0]);
            //polka
            plyta([1.8,160,20], [-1.8, -180, 170]);
            plyta([15,160,1.8], [-1.8-15, -180, 170]);
        }
    }
}