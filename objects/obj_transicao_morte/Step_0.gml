x_transicao += velocidade;

if (x_transicao >= 0 && !completa) {
    completa = true;
}

if (completa) {
    timer_restart++;
    
    if (timer_restart >= 2) {
        global.morto = false;
        room_restart();
        instance_destroy();
    }
}