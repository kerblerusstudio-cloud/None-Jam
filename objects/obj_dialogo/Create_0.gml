texto  = noone;
indice = 0;
vel    = 0;
pag    = 0;
escala_caixa   = 1;
_yyl  = 0;
_yyl2 = 0;
acabou     = false;
txt_acabou = false;
ignora_lerp = false;
alpha_fade = 1; // Alpha do fade
esta_sumindo = false; // Controla se está no processo de fade out

my_typist = scribble_typist();
my_typist.in(.4, 5);
my_typist.ease(SCRIBBLE_EASE.CUBIC, 0, -12, 0, 0, 180, 1);
scribble_font_set_default("fnt_dialogo");

libera_player = function ()
{
    acabou = true;
    room_goto(rm_game)
    global.momento = "Cristal1";
}

criar_dialogos = function () {
    draw_set_font(fnt_dialogo);
    
    // Verifica se a página ultrapassou o tamanho do array
    if (is_array(texto) && pag >= array_length(texto)) 
    {
        esta_sumindo = true; // Ativa o fade out ao invés de destruir imediatamente
        return;
    }
    
    var _txt_atual = is_array(texto) ? texto[pag] : texto;
    var _x = 400; // Centro horizontal (800/2)
    var _y = 225; // Centro vertical (450/2)
    
    //texto
    var _meu_scribble = scribble(_txt_atual).blend(c_white, alpha_fade); // Usa o alpha_fade
    
    _meu_scribble.wrap(638);
    _meu_scribble.align(fa_center, fa_middle);
    if (global.momento == "Creditos") _meu_scribble.blend(c_black)
    _meu_scribble.draw(_x, _y, my_typist);
    
    if (my_typist.get_state() >= 1) {
        txt_acabou = true;
    } else {
        txt_acabou = false; 
    }
};

controlar_avanco = function() {
    if (acabou || esta_sumindo) return;
    
    var _avancar = mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space);
    if (_avancar) {
        if (!txt_acabou) {
            my_typist.skip(); 
        } 
        else {
            var _is_array = is_array(texto);
            var _total_paginas = _is_array ? array_length(texto) - 1 : 0;
            
            if (pag < _total_paginas) {
                pag++;
                my_typist.reset(); 
                txt_acabou = false; 
            } 
            else {
                // Ativa o fade out ao invés de destruir imediatamente
                esta_sumindo = true;
            }
        }
    }
};

processar_fade = function() {
    if (esta_sumindo) {
        alpha_fade -= 0.02; // Velocidade do fade (ajuste conforme necessário)
        
        if (alpha_fade <= 0) {
            instance_destroy();
        }
    }
};

voltar_dialogo = function () {
    if (!acabou) return;
    _yyl  = lerp(_yyl, -400, 0.07);
    _yyl2 = lerp(_yyl, -400, 0.07);
    if (_yyl <= -370) {
        instance_destroy();
    }
};