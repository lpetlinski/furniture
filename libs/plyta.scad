module plyta(v, t) {
    grubosc = min(v);
    reszta = (grubosc == v[0]) ? [v[1],v[2]] : (grubosc == v[1]) ? [v[0],v[2]] : [v[0],v[1]];
    echo(max(reszta), min(reszta), grubosc);
    if(t != undef) {
        translate(t) {
            cube(v);
        }
    } else {
        cube(v);
    }
}