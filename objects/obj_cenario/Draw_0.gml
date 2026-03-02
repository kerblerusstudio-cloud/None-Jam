var _cam = view_camera[0];
var _w =  camera_get_view_width(_cam);
var _h =  camera_get_view_height(_cam);
if (desaparecer) image_alpha -= .05 * dt
if (!instance_exists(obj_divisor))
{
    if (global.lado == 1)draw_sprite(spr_world_1,0,0,0)
    if (global.lado == 2)draw_sprite(spr_world,0,0,0)
    
    
    
    exit
}
// Criar surface
if (!surface_exists(surf_esq)) surf_esq = surface_create(_w, _h);
if (!surface_exists(surf_dir)) surf_dir = surface_create(_w, _h);

// Desenhar cenarios
surface_set_target(surf_esq);
    draw_clear_alpha(c_black, 0);
    draw_sprite_stretched_ext(spr_world, 0, 0, 0, _w, _h,c_white,image_alpha);
surface_reset_target();

surface_set_target(surf_dir);
    draw_clear_alpha(c_black, 0);
    draw_sprite_stretched_ext(spr_world_1, 0, 0, 0, _w, _h,c_white,image_alpha);
surface_reset_target();

// sheiider uniform
if (_u_pos == -1) {
    _u_pos    = shader_get_uniform(shd_split, "u_linha_pos");
    _u_normal = shader_get_uniform(shd_split, "u_normal");
}


var _cx  = camera_get_view_x(_cam);
var _cy  = camera_get_view_y(_cam);
var _cw  = camera_get_view_width(_cam);
var _ch  = camera_get_view_height(_cam);




var _ang = obj_divisor.image_angle;
var _dx  =  dcos(_ang);
var _dy  = -dsin(_ang);
var _nx  =  _dy;
var _ny  = -_dx;

var _lx = (obj_divisor.x - camera_get_view_x(_cam)) / camera_get_view_width(_cam);
var _ly = (obj_divisor.y - camera_get_view_y(_cam)) / camera_get_view_height(_cam);

//desenha esquerda
draw_surface(surf_esq, 0, 0);

//desenha direita com corte
shader_set(shd_split);
    shader_set_uniform_f(_u_pos,    _lx, _ly);
    shader_set_uniform_f(_u_normal, _nx, _ny);
    draw_surface(surf_dir, 0, 0);
shader_reset();

