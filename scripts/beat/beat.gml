/// @func beat_check(id_acao, divisor, resto)
/// @desc Retorna TRUE uma vez por beat quando (beat_atual % divisor == resto)
/// @param {string} id_acao   Nome único da ação (ex: "ataque", "dash")
/// @param {real}   divisor   De quantos em quantos beats checar (ex: 4)
/// @param {real}   resto     Qual posição dentro do ciclo (ex: 0, 1, 2...)
global.volume_musica = 1;
global.volume_sfx = 1;
global.VOLGERAL = .3;
function beat_check(id_acao, divisor, resto) {
    var _obj = obj_ritmo ; // <- coloca o nome do objeto onde ficam as variáveis de beat
    
    var _beat = _obj.beat_atual;
    
    // Verifica se está no ritmo pedido
    if (_beat % divisor != resto) return false;
    
    // Verifica se já foi consumido neste beat
    var _key = id_acao + "_" + string(divisor) + "_" + string(resto);
    var _ultimo = ds_map_find_value(_obj._beat_usado, _key);
    
    if (_ultimo == _beat) return false; // já usou neste beat
    
    // Marca como usado e retorna true
    ds_map_set(_obj._beat_usado, _key, _beat);
    return true;
}

function beat_at(id_acao, beat_alvo) {
    var _obj = obj_ritmo;
    var _beat = _obj.beat_atual;
    
    if (_beat != beat_alvo) return false;
    
    var _key = id_acao + "_at_" + string(beat_alvo) + "_loop_" + string(_obj.loop_count);
    var _ultimo = ds_map_find_value(_obj._beat_usado, _key);
    
    if (_ultimo == _beat) return false;
    
    ds_map_set(_obj._beat_usado, _key, _beat);
    return true;
}

function definir_musica(_musica)
{
    with (obj_ritmo) 
    {
        if (audio_is_playing(minha_musica)) audio_stop_sound(minha_musica);
        
        minha_musica = audio_play_sound(_musica, 1, 1, 0); // Começa com volume 0
        volume_atual = 0;
        volume_alvo = global.volume_musica;
        fade_in_ativo = true;
        loop_count = 0;
    }
}

function audio_play_som (index,_pitch_min = 1,_pitch_max = 1,_offsset= 0)
{
    audio_play_sound(index,1,0,global.volume_sfx + _offsset,0,random_range(_pitch_min,_pitch_max));
}

function girar(_qnt)
{
    with (obj_divisor) {
    	ang += _qnt
    }
}


function mudar_perso(personagem = "Gato")
{
    with (obj_divisor) {
    	ang = 180;
    	image_angle = 180;
        
        if (personagem == "Gato")    y_lerp = -32;
        if (personagem == "Passaro") y_lerp = 496;
            
    }
    obj_camera.screen_shake(15,30)
}

function voltar_linha (_ang)
{
    with (obj_divisor) 
    {
        x = 400;
        y = 240;
        y_lerp = 240;
        y_meio = 240;
        ang = _ang;
    }
}

function definir_linha (_val)
{
    with (obj_divisor)
     {
    	   ang = _val;
    }
}

