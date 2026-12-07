/// obj_nave - Create
theta = -pi/2;                 // angulo em radianos (aponta para cima)
vx = 0; vy = 0; modv = 0;      // vetor velocidade e seu modulo
dirx = 0; diry = -1;           // vetor direcao unitario
acel = 0.15;
vmax = 6;
vel_giro = degtorad(4);
raio = 12;
cooldown = 0;
invul = 120;                   // quadros de invulnerabilidade
base = [[20, 0], [-10, -10], [-10, 10]];   // vertices da nave na origem
