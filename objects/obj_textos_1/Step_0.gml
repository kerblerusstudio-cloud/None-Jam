if (instance_exists(obj_dialogo))
{
    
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
if (beat_at("Logo",95)) instance_create_layer(400,225,"Baixo",obj_logo)

if (beat_at("Logo2",100)) obj_logo.ativado = true;
if (!por_musica)
{
    por_musica = true;
    obj_ritmo.bpm = 116;
    obj_ritmo.segundos_por_beat = 60 / obj_ritmo.bpm; 
    definir_musica(msc_creditos);
}

if (obj_ritmo.beat_atual > 100)
{
    y_creditos -= velocidade_scroll;

var altura_total = 0;
for (var i = 0; i < array_length(creditos); i++) {
    altura_total += espacamento_titulo;
    altura_total += array_length(creditos[i].nomes) * espacamento_nome;
    altura_total += espacamento_secao;
}

if (y_creditos + altura_total < -85) {
    creditos_acabaram = true;
}

if (creditos_acabaram) {
    var _creditos = instance_create_layer(0,900,"Baixo",obj_creditos)
    
}


}

