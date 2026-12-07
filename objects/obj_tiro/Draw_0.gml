/// obj_tiro - Draw
draw_set_color(c_white);
draw_circle(x, y, 2, false);

if (global.modo_math) {
    // reta parametrica P(t) = P0 + t * v
    draw_set_color(c_yellow);
    draw_line(x, y, x + vx*6, y + vy*6);
    draw_set_color(c_white);
}
