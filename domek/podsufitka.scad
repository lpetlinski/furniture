use <tree_with_seed.scad>;

domek();

color("green"){
    translate([180+300+205, -1000+40, 145]) {
        //cube([120,65,225]);
    }
}

module domek() {
    fundamenty();
    teren();
    mury();
    translate([0,0,275+39+150]) {
        dach();
    }
    color("Goldenrod"){
        podbitka2();
        podbitkaSzczyty();
    }
    translate([1241,-478+45,275+20]) {
        tarasNadGarazem3();
    }
}

module fundamenty() {
    color("DarkGray") {
        translate([5,-1000+45+5,-100]) {
            cube([1241-10,1000-10,100]);
        }
        translate([1241-5,-478+45+5,-100]) {
            cube([259,478-10,100]);
        }
    }
}

module teren() {
    planowanyTeren();
    //aktualnyTeren();
    //mapaTerenu();
    color("LimeGreen") {
        translate([-2000,-4000,-102]) {
            cube([6000,6000,2]);
        }
    }
    //plot();
    skrzynkaElektryczna();
    nowyPlot();
    taras1c(700,500);
    drzewa();
}

module mapaTerenu() {
    translate([-565, 1150, -50]) {
        //for(i = [0:-10:-70]) {
            //color([1,i*(-1)/70,0]){
                //intersection() {
                    //translate([0,-5000,i-10]) {
                     //   cube([5000, 5000, 10]);
                    //}
                    scale([100, 100, 1]) {
                        mirror([0,1,0]) {
                            surface(file = "domek_heightmap.dat", center = false, convexity = 5);
                        }
                    }
                //}
            //}
        //}
    }
}

module aktualnyTeren() {
    color("LimeGreen") {
        translate([0,0,-100]){
            //front
            translate([0,45,0]) {
                skarpa(1500);
            }
            //rog kuchnia
            translate([0,45,0]) {
                rotate([0,0,90]) {
                    skarpaRog();
                }
            }
            //fix
            translate([0,45-1000,0]) {
                rotate([0,0,90]) {
                    skarpa(1000);
                }
            }
            //rog salon
            translate([0,45-1000,0]) {
                rotate([0,0,180]) {
                    skarpaRog();
                }
            }
            //salon
            translate([1241,45-1000,0]) {
                rotate([0,0,180]) {
                    skarpa(1241);
                }
            }
            //rog pokoj
            translate([1241,45-1000,0]) {
                rotate([0,0,-90]) {
                    skarpaRog();
                }
            }
            //lazienka
            translate([1241,45-1000+552,0]) {
                rotate([0,0,-90]) {
                    skarpa(552);
                }
            }
            //rog lazienka
            translate([1500,45-1000+552,0]) {
                rotate([0,0,-90]) {
                    skarpaRog();
                }
            }
            //gazraz przy lazience
            translate([1500,45-1000+552,0]) {
                rotate([0,0,180]) {
                    skarpa(259);
                }
            }
            //garaz
            translate([1500,45,0]) {
                rotate([0,0,-90]) {
                    skarpa(478);
                }
            }
            //rog garaz
            translate([1500,45,0]) {
                rotate([0,0,0]) {
                    skarpaRog();
                }
            }
        }
    }
}
module skarpa(dl) {
    rotate([0,0,90]) {
        rotate([90,0,0]) {
            linear_extrude(dl) {
                skarpa2d();
            }
        }
    }
}

module skarpaRog(a=90) {
    rotate_extrude(angle=a) {
        skarpa2d();
    }
}

module skarpa2d() {
    polygon(points=[[0,0],[0,50],[200,50],[210,47],[220,40],[230,30],[240,10],[250,0]], paths=[[0,1,2,3,4,5,6,7]]);
}

module plot() {
    //lewy
    translate([0,0,-100]) {
        translate([-831-5,450-45-5000,0]) {
            cube([5,5000,150]);
        }
    }
    //front
    translate([0,0,-100]) {
        translate([-831,450-45,0]) {
            cube([831+1500+500,5,150]);
        }
    }
    //front do furtki
    translate([0,0,-100]) {
        translate([1500+500,450-45,0]) {
            cube([5,200,150]);
        }
    }
    //wejscie
    translate([0,0,-100]) {
        translate([1500+500,450-45+200,0]) {
            cube([1250,5,150]);
        }
    }
    //row
    translate([0,0,-100]) {
        translate([1500+500+1250,450-45+200,0]) {
            rotate([0,0,146]) {
                cube([5,7000,150]);
            }
        }
    }
}

module skrzynkaElektryczna() {
    translate([1500+500+55,450-45+200-10,-100]) {
        cube([40,30,85]);
        translate([40,0,0]) {
            cube([40,30,85+60]);
        }
    }
}

module nowyPlot() {
    //lewy
    translate([0,0,-100]) {
        translate([-831-5,450-45-5000,0]) {
            cube([5,5000,150]);
        }
    }
    //front
    translate([0,0,-100]) {
        translate([-831,450-45,0]) {
            cube([831+1500+500,5,150]);
        }
    }
    //front do furtki
    color("lightgray") {
        translate([0,0,-100]) {
            translate([1500+500+20,450-45,0]) {
                rotate([0,0,90]) {
                    murek(200,160);
                }
            }
        }
    }
    //wejscie
    translate([0,0,-100]) {
        translate([1500+500,450-45+200,0]) {
            // murek przy skrzynce elektrycznej
            color("lightgray") {
                //cube([200,20,150]);
                difference() {
                    murek(200, 160);
                    translate([55,-10,0]) {
                        cube([80,40,145]);
                    }
                }
            }
            //slupek
            color("lightgray") {
                translate([300,0,0]) {               
                    //cube([20,20,150]);
                    murek(50,160);
                }
            }
            // furtka i brama
            color("LightSlateGray") {
                // furtka 1,25 przeswit
                //furtka
                translate([200,5,0]) {
                    cube([100,5,150]);
                }
                
                //brama
                translate([350,5,0]) {
                    rotate([0,0,-90]) {
                        cube([199,5,150]);
                    }
                }
                //brama
                translate([750,5,0]) {
                    rotate([0,0,-90]) {
                        cube([199,5,150]);
                    }
                }
            }
            color("lightgray") {
                // murek na prawo od bramy
                translate([750,0,0]) {
                    murek(530,160);
                }
                // murek przy smietniku
                translate([900+20,-200,0]) {
                    rotate([0,0,90]) {
                        murek(200,160);
                    }
                }
                /*translate([820,-200,0]) {
                    cube([20,200,150]);
                }
                // murek przy drzwiach to smietnika
                translate([820,-200,0]) {
                    cube([100,20,150]);
                }*/
            }
            color("LightSlateGray") {
                // drzwi do smietnika
                translate([920,-200+5,0]) {
                    cube([100,5,150]);
                }
            }
            color("lightgray") {
                // murek przy drzwiach do smietnika
                translate([1020,-200,0]) {
                    murek(100,160);
                }
            }
        }
    }
    //row
    translate([0,0,-100]) {
        translate([1500+500+1250,450-45+200,0]) {
            rotate([0,0,146]) {
                cube([5,7000,150]);
            }
        }
    }
}

module murek(sz, wys) {
    bloczekSzerokosc = 50;
    bloczekWysokosc = 20;
    bloczekGlebokosc = 20;
    przesuniecie = 0.5;
    for(asz = [0 : 1 : floor(sz/bloczekSzerokosc)-1]) {
        for(awys = [0 : 1 : floor(wys/bloczekWysokosc)-1]) {
            translate([asz*bloczekSzerokosc,0,awys*bloczekWysokosc]) {
                cegielka(bloczekSzerokosc, bloczekWysokosc, bloczekGlebokosc);
            }
        }
        
    }
}
module cegielka(sz, wys, gl) {
    difference() {
                    cube([sz-1,gl,wys-1]);
                }
}

module planowanyTeren() {
    color("green") {
        translate([0,0,-100]){
            //front
            translate([-100,45,0]) {
                cube([565+100,200-5,50]);
            }
            /*translate([0,45,0]) {
                skarpa(565);
            }*/
            translate([565,45,0]) {
                cube([1300,200-5,50]);
            }
            //rog kuchnia
            translate([0,45,0]) {
                rotate([0,0,115]) {
                    skarpaRog(65);
                }
            }
            //fix
            translate([0,45-1000,0]) {
                rotate([0,0,90]) {
                    skarpa(1000);
                }
            }
            //rog salon
            translate([0,45-1000,0]) {
                rotate([0,0,180]) {
                    skarpaRog();
                }
            }
            //salon
            translate([1241+250,45-1000,0]) {
                rotate([0,0,180]) {
                    skarpa(1241+200);
                }
            }
            //rog pokoj
            translate([1241,45-1000,0]) {
                linear_extrude(50) {
                    polygon([[0,0], [0, -200], [250,-200],[100,-100], [360, 430],[0, 430]]);
                }
            }
            translate([1241+750,45-1000-300,0]) {
                rotate([0,0,146]) {
                    skarpa(500);
                }
            }
        }
    }
    color("lightgray") {
        //wejscie
        translate([45+108+180+108+25+100,45-5,-50]) {
            cube([140,150,50]);
            // schody przy wejsciu
            translate([-20,0,0]) {
                cube([20,100,32]);
            }
            translate([-40,0,0]) {
                cube([20,100,16]);
            }
            //rabatka
            translate([0,200,-50]) {
                cube([1300,10,50]);
            }
            //rabatka prawa
            translate([-565-100,200,-50]) {
                cube([565+100,10,50]);
            }
            /*translate([0,150,-50]) {
                cube([10,50,50]);
            }*/
        }
        //wejscie - skos
        translate([45+108+180+108+25+100+140,45-5,-50]) {
            rotate([0,3.6,0]) {
                cube([1200,150,50]);
            }
        }
        //opaska przy wejsciu
        translate([-100+5,45-5,-50]) {
            cube([45+108+180+108+25+60+100-5,100,5]);
        }
        //opaska przy fixie
        translate([-100+5,-1000+45+5,-50]) {
            cube([100,1000-10,5]);
        }
        //opaska przy hs
        translate([-100+5,-1000-50,-50]) {
            cube([1241+100-5+100-5,100,5]);
        }
        //opaska pod toaleta
        translate([1241-5,-1000+50,-50]) {
            cube([100,522,5]);
        }
        //opaska pod toaleta i garazem
        translate([1241-5+100,-478-50,-50]) {
            cube([259+100,100,5]);
        }
        /*//parking od toalety
        translate([1241+100-5,-1000-50,-100]) {
            rotate([0,0,-26.4]) {
                cube([400,800,55]);
            }
        }
        */
        /*//parking od rowu
        translate([1336,-1050,-100]) {
            rotate([0,0,-34]) {
                cube([560,1800,55]);
            }
        }*/
        // wjazd
        translate([0,0,-100]) {
            linear_extrude(55) {
                polygon([
                //rog pokoj
                [1241+100-5,-1000-100+45+5],
                // rog przy rabatkach
                [1241+559.26, -1000-363.15],
                //gorny rog przy rabatkach
                [1500+1429, 310],
                //rog przy plocie
                [3045, 310],
                // rog przy smietniku
                [3109, 405],
                // wejcie do smietnika
                [3020, 405],
                [3020, 410],
                [2920, 410],
                [2920, 405],
                //rog smietnika
                [2900, 405],
                [2900, 605], [2620, 605], [2620, 610], [2320, 610], [2320, 605], [2300, 605],[2300, 610], [2200, 610], [2200, 605], [2020, 405], [1500, 190], [1500+100, -478+45-100+5]]);
            }
        }
        
        //wjazd do garazu
        translate([1500-5,-478+45,-50]) {
            rotate([0,5,0]) {
                cube([500,478,50]);
            }
        }
    }
}

module taras1(x,y, xl, xr) {
    translate([-100,-1000-y+45,-100]) {
        color("lightgray") {
            cube([x,y,100]);
            //schody od boku salon
            translate([x,y-100,50]) {
                cube([20,105,32]);
            }
            translate([x+20,y-100,50]) {
                cube([20,105,16]);
            }
            //schody od boku fix
            translate([0,y,50]) {
                cube([105,20,32]);
            }
            translate([0,y+20,50]) {
                cube([105,20,16]);
            }
            sz = x-xl-xr;
            //schody od ogrodu
            translate([xl,-20,0]) {
                cube([sz,20,80]);
            }
            translate([xl,-40,0]) {
                cube([sz,20,64]);
            }
            translate([xl,-60,0]) {
                cube([sz,20,48]);
            }
            translate([xl,-80,0]) {
                cube([sz,20,32]);
            }
            translate([xl,-100,0]) {
                cube([sz,20,16]);
            }
        }
    }
    
}

module taras1a(x, y) {
    taras1(x,y,0,0);
    roslinki1a(x,y);
}

module taras1b(x, y) {
    taras1(x,y,100, 100);
    roslinki1b(x,y, 100, 100);
}

module taras1c(x, y) {
    taras1(x,y,280, 120);
    roslinki1b(x,y, 280, 120);
}

module roslinki1a(x, y) {
    translate([-100,-1000-y+45,-100]) {
        color("lightgray") {
            //roslinki od fixa
            translate([-60,0,0]) {
                cube([10,y,50]);
            }
            translate([-60,-10,0]) {
                cube([60,10,50]);
            }
            translate([-60,y,0]) {
                cube([60,10,50]);
            }
        }
        color("green") {
            translate([-50,0,50]) {
                cube([50,y,100]);
            }
        }
        color("lightgray") {
            //roslinki od salonu
            translate([x+50,0,0]) {
                cube([10,y-110,50]);
            }
            translate([x,-10,0]) {
                cube([60,10,50]);
            }
            translate([x,y-110,0]) {
                cube([60,10,50]);
            }
        }
        color("green") {
            translate([x,0,50]) {
                cube([50,y-110,100]);
            }
        }
    }
}

module roslinki1b(x, y, xl, xr) {
    translate([-100,-1000-y+45,-100]) {
        color("lightgray") {
            //roslinki od fixa
            translate([-60,-50,0]) {
                cube([10,y+50,50]);
            }
            translate([-60,y,0]) {
                cube([60,10,50]);
            }
            translate([-60,-60,0]) {
                cube([xl+60,10,50]);
            }
        }
        color("green") {
            translate([-50,0,50]) {
                cube([50,y,100]);
            }
            translate([-50,-50,50]) {
                cube([xl+50,50,100]);
            }
        }
        color("lightgray") {
            //roslinki od salonu
            translate([x+50,-50,0]) {
                cube([10,y-110+50,50]);
            }
            translate([x,y-110,0]) {
                cube([60,10,50]);
            }
            translate([x-xr,-60,0]) {
                cube([xr+60,10,50]);
            }
        }
        color("green") {
            translate([x,0,50]) {
                cube([50,y-110,100]);
            }
            translate([x-xr,-50,50]) {
                cube([xr+50,50,100]);
            }
        }
    }
}

module taras2(x,y) {
    translate([-100,-1000-y+45,-100]) {
        for(j=[y-50 : -150: 0]) {
            //slupy
            for(i=[50 : 100 : x]) {
                translate([i,j,0]) {
                    color("gray") {
                        cylinder(90, 20, 20);
                    }
                }
            }
            // belki
            color("BurlyWood") {
                translate([0,j,90]) {
                    cube([x,10,10]);
                }
            }
        }
        //deski - pokrycie
        color("BurlyWood") {
            for(i=[0 : 14.5 : x-14.5]) {
                translate([i,0,100]) {
                    cube([14,y,2]);
                }
            }
            size = x-floor(x/14.5)*14.5;
            translate([x-size,0,100]) {
                cube([size,y,2]);
            }
        }
        //deski - bok fix
        for(i=[0 : 14.5 : 100]) {
            translate([0,0,i]) {
                color("BurlyWood") {
                    cube([2,y,14]);
                }
            }
        }
        //deski - bok hs
        for(i=[0 : 14.5 : 100]) {
            translate([x,0,i]) {
                color("BurlyWood") {
                    cube([2,y,14]);
                }
            }
        }
        color("BurlyWood") {
            //schody od boku salon
            translate([x,y-100,50]) {
                cube([20,105,32]);
            }
            translate([x+20,y-100,50]) {
                cube([20,105,16]);
            }
            //schody od boku fix
            translate([0,y,50]) {
                cube([105,20,32]);
            }
            translate([0,y+20,50]) {
                cube([105,20,16]);
            }
            translate([0,y,100-14+2]) {
                color("BurlyWood") {
                    cube([100,2,14]);
                }
            }
            translate([0,y,100-14-14.5+2]) {
                color("BurlyWood") {
                    cube([100,2,14]);
                }
            }
            //schody od ogrodu
            translate([0,-20,0]) {
                cube([x,20,80]);
            }
            translate([0,-40,0]) {
                cube([x,20,64]);
            }
            translate([0,-60,0]) {
                cube([x,20,48]);
            }
            translate([0,-80,0]) {
                cube([x,20,32]);
            }
            translate([0,-100,0]) {
                cube([x,20,16]);
            }
            translate([0,0,100-14+2]) {
                color("BurlyWood") {
                    cube([x,2,14]);
                }
            }
            translate([0,0,100-14-14.5+2]) {
                color("BurlyWood") {
                    cube([x,2,14]);
                }
            }
        }
        //barierka fix
        barierkaTaras2(y);
        translate([x+6,0,0]) {
            barierkaTaras2(y-100);
        }
        
    }
}

module barierkaTaras2(y) {
    color("DimGray") {
        for(i = [0:100:y]) {
            translate([-4,i,80]) {
                cube([4,4,120]);
            }
        }
        for(i = [0:20:y]) {
            translate([-3,i,120]) {
                cube([2,2,80]);
            }
        }
        translate([-4,0,120]) {
            cube([4,y,4]);
        }
        translate([-4,0,200]) {
            cube([4,y+4,4]);
        }
    }
}

module mury() {
    color("white"){
        difference() {
            union() {
                parter();
                translate([0,-1000+45,275]) {
                    strop();
                }
                translate([0, 0, 275+39]) {
                    pietro();
                }
            }
            //okno schody
            translate([180+300+205, -1000+40, 145]) {
                cube([120,65,225]);
            }
        }
    }
    //fix
    translate([20,-420+45,0]) {
        okno(210,240,false);
    }
    //nad fixem lewe
    translate([20,-219,275+39+90]) {
        okno(150,150,true);
    }
    //nad fixem prawe
    translate([20,-219-150-82-12-78,275+39+90]) {
        okno(150,150,true);
    }
    //nad fixem prawe
    translate([108+45+180,25,90]) {
        rotate([0,0,-90]) {
            okno(180,150,true);
        }
    }
    //garaz prawe
    translate([108+45+180+108+25+100+113+30+215+120,25,160]) {
        rotate([0,0,-90]) {
            okno(120,80,false);
        }
    }
    //garaz lewe
    translate([108+45+180+108+25+100+113+30+215+120+233+120,25,160]) {
        rotate([0,0,-90]) {
            okno(120,80,false);
        }
    }
    //tarasik
    translate([1241-20,-219-180,275+39]) {
        rotate([0,0,180]) {
            okno(180,240,true);
        }
    }
    //obok tarasiku
    translate([1241-20,-219-180-142-150,275+39+90]) {
        rotate([0,0,180]) {
            okno(150,150,true);
        }
    }
    //lazienka tarasiku
    translate([1241-20,-478+45-16-50,90]) {
        rotate([0,0,180]) {
            okno(50,135,false);
        }
    }
    //hs
    translate([180,-1000+45+20,0]) {
        rotate([0,0,90]) {
            okno(300,240,true);
        }
    }
    //fix schody
    translate([180+300+205, -1000+45+20, 145]) {
        rotate([0,0,90]) {
            okno(120,225,false);
        }
    }
    //pokoj
    translate([180+300+205+120+134, -1000+45+20, 90]) {
        rotate([0,0,90]) {
            okno(180,150,true);
        }
    }
    translate([45+108+180+108+25+101,15,0]) {
        drzwi();
    }
    translate([1500-10-20,-44-300,0]) {
        bramaGarazowa();
    }
}

module okno(sz, wy, sr) {
    //10, slupek 15
    //dol
    color("Goldenrod") {
        translate([0,-sz+10,0]) {
            cube([5,sz-20,10]);
        }
    }
    color("white") {
        translate([5,-sz+10,0]) {
            cube([5,sz-20,10]);
        }
    }
    color("Goldenrod") {
        //lewa
        translate([0,-10,0]) {
            cube([5,10,wy]);
        }
    }
    color("white") {
        //lewa
        translate([5,-10,0]) {
            cube([5,10,wy]);
        }
    }
    color("Goldenrod") {
        //prawa
        translate([0,-sz,0]) {
            cube([5,10,wy]);
        }
    }
    color("white") {
        //prawa
        translate([5,-sz,0]) {
            cube([5,10,wy]);
        }
    }
    color("Goldenrod") {
        //gora
        translate([0,-sz+10,wy-10]) {
            cube([5,sz-20,10]);
        }
    }
    color("white") {
        //gora
        translate([5,-sz+10,wy-10]) {
            cube([5,sz-20,10]);
        }
    }
    if(sr) {
        color("Goldenrod") {
            translate([0,-sz/2-7.5,10]) {
                cube([5,15,wy-20]);
            }
        }
        color("white") {
            translate([5,-sz/2-7.5,10]) {
                cube([5,15,wy-20]);
            }
        }
        color("lightblue", 0.3) {
            translate([2,-sz+10,10]) {
                cube([1,(sz-20)/2,wy-20]);
            }
            translate([2,-sz/2+10,10]) {
                cube([1,(sz-20)/2,wy-20]);
            }
        }
    } else {
        color("lightblue", 0.3) {
            translate([2,-sz+10,10]) {
                cube([1,sz-20,wy-20]);
            }
        }
    }
}

module drzwi() {
    color("Goldenrod") {
        difference() {
            cube([103,10,220]);
            translate([60,-5,35]) {
                cube([15, 20, 150]);
            }
        }
        translate([103,0,0]) {
            translate([0,0,0]) {
                cube([5,5,220]);
            }
            translate([5,0,0]) {
                cube([37-10,5,5]);
            }
            translate([37-5,0,0]) {
                cube([5,5,220]);
            }
            translate([5,0,220-5]) {
                cube([37-10,5,5]);
            }
        }
    }
    color("lightblue", 0.3) {
        translate([103+5,2,5]) {
            cube([37-10,1,220-10]);
        }
        translate([60,2,35]) {
            cube([15, 1, 150]);
        }
    }
}

module bramaGarazowa() {
    color("Goldenrod") {
        cube([10,300,51]);
        translate([0,0,51]) {
            cube([5,300,1.5]);
        }
        translate([0,0,52.5]) {
            cube([10,300,51]);
        }
        translate([0,0,51+52.5]) {
            cube([5,300,1.5]);
        }
        translate([0,0,52.5*2]) {
            cube([10,300,51]);
        }
        translate([0,0,51+52.5*2]) {
            cube([5,300,1.5]);
        }
        translate([0,0,52.5*3]) {
            cube([10,300,52.5]);
        }
    }
}
    
module parter() {
    //front
    difference() {
        cube([1500, 45, 275]);
        //okno kuchnia
        translate([108+45,-10,90]) {
            cube([180,65, 150]);
        }
        //drzwi
        translate([101+25+108+180+108+45, -10, 0]) {
            cube([140,65,220]);
        }
        //okno garaz 1
        translate([101+25+108+180+108+45+140+215, -10, 160]) {
            cube([120,65,80]);
        }
        //okno garaz 2
        translate([101+25+108+180+108+45+140+215+120+233, -10, 160]) {
            cube([120,65,80]);
        }
    }
    //garaz
    translate([1500-45,-478+45,0]) {
        difference() {
            cube([45, 478, 275]);
            //brama garazowa
            translate([-10, 44+45, 0]) {
                cube([65,300,210]);
            }
        }
    }
    //bok garazu i korytarz
    translate([1500-680-25-45, -478+45+20, 0]) {
        cube([680+25+45, 25, 275]);
        translate([680+25+45-259, -20, 0]) {
            cube([259, 20, 275]);
        }
    }
    //sciana lazienka
    translate([1500-259-45, -478-522+45, 0]) {
        difference() {
            cube([45, 522+20, 275]);
            //okno lazienka
            translate([-10, 411+45, 90]) {
                cube([65,50,135]);
            }
        }
    }
    //sciana hs
    translate([0,-1000+45,0]) {
        difference() {
            cube([1241,45,275]);
            //hs
            translate([180, -10, 0]) {
                cube([300,65,240]);
            }
            //okno pokoj
            translate([180+300+205+120+134, -10, 90]) {
                cube([180,65,150]);
            }
        }
    }
    //sciana fix
    translate([0,-1000+45,0]) {
        difference() {
            cube([45, 1000, 275]);
            //fix
            translate([-10, 325+45, 0]) {
                cube([65,210,238]);
            }
        }
    }
}

module strop() {
    difference() {
        cube([1241,1000,39]);
        //schody
        translate([421+174+45, 45, -1]) {
            cube([210,291+25,45]);
        }
    }
    translate([1241,522,0]) {
        cube([259,478,20]);
    }
}

module pietro() {
    //front
    cube([1241, 45, 150]);
    //garaz
    translate([1241-45,-1000+45,0]) {
        difference() {
            union() {
                cube([45, 1000, 150]);
                translate([0,45,150]) {
                    murSkos();
                }
            }
            // u nas
            translate([-10,45+219+150+142,0]) {
                cube([65,180,240]);
            }
            // obok nas
            translate([-10,45+219,90]) {
                cube([65,150,150]);
            }
        }
    }
    //hs
    translate([0,-1000+45,0]) {
        cube([1241, 45, 150]);
    }
    //fix
    translate([0,-1000+45,0]) {
        difference() {
            union() {
                cube([45, 1000, 150]);
                translate([0,45,150]) {
                    murSkos();
                }
            }
            //front
            translate([-10,45+219+150+78+12+82,90]) {
                cube([65,150,150]);
            }
            //ogrod
            translate([-10,45+219,90]) {
                cube([65,150,150]);
            }
        }
    }   
}

module murSkos() {
    rotate([90,0, 90]) {
        linear_extrude(45) {
            polygon(points=[[0,0],[1000-90,0],[(1000-90)/2, 390]], paths=[[0,1,2]]);
        }
    }
    translate([0,0,0]) {
        difference() {
            rotate([40,0,0]) {
                cube([45,640,40]);
            }
            translate([-10,-100,-20]) {
                cube([100,100,100]);
            }
            translate([-10,455,370]) {
                cube([100,100,100]);
            }
        }
    }
    translate([0,972,0]) {
        difference() {
            rotate([140,0,0]) {
                cube([45,680,40]);
            }
            translate([-10,-62,-20]) {
                cube([100,100,100]);
            }
            translate([-10,-617,370]) {
                cube([100,100,100]);
            }
        }
    }
}



module dach() {
    color("Wheat"){
        konstrukcja();
    }
    pokrycieDachu();
}

module pokrycieDachu() {
    //front
    color("DimGray") {
        translate([-93+20+12.5,-465,432]) {
            rotate([-40,0,0]) {
                cube([1361,812,15]);
            }
        }
    }
    color("Goldenrod"){
        translate([-93+20+12.5 , 161, -112]) {
            cube([1361, 4, 30]);
        }
    }
    color("DimGray") {
        translate([-93+20+12.5,175,-90]) {
            rotate([0,90,0]) {
                difference() {
                    cylinder(h=1361, r=10, center=false);
                    translate([-22,-12,-10]){
                        cube([20,30,1400]);
                    }
                }
            }
        }
    }
    //tyl
    color("DimGray") {
        translate([-93+20+12.5,-455,443]) {
            rotate([220,0,0]) {
                cube([1361,812,15]);
            }
        }
    }
    color("Goldenrod") {
        translate([-93+20+12.5 , -1076, -112]) {
            cube([1361, 4, 30]);
        }
    }
    color("DimGray") {
        translate([-93+20+12.5,-1086,-90]) {
            rotate([0,90,0]) {
                difference() {
                    cylinder(h=1361, r=10, center=false);
                    translate([-22,-12,-10]){
                        cube([20,30,1400]);
                    }
                }
            }
        }
    }
    //bok przod
    color("Goldenrod") {
        translate([-93+20+12.5-1,0,0]){
            translate([0,-455,424]) {
                rotate([220,0,0]) {
                    cube([4, 812, 20]);
                }
            }
            translate([0,-467,408]) {
                rotate([-40,0,0]) {
                    cube([4, 812, 20]);
                }
            }
            translate([0,-2,-2]) {
                cube([4,25,22]);
            }
            translate([0,-207,163]) {
                cube([4,32,27]);
            }
            translate([0,-735,163]) {
                difference() {
                    cube([4,35,30]);
                    translate([-1,-6,-5]) {
                        rotate([40,0,0]) {
                            cube([100, 100, 100]);
                        }
                    }
                }
            }
            translate([0,-932,-2]) {
                cube([4,24,20]);
            }
        }
    }
    //bok tyl
    color("Goldenrod") {
        translate([-93+20+12.5+1361-3,0,0]) {
            translate([0,-455,424]) {
                rotate([220,0,0]) {
                    cube([4, 812, 20]);
                }
            }
            translate([0,-467,408]) {
                rotate([-40,0,0]) {
                    cube([4, 812, 20]);
                }
            }
            translate([0,-2,-2]) {
                cube([4,25,22]);
            }
            translate([0,-207,163]) {
                cube([4,32,27]);
            }
            translate([0,-735,163]) {
                difference() {
                    cube([4,35,30]);
                    translate([-1,-6,-5]) {
                        rotate([40,0,0]) {
                            cube([100, 100, 100]);
                        }
                    }
                }
            }
            translate([0,-932,-2]) {
                cube([4,24,20]);
            }
        }
    }
}

module konstrukcja() {
    translate([-93+12.5+20,0,0]) {
        murlata();
        translate([0,-1000+90-14,0]) {
            murlata();
        }
        translate([0,0,165]) {
            translate([0,-205,0]) {
                platew();
            }
            translate([0,-1000+90+205-11,0]) {
                platew();
            }
        }
    }
    odleglosci = [0, 52, 53, 80, 80, 80, 80, 88, 96, 80, 48, 55, 88, 80, 80, 80, 80, 47, 53, 52];
    current = -93+12.5+20;
    krokwie(odleglosci, current, 0);
}

module murlata() {
    cube([1361,14,14]);
}

module platew() {
    cube([1361,14,22]);
}

module krokwie(odleglosci, current, i) {
    if(i < len(odleglosci)) {
        translate([current + odleglosci[i],-467,410]) {
            krokiew();
        }
        krokwie(odleglosci,current + odleglosci[i], i+1); 
    }
}

module krokiew() {
    difference() {
        rotate([-40,0,0]){
            cube([8,815,18]);
        }
        translate([-1,-8,-15]) {
            cube([20,20,30]);
        }
        translate([-1,628,-525]) {
            cube([20,20,30]);
        }
        translate([-1,610,-539]) {
            cube([20,30,20]);
        }
    }
        
    difference() {
        translate([0,12,13]){
            rotate([220,0,0]){
                cube([8,815,18]);
            }
        }
        translate([-1,12,-15]) {
            cube([20,20,30]);
        }
        translate([-1,-625,-525]) {
            cube([20,20,30]);
        }
        translate([-1,-620,-539]) {
            cube([20,30,20]);
        }
    }
}

module podbitka1() {
    //przod
    translate([0,45,352]) {
        podbitka(117, 1241);
    }
    //przod trojkaty
    translate([0,45,352+120]) {
        difference() {
            rotate([0,90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,0]) {
                rotate([-40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    translate([1241,45,352]) {
        difference() {
            rotate([0,-90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,120]) {
                rotate([-40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    //tyl
    translate([0,-1072,352]) {
        podbitka(117, 1241);
    }
    //przod trojkaty
    translate([0,-1072,352+120]) {
        difference() {
            rotate([0,90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,-110]) {
                rotate([40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    translate([1241,-1072,352]) {
        difference() {
            rotate([0,-90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,10]) {
                rotate([40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
}


module podbitkaSzczyty() {
    translate([-93+20+12.5, 0,0]){
        podbitkaSzczyt();
    }
    translate([1238, 0,0]){
        podbitkaSzczyt();
    }
}

module podbitkaSzczyt() {
    szer = 93-20-12.5;
    translate([0,154.5,352]) {
        //lewa
        //poziom
        translate([0,6.5,0]) {
            rotate([0,0,-90]) {
                podbitka(szer, 6.5);
            }
        }
        //skos
        rotate([-40,0,0]) {
            rotate([0,0,-90]) {
                podbitka(szer, 175);
            }
        }
        //poziom
        translate([0,-132.85,111.5]) {
            rotate([0,0,-90]) {
                podbitka(szer, 22);
            }
        }
        //pion
        translate([0,-155,111.5]) {
            rotate([-90,0,0]) {
                rotate([0,0,-90]) {
                    podbitka(szer, 19);
                }
            }
        }
        //skos
        translate([0,-155,130]) {
            rotate([-40,0,0]) {
                rotate([0,0,-90]) {
                    podbitka(szer, 240);
                }
            }
        }
        //poziom
        translate([0,-329.5,276]) {
            rotate([0,0,-90]) {
                podbitka(szer, 30.5);
            }
        }
        //pion
        translate([0,-360,276]) {
            rotate([-90,0,0]) {
                rotate([0,0,-90]) {
                    podbitka(szer, 27);
                }
            }
        }
        //skos
        translate([0,-360,302]) {
            rotate([-40,0,0]) {
                rotate([0,0,-90]) {
                    podbitka(szer, 326);
                }
            }
        }
        //prawa
        translate([szer,0,0]) {
            //poziom
            translate([0,-1226.5,0]) {
                rotate([0,0,90]) {
                    podbitka(szer, 9);
                }
            }
            //skos
            translate([0,-1217.5,0]) {
                rotate([40,0,0]) {
                    rotate([0,0,90]) {
                        podbitka(szer, 175);
                    }
                }
            }
            //poziom
            translate([0,-1086,111.5]) {
                rotate([0,0,90]) {
                    podbitka(szer, 22);
                }
            }
            //pion
            translate([0,-1064,111.5]) {
                rotate([90,0,0]) {
                    rotate([0,0,90]) {
                        podbitka(szer, 19);
                    }
                }
            }
            //skos
            translate([0,-1064,129.5]) {
                rotate([40,0,0]) {
                    rotate([0,0,90]) {
                        podbitka(szer, 230);
                    }
                }
            }
            //poziom
            translate([0,-889.5,276.5]) {
                rotate([0,0,90]) {
                    podbitka(szer, 33.5);
                }
            }
            translate([0,-856,276.5]) {
                rotate([90,0,0]) {
                    rotate([0,0,90]) {
                        podbitka(szer, 29);
                    }
                }
            }
            //skos
            translate([0,-856,304]) {
                rotate([40,0,0]) {
                    rotate([0,0,90]) {
                        podbitka(szer, 325);
                    }
                }
            }
        }
    }
}

module podbitka2() {
    //przod
    translate([0,154.5,352]) {
        podbitka(6.5, 1241);
    }
    translate([0,154.5,352]) {
        rotate([140,0,0]) {
            podbitka(31, 1241);
        }
    }
    translate([0,45,372]) {
        podbitka(86, 1241);
    }
    //przod trojkaty
    translate([0,45,372+120]) {
        difference() {
            rotate([0,90,0]) {
                podbitka(117, 120);
            }
            translate([-2,-10,-10]) {
                rotate([-40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    translate([1241,45,372]) {
        difference() {
            rotate([0,-90,0]) {
                podbitka(117, 120);
            }
            translate([-2,-10,110]) {
                rotate([-40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    //tyl
    translate([0,-1072,352]) {
        podbitka(9, 1241);
    }
    translate([0,-1063,352]) {
        rotate([40,0,0]) {
            podbitka(31, 1241);
        }
    }
    translate([0,-1040,372]) {
        podbitka(85, 1241);
    }
    //przod trojkaty
    translate([0,-1072,372+120]) {
        difference() {
            rotate([0,90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,-110]) {
                rotate([40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    translate([1241,-1072,372]) {
        difference() {
            rotate([0,-90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,10]) {
                rotate([40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
}

module podbitka3() {
    //przod
    translate([0,154.5,352]) {
        podbitka(6.5, 1241);
    }
    translate([0,154.5,352]) {
        rotate([140,0,0]) {
            podbitka(140, 1241);
        }
    }
    //tyl
    translate([0,-1072,352]) {
        podbitka(9, 1241);
    }
    translate([0,-1063,352]) {
        rotate([40,0,0]) {
            podbitka(140, 1241);
        }
    }
}

module podbitka4() {
    //przod
    translate([0,45,352]) {
        podbitka(117, 1241);
    }
    //przod trojkaty
    translate([0,45,352+120]) {
        difference() {
            rotate([0,90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,0]) {
                rotate([-40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    translate([1241,45,352]) {
        difference() {
            rotate([0,-90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,120]) {
                rotate([-40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    //tyl
    translate([0,-1072,352]) {
        podbitka(117, 685);
    }
    translate([685+120,-1072,352]) {
        podbitka(117, 436);
    }
    translate([685,-1072,352+120]) {
        difference() {
            rotate([0,90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,-110]) {
                rotate([40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    translate([685+120,-1072,352]) {
        difference() {
            rotate([0,-90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,10]) {
                rotate([40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    translate([685,-1072,372]) {
        podbitka(117, 120);
    }
    translate([685,-1072,352]) {
            podbitka(9, 120);
    }
    translate([685,-1063,352]) {
        rotate([40,0,0]) {
            podbitka(31, 120);
        }
    }
    //przod trojkaty
    translate([0,-1072,352+120]) {
        difference() {
            rotate([0,90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,-110]) {
                rotate([40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    translate([1241,-1072,352]) {
        difference() {
            rotate([0,-90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,10]) {
                rotate([40,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
}

module podbitka5() {
    //przod
    translate([0,45,372]) {
        rotate([-10,0,0]) {
            podbitka(117, 1241);
        }
    }
    //przod trojkaty
    translate([0,45,352+120]) {
        difference() {
            rotate([0,90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,0]) {
                rotate([-40,0,0]) {
                    cube([10,200,100]);
                }
            }
            translate([-2,-20,-198]) {
                rotate([-10,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    translate([1241,45,352]) {
        difference() {
            rotate([0,-90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,120]) {
                rotate([-40,0,0]) {
                    cube([10,200,100]);
                }
            }
            translate([-2,-20,-78]) {
                rotate([-10,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    //tyl
    translate([0,-1072,352]) {
        rotate([10,0,0]) {
            podbitka(117, 1241);
        }
    }
    //przod trojkaty
    translate([0,-1072,352+120]) {
        difference() {
            rotate([0,90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,-110]) {
                rotate([40,0,0]) {
                    cube([10,200,100]);
                }
            }
            translate([-2,0,-221.5]) {
                rotate([10,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
    translate([1241,-1072,352]) {
        difference() {
            rotate([0,-90,0]) {
                podbitka(117, 120);
            }
            translate([-2,0,10]) {
                rotate([40,0,0]) {
                    cube([10,200,100]);
                }
            }
            translate([-2,0,-101.5]) {
                rotate([10,0,0]) {
                    cube([10,200,100]);
                }
            }
        }
    }
}



module podbitka(gl, dl) {
    //front
    ilosc = floor(dl/10.5);
    for(i = [0 : 1 : ilosc]) {
        if(i== ilosc) {
            translate([10.5*i,0,0]) {
                cube([dl-10.5*i,gl,0.12]);
            }
        } else {
            translate([10.5*i,0,0]) {
                cube([10,gl,0.12]);
            }
        }
        if(i < ilosc) {
            translate([10.5*i+9.75,0,0.12]) {
                cube([1,gl,0.12]);
            } 
        }
    }
}

module drzewa() {
    translate([0,-1000+45,-100]) {
        translate([180+300,-1100,0]) {
            trunk(100, 4, $fn=16, 2);
        }
        translate([180+150,-1580,0]) {
            trunk(100, 4, $fn=16, 3);
        }
        translate([-500,-1280,0]) {
            trunk(150, 5, $fn=16, 4);
        }
    }
}

module tarasNadGarazem1() {
    okapNadGarazem();
    barierkaNadGarazem();
    translate([0,7,0]) {
        cube([259-7,478-14,20]);
    }
}

module tarasNadGarazem2() {
    okapNadGarazem();
    barierkaNadGarazem();
    translate([0,7,0]) {
        cube([259-7,478-14,19]);
    }
    color("Silver") {
        translate([0,0,19]) {
            cube([259,478,1]);
        }
    }
    color("white") {
        translate([0,0,0]) {
            cube([259-1,1,19]);
        }
        translate([259-1,0,0]) {
            cube([1,478,19]);
        }
        translate([0,478-1,0]) {
            cube([259-1,1,19]);
        }
    }
}

module tarasNadGarazem3() {
    okapNadGarazem();
    barierkaNadGarazem();
    translate([0,7,0]) {
        cube([259-7,478-14,19]);
    }
    color("Silver") {
        translate([0,4,19]) {
            cube([259-4,478-8,1]);
        }
    }
    color("DimGray") {
        blachaGaraz(259);
        translate([259,0,0]) {
            rotate([0,0,90]) {
                blachaGaraz(478);
            }
        }
        translate([259,478,0]) {
            rotate([0,0,180]) {
                blachaGaraz(478);
            }
        }
    }
}

module blachaGaraz(dl) {
    segment = 20;
    translate([0,3,0]) {
        cube([dl,1,20]);
    }
    translate([0,0,17]) {
        cube([dl,3,3]);
    }
    for(i=[0:segment:dl]) {
        translate([i,1,0]) {
            cube([1,2,19]);
        }
    }
}

module okapNadGarazem() {
    color("DimGray") {
        translate([0,478-6,1]) {
            okapnik(259+4);
        }
        translate([259-6,478+4,1]) {
            rotate([0,0,-90]) {
                okapnik(478+8);
            }
        }
        translate([259+4,6,1]) {
            rotate([0,0,180]) {
                okapnik(259+8);
            }
        }
    }
}

module okapnik(dl) {
    rotate([0,90,0]) {
        linear_extrude(dl){
            polygon([[0,0], [0,10], [3,10], [3,8], [2,8], [2,9], [1,9], [1,1], [1,0]]);
        }
    }
}

module barierkaNadGarazem() {
    color("DimGray") {
        odlb = 30;
        odlp = 60;
        translate([0,478,-10]) {
            translate([odlb,0,0]) {
                markaTarasu();
            }
            translate([259/2,0,0]) {
                markaTarasu();
            }
            translate([259-odlb,0,0]) {
                markaTarasu();
            }
        }
        
        translate([0,0,-10]) {
            translate([odlb,0,0]) {
                rotate([0,0,180]) {
                    markaTarasu();
                }
            }
            translate([259/2,0,0]) {
                rotate([0,0,180]) {
                    markaTarasu();
                }
            }
            translate([259-odlb,0,0]) {
                rotate([0,0,180]) {
                    markaTarasu();
                }
            }
        }
        
        translate([259,0,-10]) {
            translate([0,odlp,0]) {
                rotate([0,0,-90]) {
                    markaTarasu();
                }
            }
            translate([0,(478-2*odlp)/3+odlp,0]) {
                rotate([0,0,-90]) {
                    markaTarasu();
                }
            }
            translate([0,(478-2*odlp)/3*2+odlp,0]) {
                rotate([0,0,-90]) {
                    markaTarasu();
                }
            }
            translate([0,478-odlp,0]) {
                rotate([0,0,-90]) {
                    markaTarasu();
                }
            }
        }
        translate([259-5,0,30]) {
            barierkaGaraz(478,3,4);
        }
        translate([0,0,30]) {
            rotate([0,0,-90]) {
                barierkaGaraz(259-1,2,3);
            }
        }
        translate([0,478,30]) {
            rotate([0,0,-90]) {
                barierkaGaraz(259-1,2,3);
            }
        }
    }
}

module markaTarasu() {
    cube([3,15,5]);
    translate([0,10,5]) {
        cube([3, 5, 30]);
    }
    translate([0,-5,35]) {
        cube([3, 20, 5]);
    }
}

module barierkaGaraz(dl, pion, wew) {
    wys = 100;
    odl = (dl-4)/(pion+1);
    odlw = odl/(wew+1);
    for(i=[0: odl: dl-4]) {
        translate([0,i,4]) {
            cube([4,4,wys-8]);
        }
        if(i<dl-4) {
            for(s=[odlw:odlw:odl]) {
                translate([1,i+s,4]) {
                    cube([2,2,wys-8]);
                }
            }
        }
    }
    translate([0,0,0]) {
        cube([4,dl,4]);
    }
    translate([0,0,wys-4]) {
        cube([4,dl,4]);
    }
    
}