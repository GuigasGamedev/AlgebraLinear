/// obj_nave - Draw
// pisca enquanto esta invulneravel
if (invul > 0 && (invul div 6) mod 2 == 0) exit;

// cada vertice: R(theta) * v  +  posicao (rotacao seguida de translacao)
var px = [], py = [];
for (var i = 0; i < 3; i++) {
    var r = rotacionar(base[i][0], base[i][1], theta);
    px[i] = x + r.x;
    py[i] = y + r.y;
}
draw_set_color(c_white);
draw_triangle(px[0], py[0], px[1], py[1], px[2], py[2], true);

if (global.modo_math) {
    draw_set_color(c_gray);
    draw_circle(x, y, raio, true);             // circulo de colisao

    // linha ate o asteroide mais proximo e vetor u normalizado (laranja)
    var a = instance_nearest(x, y, obj_asteroide);
    if (a != noone) {
        var ux = a.x - x, uy = a.y - y;
        var d  = modulo(ux, uy);
        draw_set_color(c_red);
        draw_line(x, y, a.x, a.y);
        if (d > 0.001) draw_seta(x, y, ux/d, uy/d, 40, c_orange);
    }

    draw_seta(x, y, dirx, diry, 40, c_aqua);   // direcao d (azul)
    draw_seta(x, y, vx, vy, 10, c_lime);       // velocidade v (verde)

    draw_set_color(c_aqua);   draw_text(x + dirx*48, y + diry*48, "d");
    draw_set_color(c_lime);   if (modv > 0.5) draw_text(x + vx*10 + 6, y + vy*10, "v");
    draw_set_color(c_white);
}
