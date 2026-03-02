// Botões do menu principal
botao[0] = {
    texto: "LEVANTAR-SE",
    x: 400,
    y: 228,
    cor: c_white,
    hover: false,
    angulo: 0,
    angulo_alvo: 0,
    escala: 1,
    escala_alvo: 1,
    efeito_ativo: false,
    efeito_completo: false
};

botao[1] = {
    texto: "OPÇÕES",
    x: 400,
    y: 250,
    cor: c_white,
    hover: false,
    angulo: 0,
    angulo_alvo: 0,
    escala: 1,
    escala_alvo: 1,
    efeito_ativo: false,
    efeito_completo: false
};

botao[2] = {
    texto: "DESISTIR",
    x: 400,
    y: 270,
    cor: c_white,
    hover: false,
    angulo: 0,
    angulo_alvo: 0,
    escala: 1,
    escala_alvo: 1,
    efeito_ativo: false,
    efeito_completo: false
};

// Estados do menu
estado_menu = "principal"; // "principal", "opcoes", "video"
pode_clicar = true;

// Fade
fade_alpha = 0;
fade_ativo = false;

// Opções de vídeo
tela_cheia = false;

// Botão voltar
botao_voltar = {
    texto: "VOLTAR",
    x: 400,
    y: 270,
    cor: c_white,
    hover: false,
    angulo: 0,
    angulo_alvo: 0,
    escala: 1,
    escala_alvo: 1,
    efeito_ativo: false,
    efeito_completo: false
};

// Botão vídeo
botao_video = {
    texto: "VÍDEO",
    x: 400,
    y: 228,
    cor: c_white,
    hover: false,
    angulo: 0,
    angulo_alvo: 0,
    escala: 1,
    escala_alvo: 1,
    efeito_ativo: false,
    efeito_completo: false
};

// Checkbox tela cheia
// Checkbox tela cheia
checkbox = {
    texto_completo: "TELA CHEIA [ ]",
    texto_marcado: "TELA CHEIA [X]",
    x: 400,
    y: 250,
    cor: c_white,
    hover: false
};

var _vol_msc = global.volume_musica * global.VOLGERAL
var _vol_sfx = global.volume_sfx * global.VOLGERAL

global.volume_musica = _vol_msc;
global.volume_sfx = _vol_sfx;
