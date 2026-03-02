if (global.momento1 != "")
{
    global.momento = global.momento1
    global.momento1 = ""
}
if (global.momento_anterior != global.momento)
{
    global.momento_anterior = global.momento;
    if (instance_exists(obj_player))
    {
        with (obj_player)
        {
            life = life_max
        	
        }
    }    
}

if (global.momento == "Cristal1")
{
    if (!PreCristal1) 
    {
        audio_stop_all() 
        definir_musica(msc_metronomo)
        PreCristal1 = true;
        obj_camera.zoom_in(obj_player,.5,0)
    }
    
    var _dist = point_distance(obj_player.x,obj_player.y,400,250)
    if (_dist > 200) player_saiu_de_perto = true
    if (!cristal1 && player_saiu_de_perto)
    {

        cristal1 = true;
        var _cristal = instance_create_layer(400,238,"Inimigos",obj_cristal);
        _cristal.passaro = true;
        with (_cristal) {
        	 hit_timer = 20;

        ss_punch(1.6, 0.3, 30);

       repeat (5) {
          create_particle(
            x - 10, x + 10,
            y - 10, y + 10,
            ps_shape_ellipse, ps_distr_gaussian,
            ball, 50
            

        );       	
    }   
        obj_camera.screen_shake(10,60);
        }

    }
    
    if (cristal1 && instance_exists(obj_cristal))
    {
        if (obj_cristal.life <= 112 && !Musica1)
        {
            definir_musica(msc_Blue_Solo)
            Musica1 = true
        }
    }
}

if (global.momento == "CristalNovo1")
{
    if (!instance_exists(obj_divisor)) instance_create_depth(0,0,50,obj_divisor);
        
    if (!CristalNovo1)
    {
        instance_destroy(obj_enemie_pai)
        instance_destroy(obj_explosao)
        mudar_perso("Passaro")
        global.lado = 2;
        definir_musica(msc_Blue2)
        CristalNovo1 = true; 
        cristal = instance_create_layer(400,238,"Inimigos",obj_cristal);
        cristal.passaro = true
        cristal.sprite_index = spr_cristal_boss_vermelho2;
        cristal.lado = "A"
        cristal.posicao_numb = 0;
        cristal.life = 70;
        cristal.novo = true;
        CristalNovo2 = true;
    }
    


}

if (global.momento == "CristalNovo2")
{
    if (!instance_exists(obj_divisor))
    { instance_create_depth(0,0,50,obj_divisor);
            mudar_perso("Gato")    
    }
    

        if (!instance_exists(obj_cristal))
        {
    if (!CristalNovo2)
    {
        instance_destroy(obj_enemie_pai)
        instance_destroy(obj_explosao)
        mudar_perso("Gato")
        global.lado = 2;
        definir_musica(msc_Red2)
        CristalNovo2 = true; 
        cristal = instance_create_layer(400,238,"Inimigos",obj_cristal);
        cristal.passaro = false;
        cristal.gato = true;
        cristal.sprite_index = spr_cristal_boss_azul2;
        cristal.mudouForma1 = true;
        cristal.lado = "A"
        cristal.posicao_numb = 0;
        cristal.life = 35;
        cristal.novo = true;
        CristalNovo3 = true;
    }
        }


}

if (global.momento == "CristalNovo3")
{
    if (!instance_exists(obj_divisor))
    { instance_create_depth(0,0,50,obj_divisor);

    }
    
if (instance_exists(obj_divisor) && !CristalNovo3)
{
    voltar_linha(90); 
}
        if (!instance_exists(obj_cristal))
        {
    if (!CristalNovo3)
    {
        instance_destroy(obj_enemie_pai)
        instance_destroy(obj_explosao)
        definir_musica(msc_Red2)
        CristalNovo3 = true; 
        cristal = instance_create_layer(400,238,"Inimigos",obj_cristal);
        cristal.passaro = false;
        cristal.gato = true;
        cristal.sprite_index = spr_cristal;
        cristal.mudouForma1 = true;
        cristal.lado = "A"
        cristal.posicao_numb = 0;
        //cristal.life = 70;
        cristal.life = 1;
        cristal.novo = true;
    }
        }


}

if (global.momento == "PreCristalNovo")
{
    
    CristalNovo_timer -= dt;
    instance_destroy(obj_dir_tiros)
    if (CristalNovo_timer <=0 && !CristalNovoFoi)
    {
CristalNovoFoi  = true;
        global.momento = "CristalNovo1"
        obj_ritmo.espera_spawn = 5;
    } else if (!ativou_boss2){
    	obj_camera.screen_shake(5,120)
    }

}


if (global.momento == "Cristal2")
{
    if (!cristal2)
    {
        global.lado = 1;
        definir_musica(msc_metronomo)
        cristal2 = true;
        var _cristal = instance_create_layer(400,238,"Inimigos",obj_cristal);
        _cristal.gato = true;
        _cristal.sprite_index = spr_cristal2;
        _cristal.lado = "B"
        _cristal.posicao_numb = 9;
        _cristal.life = 140;
    }
    
    if (cristal2 && instance_exists(obj_cristal))
    {
        if (obj_cristal.life <= 130 && !Musica2)
        {
            definir_musica(msc_Red_Solo)
            Musica2 = true
            
        }
    }
}


if (global.momento == "PreCristal3")
{
    instance_destroy(obj_enemie_pai);
    instance_destroy(obj_explosao);
    if (!PreCristal3)
    {
        audio_stop_all();
        _linha = instance_create_depth(0,0,50,obj_divisor);
        _linha.y = -9999;
        _linha.y_lerp = -9999
        _linha.ang = 90;
        _linha.image_angle = 90;
        PreCristal3 = true;
        _linha.funcionar = false;
        
    }
    timer_PreCristal3 -= dt;
    if (timer_PreCristal3<=0)
    {
        _linha.y_lerp = 240;
        if (_linha.y_lerp >= 230 ) _linha.funcionar = true;
        timer_SPAWN_Cristal3 -= dt;    
    }
    if (timer_SPAWN_Cristal3 <=0)
    {
        global.momento = "Cristal3"
    }
        
}
if (global.momento == "Cristal3")
{
    if (!cristal3)
    {
        audio_play_som(snd_enemie_dying2)
        if (!instance_exists(obj_divisor)) instance_create_layer(0,0,"Cima",obj_divisor);
        definir_linha(90)
        definir_musica(msc_metronomo)
        cristal3 = true;
        var _cristal = instance_create_layer(115,238,"Inimigos",obj_cristal);
        _cristal.lado = "Ambos"
        _cristal.sprite_index = spr_cristal2;
        _cristal.posicao_numb = 9;
        _cristal.life = 100;
        _cristal.fodao = true;
    }
    
    if (cristal3 && instance_exists(obj_cristal))
    {
        if (obj_cristal.life <= 197 && !Musica3)
        {
          definir_musica(msc_RedBue);
          Musica3 = true
            
        }
    }
}


if (global.momento == "PreBoss1")
{
    timer_boss_spawn -= dt;
    if (timer_boss_spawn <=0 && !ativou_boss)
    {
    
        var _cristal = instance_create_layer(400,238,"Inimigos",obj_boss);
        _cristal.lado = "Ambos"
        _cristal.sprite_index = spr_boss_sorrindo;
        _cristal.img_spd = 0
        _cristal.posicao_numb = 9;
        _cristal.life = 999;
        _cristal.dar_dano = false;
        _cristal.aparecer = true;
        _cristal.image_alpha = 0;
        _cristal.ataque = 0;      
        ativou_boss = true
    } else if (!ativou_boss){
    	obj_camera.screen_shake(5,120)
    }

}
#region Bossfase1


if (global.momento == "Boss1")
{
    if (!Boss1)
    {
        if (!instance_exists(obj_divisor)) instance_create_layer(0,0,"Cima",obj_divisor);
        voltar_linha(180)
        definir_musica(msc_investidas);
        obj_ritmo.beat_atual = 0;
        Boss1 = true;
        var _cristal = instance_create_layer(400,238,"Inimigos",obj_boss);
        _cristal.lado = "Ambos"
        _cristal.sprite_index = spr_boss;
        _cristal.posicao_numb = 9;
        _cristal.life = 70; //70
        _cristal.ataque = 1;
    }
    

}


if (global.momento == "Boss1.2")
{
    if (!Boss2)
    {
        if (!instance_exists(obj_divisor))
        {
            instance_create_layer(0,0,"Cima",obj_divisor);
            var _cristal = instance_create_layer(400,238,"Inimigos",obj_boss);
            _cristal.sprite_index = spr_boss;
            _cristal.life = 100;
            _cristal.ataque = 3;            
        }

        definir_musica(msc_boss1_2);
        Boss2 = true;
        obj_boss.ataque = 3;
        obj_boss.life = 100;

    }
    

}

if (global.momento == "Boss1.3")
{
    if (!Boss3)
    {
        if (!instance_exists(obj_divisor))
        {
            instance_create_layer(0,0,"Cima",obj_divisor);
            var _cristal = instance_create_layer(400,238,"Inimigos",obj_boss);
            _cristal.sprite_index = spr_boss;
            _cristal.life = 100;
            _cristal.ataque = 4;            
        }

        definir_musica(msc_boss1_3);
        Boss3 = true;
        obj_boss.ataque = 4;
        obj_boss.life = 100;

    }
    

}

if (global.momento == "Boss1.4")
{
    if (!Boss4)
    {
        if (!instance_exists(obj_divisor))
        {
            instance_create_layer(0,0,"Cima",obj_divisor);
            var _cristal = instance_create_layer(400,238,"Inimigos",obj_boss);
            _cristal.sprite_index = spr_boss;
            _cristal.life = 2;
            //_cristal.life = 100;
            _cristal.ataque = 3;            
        }

        definir_musica(msc_boss1_4);
        Boss4 = true;
        obj_boss.ataque = 5;
        obj_boss.life = 60;

    }
    

}
#endregion


#region Bossfase2
if (global.momento == "PreBoss2")
{
    timer_boss_spawn2 -= dt;
        instance_destroy(obj_explosao);
                        instance_destroy(obj_dir_tiros)
    if (timer_boss_spawn2 <=0 && !ativou_boss2)
    {
    
        _Bosss1 = instance_create_layer(160,362,"Inimigos",obj_boss_menor);
        _Bosss1.lado = "B"
        _Bosss1.sprite_index = spr_boss_menor_vermelho;
        _Bosss1.numeracao = 2;
        _Bosss1.life = 60;
        _Bosss1.ataque = 0;
        _Bosss1.aparecer = true;
        _Bosss1.image_alpha = 0;
        
        
        _Bosss2 = instance_create_layer(640,96,"Inimigos",obj_boss_menor);
        _Bosss2.lado = "A"
        _Bosss2.sprite_index = spr_boss_menor_azul;
        _Bosss2.numeracao = 1;
        _Bosss2.life = 100;
        _Bosss2.ataque = 0;
        _Bosss2.aparecer = true;
        _Bosss2.image_alpha = 0;
        ativou_boss2 = true;
    } else if (!ativou_boss2){
    	obj_camera.screen_shake(5,120)
    }

}

if (global.momento == "Boss2")
{
    if (!Boss_Fase2)
    {
        if (!instance_exists(obj_divisor)) instance_create_layer(0,0,"Cima",obj_divisor);
        definir_musica(msc_boss2_1);
        definir_linha(-180)
        _Bosss1 = instance_create_layer(160,362,"Inimigos",obj_boss_menor);
        _Bosss1.lado = "B"
        _Bosss1.sprite_index = spr_boss_menor_vermelho;
        _Bosss1.numeracao = 2;
        _Bosss1.life = 60;
        _Bosss1.ataque = 1;
        
        _Bosss2 = instance_create_layer(640,96,"Inimigos",obj_boss_menor);
        _Bosss2.lado = "A"
        _Bosss2.sprite_index = spr_boss_menor_azul;
        _Bosss2.numeracao = 1;
        _Bosss2.life = 100;
        _Bosss2.ataque = 1;
        
        Boss_Fase2 = true;
    }
    
        
        if (_Bosss1.life <=0 )  boss1morreu = true;
        if (_Bosss2.life <=0 ) boss2morreu = true;
            
            if (boss1morreu && boss2morreu)
            {
                _Bosss1.life = 999;
                _Bosss2.life = 999;
                global.momento = "Boss2.2"
            }

    }


if (global.momento == "Boss2.2")
{
    if (!Boss_Fase2_2)
    {
        definir_musica(msc_boss2_2);
        mudar_perso("Passaro")
        
        if !instance_exists(obj_boss_menor)
        {
        instance_create_layer(0,0,"Cima",obj_divisor);

         _Bosss1 = instance_create_layer(700,360,"Inimigos",obj_boss_menor);
        _Bosss1.lado = "B"
        _Bosss1.sprite_index = spr_boss_menor_vermelho;
        _Bosss1.numeracao = 2;
        _Bosss1.life = 150;
        _Bosss1.ataque = 2;
        
         _Bosss2 = instance_create_layer(70,75,"Inimigos",obj_boss_menor);
        _Bosss2.lado = "A"
        _Bosss2.sprite_index = spr_boss_menor_azul;
        _Bosss2.numeracao = 1;
        _Bosss2 .life = 200;
        _Bosss2.ataque = 2;
            return;
        } 


    if (instance_exists(obj_boss_menor))
    {
            _Bosss2 .lado = "A"
            _Bosss2.sprite_index = spr_boss_menor_azul;
            _Bosss2.life = 200;
            _Bosss2.ataque = 2;
        with (_Bosss1)
        {
            
            x = 700;
            y = 360;
            hit_timer = 20;
            ss_punch(1.6, 0.3, 30);
            create_particle(x-10, x+10, y-10, y+10, ps_shape_ellipse, ps_distr_gaussian, ball, 50);
            obj_camera.screen_shake(5, 15);
        }
        
        with (_Bosss2)
        {
            
            x = 70;
            y = 75;
            hit_timer = 20;
            ss_punch(1.6, 0.3, 30);
            create_particle(x-10, x+10, y-10, y+10, ps_shape_ellipse, ps_distr_gaussian, ball, 50);
            obj_camera.screen_shake(5, 15);
        }
        

            _Bosss1.lado = "B"
            _Bosss1.sprite_index = spr_boss_menor_azul;
            _Bosss1.life = 150;
            _Bosss1.ataque = 2;
    }
        Boss_Fase2_2 = true;
     }
    

}


if (global.momento == "Boss2.3")
{
    if (!Boss_Fase2_3)
    {
        if !instance_exists(obj_boss_menor)
        {
            instance_create_layer(0,0,"Cima",obj_divisor);
    
            var _Boss1 = instance_create_layer(room_width/2,room_height/2,"Inimigos",obj_boss_menor);
            _Boss1.lado = "B"
            _Boss1.sprite_index = spr_boss_menor_vermelho;
            _Boss1.numeracao = 2;
            //_Boss1.life = 70;
            _Boss1.life = 1;
            _Boss1.ataque = 3;
            return

        } 
        if (instance_exists(obj_boss_menor))
        {
            //obj_boss_menor.life = 60;
            obj_boss_menor.life = 1;
            obj_boss_menor.ataque = 3;
        }
        definir_musica(msc_boss2_3);
        mudar_perso("Gato")
        Boss_Fase2_3 = true;
     }
}


if (global.momento == "BossFINAL")
{
    
}
#endregion

#region Bossfase3

if (global.momento == "BossFINAL")
{
    if (!instance_exists(obj_divisor)) instance_create_depth(0,0,50,obj_divisor);

    if (!Boss_Fase3)
    {
        mudar_perso("Gato")
        var _boss = instance_create_layer(400,224,"Inimigos",obj_boss_final);
        Boss_Fase3 = true
        _boss.ataque = 1;
        
        definir_musica(msc_BossFINAL)
        //_boss.dar_dano = false
        with (obj_ritmo) 
        {
        	bpm = 245;
            segundos_por_beat = 60 / bpm; 
        }
    }

    
    
    
}

#endregion
  

if (global.momento == "PreFINAL")
{
    if (!PreFinal1)
    {   
        mudar_perso("Gato");
        audio_stop_all();
        PreFinal1=true;
    }

    timerPreFinal -= dt;

    if (timerPreFinal<=0 && !PreFinal2)
    {
        definir_musica(msc_PreFinal)    
        
        PreFinal2 = true;
    }
       
    if (PreFinal2)
    {
        _b = obj_ritmo
        if (beat_at("SPANBOSS",18))
        {
            var _cristal = instance_create_layer(400,238,"Inimigos",obj_boss_final);
             _cristal.lado = "Ambos"
            _cristal.sprite_index = spr_boss_final;
            _cristal.img_spd = 5
            _cristal.posicao_numb = 9;
            _cristal.life = 999;
            _cristal.dar_dano = false;
            _cristal.aparecer = true;
            _cristal.image_alpha = 0;
            _cristal.ataque = 0;      
            ativou_boss = true
        }
        if (musica_acabou)
        {
            audio_stop_all();
            timer_finalfinal -= dt


            if (timer_finalfinal<=0)
            {
                instance_destroy(obj_boss_final)
                definir_musica(msc_BossFINAL)
                global.momento = "BossFINAL"
            }
        }
        if (_b.beat_atual >18 && timer_finalfinal == 1  )
        {
            if (beat_check("Bollinhas",1,0))
            {
                with (obj_boss_final)
                {
                    
                     create_particle(x-50, x+50, y-50, y+50, ps_shape_ellipse, ps_distr_gaussian, ball, 20);
                     ss_punch(random_range(.5,2),random_range(.5,2) , random_range(3,5));
                     hit_timer = 50
                	
                }
            }
        }
    }
}

