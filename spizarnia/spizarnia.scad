
sciany();
color("white") {
    polki();
}

module sciany() {
    // podloga
    translate([0,-111,-1]) {
        cube([168.5,111,1]);
    }
    //tyl
    cube([168.5, 12, 275]);
    //lewo
    translate([-12,-111,0]){
        cube([12, 111+12, 275]);
    }
    //prawo
    translate([168.5, -111,0]) {
        cube([25, 111+12, 275]);
    }
    //drzwi
    *translate([-12,-111-25,0]) {
        difference() {
            cube([168.5+12+25, 25, 275]);
            translate([12+43.5,-5,0]) {
                cube([89, 35, 203]);
            }
        }
    }
    //szafka
    color("white") {
        translate([168.5-2,-97-8,0]) {
            cube([2, 97, 63]);
        }
    }
}

module polki() {
    wysokosci = [65,95,125,155,185,215];
    for(w = wysokosci) {   
       //lewa 
        translate([0,-111,w]) {
            cube([35, 111, 1.8]);
            echo([35, 111, 1.8]);
        }
        translate([35,-35,w]) {
           cube([168.1-35-30, 35, 1.8]); 
            echo([168.1-35-30, 35, 1.8]);
        }
        translate([168.1-30,-111.5,w]) {
           cube([30, 111.3, 1.8]); 
            echo([30, 111.3, 1.8]);
        }
    }
    
}