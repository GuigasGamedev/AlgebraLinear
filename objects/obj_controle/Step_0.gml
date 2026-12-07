/// obj_controle - Step
if (keyboard_check_pressed(ord("M"))) global.modo_math = !global.modo_math;
if (keyboard_check_pressed(ord("R"))) room_restart();

// nova onda quando todos os asteroides forem destruidos
if (!game_over && instance_number(obj_asteroide) == 0) {
    onda++;
    criar_onda(4 + onda);
}
