/// Script: scr_math
/// Funcoes de algebra linear usadas no jogo.
/// Lembrete: no GameMaker o eixo Y cresce para BAIXO e cos()/sin() usam RADIANOS.

/// Matriz de rotacao 2x2 aplicada ao vetor (vx, vy):
///   | cos -sen | |vx|
///   | sen  cos | |vy|
function rotacionar(_vx, _vy, _theta) {
    var _c = cos(_theta), _s = sin(_theta);
    return { x: _c*_vx - _s*_vy, y: _s*_vx + _c*_vy };
}

/// Modulo (norma euclidiana) do vetor: |v| = sqrt(vx^2 + vy^2)
function modulo(_vx, _vy) {
    return sqrt(_vx*_vx + _vy*_vy);
}

/// Produto escalar a . b = ax*bx + ay*by
function produto_escalar(_ax, _ay, _bx, _by) {
    return _ax*_bx + _ay*_by;
}

/// Determinante da matriz [a b] (colunas a e b) = ax*by - ay*bx
/// Sinal indica de que lado b esta em relacao a a.
function determinante(_ax, _ay, _bx, _by) {
    return _ax*_by - _ay*_bx;
}

/// Formata numero com 2 casas decimais para o painel
function fmt(_v) {
    return string_format(_v, 1, 2);
}

/// Desenha uma seta de (px,py) ate (px + vx*k, py + vy*k)
function draw_seta(_px, _py, _vx, _vy, _k, _cor) {
    var _x2 = _px + _vx*_k, _y2 = _py + _vy*_k;
    draw_set_color(_cor);
    draw_line_width(_px, _py, _x2, _y2, 2);
    if (modulo(_vx, _vy) > 0.001) {
        var _ang = arctan2(_vy, _vx);
        var _p1 = rotacionar(-8, -4, _ang);
        var _p2 = rotacionar(-8,  4, _ang);
        draw_triangle(_x2, _y2, _x2 + _p1.x, _y2 + _p1.y, _x2 + _p2.x, _y2 + _p2.y, false);
    }
    draw_set_color(c_white);
}
