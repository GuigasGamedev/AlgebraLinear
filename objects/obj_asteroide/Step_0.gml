/// obj_asteroide - Step
raio = tam * 14;

x += vx;
y += vy;
x = ((x mod room_width)  + room_width)  mod room_width;
y = ((y mod room_height) + room_height) mod room_height;
