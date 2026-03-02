var _dt = delta_time / 1000000;

y = lerp(y,y_lerp,10 * dt)


if (!funcionar) exit;
    

if (instance_exists(obj_player)) {
var _ang = image_angle;
var _dx  =  dcos(_ang);
var _dy  = -dsin(_ang);
var _nx  =  _dy;
var _ny  = -_dx;

var _px  = obj_player.x - x;
var _py  = obj_player.y - y;

// escalar com a normal, igual ao shader
var _lado_mat = (_px * _nx) + (_py * _ny);
global.lado = (_lado_mat >= 0) ? 1 : 2;
    
    
    if (global.lado != lado_antigo) {
        if (global.lado ==1)
        {
            audio_play_som(snd_portal2,.7,1.2,1);
        }
        if (global.lado ==2)
        {
            audio_play_som(snd_portal1,.7,1.2,1);
        }
        var _dist_impacto = point_distance(x, y, obj_player.x, obj_player.y);
        var _dir_impacto  = point_direction(x, y, obj_player.x, obj_player.y);
        var _diff_impacto = angle_difference(_dir_impacto, image_angle);
        var _pos = (abs(_diff_impacto) < 90) ? _dist_impacto : -_dist_impacto;

        disparar_impacto(_pos);  
        lado_antigo = global.lado;
    }
}

//lado cristal
if (instance_exists(obj_cristal)) {
var _ang = image_angle;
var _dx  =  dcos(_ang);
var _dy  = -dsin(_ang);
var _nx  =  _dy;
var _ny  = -_dx;

var _px  = obj_cristal.x - x;
var _py  = obj_cristal.y - y;


var _lado_mat = (_px * _nx) + (_py * _ny);
obj_cristal.lado = (_lado_mat >= 0) ? "B" : "A";
    
    
}

if (instance_exists(obj_boss)) {
var _ang = image_angle;
var _dx  =  dcos(_ang);
var _dy  = -dsin(_ang);
var _nx  =  _dy;
var _ny  = -_dx;

var _px  = obj_boss.x - x;
var _py  = obj_boss.y - y;


var _lado_mat = (_px * _nx) + (_py * _ny);
obj_boss.lado = (_lado_mat >= 0) ? "B" : "A";
    
    
}

if (instance_exists(obj_boss_final)) {
var _ang = image_angle;
var _dx  =  dcos(_ang);
var _dy  = -dsin(_ang);
var _nx  =  _dy;
var _ny  = -_dx;

var _px  = obj_boss_final.x - x;
var _py  = obj_boss_final.y - y;


var _lado_mat = (_px * _nx) + (_py * _ny);
obj_boss_final.lado = (_lado_mat >= 0) ? "B" : "A";
    
    
}


onda_forca = lerp(onda_forca, 0, 6 * _dt);


if (ripple_timer > 0) {
    ripple_timer--;
    ripple_pos   += ripple_vel * _dt * (global.lado == 1 ? 1 : -1);
    ripple_forca  = lerp(ripple_forca, 0, 3 * _dt);
}

if (flash_timer > 0) flash_timer--;


chroma_offset *= chroma_decay;
if (chroma_offset < 0.3) chroma_offset = 0;

if (glitch_timer > 0) {
    glitch_timer--;
    glitch_forca = lerp(glitch_forca, 0, 10 * _dt);
}

for (var i = 0; i < SPRAY_MAX; i++) {
    if (spray_life[i] > 0) {
        spray_life[i]--;
        spray_x[i] += spray_vx[i] * _dt;
        spray_y[i] += spray_vy[i] * _dt;
        // Gravidade leve e drag
        spray_vy[i] += 120 * _dt;
        spray_vx[i] = lerp(spray_vx[i], 0, 4 * _dt);
        spray_vy[i] = lerp(spray_vy[i], 0, 2 * _dt);
    }
}

image_angle = lerp(image_angle, ang, 10 * _dt);
