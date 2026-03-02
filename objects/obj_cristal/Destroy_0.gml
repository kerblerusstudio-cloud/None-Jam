// Inherit the parent event
event_inherited();
instance_destroy(obj_enemie_pai)
instance_destroy(obj_explosao)
if (passaro && !novo)
{
   var _cristal = instance_create_layer(x,y,layer,obj_cristal_visual);
    _cristal.sprite_index = sprite_index;
    audio_stop_all()
    obj_player.imovel = true;
    obj_player.image_angle = point_direction(obj_player.x,obj_player.y,x,y)
    obj_player.diminuir_alpha = true;
    
}

if (gato && !novo)
{
    global.momento = "PreCristal3"
    return;
}

if (global.momento == "Cristal3")
{
    instance_destroy(obj_enemie_pai)
    global.momento = "PreBoss1"
    mudar_perso("Gato")
    audio_stop_all()
    
}

 