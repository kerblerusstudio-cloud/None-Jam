if !audio_is_playing(minha_musica) exit;
if(global.morto) exit;
    if (espera_spawn > 0) espera_spawn-=dt;
tempo_atual = audio_sound_get_track_position(minha_musica);
beat_atual = floor(tempo_atual / segundos_por_beat);
if (fade_in_ativo)
{
    volume_atual += 2 * dt;
    
    if (volume_atual >= volume_alvo)
    {
        volume_atual = volume_alvo;
        fade_in_ativo = false;
    }
    
    audio_sound_gain(minha_musica, volume_atual, 0);
}

if (beat_atual < ultimo_beat_processado) //pa sabe se a msc acabou
{
        loop_count++;
        ultimo_beat_processado = 0; 
    
    if (global.momento == "Boss1")
    {
        timer_atk-=dt
        if (timer_atk<=0)
        {
            if (obj_boss.ataque == 1)
        {
            obj_boss.ataque = 2;
            return;
        }
        if (obj_boss.ataque == 2)
        {
            obj_boss.ataque = 2;
            return;
        }
        }
    } 
    if (loop_count ==2)    
    {
         if (global.momento == "PreFINAL") obj_momentoJogo.musica_acabou = true
    }
    if (loop_count >=1)    
    {
         if (global.momento == "BossFINAL") room_goto(rm_creditos)
    }

    if (global.momento == "Inicio" && (loop_count ==2)  )
    {

    }
    
    

} 

if (beat_atual > ultimo_beat_processado) {
    
    ultimo_beat_processado = beat_atual;


}


if (global.momento == "Cristal3" && instance_exists(obj_cristal))
{
    if (beat_check("Linhaaaa",8,6) && obj_cristal.life <=50) {
         

        girar(90);
       
    }
    
    if (beat_check("Linhaaaa1",8,6) && obj_cristal.life <=150 && obj_cristal.life >=100) {
         

        girar(90);
       
    }
    
    if (beat_check("Linhaaaa2",8,6) && obj_cristal.life <100 && obj_cristal.life >=15) {
         

        girar(90);
       
    }
    
    if (beat_check("Linhaaaa3",4,0) && obj_cristal.life <= 15) {
         

        girar(180);
       
    }
    if (beat_check("Linhaaaa3",8,6) && obj_cristal.life <= 15) {
         

        girar(360);
       
    }
    
} 


if (global.momento == "CristalNovo3" && instance_exists(obj_cristal))
{   
    if (beat_check("Linhaaaa",8,6) && obj_cristal.life <=50) {
         

        girar(90);
       
    }
    
    if (beat_check("Linhaaaa1",8,6) && obj_cristal.life <=150 && obj_cristal.life >=100) {
         

        girar(90);
       
    }
    
    if (beat_check("Linhaaaa2",8,6) && obj_cristal.life <100 && obj_cristal.life >=15) {
         

        girar(90);
       
    }
    
    if (beat_check("Linhaaaa3",4,0) && obj_cristal.life <= 15) {
         

        girar(180);
       
    }
    if (beat_check("Linhaaaa3",8,6) && obj_cristal.life <= 15) {
         

        girar(360);
       
    }
    
} 

enemie = noone;


#region Spawn de Inimigos
if (global.momento == "Cristal1")
{
if (!instance_exists(obj_cristal)) exit;
if (instance_number(obj_enemie_pai) >= 11) exit;    
if (beat_check("SpawnInimigo",4,0) && instance_exists(obj_cristal))
{
    inimigo_lado +=1
    if (!instance_exists(obj_cristal)) exit;
    if (global.momento == "Cristal1" && obj_cristal.life <=112)
    {
        if (obj_cristal.life)>66
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_A2)

        } else {
        	   enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_A)
        }
    
    switch (inimigo_lado)
    {
        case 1:
            enemie.x = 775
            enemie.y = 240
        break;
    	case 2:
            enemie.x = 32;
            enemie.y = 240;
        break;
        case 3:
            enemie.x = 400;    
            enemie.y = 32;
            break;
        case 4:
            enemie.x = 400;    
            enemie.y = 500;
            break;
    }
    if (inimigo_lado >=4) inimigo_lado = 0
    }

}

if (beat_check("SpawnInimigo",3,0) && instance_exists(obj_cristal))
{
    inimigo_lado +=1
    if (!instance_exists(obj_cristal)) exit;
    if (global.momento == "Cristal1" && obj_cristal.life <=66)
    {
        if (obj_cristal.life)<=66
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_A2)
        }
    
    switch (inimigo_lado)
    {
        case 1:
            enemie.x = 32
            enemie.y = 240
        break;
    	case 2:
            enemie.x = 775;
            enemie.y = 240;
        break;
        case 3:
            enemie.x = 400;    
            enemie.y = 500;
            break;
        case 4:
            enemie.x = 400;    
            enemie.y = 32;
            break;
    }
    if (inimigo_lado >=4) inimigo_lado = 0
    }

}
}

if (global.momento == "CristalNovo1" && espera_spawn <=0)
{
if (!instance_exists(obj_cristal)) exit;
if (instance_number(obj_enemie_pai) >= 16) exit;    
if (beat_check("SpawnInimigo",2,0) && instance_exists(obj_cristal))
{
    inimigo_lado +=1
    if (!instance_exists(obj_cristal)) exit;

        if (obj_cristal.life)>15
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_A2)

        } else {
        	   enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_A)
        }
    
    switch (inimigo_lado)
    {
        case 1:
            enemie.x = 775
            enemie.y = 240
        break;
    	case 2:
            enemie.x = 32;
            enemie.y = 240;
        break;
        case 3:
            enemie.x = 400;    
            enemie.y = 32;
            break;
        case 4:
            enemie.x = 400;    
            enemie.y = 500;
            break;
    }
    if (inimigo_lado >=4) inimigo_lado = 0
    }



if (beat_check("SpawnInimigo",1,0) && instance_exists(obj_cristal))
{
    inimigo_lado +=1
    if (!instance_exists(obj_cristal)) exit;
    if (global.momento == "Cristal1" && obj_cristal.life <=20)
    {
  
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_A2)
    
        switch (inimigo_lado)
        {
            case 1:
                enemie.x = 32
                enemie.y = 240
            break;
        	case 2:
                enemie.x = 775;
                enemie.y = 240;
            break;
            case 3:
                enemie.x = 400;    
                enemie.y = 500;
                break;
            case 4:
                enemie.x = 400;    
                enemie.y = 32;
                break;
        }
    if (inimigo_lado >=4) inimigo_lado = 0
    }

}
    
}


if (global.momento == "Cristal2")
{
if (!instance_exists(obj_cristal)) exit;
if (instance_number(obj_enemie_pai) >= 11) exit;    
if (beat_check("SpawnInimigo",4,0) && instance_exists(obj_cristal))
{
    inimigo_lado +=1
    if (!instance_exists(obj_cristal)) exit;
    if (global.momento == "Cristal2" && obj_cristal.life <=50)
    {
        if (obj_cristal.life)<=50
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_B)

        }
    
    
    switch (inimigo_lado)
    {
        case 1:
            enemie.x = 775
            enemie.y = 240
        break;
    	case 2:
            enemie.x = 32;
            enemie.y = 240;
        break;
        case 3:
            enemie.x = 400;    
            enemie.y = 32;
            break;
        case 4:
            enemie.x = 400;    
            enemie.y = 500;
            break;
    }
    if (inimigo_lado >=4) inimigo_lado = 0
    }
}
}
 

if (global.momento == "CristalNovo2")
{
if (!instance_exists(obj_cristal)) exit;
if (instance_number(obj_enemie_pai) >= 15) exit;    
if (beat_check("SpawnInimigo",2,0) && instance_exists(obj_cristal))
{
    inimigo_lado +=1
    if (!instance_exists(obj_cristal)) exit;

    enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_B)

    
    
    switch (inimigo_lado)
    {
        case 1:
            enemie.x = 775
            enemie.y = 240
        break;
    	case 2:
            enemie.x = 32;
            enemie.y = 240;
        break;
        case 3:
            enemie.x = 400;    
            enemie.y = 32;
            break;
        case 4:
            enemie.x = 400;    
            enemie.y = 500;
            break;
    }
    if (inimigo_lado >=4) inimigo_lado = 0
    }
    
    if (beat_check("SpawnInimigo",4,3) && instance_exists(obj_cristal)) //explosao
{
    if (!instance_exists(obj_cristal)) exit;
    explosao_lado +=1

    explosao = instance_create_layer(0,0,"Inimigos",obj_explosao);
    

    switch (explosao_lado)
    {
        case 3:
            explosao.x = 775
            explosao.y = 240
        break;
    	case 2:
            explosao.x = 32;
            explosao.y = 240;
        break;
        case 1:
            explosao.x = 400;    
            explosao.y = 32;
            break;
        case 4:
            explosao.x = 400;    
            explosao.y = 420;
            break;
    }
    
    if (explosao_lado >=4) explosao_lado = 0
    }
}










if (beat_check("SpawnInimigo",8,0) && instance_exists(obj_cristal)) //comeco
{
    inimigo_lado +=1
    if (!instance_exists(obj_cristal)) exit;
    if (global.momento == "Cristal2" && obj_cristal.life <=130 && obj_cristal.life >=50)
    {
        if (obj_cristal.life)>=50
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_B)

        }
     

    switch (inimigo_lado)
    {
        case 1:
            enemie.x = 775
            enemie.y = 240
        break;
    	case 2:
            enemie.x = 32;
            enemie.y = 240;
        break;
        case 3:
            enemie.x = 400;    
            enemie.y = 32;
            break;
        case 4:
            enemie.x = 400;    
            enemie.y = 500;
            break;
    }
    if (inimigo_lado >=4) inimigo_lado = 0
    }
}
    

if (beat_check("SpawnInimigo",4,3) && instance_exists(obj_cristal)) //explosao
{
    if (!instance_exists(obj_cristal)) exit;
    explosao_lado +=1

    if (global.momento == "Cristal2")
    {
    if (obj_cristal.life <= 30) 
    {

        explosao = instance_create_layer(0,0,"Inimigos",obj_explosao);
    

    switch (explosao_lado)
    {
        case 3:
            explosao.x = 775
            explosao.y = 240
        break;
    	case 2:
            explosao.x = 32;
            explosao.y = 240;
        break;
        case 1:
            explosao.x = 400;    
            explosao.y = 32;
            break;
        case 4:
            explosao.x = 400;    
            explosao.y = 420;
            break;
    }
    }
    if (explosao_lado >=4) explosao_lado = 0
    }
}

if (beat_check("SpawnInimigo",3,0) && instance_exists(obj_cristal)) //cristal 1
{
    inimigo_lado +=1
    if (!instance_exists(obj_cristal)) exit;
    if (global.momento == "Cristal1" && obj_cristal.life <=25)
    {
        if (obj_cristal.life <=25 && obj_cristal.life >15)
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_B_2)
        }
    
    switch (inimigo_lado)
    {
        case 1:
            enemie.x = 32
            enemie.y = 240
        break;
    	case 2:
            enemie.x = 775;
            enemie.y = 240;
        break;
        case 3:
            enemie.x = 400;    
            enemie.y = 500;
            break;
        case 4:
            enemie.x = 400;    
            enemie.y = 32;
            break;
    }
    if (inimigo_lado >=4) inimigo_lado = 0
    }

}


if (global.momento == "Cristal3")
{
    if (!instance_exists(obj_cristal)) exit;
    if (obj_cristal.life > 197) exit;    
    if (instance_number(obj_enemie_pai) >= 11) exit;


    if (beat_check("SpawnInimigo1",16,0) && instance_exists(obj_cristal))
    {
        inimigo_lado += 1;
        if (global.momento == "Cristal3" && obj_cristal.life > 98)
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_A2);
            switch (inimigo_lado)
            {
                case 1: enemie.x = 775; enemie.y = 240; break;
                case 2: enemie.x = 32;  enemie.y = 240; break;
                case 3: enemie.x = 400; enemie.y = 32;  break;
                case 4: enemie.x = 400; enemie.y = 500; break;
            }
            if (inimigo_lado >= 4) inimigo_lado = 0;
        }
    }

    if (beat_check("SpawnInimigo2",16,2) && instance_exists(obj_cristal))
    {
        inimigo_lado_b += 1;
        if (global.momento == "Cristal3" && obj_cristal.life > 98)
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_B);
            switch (inimigo_lado_b)
            {
                case 1: enemie.x = 32;  enemie.y = 240; break;
                case 2: enemie.x = 775; enemie.y = 240; break;
                case 3: enemie.x = 400; enemie.y = 500; break;
                case 4: enemie.x = 400; enemie.y = 32;  break;
            }
            if (inimigo_lado_b >= 4) inimigo_lado_b = 0;
        }
    }


    if (beat_check("SpawnInimigo3",16,0) && instance_exists(obj_cristal))
    {
        inimigo_lado += 1;
        if (global.momento == "Cristal3" && obj_cristal.life <= 98)
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_A2);
            switch (inimigo_lado)
            {
                case 1: enemie.x = 775; enemie.y = 240; break;
                case 2: enemie.x = 32;  enemie.y = 240; break;
                case 3: enemie.x = 400; enemie.y = 32;  break;
                case 4: enemie.x = 400; enemie.y = 500; break;
            }
            if (inimigo_lado >= 4) inimigo_lado = 0;
        }
    }

    // — Gato —
    if (beat_check("SpawnInimigo4",16,1) && instance_exists(obj_cristal))
    {
        inimigo_lado_b += 1;
        if (global.momento == "Cristal3" && obj_cristal.life <= 98)
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_B);
            switch (inimigo_lado_b)
            {
                case 1: enemie.x = 32;  enemie.y = 240; break;
                case 2: enemie.x = 775; enemie.y = 240; break;
                case 3: enemie.x = 400; enemie.y = 500; break;
                case 4: enemie.x = 400; enemie.y = 32;  break;
            }
            if (inimigo_lado_b >= 4) inimigo_lado_b = 0;
        }
    }
}


if (global.momento == "CristalNovo3")
{
    if (!instance_exists(obj_cristal)) exit;
    if (obj_cristal.life > 197) exit;    
    if (instance_number(obj_enemie_pai) >= 11) exit;


    if (beat_check("SpawnInimigo1",16,0) && instance_exists(obj_cristal))
    {
        inimigo_lado += 1;
        if (global.momento == "CristalNovo3" && obj_cristal.life > 98)
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_A2);
            switch (inimigo_lado)
            {
                case 1: enemie.x = 775; enemie.y = 240; break;
                case 2: enemie.x = 32;  enemie.y = 240; break;
                case 3: enemie.x = 400; enemie.y = 32;  break;
                case 4: enemie.x = 400; enemie.y = 500; break;
            }
            if (inimigo_lado >= 4) inimigo_lado = 0;
        }
    }

    if (beat_check("SpawnInimigo2",16,2) && instance_exists(obj_cristal))
    {
        inimigo_lado_b += 1;
        if (global.momento == "CristalNovo3" && obj_cristal.life > 98)
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_B);
            switch (inimigo_lado_b)
            {
                case 1: enemie.x = 32;  enemie.y = 240; break;
                case 2: enemie.x = 775; enemie.y = 240; break;
                case 3: enemie.x = 400; enemie.y = 500; break;
                case 4: enemie.x = 400; enemie.y = 32;  break;
            }
            if (inimigo_lado_b >= 4) inimigo_lado_b = 0;
        }
    }


    if (beat_check("SpawnInimigo3",16,0) && instance_exists(obj_cristal))
    {
        inimigo_lado += 1;
        if (global.momento == "CristalNovo3" && obj_cristal.life <= 98)
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_A2);
            switch (inimigo_lado)
            {
                case 1: enemie.x = 775; enemie.y = 240; break;
                case 2: enemie.x = 32;  enemie.y = 240; break;
                case 3: enemie.x = 400; enemie.y = 32;  break;
                case 4: enemie.x = 400; enemie.y = 500; break;
            }
            if (inimigo_lado >= 4) inimigo_lado = 0;
        }
    }

    //Gato
    if (beat_check("SpawnInimigo4",16,1) && instance_exists(obj_cristal))
    {
        inimigo_lado_b += 1;
        if (global.momento == "CristalNovo3" && obj_cristal.life <= 98)
        {
            enemie = instance_create_layer(0,0,"Inimigos",obj_enemie_B);
            switch (inimigo_lado_b)
            {
                case 1: enemie.x = 32;  enemie.y = 240; break;
                case 2: enemie.x = 775; enemie.y = 240; break;
                case 3: enemie.x = 400; enemie.y = 500; break;
                case 4: enemie.x = 400; enemie.y = 32;  break;
            }
            if (inimigo_lado_b >= 4) inimigo_lado_b = 0;
        }
    }
}

#endregion
