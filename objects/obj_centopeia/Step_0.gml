spd = 5;
dir -= 250 * dt; // velocidade de rotação, quanto maior mais fechado o circulo

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

x += lengthdir_x(spd, dir_base);
y += lengthdir_y(spd, dir_base);

if (x > room_width + 32) instance_destroy()
