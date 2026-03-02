// Pegamos a câmera padrão da View 0
cam = view_camera[0];

// Tamanho base da room/câmera
base_w = 800;
base_h = 450;

// Posição central da tela
center_x = base_w / 2; // 400
center_y = base_h / 2; // 225

// Variáveis atuais da câmera (começam normais)
cw = base_w;
ch = base_h;
cx = center_x;
cy = center_y;

// Variáveis de início e destino para a animação
start_w = cw; start_h = ch;
start_x = cx; start_y = cy;
target_w = cw; target_h = ch;
target_x = cx; target_y = cy;

// Variáveis de controle de tempo e estado
zoom_duration = 1; // Evita divisão por zero
zoom_timer = 0;
is_zooming = false;
zoom_completo = false; // <-- A variável que você pediu!

// Centraliza a câmera no início
camera_set_view_size(cam, cw, ch);
camera_set_view_pos(cam, cx - (cw / 2), cy - (ch / 2));

// ==========================================
// FUNÇÃO 1: Dar zoom em um objeto
// ==========================================
// alvo = id do objeto (ex: obj_player)
// fator_zoom = multiplicador do tamanho (ex: 0.5 deixa a câmera na metade do tamanho)
// tempo_frames = duração da animação em frames (ex: 60 para 1 segundo a 60fps)
zoom_in = function(alvo, fator_zoom, tempo_frames) {
    if (!instance_exists(alvo)) return;
    
    // Salva de onde a câmera está saindo
    start_w = cw;
    start_h = ch;
    start_x = cx;
    start_y = cy;
    
    // Define para onde a câmera vai
    target_w = base_w * fator_zoom;
    target_h = base_h * fator_zoom;
    target_x = alvo.x;
    target_y = alvo.y;
    
    // Prepara o timer e os estados
    zoom_duration = tempo_frames;
    zoom_timer = 0;
    is_zooming = true;
    zoom_completo = false; // Reseta a variável pois o zoom acabou de começar
};

// ==========================================
// FUNÇÃO 2: Voltar ao normal
// ==========================================
zoom_reset = function(tempo_frames) {
    start_w = cw;
    start_h = ch;
    start_x = cx;
    start_y = cy;
    
    // O destino volta a ser o meio da tela e o tamanho original
    target_w = base_w;
    target_h = base_h;
    target_x = center_x; 
    target_y = center_y; 
    
    zoom_duration = tempo_frames;
    zoom_timer = 0;
    is_zooming = true;
    zoom_completo = false;
};

// ==========================================
// VARIÁVEIS DE SCREENSHAKE
// ==========================================
shake_mag = 0;         // Força atual do tremor
shake_mag_inicial = 0; // Força inicial (usado para o efeito diminuir suavemente)
shake_tempo_total = 0; // Tempo total que o shake deve durar
shake_timer = 0;       // Cronômetro do shake

// ==========================================
// FUNÇÃO 3: Tremor de tela (Screenshake)
// ==========================================
// _magnitude = força do tremor em pixels (ex: 5)
// _tempo_frames = duração (ex: 20 frames)
screen_shake = function(_magnitude, _tempo_frames) {
    // Essa checagem garante que, se já houver um tremor forte acontecendo,
    // um tremor mais fraco não vai cancelá-lo.
    if (_magnitude > shake_mag) {
        shake_mag = _magnitude;
        shake_mag_inicial = _magnitude;
        shake_tempo_total = _tempo_frames;
        shake_timer = _tempo_frames;
    }
};

if (global.momento == "Cristal1")
{
    alarm[0] = 2
}