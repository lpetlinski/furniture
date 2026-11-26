
pryzma();
wiata(130, 150, 450, false);
translate([520, 0, 0]) {
    wiata(150, 100, 500, true);
}

module pryzma() {
    color("brown") {
        translate([0, -140, 0]) {
            cube([370, 140, 120]);
        }
    }
}

module wiata(wys, szer, dl, pelnySr) {
    translate([-50, 0, 0]) {
        bokWiaty(wys, szer);
    }
    for(i=[0 : 1 : dl/100-1]) {
        translate([i*100+50, 0, 0]) {
            if(pelnySr) {
                bokWiaty(wys, szer);
            } else {
                srodekWiaty(wys, szer);
            }
        }
    }
    translate([dl-50, 0, 0]) {
        bokWiaty(wys, szer);
    }
    for(i=[0 : 1 : wys/12-1]) {  
        translate([-50, 4, i*12]) {
            deska(dl);
        }
    }
    for(i=[0 : 1 : szer/12]) {  
        translate([-50, 4-i*12, wys+i*1.7]) {
            rotate([82, 0, 0]) {
                deska(dl);
            }
        }
    }
    for(i=[1 : 1 : 2]) {  
        translate([-50, -szer, wys+szer/tan(82)-i*12]) {
            deska(dl);
        }
    }
    for(i=[0:1:wys/12-1]) {
        translate([-54, 0, i*12]) {
            rotate([0, 0, -90]) {
                deska(szer);
            }
        }
    }
    for(i=[0:1:wys/12-1]) {
        translate([dl-50+4, 0, i*12]) {
            rotate([0, 0, -90]) {
                deska(szer);
            }
        }
    }
}

module bokWiaty(wys, szer) {
    cube([4, 5, wys]);
    translate([0, 0, wys-5]) {
        rotate([82, 0, 0]) {
            cube([4, 5, szer]);
        }
    }
    translate([0, -szer, 0]){
        cube([4,5,wys+szer/tan(82)]);
    }
}

module srodekWiaty(wys, szer) {
    cube([4, 5, wys]);
    translate([0, 0, wys-5]) {
        rotate([82, 0, 0]) {
            cube([4, 5, szer]);
        }
    }
}

module deska(dlugosc) {
    cube([dlugosc, 2.5, 10]);
}