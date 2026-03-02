direction = obj_player.dir;
speed = 5;
dano = 1;
ss_target_x = 1;   // escala alvo X
ss_target_y = 1;   // escala alvo Y
ss_current_x = 1;  // escala atual X
ss_current_y = 1;  // escala atual Y
ss_duration = 0;   // frames que o efeito dura
ss_timer = 0;      // contador interno
ss_return_speed = 0.18; // velocidade de retorno ao normal (0 = instantâneo, 1 = nunca)

ss_punch = function(_sx, _sy, _duration = 8) {
    ss_target_x = _sx;
    ss_target_y = _sy;
    ss_duration = _duration;
    ss_timer = _duration;
    // Aplica imediatamente
    ss_current_x = _sx;
    ss_current_y = _sy;
}

    ss_punch(3, .5, 3);

perfuracao = false;
_atingidos = ds_list_create();