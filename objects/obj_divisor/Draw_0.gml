
var _dist_total = 1000;
var _seg        = (_dist_total * 2) / pontos_quantidade;
var _cor        = (global.lado == 1) ? c_red : c_blue;
var _t          = current_time * 0.001; // tempo em segundos (float)

var _flash_p    = flash_timer / flash_max;


var _get_offset = function(_d) {
    var _t          = current_time * 0.001; 
    // Onda principal 
    var _att1  = max(0, 1 - (abs(_d - onda_pos) / 380));
    var _wave1 = sin(_t * 14 + _d * 0.012) * onda_forca * _att1;

    // Segunda Onda
    var _wave2 = sin(_t * 28 + _d * 0.025) * onda_forca * 0.35 * _att1;

    // Ripple que se propaga
    var _att2   = max(0, 1 - (abs(_d - ripple_pos) / 120));
    var _ripple = sin(_t * 20 + _d * 0.03) * ripple_forca * _att2;

    return _wave1 + _wave2 + _ripple;
}


var _glitch_seed = irandom(1000);


//CAMADA 1
draw_set_alpha(0.10 + _flash_p * 0.3);
for (var i = 0; i < pontos_quantidade; i++) {
    var _d1 = -_dist_total + (i * _seg);
    var _d2 = -_dist_total + ((i + 1) * _seg);

    var _off1 = _get_offset(_d1);
    var _off2 = _get_offset(_d2);

    if (glitch_timer > 0 && irandom_range(0,6) == 0) {
        _off1 += random_range(-glitch_forca, glitch_forca);
        _off2 += random_range(-glitch_forca, glitch_forca);
    }

    var _x1 = x + lengthdir_x(_d1, image_angle) + lengthdir_x(_off1, image_angle + 90);
    var _y1 = y + lengthdir_y(_d1, image_angle) + lengthdir_y(_off1, image_angle + 90);
    var _x2 = x + lengthdir_x(_d2, image_angle) + lengthdir_x(_off2, image_angle + 90);
    var _y2 = y + lengthdir_y(_d2, image_angle) + lengthdir_y(_off2, image_angle + 90);

    draw_line_width_color(_x1, _y1, _x2, _y2, 14, _cor, _cor);
}
draw_set_alpha(1);

if (chroma_offset > 0.5) {
    var _shift_r = lengthdir_x(chroma_offset, image_angle + 90);
    var _shift_ry = lengthdir_y(chroma_offset, image_angle + 90);
    draw_set_alpha(0.45);
    for (var i = 0; i < pontos_quantidade; i++) {
        var _d1 = -_dist_total + (i * _seg);
        var _d2 = -_dist_total + ((i + 1) * _seg);
        var _off1 = _get_offset(_d1);
        var _off2 = _get_offset(_d2);

        var _x1 = x + lengthdir_x(_d1, image_angle) + lengthdir_x(_off1, image_angle + 90) + _shift_r;
        var _y1 = y + lengthdir_y(_d1, image_angle) + lengthdir_y(_off1, image_angle + 90) + _shift_ry;
        var _x2 = x + lengthdir_x(_d2, image_angle) + lengthdir_x(_off2, image_angle + 90) + _shift_r;
        var _y2 = y + lengthdir_y(_d2, image_angle) + lengthdir_y(_off2, image_angle + 90) + _shift_ry;

        draw_line_width_color(_x1, _y1, _x2, _y2, 3, c_red, c_red);
    }
    for (var i = 0; i < pontos_quantidade; i++) {
        var _d1 = -_dist_total + (i * _seg);
        var _d2 = -_dist_total + ((i + 1) * _seg);
        var _off1 = _get_offset(_d1);
        var _off2 = _get_offset(_d2);

        var _x1 = x + lengthdir_x(_d1, image_angle) + lengthdir_x(_off1, image_angle + 90) - _shift_r;
        var _y1 = y + lengthdir_y(_d1, image_angle) + lengthdir_y(_off1, image_angle + 90) - _shift_ry;
        var _x2 = x + lengthdir_x(_d2, image_angle) + lengthdir_x(_off2, image_angle + 90) - _shift_r;
        var _y2 = y + lengthdir_y(_d2, image_angle) + lengthdir_y(_off2, image_angle + 90) - _shift_ry;

        draw_line_width_color(_x1, _y1, _x2, _y2, 3, c_blue, c_blue);
    }
    draw_set_alpha(1);
}

for (var i = 0; i < pontos_quantidade; i++) {
    var _d1 = -_dist_total + (i * _seg);
    var _d2 = -_dist_total + ((i + 1) * _seg);

    var _off1 = _get_offset(_d1);
    var _off2 = _get_offset(_d2);

    if (glitch_timer > 0 && irandom_range(0, 8) == 0) {
        _off1 += random_range(-glitch_forca * 0.5, glitch_forca * 0.5);
    }

    var _x1 = x + lengthdir_x(_d1, image_angle) + lengthdir_x(_off1, image_angle + 90);
    var _y1 = y + lengthdir_y(_d1, image_angle) + lengthdir_y(_off1, image_angle + 90);
    var _x2 = x + lengthdir_x(_d2, image_angle) + lengthdir_x(_off2, image_angle + 90);
    var _y2 = y + lengthdir_y(_d2, image_angle) + lengthdir_y(_off2, image_angle + 90);

    var _white_alpha = 0.55 + _flash_p * 0.45;
    draw_set_alpha(_white_alpha);
    draw_line_width_color(_x1, _y1, _x2, _y2, 4 + onda_forca * 0.15, c_white, c_white);

    draw_set_alpha(1);
    draw_line_width_color(_x1, _y1, _x2, _y2, 2, _cor, _cor);
}

if (_flash_p > 0) {
    var _fx = x + lengthdir_x(onda_pos, image_angle);
    var _fy = y + lengthdir_y(onda_pos, image_angle);
    draw_set_alpha(_flash_p * 0.9);
    draw_circle_color(_fx, _fy, 18 + (1 - _flash_p) * 30, c_white, c_white, false);
    draw_set_alpha(_flash_p * 0.4);
    draw_circle_color(_fx, _fy, 40 + (1 - _flash_p) * 50, _cor, _cor, false);
    draw_set_alpha(1);
}


for (var i = 0; i < SPRAY_MAX; i++) {
    if (spray_life[i] > 0) {
        var _a = spray_life[i] / spray_max_life[i]; 
        var _len = 4 + _a * 10;                     
        var _dir_spray = point_direction(0, 0, spray_vx[i], spray_vy[i]);

        draw_set_alpha(_a);
        draw_line_width_color(
            spray_x[i],
            spray_y[i],
            spray_x[i] - lengthdir_x(_len, _dir_spray),
            spray_y[i] - lengthdir_y(_len, _dir_spray),
            2 + _a * 2,
            c_white, _cor
        );
    }
}
draw_set_alpha(1);


// RIPPLE VISUAL (círculo que se expande no ponto)
if (ripple_timer > 0 && ripple_forca > 0.5) {
    var _rx = x + lengthdir_x(ripple_pos, image_angle);
    var _ry = y + lengthdir_y(ripple_pos, image_angle);
    var _rp = 1 - (ripple_timer / 80);
    draw_set_alpha((1 - _rp) * 0.6);
    draw_circle_color(_rx, _ry, 5 + _rp * ripple_forca * 2, _cor, _cor, true);
    draw_set_alpha(1);
}

draw_self();
