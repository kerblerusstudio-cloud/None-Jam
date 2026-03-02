draw_set_font(fnt_dialogo);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// MENU PRINCIPAL
if (estado_menu == "principal")
{
    for (var i = 0; i < 3; i++)
    {
        draw_set_color(botao[i].cor);
        draw_text_transformed(botao[i].x, botao[i].y, botao[i].texto, 
                            botao[i].escala, botao[i].escala, botao[i].angulo);
    }
}

// MENU OPÇÕES
if (estado_menu == "opcoes")
{
    draw_set_color(botao_video.cor);
    draw_text_transformed(botao_video.x, botao_video.y, botao_video.texto,
                        botao_video.escala, botao_video.escala, botao_video.angulo);
    
    draw_set_color(botao_voltar.cor);
    draw_text_transformed(botao_voltar.x, botao_voltar.y, botao_voltar.texto,
                        botao_voltar.escala, botao_voltar.escala, botao_voltar.angulo);
}

// MENU VÍDEO
// MENU VÍDEO
if (estado_menu == "video")
{
    // Texto TELA CHEIA com checkbox
    var texto_atual = tela_cheia ? checkbox.texto_marcado : checkbox.texto_completo;
    draw_set_halign(fa_center);
    draw_set_color(checkbox.hover ? c_yellow : c_white);
    draw_text(checkbox.x, checkbox.y, texto_atual);
    
    // Botão VOLTAR
    draw_set_color(botao_voltar.cor);
    draw_text_transformed(botao_voltar.x, botao_voltar.y, botao_voltar.texto,
                        botao_voltar.escala, botao_voltar.escala, botao_voltar.angulo);
}

// Fade preto
if (fade_ativo)
{
    draw_set_alpha(fade_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, 800, 450, false);
    draw_set_alpha(1);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);