
if (ss_timer > 0) {
    ss_timer--;
    // Progresso de 1 → 0 conforme o timer cai
    var _progress = ss_timer / ss_duration;
    
    // Interpola de volta para 1,1 enquanto o timer termina
    ss_current_x = lerp(1, ss_target_x, _progress);
    ss_current_y = lerp(1, ss_target_y, _progress);
} else {
    // Retorno suave ao normal após o timer zerar
    ss_current_x = lerp(ss_current_x, 1, ss_return_speed);
    ss_current_y = lerp(ss_current_y, 1, ss_return_speed);
    
    // Snap para 1 quando estiver muito perto (evita jitter infinito)
    if (abs(ss_current_x - 1) < 0.005) ss_current_x = 1;
    if (abs(ss_current_y - 1) < 0.005) ss_current_y = 1;
}


var _enemie = instance_place(x, y, obj_enemie_pai);
if (_enemie)
{
        if (_enemie.lado == "A" or _enemie.lado == "Ambos")
    {
        
        if (ds_list_find_index(_atingidos, _enemie.id) == -1)
        {
            _enemie.tomar_dano(dano, 5, direction);
            
            if (perfuracao)
            {
                ds_list_add(_atingidos, _enemie.id); 
                alarm[0] = 120;
            }
            else {
                instance_destroy();
            }
    
    }
    } 
}