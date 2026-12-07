/// obj_controle - Draw GUI
var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text(10, 10, "M = modo matematica | A/D = girar | W = acelerar | espaco = atirar | R = reiniciar");

draw_set_halign(fa_right);
draw_text(_gw - 10, 10, "Pontos: " + string(pontos) + "   Vidas: " + string(vidas) + "   Onda: " + string(onda));
draw_set_halign(fa_left);

if (game_over) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text_transformed(_gw/2, _gh/2 - 20, "FIM DE JOGO", 3, 3, 0);
    draw_text(_gw/2, _gh/2 + 30, "Pontos: " + string(pontos) + "  -  aperte R para reiniciar");
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

if (!global.modo_math) exit;
var n = instance_find(obj_nave, 0);
if (n == noone) exit;

// ---------- vetores e matriz da nave ----------
var c = cos(n.theta), s = sin(n.theta);
var ponta = rotacionar(20, 0, n.theta);           // R(theta) * (20, 0)
var comp_vd = produto_escalar(n.vx, n.vy, c, s);  // componente de v na direcao d

var txt = "MODO MATEMATICA  (nave imortal)\n\n";
txt += "theta = " + fmt(radtodeg(n.theta)) + " graus  (Y para baixo: + = horario)\n\n";
txt += "Matriz de rotacao R(theta):\n";
txt += "  | " + fmt(c) + "   " + fmt(-s) + " |\n";
txt += "  | " + fmt(s) + "   " + fmt(c)  + " |\n\n";
txt += "Ponta da nave: R * (20, 0) = (" + fmt(ponta.x) + ", " + fmt(ponta.y) + ")\n";
txt += "Direcao d = R * (1, 0) = (" + fmt(c) + ", " + fmt(s) + ")   |d| = 1\n";
txt += "Velocidade v = (" + fmt(n.vx) + ", " + fmt(n.vy) + ")   |v| = " + fmt(n.modv) + "\n";
txt += "v . d = " + fmt(comp_vd) + "  (componente de v na direcao d)\n";

// ---------- produto escalar com o asteroide mais proximo ----------
var a = instance_nearest(n.x, n.y, obj_asteroide);
if (a != noone) {
    var ux = a.x - n.x, uy = a.y - n.y;
    var dist = modulo(ux, uy);
    if (dist > 0.001) {
        var hx = ux / dist, hy = uy / dist;              // u normalizado
        var cosang = clamp(produto_escalar(c, s, hx, hy), -1, 1);
        var det    = determinante(c, s, hx, hy);
        var ang    = radtodeg(arccos(cosang));

        txt += "\nAsteroide mais proximo (A) e nave (N):\n";
        txt += "u = A - N = (" + fmt(ux) + ", " + fmt(uy) + ")   |u| = " + fmt(dist) + "\n";
        txt += "u^ = u / |u| = (" + fmt(hx) + ", " + fmt(hy) + ")\n";
        txt += "d . u^ = cos(alfa) = " + fmt(cosang) + "   ->   alfa = " + fmt(ang) + " graus\n";
        txt += "det[d u^] = " + fmt(det) + "\n";

        var lado  = (det >= 0) ? "a direita" : "a esquerda";
        var frente = (cosang >= 0) ? "a frente" : "atras";
        txt += "=> asteroide esta " + frente + " e " + lado + "\n";
        if (cosang > cos(degtorad(5))) txt += ">>> NA MIRA! (alfa < 5 graus) <<<\n";
    }
}

// fundo semitransparente para facilitar a leitura
var _w = string_width(txt), _h = string_height(txt);
draw_set_alpha(0.6);
draw_set_color(c_black);
draw_rectangle(5, 35, 15 + _w, 45 + _h, false);
draw_set_alpha(1);
draw_set_color(c_white);
draw_text(10, 40, txt);
