
color("black"){
    plot();
}

translate([831, -450,0]) {
    color("yellow") {
        dom();
    }

    color("darkgray") {
        kostka();
    }
    
    color("green") {
        //rabatki();
    }
}

color("LightSlateGray") {
    murek();
}

module kostka() {
    //opaska lewa
    translate([-100,-1000,0]) {
        cube([100,1000,5]);
    }
    //taras
    translate([-100,-1000-400,0]) {
        cube([600,400,5]);
    }
    //opaska dol
    translate([0,-1000-100,0]) {
        cube([1241+100,100,5]);
    }
    //opaska prawo
    translate([1241,-478-522,0]) {
        cube([100,522,5]);
    }
    //opaska prawo gora
    translate([1241,-478-100,0]) {
        cube([259+200,100,5]);
    }
    //opaska gora
    translate([0-100,0,0]) {
        cube([567+100,100,5]);
    }
    //chodnik
    translate([567,0,0]) {
        cube([1500-567+100,150,5]);
    }
    //parking prawy
    translate([1340,-1100,0]) {
        rotate([0,0,146+180]){
            cube([500,2100,5]);
        }
    }
    //parking lewy
    translate([1340,-1100,0]) {
        rotate([0,0,153.5+180]){
            cube([500,800,5]);
        }
    }
    //garaz 
    translate([1500,-478,0]) {
        cube([600,478,5]);
    }
    //wejscie od furtki
    translate([1500,150,0]) {
        rotate([0,0,121+180]){
            cube([500,800,5]);
        }
    }
    //furtka
    translate([1500+500,150+300,0]) {
        rotate([0,0,135+180]){
            cube([500,283,5]);
        }
    }
    //brama
    translate([1500+500+200,150+300-200,0]) {
        cube([710,400,5]);
    }
    //brama
    translate([1500+500+200+710,150+300-200,0]) {
        cube([200,200,5]);
    }
}

module murek() {
    translate([831+1500+500,0,0]) {
        cube([20, 200,5]);
    }
    translate([831+1500+500,200,0]) {
        cube([200, 20,5]);
    }
    translate([831+1500+500+200+100+400,200,0]) {
        cube([550, 20,5]);
    }
    translate([831+1500+500+200+100+400+200+10,0,0]) {
        cube([20, 200,5]);
    }
    translate([831+1500+500+200+100+400+200+10,0,0]) {
        cube([200, 20,5]);
    }
    translate([831+1500+500+200+100+400+200+10+200-10,10,0]) {
        rotate([0,0,146+180]){
            cube([20,250,5]);
        }
    }
}

module rabatki() {
    //rabatka
    translate([1740,-1400,0]) {
        rotate([0,0,146+180]){
            cube([100,800,5]);
        }
    }
}

module dom() {
    translate([0,-1000,0]) {
        cube([1241, 1000, 5]);
    }
    translate([1241,-478,0]) {
        cube([259, 478, 5]);
    }
}

module plot() {
    cube([831+1500+500,5,5]);
    translate([0,-5850,0]) {
        cube([5,5850,5]);
    }
    translate([831+1500+500,0,0]) {
        cube([5,200,5]);
    }
    translate([831+1500+500,200,0]) {
        cube([1250,5,5]);
    }
    translate([831+1500+500+1250,200,0]) {
        rotate([0,0,146]){
            cube([5,7360,5]);
        }
    }
}