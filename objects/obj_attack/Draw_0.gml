// Guarda o sinal do espelhamento (-1 esquerda, 1 direita)
var _mirror = sign(image_xscale);
if (_mirror == 0) _mirror = 1; // segurança

image_xscale =  _mirror * ss_current_x;
image_yscale =  ss_current_y;

draw_self()
