// Inherit the parent event
event_inherited();
// Guarda posição ANTES de mover (para o burst de saída)
var _old_x = x;
var _old_y = y;

if (global.momento == "Cristal3")
{
    if (lado == "A") sprite_index = spr_cristal_boss_azul;
    if (lado == "B") sprite_index = spr_cristal_boss_vermelho;
}

if (global.momento == "CristalNovo3" or global.momento == "CristalNovo2" or global.momento == "CristalNovo1")
{
    if (lado == "A") sprite_index = spr_cristal_boss_azul2;
    if (lado == "B") sprite_index = spr_cristal_boss_vermelho2;
}

if (life<=0 && novo)
{
    if (!mudouForma1)
    {
        mudouForma1 = true;
        sprite_index = spr_cristal2;
        life = 35;
        gato = true;
        passaro = false;
        definir_musica(msc_Red2)
        mudar_perso("Gato")
        global.momento = "CristalNovo2"
        with (obj_enemie_pai) 
        {
            if (!novo) instance_destroy();
        }
        return;
    }
    
    if (mudouForma1 && global.momento == "CristalNovo2")
    {
        sprite_index = spr_cristal2;
        life = 100;
        gato = true;
        passaro = false;
        definir_musica(msc_RedBue2)
        mudar_perso("Gato")
        global.momento = "CristalNovo3"
        fodao = true;
        with (obj_enemie_pai) 
        {
            if (!novo) instance_destroy();
        }
        return;
    }
   
    if (global.momento == "CristalNovo3")
    {
        global.momento = "PreFINAL"
        instance_destroy();
    }
    
}

if (passaro)
{
    if (life> 112/2) image_index = 1;
    if (life> 112/3) image_index = 2;
    
     exit;
}

if (beat_check("Pos", 4, 0) && life <=115 && !fodao)
{
    posicao_numb += 1;
    if (posicao_numb > 9) posicao_numb = 1;
switch (posicao_numb)
{
    case 1:
        x = 64;
        y = 64;
        break;
    case 2:
        x = 64;
        y = 224;
        break;
    case 3:
        x = 64;
        y = 384;
        break;
    case 4:
        x = 384;
        y = 74;
        break;
    case 5:
        x = 384;
        y = 384;
        break;
    case 6:
        x = 704;
        y = 64;
        break;
    case 7:
        x = 704;
        y = 224;
        break;
    case 8:
        x = 704;
        y = 384;
        break;
    case 9:
        x = 384;
        y = 224;
        break;

    default:
        x = 384;
        y = 224;
        break;
}

    // ── EFEITOS DE PÁSSARO AO TELEPORTAR ─────────────────────────────────
    if (gato)
    {
        // 1) FLASH BRANCO — igual ao do inimigo ao tomar dano
        hit_timer = 20;

        // 2) SQUASH & STRETCH — estica vertical / achata horizontal na chegada
        //    Usa a mesma função ss_punch() herdada do pai
        ss_punch(1.6, 0.3, 30);

        create_particle(
            x - 10, x + 10,
            y - 10, y + 10,
            ps_shape_ellipse, ps_distr_gaussian,
            ball, 50
            

        );
        obj_camera.screen_shake(5,30);
    }
    // ─────────────────────────────────────────────────────────────────────
}

if (beat_check("Linhaa",8,6) && life <=197 && fodao && tomou_dano)
{
    posicao_numb += 1;
    if (posicao_numb > 9) posicao_numb = 1;
switch (posicao_numb)
{
    case 1:
        x = 64;
        y = 64;
        break;
    case 2:
        x = 64;
        y = 224;
        break;
    case 3:
        x = 64;
        y = 384;
        break;
    case 4:
        x = 384;
        y = 74;
        break;
    case 5:
        x = 384;
        y = 384;
        break;
    case 6:
        x = 704;
        y = 64;
        break;
    case 7:
        x = 704;
        y = 224;
        break;
    case 8:
        x = 704;
        y = 384;
        break;
    case 9:
        x = 384;
        y = 224;
        break;

    default:
        x = 384;
        y = 224;
        break;
}

    
        // 1) FLASH BRANCO — igual ao do inimigo ao tomar dano
        hit_timer = 20;

        // 2) SQUASH & STRETCH — estica vertical / achata horizontal na chegada
        //    Usa a mesma função ss_punch() herdada do pai
        ss_punch(1.6, 0.3, 30);

        create_particle(
            x - 10, x + 10,
            y - 10, y + 10,
            ps_shape_ellipse, ps_distr_gaussian,
            ball, 50
            

        );
        obj_camera.screen_shake(5,30);
        tomou_dano = false;
    }

if (beat_check("Linhadasdaa",4,0) && life <=15 && fodao)
{
    posicao_numb += 1;
    if (posicao_numb > 9) posicao_numb = 1;
switch (posicao_numb)
{       
    case 1:
        x = 64;
        y = 64;
        break;
    case 2:
        x = 64;
        y = 224;
        break;
    case 3:
        x = 64;
        y = 384;
        break;
    case 4:
        x = 384;
        y = 74;
        break;
    case 5:
        x = 384;
        y = 384;
        break;
    case 6:
        x = 704;
        y = 64;
        break;
    case 7:
        x = 704;
        y = 224;
        break;
    case 8:
        x = 704;
        y = 384;
        break;
    case 9:
        x = 384;
        y = 224;
        break;

    default:
        x = 384;
        y = 224;
        break;
}

    
        // 1) FLASH BRANCO — igual ao do inimigo ao tomar dano
        hit_timer = 20;

        // 2) SQUASH & STRETCH — estica vertical / achata horizontal na chegada
        //    Usa a mesma função ss_punch() herdada do pai
        ss_punch(1.6, 0.3, 30);

        create_particle(
            x - 10, x + 10,
            y - 10, y + 10,
            ps_shape_ellipse, ps_distr_gaussian,
            ball, 50
            

        );
        obj_camera.screen_shake(5,30);
        tomou_dano = false;
    }
