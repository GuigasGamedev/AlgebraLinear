/// obj_asteroide - Draw
// matriz de escala S = raio * I aplicada a cada vertice da forma-base
var esc = raio;
draw_set_color(c_white);
for (var i = 0; i < n_pts; i++) {
    var p1 = forma[i];
    var p2 = forma[(i + 1) mod n_pts];
    draw_line(x + p1[0]*esc, y + p1[1]*esc,
              x + p2[0]*esc, y + p2[1]*esc);
}

if (global.modo_math) {
    draw_set_color(c_gray);
    draw_circle(x, y, raio, true);
    draw_seta(x, y, vx, vy, 20, c_lime);
    draw_set_color(c_white);
}
