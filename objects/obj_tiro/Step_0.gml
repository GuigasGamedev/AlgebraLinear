/// obj_tiro - Step
// reta parametrica: P(t+1) = P(t) + v
x += vx;
y += vy;
x = ((x mod room_width)  + room_width)  mod room_width;
y = ((y mod room_height) + room_height) mod room_height;

vida--;
if (vida <= 0) { instance_destroy(); exit; }

// acerto: o ponto esta dentro da circunferencia de algum asteroide?
var alvo = noone;
var _tx = x, _ty = y;
with (obj_asteroide) {
    if (point_distance(_tx, _ty, x, y) < raio) { alvo = id; break; }
}
if (alvo != noone) {
    var pts = [0, 100, 50, 20];   // pequeno, medio, grande
    with (obj_controle) pontos += pts[alvo.tam];
    with (alvo) dividir();
    instance_destroy();
}
