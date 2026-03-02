if (instance_exists(obj_dialogo))
{
    global.momento = "Inicio"
for (var i = 0; i < array_length(beats_dialogo); i++) {
    if (beat_at("dialogo_pag", beats_dialogo[i])) {
        with (obj_dialogo)
         {
            pag++;
            my_typist.reset(); 
            txt_acabou = false;        	
        }

        break; // Para evitar múltiplas mudanças no mesmo frame
    }
}   
if (keyboard_check_pressed(vk_insert)) obj_dialogo.pag += 1;    
    
    
}


if (!por_musica)
{
    por_musica = true;
    obj_ritmo.bpm = 85;
    obj_ritmo.segundos_por_beat = 60 / obj_ritmo.bpm; 
    definir_musica(msc_inicial);
}