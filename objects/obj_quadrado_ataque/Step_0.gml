/// obj_quadrado_ataque - Step Event

// Fade in suave
if (image_alpha < alpha_alvo) {
    timer_fade += 1/room_speed;
    var progresso = min(timer_fade / tempo_fade_in, 1);
    
    // Ease out
    progresso = 1 - power(1 - progresso, 3);
    
    image_alpha = lerp(0, alpha_alvo, progresso);
    image_xscale = lerp(0.5, escala_alvo, progresso);
    image_yscale = lerp(0.5, escala_alvo, progresso);
    
    if (progresso >= 1) {
        pode_dar_dano = true;
    }
}

// Efeito de pulsar
if (pulsar && pode_dar_dano && !quebrando) {
    var pulso = sin(current_time * pulsar_velocidade) * pulsar_intensidade;
    image_xscale = escala_alvo + pulso;
    image_yscale = escala_alvo + pulso;
    
    // Pulsar alpha também
    image_alpha = alpha_alvo + (pulso * 0.2);
}

// Efeito de quebra
if (quebrando) {
    escala_quebra *= 0.85; // Encolhe rápido
    image_xscale = escala_alvo * escala_quebra;
    image_yscale = escala_alvo * escala_quebra;
    image_alpha *= 0.9;
    image_angle += 15; // Gira enquanto quebra
}

// Colisão com player (se tiver obj_player)
if (pode_dar_dano && place_meeting(x, y, obj_player)) {
    with (obj_player) {
        // Aplicar dano ao player
        // life -= other.dano; // Descomente se tiver sistema de vida
    }
    
    // Feedback visual ao acertar
    image_alpha *= 1.5;
    
    // Opcional: destruir após acertar
    // instance_destroy();
}
