
if (hit_timer > 0) {
    hit_timer--;
}
white_factor = clamp(hit_timer / 20, 0, 1);


shader_set(shader_white);
shader_set_uniform_f(shader_get_uniform(shader_white, "white_factor"), white_factor);
draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle,c_white,image_alpha);
shader_reset();


if (hit_timer > 20) {
    var _shake = lerp(0, 3, (hit_timer - 20) / 10);
    x += random_range(-_shake, _shake);
    y += random_range(-_shake, _shake);
}

//
//draw_text(x,y,obj_ritmo.beat_atual)