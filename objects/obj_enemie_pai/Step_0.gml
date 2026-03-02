
dano_player()
image_speed = img_spd;
if (nasceu_timer >0) nasceu_timer -= dt;
if (spd_extra > 0) spd_extra = lerp(spd_extra, 0, 8 * dt);
x += lengthdir_x(spd_extra, dir);
y += lengthdir_y(spd_extra, dir);



if (ss_timer > 0) {
    ss_timer--;
    // Progresso de 1 → 0 conforme o timer cai
    var _progress = ss_timer / ss_duration;
    
    // Interpola de volta para 1,1 enquanto o timer termina
    ss_current_x = lerp(1, ss_target_x, _progress);
    ss_current_y = lerp(1, ss_target_y, _progress);
} else {
    // Retorno suave ao normal após o timer zerar
    ss_current_x = lerp(ss_current_x, escx_base, ss_return_speed);
    ss_current_y = lerp(ss_current_y, escy_base, ss_return_speed);
    
    // Snap para 1 quando estiver muito perto (evita jitter infinito)
    if (abs(ss_current_x - 1) < 0.005) ss_current_x = 1;
    if (abs(ss_current_y - 1) < 0.005) ss_current_y = 1;
}

// Squash passivo: estica levemente na direção do movimento quando tem knockback
if (spd_extra > 5 && ss_timer <= 0) {
    var _stretch_amt = min(spd_extra / 30, 0.35);
    // Aplica sem sobrescrever um punch ativo
    ss_current_x = lerp(ss_current_x, 1 - _stretch_amt * 0.5, 0.2);
    ss_current_y = lerp(ss_current_y, 1 + _stretch_amt,       0.2);
}


if (life <= 0 && !boss && !novo) {
    instance_destroy(); 
    
 //audio_play_som(choose(snd_enemie_dying,snd_enemie_dying2),.7,1.2)   
}