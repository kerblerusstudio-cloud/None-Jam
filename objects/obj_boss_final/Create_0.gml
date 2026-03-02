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
sprite_index = spr_boss_final
surf_esq = surface_create(room_width,room_height)
surf_dir = surface_create(room_width,room_height)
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

investida1 = false;
investida2 = false;
investida3 = false;
investida4 = false;
ir_investida = false;
Bdir = 0 //dir do boss
Bspd = 20 //spd do boss
x_meio = 400;
y_meio = 240;
fase_vert    = false;
ultimo_beat  = 0;
x_lado       = 96; // lado escolhido (esquerda ou direita)
x_investida_esquerda = 170;
x_investida_direita = 650;
y_investida = choose(-90,540)

img_spd = 3
lazer_ativo = false;
lazer_ang = 270;
posicao_numb = 1;

aparecer = false;

ataque_bullet_hell = function() {
    var _b = obj_ritmo.beat_atual;
    dar_dano = true; 

    // --- Inicialização de Variáveis ---
    if (!variable_instance_exists(id, "bh_angle")) {
        bh_angle = 0;
        bh_dir = choose(1, -1);
        furo_gap = 0;
    }

    // Rotação visual constante
    image_angle += 150 * dt; 

    var _criar_tiro = function(_ang, _vel) {
        var _t = instance_create_layer(x, y, "Player", obj_shoot_enemie);
        _t.direction = _ang;
        _t.image_angle = _ang;
        _t.speed = _vel;
    };

    // ==========================================
    // FASE 1: ESPIRAL DUPLA (Beats 1 a 19)
    // ==========================================
    if (_b >= 1 && _b < 20) {
        if (beat_check("bh_f1", 1, 0)) {
            bh_angle += 12 * bh_dir;
            for (var i = 0; i < 360; i += 45) {
                _criar_tiro(i + bh_angle, 2);
                _criar_tiro(i - bh_angle, 2);
            }
            // Pulso rítmico padrão (Estica um pouco no Y)
            ss_punch(0.8, 1.3, 10);
        }
    }

    // ==========================================
    // FASE 2: ANÉIS DE PULSO (Beats 20 a 39)
    // ==========================================
    else if (_b >= 20 && _b < 40) {
        obj_cenario.desaparecer = true;
        if (beat_check("bh_f2", 2, 0)) {
            var _pdir = instance_exists(obj_player) ? point_direction(x, y, obj_player.x, obj_player.y) : 0;
            for (var i = 0; i < 360; i += 12) {
                if (abs(angle_difference(i, _pdir)) > 20) {
                    _criar_tiro(i, 3); 
                }
            }
            // Impacto maior: Achata no Y e expande no X
            ss_punch(1.5, 0.5, 15);
        }
    }

    // ==========================================
    // FASE 3: ONDAS SENOIDAIS (Beats 40 a 59)
    // ==========================================
    else if (_b >= 40 && _b < 60) {
        if (beat_check("bh_f3", 1, 0)) {
            var _osc = sin(current_time / 200) * 45;
            for (var i = 0; i < 360; i += 60) {
                _criar_tiro(i + _osc, 2.5);
                _criar_tiro(i + _osc + 180, 2.5);
            }
            // Pulso constante
            ss_punch(1.2, 1.2, 10);
        }
    }

    // ==========================================
    // FASE 4: VÓRTICE DE TRANSIÇÃO (Beats 60 a 74)
    // ==========================================
    else if (_b >= 60 && _b < 75) {
        if (beat_check("bh_f4", 1, 0)) {
            bh_angle += 25 * bh_dir;
            for (var i = 0; i < 360; i += 30) {
                _criar_tiro(i + bh_angle, 4); 
            }
            // Começa a ficar mais agressivo na escala
            ss_punch(1.3, 0.8, 8);
        }
    }

    // ==========================================
    // FASE 5: A GAIOLA FINAL (Beats 75 a 89)
    // ==========================================
    else if (_b >= 75 && _b < 90) {
        if (beat_check("bh_final", 0.5, 0)) {
            furo_gap += 10 * bh_dir;
            for (var i = 0; i < 360; i += 10) {
                var _safe = false;
                for (var j = 0; j < 360; j += 90) {
                    if (abs(angle_difference(i, furo_gap + j)) < 15) _safe = true;
                }
                if (!_safe) _criar_tiro(i, 4.5); 
            }
            if (instance_exists(obj_camera)) obj_camera.screen_shake(4, 10);
            
            // Pulso muito rápido (duração 5) para bater com o meio beat
            ss_punch(1.1, 1.1, 5);
        }
    }

    // ==========================================
    // SOBREAQUECIMENTO (Beats 80 a 95)
    // ==========================================
    if (_b >= 80 && _b < 96) {
        var _progresso = (_b - 80) / 16;
        var _shake_int = _progresso * 10;
        
        x = 400 + random_range(-_shake_int, _shake_int);
        y = 240 + random_range(-_shake_int, _shake_int);
        
        // Cor muda gradualmente para preto
        image_blend = merge_color(c_white, c_black, _progresso);
        if (beat_at("EXPLOSAOFNAL",85)) obj_camera.zoom_in(obj_boss_final,.8,120)
        if (beat_check("bh_fx", 1, 0)) {
            create_particle(x-50, x+50, y-50, y+50, ps_shape_ellipse, ps_distr_gaussian, ball, 20);
            // O boss "infla" a cada beat antes de explodir
            ss_punch(1.4, 1.4, 12);
        }
    }

    // ==========================================
    // EXPLOSÃO FINAL (Beat 96)
    // ==========================================
    if (_b >= 96) {
        if (beat_at("bh_morte", 96)) {
            obj_camera.zoom_reset(60)
            for (var i = 0; i < 360; i += 3) {
                var _t = instance_create_layer(x, y, "Player", obj_shoot_enemie);
                _t.direction = i;
                _t.speed = random_range(1, 10);
                _t.image_blend = c_white;
                _t.dar_dano = false;
            }

            if (instance_exists(obj_camera)) obj_camera.screen_shake(60, 150);
            create_particle(x-100, x+100, y-100, y+100, ps_shape_ellipse, ps_distr_invgaussian, ball, 800);
            
            // Punch final gigantesco antes de sumir
            ss_punch(3, 0.1, 20);
            visible = false;
            dar_dano = false;
        }
        
        if (_b > 102) 
        {
            if (!instance_exists(obj_branco)) instance_create_depth(0,0,50,obj_branco)
            instance_destroy()


        }
    }
}



comecar = false;