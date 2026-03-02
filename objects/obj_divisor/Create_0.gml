image_angle = 0;
image_alpha = 0;

lado_antigo = 2;
global.lado = 2;
x = 400;
y = 240;

ang = 0;
y_lerp = y;

pontos_quantidade = 60; 
onda_forca = 0;
onda_pos   = 0;


ripple_forca = 0;
ripple_pos   = 0;
ripple_vel   = 200;   
ripple_timer = 0;     


flash_timer = 0;
flash_max   = 12;

//sprey
#macro SPRAY_MAX 16
spray_x        = array_create(SPRAY_MAX, 0);
spray_y        = array_create(SPRAY_MAX, 0);
spray_vx       = array_create(SPRAY_MAX, 0);
spray_vy       = array_create(SPRAY_MAX, 0);
spray_life     = array_create(SPRAY_MAX, 0);
spray_max_life = array_create(SPRAY_MAX, 0);


chroma_offset = 0;
chroma_decay  = 0.82;


glitch_timer = 0;
glitch_forca = 0;

funcionar = true;
disparar_impacto = function(_pos) {
    onda_forca    = 30;
    onda_pos      = _pos;

    ripple_forca  = 20;
    ripple_pos    = _pos;
    ripple_timer  = 80;

    flash_timer   = flash_max;
    chroma_offset = 14;

    glitch_timer  = 8;
    glitch_forca  = 7;

    // Spray de fragmentos
    var _ax   = x + lengthdir_x(_pos, image_angle);
    var _ay   = y + lengthdir_y(_pos, image_angle);
    var _perp = image_angle + 90;

    for (var i = 0; i < SPRAY_MAX; i++) {
        var _a = _perp + random_range(-60, 60);
        var _s = random_range(50, 160);
        spray_x[i]        = _ax;
        spray_y[i]        = _ay;
        spray_vx[i]       = lengthdir_x(_s, _a);
        spray_vy[i]       = lengthdir_y(_s, _a);
        spray_max_life[i] = irandom_range(12, 22);
        spray_life[i]     = spray_max_life[i];
    }
    obj_player.hit_timer = 10;
    obj_camera.screen_shake(5,5);
}
