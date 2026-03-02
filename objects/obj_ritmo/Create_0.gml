if (global.momento != "MenuAudio") audio_stop_all()
bpm = 211;
segundos_por_beat = 60 / bpm; 
//minha_musica = audio_play_sound(msc_teste, 1, true,.5);
minha_musica = noone;

ultimo_beat_processado = -1;
beat_atual  = 0;
tempo_atual = 0;   

_beat_usado = ds_map_create();

inimigo_lado = 0
explosao_lado = 0
explosao = noone;

inimigo_lado_b = 0
pode_girar = true;

loop_count = 0;
timer_atk = 3;

espera_spawn = 0;

