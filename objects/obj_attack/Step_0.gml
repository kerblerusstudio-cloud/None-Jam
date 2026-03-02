if (ss_timer > 0) {
    ss_timer-= dt;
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


if (instance_exists(obj_player)) {
    x = obj_player.x;
    y = obj_player.y;
}

if (image_index > image_number - 1) {
    instance_destroy();
}

// 3. Checar colisão
var _lista = ds_list_create(); // Lista temporária (usamos 'var')
var _count = instance_place_list(x, y, obj_enemie_pai, _lista, false);

for (var i = 0; i < _count; i++) {
    var _enemie = _lista[| i];
    // Verificamos se o inimigo existe e se ele NÃO está na nossa lista de acertos
    if (instance_exists(_enemie) && _enemie.lado == "B" or _enemie.lado == "Ambos") {
        if (ds_list_find_index(inimigos_atingidos, _enemie) == -1) {
            
            // Damos o dano (chama a função do inimigo)
            if (_enemie.cristal == true)_enemie.tomar_dano(2.5, 30);
            if (_enemie.cristal != true)_enemie.tomar_dano(dano, 30);
            //obj_player.dano_timer = 1;
            // Efeitos no player
            obj_player.spd_knock = 0;
            obj_player.dir_knock = (obj_player.dir_index * 45) - 180;
            obj_player.spd_extra = 0;
            
            // Adicionamos à lista para ele não levar dano de novo neste ataque
            ds_list_add(inimigos_atingidos, _enemie);
        }
    }
}



// 4. LIMPEZA: Destruímos apenas a lista temporária '_lista'
ds_list_destroy(_lista);