if (piscada_timer >0) piscada_timer -= 1 *dt;
    


//if (beat_check("Piscadacu",.21,0)) image_alpha = 1;

    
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

//if (beat_check("Piscadacau", 1,0)) 
//{
    //if (image_alpha == 1)
    //{
        //image_alpha = .5;
        //return;
    //}
        //
    //if (image_alpha == .5)
    //{
        //image_alpha = 1;
        //return;
    //}
//}