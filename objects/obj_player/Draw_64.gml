draw_set_font(fnt_dialogo)
draw_set_halign(-1)
draw_set_valign(-1)
draw_text_transformed(0,0,global.momento,1,1,0)  
draw_text_transformed(0,50,obj_ritmo.beat_atual,1,1,0)  
if (!obj_camera.zoom_completo) exit;
if (instance_exists(obj_branco)) exit;
var _barra_w = 32;
var _barra_h = 4;
var _barra_x = x - _barra_w / 2;
var _barra_y = y - sprite_height * 1;
if (global.lado == 2)      _barra_y = y - sprite_height * .6;
if (global.lado == 1)      _barra_y = y - sprite_height * 1.2;

// fundo escuro
draw_set_color(c_dkgray);
draw_rectangle(_barra_x, _barra_y, _barra_x + _barra_w, _barra_y + _barra_h, false);

// vida atual
var _pct = life / life_max;
draw_set_color(c_white);
draw_set_alpha(.5)
draw_rectangle(_barra_x, _barra_y, _barra_x + (_barra_w * _pct), _barra_y + _barra_h, false);
draw_set_alpha(1)
draw_set_color(c_white);