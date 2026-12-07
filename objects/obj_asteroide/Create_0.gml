/// obj_asteroide - Create
tam = 3;                       // 3 = grande, 2 = medio, 1 = pequeno
raio = tam * 14;

var ang = random(2*pi);
var sp  = random_range(0.5, 1.5);
vx = cos(ang) * sp;
vy = sin(ang) * sp;

// poligono-base de raio ~1 (sera escalado no Draw pela matriz S = raio * I)
n_pts = 10;
forma = [];
for (var i = 0; i < n_pts; i++) {
    var ai = i * 2*pi / n_pts;
    var ri = random_range(0.8, 1.2);
    forma[i] = [cos(ai)*ri, sin(ai)*ri];
}

// divide o asteroide em dois, rotacionando a velocidade em +30 e -30 graus
dividir = function() {
    if (tam > 1) {
        var v1 = rotacionar(vx, vy,  degtorad(30));
        var v2 = rotacionar(vx, vy, -degtorad(30));
        var novas = [v1, v2];
        for (var i = 0; i < 2; i++) {
            var f = instance_create_depth(x, y, 0, obj_asteroide);
            f.tam = tam - 1;
            f.raio = f.tam * 14;
            f.forma = forma;
            f.vx = novas[i].x * 1.4;   // escalar * vetor
            f.vy = novas[i].y * 1.4;
        }
    }
    instance_destroy();
};
