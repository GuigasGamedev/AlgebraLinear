/// obj_nave - Step
// girar (variar theta): A/D ou setas
if (keyboard_check(ord("A")) || keyboard_check(vk_left))  theta -= vel_giro;
if (keyboard_check(ord("D")) || keyboard_check(vk_right)) theta += vel_giro;

// vetor direcao unitario: d = R(theta) * (1, 0) = (cos, sen)
dirx = cos(theta);
diry = sin(theta);

// acelerar: soma de vetores v = v + a*d
if (keyboard_check(ord("W")) || keyboard_check(vk_up)) {
    vx += dirx * acel;
    vy += diry * acel;
}

// limitar velocidade: modulo e normalizacao
modv = modulo(vx, vy);
if (modv > vmax) {
    vx = vx / modv * vmax;
    vy = vy / modv * vmax;
    modv = vmax;
}

// mover e wrap-around (aritmetica modular)
x += vx;
y += vy;
x = ((x mod room_width)  + room_width)  mod room_width;
y = ((y mod room_height) + room_height) mod room_height;

// atirar
cooldown--;
if (keyboard_check(vk_space) && cooldown <= 0) {
    cooldown = 12;
    var t = instance_create_depth(x + dirx*20, y + diry*20, 0, obj_tiro);
    t.vx = dirx * 10 + vx;
    t.vy = diry * 10 + vy;
}

// colisao nave x asteroide: |N - A| < raio_nave + raio_asteroide
// no modo matematica a nave fica imortal (para explicar sem interrupcoes)
if (global.modo_math) {
    // nao testa colisao
} else if (invul > 0) {
    invul--;
} else {
    var bateu = false;
    var _nx = x, _ny = y, _r = raio;
    with (obj_asteroide) {
        if (point_distance(_nx, _ny, x, y) < _r + raio) { bateu = true; break; }
    }
    if (bateu) {
        with (obj_controle) perder_vida();
    }
}
