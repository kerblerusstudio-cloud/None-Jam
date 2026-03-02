
if (hit_timer > 0) {
    hit_timer--;
}
white_factor = clamp(hit_timer / 20, 0, 1);


// Guarda o sinal do espelhamento (-1 esquerda, 1 direita)
var _mirror = sign(image_xscale);
if (_mirror == 0) _mirror = 1; // segurança

image_xscale =  _mirror * ss_current_x;
image_yscale =  ss_current_y;

shader_set(shader_white);
shader_set_uniform_f(shader_get_uniform(shader_white, "white_factor"), white_factor);
draw_self();

shader_reset();

//draw_sprite_ext(spr_torso_boss, 0, _px, _py, 1, 1, image_angle, c_white, image_alpha);

if (hit_timer > 20 && !estatico) {
    var _shake = lerp(0, 3, (hit_timer - 20) / 10);
    x += random_range(-_shake, _shake);
    y += random_range(-_shake, _shake);
}

draw_text(x,y,obj_ritmo.loop_count)
//draw_text(x,y,ataque)q
