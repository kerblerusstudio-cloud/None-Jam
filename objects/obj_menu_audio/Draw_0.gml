// Fundo da barra
if (sumir)    draw_set_alpha(alpha)
draw_set_font(fnt_dialogo)
draw_set_color(c_dkgray);
draw_rectangle(barra_x1, barra_y1, barra_x2, barra_y2, false);

// Barra de preenchimento (indica o volume)
draw_set_color(c_lime);
draw_rectangle(barra_x1, barra_y1, slider_x, barra_y2, false);

// Borda da barra
draw_set_color(c_white);
draw_rectangle(barra_x1, barra_y1, barra_x2, barra_y2, true);

// Slider (botão deslizante)
draw_set_color(c_white);
draw_rectangle(slider_x - slider_largura/2, slider_y - slider_altura/2,
               slider_x + slider_largura/2, slider_y + slider_altura/2, false);

// Contorno do slider
draw_set_color(c_black);
draw_rectangle(slider_x - slider_largura/2, slider_y - slider_altura/2,
               slider_x + slider_largura/2, slider_y + slider_altura/2, true);

// Texto do volume
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_text(barra_x, barra_y1 - 10, "VOLUME: " + string(round(global.VOLGERAL * 100)) + "%");

// Instruções
draw_set_valign(fa_top);
draw_text(barra_x, barra_y2 - 300,
"AVISO\n\nEsse é um jogo de ritmo\nVocê não pode lutar contra o que não pode ouvir.");
draw_text(barra_x, barra_y2 + 10, "Pressione enter quando estiver pronto");
    
// Reset
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);
draw_set_alpha(1);