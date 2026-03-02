hspd  = 0;
vspd  = 0;
dir   = 0;

left  = 0;
right = 0;
up    = 0;
down  = 0;

dir_anim = 0;
spd = 5;
estado = "Idle"
my_image_index = 0;
img_spd = 5;
ang = 0;

life = 5;



life_max = 5;
global.lado = 2

part_tiro();

    global.system = part_system_create();
    global.emitter = part_emitter_create(global.system);
part_system_layer(global.system,"Baixo")
#region particulas

spike = part_type_create();
part_type_sprite(spike, s_spike, false, false, false);
part_type_speed(spike, 1, 2, 0, 0);
part_type_size_x(spike, 1, 2, -0.03, 0);
part_type_size_y(spike, 1, 2, -0.03, 0);
part_type_direction(spike, 3, -30, 0, 0);
part_type_orientation(spike, 0, 0, 0, 0,true);
part_type_life(spike, 20, 30);
part_type_color1(spike,c_white)

#endregion

// squash & stretch
_scale_x_base = 1;
_scale_y_base = 1;
_scale_x      = 1;
_scale_y      = 1;
_flip         = 1; // 1 ou -1 (espelhamento)

movimentacao = function ()
{
    right = keyboard_check(ord("D"));
    left  = keyboard_check(ord("A"));
    down  = keyboard_check(ord("S"));
    up    = keyboard_check(ord("W"));

    var _xaxis = right - left;
    var _yaxis = down - up;
    
    if (_xaxis != 0 or _yaxis != 0) {
        var _dir = point_direction(0, 0, _xaxis, _yaxis);
        if (1 == 1) 
        {
            hspd = lengthdir_x(spd, _dir);
            vspd = lengthdir_y(spd, _dir); 
            if animation_hit_frame([0,.5,1,1.5,2,2.5,3]) create_particle(x,x-10,y-2,y+2,ps_shape_ellipse,0,spike,random_range(2,4))
        }
        ang = _wave(4,-4,.7); 
        if (global.lado == "2") sprite_index = spr_but_fly;
    } else {
        hspd = 0;
        vspd = 0;
        if (global.lado == "2") sprite_index = spr_but
    }
    
    dir_anim = point_direction(x, y, mouse_x, mouse_y);
}

dir_index = 0


animacao = function ()
{
    dir_index = round((dir_anim) / 45) mod 8;

    if (!atacando) estado = (hspd != 0 or vspd != 0) ? "Walk" : "Idle";

    var _sufixo_dir = "";

    switch (dir_index) {
        case 0: _sufixo_dir = "Right";     _flip =  1; break;
        case 1: _sufixo_dir = "Up_Right";  _flip =  1; break;
        case 2: _sufixo_dir = "Up";        _flip =  1; break;
        case 3: _sufixo_dir = "Up_Right";  _flip = -1; break;
        case 4: _sufixo_dir = "Right";     _flip = -1; break;
        case 5: _sufixo_dir = "Down_Right";_flip = -1; break;
        case 6: _sufixo_dir = "Down";      _flip =  1; break;
        case 7: _sufixo_dir = "Down_Right";_flip =  1; break;
    }

    var _nome_sprite = "spr_nix_" + estado + "_" + _sufixo_dir;
    var _sprite_asset = asset_get_index(_nome_sprite);
    if (_sprite_asset != -1) sprite_index = _sprite_asset;


}


atacando = false;
spd_extra = 0;
timer_ataque = 0;
duracao_ataque = 0.25; // segundos — ajusta conforme quiser

atacando = false;
spd_extra = 0;
timer_ataque = 0;
duracao_ataque = 0.25;
hit_disparado = false; // novo flag

ataques = function () {
    if (global.momento == "PreFINAL") return;
    if (global.momento == "PreBoss2") return;
    if (global.momento == "PreBoss1") return;
        if (instance_exists(obj_branco)) exit;
        if (instance_exists(obj_boss_final)) exit;
            
    attack_key = mouse_check_button(mb_left); // mantém hold pra consistência com beat_check

    if (timer_ataque > 0)
    {
        timer_ataque -= dt;
        if (timer_ataque <= duracao_ataque * 0.4 && !hit_disparado)
        {
            hit_disparado = true;
            spd_extra = 0;
            var _attack = instance_create_layer(x, y, "Player", obj_attack);
            
            if (beat_check("VelAtk",8,6))
            {
                _attack.image_blend = c_red
            }
            audio_play_som(choose(snd_slash1,snd_slash2),.7,1.2,.5)
            var _sufixo_slash = "";
            switch (dir_index) {
                case 0: _sufixo_slash = "Right";      _attack.image_xscale =  1; break;
                case 1: _sufixo_slash = "Up_Right";   _attack.image_xscale =  1; break;
                case 2: _sufixo_slash = "Up";         _attack.image_xscale =  1; break;
                case 3: _sufixo_slash = "Up_Right";   _attack.image_xscale = -1; break;
                case 4: _sufixo_slash = "Right";      _attack.image_xscale = -1; break;
                case 5: _sufixo_slash = "Down_Right"; _attack.image_xscale = -1; break;
                case 6: _sufixo_slash = "Down";       _attack.image_xscale =  1; break;
                case 7: _sufixo_slash = "Down_Right"; _attack.image_xscale =  1; break;
            }
            var _slash_sprite = asset_get_index("spr_slash_" + _sufixo_slash);
            if (_slash_sprite != -1) _attack.sprite_index = _slash_sprite;
            _scale_x = 1.4;
            _scale_y = 0.65;
        }
        if (timer_ataque <= 0)
        {
            timer_ataque    = 0;
            atacando        = false;
            estado          = "Idle";
            my_image_index  = 0;
            img_spd         = 5;
        }
    }

    if (spd_extra > 0.1)
    {
        spd_extra = lerp(spd_extra, 0, 5 * dt);
        x += lengthdir_x(spd_extra, dir_index * 45);
        y += lengthdir_y(spd_extra, dir_index * 45);
    }
    else if (spd_extra > 0)
    {
        spd_extra = 0;
        instance_destroy(obj_attack);
    }

    if (attack_key && !atacando && beat_check("ataque", 1, 0))
    {
        my_image_index  = 0;
        atacando        = true;
        hit_disparado   = false;
        estado          = "Attack";
        img_spd         = 10;
        timer_ataque    = duracao_ataque;
        _scale_x        = 0.7;
        _scale_y        = 1.3;
    }
}
atirar = function () 
{
    if (mouse_check_button(mb_left))
    {
        if (beat_check("tiro",1,0)) 
        {
            // RECOIL: squash no disparo
            _scale_x = 0.6;
            _scale_y = 1.4;
            

            var _shoot = instance_create_layer(x,y,"Player",obj_shoot)
            _shoot.direction   = point_direction(x,y,mouse_x,mouse_y);
            _shoot.speed       = 10;
            _shoot.image_angle = _shoot.direction;
            _shoot.image_blend = c_white;               

            if (beat_check("Vel",8,6))
            {
                _shoot.speed       = 30;
                _shoot.image_blend = c_red;
                _shoot.sprite_index = spr_shoot_2;
                _shoot.dano = 5
                _shoot.perfuracao = true;
                // STRETCH no tiro especial
                _scale_x = 2;
                _scale_y = 0.3;
            	   audio_play_som(snd_shoot_special,.7,1.2,.5)
            }else {

            	   audio_play_som(snd_shoot,.7,1.2,1)            }
        }
    }


var _ang = point_direction(x, y, mouse_x, mouse_y);

// Pega a diferença e normaliza entre -180 e 180
var _diff = angle_difference(image_angle, _ang);
image_angle = image_angle - lerp(0, _diff, 8 * dt);
    
}


spd_knock = 0;
dir_knock = 0;
diminuir_alpha = false;
imovel = false;

hit_timer = 0;
white_factor = 1;

dano_timer = 0;
dano_tempo = 2;
tomar_dano = function ()
{
   dano_timer = dano_tempo;
    life -= 1;
   obj_camera.screen_shake(8,30) 
   sleep(50); 
    audio_play_som(choose(snd_hit_player,snd_hit_player2,snd_hit_player3),.7,1.2);
}
diminuir_alpha2 = false;
dano_timer = 5;
morte = function ()
{
    if (instance_exists(obj_ritmo)) {
        audio_sound_gain(obj_ritmo.minha_musica, 0, 500);
    }
    
    global.morto = true;
    
    if (!instance_exists(obj_transicao_morte)) {
        instance_create_depth(0, 0, -9999, obj_transicao_morte);
    }
}