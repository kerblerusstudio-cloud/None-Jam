 // Inherit the parent event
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
    }
} else if (sprite_index == spr_boss_sorrindo) {
    // Toca o som e treme a tela uma vez após o frame 3
    if (image_index >= 3 && !riu) {
        riu = true;
        audio_play_som(snd_riso);
        obj_camera.screen_shake(20, 120);
    }
    
    // Se chegar no último frame, trava no frame 6
    if (image_index >= image_number - 1) {
        image_index = 6;
        comecar = true;
    }

	
}
if (comecar)
{
    comecar_timer -= dt;
    if (comecar_timer<=0){
         global.momento = "Boss1"
        instance_destroy();
    }
}
event_inherited();
if (ataque ==1 or ataque ==2 or ataque == 3) boss_atks()
boss_fases()
if (global.momento != "PreBoss1")
{
if (lado == "A") sprite_index = spr_boss_azul
if (lado == "B") sprite_index = spr_boss
}
if (ataque == 4) boss_ataque1_3();
if (ataque == 5) boss_ataque1_4();