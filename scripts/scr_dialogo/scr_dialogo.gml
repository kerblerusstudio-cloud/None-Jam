function callbackRetrato(_elemento, _parametros, _indice) {
    var sprite_name = _parametros[0];
    obj_dialogo.retrato = asset_get_index(sprite_name);
}

function callbackPergunta(_elemento, _parametros, _indice) {
    obj_dialogo.pergunta1 = _parametros[0];
    obj_dialogo.pergunta2 = _parametros[1];
    perguntar = true;
    obj_dialogo.chamar_pergunta = true;
}

function parar_texto(_elemento, _parametros, _indice) {
    if (_parametros[0] == "true") {
        obj_dialogo.libera_player();
    }
}

function cria_dialogo (__dialogo = "",_vel = 1) {
        if (!instance_exists(obj_dialogo)) {
            var _dialogo = instance_create_layer(0, 0, "Baixo", obj_dialogo);
            _dialogo.texto         = __dialogo;
            _dialogo.vel           = _vel;
            _dialogo.chamar_texto  = true;
            _dialogo.alvo          = id;
        }
    }
