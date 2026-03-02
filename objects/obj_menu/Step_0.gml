// MENU PRINCIPAL
global.tela_cheia = tela_cheia;
if (estado_menu == "principal" && pode_clicar)
{
    for (var i = 0; i < 3; i++)
    {
        var largura_texto = string_width(botao[i].texto);
        var altura_texto = string_height(botao[i].texto);
        
        // Verifica hover
        if (point_in_rectangle(mouse_x, mouse_y, 
            botao[i].x - largura_texto/2, botao[i].y - altura_texto/2,
            botao[i].x + largura_texto/2, botao[i].y + altura_texto/2))
        {
            botao[i].cor = c_yellow;
            
            // Ativa efeito apenas uma vez
            if (!botao[i].hover && !botao[i].efeito_completo)
            {
                botao[i].hover = true;
                botao[i].efeito_ativo = true;
                botao[i].angulo_alvo = random_range(-15, 15);
                botao[i].escala_alvo = 1.3;
            }
            
            // Clique
            if (mouse_check_button_pressed(mb_left))
            {
                if (i == 0) // LEVANTAR-SE
                {
                    fade_ativo = true;
                    pode_clicar = false;
                }
                else if (i == 1) // OPÇÕES
                {
                    estado_menu = "opcoes";
                }
                else if (i == 2) // DESISTIR
                {
                    game_end();
                }
            }
        }
        else
        {
            botao[i].hover = false;
            botao[i].cor = c_white;
            botao[i].angulo_alvo = 0;
            botao[i].escala_alvo = 1;
            
            // Reseta efeito quando mouse sai
            if (!botao[i].efeito_ativo)
            {
                botao[i].efeito_completo = false;
            }
        }
        
        // Anima efeito
        if (botao[i].efeito_ativo)
        {
            botao[i].angulo = lerp(botao[i].angulo, botao[i].angulo_alvo, 0.2);
            botao[i].escala = lerp(botao[i].escala, botao[i].escala_alvo, 0.2);
            
            // Verifica se chegou no máximo
            if (abs(botao[i].angulo - botao[i].angulo_alvo) < 0.5 && 
                abs(botao[i].escala - botao[i].escala_alvo) < 0.05)
            {
                // Volta ao normal
                botao[i].angulo_alvo = 0;
                botao[i].escala_alvo = 1;
                
                // Verifica se voltou ao normal
                if (abs(botao[i].angulo) < 0.5 && abs(botao[i].escala - 1) < 0.05)
                {
                    botao[i].efeito_ativo = false;
                    botao[i].efeito_completo = true;
                    botao[i].angulo = 0;
                    botao[i].escala = 1;
                }
            }
        }
        else
        {
            // Suaviza retorno ao normal
            botao[i].angulo = lerp(botao[i].angulo, 0, 0.2);
            botao[i].escala = lerp(botao[i].escala, 1, 0.2);
        }
    }
}

// MENU OPÇÕES
if (estado_menu == "opcoes" && pode_clicar)
{
    // Botão VÍDEO
    var largura_video = string_width(botao_video.texto);
    var altura_video = string_height(botao_video.texto);
    
    if (point_in_rectangle(mouse_x, mouse_y,
        botao_video.x - largura_video/2, botao_video.y - altura_video/2,
        botao_video.x + largura_video/2, botao_video.y + altura_video/2))
    {
        botao_video.cor = c_yellow;
        
        if (!botao_video.hover && !botao_video.efeito_completo)
        {
            botao_video.hover = true;
            botao_video.efeito_ativo = true;
            botao_video.angulo_alvo = random_range(-15, 15);
            botao_video.escala_alvo = 1.3;
        }
        
        if (mouse_check_button_pressed(mb_left))
        {
            estado_menu = "video";
        }
    }
    else
    {
        botao_video.hover = false;
        botao_video.cor = c_white;
        botao_video.angulo_alvo = 0;
        botao_video.escala_alvo = 1;
        
        if (!botao_video.efeito_ativo)
        {
            botao_video.efeito_completo = false;
        }
    }
    
    if (botao_video.efeito_ativo)
    {
        botao_video.angulo = lerp(botao_video.angulo, botao_video.angulo_alvo, 0.2);
        botao_video.escala = lerp(botao_video.escala, botao_video.escala_alvo, 0.2);
        
        if (abs(botao_video.angulo - botao_video.angulo_alvo) < 0.5 && 
            abs(botao_video.escala - botao_video.escala_alvo) < 0.05)
        {
            botao_video.angulo_alvo = 0;
            botao_video.escala_alvo = 1;
            
            if (abs(botao_video.angulo) < 0.5 && abs(botao_video.escala - 1) < 0.05)
            {
                botao_video.efeito_ativo = false;
                botao_video.efeito_completo = true;
                botao_video.angulo = 0;
                botao_video.escala = 1;
            }
        }
    }
    else
    {
        botao_video.angulo = lerp(botao_video.angulo, 0, 0.2);
        botao_video.escala = lerp(botao_video.escala, 1, 0.2);
    }
    
    // Botão VOLTAR
    var largura_voltar = string_width(botao_voltar.texto);
    var altura_voltar = string_height(botao_voltar.texto);
    
    if (point_in_rectangle(mouse_x, mouse_y,
        botao_voltar.x - largura_voltar/2, botao_voltar.y - altura_voltar/2,
        botao_voltar.x + largura_voltar/2, botao_voltar.y + altura_voltar/2))
    {
        botao_voltar.cor = c_yellow;
        
        if (!botao_voltar.hover && !botao_voltar.efeito_completo)
        {
            botao_voltar.hover = true;
            botao_voltar.efeito_ativo = true;
            botao_voltar.angulo_alvo = random_range(-15, 15);
            botao_voltar.escala_alvo = 1.3;
        }
        
        if (mouse_check_button_pressed(mb_left))
        {
            estado_menu = "principal";
        }
    }
    else
    {
        botao_voltar.hover = false;
        botao_voltar.cor = c_white;
        botao_voltar.angulo_alvo = 0;
        botao_voltar.escala_alvo = 1;
        
        if (!botao_voltar.efeito_ativo)
        {
            botao_voltar.efeito_completo = false;
        }
    }
    
    if (botao_voltar.efeito_ativo)
    {
        botao_voltar.angulo = lerp(botao_voltar.angulo, botao_voltar.angulo_alvo, 0.2);
        botao_voltar.escala = lerp(botao_voltar.escala, botao_voltar.escala_alvo, 0.2);
        
        if (abs(botao_voltar.angulo - botao_voltar.angulo_alvo) < 0.5 && 
            abs(botao_voltar.escala - botao_voltar.escala_alvo) < 0.05)
        {
            botao_voltar.angulo_alvo = 0;
            botao_voltar.escala_alvo = 1;
            
            if (abs(botao_voltar.angulo) < 0.5 && abs(botao_voltar.escala - 1) < 0.05)
            {
                botao_voltar.efeito_ativo = false;
                botao_voltar.efeito_completo = true;
                botao_voltar.angulo = 0;
                botao_voltar.escala = 1;
            }
        }
    }
    else
    {
        botao_voltar.angulo = lerp(botao_voltar.angulo, 0, 0.2);
        botao_voltar.escala = lerp(botao_voltar.escala, 1, 0.2);
    }
}

// MENU VÍDEO
if (estado_menu == "video" && pode_clicar)
{
    // Checkbox TELA CHEIA
    var texto_atual = tela_cheia ? checkbox.texto_marcado : checkbox.texto_completo;
    var largura_checkbox = string_width(texto_atual);
    var altura_checkbox = string_height(texto_atual);
    
    if (point_in_rectangle(mouse_x, mouse_y,
        checkbox.x - largura_checkbox/2, checkbox.y - altura_checkbox/2,
        checkbox.x + largura_checkbox/2, checkbox.y + altura_checkbox/2))
    {
        checkbox.hover = true;
        
        if (mouse_check_button_pressed(mb_left))
        {
            tela_cheia = !tela_cheia;
            window_set_fullscreen(tela_cheia);
        }
    }
    else
    {
        checkbox.hover = false;
    }
    
    // Botão VOLTAR (mantém o código que já está aqui)
    var largura_voltar = string_width(botao_voltar.texto);
    var altura_voltar = string_height(botao_voltar.texto);
    
    if (point_in_rectangle(mouse_x, mouse_y,
        botao_voltar.x - largura_voltar/2, botao_voltar.y - altura_voltar/2,
        botao_voltar.x + largura_voltar/2, botao_voltar.y + altura_voltar/2))
    {
        botao_voltar.cor = c_yellow;
        
        if (!botao_voltar.hover && !botao_voltar.efeito_completo)
        {
            botao_voltar.hover = true;
            botao_voltar.efeito_ativo = true;
            botao_voltar.angulo_alvo = random_range(-15, 15);
            botao_voltar.escala_alvo = 1.3;
        }
        
        if (mouse_check_button_pressed(mb_left))
        {
            estado_menu = "opcoes";
        }
    }
    else
    {
        botao_voltar.hover = false;
        botao_voltar.cor = c_white;
        botao_voltar.angulo_alvo = 0;
        botao_voltar.escala_alvo = 1;
        
        if (!botao_voltar.efeito_ativo)
        {
            botao_voltar.efeito_completo = false;
        }
    }
    
    if (botao_voltar.efeito_ativo)
    {
        botao_voltar.angulo = lerp(botao_voltar.angulo, botao_voltar.angulo_alvo, 0.2);
        botao_voltar.escala = lerp(botao_voltar.escala, botao_voltar.escala_alvo, 0.2);
        
        if (abs(botao_voltar.angulo - botao_voltar.angulo_alvo) < 0.5 && 
            abs(botao_voltar.escala - botao_voltar.escala_alvo) < 0.05)
        {
            botao_voltar.angulo_alvo = 0;
            botao_voltar.escala_alvo = 1;
            
            if (abs(botao_voltar.angulo) < 0.5 && abs(botao_voltar.escala - 1) < 0.05)
            {
                botao_voltar.efeito_ativo = false;
                botao_voltar.efeito_completo = true;
                botao_voltar.angulo = 0;
                botao_voltar.escala = 1;
            }
        }
    }
    else
    {
        botao_voltar.angulo = lerp(botao_voltar.angulo, 0, 0.2);
        botao_voltar.escala = lerp(botao_voltar.escala, 1, 0.2);
    }
}

// Fade in
if (fade_ativo)
{
    fade_alpha += 0.02;
    
    if (fade_alpha >= 1)
    {
        room_goto(rm_inicio);
    }
}