life = 2;
spd_extra = 0;
dir = 0;
lado = "B"
spd = 1.5   ;
dir_player = 0;
estatico = false;
fodao = false;

escx_base = 1;
escy_base = 1
novo = false;
global.system = part_system_create();
global.emitter = part_emitter_create(global.system);
boss = false;
hit_timer = 0;
white_factor = 1;
ang = 0;
sangue = true;
atireiro = false; 
nasceu_timer = 3;
distancia_knock = 2;
cristal = false;
ss_target_x = 1;   // escala alvo X
ss_target_y = 1;   // escala alvo Y
ss_current_x = 1;  // escala atual X
ss_current_y = 1;  // escala atual Y
ss_duration = 0;   // frames que o efeito dura
ss_timer = 0;      // contador interno
ss_return_speed = 0.18; // velocidade de retorno ao normal (0 = instantâneo, 1 = nunca)

ss_punch = function(_sx, _sy, _duration = 8) {
    ss_target_x = _sx;
    ss_target_y = _sy;
    ss_duration = _duration;
    ss_timer = _duration;
    // Aplica imediatamente
    ss_current_x = _sx;
    ss_current_y = _sy;
}
// =============================================

tomar_dano = function (_dano = 1,_spd,_dir = obj_player.dir_index * 45) {
    
    if (!estatico && !boss) spd_extra = _spd;
    hit_timer = 30;
    life -= _dano
    if (!estatico)dir = _dir;
    
    part_type_direction(spike, dir - 20, dir + 20, 0, 0);
    part_type_orientation(spike, 0, 0, 0, 0, true);
    if (sangue) cria_sangue(15);
    
    // Squash ao receber dano (achata horizontal, estica vertical)
    ss_punch(0.65, 1.45, 10);
    if (fodao)
    {
        tomou_dano = true;
    }
}
raio = 300;
ta_no_raio = false;
atirando = false;
atirar_timer = 0;

dar_dano = true;
inimigo_normal = function ()
{
    
if (instance_exists(obj_player)) {
        var _id = string(id); // id único de cada instância
    
    dir_player = point_direction(x, y, obj_player.x, obj_player.y);
    if (!atirando)
    {
        x += lengthdir_x(spd, dir_player);
        y += lengthdir_y(spd, dir_player);        
    }

    
   if (atireiro && nasceu_timer <= 0)
    {
         raio = 200;
         ta_no_raio = collision_circle(x,y,raio,obj_player,1,1);
        
        if (ta_no_raio)
        {
            if (beat_check("Atirar" + _id,2,0) && lado == "B")
            {
                var _shoot = instance_create_layer(x,y,layer,obj_shoot_enemie);
                _shoot.direction = dir_player; 
                _shoot.speed = 2;
                atirando = true
                atirar_timer = .9;
            }
            if (beat_check("Atirar" + _id,.5,0) && lado = "A")
            {
                var _shoot = instance_create_layer(x,y,layer,obj_shoot_enemie);
                _shoot.direction = dir_player;
                _shoot.speed = 5;
                atirando = true
                atirar_timer = .4;
            }

        }
if (atirar_timer >0) atirar_timer -= 1*dt
    if (atirar_timer <=0) atirando = false;
    }
    

    

    //if (lado == "A")
    //{
        //if (beat_check("AnguloInimigo_" + _id, 4, 0)) ang =  10;
        //if (beat_check("AnguloInimigo_" + _id, 8, 0)) ang = -10;
    //}
        //
    //if (lado == "B")
    //{
        //if (beat_check("AnguloInimigo_" + _id, 4, 0)) ang = -10;
        //if (beat_check("AnguloInimigo_" + _id, 8, 0)) ang =  10;
    //}
    ang = _wave(4,-4,.5)
}

    with (obj_enemie_pai) {
        if (id != other.id) { 
            var dist = point_distance(x, y, other.x, other.y);
            var raio_minimo = 24; 
            
            if (dist < raio_minimo) {
                if (dist == 0) {
                    other.x += choose(-1, 1);
                    other.y += choose(-1, 1);
                } else {
                    var dir_afastar = point_direction(x, y, other.x, other.y);
                    var forca_empurrao = 1; 
                    other.x += lengthdir_x(forca_empurrao, dir_afastar);
                    other.y += lengthdir_y(forca_empurrao, dir_afastar);
                }
            }
        }
    }
}


rolar_estado    = "andar";   // "andar" | "carregando" | "rolando" | "atordoado" | "cooldown"
rolar_impulso_x = 0;
rolar_impulso_y = 0;
rolar_timer     = 0;

// --- TUNÁVEIS ---
rolar_tempo_carga     = 1.0;  // segundos parado antes de se jogar
rolar_tempo_atordoado = .5;  // segundos parado após o impulso
rolar_tempo_cooldown  = 2.0;  // segundos até poder rolar de novo
rolar_velocidade      = 12;   // velocidade inicial do impulso
rolar_decay           = 4;    // quão rápido perde velocidade (lerp)
rolar_img_spd_carga   = 20;   // image_speed durante o carregamento

inimigo_rolador = function ()
{
    if (!instance_exists(obj_player)) exit;
    
    var _id = string(id);
    dir_player = point_direction(x, y, obj_player.x, obj_player.y);

    ang = _wave(3, -3, .5);

    switch (rolar_estado)
    {
        case "andar":
            sprite_index = spr_inimigo_A2;
            // Rotação suave normal
            var _diff = angle_difference(image_angle, dir_player);
            image_angle = image_angle - lerp(0, _diff, 8 * dt);

            x += lengthdir_x(spd, dir_player);
            y += lengthdir_y(spd, dir_player);

            var _no_raio = collision_circle(x, y, 150, obj_player, 1, 1);
            if (_no_raio && beat_check("RolarCarga_" + _id, .5, 0))
            {
                rolar_estado = "carregando";
                rolar_timer  = rolar_tempo_carga;
                // Congela a direção do impulso agora
                rolar_dir_impulso = dir_player;
                rolar_impulso_x   = lengthdir_x(rolar_velocidade, dir_player);
                rolar_impulso_y   = lengthdir_y(rolar_velocidade, dir_player);
            }
        break;

        case "carregando":
            sprite_index = spr_inimigo_A2_walk;
            // Gira rapidamente o image_angle (spin de preparação)
            image_angle += 720 * dt;
            rolar_timer -= dt;
            if (rolar_timer <= 0)
                rolar_estado = "rolando";
        break;

        case "rolando":
            sprite_index = spr_inimigo_A2_walk;
            x += rolar_impulso_x;
            y += rolar_impulso_y;
            rolar_impulso_x = lerp(rolar_impulso_x, 0, rolar_decay * dt);
            rolar_impulso_y = lerp(rolar_impulso_y, 0, rolar_decay * dt);

            var _spd_atual = point_distance(0, 0, rolar_impulso_x, rolar_impulso_y);
            
            // Ângulo vai suavemente voltando pra direção do impulso
            var _ang_impulso = rolar_dir_impulso;
            var _diff2 = angle_difference(image_angle, _ang_impulso);
            image_angle = image_angle - lerp(0, _diff2, 5 * dt);

            // Perto do fim do impulso volta pra anim base
            if (_spd_atual < rolar_velocidade * 0.25)
                sprite_index = spr_inimigo_A2;

            if (_spd_atual < 0.3)
            {
                rolar_impulso_x = 0;
                rolar_impulso_y = 0;
                rolar_estado    = "atordoado";
                rolar_timer     = rolar_tempo_atordoado;
            }
        break;

        case "atordoado":
            sprite_index = spr_inimigo_A2;
            // Rotação volta suavemente pro player
            var _diff3 = angle_difference(image_angle, dir_player);
            image_angle = image_angle - lerp(0, _diff3, 3 * dt);
            rolar_timer -= dt;
            if (rolar_timer <= 0)
            {
                rolar_estado = "cooldown";
                rolar_timer  = rolar_tempo_cooldown;
            }
        break;

        case "cooldown":
            sprite_index = spr_inimigo_A2;
            var _diff4 = angle_difference(image_angle, dir_player);
            image_angle = image_angle - lerp(0, _diff4, 8 * dt);
            x += lengthdir_x(spd, dir_player);
            y += lengthdir_y(spd, dir_player);
            rolar_timer -= dt;
            if (rolar_timer <= 0)
                rolar_estado = "andar";
        break;
    }

    with (obj_enemie_pai) {
        if (id != other.id) {
            var dist = point_distance(x, y, other.x, other.y);
            if (dist < 24) {
                if (dist == 0) {
                    other.x += choose(-1, 1);
                    other.y += choose(-1, 1);
                } else {
                    var dir_afastar = point_direction(x, y, other.x, other.y);
                    other.x += lengthdir_x(1, dir_afastar);
                    other.y += lengthdir_y(1, dir_afastar);
                }
            }
        }
    }
}

#region particulas

spike = part_type_create();
part_type_sprite(spike, s_spike, false, false, false);
part_type_speed(spike, 2, 7, -0.1, 0); 
part_type_size(spike, .8, 1.8, -0.05, 0); 
part_type_life(spike, 15, 25);
part_type_color1(spike, c_red);

#endregion

cria_sangue = function (_qnt) {
    repeat (_qnt) {
        var _ox = random_range(-8, 8); 
        var _oy = random_range(-12, 4); 
        part_particles_create(global.system, x + _ox, y + _oy, spike, 1);
    }
}
img_spd = 10;

