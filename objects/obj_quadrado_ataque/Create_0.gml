/// obj_quadrado_ataque - Create Event

// Propriedades visuais
image_xscale = 2; // 64x64 (sprite 32x32 * 2)
image_yscale = 2;

// Cor e alpha
image_blend = c_red;
image_alpha = 0;

// Animação de entrada
escala_alvo = 2;
alpha_alvo = 0.8;
tempo_fade_in = 0.2; // segundos

// Timer para fade in
timer_fade = 0;

// Dano
dano = 10;
pode_dar_dano = false; // Só dá dano quando totalmente visível

// Efeito visual
pulsar = true;
pulsar_velocidade = 0.1;
pulsar_intensidade = 0.1;

// Estado de quebra
quebrando = false;
escala_quebra = 1;
