// Configurações da barra
global.momento = "MenuAudio"
definir_musica(msc_menu_audio)

barra_x = 400; // Centro horizontal da tela
barra_y = 400; // Centro vertical da tela
barra_largura = 400;
barra_altura = 30;

// Posições da barra
barra_x1 = barra_x - barra_largura/2;
barra_x2 = barra_x + barra_largura/2;
barra_y1 = barra_y - barra_altura/2;
barra_y2 = barra_y + barra_altura/2;

// Slider (botão deslizante)
slider_largura = 20;
slider_altura = 40;
slider_x = lerp(barra_x1, barra_x2, global.VOLGERAL); // Posição baseada no volume atual
slider_sendo_arrastado = false;

// Velocidade do teclado
velocidade_teclado = 0.02; 
alpha = 1;
sumir = false;