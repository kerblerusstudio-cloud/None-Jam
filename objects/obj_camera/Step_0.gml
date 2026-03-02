// 1. LÓGICA DO ZOOM (A mesma de antes)
if (is_zooming) {
    zoom_timer += 1;
    
    var _progresso = clamp(zoom_timer / zoom_duration, 0, 1);
    var _suavizacao = _progresso * _progresso * (3 - 2 * _progresso);
    
    cw = lerp(start_w, target_w, _suavizacao);
    ch = lerp(start_h, target_h, _suavizacao);
    cx = lerp(start_x, target_x, _suavizacao);
    cy = lerp(start_y, target_y, _suavizacao);
    
    if (_progresso >= 1) {
        is_zooming = false;
        zoom_completo = true;
    }
}

// 2. LÓGICA DA POSIÇÃO BASE (Centralizada)
// Pegamos a posição x e y e puxamos para o canto superior esquerdo para a câmera entender
var _final_x = cx - (cw / 2);
var _final_y = cy - (ch / 2);

// 3. LÓGICA DO SCREENSHAKE
if (shake_timer > 0) {
    // Sorteia um valor de tremor entre negativo e positivo baseado na magnitude
    var _tremor_x = random_range(-shake_mag, shake_mag);
    var _tremor_y = random_range(-shake_mag, shake_mag);
    
    // Adiciona o tremor na posição final
    _final_x += _tremor_x;
    _final_y += _tremor_y;
    
    // Diminui o tempo do shake
    shake_timer -= 1;
    
    // Faz o tremor ir "sumindo" suavemente conforme o tempo acaba
    shake_mag = lerp(0, shake_mag_inicial, shake_timer / shake_tempo_total);
}

// 4. APLICA TUDO NA CÂMERA DE UMA SÓ VEZ
camera_set_view_size(cam, cw, ch);
camera_set_view_pos(cam, _final_x, _final_y);