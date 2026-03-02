// Inherit the parent event

#region particulas

ball = part_type_create();
part_type_sprite(ball, s_spike, false, false, false);
part_type_speed(ball, 2, 7, -0.1, 0); 
part_type_size(ball, 1, 2, -0.05, 0); 
part_type_life(ball, 15, 25);
part_type_color1(ball, c_white);
part_type_direction(ball,0,359,1,2);

#endregion

event_inherited();

numeracao = 1;

ataque = 1;
dir_ataque = 0;
ataque_timer = 0;
life = 200;
lado = "";
estatico = true
atk_timer      = 0;
atk_angulo     = 0;
atk_gap_ang    = 60;
atk_gap_vel    = 0.6;
atk_tiros_anel = 8;
atk_intervalo  = 14;
atk_duracao    = 420;
atk_vel_tiro   = 2;
boss           = true;
dar_dano = false;
// Posições
// Posições — apenas os 4 cantos
boss_posicoes = [
    { xx: 67,  yy: 73  }, 
    { xx: 733, yy: 73  }, 
    { xx: 67,  yy: 385 }, 
    { xx: 733, yy: 385 }, 
];

boss_sequencia = [ 0, 2, 1, 3, 0, 3, 2, 1 ];

boss_seq_index  = 0;

// Timers com dt
linha_timer    = 0;
linha_duracao  = 3; // segundos
linha_movendo  = false;

img_spd = 3
ataque_dir = 1;
ataque_1 = function () 
{
    if (life <=0) return;
    var _b = obj_ritmo.beat_atual;
    
    var _vel_movimento = 6; 
    x += ataque_dir * _vel_movimento;

    if (x > 704) { x = 704; ataque_dir = -1; }
    if (x < 96)  { x = 96;  ataque_dir = 1; }


    var _disparar_shotgun = function(_direcao) {
        repeat(irandom_range(5,7)) {
            var _ang = _direcao + random_range(-20, 20);
            var _t = instance_create_layer(x, y, "Player", obj_shoot_enemie);
            _t.direction = _ang;
            _t.image_angle = _ang;
            _t.speed = random_range(3, 6);
            if (_direcao == 90)  _t.gravidade = true;
            if (_direcao == 270) _t.desce_dnv = true;
        }
        hit_timer = 10;
         ss_punch(1.3, 0.1, 15);
    }

    var _disparar_fatia_circulo = function(_fatia_index, _total_fatias) {
        var _tamanho_fatia = 300 / _total_fatias; 
        var _angulo_base = _fatia_index * _tamanho_fatia;
        
        repeat(10) {
            var _ang = _angulo_base + random_range(0, _tamanho_fatia);
            var _t = instance_create_layer(x, y, "Player", obj_shoot_enemie);
            _t.direction = _ang;
            _t.image_angle = _ang;
            _t.speed = 4; 
        }
        
        hit_timer = 15;
        if (instance_exists(obj_camera)) obj_camera.screen_shake(3, 10);
    }


    // Cima
    if (numeracao == 1) {
        var _azul_beats = [1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31];
        for (var i = 0; i < array_length(_azul_beats); i++) {
            if (beat_at("az" + string(_azul_beats[i]), _azul_beats[i])) {
                _disparar_shotgun(90);
            }
        }
    }
    //Baixo
    if (numeracao == 2) {
        var _vermelho_normal = [32,34,36,38,40,48,50,52,54,56,58];
        for (var i = 0; i < array_length(_vermelho_normal); i++) {
            if (beat_at("vm" + string(_vermelho_normal[i]), _vermelho_normal[i])) {
                _disparar_shotgun(270);
            }
        }
        
        
        
        
        
        
        
        //sequencia Especial 1 (42-46) 
        if (beat_at("circ1_42", 42)) _disparar_fatia_circulo(0, 5);
        if (beat_at("circ1_43", 43)) _disparar_fatia_circulo(1, 5);
        if (beat_at("circ1_44", 44)) _disparar_fatia_circulo(2, 5);
        if (beat_at("circ1_45", 45)) _disparar_fatia_circulo(3, 5);
        if (beat_at("circ1_46", 46)) _disparar_fatia_circulo(4, 5);
        //sequencia Especial 2 (60-63) 
        if (beat_at("circ2_60", 60)) _disparar_fatia_circulo(0, 4);
        if (beat_at("circ2_61", 61)) _disparar_fatia_circulo(1, 4);
        if (beat_at("circ2_62", 62)) _disparar_fatia_circulo(2, 4);
        if (beat_at("circ2_63", 63)) _disparar_fatia_circulo(3, 4);
    }
}

_dir_alvo = 270;
ataque_2 = function ()
{
    var _b = obj_ritmo.beat_atual;

     _dir_alvo = 270; 
    if (instance_exists(obj_player)) {
        _dir_alvo = point_direction(x, y, obj_player.x, obj_player.y);
    }
    // Tiro Normal 
    var _tiro_simples = function() {
        var _t = instance_create_layer(x, y, "Player", obj_shoot_enemie);
        _t.direction = _dir_alvo;
        _t.image_angle = _dir_alvo;
        _t.speed = 10;
        ss_punch(.5,1.5,10)
        hit_timer = 5;
    }

    // Rajada de tiros
    var _rajada = function() {
        var _qtd = 4;
        for (var i = 0; i < _qtd; i++) {
            var _t = instance_create_layer(x, y, "Player", obj_shoot_enemie);
            _t.direction = _dir_alvo + random_range(-5, 5);
            _t.image_angle = _dir_alvo;
            _t.speed = 6 + (i * 2.5); // Velocidades: 8, 10.5, 13, 15.5
            ss_punch(2.3,0.2    ,10)
        }
        hit_timer = 10;

        if (variable_instance_exists(id, "ss_punch")) ss_punch(1.2, 0.1, 10);
    }

    var _rajadassa = function() {
        var _qtd = 8;
        for (var i = 0; i < _qtd; i++) {
            var _t = instance_create_layer(x, y, "Player", obj_shoot_enemie);
            _t.direction = _dir_alvo + random_range(-10, 10); 
            _t.image_angle = _dir_alvo;
            _t.speed = 7 + (i * 1.5); 
        }
        hit_timer = 30;
        if (variable_instance_exists(id, "ss_punch")) ss_punch(1.5, 0.2, 20);
        if (instance_exists(obj_camera)) obj_camera.screen_shake(3, 15);
    }

    // Especial (Tiro de Espingarda)
    var _shotgun_especial = function() {
        repeat(7    ) {
            var _ang = _dir_alvo + random_range(-10, 10); // Cone largo
            var _t = instance_create_layer(x, y, "Player", obj_shoot_enemie);
            _t.direction = _ang;
            _t.image_angle = _ang;
            _t.speed = random_range(5, 7);
        }
        hit_timer = 30;
        if (instance_exists(obj_camera)) obj_camera.screen_shake(5, 20);
    }

    if (numeracao == 1) {
        var _az_n_pt1 = [1,2,3,4,5,6, 8,9,10,11,12,13,14, 16,17,18,19,20,21,22, 24,25,26,27,28,29,30];
        for (var i = 0; i < array_length(_az_n_pt1); i++) {
            if (beat_at("atq2_az_n_" + string(_az_n_pt1[i]), _az_n_pt1[i])) _tiro_simples();
        }

        //Rajadas e Rajadassa
        if (beat_at("atq2_raj_7", 7))   _rajada();
        if (beat_at("atq2_raj_15", 15)) _rajada();
        if (beat_at("atq2_raj_23", 23)) _rajada();
        if (beat_at("atq2_raja_28", 28)) _rajadassa();

        //Alternacao
        var _az_n_pt2 = [36,37,38, 44,45,46, 52,53,54, 60,61,62];
        for (var i = 0; i < array_length(_az_n_pt2); i++) {
            if (beat_at("atq2_az_n_" + string(_az_n_pt2[i]), _az_n_pt2[i])) _tiro_simples();
        }
        //espingarda
        if (beat_at("atq2_esp_28", 28)) _shotgun_especial();
        if (beat_at("atq2_esp_39", 39)) _shotgun_especial();
        if (beat_at("atq2_esp_47", 47)) _shotgun_especial();
        if (beat_at("atq2_esp_55", 55)) _shotgun_especial();
        if (beat_at("atq2_esp_63", 63)) _shotgun_especial();
    }

//vermelho
    if (numeracao == 2) {
        var _vm_n = [32,33,34, 40,41,42, 48,49,50, 56,57,58];
        for (var i = 0; i < array_length(_vm_n); i++) {
            if (beat_at("atq2_vm_n_" + string(_vm_n[i]), _vm_n[i])) _tiro_simples();
        }

        //Especial Vermelho (Espingarda)
        if (beat_at("atq2_esp_35", 35)) _shotgun_especial();
        if (beat_at("atq2_esp_43", 43)) _shotgun_especial();
        if (beat_at("atq2_esp_51", 51)) _shotgun_especial();
        if (beat_at("atq2_esp_59", 59)) _shotgun_especial();
    }
}

lazer_ativo = false;
lazer_ang = 0;       
lazer_target = 0;    
lazer_dir = 1;
lazer_timer = 0;
posicao_numb = 0;

ataque_3 = function ()
{
    dar_dano = true; 
    if (!instance_exists(obj_dir_tiros)) {
        dir_tiros = instance_create_layer(x, y, "Player", obj_dir_tiros);
    }

    var _b = obj_ritmo.beat_atual;

    // ==========================================
    // FASE 1: LAZERZERA (Beats 3 a 32)
    // ==========================================
    if (_b < 33) {
         dar_dano =true;
        // Lógica de Preparação
        if ((_b >= 3 && _b < 7) || (_b >= 19 && _b < 23)) {
            if (beat_at("a3_set_target1", 3) || beat_at("a3_set_target2", 19)) {
                lazer_target = random(360); 
                lazer_dir = choose(1, -1);
                ss_punch(0.7, 1.5, 15);
                hit_timer = 10;
                if (x !=400)
                {
                    hit_timer = 20;
                    ss_punch(1.6, 0.3, 30);
                    create_particle(x-10, x+10, y-10, y+10, ps_shape_ellipse, ps_distr_gaussian, ball, 50);
                    x = 400;
                    y = 225
                }
            }
            var _diff_prep = angle_difference(lazer_target, lazer_ang);
            lazer_ang += _diff_prep * 0.15;
        }

        // Gatilhos de Ativar/Desativar
        if (beat_at("a3_on_1", 8) || beat_at("a3_on_2", 24)) {
            lazer_ativo = true;
            lazer_timer = 0;
            lazer_ang = lazer_target; 
        }
        if (beat_at("a3_off_1", 16) || beat_at("a3_off_2", 32)) {
            lazer_ativo = false;
        }

        // Rotação do Lazer
        if (lazer_ativo) {
            lazer_ang += 2.5 * lazer_dir; 
            lazer_timer++;
            if (lazer_timer >= 2) {
                lazer_timer = 0;
                var _spawn_x = dir_tiros.x + lengthdir_x(20, dir_tiros.image_angle);
                var _spawn_y = dir_tiros.y + lengthdir_y(20, dir_tiros.image_angle);
                repeat(3) { // Simplificando o cone para performance
                    var _t = instance_create_layer(_spawn_x, _spawn_y, "Player", obj_shoot_enemie);
                    _t.direction = dir_tiros.image_angle + random_range(-7, 7);
                    _t.image_angle = _t.direction;
                    _t.speed = 18; 
                }
                if (instance_exists(obj_camera)) obj_camera.screen_shake(1, 2);
            }
        }
    } 

    //parte 2
    else {
        lazer_ativo = false; 

        // 1. MIRA SUAVE NO PLAYER
        if (instance_exists(obj_player)) {
            var _dir_player = point_direction(x, y, obj_player.x, obj_player.y);
            var _diff_p = angle_difference(_dir_player, lazer_ang);
            lazer_ang += _diff_p * 10 * dt; // O canhão "persegue" o player
        }

        // 2. FUNÇÕES DE COMBATE
        var _teleportar = function() {
            posicao_numb += 1;
            if (posicao_numb > 6) posicao_numb = 1;
            
            switch (posicao_numb) {
                case 1: x = 64;  y = 64;  break;
                case 2: x = 64;  y = 224; break;
                case 3: x = 64;  y = 384; break;
                case 4: x = 704; y = 64;  break;
                case 5: x = 704; y = 224; break;
                case 6: x = 704; y = 384; break;

            }
            
            hit_timer = 20;
            ss_punch(1.6, 0.3, 30);
            create_particle(x-10, x+10, y-10, y+10, ps_shape_ellipse, ps_distr_gaussian, ball, 50);
            obj_camera.screen_shake(5, 15);
        }

        var _rajada_player = function() {
            repeat(3) {
                var _t = instance_create_layer(x, y, "Player", obj_shoot_enemie);
                _t.direction = point_direction(x,y,obj_player.x,obj_player.y);
                _t.image_angle = _t.direction;
                _t.speed = random_range(4, 6);

            }
        }

        var _espiral_360 = function() {
            for (var i = 0; i < 8; i++) {
                var _ang = i * (360 / 8);
                var _t = instance_create_layer(x, y, "Player", obj_shoot_enemie);
                _t.direction = _ang;
                _t.image_angle = _ang;
                _t.speed = 2;
            }
                            dar_dano =false;
            if (instance_exists(obj_camera)) obj_camera.screen_shake(3, 15);
        }


        if (beat_check("Pos", 1, 0)) _teleportar(); //teleportar boss

        // Rajadas Normais (Beats que não são especiais)
        var _beats_tiro = [33, 34, 36, 37, 38, 40, 41, 42, 44, 45, 46,48,49,50,51,52,53,54,56,57,58,59,60,61,62];
        for (var i = 0; i < array_length(_beats_tiro); i++) {
            if (beat_at("atq3_r_" + string(_beats_tiro[i]), _beats_tiro[i])) _espiral_360();
        }

        // ESPECIAIS: TIRO 360 (Espirais)
        var _beats_especiais = [ 39, 47, 55, 63];
        for (var i = 0; i < array_length(_beats_especiais); i++) {
            if (beat_at("atq3_esp_" + string(_beats_especiais[i]), _beats_especiais[i])) _rajada_player();
        }

    }

    // --- MOVIMENTAÇÃO DO OBJ_DIR_TIROS (Comum a ambas as fases) ---
    var _raio_orbita = 45; 
    dir_tiros.x = x + lengthdir_x(_raio_orbita, lazer_ang);
    dir_tiros.y = y + lengthdir_y(_raio_orbita, lazer_ang);
    
    var _diff_sprite = angle_difference(lazer_ang, dir_tiros.image_angle);
    dir_tiros.image_angle += _diff_sprite * 0.3;
}

mudar_fase = function ()
{
    if (life<=0)
    {
        if (global.momento == "Boss2.2" && numeracao == 1)
        {
            instance_destroy();
            global.momento = "Boss2.3"
        }

    }
    
    if (life<=0)
    {
        if (global.momento == "Boss2.3")
        {
            instance_destroy();
            instance_destroy(obj_shoot_enemie)
            instance_destroy(obj_dir_tiros)
            mudar_perso("Gato")
            audio_stop_all();
            global.momento = "PreCristalNovo"
        }
    }
}
comecar = false; 
comecar_timer = 1;