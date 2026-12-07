/// obj_controle - Create
global.modo_math = false;      // comeca desligado; aperte M para ligar
randomize();

pontos = 0;
vidas  = 3;
onda   = 0;
game_over = false;

// cria 'qtd' asteroides longe da nave (distancia > 250 px)
criar_onda = function(_qtd) {
    var _n  = instance_find(obj_nave, 0);
    var _cx = (_n != noone) ? _n.x : room_width/2;
    var _cy = (_n != noone) ? _n.y : room_height/2;
    repeat (_qtd) {
        var _px, _py;
        do {
            _px = random(room_width);
            _py = random(room_height);
        } until (point_distance(_px, _py, _cx, _cy) > 250);
        instance_create_depth(_px, _py, 0, obj_asteroide);
    }
};

// chamado pela nave quando colide com um asteroide
perder_vida = function() {
    vidas--;
    if (vidas <= 0) {
        game_over = true;
        with (obj_nave) instance_destroy();
    } else {
        with (obj_nave) {
            x = room_width/2;  y = room_height/2;
            vx = 0; vy = 0; modv = 0;
            theta = -pi/2;
            invul = 120;           // 2 segundos invulneravel
        }
    }
};

instance_create_depth(room_width/2, room_height/2, 0, obj_nave);
