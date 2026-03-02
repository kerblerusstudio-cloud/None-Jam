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
sprite_index = spr_boss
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
aleatorizar_meio = function ()
{
    y_meio = 225
    x_meio = choose(141,666)
    y = choose(100,335);
    x = x_meio
    image_angle = 0;
    dar_dano = false;
}

aleatorizar_meio_2 = function ()
{
    y_meio = choose(96,352)
    x_meio = choose(96,448,704)
    y = y_meio;
    x = x_meio
    image_angle = 0;
        dar_dano = false;
}
boss_atks = function()
{
    #region Investidas no rítmo
    
    #region da esquerda pra direita
    if (ataque == 1)
    {
    if (beat_at("Aviso1", 4))
    {
         aviso = instance_create_layer(0,125,"Inimigos", obj_aviso)
    }
    if (beat_at("Aviso2", 12))
    {
         aviso = instance_create_layer(0,365,"Inimigos", obj_aviso)
    }
        
    if (beat_at("Aviso3", 20))
    {
         aviso = instance_create_layer(0,125,"Inimigos", obj_aviso)
    }

    if (beat_at("Aviso4", 35))
    {
         aviso = instance_create_layer(0,125,"Inimigos", obj_aviso)
    }
        
    if (beat_at("Aviso5", 44))
    {
         aviso = instance_create_layer(0,365,"Inimigos", obj_aviso)
    }
        
    if (beat_at("Aviso6", 51))
    {
         aviso = instance_create_layer(0,365,"Inimigos", obj_aviso)
    }

        
        if (beat_at("Investida5", 47))
    {   
        x = choose(-69,887)
        y =  315
        ir_investida=  true;
        if (x == -69)       Bdir = 0
        if (x == 887)       Bdir = 180
        Bspd = 100;
        escx_base = 1.5;
        escy_base = 1.5;
        ss_punch(1.2,.5,1)
        instance_destroy(obj_aviso)
        aviso = noone;        
        obj_camera.screen_shake(20,30)
    }
        if (beat_at("Investida6", 54))
    {   
        x = choose(-69,887)
        y =  315
        ir_investida=  true;
        if (x == -69)       Bdir = 0
        if (x == 887)       Bdir = 180
        Bspd = 100;
        escx_base = 1.5;
        escy_base = 1.5;
        ss_punch(1.2,.5,1)
        instance_destroy(obj_aviso)
        aviso = noone;        
        obj_camera.screen_shake(20,30)
    }
        
        if (beat_at("Investida3", 23))
    {
        x = choose(-69,887)
        y =  92.5
        ir_investida=  true;
        if (x == -69)       Bdir = 0
        if (x == 887)       Bdir = 180
        Bspd = 100;
        escx_base = 1.5;
        escy_base = 1.5;
        ss_punch(1.2,.5,1)
        instance_destroy(obj_aviso)
        obj_camera.screen_shake(20,30)
    }
        if (beat_at("Investida4", 39))
    {
        x = choose(-69,887)
        y =  92.5
        ir_investida=  true;
        if (x == -69)       Bdir = 0
        if (x == 887)       Bdir = 180
        Bspd = 100;
        escx_base = 1.5;
        escy_base = 1.5;
        ss_punch(1.2,.5,1)
        instance_destroy(obj_aviso)
        obj_camera.screen_shake(20,30)
    }
          
        if (beat_at("Investida1", 7))
    {

        x = choose(-69,887)
        y =  92.5
        ir_investida=  true;
        if (x == -69)       Bdir = 0
        if (x == 887)       Bdir = 180
        Bspd = 100;
        escx_base = 1.5;
        escy_base = 1.5;
        ss_punch(1.2,.5,1)
        instance_destroy(obj_aviso)
        aviso = noone;
        obj_camera.screen_shake(20,30)
    }
            
        if (beat_at("Investida2", 15))
    {   
        x = choose(-69,887)
        y =  315
        ir_investida=  true;
        if (x == -69)       Bdir = 0
        if (x == 887)       Bdir = 180
        Bspd = 100;
        escx_base = 1.5;
        escy_base = 1.5;
        ss_punch(1.2,.5,1)
        instance_destroy(obj_aviso)
        aviso = noone;        
        obj_camera.screen_shake(20,30)
    }
      
    if (beat_at("VoltarInvestida1",8))
    {
        
        ir_investida = false;
        x = x_meio;
        y = y_meio;
        escx_base = 1;
        escy_base = 1 
        aleatorizar_meio();
    }    


    if (beat_at("VoltarInvestida2",16))
    {
        
        ir_investida = false;
        x = x_meio;
        y = y_meio;
        escx_base = 1;
        escy_base = 1 
        aleatorizar_meio();
    }           
     
    if (beat_at("VoltarInvestida3",24))
    {
        
        ir_investida = false;
        x = x_meio;
        y = y_meio;
        escx_base = 1;
        escy_base = 1 
        aleatorizar_meio();
    }   
                   
    if (beat_at("VoltarInvestida4",40))
    {
        
        ir_investida = false;
        x = x_meio;
        y = y_meio;
        escx_base = 1;
        escy_base = 1 
        aleatorizar_meio();
    }  
        
    if (beat_at("VoltarInvestida5",48))
    {
        
        ir_investida = false;
        x = x_meio;
        y = y_meio;
        escx_base = 1;
        escy_base = 1 
        aleatorizar_meio();
    }  
        
    if (beat_at("VoltarInvestida6",55))
    {
        
        ir_investida = false;
        x = x_meio;
        y = y_meio;
        escx_base = 1;
        escy_base = 1 
        aleatorizar_meio();

    } 
        

    }
   
    #endregion
    
    #region de cima pra baixo
    if (ataque == 2)
    {
    if (beat_at("GirarAviso",1)) {
        girar(90)
    }    
    if (beat_at("Aviso1", 4))
    {
         aviso = instance_create_layer(200,-350,"Inimigos", obj_aviso_1)
    }
    if (beat_at("Aviso2", 12))
    {
         aviso = instance_create_layer(600,-350,"Inimigos", obj_aviso_1)
    }
        
    if (beat_at("Aviso3", 20))
    {
         aviso = instance_create_layer(600,-350,"Inimigos", obj_aviso_1)
    }

    if (beat_at("Aviso4", 35))
    {
         aviso = instance_create_layer(200,-350,"Inimigos", obj_aviso_1)
    }
        
    if (beat_at("Aviso5", 44))
    {
         aviso = instance_create_layer(200,-350,"Inimigos", obj_aviso_1)
    }
        
    if (beat_at("Aviso6", 51))
    {
         aviso = instance_create_layer(600,-350,"Inimigos", obj_aviso_1)
            
    }
        
    if (beat_at("Investida1", 7))
    {

        x = x_investida_esquerda
        y =  choose(-90,540)
        ir_investida=  true;
        if (y == -90)       Bdir = 270;
        if (y == 540)       Bdir = 90;
        Bspd = 100;
        escx_base = 5;
        escy_base = 1.5;
        ss_punch(1.2,.5,1)
        instance_destroy(obj_aviso_1)
        aviso = noone;
        obj_camera.screen_shake(20,30)
    }
            
    if (beat_at("Investida2", 15))
    {   
        x = x_investida_direita
        y =  choose(-90,540)
        ir_investida=  true;
        if (y == -90)       Bdir = 270;
        if (y == 540)       Bdir = 90;
        Bspd = 100;
        escx_base = 5;
        escy_base = 1.5;
        ss_punch(1.2,.5,1)
        instance_destroy(obj_aviso_1)
        aviso = noone;        
        obj_camera.screen_shake(20,30)
    }        
        
    if (beat_at("Investida3", 23))  
    {
        x = x_investida_direita;
        y = choose(-90, 540);
        ir_investida = true;
        if (y == -90)   Bdir = 270;
        if (y == 540)   Bdir = 90;
        Bspd = 100;
        escx_base = 5;
        escy_base = 1.5;
        ss_punch(1.2, .5, 1);
        instance_destroy(obj_aviso_1);
        obj_camera.screen_shake(20, 30);
    }

    if (beat_at("Investida4", 39))  
    {
        x = x_investida_esquerda;
        y = choose(-90, 540);
        ir_investida = true;
        if (y == -90)   Bdir = 270;
        if (y == 540)   Bdir = 90;
        Bspd = 100;
        escx_base = 5;
        escy_base = 1.5;
        ss_punch(1.2, .5, 1);
        instance_destroy(obj_aviso_1);
        obj_camera.screen_shake(20, 30);
    }

    if (beat_at("Investida5", 47)) 
    {
        x = x_investida_esquerda;
        y = choose(-90, 540);
        ir_investida = true;
        if (y == -90)   Bdir = 270;
        if (y == 540)   Bdir = 90;
        Bspd = 100;
        escx_base = 5;
        escy_base = 1.5;
        ss_punch(1.2, .5, 1);
        instance_destroy(obj_aviso_1);
        aviso = noone;
        obj_camera.screen_shake(20, 30);
    }
    
    if (beat_at("Investida6", 54))  
    {
        x = x_investida_direita;
        y = choose(-90, 540);
        ir_investida = true;
        if (y == -90)   Bdir = 270;
        if (y == 540)   Bdir = 90;
        Bspd = 100;
        escx_base = 5;
        escy_base = 1.5;
        ss_punch(1.2, .5, 1);
        instance_destroy(obj_aviso_1);
        aviso = noone;
        obj_camera.screen_shake(20, 30);
    }
          

      
    if (beat_at("VoltarInvestida1",8))
    {
        
        ir_investida = false;

        escx_base = 1;
        escy_base = 1 
        aleatorizar_meio();
        x = x_meio;
        y = y_meio;
    }    


    if (beat_at("VoltarInvestida2",16))
    {
        
        ir_investida = false;
        x = x_meio;
        y = y_meio;
        escx_base = 1;
        escy_base = 1 
        aleatorizar_meio_2();
    }           
     
    if (beat_at("VoltarInvestida3",24))
    {
        
        ir_investida = false;
        x = x_meio;
        y = y_meio;
        escx_base = 1;
        escy_base = 1 
        aleatorizar_meio_2();
    }   
                   
    if (beat_at("VoltarInvestida4",40))
    {
        
        ir_investida = false;
        x = x_meio;
        y = y_meio;
        escx_base = 1;
        escy_base = 1 
        aleatorizar_meio_2();
    }  
        
    if (beat_at("VoltarInvestida5",48))
    {
        
        ir_investida = false;
        x = x_meio;
        y = y_meio;
        escx_base = 1;
        escy_base = 1 
        aleatorizar_meio_2();
    }  
        
    if (beat_at("VoltarInvestida6",55))
    {
        
        ir_investida = false;
        x = x_meio;
        y = y_meio;
        escx_base = 1;
        escy_base = 1 
        aleatorizar_meio_2();
    } 
        
    } 
    #endregion
    
    #endregion
    
    
    
    #region Investidar andar
    if (ataque == 1)
    {
        if (ir_investida)
        {
            x += lengthdir_x(Bspd,Bdir)
            image_angle += 30;
            dar_dano = true;
        }
    }
    if (ataque == 2)
    {
        if (ir_investida)
        {
            y += lengthdir_y(Bspd,Bdir)
            image_angle += 30;
            dar_dano = true;
        }
    }    
    #endregion
if (ataque == 3)
{
    if (linha_movendo)
    {
        var _idx    = boss_sequencia[boss_seq_index];
        var _alvo_x = boss_posicoes[_idx].xx;
        var _alvo_y = boss_posicoes[_idx].yy;

        x = lerp(x, _alvo_x, 0.1);
        y = lerp(y, _alvo_y, 0.1);

        if (point_distance(x, y, _alvo_x, _alvo_y) < 2)
        {
            x = _alvo_x;
            y = _alvo_y;
            linha_movendo = false;
        }
    }

    // Rajada pequena (com gap)
    var _dispara_rajada = function() {
        var _total   = atk_tiros_anel;
        var _passo   = 360 / _total;
        atk_angulo  += atk_gap_vel * 60;
        var _gap_ini = atk_angulo mod 360;
        var _gap_fim = (atk_angulo + atk_gap_ang) mod 360;
        var _wrap    = _gap_fim < _gap_ini;

        for (var i = 0; i < _total; i++) {
            var _ang    = i * _passo;
            var _no_gap = _wrap
                ? (_ang >= _gap_ini || _ang <= _gap_fim)
                : (_ang >= _gap_ini && _ang <= _gap_fim);

            if (!_no_gap) {
                var _t         = instance_create_layer(x, y, "Player", obj_shoot_enemie);
                _t.direction   = _ang;
                _t.speed       = atk_vel_tiro;
                _t.image_angle = _ang;
            }
        }
        ss_punch(1.1, .3, 30);
    };

    // Rajadona (sem gap, mais tiros e mais rápido)
    var _dispara_rajadona = function() {
        var _total = atk_tiros_anel * 2;
        var _passo = 360 / _total;
        for (var i = 0; i < _total; i++) {
            var _ang       = i * _passo;
            var _t         = instance_create_layer(x, y, "Player", obj_shoot_enemie);
            _t.direction   = _ang;
            _t.speed       = atk_vel_tiro * 1.4;
            _t.image_angle = _ang;
            
        }
        ss_punch(1.2, .5, 30);
        obj_camera.screen_shake(20, 30);
    };

    // Aviso → rajada pequena  (nomes prefixados com "A3_" pra não conflitar)
    if (beat_at("A3_Aviso1",  4))  _dispara_rajada();
    if (beat_at("A3_Aviso12", 5))  _dispara_rajada();
    if (beat_at("A3_Aviso13", 6))  _dispara_rajada();
    if (beat_at("A3_Aviso2", 12))  _dispara_rajada();
    if (beat_at("A3_Aviso21", 13))  _dispara_rajada();
    if (beat_at("A3_Aviso22", 14))  _dispara_rajada();
    if (beat_at("A3_Aviso3", 20))  _dispara_rajada();
    if (beat_at("A3_Aviso31", 21))  _dispara_rajada();
    if (beat_at("A3_Aviso32", 22))  _dispara_rajada();
    if (beat_at("A3_Aviso4", 35))  _dispara_rajada();
    if (beat_at("A3_Aviso41", 36))  _dispara_rajada();
    if (beat_at("A3_Aviso42", 37))  _dispara_rajada();
    if (beat_at("A3_Aviso5", 44))  _dispara_rajada();
    if (beat_at("A3_Aviso51", 45))  _dispara_rajada();
    if (beat_at("A3_Aviso52", 46))  _dispara_rajada();
    if (beat_at("A3_Aviso6", 51))  _dispara_rajada();
    if (beat_at("A3_Aviso61", 52))  _dispara_rajada();
    if (beat_at("A3_Aviso62", 53))  _dispara_rajada();

    // Investida → rajadona + move para próxima posição
    if (beat_at("A3_Investida1",  7))  { _dispara_rajadona(); boss_seq_index = (boss_seq_index + 1) mod array_length(boss_sequencia); linha_movendo = true; }
    if (beat_at("A3_Investida2", 15))  { _dispara_rajadona(); boss_seq_index = (boss_seq_index + 1) mod array_length(boss_sequencia); linha_movendo = true; }
    if (beat_at("A3_Investida3", 23))  { _dispara_rajadona(); boss_seq_index = (boss_seq_index + 1) mod array_length(boss_sequencia); linha_movendo = true; }
    if (beat_at("A3_Investida4", 39))  { _dispara_rajadona(); boss_seq_index = (boss_seq_index + 1) mod array_length(boss_sequencia); linha_movendo = true; }
    if (beat_at("A3_Investida5", 47))  { _dispara_rajadona(); boss_seq_index = (boss_seq_index + 1) mod array_length(boss_sequencia); linha_movendo = true; }
    if (beat_at("A3_Investida6", 54))  { _dispara_rajadona(); boss_seq_index = (boss_seq_index + 1) mod array_length(boss_sequencia); linha_movendo = true; }
}

    #endregion
    
    
    #endregion
} 

mover_timer = 0
margin = 180 ; // distancia minima das paredes
target_x = x;
target_y = y;
fuga_dist = 200; // distancia que ativa a fuga aleatoria

tags_aleatorias_rajada = [];
tags_aleatorias_rajadona = [];

for (var i = 0; i < 18; i++) {
    tags_aleatorias_rajada[i] = "A3_Aviso_" + string(irandom(999999));
}

for (var i = 0; i < 6; i++) {
    tags_aleatorias_rajadona[i] = "A3_Investida_" + string(irandom(999999));
}

boss_ataque1_3 = function()
{
    if (dar_dano) dar_dano = false; 
        

  
#region mover o boss
spd = 5;
dir += 35 * dt; // velocidade de rotação, quanto maior mais fechado o circulo

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

// Bate na parede, reflete a direção
if (x < margin || x > room_width - margin) {
    dir = 180 - dir;
    x = clamp(x, margin, room_width - margin);
}
if (y < margin || y > room_height - margin) {
    dir = -dir;
    y = clamp(y, margin, room_height - margin);
}
#endregion
    var _dispara_rajada = function ()
    {
        
        var _exp = instance_create_layer(obj_player.x,obj_player.y,"Inimigos",obj_explosao );
        
        var _exp2 = instance_create_layer(random_range(obj_player.x + 50,obj_player.x - 50), random_range(obj_player.y + 50, obj_player.y - 50), "Player",obj_explosao );
        
    }
    
    var _dispara_rajadona = function ()
    {
         
        girar(90);
        
    }
    
    
var _beats_rajada = [4, 5, 6, 12, 13, 14, 20, 21, 22, 35, 36, 37, 44, 45, 46, 51, 52, 53];
var _beats_rajadona = [7, 15, 23, 39, 47, 54];

for (var i = 0; i < array_length(_beats_rajada); i++) {
    if (beat_at(tags_aleatorias_rajada[i], _beats_rajada[i])) {
        _dispara_rajada();
    }
}

for (var i = 0; i < array_length(_beats_rajadona); i++) {
    if (beat_at(tags_aleatorias_rajadona[i], _beats_rajadona[i])) {
        _dispara_rajadona();
    }
}
}

    

ataque1_4_quadrados = ds_list_create(); 
ataque1_4_padroes = [
    "grade_completa",    
    "xadrez_1",           
    "xadrez_2",           
    "ondas_horizontais"   
];
boss_ataque1_4 = function ()
{
    if (!instance_exists(obj_dir_tiros)) {
        dir_tiros = instance_create_layer(x, y, "Player", obj_dir_tiros);
    }

    var _b = obj_ritmo.beat_atual;
    var _alvo_ang = dir_tiros.image_angle;

    // direcoes
    if (_b < 10)                  _alvo_ang = 0;   
    else if (_b >= 10 && _b < 18) _alvo_ang = 90;  
    else if (_b >= 18 && _b < 25) _alvo_ang = 270; 
    else if (_b >= 25 && _b < 30) _alvo_ang = 90;  
    else if (_b >= 30 && _b < 37) _alvo_ang = 180; 
    else if (_b >= 37 && _b < 45) _alvo_ang = 0;   
    else if (_b >= 45 && _b < 53) _alvo_ang = 180; 
    else if (_b >= 53)            _alvo_ang = 270; 

    var _diff = angle_difference(_alvo_ang, dir_tiros.image_angle);
    dir_tiros.image_angle += _diff * 0.15;
    
    dir_tiros.x = x + lengthdir_x(40, dir_tiros.image_angle);
    dir_tiros.y = y + lengthdir_y(40, dir_tiros.image_angle);

    //teleporte
    var _teleportar = function(_proxima_dir) {
        if (_proxima_dir == 0)   { x = 96;  y = choose(96, 352); } 
        if (_proxima_dir == 180) { x = 704; y = choose(96, 352); }
        if (_proxima_dir == 90)  { y = 352; x = choose(96, 448, 704); }
        if (_proxima_dir == 270) { y = 96;  x = choose(96, 448, 704); }
//chegada
        hit_timer = 20; 
        ss_punch(1.6, 0.3, 30);
        
        create_particle(x-10, x+10, y-10, y+10, ps_shape_ellipse, ps_distr_gaussian, ball, 50);
        obj_camera.screen_shake(5, 30);
    }

//atirar pique shotguna
    var _disparar_shotgun = function(_dir) {
        repeat(16) {
            var _ang = _dir + random_range(-25, 25);
            var _t = instance_create_layer(x, y, "Player", obj_shoot_enemie);
            _t.direction = _ang;
            _t.image_angle = _ang;
            _t.speed = random_range(10, 18); 
        }
    }

//sequencia tiro
    if (beat_at("p1_b3", 4)) _disparar_shotgun(0);
    if (beat_at("p1_b4", 5)) _disparar_shotgun(0);
    if (beat_at("p1_b5", 6)) { _disparar_shotgun(0); _teleportar(90); }

    // FIU 1 (Dir: 90) -> Próximo é FIU 2 (Baixo: 270)
    if (beat_at("f1_b12", 11)) _disparar_shotgun(90);
    if (beat_at("f1_b13", 13)) _disparar_shotgun(90);
    if (beat_at("f1_b14", 15)) { _disparar_shotgun(90); _teleportar(270); mudar_perso("Passaro")}

    // FIU 2 (Dir: 270) -> Próximo é FIU 3 (Cima: 90)
    if (beat_at("f2_b20", 19)) _disparar_shotgun(270);
    if (beat_at("f2_b21", 20)) _disparar_shotgun(270);
    if (beat_at("f2_b22", 21)) { _disparar_shotgun(270); _teleportar(90); }

    // FIU 3 (Dir: 90) -> Próximo é POW 2 (Esq: 180)
    if (beat_at("f3_b27", 27)) _disparar_shotgun(90);
    if (beat_at("f3_b28", 28)) _disparar_shotgun(90);
    if (beat_at("f3_b29", 29)) { _disparar_shotgun(90); _teleportar(180);  voltar_linha(90)}

    // POW 2 (Dir: 180) -> Próximo é POW 3 (Dir: 0)
    if (beat_at("p2_b31", 31)) _disparar_shotgun(180);
    if (beat_at("p2_b33", 33)) _disparar_shotgun(180);
    if (beat_at("p2_b35", 35)) { _disparar_shotgun(180); _teleportar(0); girar(90)}

    // POW 3 (Dir: 0) -> Próximo é POW 4 (Esq: 180)
    if (beat_at("p3_b39", 39)) _disparar_shotgun(0);
    if (beat_at("p3_b41", 41)) _disparar_shotgun(0);
    if (beat_at("p3_b43", 43)) { _disparar_shotgun(0); _teleportar(180); }

    // POW 4 (Dir: 180) -> Próximo é FIU 4 (Baixo: 270)
    if (beat_at("p4_b47", 47)) _disparar_shotgun(180);
    if (beat_at("p4_b49", 49)) _disparar_shotgun(180);
    if (beat_at("p4_b51", 51)) { _disparar_shotgun(180); _teleportar(270); mudar_perso("Gato")}

    // FIU 4 (Dir: 270) -> Fim da sequência
    if (beat_at("f4_b56", 56)) _disparar_shotgun(270);
    if (beat_at("f4_b58", 58)) _disparar_shotgun(270);
    if (beat_at("f4_b60", 60)) { _disparar_shotgun(270); _teleportar(0); }
}


life_fase1 = 600

boss_fases = function ()
{
    if (life<=0)
    {
        if (ataque == 1 or ataque == 2)
        {
            life = 100;
            global.momento = "Boss1.2"
            instance_destroy(obj_aviso)
            instance_destroy(obj_aviso_1)
            instance_destroy(obj_aviso_1)
            return;
        }
        
        if (ataque == 3)
        {
            image_angle = 0;
            image_xscale = 1;
            image_yscale = 1;
            life = 100;
            global.momento = "Boss1.3"
            obj_ritmo.loop_count = 0;
            instance_destroy(obj_shoot_enemie)
            return;

        }
        
        if (ataque == 4)
        {
            life = 100;
            global.momento = "Boss1.4"
            instance_destroy(obj_shoot_enemie)
            return;
        }
        
        if (global.momento == "Boss1.4")
        {


            audio_stop_all()
            instance_destroy(obj_shoot_enemie)
            instance_destroy(obj_dir_tiros)
            instance_destroy(obj_centopeia)
            mudar_perso("Gato")
            instance_destroy();
            audio_play_som(msc_separacao)
            global.momento =  "PreBoss2"
            return
        }
    }
}
img_spd = 3
aparecer = false;
riu = false;
comecar = false;
comecar_timer = 5;

if (global.momento != "PreBoss1")
{
 hit_timer = 20; 
ss_punch(1.6, 0.3, 30);

create_particle(x-10, x+10, y-10, y+10, ps_shape_ellipse, ps_distr_gaussian, ball, 50);
obj_camera.screen_shake(5, 30);   
    
}
