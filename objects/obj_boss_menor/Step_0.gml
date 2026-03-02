if (numeracao == 1) sprite_index = spr_boss_menor_azul;
if (numeracao == 2) sprite_index = spr_boss_menor_vermelho;
event_inherited();
if (ataque ==0)
{
if (aparecer)
{
    if (image_alpha <1)
    {
    image_alpha += .2 * dt
    }
    if (image_alpha >=1)
    {
        aparecer = false;
        img_spd = 5;
        comecar = true;
    }
}
    
}


if (comecar)
{
    comecar_timer -= dt;
    if (comecar_timer<=0){
         global.momento = "Boss2"
        voltar_linha(180)
        instance_destroy();
        
    }
}
if (ataque == 1) ataque_1 ()
if (ataque == 2) ataque_2()
if (ataque == 3) ataque_3()

if (life <=0) mudar_fase();